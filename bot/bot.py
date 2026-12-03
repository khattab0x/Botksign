import os, re, io, json, zlib, struct, plistlib, zipfile, subprocess, tempfile, datetime
import requests

TOKEN = os.environ["BOT_TOKEN"]
ADMIN = int(os.environ["ADMIN_ID"])          # فقط هذا الحساب يقدر يتحكم بالبوت
REPO = os.environ["GITHUB_REPOSITORY"]       # owner/repo (يجي تلقائي)
API = f"https://api.telegram.org/bot{TOKEN}"
RAW = f"https://raw.githubusercontent.com/{REPO}/main"
REL = f"https://github.com/{REPO}/releases/download/ipas"
APPS, STATE = "apps.json", "state.json"

def load(path, default):
    try:
        return json.load(open(path, encoding="utf-8"))
    except Exception:
        return default

def save(path, data):
    json.dump(data, open(path, "w", encoding="utf-8"), ensure_ascii=False, indent=2)

def tg(method, **kw):
    r = requests.post(f"{API}/{method}", json=kw, timeout=60)
    return r.json().get("result")

def say(text):
    tg("sendMessage", chat_id=ADMIN, text=text[:4000])

# ---------- تحويل أيقونة iOS (CgBI) إلى PNG عادي ----------
def uncrush_png(data):
    if data[:8] != b"\x89PNG\r\n\x1a\n":
        return data
    pos, chunks, idat = 8, [], b""
    while pos < len(data):
        ln, typ = struct.unpack(">I4s", data[pos:pos+8])
        body = data[pos+8:pos+8+ln]
        pos += 12 + ln
        if typ == b"CgBI":
            continue
        if typ == b"IDAT":
            idat += body
            continue
        chunks.append((typ, body))
    if b"CgBI" not in data[:40]:
        return data
    if not any(t == b"IHDR" for t, _ in chunks) or not idat:
        return data
    ihdr = next(b for t, b in chunks if t == b"IHDR")
    w, h = struct.unpack(">II", ihdr[:8])
    raw = zlib.decompress(idat, -15)
    bpp, stride = 4, w * 4
    rows, prev, i = bytearray(), bytearray(stride), 0
    for _ in range(h):
        ft = raw[i]; line = bytearray(raw[i+1:i+1+stride]); i += 1 + stride
        for x in range(stride):
            a = line[x-bpp] if x >= bpp else 0
            b = prev[x]
            c = prev[x-bpp] if x >= bpp else 0
            if ft == 1: line[x] = (line[x] + a) & 255
            elif ft == 2: line[x] = (line[x] + b) & 255
            elif ft == 3: line[x] = (line[x] + ((a + b) >> 1)) & 255
            elif ft == 4:
                p = a + b - c; pa, pb, pc = abs(p-a), abs(p-b), abs(p-c)
                pr = a if pa <= pb and pa <= pc else (b if pb <= pc else c)
                line[x] = (line[x] + pr) & 255
        prev = bytearray(line)
        rows.append(0)
        for x in range(0, stride, 4):
            B, G, R, A = line[x:x+4]
            if 0 < A < 255:
                R, G, B = min(255, R*255//A), min(255, G*255//A), min(255, B*255//A)
            rows += bytes([R, G, B, A])
    def chunk(t, b):
        return struct.pack(">I", len(b)) + t + b + struct.pack(">I", zlib.crc32(t + b) & 0xffffffff)
    res = b"\x89PNG\r\n\x1a\n"
    for t, b in chunks:
        if t == b"IEND":
            res += chunk(b"IDAT", zlib.compress(bytes(rows))) + chunk(t, b)
        else:
            res += chunk(t, b)
    return res

# ---------- استخراج بيانات IPA ----------
def read_ipa(path):
    z = zipfile.ZipFile(path)
    names = z.namelist()
    plist_name = next(n for n in names if re.fullmatch(r"Payload/[^/]+\.app/Info\.plist", n))
    app_dir = plist_name.rsplit("/", 1)[0]
    info = plistlib.loads(z.read(plist_name))
    icon_names = []
    icons = info.get("CFBundleIcons", {}).get("CFBundlePrimaryIcon", {})
    if isinstance(icons, dict):
        icon_names += icons.get("CFBundleIconFiles", []) + [icons.get("CFBundleIconName", "")]
    icon_names += info.get("CFBundleIconFiles", []) + ["AppIcon"]
    cands = [n for n in names if n.startswith(app_dir + "/") and n.lower().endswith(".png")
             and "/" not in n[len(app_dir)+1:]
             and any(x and os.path.basename(n).startswith(x) for x in icon_names)]
    icon = None
    if cands:
        best = max(cands, key=lambda n: z.getinfo(n).file_size)
        try:
            icon = uncrush_png(z.read(best))
        except Exception:
            icon = z.read(best)
    return {
        "name": info.get("CFBundleDisplayName") or info.get("CFBundleName") or "App",
        "bundle": info["CFBundleIdentifier"],
        "version": str(info.get("CFBundleShortVersionString") or info.get("CFBundleVersion") or "1.0"),
        "icon": icon,
        "min_os": info.get("MinimumOSVersion"),
    }

def download(url, dest):
    with requests.get(url, stream=True, timeout=120, allow_redirects=True) as r:
        r.raise_for_status()
        with open(dest, "wb") as f:
            for part in r.iter_content(1 << 20):
                f.write(part)

def tg_download(file_id, dest):
    info = tg("getFile", file_id=file_id)
    download(f"https://api.telegram.org/file/bot{TOKEN}/{info['file_path']}", dest)

def gh_upload(path, asset_name):
    os.rename(path, os.path.join(os.path.dirname(path), asset_name))
    path = os.path.join(os.path.dirname(path), asset_name)
    subprocess.run(["gh", "release", "view", "ipas"], capture_output=True) \
        .returncode == 0 or subprocess.run(
            ["gh", "release", "create", "ipas", "-t", "IPAs", "-n", "app files"], check=True)
    subprocess.run(["gh", "release", "upload", "ipas", path, "--clobber"], check=True)

# ---------- معالجة IPA ----------
def add_ipa(path, state):
    apps = load(APPS, {"name": "My Store", "identifier": "com.my.store", "apps": []})
    meta = read_ipa(path)
    size = os.path.getsize(path)
    fname = f"{meta['bundle']}-{meta['version']}.ipa".replace(" ", "_")
    gh_upload(path, fname)
    icon_url = None
    if meta["icon"]:
        os.makedirs("icons", exist_ok=True)
        open(f"icons/{meta['bundle']}.png", "wb").write(meta["icon"])
        icon_url = f"{RAW}/icons/{meta['bundle']}.png"
    now = datetime.date.today().isoformat()
    ver = {"version": meta["version"], "date": now, "size": size, "downloadURL": f"{REL}/{fname}"}
    entry = next((a for a in apps["apps"] if a["bundleIdentifier"] == meta["bundle"]), None)
    if entry is None:
        entry = {"name": meta["name"], "bundleIdentifier": meta["bundle"], "developerName": "",
                 "localizedDescription": "", "screenshotURLs": [], "versions": []}
        apps["apps"].append(entry)
    entry["name"] = meta["name"]
    if icon_url:
        entry["iconURL"] = icon_url
    entry["versions"] = [v for v in entry["versions"] if v["version"] != ver["version"]]
    entry["versions"].insert(0, ver)
    entry.update(version=ver["version"], versionDate=now, size=size, downloadURL=ver["downloadURL"])
    save(APPS, apps)
    state["current"] = meta["bundle"]
    say(f"✅ تمت الإضافة\n{meta['name']}\n{meta['bundle']}\nالإصدار: {meta['version']}\n"
        f"الحجم: {size/1048576:.1f} MB\nالأيقونة: {'نعم' if icon_url else 'ما لقيت'}\n\n"
        "الحين دز صور المعاينة، وبعدها:\n/desc الوصف\n/dev اسم المطور")

# ---------- الأوامر ----------
def current(apps, state):
    b = state.get("current")
    return next((a for a in apps["apps"] if a["bundleIdentifier"] == b), None)

def handle_text(text, state):
    apps = load(APPS, {"name": "My Store", "identifier": "com.my.store", "apps": []})
    cmd, _, arg = text.partition(" ")
    arg = arg.strip()
    a = current(apps, state)
    if cmd == "/start":
        say("دز رابط IPA مباشر (أو ملف أقل من 20MB). بعدها صور المعاينة.\n"
            "/list /use /desc /dev /clearshots /delete")
    elif cmd == "/list":
        say("\n".join(f"• {x['name']} ({x['bundleIdentifier']}) v{x.get('version')}"
                      for x in apps["apps"]) or "فارغ")
    elif cmd == "/use":
        if any(x["bundleIdentifier"] == arg for x in apps["apps"]):
            state["current"] = arg; say("تمام، التطبيق الحالي: " + arg)
        else:
            say("ما لقيته. شوف /list")
    elif cmd in ("/desc", "/dev", "/clearshots", "/delete"):
        if cmd == "/delete":
            apps["apps"] = [x for x in apps["apps"] if x["bundleIdentifier"] != arg]
            save(APPS, apps); say("انحذف"); return
        if not a:
            say("ما في تطبيق محدد. استخدم /use bundle.id"); return
        if cmd == "/desc": a["localizedDescription"] = arg
        if cmd == "/dev": a["developerName"] = arg
        if cmd == "/clearshots": a["screenshotURLs"] = []
        save(APPS, apps); say("✅ انحفظ")
    else:
        m = re.search(r"https?://\S+", text)
        if m:
            say("⏳ أنزّل وأستخرج...")
            with tempfile.TemporaryDirectory() as d:
                p = os.path.join(d, "a.ipa")
                download(m.group(0), p)
                add_ipa(p, state)

def add_shot(file_id, state):
    apps = load(APPS, {"name": "My Store", "identifier": "com.my.store", "apps": []})
    a = current(apps, state)
    if not a:
        say("أول شي دز IPA أو /use bundle.id"); return
    os.makedirs("shots", exist_ok=True)
    n = len(a["screenshotURLs"]) + 1
    fn = f"shots/{a['bundleIdentifier']}-{n}-{file_id[-6:]}.jpg"
    tg_download(file_id, fn)
    a["screenshotURLs"].append(f"{RAW}/{fn}")
    save(APPS, apps)
    say(f"🖼 صورة {n} انضافت")

def main():
    state = load(STATE, {"offset": 0, "current": None})
    ups = tg("getUpdates", offset=state["offset"], timeout=0) or []
    for u in ups:
        state["offset"] = u["update_id"] + 1
        m = u.get("message")
        if not m or m["from"]["id"] != ADMIN:
            continue
        try:
            if m.get("document") and m["document"].get("file_name", "").lower().endswith(".ipa"):
                with tempfile.TemporaryDirectory() as d:
                    p = os.path.join(d, "a.ipa"); tg_download(m["document"]["file_id"], p)
                    add_ipa(p, state)
            elif m.get("photo"):
                add_shot(m["photo"][-1]["file_id"], state)
            elif m.get("document", {}).get("mime_type", "").startswith("image/"):
                add_shot(m["document"]["file_id"], state)
            elif m.get("text"):
                handle_text(m["text"], state)
        except Exception as e:
            say(f"❌ خطأ: {str(e)[:300]}")
    save(STATE, state)

if __name__ == "__main__":
    main()
