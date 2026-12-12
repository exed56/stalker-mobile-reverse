#!/usr/bin/env python3
"""Новый менеджер модов: вкладки сверху вместо левой панели (ModShop.shell/tab) и новая витрина (ModShop.render).

ModsPage.fillCatalog() теперь рисует ModShop.render().

Старый метод остаётся под именем fillCatalogOld (его никто не вызывает).
Использование: python3 patch_shop_smali.py src/apk_full
"""
import sys
from pathlib import Path

root = Path(sys.argv[1])
found = list(root.glob("smali*/ru/stalker/anomaly/ModsPage.smali"))
if len(found) != 1:
    sys.exit("ОШИБКА: ModsPage.smali найден %d раз" % len(found))
path = found[0]
text = path.read_text(encoding="utf-8")
old = ".method private fillCatalog(Landroid/widget/LinearLayout;Ljava/util/List;)V"
if text.count(old) != 1:
    sys.exit("ОШИБКА: fillCatalog не найден")
text = text.replace(old, old.replace("fillCatalog", "fillCatalogOld"))
text = text.rstrip("\n") + """

.method private fillCatalog(Landroid/widget/LinearLayout;Ljava/util/List;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lru/stalker/anomaly/ModShop;->render(Ljava/lang/Object;Landroid/widget/LinearLayout;Ljava/util/List;)V

    return-void
.end method
"""

# вкладки сверху: styleNav -> ModShop.tab, а после сборки конструктора перекладываем разметку
old = ".method styleNav(Landroid/widget/TextView;Z)V"
if text.count(old) != 1:
    sys.exit("ОШИБКА: styleNav не найден")
text = text.replace(old, old.replace("styleNav", "styleNavOld"))
text = text.rstrip("\n") + """

.method styleNav(Landroid/widget/TextView;Z)V
    .locals 0

    invoke-static {p1, p2}, Lru/stalker/anomaly/ModShop;->tab(Landroid/widget/TextView;Z)V

    return-void
.end method
"""
import re
ctor = re.search(r"^\.method constructor <init>\(Landroid/content/Context;Lru/stalker/anomaly/ModsPage\$Host;\)V\n.*?^\.end method$",
                 text, re.M | re.S)
if not ctor:
    sys.exit("ОШИБКА: конструктор ModsPage не найден")
body = ctor.group(0)
if body.count("    return-void\n") != 1:
    sys.exit("ОШИБКА: в конструкторе не один return-void")
body = body.replace("    return-void\n",
                    "    invoke-static/range {p0 .. p0}, Lru/stalker/anomaly/ModShop;->shell(Ljava/lang/Object;)V\n\n    return-void\n")
text = text[:ctor.start()] + body + text[ctor.end():]
path.write_text(text, encoding="utf-8")
print("менеджер модов: вкладки сверху, новая витрина")
