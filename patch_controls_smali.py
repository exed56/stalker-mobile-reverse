#!/usr/bin/env python3
"""Переводит экраны управления (ControlsPanel, ControlsEditBar) на стиль хаба.

Логика настроек и сами кнопки в игре (TouchControls) не меняются.

Запуск: python3 patch_controls_smali.py src/apk_full
"""
import glob
import os
import re
import sys

from patch_mods_smali import STRING, decode, encode, recolor, sentence

PKG = "Lru/stalker/anomaly/"
PILL = PKG + "CtlPill;"
UNDERLINE = PKG + "ControlsPanel$UnderlineDrawable;"

COLORS = {
    0xFFD98037: 0xFFAFCB86, 0x2ED98037: 0x2EAFCB86, 0xFFB6E03A: 0xFFAFCB86,
    0xFFECE7DA: 0xFFE9ECE7, 0xFF15130B: 0xFF121C0A, 0xFF8F8A7A: 0xFF7F887F,
    0xFFA9A391: 0xFF98A198, 0xFFB9B19A: 0xFFB4BCB2, 0xFFC9C2AE: 0xFFC9CFC6,
    0xFF0B0B0A: 0xFF0C0E0D, 0x9910100E: 0x991C211F, 0xB310100E: 0xB31C211F,
    0xD610100E: 0xE61C211F, 0xD20E0E0C: 0xE6141816, 0xF20E0E0C: 0xF2141816,
}
# рамки и дорожки: тот же уровень прозрачности, оттенок как в хабе
for _alpha in (0x1F, 0x24, 0x29, 0x33, 0x38, 0x3D, 0x47, 0x52):
    COLORS[(_alpha << 24) | 0xECE7DA] = (_alpha << 24) | 0xC9D6C2

TEXTS = {"ТОЧНО? ЕЩЁ РАЗ": "Точно? Ещё раз"}

REPLACE = [
    ("spacing",
     r"invoke-virtual(/range)? (\{[^}]*\}), Landroid/widget/TextView;->setLetterSpacing\(F\)V",
     lambda m: "invoke-static%s %s, %s->spacing(Landroid/widget/TextView;F)V" % (m.group(1) or "", m.group(2), PILL)),
    ("caps",
     r"invoke-virtual(/range)? (\{[^}]*\}), Ljava/lang/String;->toUpperCase\(Ljava/util/Locale;\)",
     lambda m: "invoke-static%s %s, %sModUi;->caps(Ljava/lang/String;Ljava/util/Locale;)" % (m.group(1) or "", m.group(2), PKG)),
    ("font",
     r"Landroid/graphics/Typeface;->create\(Ljava/lang/String;I\)",
     lambda m: PILL + "->typeface(Ljava/lang/String;I)"),
    ("mono",
     r"Landroid/graphics/Typeface;->MONOSPACE:",
     lambda m: "Landroid/graphics/Typeface;->SANS_SERIF:"),
    ("accent",
     r"Lru/stalker/anomaly/TouchControls;->SCHEME_COLORS:",
     lambda m: PILL + "->SELECT:"),
]
RADIUS = re.compile(r"invoke-virtual(/range)? (\{[^}]*\}), Landroid/graphics/drawable/GradientDrawable;->setCornerRadius\(F\)V")


def convert(text):
    if text in TEXTS:
        return TEXTS[text]
    new = sentence(text)
    # продолжение фразы (начинается с пробела) пишем со строчной
    if new != text and text.startswith(" "):
        return text.lower().replace("mcm", "MCM")
    return new


def patch(path, stats):
    with open(path, encoding="utf-8") as handle:
        lines = handle.read().split("\n")
    out = []
    method = ""
    in_array = False
    for line in lines:
        bare = line.strip()
        if bare.startswith(".method"):
            method = bare.split()[-1].split("(")[0]
        if bare.startswith(".array-data"):
            in_array = True
        elif bare.startswith(".end array-data"):
            in_array = False

        # прежнюю подчёркивающую полосу убираем из списка вложенных классов
        if bare.rstrip(",") == UNDERLINE:
            # последний элемент списка: у предыдущего надо убрать запятую, иначе smali не соберётся
            if not bare.endswith(","):
                out[-1] = out[-1].rstrip(",")
            continue

        string = STRING.match(line)
        if string:
            old = decode(string.group(2))
            new = convert(old)
            if new != old:
                line = '%s"%s"' % (string.group(1), encode(new))
                stats["strings"] += 1
        elif in_array or bare.startswith("const") or (bare.startswith(".field") and ":I = " in bare):
            # у вкладок появляется подложка, поэтому шире поля по бокам
            if method == "tab" and "0x40000000    # 2.0f" in line:
                line = line.replace("0x40000000    # 2.0f", "0x41600000    # 14.0f")
                stats["tab"] += 1
            elif not bare.startswith("const-string"):
                new = recolor(line, COLORS)
                stats["colors"] += new != line
                line = new
        else:
            if UNDERLINE in line:
                line = line.replace(UNDERLINE, PILL)
                stats["underline"] += 1
            if method != "rounded":
                line, count = RADIUS.subn(
                    lambda m: "invoke-static%s %s, %s->radius(Landroid/graphics/drawable/GradientDrawable;F)V"
                    % (m.group(1) or "", m.group(2), PILL), line)
                stats["radius"] += count
            for name, pattern, repl in REPLACE:
                line, count = re.subn(pattern, repl, line)
                stats[name] += count
        out.append(line)
    with open(path, "w", encoding="utf-8") as handle:
        handle.write("\n".join(out))


def main(root):
    files = []
    for name in ("ControlsPanel.smali", "ControlsPanel$*.smali", "ControlsEditBar.smali", "ControlsEditBar$*.smali"):
        files += glob.glob(os.path.join(root, "smali*", "ru", "stalker", "anomaly", name))
    if not files:
        sys.exit("Не найдены smali-файлы управления")
    old = [f for f in files if f.endswith("ControlsPanel$UnderlineDrawable.smali")]
    for path in old:
        os.remove(path)
        files.remove(path)
    stats = dict.fromkeys(["colors", "strings", "radius", "underline", "tab"] + [r[0] for r in REPLACE], 0)
    for path in files:
        patch(path, stats)
    print("Управление: " + ", ".join("%s=%d" % item for item in stats.items()))
    missing = [name for name, count in stats.items() if not count]
    if missing:
        sys.exit("Ничего не заменено: %s. Smali изменился?" % ", ".join(missing))


if __name__ == "__main__":
    if len(sys.argv) != 2:
        sys.exit(__doc__)
    main(sys.argv[1])
