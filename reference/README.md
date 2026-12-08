# reference/

Здесь в локальной копии лежал upstream OpenXRay:

```
OpenXRay/xray-16, commit e973013044fd9afcfa4eb214a811988d14b71a0d (2026-11-23)
```

В GitHub-репозиторий он не включён, чтобы не раздувать размер. Клонируйте при необходимости:

```bash
git clone --depth 1 https://github.com/OpenXRay/xray-16.git reference/openxray-upstream
```

Именно с этим деревом сравнивались символы `libxrsoc.so` / `libxrcop.so`
(см. `native/*/exports.demangled.txt` и `docs/04-native-engine.md`).
