#!/usr/bin/env python3
"""Вырезает фоновый онлайн: раздачу файлов (P2P), фоновые задания магазина, проверки связи, службу отряда.

Каждый метод заменяется заглушкой, ничего не удаляется.
Использование: python3 patch_offline_smali.py src/apk_full
"""
import re
import sys
from pathlib import Path

root = Path(sys.argv[1])
GAMES = ("soc", "cop", "cs", "anomaly", "ns", "ts")
VOID = "    .locals 0\n\n    return-void\n"
FALSE = "    .locals 1\n\n    const/4 v0, 0x0\n\n    return v0\n"

jobs = [
    ("hub/P2p", r"public static init\(Landroid/app/Application;\)V", VOID),
    ("hub/P2pJob", r"public onStartJob\(Landroid/app/job/JobParameters;\)Z", FALSE),
    ("hub/P2pJob", r"static schedule\(Landroid/content/Context;\)V", VOID),
    ("hub/DogonJob", r"public onStartJob\(Landroid/app/job/JobParameters;\)Z", FALSE),
    ("hub/DogonJob", r"public static schedule\(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;\)V", VOID),
]
for game in ("hub",) + GAMES:
    if game != "ts" or True:
        jobs.append((game + "/Channel", r"private static autoProbe\(\)V", VOID))
for game in GAMES:
    jobs.append((game + "/CoopKeepAlive", r"static start\(Landroid/content/Context;Z\)V", VOID))

cache = {}
for name, head, body in jobs:
    found = list(root.glob("smali*/ru/stalker/%s.smali" % name))
    if len(found) != 1:
        sys.exit("ОШИБКА: %s найден %d раз" % (name, len(found)))
    path = found[0]
    text = cache.get(path) or path.read_text(encoding="utf-8")
    text, n = re.subn(r"^(\.method %s\n).*?^(\.end method)$" % head,
                      lambda m: m.group(1) + body + m.group(2), text, flags=re.M | re.S)
    if n != 1:
        sys.exit("ОШИБКА: %s: %s, замен %d" % (name, head, n))
    cache[path] = text
for path, text in cache.items():
    path.write_text(text, encoding="utf-8")
print("фоновый онлайн отключён: %d методов" % len(jobs))
