# 02. Анатомия APK

## 2.1. ZIP-содержимое

Всего 6 783 записи.

| Категория | Сжатый размер | Распакованный | Доля |
|---|---:|---:|---:|
| `res/` (UI-графика) | 94,72 МБ | 94,73 МБ | 55% |
| `lib/arm64-v8a/` | 36,02 МБ | 129,85 МБ | 21% |
| `assets/` | 31,80 МБ | 157,03 МБ | 19% |
| `classes.dex` + `classes2.dex` | 6,66 МБ | 14,84 МБ | 4% |
| `META-INF/` (подпись) | 0,51 МБ | 1,56 МБ | <1% |
| `resources.arsc` | 0,39 МБ | 0,39 МБ | <1% |

`res/*.webp` не сжимаются (`doNotCompress` в `apktool.yml`), поэтому `res` почти не жмётся.
Нативные `.so` сжимаются в 3,6 раза (LTO + общие секции).

## 2.2. Состав `lib/arm64-v8a`

| Файл | Размер | Роль |
|---|---:|---|
| `libxrsoc.so` | 57,0 МБ | движок X-Ray (SoC-ветка: `soc`, `ns`) |
| `libxrcop.so` | 58,9 МБ | движок X-Ray (CoP-ветка: `cop`, `cs`, `anomaly`, `ts`, `gamma`) |
| `libtorrent4j.so` | 15,9 МБ | BitTorrent-клиент (JNI-обёртка libtorrent) |
| `libc++_shared.so` | 1,25 МБ | C++ runtime NDK |
| `libSDL2.so` | 1,28 МБ | SDL2 (окно, ввод, звук, Android-хост) |
| `libopenal.so` | 1,08 МБ | OpenAL Soft (звук) |
| `libskinview.so` | 0,58 МБ | мини-рендер 3D-скина для UI (OpenGL ES) |
| `libmodrar.so` | 0,14 МБ | распаковка RAR-модов |

Все библиотеки — `arm64-v8a`, ELF64 AArch64, Android 26+.
`libtorrent4j.so` единственная **не stripped** (есть `.symtab` и отладочные имена).
У `libxrsoc.so`/`libxrcop.so` удалён `.symtab`, но сохранены **динамические символы** (см. docs/04).

## 2.3. DEX

* `classes.dex` — 10,5 МБ: `ru.stalker.hub`, `org.libtorrent4j`, часть игровых пакетов;
* `classes2.dex` — 5,0 МБ: остальные `ru.stalker.*` и `org.libsdl.app`.

Всего классов после декомпиляции — 1 179 Java-файлов:

| Пакет | Файлов |
|---|---:|
| `ru.stalker.soc` | 121 |
| `ru.stalker.cop` | 126 |
| `ru.stalker.cs` | 118 |
| `ru.stalker.anomaly` | 129 |
| `ru.stalker.ns` | 124 |
| `ru.stalker.ts` | 124 |
| `ru.stalker.hub` | 16 |
| `org.libtorrent4j` | 399 |
| `org.libsdl.app` | 22 |

(в счёт входят синтетические `$$ExternalSyntheticLambda*`, которых особенно много в UI-классах).

## 2.4. Manifest

`package="ru.stalker.soc"`, `compileSdkVersion=34`, `minSdkVersion=26`.

### Компоненты

* **`ru.stalker.hub.HubActivity`** — MAIN/LAUNCHER, экран выбора игры;
* **`ru.stalker.hub.App`** — `Application`, инициализирует каналы всех игр, P2P, crash handler;
* **`ru.stalker.hub.DogonJob`**, **`P2pJob`** — JobService для отложенных покупок и P2P-докачки;
* для каждой игры `<g>`:
  * `ru.stalker.<g>.LauncherActivity` — лаунчер игры;
  * `ru.stalker.<g>.GameActivity` — SDL-активити движка, `process=":game_<g>"`, `hardwareAccelerated=false`,
    `launchMode=singleTask`;
  * `ControlsActivity`, `GamepadActivity`, `DonateActivity`, `SavesActivity`, `PayActivity`;
  * `DownloadService` (foreground, dataSync), `CoopKeepAlive` (foreground, `process=":game_<g>"`);
  * `UpdateJobService` (JobScheduler, обновления).

`anomaly.LauncherActivity` дополнительно принимает `VIEW/SEND` для `zip/7z/rar` — импорт модов
«поделиться файлом».

### Разрешения

```
INTERNET, ACCESS_NETWORK_STATE, WAKE_LOCK,
FOREGROUND_SERVICE, FOREGROUND_SERVICE_DATA_SYNC, POST_NOTIFICATIONS,
RECEIVE_BOOT_COMPLETED, VIBRATE, RECORD_AUDIO,
READ_EXTERNAL_STORAGE (max 32), WRITE_EXTERNAL_STORAGE (max 29),
MANAGE_EXTERNAL_STORAGE,
ru.stalker.permission.SETTINGS (signature)
```

`MANAGE_EXTERNAL_STORAGE` нужен, чтобы читать/писать папки игр в `Download/…` и на SD-карте.
`usesCleartextTraffic=true` — есть HTTP-зеркала (`http://64.188.91.228`, `http://192.144.58.41`).
`extractNativeLibs=true`, `largeHeap=true`, `gwpAsanMode=always`, `allowNativeHeapPointerTagging=false`.

`<queries>` перечисляет пакеты `ru.stalker.cop`, `ru.stalker.cs`, `ru.stalker.anomaly` — лаунчер умеет
подхватывать установленные отдельные версии и импортировать их настройки/сохранения.

## 2.5. Подпись

В APK есть JAR-файлы v1 (`META-INF/MANIFEST.MF`, `STALKER.SF`, `STALKER.RSA`), но фактически
приложение подписано **APK Signature Scheme v2 и v3** (проверено `apksigner verify`):

```
Verified using v1 scheme (JAR signing): false
Verified using v2 scheme (APK Signature Scheme v2): true
Verified using v3 scheme (APK Signature Scheme v3): true
```

```
subject = C=RU, O=Personal, CN=STALKER Native
issuer  = C=RU, O=Personal, CN=STALKER Native
```

Сертификат самоподписанный, не от Google Play. При этом **обновления проверяются отдельно**:
`UpdateChecker` содержит встроенный ECDSA-публичный ключ и проверяет подпись скачанного APK
(см. docs/06).

## 2.6. Ресурсы

`res/` — 2 026 файлов, 100 МБ. Layout-XML отсутствуют: весь UI строится кодом (`View`, `Canvas`, `Paint`).
Ресурсы — это спрайты интерфейса:

* `res/drawable-nodpi/` — 949 `anomaly__*`, 826 `cop__*`, 109 `ns__*`, 43 `cs__*`, 30 `soc__*`, 31 `ts__*`,
  плюс `hub_*` (фон, логотип, плитки игр);
* из них: кнопки HUD (`btn_fire`, `btn_aim`, `btn_inventory`…), карты (`sc_zmap_*`), рамки, плашки,
  иконки предметов, аватары;
* `res/drawable/` — векторные иконки приложения и уведомлений;
* `res/values/strings.xml` — всего 7 строк (`app_name` и имена игр) — весь остальной текст в Java.

`resources.arsc` — 0,39 МБ, таблица ресурсов.

## 2.7. assets

4 748 файлов, 157 МБ. Это **слой движка/игр**, а не данные игры:

```
assets/<game>/overlay/{shaders,scripts,configs,levels,textures,meshes}
assets/anomaly/{mods, mods_catalog.json, mods_whitelist.txt, i18n/en.json, mod_ref.txt, *.toc.tsv}
assets/cop/coc/…, assets/ts/coc/…      мини-моды Call of Chernobyl
assets/ns/NS_OGSR.torrent
assets/p2p/{anomaly-1.5.3.torrent, mods/*.torrent, mods/index.json}
```

Подробно — в [05-assets.md](05-assets.md).

## 2.8. Строки сборки (форензика)

В `libxrsoc.so`:

```
/Users/sergej/Downloads/S.T.A.L.K.E.R/native/xray-16/src/...
Dec  3 2026 14:42:22
Android (13624864, +pgo, -bolt, +lto, -mlgo, based on r530567e) clang version 19.0.1
Linker: LLD 19.0.1
NDK r28c
```

То есть сборщик — пользователь `sergej`, дерево `native/xray-16`, NDK r28c, clang 19, LTO+PGO,
дата 3 декабря 2026. Это подтверждает форк обычного OpenXRay.

Дальше: [03-java-architecture.md](03-java-architecture.md)
