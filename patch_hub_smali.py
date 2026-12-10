#!/usr/bin/env python3
"""Перекрашивает хаб, не трогая его логику.

1. Вложенные визуальные классы HubActivity$Tile/Pill/PlayButton/... выбрасываются из smali,
   а ссылки на них переписываются на новые классы HubTile/HubPill/... (их даёт HubViews.java).
2. В HubActivity.smali подменяются тексты (КАПС -> обычный регистр), цвета и шрифты.

Использование: python3 patch_hub_smali.py src/apk_full
Скрипт ничего не ломает молча: каждая замена печатает, сколько раз сработала.
"""
import re
import sys
from pathlib import Path

root = Path(sys.argv[1])
found = list(root.glob("smali*/ru/stalker/hub/HubActivity.smali"))
if len(found) != 1:
    sys.exit("ОШИБКА: HubActivity.smali найден %d раз" % len(found))
smali_path = found[0]
hub_dir = smali_path.parent

# ---------------------------------------------------------------- 1. визуальные классы
VIEWS = {
    "Tile": "HubTile",
    "Pill": "HubPill",
    "PlayButton": "HubPlayButton",
    "Shade": "HubShade",
    "Radar": "HubRadar",
    "SignalBars": "HubSignalBars",
    "Icon": "HubIcon",
    "Brand": "HubBrand",
}

removed = 0
for old in VIEWS:
    for f in hub_dir.glob("HubActivity$%s.smali" % old):
        f.unlink()
        removed += 1
    for f in hub_dir.glob("HubActivity$%s$*.smali" % old):
        f.unlink()
        removed += 1
print("удалено старых smali вложенных классов:", removed)

text = smali_path.read_text(encoding="utf-8")


# Удаляем визуальные классы из MemberClasses.
# Корректно пересобираем список и запятые.
member_re = re.compile(
    r'(\.annotation system Ldalvik/annotation/MemberClasses;\s*value\s*=\s*\{)(.*?)(\n[ \t]*\})',
    re.S
)

def clean_member_classes(m):
    body = m.group(2)
    entries = re.findall(r'L[^,\s}]+;', body)

    visual_classes = {
        "Lru/stalker/hub/HubActivity$%s;" % old
        for old in VIEWS
    }

    kept = [entry for entry in entries if entry not in visual_classes]

    print("MemberClasses: удалено:", len(entries) - len(kept))
    print("MemberClasses: осталось:", len(kept))

    indent = "        "
    lines = [
        indent + entry + ("," if i < len(kept) - 1 else "")
        for i, entry in enumerate(kept)
    ]

    return m.group(1) + "\n" + "\n".join(lines) + m.group(3)


text, annotation_count = member_re.subn(
    clean_member_classes, text, count=1
)

if annotation_count != 1:
    sys.exit("ОШИБКА: MemberClasses не найден")

for old, new in VIEWS.items():
    n = text.count("Lru/stalker/hub/HubActivity$%s;" % old)
    text = text.replace("Lru/stalker/hub/HubActivity$%s;" % old, "Lru/stalker/hub/%s;" % new)
    print("тип %-10s -> %-14s ссылок: %d" % (old, new, n))

# ---------------------------------------------------------------- 2. тексты


def dec(s):
    s = re.sub(r"\\u([0-9a-fA-F]{4})", lambda m: chr(int(m.group(1), 16)), s)
    return s.replace("\\n", "\n").replace('\\"', '"').replace("\\\\", "\\")


def enc(s):
    out = []
    for ch in s:
        if ch == "\\":
            out.append("\\\\")
        elif ch == '"':
            out.append('\\"')
        elif ch == "\n":
            out.append("\\n")
        elif ord(ch) < 128:
            out.append(ch)
        else:
            out.append("\\u%04x" % ord(ch))
    return "".join(out)


def sentence(s):
    return s[:1].upper() + s[1:].lower()


STR = {
    # верхнее меню
    "СЕТЕВАЯ ИГРА": "Сетевая игра",
    "МАГАЗИН": "Магазин",
    "МОДЫ": "Моды",
    "СОХРАНЕНИЯ": "Сохранения",
    "УПРАВЛЕНИЕ": "Управление",
    "НАСТРОЙКИ": "Настройки",
    "ПОЖЕРТВОВАТЬ": "Пожертвовать",
    # шапка и герой-блок
    "ОБНОВЛЕНИЕ  ": "Обновление ",
    "   ·   ЖУРНАЛ ›": "   ·   Журнал ›",
    # ссылки
    "ВКОНТАКТЕ": "ВКонтакте",
    "ТЕЛЕГРАМ": "Телеграм",
    "ВОЙТИ": "Войти",
    "ГУГЛ": "Гугл",
    # связь с сервером
    "СВЯЗЬ С СЕРВЕРОМ": "Связь с сервером",
    "НАПРЯМУЮ": "Напрямую",
    "ЧЕРЕЗ ЯНДЕКС": "Через Яндекс",
    "ПРОВЕРИТЬ СВЯЗЬ": "Проверить связь",
    "ГОТОВО": "Готово",
    # карточка «Сталкеры»
    "СТАЛКЕРЫ": "Сталкеры",
    "В ЗОНЕ": "В зоне",
    "СООБЩЕСТВО  ›": "Сообщество  ›",
    "СТАЛКЕР В СЕТИ": "Сталкер в сети",
    "СТАЛКЕРА В СЕТИ": "Сталкера в сети",
    "СТАЛКЕРОВ В СЕТИ": "Сталкеров в сети",
    " В ИГРЕ": " в игре",
    " ЗА СУТКИ  ›": " за сутки  ›",
    # подписи игр
    "ЗДЕСЬ НАЧИНАЕТСЯ ВСЁ": sentence("ЗДЕСЬ НАЧИНАЕТСЯ ВСЁ"),
    "ВЫБРОС БЛИЗКО": sentence("ВЫБРОС БЛИЗКО"),
    "ВСЁ НАЧАЛОСЬ ЗДЕСЬ": sentence("ВСЁ НАЧАЛОСЬ ЗДЕСЬ"),
    "ВСЯ ЗОНА В ОДНОЙ ИГРЕ": sentence("ВСЯ ЗОНА В ОДНОЙ ИГРЕ"),
    "ЗОНА БЕЗ КРАЁВ": sentence("ЗОНА БЕЗ КРАЁВ"),
    "ЗА КОРДОН": sentence("ЗА КОРДОН"),
    # шрифт: вместо узкого жирного — обычный
    "sans-serif-condensed": "sans-serif",
}

str_re = re.compile(r'(const-string(?:/jumbo)?[ \t]+\w+,[ \t]+)"((?:[^"\\]|\\.)*)"')
hits = {k: 0 for k in STR}


def str_sub(m):
    v = dec(m.group(2))
    if v in STR:
        hits[v] += 1
        return '%s"%s"' % (m.group(1), enc(STR[v]))
    return m.group(0)


text = str_re.sub(str_sub, text)
for k, n in hits.items():
    print("строка %-28r замен: %d%s" % (k, n, "" if n else "   <-- НЕ НАЙДЕНА"))

# ---------------------------------------------------------------- 3. цвета и числа


def smali_int(v):
    v &= 0xFFFFFFFF
    sv = v - (1 << 32) if v & 0x80000000 else v
    return ("-0x%x" % -sv) if sv < 0 else ("0x%x" % sv)


# палитра «Зона» (то же, что в Theme.java / HubTheme.java)
ON_PRIMARY, PRIMARY = 0xFF121C0A, 0xFFAFCB86
ON_SURFACE, ON_VAR = 0xFFE9ECE7, 0xFF98A198
OUTLINE, CARD, CHIP = 0xFF2A312E, 0xE61C211F, 0xCC1C211F

COLORS = [
    (-15724528, ON_PRIMARY),     # текст на акценте
    (-868018, PRIMARY),          # акцентная заливка (плашка «Обновление», кнопка «Готово»)
    (-703852788, CARD),          # карточка «Сталкеры» и кнопка связи
    (872415231, OUTLINE),        # контуры карточек
    (1090519039, OUTLINE),
    (654311423, CHIP),
    (-1291186934, CHIP),         # строка акции
    (1442840575, OUTLINE),
    (-1514280, ON_SURFACE),      # основной текст
    (-987936, ON_SURFACE),
    (-856350, ON_SURFACE),
    (-5725032, ON_VAR),          # вторичный текст
    (-4667216, ON_VAR),
    (-6514548, ON_VAR),
    (-3619656, ON_VAR),
    (-2566968, PRIMARY),         # подпись игры
]

for old, new in COLORS:
    pat = re.compile(r"^([ \t]*const[ \t]+\w+,[ \t]+)%s([ \t]*)$" % re.escape(smali_int(old)), re.M)
    text, n = pat.subn(lambda m: m.group(1) + smali_int(new) + m.group(2), text)
    print("цвет %-12s -> %-12s замен: %d" % (smali_int(old), smali_int(new), n))

# межбуквенный интервал подписи игры: 0.32 -> 0.02
n = len(re.findall(r"\b0x3ea3d70a\b", text))
text = re.sub(r"\b0x3ea3d70a\b", "0x3ca3d70a", text)
print("интервал подписи 0.32 -> 0.02, замен:", n)

# ---------------------------------------------------------------- 4. новая раскладка, без соцсетей и сайта


def must_sub(label, pattern, repl):
    global text
    text, n = re.subn(pattern, repl, text, flags=re.M)
    if n != 1:
        sys.exit("ОШИБКА: %s: ожидалась одна замена, получилось %d" % (label, n))
    print(label, "- заменено")


# экран строит HubScreen.java вместо старого buildContent()
must_sub("новая раскладка",
         r"invoke-direct \{p0\}, Lru/stalker/hub/HubActivity;->buildContent\(\)Landroid/view/View;",
         "invoke-static {p0}, Lru/stalker/hub/HubScreen;->build(Lru/stalker/hub/HubActivity;)Landroid/view/View;")

# кнопки Гугла на экране нет — не спрашиваем о ней сервер
must_sub("запрос входа Гугл",
         r"^[ \t]*invoke-direct \{p0\}, Lru/stalker/hub/HubActivity;->fetchGoogle\(\)V[ \t]*\n", "")

# кнопка «Сайт» в окне обновления: убираем вызов, Builder передаём дальше как есть
neutral = re.search(
    r"invoke-virtual \{(\w+), \w+, \w+\}, Landroid/app/AlertDialog\$Builder;->setNeutralButton"
    r"\([^\n]*\n(?:[ \t]*(?:\.line \d+)?\n)*[ \t]*move-result-object (\w+)\n", text)
if not neutral:
    sys.exit("ОШИБКА: кнопка «Сайт» не найдена")
builder, result = neutral.group(1), neutral.group(2)
keep = "" if builder == result else "move-object/from16 %s, %s\n" % (result, builder)
text = text[:neutral.start()] + keep + text[neutral.end():]
print("кнопка «Сайт» убрана")

old_note = enc("Список изменений — на сайте.")
if text.count(old_note) != 1:
    sys.exit("ОШИБКА: строка про сайт не найдена")
text = text.replace(old_note, enc("Список изменений пока не опубликован."))

smali_path.write_text(text, encoding="utf-8")
print("OK")
