#!/usr/bin/env python3
"""Подменяет вывод списка на витрине модов: ModsPage.fillCatalog() теперь рисует ModShop.render().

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
path.write_text(text, encoding="utf-8")
print("витрина модов: fillCatalog -> ModShop.render")
