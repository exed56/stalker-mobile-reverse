# 03. Архитектура Java-кода

## 3.1. Общая картина

Всё приложение — один APK с шестью почти одинаковыми «лаунчер-пакетами». Каждый пакет
(`ru.stalker.soc`, `.cop`, `.cs`, `.anomaly`, `.ns`, `.ts`) содержит свой набор классов
`LauncherActivity`, `GameActivity`, `GameFiles`, `GameDownload`, `GameSettings`, `SettingsPage`,
`ShopPage`, `SocialPage`, `MpLobby`, `ModsPage`, `CoopApi`, `CoopTunnel` и т.д.

Причина дублирования — разные константы (имя игры, endpoint `?g=`, тексты, drawable, набор экранов,
разные движки). Логика при этом скопирована почти дословно; отличия — в деталях (см. 3.5).

```
ru.stalker.hub      — оболочка: выбор игры, новости, промо, P2P-раздача, обновления
ru.stalker.<game>   — лаунчер конкретной игры + SDL-активити + UI-оверлеи
org.libsdl.app      — стандартный SDL2 Android-хост (SDLActivity/SDLSurface)
org.libtorrent4j    — Java-обёртка libtorrent (P2P)
```

## 3.2. Хаб (`ru.stalker.hub`, 16 классов)

| Класс | Роль |
|---|---|
| `App` | `Application`: инициализирует `Channel` всех игр, crash handler, `P2p.init`; определяет процесс (`:game_*`) |
| `HubActivity` | главный экран: плитки игр, фон, новости, промо, «онлайн», импорт настроек, запуск игры |
| `Channel` | HTTP-клиент с CDN-релеем `cdn.stalker-mobile.ru` (чанки base64, ping/part) |
| `P2p` | BitTorrent-менеджер (libtorrent4j), политика раздачи/скачивания, resume, статистика |
| `P2pJob` | JobService: фоновая P2P-докачка |
| `TorrentDownload` | загрузка одного торрента (NS OGSR), проверка хэша, прогресс |
| `DogonJob` | JobService: отложенная проверка «догона» покупки в магазине (`/api/shop/dogon`) |
| `NsGithub` | загрузчик NS OGSR с GitHub Releases через зеркала, 4 потока, SHA-256 |
| `HubNews`, `PromoSlot`, `PromoBadge`, `Markup` | новости/акции/разметка текста |
| `SettingsImport` | импорт настроек из отдельных установленных версий (`ru.stalker.cop/cs/anomaly`) |
| `Skin`, `Torrent…` | модели данных |

## 3.3. Лаунчер игры (на примере `soc`)

### Основные классы

| Класс | Назначение |
|---|---|
| `LauncherActivity` (5 053 строки) | весь UI лаунчера: главная, загрузка, настройки, раскладка, моды, магазин, соцсеть, MP, кооп |
| `SocHome` (`CopHome`, `CsHome`) | отрисовка главного экрана (Canvas): логотип, кнопки, статусы |
| `GameActivity` (3 445 строк) | `SDLActivity`: загрузка `.so`, проброс аргументов, все JNI-методы, оверлеи HUD |
| `GameFiles` | поиск папки игры, проверка архивов, распаковка overlay, `fsgame*.ltx`, `user.ltx`, RAM-лимиты |
| `GameDownload` | скачивание `gamedata.db0…dbb` с Яндекс.Диска/Google Drive/URL, resume, CRC |
| `DownloadService` | foreground-сервис загрузки |
| `GameSettings` | реестр настроек (`Opt`), чтение/запись `user.ltx`, пресеты графики |
| `SettingsPage`, `SettingsWidgets` | UI настроек |
| `ControlsActivity`, `ControlsPanel`, `ControlsEditBar`, `LayoutFile`, `KeyBinds` | редактор экранных кнопок, раскладки, привязки клавиш |
| `TouchControls` | сенсорное управление (5 схем: «Штурм», «Призрак», «Стрелок», «Тактика», «Классика»), гироскоп, автонаведение |
| `GamepadActivity` | настройка геймпада |
| `MpLobby`, `MpHq`, `MpMaps` | сетевая игра: лобби, режимы, карты, рейтинг |
| `ArenaHud`, `WarHud`, `SquadHud`, `MercPanel`, `InvOverlay`, `TalkOverlay`, `LiveHud` | игровые оверлеи |
| `CoopApi`, `CoopTunnel`, `CoopChat`, `CoopKeepAlive`, `CoopLog`, `VoiceChat` | кооператив и голосовой чат |
| `ShopApi`, `ShopPage`, `ShopHome`, `ShopMini`, `ShopPacks`, `Armory` | внутриигровой магазин за жетоны |
| `SocialApi`, `SocialPage`, `SocialViews`, `SocialArt`, `Legends`, `LegendCard`, `FallenWall`, `FallenPlaque` | соцсеть, «Легенды», стены павших |
| `LivePage`, `LiveArt`, `LiveHud`, `LiveSync`, `LiveTalkLines` | «живые» клоны игроков (см. docs/07) |
| `WarPage` | войны кланов, территории, контракты |
| `ModsPage`, `ModApi`, `ModDownload`, `ModImages` | моды (для anomaly — ещё `ModManager`, `ModCatalog`, `SevenZip`, `LzmaDecoder`, `ModRar`, `ArchiveCheck`…) |
| `CloudSaves` | облачные сохранения |
| `CrashReporter`, `Telemetry` | отчёты о вылетах и телеметрия |
| `UpdateChecker`, `UpdateJobService` | автообновление APK с проверкой подписи |
| `Presence`, `Broadcasts`, `RemoteConfig` | онлайн, новости, удалённые тексты |
| `GoogleAuth` | вход через Google (Credential Manager) |
| `PayActivity`, `DonateActivity`, `TopupWeb` | оплата жетонов (CloudTips) |
| `BetaCredits`, `Broadcasts`, `OnlineBadge` | бета-бейджи, счётчик онлайна |
| `Stage` | принудительная конфигурация (локаль/масштаб) |
| `MenuBackdrop`, `ZoneBackdrop`, `PlateDrawable`, `AvatarForge`, `SkinView3D`, `SkinViewNative` | графика UI, 3D-просмотр скинов |

### UI без XML

Ни одного `res/layout/*.xml` нет. Весь интерфейс — кастомные `View`, рисование на `Canvas`,
`GradientDrawable`, `Paint`, `Typeface.create("sans-serif-condensed")`. Спрайты — `.webp` из `res/drawable-nodpi`.

### Поток запуска игры

```
LauncherActivity.play()
  ├─ проверка: идёт импорт мода? игра уже стартует?
  ├─ GameFiles.checkMixed() / checkArchives()   — валидация gamedata.db0…dbb
  ├─ LooseZipImport.finishPending()             — докат распакованного zip-мода
  ├─ GameFiles.prepare()
  │    ├─ mkdir appdata/{logs,savedgames,screenshots}
  │    ├─ если stamp изменился — delete gamedata + extractTree(assets/<game>/overlay)
  │    ├─ setUserSettings(user.ltx): vid_mode, fps, vsync, aim assist, mouse_smooth
  │    ├─ applyGraphics() / applyGamepad() / limitTextures() (по объёму RAM)
  │    └─ запись fsgame_native.ltx
  └─ startActivity(GameActivity) с extras:
       fsltx, ovlm, args, foto, width/height, look_sens, btn_scale, btn_alpha,
       crash_file, shop_dir, audio_drivers, ui_render, gpu,
       coop_role/room/key/relay/nick/mode, arena_*, help_off
```

`GameActivity` (наследник `SDLActivity`):

```
onCreate()
  ├─ выбор software/hardware UI по GPU (Adreno → software)
  ├─ Os.setenv: XRAY_FSLTX, XRAY_OVLM, XRAY_CRASH_FILE, XRAY_EARLY_LOG,
  │              XRAY_TEX_CACHE, XRAY_FRAME_TRACE, XRAY_STATUS/HANG/SIGNAL/STAGES/PERF_FILE,
  │              ALSOFT_LOGFILE/LOGLEVEL, SDL_ANDROID_BUFFER_WIDTH/HEIGHT
  ├─ super.onCreate() → SDL загружает c++_shared, SDL2, xrsoc/xrcop и вызывает SDL_main
  ├─ makeControls() → TouchControls
  ├─ SquadHud + CoopChat + InvOverlay + TalkOverlay + MedalToast + FallenPlaque + HelpCall
  └─ периодические опросы JNI: nativeHudState, nativeMenuState, nativeInvState,
      nativeLiveSnap/Status, nativeCoopStatus, nativeMercStatus, nativeArenaPoll…
```

### Контракт JNI (сокр.)

`GameActivity` объявляет ~44–47 `native`-методов; полный список — в `native/recovered/jni_*.txt`.
Основные группы:

* ввод: `nativeTouchCursor`, `nativeCursorRelative/Visible`, `nativeSetLookSmooth`, `nativeSetAimAssist`,
  `nativeSetView`, `nativeSetSprint`, `nativeFly`, `nativeCarCommand`;
* HUD/инвентарь: `nativeHudState`, `nativeInvState`, `nativeInvAction`, `nativeInvOverlay`,
  `nativeItemCounts`, `nativeSlotInfo`, `nativeUseItem`, `nativeInspectWeapon`, `nativeWeaponGL`,
  `nativeWeaponZoom`, `nativeSetItemLists`;
* диалоги: `nativeTalkState`, `nativeTalkAction`, `nativeTalkOverlay`, `nativeLiveTalkPoll/Push`;
* кооп/MP: `nativeCoopStatus`, `nativeCoopChat`, `nativeCoopChatSend`, `nativeCoopHostLive`,
  `nativeArenaPoll`, `nativeWarKit`, `nativeMercSquad/Command/Status`;
* магазин: `nativeShopDeliver`, `nativeShopDone`;
* прочее: `nativeStartupStage`, `nativeSkipVideo`, `nativeAudioRouteChanged`, `nativeHaptics`,
  `nativeSetRefreshModes`.

`ts.GameActivity` использует **динамическую регистрацию JNI**: при загрузке библиотеки он собирает
имена и сигнатуры всех native-методов и вызывает `nativeBindTs(String[] names, String[] sigs)`.
Это позволяет одному `libxrcop.so` обслуживать и `ts`, и другие пакеты.

## 3.4. `GameFiles` — ядро работы с файлами

Ключевые константы:

```java
OWN_DIR = "openxray";              // рабочая папка движка внутри папки игры
FSGAME  = "fsgame_native.ltx";
appdata/{logs,savedgames,screenshots}
SHARED_MANIFEST = ".overlay_manifest.txt";
```

* **Поиск игры**: известные имена (`Download/Stalker`, `STALKER`, `S.T.A.L.K.E.R…`, `OpenXRay`),
  затем BFS до 1500 папок глубиной 4 по внутренней памяти и SD-картам; выбирается папка с максимальным
  числом `gamedata.db*` (нужно ≥ 12).
* **Проверка архивов**: `gamedata.db0…dbb` (+`dbc`, `dbd` для 1.0006), проверка размера/заголовка.
* **Overlay**: при каждом обновлении APK (`apkStamp`) распаковывает `assets/<game>/overlay` в
  `<game>/openxray/gamedata`, сохраняя пользовательские файлы в `.mods_keep`.
* **RAM-политика**: `limitTextures()` по `totalMem` (<3,3 ГБ → texture_lod 2, <4,7 ГБ → 1, иначе 0).
* **fsgame**: генерирует `fsgame_native.ltx` с путями `$app_data_root$`, `$game_data$`, `$arch_dir$`.

## 3.5. Отличия игровых пакетов

| Пакет | Особенности |
|---|---|
| `soc` | базовая реализация; `LooseZipImport`, `ModApi`, `ModDownload`, `Legends`, `FallenWall` |
| `ns` | почти копия `soc`, но данные — NS OGSR (`.sq_base`, 33,7 ГБ), торрент+GitHub |
| `cop` | + `CocArchives`, `CocFiles` (Call of Chernobyl), `MpMaps`, `SaveUpload`, `SettingsExport` |
| `cs` | + `MpMaps`, `SettingsExport`; свои карты и баланс |
| `anomaly` | + `Lang`, `RadioMusic`, полный менеджер модов (`ModManager`, `ModCatalog`, `ModCheck`, `ModDeps`, `ModImport`, `ModLibrary`, `ModRar`, `ModTrust`, `SevenZip`, `LzmaDecoder`, `ArchiveCheck`), `ModArt`; импорт zip/7z/rar через Intent |
| `ts` | + `CocArchives`, `CocFiles`, `MpMaps`, `SaveUpload`, `SettingsExport`; движок CoP + shaders True Stalker; динамический JNI (`nativeBindTs`) |

## 3.6. Сторонние библиотеки

* **`org.libsdl.app`** — стандартный SDL2 Android-хост (22 класса). Загружает `libSDL2.so` и
  `libxrsoc.so`/`libxrcop.so` через `getLibraries()`.
* **`org.libtorrent4j`** — 399 классов, Java/JNI-биндинги libtorrent: `SessionManager`, `TorrentInfo`,
  `TorrentHandle`, `Alerts`, `Sha1Hash`, `SettingsPack` и т.д.
* **`libskinview.so`** — собственный мини-рендер скинов (JNI: `create`, `draw`, `mount`, `prepare`,
  `glInit`, `glRelease`, `item`, `accent`, `transparent`).
* **`libmodrar.so`** — распаковка RAR (JNI `ModRar`).

## 3.7. Безопасность/приватность в коде

* `UpdateChecker`: ECDSA-ключ в коде, проверка подписи APK перед установкой обновления.
* `Channel.routable()`: CDN-релей разрешён только для своего хоста и только для `/api/*` и
  `/files/update/*.json`, `/files/mods/manifest.json` — защита от SSRF/подмены.
* `CrashReporter`: согласие пользователя, `install_id`, отправка логов на `/api/reports`.
* `Telemetry`: сэмплы производительности (fps/frame time) в файл и на сервер.
* `ModTrust`/`ModCheck`/`ModDeps`: проверка модов (доверие, зависимости, конфликты).
* `GoogleAuth`: Google ID token через Credential Manager (web client id в коде).
* `CoopLog`: во время коопа журнал связи/игры уходит разработчикам (об этом честно написано в UI).

Дальше: [04-native-engine.md](04-native-engine.md)
