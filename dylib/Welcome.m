#import <UIKit/UIKit.h>

// غيّر الاسم والرابط من هنا
static NSString *const kName = @"Khattab Ibrahim";
static NSString *const kLink = @"https://t.me/Dsign1";

// الشعار (PNG بصيغة Base64)
static NSString *const kLogo =
    @"iVBORw0KGgoAAAANSUhEUgAAAGAAAABgCAYAAADimHc4AABM1ElEQVR42p29eZBlW3be9Vt773POHXLOyszKml9VvXpjv9fzLGQj"
    @"y7IFAhkPEMZgZMIQtgVEEPAXdkAERPAvETYoMNiyQwYCpLBaloxkTW61eu73+nW/qftN9WoesnK+4zl7WPyxz71Z1ZYDgoy4kZk3"
    @"M29m7mHttb7vW9+W6XQKgIggIqgqszdVJYmldIk6eH54/5g37kzl5uHI3t4bhck0kqLgIxcnk9Fnjw8OPj0eDD+X6sman4yf0RRw"
    @"psTZDs4IMQaSr7Eh4vwElzziPR1T0C1LbKppRseE6ZiFsqQrStcJhdYYDVQOSgmUeKx6uqXgJOJcQjVgjbDQLbAm0cTAaDomWcE6"
    @"S6es8D4yCpFhiAwCTKMSgaLbp4mGYZ3YG04JSVC1eAQfDV4FU3TecVV3v+j0v2Gqzrddp/dNY4qbIUQQWFrquivnt+JP//HP6Bc/"
    @"9iykQJ0MggB5TAXBiMzHVgWkruv5BDw++LNvchYeHI/55s0Br94Z2PceHUTTKIXK5qPd3Z95eG/nL+9/ePvlvbt3lrZOr+OMMjg6"
    @"Ym/nAZefe5ped5HD/SP2dvZwheNjL7/Eg1u3OD7YZefuDa5cusTpjW0m4wEPbl1ndLjHRz7yPM1oRH18yO7D+7zw/LOsLC1wsLvD"
    @"g7s3INZ87KUXmIyPOd7d5f6DO1x5+jKrK6uMhkcc7D9kOJ5w7dnneXRwwGA8Ynh0yNXLT1EsLHJ7Z5d7j3YYTgMf+9jHCClxcHDA"
    @"Bzdvs751no2NbR7t7PBgdw9cwUsf+wR37z/g6GjIcDLlzPmncK46Nq78/tLq2j90nd6vJ3E7hbNsrS7YP/6Z5+O/+VM/xub6CqPR"
    @"GGstAIaTRS4iJBT50R2QUkJMniVrLO8/OOAP3t+X79w4ZncwVQ1h6/Dujb92443X/lryYbPT61GPA4vrp9L5q1d1OJ5IEiMLCwuy"
    @"0OszODgi1FOsWJZXlnAoR48eQfBUNrHSX8SPJ0g9xcRAxwlOhKPdHTpGWagKVlYWqIcH+PExLkxZW+pROmFwvEchNbZQVtZWOBoc"
    @"M6mHGEksLC7ibMHO3h5RE51ul/7KCgfHQ8Z1IGik6PbA9jk4HhIl0ESl6q0xGgeGk5ooQtHtEZLl4OBYQ4za6fW1v7gou3fvmjt3"
    @"bnF8fMTm9oWd9XNXfmFlfesX1BQPbWnkxUur/JU/8yf0xeeuMRgOsdZijUHEINLuAEDqegKYx1Y9GEkkEV6/e8DXPjiw379xGCdR"
    @"OHh4/z+5/v1X/+aN1765uX3mAi997k/GxhhZ3T4trteTWgXrivlOCj5gomIRjBFS9NjgqYzBRI8NAaY1ZQq4ELAhYmPAaqRrodSA"
    @"iQ3Ehr5NdMVTicemKTZN6ZVgTMTaSEoTkICxCQGSxrywnCOg1CFRx0QyBlxBTDD1iWGT8FLgcUwCTALgKhp1jD1Mk2HSRKJa6giT"
    @"OjAZT9BQq69Hmpqpbm6csnd29rCdlZ2N7XP/nRTF35Y4ZXu5sD/35/5U/MInXqCJAWtLrAiPxxlpmikgqOZZQcEYy/fvPuK33j+y"
    @"b9/ci6Rq++YH13/x9qv//KcckfXLL4Uz1563turJ0toqZb8kSiQkwTeBFDwxpPxaSSEkSAkrYGPAhICNgSJGXIhY3yC+xoZAR4Su"
    @"BZc8LjUUmge9g6cjHhcnVDbQcwknDYYaYwKFixgiojkmG6OINXgFr0pISgCCglchRCWoYaqGcYBpKpkEoRFDrY6JWqbRUCchYGmS"
    @"ZeItdRB88NSNZ+o9SsQRlLqON99/31H2OHPxqX/WW1j6uSaE+1tLpf3P/tKfjp/9zCdo6obCGuSxc0CaZoqqgIKiGBFe+XCH33rv"
    @"0L19dxBK5AtvvvLNX379y7+//anPfy6sXnzWLm5uy+rpdWzXMazHjIaeuk4kEpoSVkFSQpLmR0wQEzZGbIwQfV7pMVLGhE0eqwHr"
    @"AyWC04iJNaV6SgKl1pQ09CRQaENpPKV4CuMx1uNMojQeIwnVBAIiihCJqniFKBBINEHwKjTJUidDrZY6CeMEtRoaHE0S6pgnolFL"
    @"TAkfFZ8cdTJEY1CxII6QYDptMKEhjI50bXUxHh0PXRPN/fXT5/98QL52fqPn/vq/+6fCy9eeIsVEURTzcG//5n/1XyFGiAhlIdx4"
    @"dMxvv7/jvnPzKDAOf/UH3/7GL99+67Xl5z76kXjlE59320+dl41zpxmEyKODMaNBIAYFDMYYQDAJxBjUSN5dIog1GCOgCQMYASv5"
    @"vQGsCo4c/0ERFCuav2YUKwlnlKoAZxLGJJxVxOTXFQQlYUz7d4iCCIiQRIgCSXJGE9USxOARGoQGQ5ACL5YgjpDsfOVHHI06vFqS"
    @"KYgISQ0aBYlgRHBFwaQJJDEiqTFxchx3H95b6pbVv99Z3niwV4dX7t/+0D134UxaWFhoz1zNY4UYUsr/4OFwzHfuHNl37g1CGc1f"
    @"/fD1b/3d+2+/Yi8/81y68NKn7akL5+itr3JzZ59HuwM0KNZZEEFRlISIogZSSqAyj3UJ0HZApE3O5nEQyYcTBlQQI3mC2u8TwFnB"
    @"ioLE/HvayTWznYZgjcsTnn8bqJLQvDNViWraqYWYEjElQoKIISlEhSZEgubJigox5u9ThJRyLqMIKhAl0QRP8DX9XhdTdHg08FAu"
    @"WAPpg/d+YOvJ4O9K0r/69q2j8L//xh/Y4WBMMxnR+IQCRhVIitHE9+4M7Ou3BrGZ2s/t3d75n9/4g99N5y9f0lOXnjebl54hdCve"
    @"ufOIyVRx1gEpZ01tBpUHXPJAiplnV/OaIiU0KUnTbHzy85pAEzkrj4gmRBVQjCiGhEGxRpEU8+pJEU0BI4pIyrG/fR00h0JQNCU0"
    @"5r8zJW3/FkFViEnzYKqQgKg5/w9RCEkIsT2+NO/JhBJiIrW/JkVA88Q0TaDT6dJf2+I4lpy+eM382I//K7pUSQrjyf8cpfe5r/3w"
    @"QfyDb79mUwxMfcxJStKEc4bbh7X5ww8H6eajydZ05L/0+re/yqVnXubciz9mzj77LNoruHF7F1WLUUE1ktptpJq3u2r7/7eDm//p"
    @"HJdV249nK1NztsJsgiSvVVXNg99OwvzjFDGa8oBrxIhiBYSE0YRIAo0IiVlAUtX53wIyz/LypJOnVYTQ7oakSkxCTIaQ8oEdVIhK"
    @"+z2Ktnl8jDp/TdoJDSHSrUp6C6sc1YmD44HZe3iPwaOHEOOXasqt3/n22+nG/T2TmglN02BELCF4vv7OQ/nBvQOtA7/05qvf3Fzv"
    @"V+kjX/gJs3n+HJ3VJe4+3MEaiyRFJZE0RzBrcnUn7T+L0q5mJSUISUnxZPUZBZPAqMmHpUaM5J1iRSgMWE2UxlBaKK1SWaGwgjGK"
    @"s5bSOQojFFYpjKGwhtIZCic4J1gH4gQxSmEEZw0yCx4ipPb3OWNRNTkNl/yxYojkAU9tYjJb5VEFRRAlLyiUlPL/bYxBjME3gX63"
    @"R1l1uftwj+HRkdm58cMUpsNNa8wv3R+g33n9HWmmY8aTMaZ0joPjqb2xN4ix5m8c3n/wk/d+8L2wsrhgF5cXWDuzzs7ePqQ8MJBX"
    @"u8jsD9E2BEGRwKohqSEkxTilrAqqqk/XdiiThUbRJkFoiM2UFBpoasx0gvgpyY8hTiCN0TBFooc0RZPP4StE1CuaFE3SZlqQQkID"
    @"aIDkFQ158uuoNAGaZKhjTie9WmoMU5V8BiSok8XHHGacs/SqkrIsUAtRFMRgEEiQUj78adOF2WEPBjGWECILy8uMpx5rLIWJNk0H"
    @"wQk/WQf5G6++8W68fuuu9U2DSynKu/eO0u4wnCrU/re333gtTfYf2bWzZ1neWmdvXDOZ1ljsEyFjdnzmkNNudQNBI8YaulRMDg65"
    @"/+Fb7N38gOH+IX7aYGNANJLUQ/IUKWBTQki4FLApUKAUCpUqloiRmlIDJQErAScBZyOGgJuFJUJ7boCKokaJKDHmMNKIEDS12Q/U"
    @"5MM3UNBEk0MNlmAcZafH0soqC6vrLK1vUHUWqJtIbNrd0KYGOQrlHaTanoOixJgw6lhd3+DRrff5xKc/x8Lalt0ZxaQi/+3Nven/"
    @"+ea71/c21lfFTSYTe313FI6Hzc9P6nr14Yc/DNde+rhb2D6PupLDgwFWBRUlmlwvJNUMMc1jrKJRiQZ6Vcn07j3e+OrXufPhu5Rl"
    @"xcbZM1x+4Rk2NjfolQXWgPUBSYEiBVyMlCidGClioCBS4HGpxuEpRHE6pWJKYSLWJJxJkEurnMqKAgEl5qyHHCo1gVeLB2KERk3O"
    @"5cXQqDCKllFo8/5kGXnDo4Njdvf2+fD6bfjwDmsbW2xsn8N1ekx8woglxHyOmFllKyZnV6qIGHyILCytcdhf4c7OLkvTJMXyZgRW"
    @"J9L5+bffvf7fvPT0Bedu7BzGW7vjdfH8/M6dXV05tWm3r1xDuhVjrzR1kydZDKI5fjKPhYJoIkpErKVIgQ9+7xv84NvfZvnMOj/x"
    @"F/8sV597jm6/T5p6CAETPB2gSDHDEiHhYqDUhl4KdFOgnzylTih1TEFDIQ0FU0qpqaTGicdKxJoIJuTDV3IarGLaTCvvhECegEaF"
    @"iVgacUw1h6JpNIyTZZIco+TwUlFLycjDuE7sHY+5eechtz+8zjtvvcnG9hlWtk4TImjO4Nu0VjCiJFWM5nCcMbWKpbVNJqNDdHeH"
    @"6cMH9vwLn9AQ08/vHE7/9u27O/vuw/t7unc8+dnas3608zCe2jpteysr9BYXGE7GOZtIOk8n0dgetgZvlE4tuLJiMnzIm7/yazw6"
    @"PuBf/Ut/lk9//nM0k5qj/X1Gj+6RfAMaMTFQRqUriTIlqhBxBJx6xqGmq5Fj43PlG8d0qHGaB780DTZNcRIyBiSR1GZPIu3D5DQx"
    @"hEiSioDFY2g0h51aCmryoNdaMEkZdvBYGgomWuCxqC1YXFnghfUNNs+d54N33uHRnTtMJlM2L1zGOosihJja2mMelXN+bwwxRZaW"
    @"l7l/8JAYJkynUykkRW/Nek3xsx/evvf33NEYO6rjX/ENunvjBywv9VlaWsEag68nmLbo0KS5ukQhtVlECPiOoz56xHd+6R8hvYKf"
    @"+5v/Oac2t3h45z7j4YAyKAWG0joKW2BTokxKJwV6olQxUGjAJUullkoDTkoqKegloUwWp4bKOEqxiBqMJKwERGKLI6a2sgw5Q0Pw"
    @"SUltlZsQLJaSiqQWnwSbLFYdTktKHEYMqKP2hhQTjSZCPSEQcQt9Lr7wIqbssHfvLjv377J15jLJONCQF6QItCsfFGstKkJRlISU"
    @"6HW7vPCRF2ligzNOQ3R/5ebdB//A7R9PzoSQPlKPJ+KHu2br6lM5vUTABxRI0hYjMjv3BcVjjUMnI179pX+IXaz4C//Ff4lRw80f"
    @"3qBIiVKEyln8eMLxwT6To338eAjTCUWKVChdo5QpUmik1DwZHQKlNJRMKcTjWvynYIoxYAxYiTgDYhRaDArRfNBqLum8CsE4pio0"
    @"gJeM/0xTBulqJYcddTRq8KZAix69tVN0106hpks9bWimY1QcZ689g6m67N+7w6Od+6yfPocYCynNEWDTZkfMuBUxlGXJeHTI3uEB"
    @"5ZIxrirEqPvIYDw94yaT8RdKtYuD3b105uJTZv3seZqQqHzCBE80kuMdkNpc3aSEF6VbVrzyT34fFfgLf+NvkKaJ/d09usbQqSz1"
    @"YMwbr36Hd175Q45276ApUZiSwhXYFDAacSgOcEScegr1CAajCYunkIQhYDXgyBmPMbkqthlEynVImkEebfYDeEn5DMBmNFQDQXMa"
    @"GhQC0n5s8SmDdlpUVN1FVje2OXPtGU6dvwCuIoaEFBXbV59hOJkyenSf4eCQ3uI6IUZETIYqRHIobPGukKAqOgynEx7du0M5buTc"
    @"lWeTJhaPR6MvOA18hqioDzo6GjAejFnYsqS6xqSIw2Ilb2ermg+YCL1uh5033uLm9Xf4S//5z7O4sMzt6zcoTYlNwsObt/n2b36J"
    @"nXe/y+lz53jmi3+Mc2fPs9BdojQlpQRs9BQhUJJw4qloKNXT0YZCAwUNlVWsNG02lDDGY0yeFGMUbJhl4y2eo3gk50diqVUy6pkM"
    @"UxxTHGO1TILBJ5uhZy9M1OAxDOrIzqNjHn74Aa9/+fdYOXuZF7/wx6iWlmhSjnhnrj7Nu0dHTI6P6VR9bFGSYq6PUrtcM8Ccq2bn"
    @"HEkThzu7rJWLVNboVCMhxs+4wnU/mZojjEY52ttlOjymYyxF4ymj4lt4N7VFviGRsLjRiO9/5cu89IXP8PQzz3D93ffpGkOZErfe"
    @"/h5/8KX/DY2eP/Vn/jIXPvIyJjhMHTBaY2NDlTKEXNmAiw1Ohb5Az9hcvNDQQejYQEGiNEJhPSKZJjXYfAaIzWGyJWECkQZLg6E2"
    @"wkQFpwUFlk5SxslRpIJSHMMokAo0OTBdnBZYLahOJdbPbbPz3nWO7u/xw1df5/kf+wLGlfg6UPUXOXX2Ig/eeYvuwhK9Th80tKF5"
    @"dhgrKUUMUJYFdd1w9vw5Ns6fhxSkU1hGyCedhrBpVQnNRI4PH1E4h/qIUcH5iFolSmr5zHwYdzsFN994neHokM/8+I+zd38HJlMW"
    @"yw6Pbt/iK7/y91hc7HLtE3+a1FnkYGcXC5RiKYEqJkQDqEc14FJe+VY8Kg0lgSQZLFYT8BLxJlCYGmtiBuUkYiTSIgUkUaImIkoj"
    @"So3Jk6CWiaacASlMNTGNkRqlSY46zSZsSp08U2+ZNh5f12hviYWzFdErN974AZc//jLGWpomcOr0ee699w7Dw0d0VzcQV6Ip5ilo"
    @"sS8rBmctwVpi9CwsLVJ2KjRFKY2A6qZx6LUCCNORfPTllzi1uo6fTvMLpISJLU2YPC6FHJuD5/pbb/L0i8+x3F/g4NEjKnEUUfn2"
    @"7/0WgvITf/Y/4NLV5yB5Uj2lEIOxBmfze+PAWJk/V7r8vFiX+VNrMc499rnBWIezDmss1jiMdRhn8sPK/HusdTiTOVhrhcKCE+bP"
    @"OZcpUmsNzpl8sIvJ51suZomNx4liygopKgaP9th9+ICi0yGEiC0qNrcvMj46QL1HxJ0gEpAhddt+YhRjYDwcsPvgAaWzYlCcMddM"
    @"acHEgImRQpU0mWBTxPqAi7nUdzFhY8KESBeh2X/E4cE+L370Y8TphKJu6CX48K3XufWD7/Kv/vSf49TmZSQlTq2uUxVVRjZTQjXj"
    @"+ZoyTDnLHk6AvBmK+SMKDR77Wot0oieJ9/xTcnWeZlV6ZkPblz557dlrpMeeS2nGIYDaEtPpQ9XF9PuE0jJ4uI/BYY0jxsj66TNM"
    @"6obh4BBXtNmP2JymiWshi3ZyneXo6ICDgz363QorieAnOIKnVOhYy607t9k8/TQdYzLGEkJmrRDaYaNyJTv379GpOpw/ex4Zjegk"
    @"iE3N61//fba2NnjmhU/RDIcsllX+z1PG5a0zOMk4T5GEUg1OI6UKlQolklNXWuBPA3/UW4t+/0vfVDOBY6zNABXte7WkZFG1RDWE"
    @"VBDUElOBTzbneiFzBLgSQ4HYxNLSMtjEaOeQFJSyKGmmU6rFZTrdHuPhIev2UvtHCSIuF4ctS5jByrwbz549TeksEcVIwmkTkFjT"
    @"UdjfeYSkmo4Bq2BVSTEQM8WCJsVVcLi3y8raKovdPtPdXXqlY3B0wM6t93npU5+nxBJ9jbWu3YLgQ8P+gzsQNZMrRJwmrCaKFmhz"
    @"RBwZYjjXqzi9YNr8ZrYbTMtbz7B4mUueQDCaqCVhbcGDo4Ybg2HGZdRR42hQGs2pp1fJuJA6YrREWzGJkdhdIpoO0WWu1BUQrWNx"
    @"ZZODm3eoxyM6K6ukSY3rFPSW15gcHxNVAItDiWIyhyEtrWoSIXpOb2+zvrqEr4eUJmGS4tJ0ShE9HQML3R6LnQoTmkwBala+qbai"
    @"IlVMUzM6OmRlsZ/VDHVDp+PYOz4kxcTGxhnSZIKkiAOSJgpXcnx0n3u3XmN1aZMY/ZxIsbPYI4rVQNcZbuw85NryEj/78lW0qVve"
    @"4wT21bneTObhSYCpFFTW82Aw5Ze+/YjFjU26NERVUkvYBMn8L6rElJCyIjTKe++/Tn/zDKvXNvBSoTrjljNx0+0tgcDw+Jj+xhYq"
    @"eWWXnS579++gMWYBVvCoKsbkRSuSsAaMNQwGxxgjrPYrSkk4MTjTTKiixxH54mc+y3Knh/M1HSPU0SPG4jTn2EmVKkaKFFipSjrB"
    @"09RTOmUXU0/oVT3Wl5awzYQyNNh2wEoDRUqsL57iyoVnsOJQIlZzEVaop9AalxrW+h0Wyi7jo30QS7B5ItVkTnlWmUMm9WfrPwGV"
    @"Rhqx/B+v7XPq9Fk+dwkWyopEVjxM1c7fT9UxjsLK+jZ/+JVvUlQ9tq++wNAtEX2rFMwoZAYinUMRpuMJRVHOqUxjHaGpKYh4MbT6"
    @"hBkxO2OQsQL1aMRBM6Vz9SKVJrodh3HRU6WIS4mjg31MTBREypQx+CJFyhQyXJAiZQwUqnRF6KREqRHb1Jh6ymKnYrGwdEJNFWqK"
    @"1FCmhiJ5nAY0NFTG0iu6dF1F11V0XElZdKiKLlXRoVuUVA6CREQtYEkyU1ecBCOVk2p/dsCWVcU/eXPAsfT55DasO89yx1IVhqIq"
    @"KMsCV5a4soMIbG+f5oP3b3Hzxi5nn/840+4qo+RQ41Bj0JweZT5YJcMdKeWDlpPdSAq5OtUTHYIo7Q4AUsJZw/7uDgTPYunoOtAY"
    @"MGUlVBLpSODhvdvU42PKpBShphM9VQi44DNRogkXPS40lEQWTKBKNVXwOD+lMpElAh0NOI0ZZFNPqXkCkihlmlLqNOf9zCisCOmE"
    @"/42zmsMoorZFYuVE4KoGq/nQzLxEpKgqXr035ru3J3z26XVOdcYs9Ls0IZHUQsxIrqRI8g1LCyvs7xzxjW+8yoXnPo5ZP8O4MQi2"
    @"lbLYDG1nPHiGtSFGEFGi5JcERVJARfKObGU1Zka1KjgSsZmyfmqTZ5+9RqmBjoUYEqZTWCrjsWnCrQ9/SD05pkieSgNFbDIpEhuK"
    @"9uFincGxFjKotKYrnjI1mDATU3kqE6kk5s81V7MWKFvQrdJARaAjMUMM0kpaZrIV/aPSm3a1MxdgEMh1xP4k8Cvf3+MjT5/lqWqf"
    @"jYUFQkzMokg7eiRRXKeEouB3f+8PWd++SnXxaY4CRHEkMagYTEtBiuY0Mg+8ZGh+JqxJeUsanbGDac57W6FNvSNOIAXP8vIincJR"
    @"SMKRBWquY5SuidhY8/ILz7LS61CGKR1nadQjKWKBpEJS6EiWi5dhQjfWdLWhq5au1rhQU+qUrhQITWbSUEoFlwJOs7S8g221O3lF"
    @"58HUdpWaObT7BAMqj4WedqW1KlDqcolf+foPWTl1mmdXPduLLmdLzGQyc00EqpallW3+8f/9FSZmicvPfpzDVBI0kfKZi0nmRFKu"
    @"mXdTPdEvEUGSYMVhMDkspUSWlp3sFqOJQoQmBhxADIRmSmWWMCkQ/Qhjo6cSxamytrxKx9l57C7xVHg6GqiSp0OkUo8jr+puaqhM"
    @"yN8jgUoSRfSUWlPw2M/jKSUgKKVESvLqr8gTUhIoJGLRvNJmI/0v5PptyGkP46hKt+P452/d5wO/yhfOGS50JthykaBCVvuYOXHu"
    @"Q2Dt1DavvvoON28fcuGlzzAseoSgGDUY1Vz96x9RWOQZyCq8LG/O4jsVYq785jIao6nVMiUcCZsCC52S/d1d7t++SbcwWPUYFKfN"
    @"GBvGLJaO49tH2Kc8pcQ8kDQYNfgEmEwwdFXyYSzQo8alCV01dEUpTIaUK/Go1hiT11FlIoXU+WOmdCRDetLG+nZtEk2GpfNZYPMO"
    @"b7ORzHrJyXpWT1U63typ+fL7x3z+Y1c4X+6ztLDIJDRt8ejmQoIQAisrG7x/54A/+PZbnHvpM+jCKaahFcumLI+c/S3yWCVuEjg1"
    @"7Q4KCGClnWCNqMkkjJiEDSlnPSZjVQ5FTH7vfcPWch+bxhiT6FQdnKGmimNWK+Ho4V0mx5fprvWp8DTqcxltBJVIQiiACk8pNZ00"
    @"oRsndLF0taGURGFqSnFgPC2HTyVKIQFHoJS8Y5LEJyYAIAhUUmeVM7MV9eRijGKwBJwYDr3j/3rlNpefvsRHOg/YXF6jiWlOn0ay"
    @"FlVjouosMgoF/+R3/4Dliy/Q27rGsTdz7kFnO+5HIBBpMxsDEBMxBIwqJqUsi1RtRQFZK5S1R9qq+xIOxThDjJ6rz1xjfa1P8jWF"
    @"SVRlgSvwiAlU1JQSWOoVVEzpmkTNFCeOIKZVWxq6BiqafA4wpisTSgoKMmbfcQ1dmzkEkYQqdEhtpRuy1FxclqXIYypRASdK17j2"
    @"Z7PSIa/8xySOgCQldhf55W++T7m4xCdOBU4v9DMtOavKZvmgKtF0sIvb/OqvfhlfnWL78kuMU4GkhCXOTqIWU9Inzh7V9tBNOZ0k"
    @"5tVsUgYrLbSCY50nCJJSFpEJzMBykYQPDSmWFFZxmogacdZC5SJaj/jkJz7G+toSJk3pVY6pU3zy+RAWS1KhEsG18b00NYXxFNRY"
    @"6xHxFBLomACmwZlcrHRMjv0AHTyVCFH05IhsyYtooDIB2xLshWQWTpR5ODIaqaouf/D+Du8fR/70SytcKEfYTocQZtyFzUe8QBMN"
    @"ixtn+Mdff4vrO1OufurzBFOhMWLaRCCDI7MVr08wiln72q7oDMVhAWfy6WLa5N+gOYPSdKL4Fs1ogkass9TjEYf7NdXVNaRpMstX"
    @"lIZSGggTHtw9ZGtthUtby5TSUMgUcY4UlaQRxVCJoTQ5oymoKcTnsOMyhlPgqShQmZJBV0MhiUICCJTiqSQRZjnKPAYZApo7YCRg"
    @"JFGaRDNXTwtJE2XpuLPf8E9/+IjPv3CBp4oxK0s9Ymgy6NZm7kaE5APV6nlef/8B33jtfS6++AXorxNCxKRWrd0e0+mP6I+TVnJp"
    @"VLGtVtWk2W6IORSJ5toBRTR/ZGaSS41ZMJYChbPs3L/HRrlKr2No6gYNDc5JwBlPx0YOdm6RxheozCJWakqZYKUkmVwJgs2tQ5Iy"
    @"KS4NJTUFllI8ThKOmhKDis+iJRGqVsVgJOBsoDSplZ7LCZIjglEojcNJzoq6NuKtR3FYjRixTJLhH333fZ66cJ7nFmpOL5dIDG1V"
    @"mifLaqKJQtlZ4cOR5Vf++ffYvPgi/Y2nmPicHspcJT3HC58g03W2G1JqsY6Ipgga89+SWlEwirYFnhGba5nZWUDuCkoCzXTMU1eu"
    @"8fHnLyDNFGczBO5EA5aaXgnHuw+gPqZbrONMQ0eUQCCKtgLxQGUyVGHxlDbkNNR4KuOzvoeajrGICYjJVGZlwZn2Z0ygNBDVPJFl"
    @"quT1WxmbpYcEKgl0TSBKVi/bqsevv/IBo94SP7mlnOk7xBREjS3YlgXDEWFqukzKTX75V7+K9LZZu/QiTcrnh3msS+tk5Z/I6J88"
    @"hPNAZfAhM12SMpJpZ9CEtim0QkqZq86y+vwonMGKUlUdJsMxslQimkAEZ1KglISI59mrVzi3vYZJE8oSCutBFauQyT4oxFHgsSa2"
    @"iF6DlaxWdkjmb8WjNoJJqJoMxpmsdnDSUGGJkuYiJtpzICbFScxpHkolU7w0BBzSrfj2zR1e3ZvyUy+f41w1ptft4mNEjZtL0yPC"
    @"JCbS6hn+yZff5MFh4NrHP5rPkpDaUml2uOp8EZwM/JMTkDSrpG17BqC5X6HQmM8qVYyx2KRoykKG3NWTO3ociQh0q4rxcMhDmcDW"
    @"JhawRnCaAtZGVGtOn96kLAQnKcvExc8Ps4xCatbnmIB1ASMNRmoMJktHRHGiOBOIJuYdoIozwowfKkzC2ZnIOkteZsCyiGJNmms9"
    @"nQmIiSwU8PDY8utv3uZjz1/hcuFZX+oTYk4QVCOJSBIYNSVp4Txfe/sBr/zgNldf+Byus0zj4zzPn+X6PxrzHz98Z4WXpJS7d1LM"
    @"jYaqmJjBS6spE1cKblbba67A56mq5k6hTlFyuL9LZxQpP3qK2ued41QCxjQU4nl47yHTC2uU64uZuTIRkswafrAoViZtPI8453G2"
    @"wZoCwedJIOAMRAntAEMhuQUqN1jklXOCJqZc9GrbC2ZiGz8jYiKlBJCKv//9dzhz5jSf7HvOL7qsQJPcrwCBZAyjqIyrVd7fj/zm"
    @"119h+9KLLK6epvY5dZyTlnMVdUtztmfACe15wrppCxDOBtumRJUShSpFiJgQMK3GyWDbEKUYkw9hm9paPEZi4zl3cZPKROqY0xCn"
    @"GnES6Fnh8OEDpoMjqmIJQ4PFg809ZIl8uFgy6pfxjphlgkbnubCVhJOQJ6CVsmRaM7WSwog1oLGdgFZVPPtnrQQkg0IInm7X8b9/"
    @"/w57sc+/fd5xaSFQVQWTBAZDNBEw1KngKPbYM+v8yu//Nr3FM2yfuUJI5EMTPSFwWpuAx/P+J3bCjF9OJ183yeSY3kL3LkZsCG12"
    @"lJAY27bciGnFa4aEac8QP53w4gsf5eJ2h9iMMGQJpDEErPEUhRJoKG07UBbE5BXrTMqho22KFtM2XpsZDRrAxDb9iy3lmHI4mrUS"
    @"mQQzZRuav18iSH4vJuX37UOBbkd49c6QL98Y8MeuneZKNWV1oUA04FrGKXe0FOxNC0adbX7zq68wGsOlyy9icLiUKFrmbVa92seE"
    @"Bi4pLp18bRY2XGpXvMb8PZp3qk0RGz0mNRmykZAzwtngk3+XnYeiDGKKWEaDMQ8PR2AqKlGMBRdiwFiIRD7+yU+wuXmKxk/plSYX"
    @"IOLnOLBobOUXWWYhppVftF0+2nLfCXJWIjl8JaNzFDO1jxnRMT/22q/n5M3gisjexPL3X3vEx56+xMu9XdZXexA0p3BEQjKoWh5O"
    @"DKPeWb769g3eunGb51/4PN1ikRByGjivbn/EiORJmE+f3AGz9FTTycpOCadKoYmCjPPbNtORWWGpzOGJWRqrMS/OppkyHUcK06OR"
    @"DF87FcnEhxVGkxGTegxUmYazEYOQ0iwkpPaoyepLMYkkuQ0USTldlEgyhmg1N3UkJUhs2yZmFW2b/rWwsraH4uzrCaU2PX7xW3dZ"
    @"Xl/nExuRc8uGNAPfJa/7ZCwHY+GgOMV7uzVfeeV1Ll16ntXlDZJPFC0UcnLAPjkBj39uHv/6YxOg7QS4JLgUsSlSpIRNEYm5ozMP"
    @"csjK7TatMG0BpymSUqC0ljt3brDMKgUbTBPUTYMrOxU6FFxhefDwHoNzy5hzW/mflCxynZPi8w7DOU+EimZVGhBJBMmQQoq5QSJK"
    @"7rGa8bgJJczZgMcmAlpFM3Sqglfev8fK2XP8zOWSi70JsbOI+ow8CoYkgo8wlg5H9PjNP/wdTq1tcX7zIhramD8/d/XkgH1iAvgj"
    @"MyHaLsqTCdDcXKg59ucdkKES06K07jG3GTvbbe35YI3gQ8Pp06e5dvU8yQcMUDiHw0rujxJh59EO0V/BOkcyJ9r7fAS3OTF5MCVJ"
    @"HnijRCvzrvgobRd6S1klAYsliCBEGoHagCZ5jFRh3tE+DpELq44ff+kMm8sdLvRH9BYWaEI4YbaSzTtOE6a/xO/+3rdQD9eefZYC"
    @"Q0rhpH32CYBTnyi+lH/RH4lWsCXz1ttswUDKuI4jUvDY+SD5HJrVCUayAM2avANM6zoTYmJ19RSu7JCYZm7EOlwUQ0AY1jWrm1ss"
    @"r5+iSYlSDL598aipzRzy6g4CyYAn0ZBxEi+KOiEZYSowFUHUtANsyLYWObeqW+pRxbSsQEszWkMdldMLiX/9uS4xepztMUotE9UG"
    @"QTNDZ6sOt+7tcffBLh95+uMs2JKmBQ9nB4v+EXF/BqDNepb18dpgloY+psSLqpRqcdomFSnhWvHY7MC1LXweH6vnjMwKKHDWMTg6"
    @"YrfjkbVVQqwJMeKisURraRCefv55TFXhNYuLgpI7zeerpY3+ogRRogixhauDWBLZa6HGMCLhMDn0iKMhZrk4hrLF6nMIs/NCbEaC"
    @"Zw22okWPmhPONe+StkFEDF4MtSpF2WGp18OmHBrmyII+WXDpiXjxxD9BHktL5zYHMoezkypOhZKcCUlKbU+DUtAyaO3hnAn6Fj6f"
    @"Oc+QueXSlRwfH7HnpijrZOBWcNFHGlWssdy/d4/z610uFat4jfiWkchIZP57nbVgLEkTjVi8FBS2R5QhEZO7UKSgBhqZ227QYFE8"
    @"NRbHSasnbQfmfG2q5BSzqIhJicG3EvRcXWYYwYBJ1CGx1O1SFIl3brzPy5efo9D4GHH8+KCffDbXlcpjUzPbCfMz46SDHzUUmj/O"
    @"aWnW0hrNiUnuzEgtTSnzDtKZDRCa93kzruls9tEgQBYZu+QTjYJ1BYO9RxyPtgh2gyZFfMorLaZc7KjkAfIiNKpMTUVNAVpmmxdV"
    @"xiqMcUxoD1fNzOiUhKpnTPHECpvBHNqWptY6RvS4+7BmaaHDSilAaJmw2aA4INLELKH85DPX+Mp33+Hmzh2unj5DbAK2DVdPhJ9W"
    @"1XAywO02eSxVPdH3p/kOEBHKlmAqRCk0C5ndTKoiuSZJqu3vbV85JdQKRgx1XfPM0y9w+fwik2kCW5ISuOQqxlEYi7I/GrXhwmE0"
    @"Uqslis3UXi6ziDhGqnQxTCmZSoWakok4JmqYaMHQdBi5k05yLwU1gUYKJpSo5LMCeZwPyAupX/X47jsH/OPff4uNtQX+9c9f4cLp"
    @"DjGeCKLyKrN5t4XEuf4qz1+6wFs3P2Ct32VzYQnxgfQj3Yu0xdTJfpD2DNCTkCVPYnLathuVYqgMFCiVtAdxjBSthtZq5gGSxEzj"
    @"5iM5Z40xn4PD4YidPeGpM8skDRjbwYnr0EjJQZO48tLL9NfWGNUB13PZRydleDemmZzbMhWojaUxHaaUJLXUxuHFMNWCIQUDSdjW"
    @"HsarY6oFQSLjjBY9ofWReUoqGApGQXj+2QtMponfffU2P/3HX2C5I2hMWewsWYgbUpF/rml45vQWx+Mj3vzwPX7s2efpO0eKaWbb"
    @"8UR818dS31nAeeI5pdUnzYJWojRKJULZ9rMVmpvL7ZywUUQyyqvS9gu3u9o3uWE8RGUwDmixQPRDGq+YZBKxcIxSwaAJPBjVjIPQ"
    @"pGznNVWhxlLjGGvBCMOUAm8qGhwjCkZSMpHcCD0Uy1F0DGLFQCqGlAy1YJylugwpGWvJuH29CQVjSsZUjCkYU9CkRNcavviFazw6"
    @"nPKtN+4xTJYpBVMqJjgmWuKDafWZUDaBT124jBTKGzeuZ2TWpmx7APMBy3B5fj97lO1z8+clZYGBZO4j8xwz6LnJaLB4rEBpDNI2"
    @"GpaaRQuurYRp1aFRBWNKdh7tMJmMKasetTiiKM4nskuUrbi7s8faxgZTHKMojCgINrtEBQVPpKsF42SoTZUHnwJPwbj1WTuKFkkF"
    @"02RbF5XcqT7NWjDG6khaojojw1vJoZjWwsbRiGMYlaXVRT7xyef4zndeZ319lUuXT5HUI+qwQTA+kUIGv0RyH9kXrj7N77z5Bm89"
    @"fMCntk8TY0M0FpP0iQaOudBrljXpCTH0uOQ6tchtnohM4hcmULpE4RLOZQm6FW07O0/0oGJMhiaMpQmRxVOrXHzqInUTyBSO4sah"
    @"YBocqepyf/+AS3VkjKPAMJQOSS0pJXzKMkCfKsZaMKZiKD2GdHB0GNBlqgUjulh61OTSXBRKHLWOaSSv9kCnbSQ9oSVNW/LRyrWC"
    @"sRw1woWnz3Fv75BvvXaDztoiKysVUluKWjGTgA3gVDCFkkLNU70OH796kdfevcXZbpfzK11CrDHGnmRE+lhO9CNF2hy6aM+mZDK8"
    @"XBqXBWkmUZiQxQjW5659AtbkkGtmPkLS1hsiiLOowMLSCrVXxpOA2gJnO5gGxzhahiFR9BfpLK4xjpaROkbzeF4ykoqhdBhqyUQt"
    @"o2gYaYexdNoQUlBL0f5MnqSRdhhRMdIOU3VEyYf0mJIRZX4/+1zzbhprQUpCVMM4dRjGxAsfexGpLN979T2mA0ucGuJQ0KmBaCiM"
    @"xRmhskKKUz59aoOrG6t89eYHDEOkZzUjvia2j0AhoUUzf/QR/oWPSwlUNlKS8uc2YrTBaINtkWMrqX1IC8vPFNLZT8lVJZN6yt17"
    @"9/ERfMyghamTMkkle5PAlec+gltcZWQ6DOkySgWj5BilPFjZRyGnnhM1HMWSUSoZSIcJBQFDo46admJ0dm4UTKREUmJMp91B2Zeh"
    @"pmSqJROtqDV/3IgQMYzFMYl5d7746Y/yYPeQ9354Cx0rZpKQ2Iq3aOm/wlI4i4mBzz19nm5p+Nr1WyDQbRm2olVblC2lWrWkTymx"
    @"fSQqk+bPVRIxNlFIlnAWLk+iMwk3FxUbCo0YPE5jC0vMrNQgqcXagqYJDAYjEIOPmYI1npJh7DBsLHfvHzJslFj1GVFwrAXDVDJK"
    @"FcNYMtKKMSXRdJhqwXFyDDVPzjg5Qsq2j2O1TLTMB6bm86FRRxDLNDmmyTFJjqk6JuqYpoKplvOveXL3ep1yVjXwysraJs888zxv"
    @"ffAB93f3sm3aE3l77rgsXZbBrInyE89e4uHwmG/fe0THaRYS4/NhazRPgmknpD1483Mnj8okKkk59ZSW0SNQmERps22OSWnOexhi"
    @"Pg8eS7FjS9YMh2OKqovYCh+zs6TzpsexVgTT59HBkONpoJYOjUZGGgBLbE2KggohVdRaMZUuI9tjKF1KrZhqj6AltToSFdPkMcbm"
    @"DKHt0cpuDwWBikScExbMGzAshpKgjqB5UoImiqD4iefq9lMc3d/lzffeZfWFl1hzVW4AfKxTRtq+Lg01VxYKfvzaOb7y9oec6Ze8"
    @"sN6HpsYJbQ/CyYE8hyf0SV2QqmZfC7FtAj3bLb4NUToX4SKGKAkvQpDsxjWTtY8nYy5efYYrZ85SB1BTkVLCNOKYUDLVgt39AyYh"
    @"MfFCEy2NltRatAYX2c6llioPZLJM6DJSxyDklv8kjkmyeVVTMm3z/ykFjTrSLETNVn3K3j3TaJkmQ5Py89nXM/8NMVjMVHCjiB0F"
    @"Pv7Us8QA37t9nZDiE+7k2hpJiTO4ymF8zWdP93n27Ca//8Fd9utAUSlGsuSlMG0Imq30NjRVJtKxad7jUFnNlgnqKYzkDGjGErb5"
    @"jBVwIhSSe5KtUayVE1AwwWRaczwakcSQxOYehCYpnophA1efu0a1tMqjUcMkGpqYPXVqChrNg16ngigOn4RJLGiCZRIsdcwmGbWW"
    @"1KlgSvuzrUNtoxZRpZ6FmVTSqKNJGSeq2/6tkGzLBidiMLip4iYR2yTwnm7p+NiV57n/cJ/39h4STdsGO7ODn5u9GkxRYFLDT1zb"
    @"otd3/PZ7NyFlqaSVSEVsD9nYhqA4D0UV7UMihRUKoxirOANOPIVtJ0BmmL9S2JkZbWvsYBJi2jJQCoKP7B8ezbtrNFnMyENDgboO"
    @"akqGdWAaLGPtMJWyjdUlU0omqWCSDCkJKVl8dDTREpIjREuKhqA240LR5UFti7igWTEf1LRtohbfWgNnS7H8ca2WgMVEi6sTbhop"
    @"JgETMzOVGs/ZlRWeP3OR7394gwfjQ9TN6MCTJF4A6wRjlVO24WdePMO9ccPv3dqjU7SFlnky+ymljf0ScqZkA6WNVJIFaKXENsbn"
    @"n7ES8qAbcFZxJttpmvYMmGG7IkJRFDza3WV3fx8xBSGSF8jQK+NkUdfj4d4Rx4MJWiww0IrRLJRQMUoFEypqLQjJkLSgTi67DSaH"
    @"aokmm90JtaCJjpCKtgm6mE+A1xMPh6Y9nJtkCTGvfh8tKUERIlXtKesGG9OcRBEcPiZeOHueU71FXrl+g0EIJ2DSYwezoIhzmOh5"
    @"ru/4157b5mv3d3ll17PgBKNNG8ezbH7+fpbni8dJNg2vHktPS5Ows1TWZUdfZ1pFx2zw5cQX1bSNEv2FBTa2Npk2AT+bgCDZviuZ"
    @"guPD45xduA7T5HK4aENPjt15NScVmiRMfTbBTskRxaHiMruWWuAu5Y9TyippRQkp+7UFNdmdNgkxGmIwhJjVa1n6FyinHhNjpgXn"
    @"7anSYkbw2SvXmIwj371zhzjD9NPjgE420JOyIMWGL5yt+OzZ0/zGO3vcmjYsuLapotW7ZhFxnEMRs4eV2D5o1W6ZlszaKbCYrBhx"
    @"gjNtYSatgtoqxjnqGDm1tUVvYYnRtCGqUEfFYPOqHY1rrAr9fh/fQsiqFp9y2AiarXx9NBliVrK1r1oUR5OyU44mMmjWOtGmlF1m"
    @"s3FrIiaIUUixfT5m387QruCyCbiQdTY2zPSebaOGtgbdrR39UrfDp69c5vq9HX64v49awaa207LtEzVkJy1xBpMCP/3sGht9x6/8"
    @"cJ9BquiYGqseSw4p80crcndzIXI2ky2E/L0aW62T4oyjLHJHvDExT5K0cLVolkUWjmnjmTQeKUtSa3tpbNEjRKGeTLn41FNQdGhC"
    @"zI7jCLFd0SEKMUo2R425JyqlrHpIZJPrGQOUDVYzy54n5DE5RARitrk8eSQkRDp1oFs3FEGzoqw15tY5s6VPqBxq33B5fZUXNs/z"
    @"zRsf8mA0yfi7tmbbj32vNRCNYcMe8+dfPsXOVPiNDw+wUuC0JpmA4JFWxW0kZGscCW0BN8OCEsYJYjXroSRlfY81GQcyGRyE1rtU"
    @"Tv710XTMwfEh3YV+RmBTwng1pFmG0njGPrazk3P/pIYQ88GrWDQZSEJs465iCHkqc8NaSFhxecWm2QDTdhbmyckTkp9LCSREuo2n"
    @"52s6YZpl3zNG619qyqEIhuCFj146z6rr8rXrd9lPubM9m8E++WYl4dVyednyb724yjfvH/HV+wnrHBIDoq18UlNGO02eCBGPmkiI"
    @"TauJyvb51kJMDSIJZyRPTnuHQTYRTFnAYA1qDUfHx0QUVxaIm90rk3JJLGWXvf0D6uEAwbY++dJ6IydSTEQfCNFjypJ6OCI2DdYI"
    @"MXq6nSXElvjRMSFEiIEUU56A1IYkFI0RTZ4UAlEjEgJlDHRCTdd7XIiIBpLJqmJR5l40esIZznvHIkpF4AvPXOPg+Jjv3n5I06aB"
    @"2Rf6BO8XMeAcKU754rkOn768zq+9d8CHx7na9VGQWfiM2jZhJDoSEG0YjhPdhTIXkc6BSYzHNYhS2IRKzPcZzC5GmBkIGcF7z+bW"
    @"aa5ceZq68VnRbW2GrTVl4vxg9wBiFjPF2Nq+t8bb2a49kpLSWVikGY0I0xFG8gT0Fpepen0GD+9B05BiFqQSIxJ86yaVIPhsaJE8"
    @"JtR0vKffeDre4x5DEn8EpPyXvolEUvRs9iq+eOUSb9y5w1v7E0RsGwNnTd8z8/CQ7x7QCX/m2VVOrRf8Hz8ccTf0KOKAcVB84/Eh"
    @"4JuIbyLWlgzHgcZ7Lp7bpGkmbaop7B/XVFVJZUFjnZUQs/sUZqII1QxHAKPhKLe1isW4dgIMhugjTz19lf7iMr72mWNOAmrQ0Mbp"
    @"CCkq1cIKYTpmvL9LaTPWbsqSpa1tBg/uIccHFGKQEDC+QYLPWzwl1HtoAqZp6NQNXT+l42sKH7M1TjvJj1Nlrb3SY63yM8OmDMap"
    @"GFIz5YXNDa5tbfL1d+9xZ5LmF0nE1kY/xZgvY9DccrWhx/yZj26y44V/+v6QkSmYpMTYe4ZTz9HYczjy1HS5fuuI9bUeF7ZXGE8G"
    @"iFV8MjzYG7C6UGJn1vtZ35ft9OWEbzbWMh6N2D84yLJMQ+64NMbmJmMROt1+Xv0+KwFmB2T+4/POCD7QX1xBknL08D6VGGyIpBg5"
    @"deEKaTplfP82JSGHId+gTUP0HmcMHWvpOcOKc6yVBSuVo98t6PYKut2Kfq9DUbgT9dqT8oU/0r4giiWJhdDwJy6do2Phd6/fxWPp"
    @"97v0+h16/S79fo/eQp9+v8dibwnpdfnsqYKf+8JZ3jma8pWHDmuUSYCjJrE/atg5nPLmO7d57fUP+cynX2Khq0x9hKLkYNBw7+Ee"
    @"T22toCkRsK2KpNXNzhrKU8Q5y8OdHXzwGOcIqljncKPh+F3VdK0oO3pvZ0+qpVMsrUmWTsTs/KdtP6yqEqLSLbp0l5Y5uHuLzYtX"
    @"QCK+nrJ++hwHF65w8OgexfIKRX+B6WSMcSUSPOPjffr9uzhXUJLJ66iJ6UyjkCJal+w8uoOkTm6Clti6Xp3YkulMFjnzMm37uAJK"
    @"rxB+4rkL/Np33+FLb5d85MIprDaZp50VSartCrWYlLWsrtvh1z8MrBfKpYUSnXi8JuqUeP/WbUK3z2c+9SzHe/eAClt0ee/6dYZ1"
    @"4KWL29TeAy5DD7HVuaogTvCpwTcNq+urXLx4kZDQZESmyb/rJNY7GuO1stPT49FYpqMh/aZGnSfG7JUlqbVgzNPJpLIsndpk/9Z1"
    @"ju58SOfMRYhDjLFc/djnef/73+Hw5g/pr6ziyh5adrCuNcm+cycDWWnWjztz2rQ5i9A8uJvrG6Q52Pb/cg7MVDyiNLHh3FKXP/nc"
    @"Bd7b2efd6zez4ZqRVskcc/+BPGn39OKqIy0KxzHL4quixKcClR6mZ3juuSvYtMvh/gCKCnzga6+9w9ULW2wu97l3MAQsbelyYpFg"
    @"LHUI1D5w+fQ2i0vLeFDKUkTYcQ7/irN80ZQdPbV5msVel3p0TFX285/XNqHNxKaghDqysLLO0Z0b3H/vTS6vrFMZQwoNZbXAMy99"
    @"lOtvfIc4ndLv9XMs7PbpXvkkPSN0jaFQmTdku/YWJcusFyvnpzFmdd1jJ8CJbHAGJc++NpeHG2g8L2wu8/EzC7k9asaCMSuUWgNY"
    @"yb0CUSBpTfKRse9T+QFYwTpDWRV88uUrLPYT927fJNKhcI5vvX2PGw8P+I/+wseo60BSm/P+dOKxqiJgHcPRhKLT4eBwwGTqKZcX"
    @"tWlqkqZX3MUzW99679E9VJGFpVWWV5a5e3yE7a3nDCc080o0C1UjRbQghuUz59m7d5Pd917n3HMfx0dDqgcUZcnVlz/N5OggC3pT"
    @"VpQJEZsMSRUvOcW1ekKNJ7IO08y7apT/r2/5UJa5kauGGp+yA4rSIMYTTcKaSGibwS3Zgzp7PuT+hy6HpNLSKS3dwlJaMNN9BvvH"
    @"GTpxJQePRvzD3/wOzz1zgecurHHr4aiV7LaCL7FoyoUsIhwNjxEjPHzwgE998tMksTJuGurJ+Ftme3Xpa4Uxg8JgRpNaf/j2mxRp"
    @"Qj0etG1HofVbqJHocTGBeoJvWFg+xcrqJgf3bnPvg7epCosI+HqMEWVxdZVet0e3LCmtpSKX5zP9/PxGDmmtl3LHR8uHn8T5ecbz"
    @"hOiWJ0n0uf4nrz9aXY8hgRGSsXP3QsG2zrttl4mZSdxse09CIjSexnumoWE4HTPSLrgS18D/+n+/xrAJ/Lkff4GDwTjfImhbacH8"
    @"3rJs+lSHwGB0jGhkaWmR1dVVnXg19XQ8WOxVXzPnN5bv9UreiFF1eXkl3b/1IePdO0g9mAuLRGNLMOeiKvmcUsaUWD61SafbY/fm"
    @"O9x4542sGEbx9YRmPILokRTyABoLwmN2e///3uT/08nw/7pnsvxQWqeT9h6cVixH7QPHoynHo4ZhCPieUvoF/t4/e52vX3/If/gz"
    @"n6FfwmDqiVK0IuVWSSgm30FQFBwOBxwfDTh/6TKf/fyPMfEkXKXj0eEbCwvde+aFa+fj2ZXy72vwUi2s0ukv5jb/ZkxoprlQiHmb"
    @"ppjviZx3hfhsQbO2dY7FpRUefPgD3v7u1wjjIV3jUN8wGQ6Idd1e/BDarsj0mIlqOjFkneXo8+uvTp6b3TembbNgSvrYFVl6ck3W"
    @"/LUeN2Ztv//x16M1kdXc7TPvmEm5D2IaA/uDCXd3jjkYJCZHkf/pV7/Ob37/Fn/9Zz/ORy+u8GDgwWSVtseQTEaLPAZvLKksuHH7"
    @"JlXZIeKwRUGTlCgq08nh3+8vdKJZX1mQ85tLX0qh2SsKZ7YuPqOXn3meqnSMjo9wrQdm8g0aQu6XjWF+r1eKniTC0vppTm9tMzx4"
    @"xHe/+s+5d/0dQtPQ63TpVRXWOsTYNt18fJDaW/YeCzezAze29wCcVAOCzuHt7GMa259P6aSzXfTJy4Z03ioz610XTu5cmJlA5d1g"
    @"XO5sX+6VbK52Kasur715j//+F7/Bd27v8bf+4mf5sefP8Oh4CCYLkWNLNIVWHR4oSLZkOB5z8+Z1TGnZPzykt9BTb6wZjo/2ROsv"
    @"lYURZ0TsZ164svcbX/nB36kb/uv+ykZ4690bbvP0Ji4E6sEhrnRojG3z7MycOnthCkoKDUmE3tIGF7t99h4+4N03v0e34zh99iIr"
    @"G9v0FxexrsCKwQBO7dwtxSKZR01p3mE567EqRKli1uOXrTmGMQlHmN+iVEikINCxmdMtnLZ0YZPRTFvkzEcbnHFYGyikyDQjEWNm"
    @"TX9KTPkaqoPBiLdvDfjG9+7wwd09Xr68zn/6F79If6Hiwd4RjZR4LYiYTKXi8LFl9nCYsst7P3iVpInj0ZjnXr6Kuk4MwbijR3f/"
    @"zqnF3p5z1slwOJDJaMLf+oVfXX/1vb13u4blm7c/lL0HN+Ti+XP45OitnCKJyfaM7ck3w1dEzHyFpZkIyVqayYiDh3fYe3Sf2Iyo"
    @"bEm306esulhXtJoZnZvjZYO81shVaGV+uX20aDtTjMYWdZzl860cpJUNzvx5SpsxfGNC1nO33g203K0VbV+jvfa2dcLwUTgcTNnd"
    @"H7JzNGboE5fOLPMnPnmFl54+Tz31HI5rvGQBQUOZBQVaUEuHSXRMKUhVn4PJhN/4zX/K2QuXWFzd4nNf/OO6N64Vk47uvPnNay9e"
    @"3thLFlwISZdWV+2f/ty13Q9uf/1vjabm76ytrYXh3h3XsYZY1xzt7rK8cXoeg2m7O7KE73HFccpccYiUnT5bTz3HxvYFmtEho6Mj"
    @"jg4PmRweEYNvpyu/lpL1nU51zqMayWCeEzKO1LaEZlyldTlvreJnA2jbG1qteJzEFuUiT6xk0tyIti1MmawwJrU6/0hhhIVul62z"
    @"p3jpI32ubq9xZrOPNIFHe4fU4hCT+W2Pw6vDS6ZV6+RoUkFjCsSWvPK9b7Cyvk5/eY0z568y8RpNUbh7t9/5W8v9YtdYZ8VIdM4Y"
    @"pvU0fv5TL9kvf+ft//Hrb+/9m8bJT25sbseiLOxKUfFob8joaJ/+8iLR+3m3Y27Mtq3QVrEzXzUSoc6OWNYW9Fe3WTh1ni3avD9G"
    @"rLHt4IBtFcqzCG01X1Ho2sGyMbvnOgM2BCojWZWsCTGZKM/CqIiRbCRStBytMwGjeUJK40+uxp0rGLLSwdqcXJTO4lyBj4mmbtg7"
    @"GOJbA6iUNNc64mi0oFaH1yLfQ6CWKRbTWeA7332F3b1dev0lVIWLT1+Nu/sDl0R/5+jh7f/x2nNnbEwxdrtLOE3ZW3Npoa//2o9/"
    @"St5499f/vYPGvV51Vzc+vHM9WfVmbWWN48EOKY5ZWl0jNHG+Smc+mhmpjCdkibTCp5gIvn5Mqt1efjYLQa0VZNOufttCubHlXDMN"
    @"JJl/JdsOeKHV3yjW5nBkW+NvIwHRfMmzaTWbjqxgm+pMvaCtxUK7I0yWsYAhTRVJTb4zzRRZbJXIInUpsuu6Cr71hcxXTRc0WFyv"
    @"z6tvvsobb73GU9deoK6Vn/yTP512xhNTLnR33n3tG//eubWeOCMakqHX62GkvYSymdbpkx952vzYS5cedml+tur0OP/UMzTYdPf+"
    @"HU4t9RnvPWL/wR0qa3IbXcyut0Im0mkNjfJKTie3oEorXk2+1ccFTHuLdtE6ShlRnJW2sSjOEUVEczVr8v29yQnR5g5NjzLVhCe3"
    @"TXljc9+aKWjE5ec13xXTxKKVvrQhg/bacrIJ1DgaJtFSJ8tUHBNrmYhhiDA2+eMxMBbHmIoRWRc7TiWh6OIWFvjum6/z2ve/y4Wn"
    @"rtDrr/CnfvrfSFp2SCrsPbjxs2Fw7+H57XVT+5DKqsPKykq+wFpnva6S4r/zs3/C3r5z9xtv3Z38x2rs371w5TnVZpRO9StjxbGz"
    @"t8vO3TusbW5hjWlh6jRf+UZO7qc3rYfazNVhZr6nLbYkmTydt/hr0tZv+aQafuwK5Rz3Z7eyzm9wFaK2TXIm9+Sm1hRzdveZaVPp"
    @"jDq11pMpu+HmW2HzApJWPjLr8VNpQ8/sZu02/ARp5ThS4rpLND7w9W9+lfdv3uDUxlliKrn69LOpv7IiDw+OxJD+o9s/fOUbH332"
    @"ko0QEcNCv8fy8jIyHg+JMYeMpmkonOW733/H/Q//4NfCziT81SbK/6QhuL0HdyKNtwsLPQbHRwyGA1ZPbbG6egpMbq6IIV8pOFOD"
    @"qZ7Y/6pIi3lK20+VQ8usl8rmroYMzgmt/UurckNxIjgz8+MhZ0YkkqT2XrH2wufMUre2ODMhFTnmm9yydCKeba8WF52ZXOYbUTOY"
    @"j7ZVbVCyR1hqhYimJNks0bx59w7ff/M1PHD2wmVu3LzFT/7Uz8bti1fsw8ODsLC8+Ne/95Xf/l+unlt062uLYTpt6FQdLl26zNmz"
    @"55DRaJA9M8kMTUiJGCNf/dq33S9+6Svh0ZQvROWXY9Tt/YcPQzPYtefObMtwOGBn5yEAq2sbLC6tYCo7B6LyxdYh39ZNNn61bfOa"
    @"RXCzu4VbyzskZm29mWVDuRbI97rk1HPWfWKkRU1TyI4u7QRIa5phTU5D4WRBWEMm00Xa1zEnYS6XffMiTcTMTUNyS64DU5JsPgMm"
    @"jef2/fu89e677B8dsLy6yrlL1+h0V/Tlj74Uq/6au/Vw7/7CYv/Pv/aN3/7a9rpxT198KgxHQ5TI2TPnuXjxEuvrG8hgcNTyp8zv"
    @"UfHNGBHhS7/1VfuPvvTbsTa97UarX3TO/lSa1oimYIn2aP+BjEdH7O4fkGKku9Cn31+m112iKCqMNW22I1m3r5K91sgXwjmZZUKt"
    @"wZ05uUTHtB5yOf9v2sueDUVbB6AxnzlOMDLzbWttwEy+pUlV85Uutu13NjJPVcW2LVGSKxgjFhVLUHks8GXX4DomhtOag8GQRwf7"
    @"3H/0kP3DAd2FxWwbrYV+6nP/SnzhpZedEXh0NPhnnW7n5177xpfvn1o09srl7eh9tuBZXVnhqUuXWV8/xcrKGjIcHs/vwhURUoik"
    @"FJnEgJ/W/LPf/4r9td/5RjxqSqbY/8SJ/Zsxps3Dw312792J3dLK2XOnZTDYl+O9XSbDEZPJlBgjtiyoigIRIbYAntV8m1Fsizkj"
    @"JvPHqvlGuvZCZWuz44dGn9tErcG2WI6IUhUWa/LN19oajJela20IQptqGmJK+JRvhC2KqjXOCIQYscZQlkW+mDF4sNk1ILb3xicM"
    @"3geapmE0nZKMo9NfRIou6+unFSl0Oq31s5//oj11+gxHw6Odoqz+O5Xwt9989Wus9a09u70VmzqSTGRleYWnLj7FxsYmKyur9Hp9"
    @"ZDAY/gsX4mjL4k8mE8bTCW+9/Y78+m9/nR/cG2hDsQX8NWeLv5Yim9ZaVlZ63L11I+3cua7EKAv9vnSqQiaTY44Pd0neU9oSyOeM"
    @"KhRVl6oq8tUjoyHe13T7i3SKDk0zpZ5MWOj16Pd7+KZhdHyAQ1haXKIoHM1kRD0ds7C4QKesmI7GjMcjFhb69HtdrMBgsI+mxMLC"
    @"IqDUzQAfPZ1eD8VS+4ZmWrO8tMTCQp/haMzRaEASS6e3hACDwQDvI5unz2p3cUVv3Lil6xun5OWXP2k6/S4bGxsMRpOdSeN/oer2"
    @"fuHRzr2H929/IE+dO0W/X2pd18SY6HZ7XLl8ja2tbVZXV1hcXKTT6SCDwaClBmV+GWWMmQf2ITAdj5hMRty5v8tv/f7X7bfe/DA2"
    @"WkKxsBkofgZr/7IReTmEuDTYe4gzsLq8Sj0Zsrtzh+PDR2xvblGVBcPBkOPBhMWFVc6eO8fR/i6T0TF7u4+4fOUK/V6fweERD+/f"
    @"pnQlzz3zPPVoyvhon4c7d3nqqcu4wjEeDdh79JDVpQW2z55nb2+Ho/19SIHLl69QT8cMj48YT484e/4MVdnh4GCfg4M9lteWOLV1"
    @"moO9Aw5bwujM2XNEEuPxiOPDA7bPnKfsLHLv/j0Oj484vXWe9dV1ILG1tcXW9iZi3HHt/fdHk+k/NEXx64PhcOedd97BptpeuXIx"
    @"VpWj8TUgVFWH8+fOs7W5zeraGouLi/R6PcqyRIbD4Xzg0wxSnJ8HCe8bJuMxw+GQ3Ue7vPra9+Ur3/mBHYRuSK5PE5UQuYi4z7qi"
    @"/LRz5nOktJZCfAYDpYPKFdTTKZUr6HcWWOj2qQdDJsMBVpVOWbCyskI9HaN1NgHvlCUohLqhWyiFg9KVWTgWG3rdDgu9Dn40wddj"
    @"+t2Sbq+kiTXTyRg0sb7Wp9MpOB4cEGNNWRqKrqMJMRv5VQVFVTFtGgYTT7e3yMLSEoplf3hME5Sy26csu0wmk3eSpv2Y0jemdfPt"
    @"oOGbZdW7KUXF+x9e5969O25jfT2e3j41N51TlP7CAqe3ttnY2GJpaYnFxSV6vR6dToeyLPl/AKGFDoyTM/fEAAAAAElFTkSuQmCC";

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
    self.backgroundColor = [UIColor colorWithWhite:0 alpha:0.5];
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
    logo.frame = CGRectMake(width - 36, 4, 24, 24);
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
