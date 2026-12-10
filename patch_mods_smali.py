#!/usr/bin/env python3
"""Переводит экраны менеджера модов (ModsPage, ModManager) на стиль главного хаба.

Логика установки модов не меняется: правятся только цвета, подписи КАПСОМ
и вызовы оформления (кнопки, разрядка букв, тени).

Запуск: python3 patch_mods_smali.py src/apk_full
"""
import glob
import os
import re
import sys

UI = "Lru/stalker/anomaly/ModUi;"

# старый ARGB -> новый ARGB
COLORS = {
    # текст
    0xFFE9E2ED: 0xFFE9ECE7, 0xFF8D9AA1: 0xFF98A198, 0xFFDCE4E7: 0xFFC9CFC6,
    0xFFDCD3E3: 0xFFC9CFC6, 0xFFD8D0DE: 0xFFC9CFC6, 0xFFEFE8F2: 0xFFE9ECE7,
    0xFFC9BFD3: 0xFFB4BCB2, 0x88DCD3E3: 0x88C9CFC6,
    # оранжевый акцент -> зелёный
    0xFFEC9E5E: 0xFFAFCB86, 0xFFD98037: 0xFFAFCB86, 0xFFAA5E20: 0xFF93AF6C,
    0xCCEC9E5E: 0xCCAFCB86, 0x99EC9E5E: 0x99AFCB86, 0x66EC9E5E: 0x66AFCB86,
    0x55EC9E5E: 0x55AFCB86, 0x44EC9E5E: 0x44AFCB86,
    # цвета состояний
    0xFF8FCB5A: 0xFF5ED08A, 0xFFE0853A: 0xFFDB9258, 0xFFE05A4A: 0xFFE57368,
    0xFF7FB2E0: 0xFF8FB8D0, 0xFFE07F30: 0xFFD9B263, 0xFFD8674A: 0xFFE57368,
    0x80D8674A: 0x80E57368, 0x26D8674A: 0x26E57368,
    # фоны
    0xFF15140F: 0xFF141816, 0xFF17151B: 0xFF141816, 0xFF1A1813: 0xFF1C211F,
    0xFF1F1813: 0xFF1C211F, 0xFF0B0A10: 0xFF141816, 0xFF0C0B10: 0xFF0C0E0D,
    0xFF24221A: 0xFF2A312E, 0xFF382516: 0xFF27341E, 0xFF3A3629: 0xFF39423D,
    0xF0121016: 0xF0141816, 0xE6201913: 0xE61C211F, 0xF0241B14: 0xF01C211F,
    0xCC24180F: 0xCC1C211F, 0x66221B16: 0x661C211F, 0x66100D16: 0x66101312,
    0xB0100F0B: 0xB0141816,
    0xD60D0C09: 0xF20C0E0D, 0xE6080806: 0xFA0C0E0D, 0xF00B0B08: 0xF00C0E0D,
    0xC00B0B08: 0xC00C0E0D, 0x000B0B08: 0x000C0E0D, 0xF2080806: 0xF20C0E0D,
    0xC0080806: 0xC00C0E0D, 0xE0080806: 0xE00C0E0D, 0x10080806: 0x100C0E0D,
    0x00080806: 0x000C0E0D,
}

# Полупрозрачный оранжевый: в списке модов это предупреждения, на витрине акцент.
TINTS = (0x10, 0x14, 0x26, 0x33, 0x40, 0x55, 0x60, 0x70)

# подписи, которым мало правила «только первая буква заглавная»
TEXTS = {
    " ГБ": " ГБ", " ГБ)": " ГБ)", " КБ": " КБ", " МБ": " МБ",
    " ИЗ ": " из ", " НА ВИТРИНЕ": " на витрине", "-Й ИЗ ": "-й из ",
    "МОД": "мод", "МОДА": "мода", "МОДОВ": "модов",
    "ШЕЙДЕРЫ ПК": "Шейдеры ПК",
}

NUMBER = re.compile(r"(?<![\w$])(-?)0x([0-9a-f]+)(?![\w])")
STRING = re.compile(r'^(\s*(?:const-string(?:/jumbo)?\s+\S+,|\.field\b.*=)\s*)"(.*)"\s*$')

CALLS = [
    (r"invoke-interface(/range)? (\{[^}]*\}), Lru/stalker/anomaly/ModsPage\$Host;->slat\(Ljava/lang/String;ZF\)",
     "slat", "(Lru/stalker/anomaly/ModsPage$Host;Ljava/lang/String;ZF)"),
    (r"invoke-virtual(/range)? (\{[^}]*\}), Landroid/widget/TextView;->setLetterSpacing\(F\)",
     "spacing", "(Landroid/widget/TextView;F)"),
    (r"invoke-virtual(/range)? (\{[^}]*\}), Landroid/widget/TextView;->setShadowLayer\(FFFI\)",
     "shadow", "(Landroid/widget/TextView;FFFI)"),
    (r"invoke-virtual(/range)? (\{[^}]*\}), Landroid/widget/TextView;->setAllCaps\(Z\)",
     "allCaps", "(Landroid/widget/TextView;Z)"),
    (r"invoke-virtual(/range)? (\{[^}]*\}), Ljava/lang/String;->toUpperCase\(Ljava/util/Locale;\)",
     "caps", "(Ljava/lang/String;Ljava/util/Locale;)"),
]


def decode(text):
    return re.sub(r"\\u([0-9a-fA-F]{4})", lambda m: chr(int(m.group(1), 16)), text)


def encode(text):
    return "".join(c if ord(c) < 128 else "\\u%04x" % ord(c) for c in text)


def sentence(text):
    """«МОИ МОДЫ» -> «Мои моды». Строки со строчными буквами не трогает."""
    if text in TEXTS:
        return TEXTS[text]
    if not re.search("[А-ЯЁ]{2}", text) or re.search("[а-яё]", text):
        return text
    low = re.sub("[А-ЯЁ]+", lambda m: m.group(0).lower(), text)
    return re.sub("[а-яё]", lambda m: m.group(0).upper(), low, count=1)


def recolor(line, colors):
    def swap(match):
        value = int(match.group(2), 16)
        if value > 0xFFFFFFFF:
            return match.group(0)
        if match.group(1):
            value = -value
        new = colors.get(value & 0xFFFFFFFF)
        if new is None:
            return match.group(0)
        if new >= 0x80000000:
            new -= 0x100000000
        return ("-0x%x" % -new) if new < 0 else "0x%x" % new

    return NUMBER.sub(swap, line)


# Плашка «✓ Включена»: светлый текст на зелёном акценте не читается, делаем фон тёмным.
BADGE = re.compile(r"(const v\d+, )-0x267fc9(\s+(?:\.line \d+\s+)?const v\d+, )-0x55a1e0")


def patch_badge(root):
    paths = glob.glob(os.path.join(root, "smali*", "ru", "stalker", "anomaly", "ModManager.smali"))
    count = 0
    for path in paths:
        with open(path, encoding="utf-8") as handle:
            text = handle.read()
        text, found = BADGE.subn(r"\g<1>-0xc5b5d4\g<2>-0xc5b5d4", text)
        count += found
        with open(path, "w", encoding="utf-8") as handle:
            handle.write(text)
    return count


def patch(path, colors, stats):
    with open(path, encoding="utf-8") as handle:
        lines = handle.read().split("\n")
    in_array = False
    for i, line in enumerate(lines):
        bare = line.strip()
        if bare.startswith(".array-data"):
            in_array = True
        elif bare.startswith(".end array-data"):
            in_array = False
        new = line
        string = STRING.match(line)
        if string:
            old_text = decode(string.group(2))
            text = sentence(old_text)
            if text != old_text:
                new = '%s"%s"' % (string.group(1), encode(text))
                stats["strings"] += 1
        elif in_array or bare.startswith("const") or (bare.startswith(".field") and ":I = " in bare):
            if not bare.startswith("const-string"):
                new = recolor(line, colors)
                stats["colors"] += new != line
        else:
            for pattern, name, args in CALLS:
                new, count = re.subn(
                    pattern,
                    lambda m: "invoke-static%s %s, %s->%s%s" % (m.group(1) or "", m.group(2), UI, name, args),
                    line)
                if count:
                    stats[name] += count
                    break
        lines[i] = new
    with open(path, "w", encoding="utf-8") as handle:
        handle.write("\n".join(lines))


def main(root):
    stats = dict.fromkeys(["colors", "strings"] + [c[1] for c in CALLS], 0)
    stats["badge"] = patch_badge(root)
    for prefix, tint in (("ModsPage", 0xAFCB86), ("ModManager", 0xD9B263)):
        colors = dict(COLORS)
        for alpha in TINTS:
            colors[(alpha << 24) | 0xE07F30] = (alpha << 24) | tint
        files = []
        for name in (prefix + ".smali", prefix + "$*.smali"):
            files += glob.glob(os.path.join(root, "smali*", "ru", "stalker", "anomaly", name))
        if not files:
            sys.exit("Не найдены smali-файлы " + prefix)
        for path in files:
            patch(path, colors, stats)
    print("Менеджер модов: " + ", ".join("%s=%d" % item for item in stats.items()))
    missing = [name for name, count in stats.items() if not count]
    if missing:
        sys.exit("Ничего не заменено: %s. Smali изменился?" % ", ".join(missing))


if __name__ == "__main__":
    if len(sys.argv) != 2:
        sys.exit(__doc__)
    main(sys.argv[1])
