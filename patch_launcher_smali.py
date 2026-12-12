#!/usr/bin/env python3
"""Версия 0.1 build, без обновлений, новостей и пожертвований, новые фоны, музыка и щелчки.

Использование: python3 patch_launcher_smali.py src/apk_full  (после tools/prepare_build.sh)
Картинки hub_hero_*.webp и звуки menu_music.mp3, ui_click.wav лежат в корне репозитория.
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

# ------------------------------------------------------------ новости, таблички и уведомления с сервера
empty = ("    .locals 1\n\n    new-instance v0, Ljava/util/ArrayList;\n\n"
         "    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V\n\n    return-object v0\n")
news = [("hub/HubNews", "Landroid/content/Context;Ljava/util/List;")]
news += [(g + "/Broadcasts", "Landroid/content/Context;") for g in GAMES]
for name, args in news:
    path = one("ru/stalker/%s.smali" % name)
    text = path.read_text(encoding="utf-8")
    for head, body in ((r"static fetch\(%s\)Ljava/util/List;" % re.escape(args), empty),
                       (r"(?:public )?static notifyPending\(Landroid/content/Context;\)V",
                        "    .locals 0\n\n    return-void\n")):
        text = sub_once(name + " " + head, r"^(\.method %s\n).*?^(\.end method)$" % head,
                        lambda m: m.group(1) + body + m.group(2), text, re.M | re.S)
    path.write_text(text, encoding="utf-8")
    print("новости отключены:", name)

# ------------------------------------------------------------ музыка и щелчки (класс HubSound в HubScreen.java)
path = one("ru/stalker/hub/App.smali")
text = path.read_text(encoding="utf-8")
text = sub_once("запуск звука",
                r"^([ \t]*invoke-static \{p0\}, Lru/stalker/soc/HubLinks;->installCrashHandler[^\n]*\n)",
                lambda m: m.group(1) + "\n    invoke-static {p0}, Lru/stalker/hub/HubSound;->install(Landroid/app/Application;)V\n",
                text)
path.write_text(text, encoding="utf-8")
sounds = root / "assets" / "hubsound"
sounds.mkdir(parents=True, exist_ok=True)
for source, target in (("menu_music.mp3", "menu.mp3"), ("menu_music2.mp3", "menu2.mp3"), ("ui_click.wav", "click.wav")):
    if not (here / source).is_file():
        sys.exit("ОШИБКА: в корне репозитория нет файла " + source)
    shutil.copyfile(here / source, sounds / target)
print("музыка и звук нажатия подключены")

# ------------------------------------------------------------ онлайн: счётчики игроков, призы, связь больше не запрашиваются
path = one("ru/stalker/hub/HubActivity.smali")
text = path.read_text(encoding="utf-8")
text = sub_once("fetchOnline", r"^(\.method private fetchOnline\(\)V\n).*?^(\.end method)$",
                lambda m: m.group(1) + "    .locals 0\n\n    return-void\n" + m.group(2), text, re.M | re.S)
path.write_text(text, encoding="utf-8")
print("онлайн отключён")

# ------------------------------------------------------------ экран «БЕТА-ТЕСТ» при запуске игры: сразу скрываем
for game in GAMES:
    path = one("ru/stalker/%s/BetaCredits.smali" % game)
    text = path.read_text(encoding="utf-8")
    cls = "Lru/stalker/%s/BetaCredits;" % game
    # после вызова super в конструкторе: setVisibility(GONE); регистр v2 дальше сразу перезаписывается
    pattern = (r"^(\.method constructor <init>\(Landroid/content/Context;Ljava/lang/String;Z\)V\n"
               r"    \.locals 32\n.*?"
               r"    invoke-direct/range \{p0 \.\. p1\}, Landroid/widget/FrameLayout;-><init>\(Landroid/content/Context;\)V\n)")
    repl = (r"\g<1>\n    const/16 v2, 0x8\n\n    invoke-virtual {v0, v2}, %s->setVisibility(I)V\n" % cls)
    text = sub_once(game + " BetaCredits", pattern, repl, text, re.M | re.S)
    path.write_text(text, encoding="utf-8")
print("экран БЕТА-ТЕСТ скрыт")

# ------------------------------------------------------------ имя приложения и значок (адаптивный: фон + картинка)
strings = root / "res" / "values" / "strings.xml"
strings.write_text(sub_once("имя приложения", r'(<string name="app_name">)[^<]*(</string>)', r"\g<1>STALKER Mobile\g<2>",
                            strings.read_text(encoding="utf-8")), encoding="utf-8")
for icon in ("ns__ic_launcher_bg.webp", "ns__ic_launcher_fg.webp"):
    if not (here / icon).is_file():
        sys.exit("ОШИБКА: в корне репозитория нет файла " + icon)
    shutil.copyfile(here / icon, root / "res" / "drawable-nodpi" / icon)
print("имя: STALKER Mobile, значок заменён")

# ------------------------------------------------------------ графика как на макете: логотип лаунчера и заголовок Anomaly
for name in ("hub_logo.webp", "hub_title_anomaly.webp"):
    target = root / "res" / "drawable-nodpi" / name
    if not (here / name).is_file():
        sys.exit("ОШИБКА: в корне репозитория нет картинки " + name)
    if not target.is_file():
        sys.exit("ОШИБКА: не найден старый файл " + str(target))
    shutil.copyfile(here / name, target)
print("логотип и заголовок Anomaly заменены")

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
    tile = "hub_tile_%s.webp" % game
    if not (here / tile).is_file():
        sys.exit("ОШИБКА: в корне репозитория нет картинки " + tile)
    shutil.copyfile(here / tile, root / "res" / "drawable-nodpi" / tile)
    print("значок заменён:", tile)
print("OK")
