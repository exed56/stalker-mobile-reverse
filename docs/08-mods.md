# 08. Моды: каталог, установка, проверка

Моды — самая развитая часть лаунчера. Полный менеджер есть только в `ru.stalker.anomaly`
(у остальных игр — упрощённый `ModApi`/`ModDownload`), но каталоги и whitelist общие.

## 8.1. Каталог

`ModDownload.MANIFEST = https://stalker-mobile.ru/files/mods/manifest.json`

Формат мода:

```json
{
  "id": "anomaly_dependencies",
  "game": "anomaly",
  "title": "…",
  "author": "…",
  "version": "…",
  "size_mb": 0.1,
  "category": "Библиотеки",
  "tagline": "…",
  "description": ["…"],
  "source": "https://github.com/…",
  "download": "https://…zip",
  "parts": [ { "id": "base", "required": true, "files": [ … ] } ]
}
```

Дополнительно в APK лежит `assets/anomaly/mods_catalog.json` — офлайн-каталог на **101 мод**
(графика, геймплей, интерфейс, звук, сюжет, оружие, библиотеки, исправления) с превью `.webp`.

`p2p/mods/index.json` — торрент-каталог тяжёлых модов (Gunslinger ~2,1 ГБ, «Фотограф»).

## 8.2. Whitelist

`assets/<game>/mods_whitelist.txt` — ~1 400 путей, которые разрешено записывать моду:

```
gamedata/configs/.gitattributes
gamedata/configs/axr_options.ltx
gamedata/configs/mobile_mercs.ltx
gamedata/configs/openxray.ltx
gamedata/scripts/…
gamedata/textures/…
```

Это защита от:
* **zip-slip** (`../../`) и абсолютных путей;
* подмены критичных файлов (`fsgame.ltx`, `user.ltx`, бинарников);
* записи вне `gamedata`.

При импорте путь нормализуется и сверяется с whitelist; лишнее отбрасывается.

## 8.3. Установка из архива

`ModImport` + `SevenZip` + `LzmaDecoder` + `ModRar` + `ArchiveCheck`:

1. пользователь выбирает `zip`, `7z` или `rar` (в т.ч. через «Поделиться» из файлового менеджера —
   `intent-filter` `application/zip|x-7z-compressed|rar` в `anomaly.LauncherActivity`);
2. `ModImport.open()` определяет формат:
   * ZIP — `java.util.zip`;
   * 7z — собственный парсер контейнера + **LZMA-декодер на Java** (`LzmaDecoder`), включая
     solid-блоки, кодеки LZMA/LZMA2/BCJ;
   * RAR — `libmodrar.so` (JNI: `open/next/read/skip/size/dir/encrypted/close`);
3. `ArchiveCheck.verify()` проверяет целостность (CRC), пути и лимиты размера;
4. `ModImport` раскладывает файлы по `gamedata`, соблюдая whitelist;
5. `ModLibrary` ведёт библиотеку модов:
   * `load_order.txt` — порядок загрузки (перетаскивание карточек в UI);
   * `.xrignore` — игнорируемые файлы;
   * профили (`mod_profiles`) — наборы включённых модов;
   * `allOff()` — быстрый «выключить всё»;
6. `ModDeps` разруливает зависимости (например, Anomaly Dependencies), `ModTrust` запоминает
   хэши файлов и предупреждает об изменениях, `ModCheck` делает статический анализ Lua/LTX.

## 8.4. Проверка модов (`ModCheck`)

Статический анализатор Lua 5.1:

* ищет вызовы `namespace.func(...)` и определения `function ns.f(...)` / `ns.f = ...`;
* исключает стандартные пространства (`string`, `table`, `math`, `db`, `alife`, `level`, `actor`,
  `ui`, `xr_logic`, `smart_terrain`, `rx_utils` и др. — список `LUA_STD`);
* проверяет локальные переменные, аргументы функций, циклы `for … in`;
* собирает колбэки (`RegisterScriptCallback`, `AddScriptCallback`);
* проверяет LTX-секции (`[section]`, `![section]`, `@[section]`);
* формирует отчёт: ошибки/предупреждения/совместимость.

`ModTrust` дополнительно:
* считает подпись файлов (SHA-256), хранит в `mod_trust.json`;
* `visualOnly()` — определяет, меняет ли мод только визуал (текстуры/шейдеры), чтобы не пугать
  игрока «сохранения не загрузятся»;
* `service()` — служебные файлы.

## 8.5. Типы модов

* **визуальные** (текстуры/шейдеры) — безопасны, можно включать/выключать;
* **геймплейные** (скрипты/конфиги) — требуют проверки совместимости;
* **библиотеки** (Anomaly Dependencies и т.п.) — обязательные зависимости;
* **сюжетные** — добавляют квесты/локации;
* **оружейные** — модели/анимации/баланс (Gunslinger и т.п.).

## 8.6. Ограничения

* Сохранения, сделанные с модом, после его удаления могут не загрузиться (об этом прямо пишет
  `ModDownload.DEFAULT_WARNING`);
* моды не из whitelist-каталога ставятся вручную и могут ломать игру;
* RAR с паролем не поддерживается (`ModRar.encrypted()`);
* 7z-архивы с нестандартными кодеками могут не открыться (реализованы LZMA/LZMA2/BCJ, без PPMd/Bzip2);
* на SoC/CoP/CS/NS/TS менеджер модов упрощён (нет профилей и drag-reorder).

Дальше: [09-rebuild.md](09-rebuild.md)
