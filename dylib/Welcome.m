#import <UIKit/UIKit.h>

// غيّر الاسم والرابط من هنا
static NSString *const kName = @"Khattab Ibrahim";
static NSString *const kLink = @"https://t.me/Dsign1";

// الشعار (PNG بصيغة Base64)
static NSString *const kLogo =
    @"iVBORw0KGgoAAAANSUhEUgAAAEgAAABICAYAAABV7bNHAAAF0ElEQVR42t2cS4hcRRSGv3u7R0VHEcQhRkWFIIhKcBMUwY2Phfgg"
    @"RiQJGDQqZCESfKEIJqIIPtAYdJSIDxKNmYAZXQQfGxfGiEthQMGFko0EHxkYDHH6US7qHKYYp3u663G77hRcaIa51XX/e87/n3Pq"
    @"VBfGGJYYZwGn4z/mgBZpRgEYWd+4fPYdXeBM4Pde8xSLAGoCbWA3sFE+N4f8whLYAHwLNIBORHBK+Y4J4GvgAnmw0mOutgD8NvCU"
    @"zPG/tfZ6+HOB8wMe5LREllPI3J8BayPM+R2wQ+btLvUPzT7omgALMgkAaorb7gGuk89Nj3k6ct8vwO3AqX5rbi7ztvQa9i2nAudJ"
    @"YKt8HvPknAYwC9wBnFiOBkryH8qLdwIveVi1DiNXIfz6s8zTWY70ch4NAeRK4CPHhX2stC3zPQx8JRbYHkQVch2qWOcJKY8HKtYY"
    @"8DrwluOy1BUgl8v2A2scC/ABpwl8Djw6iFvVASAlzt3ALQG8o4r1I7DZkXNTZ4CUlLcJX/iCo4p1XBTrZL94py4AKSnfCEyKBfi4"
    @"lSrWKWA9cEzm6fq8rdzcag0wFRBXGce17gW+d6zSSylyUSwjieMhUa5ugGI1gZ3AJ4PKec4AFY6k7weuDlSsMWAv8Nwwcp4zQGr+"
    @"L0q0HKpYR4CHYlUSygzAaQFbgKcDwWkAvwopzztEXVuAVLHWAe8GKJZy1ZzI+Z++ipUTQFqcWg1MS43HV7EUiE3AzLCRco4AuYWv"
    @"aQGp47kW5Z1HgMOhipVLHKSu9b64ly/v6H1vAG/GUKwcLEgV6xkh5lYgOIeB7bHdalQAKTjrgRciyPmM8E45bAKaI0DqVmuBffgX"
    @"vjQB/UMUa84nAc0NILfwNY3dc/P5bo1r5oG7JOZppHKtqgBypXsKuCxQsRoSJR9JyTtVAqRveFJKGL45VstJQPemkPNRAFQA/2KL"
    @"XtsC5XwM+NhJQCsBJyVAY8IXt2LLpr5phCrWUeB+xyJN3QE6AVwo9Rg80whVrGNCyq1YCegoAdLOiwngU+Ac/ApfXZnrpMj58ZgJ"
    @"6ChTjUJc4B2xIOPhWsaxuM3YHYlKeSe1izUEnC5+O6BaU96O3csaGTgpOch3B1Tv+1uscCRuVQVARaCLTgAfBgSVtc3mhwkuN4qb"
    @"+cZPKxYgXVcHeAW4NiACX7EAqYo1gYOE7ZOtSIBcK7pY8i+Df2/QigRI+agtKcuOUbhaHVrwFKSdAlSlINUBIN2aNuJqF1Up/1UC"
    @"pBGy7zq1KnlAyDtVR+1IANL8KiQyVle7XuS/U4WrVQFQR8CZAZ6nR8v/EMl1WwLITVUEkakBctvg7gGexRbuQ4rtaoV7gCsEpLKO"
    @"AKkr/YPdC/tJ3vZW4LcAd9Oa07gEkWcE5n8jy+aVd+5moQ3OYI8B6Eki3wqh8tFV2NM63VSuViYCR11rC/AlC7sQWmP+AXgi0NWU"
    @"j+7Dbgq0UoCUCqAG8Bj2+MDipgIl1l3YsmwzkI862AaGdSmCyNgAaQC3C3iN3tVATTwfZGGH1JePtJVmCnvOzcR8rhRFe2Sx/c6N"
    @"aTl21pFrXz7SsOFSwvb9KyXp8QEsIiYfKWnfhj1eGc3VUgE0qLvE5iPtlr0pFkg5JKsx+UifZx/2wG9wkS0XgGLyURdYJUmtCU1q"
    @"cyl3pOCjG2IktTnVg1Lw0ePYfX3vpDa3gllsPuoC77FwYrFcCQDF5CMjweNBPJvVcyy5puCja/A8oJdrTTomH2m684BcQ/FRzkX7"
    @"WHzkJrWTYk0DB5G5AxSLj9yk9gBwthMj1Rag2HxUCsiXAx84NauizgCl4qMNUq9a1tXqAFAqPnpVou2+INUJoNh8ZLBduKv6JbW9"
    @"ADKBV1V81PZcn3ayrWahc2TJILLs46sFttheDHE1SLsl7PLRIY/1uZfGQjcDL9Njv79XwDSLPXLk+xNd8xXw0VbgEmz/UEjTaEfm"
    @"+gL4ZrFSFjX8mUCI91OBhXNvAfy16G/8B/6o7NL8YzlkAAAAAElFTkSuQmCC";

static UIColor *RGB(int r, int g, int b) {
    return [UIColor colorWithRed:r / 255.0 green:g / 255.0 blue:b / 255.0 alpha:1];
}

@interface KITerminalView : UIView
@property (nonatomic, strong) UIView *card;
@property (nonatomic, strong) UILabel *nameLabel;
@property (nonatomic, strong) UIButton *linkButton;
@property (nonatomic, strong) NSTimer *timer;
@property (nonatomic) NSUInteger typed;
@end

@implementation KITerminalView

- (instancetype)initWithFrame:(CGRect)frame {
    if (!(self = [super initWithFrame:frame])) return nil;
    self.backgroundColor = UIColor.clearColor;

    // تمويه التطبيق خلف الترمنال
    UIVisualEffectView *blur = [[UIVisualEffectView alloc] initWithEffect:
        [UIBlurEffect effectWithStyle:UIBlurEffectStyleSystemUltraThinMaterialDark]];
    blur.frame = self.bounds;
    blur.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    blur.userInteractionEnabled = NO;
    [self addSubview:blur];
    self.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    self.semanticContentAttribute = UISemanticContentAttributeForceLeftToRight;

    // أي ضغطة على الشاشة تخفي الترمنال (الأزرار والرابط تبقى تشتغل)
    [self addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self
                                                                       action:@selector(closeTapped)]];

    CGFloat width = MIN(frame.size.width - 36, 420);
    UIView *card = [[UIView alloc] initWithFrame:CGRectMake((frame.size.width - width) / 2,
                                                            frame.size.height * 0.42, width, 92)];
    card.backgroundColor = RGB(22, 22, 24);
    card.layer.cornerRadius = 16;
    card.layer.borderWidth = 0.5;
    card.layer.borderColor = [UIColor colorWithWhite:1 alpha:0.18].CGColor;
    card.clipsToBounds = YES;
    card.autoresizingMask = UIViewAutoresizingFlexibleLeftMargin | UIViewAutoresizingFlexibleRightMargin;
    self.card = card;
    [self addSubview:card];

    UIView *bar = [[UIView alloc] initWithFrame:CGRectMake(0, 0, width, 32)];
    bar.backgroundColor = RGB(54, 53, 57);
    [card addSubview:bar];

    // الأحمر يغلق، الأصفر يصغّر، الأخضر يكبّر
    NSArray<UIColor *> *colors = @[RGB(255, 78, 80), RGB(255, 214, 50), RGB(76, 217, 100)];
    NSArray<NSString *> *actions = @[@"closeTapped", @"minimizeTapped", @"expandTapped"];
    for (NSUInteger i = 0; i < 3; i++) {
        UIButton *hit = [UIButton buttonWithType:UIButtonTypeCustom];
        hit.frame = CGRectMake(7 + i * 16, 4, 16, 24);
        UIView *dot = [[UIView alloc] initWithFrame:CGRectMake(4, 8, 8, 8)];
        dot.backgroundColor = colors[i];
        dot.layer.cornerRadius = 4;
        dot.userInteractionEnabled = NO;
        [hit addSubview:dot];
        [hit addTarget:self action:NSSelectorFromString(actions[i])
      forControlEvents:UIControlEventTouchUpInside];
        [bar addSubview:hit];
    }

    NSData *data = [[NSData alloc] initWithBase64EncodedString:kLogo options:0];
    UIImageView *logo = [[UIImageView alloc] initWithImage:[UIImage imageWithData:data]];
    logo.frame = CGRectMake(width - 34, 6, 20, 20);
    [bar addSubview:logo];

    UILabel *name = [[UILabel alloc] initWithFrame:CGRectMake(14, 42, width - 28, 18)];
    name.font = [UIFont systemFontOfSize:13 weight:UIFontWeightBold];
    name.textColor = RGB(0, 200, 100);
    name.textAlignment = NSTextAlignmentLeft;
    self.nameLabel = name;
    [card addSubview:name];

    UIButton *link = [UIButton buttonWithType:UIButtonTypeCustom];
    link.frame = CGRectMake(14, 63, width - 28, 20);
    link.contentHorizontalAlignment = UIControlContentHorizontalAlignmentLeft;
    link.titleLabel.font = [UIFont systemFontOfSize:12 weight:UIFontWeightSemibold];
    [link setTitleColor:RGB(100, 175, 255) forState:UIControlStateNormal];
    [link addTarget:self action:@selector(openLink) forControlEvents:UIControlEventTouchUpInside];
    self.linkButton = link;
    [card addSubview:link];

    self.timer = [NSTimer scheduledTimerWithTimeInterval:0.07 target:self
                                                selector:@selector(type) userInfo:nil repeats:YES];
    return self;
}

// كتابة الاسم ثم الرابط حرفاً حرفاً
- (void)type {
    self.typed++;
    NSUInteger n = self.typed;
    self.nameLabel.text = [@"~$ " stringByAppendingString:
                           [kName substringToIndex:MIN(n, kName.length)]];
    if (n > kName.length) {
        NSUInteger m = MIN(n - kName.length, kLink.length);
        [self.linkButton setTitle:[@"~$ " stringByAppendingString:[kLink substringToIndex:m]]
                         forState:UIControlStateNormal];
        if (m == kLink.length) [self.timer invalidate];
    }
}

- (void)openLink {
    [UIApplication.sharedApplication openURL:[NSURL URLWithString:kLink]
                                     options:@{}
                           completionHandler:nil];
}

- (void)setCardHeight:(CGFloat)height {
    CGRect f = self.card.frame;
    f.size.height = height;
    [UIView animateWithDuration:0.25 animations:^{ self.card.frame = f; }];
}

- (void)minimizeTapped { [self setCardHeight:32]; }
- (void)expandTapped { [self setCardHeight:92]; }

- (void)closeTapped {
    [self.timer invalidate];
    [UIView animateWithDuration:0.25 animations:^{ self.alpha = 0; }
                     completion:^(BOOL done) { [self removeFromSuperview]; }];
}

@end

static void ShowTerminal(int attemptsLeft) {
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(1.0 * NSEC_PER_SEC)),
                   dispatch_get_main_queue(), ^{
        UIWindow *window = nil;
        for (UIScene *scene in UIApplication.sharedApplication.connectedScenes) {
            if (![scene isKindOfClass:UIWindowScene.class]) continue;
            for (UIWindow *w in ((UIWindowScene *)scene).windows) {
                if (w.isKeyWindow) { window = w; break; }
            }
            if (window) break;
        }
        if (!window) {
            if (attemptsLeft > 0) ShowTerminal(attemptsLeft - 1);
            return;
        }
        [window addSubview:[[KITerminalView alloc] initWithFrame:window.bounds]];
    });
}

__attribute__((constructor))
static void TerminalInit(void) {
    [NSNotificationCenter.defaultCenter
        addObserverForName:UIApplicationDidBecomeActiveNotification
                    object:nil
                     queue:NSOperationQueue.mainQueue
                usingBlock:^(NSNotification *note) {
        static dispatch_once_t once;
        dispatch_once(&once, ^{ ShowTerminal(5); });
    }];
}
