# 01. Обзор проекта

## 1.1. Идентификация

| Поле | Значение | Источник |
|---|---|---|
| Название | S.T.A.L.K.E.R. Mobile / Stalker Mobile | `res/values/strings.xml`, сайт |
| Версия | 1.0.71 (271) | `apktool.yml` |
| Дата сборки APK | 2026-12-06 | ZIP timestamps |
| Дата сборки движка | `Dec  3 2026 14:42:22` | строки в `libxrsoc.so` |
| Package | `ru.stalker.soc` | manifest |
| Разработчик движка | OpenXRay Team / форк | символы `xray::*`, строки `OpenXRay` |
| Версия движка | `1.6.02` | строка `1.6.02` в `.so` |
| Сайт | `https://stalker-mobile.ru` | Java, ресурсы |
| Telegram | `https://t.me/stalker_mobile_official` | Java |
| Подпись | `CN=STALKER Native` | `META-INF/STALKER.RSA` |

Приложение не является эмулятором (Winlator/Box64) и не содержит игровых данных. Это нативный порт
движка X-Ray (OpenXRay) на arm64 + Android-лаунчер, который:

1. находит или скачивает файлы игры (`gamedata.db0…dbb`);
2. распаковывает из APK слой `assets/<game>/overlay` (скрипты/шейдеры/конфиги) поверх `gamedata`;
3. генерирует `fsgame_native.ltx` и `appdata/user.ltx`;
4. запускает `GameActivity` (наследник `SDLActivity`), которая грузит `libSDL2.so` + `libxr*.so`;
5. общается с движком через 40–50 JNI-методов (`native*`).

## 1.2. Шесть игр в одном APK

| Код | Название | Java-пакет | Движок | Источник данных |
|---|---|---|---|---|
| `soc` | Тень Чернобыля | `ru.stalker.soc` | `libxrsoc.so` | своя копия 1.0004/1.0006 (`gamedata.db0…dbb`) |
| `cs` | Чистое небо | `ru.stalker.cs` | `libxrcop.so` | своя копия |
| `cop` | Зов Припяти | `ru.stalker.cop` | `libxrcop.so` | своя копия / CoC-мод |
| `anomaly` | S.T.A.L.K.E.R. Anomaly 1.5.3 | `ru.stalker.anomaly` | `libxrcop.so` | торрент/архив Anomaly |
| `ns` | Народная солянка (NS OGSR) | `ru.stalker.ns` | `libxrsoc.so` | GitHub `D1m0n93/NS_OGSR_Resourses` + торрент |
| `ts` | True Stalker | `ru.stalker.ts` | `libxrcop.so` | CoC-платформа + загрузка |
| `gamma` | GAMMA (скрытый) | — (нет Java) | `libxrcop.so` | нативный код и JNI готовы, UI вырезан |

Игровые пакеты — почти полные копии одного и того же лаунчера, отличающиеся константами (имя игры,
endpoint `?g=`, тексты, набор экранов, свои drawable). Это видно по совпадению имён классов:
`LauncherActivity`, `GameActivity`, `GameFiles`, `GameDownload`, `SettingsPage`, `ShopPage` и т.д.
есть в каждом пакете.

## 1.3. Из чего состоит система

```
┌──────────────────────────────────────────────────────────────────────┐
│ Android UI (Java, без XML-layout, всё рисуется кодом)                │
│  HubActivity → выбор игры                                            │
│  LauncherActivity (на игру): играть/настройки/раскладка/моды/магазин │
│  GameActivity (SDLActivity): Surface + TouchControls + HUD overlays   │
└───────────────▲──────────────────────────────────────────────────────┘
                │ JNI (nativeSetView, nativeTouchCursor, nativeHudState,
                │      nativeLiveSnap, nativeCoopStatus, nativeShopDeliver …)
┌───────────────┴──────────────────────────────────────────────────────┐
│ libxrsoc.so / libxrcop.so — OpenXRay 1.6.02 + мобильные патчи        │
│  xrCore, xrEngine, xrGame, xrRenderGL (GLES3), xrRender_R1,          │
│  xrPhysics, xrSound(OpenAL), xrScriptEngine(LuaJIT+luabind),         │
│  xrUICore, xrServerEntities, xrNetServer, ImGui                      │
└───────────────▲──────────────────────────────────────────────────────┘
                │ assets/<game>/overlay + gamedata.db*
┌───────────────┴──────────────────────────────────────────────────────┐
│ Игровые данные (вне APK): gamedata.db0…dbb / .sq_* / распакованный    │
│ gamedata: configs, scripts (Lua), levels, meshes, textures, sounds   │
└──────────────────────────────────────────────────────────────────────┘
```

Параллельно работает «социальный слой» лаунчера: HTTP API `stalker-mobile.ru`, CDN-релей
`cdn.stalker-mobile.ru`, P2P-торренты (libtorrent4j) и кооп-релей `stalker-mobile.ru:5450`.

## 1.4. Методика реверса

1. **ZIP-разбор**: `unzip -l`, `zipinfo`, извлечение `classes*.dex`, `lib/*`, `assets/*`, `res/*`.
2. **Ресурсы и manifest**: `apktool d` (два прохода: только ресурсы и полный со smali).
3. **Java**: `jadx -d ... --no-res` → 1179 `.java`; ошибки декомпиляции — 16 методов.
4. **Smali**: полный apktool-проект (14 133 `.smali`) на случай, если jadx что-то потерял.
5. **Нативные библиотеки**:
   * `readelf -d/-S/-n` — зависимости, секции, NDK/ABI/сборка;
   * `nm -D` — экспорты/импорты;
   * `c++filt` — деманглинг (67 872 C++ символов в `libxrsoc.so`);
   * RTTI `_ZTS` и vtable `_ZTV` — иерархия классов;
   * `strings` — пути исходников (`/Users/sergej/.../native/xray-16/src/...`), консольные переменные,
     тексты ошибок, имена скриптовых функций.
6. **Сверка с upstream**: клонирован `OpenXRay/xray-16` (коммит `e973013`, 2026-11-23) — он лежит в
   `reference/openxray-upstream`. По нему видно, что именно добавлено форком.
7. **Ассеты**: извлечены и классифицированы (`.script`, `.ltx`, `.xml`, `.ps`, `.vs`, `.spawn`, `.nav`…).
8. **Торренты**: собственный bencode-парсер, восстановлены списки файлов и трекеры.

## 1.5. Ограничения

* **Тела C++-функций восстановить нельзя**: в `.so` нет DWARF, `.symtab` удалён, остались только
  динамические символы (имена), RTTI и vtable. Мы восстанавливаем *структуру* (классы, методы, модули,
  сигнатуры), но не реализацию.
* Часть Java-методов не декомпилировалась jadx (16 ошибок). Их smali-версии лежат в `src/apk_full/smali*`.
* Ресурсы `res/` декодированы не полностью в читаемый XML (там в основном `.webp`), но все файлы извлечены.
* Нативные символы экспортированы потому, что сборка линковалась с `-rdynamic`/аналогом; это подарок
  для реверса, но не гарантирует 100% полноты (приватные/инлайновые функции отсутствуют).

Дальше: [02-apk-structure.md](02-apk-structure.md)
