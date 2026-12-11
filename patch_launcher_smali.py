#!/usr/bin/env python3
"""Версия 0.1 build, без облачных обновлений и пожертвований, новые фоны хаба.

Использование: python3 patch_launcher_smali.py src/apk_full  (после tools/prepare_build.sh)
Картинки фонов hub_hero_*.webp лежат рядом с этим скриптом, в корне репозитория.
"""
import re
import shutil
import sys
from pathlib import Path

VERSION = "0.1 build"
GAMES = ("soc", "cop", "cs", "anomaly", "ns", "ts")

root = Path(sys.argv[1])
here = Path(__file__).resolve().parent


def one(pattern):
    found = list(root.glob("smali*/" + pattern))
    if len(found) != 1:
        sys.exit("ОШИБКА: %s найден %d раз" % (pattern, len(found)))
    return found[0]


def sub_once(label, pattern, repl, text, flags=re.M):
    text, n = re.subn(pattern, repl, text, flags=flags)
    if n != 1:
        sys.exit("ОШИБКА: %s: ожидалась одна замена, получилось %d" % (label, n))
    return text


# ------------------------------------------------------------ версия (versionCode не трогаем)
yml = root / "apktool.yml"
yml.write_text(sub_once("версия", r"^(\s*versionName:).*$", r"\g<1> '%s'" % VERSION,
                        yml.read_text(encoding="utf-8")), encoding="utf-8")
print("версия:", VERSION)

# ------------------------------------------------------------ обновления: ничего не спрашиваем, не помним, не качаем
for game in GAMES:
    path = one("ru/stalker/%s/UpdateChecker.smali" % game)
    text = path.read_text(encoding="utf-8")
    info = "Lru/stalker/%s/UpdateChecker$Info;" % game
    result = "Lru/stalker/%s/UpdateChecker$Result;" % game
    ctx = "Landroid/content/Context;"
    nothing = "    .locals 0\n\n    return-void\n"
    null = "    .locals 1\n\n    const/4 v0, 0x0\n\n    return-object v0\n"
    false = "    .locals 1\n\n    const/4 v0, 0x0\n\n    return v0\n"
    for signature, body in (
            ("checkAsync(%s%s)V" % (ctx, result), nothing),
            ("fetch(%s)%s" % (ctx, info), null),
            ("cached(%s)%s" % (ctx, info), null),
            ("isNewer(%s%s)Z" % (ctx, info), false),
            ("notifyIfNew(%s%s)V" % (ctx, info), nothing),
            ("downloadApk(%s%s)Z" % (ctx, info), false)):
        # downloadApk есть не во всех играх
        if signature.startswith("downloadApk") and signature not in text:
            continue
        pattern = r"^(\.method static %s\n).*?^(\.end method)$" % re.escape(signature)
        text = sub_once(game + " " + signature, pattern,
                        lambda m: m.group(1) + body + m.group(2), text, re.M | re.S)
    path.write_text(text, encoding="utf-8")
    print("обновления отключены:", game)

# ------------------------------------------------------------ кнопка «Пожертвовать» на экранах игр
# (экран Anomaly берётся из CsHome.java, там она скрыта в исходнике)
for name in ("soc/SocHome", "ns/SocHome", "cop/CopHome", "ts/CopHome", "cs/CsHome"):
    path = one("ru/stalker/%s.smali" % name)
    text = path.read_text(encoding="utf-8")
    pattern = (r"(invoke-virtual \{(v\d+), (v\d+)\}, Lru/stalker/%s\$GlowButton;->setOnClickListener"
               r"\([^\n]*\n(?:(?!invoke)[^\n]*\n)*?"
               r"[ \t]*iput-object \2, v\d+, Lru/stalker/%s\$Hud;->donate:[^\n]*\n)") % (name, name)
    text = sub_once(name + " donate", pattern,
                    lambda m: "%s\n    const/16 %s, 0x8\n\n    invoke-virtual {%s, %s}, "
                              "Landroid/widget/TextView;->setVisibility(I)V\n"
                              % (m.group(1), m.group(3), m.group(2), m.group(3)), text)
    path.write_text(text, encoding="utf-8")
    print("«Пожертвовать» скрыта:", name)

# ------------------------------------------------------------ фон Народной Солянки без затемнения
path = one("ru/stalker/hub/HubActivity.smali")
text = path.read_text(encoding="utf-8")
text = sub_once("затемнение фона",
                r"^[ \t]*invoke-virtual \{\w+, \w+, \w+\}, Landroid/widget/ImageView;->setColorFilter"
                r"\(ILandroid/graphics/PorterDuff\$Mode;\)V[ \t]*\n", "", text)
path.write_text(text, encoding="utf-8")
print("затемнение фона убрано")

# ------------------------------------------------------------ новые фоны
for game in GAMES:
    name = "hub_hero_%s.webp" % game
    target = root / "res" / "drawable-nodpi" / name
    if not (here / name).is_file():
        sys.exit("ОШИБКА: в корне репозитория нет картинки " + name)
    if not target.is_file():
        sys.exit("ОШИБКА: не найден старый фон " + str(target))
    shutil.copyfile(here / name, target)
    print("фон заменён:", name)
print("OK")
