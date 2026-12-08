# 11. Как запускаются Anomaly, True Stalker и «Народная солянка»

Это отдельный разбор трёх самых интересных профилей: что именно делает лаунчер, какие файлы
ожидает, какие аргументы получает движок и какие патчи движка за это отвечают.

## 11.1. Общая схема (одна на всех)

```
LauncherActivity.play()
 ├─ поиск папки игры (GameFiles.findGameDir)
 ├─ проверка архивов (GameFiles.checkArchives / missingArchives)
 ├─ GameFiles.prepare():
 │    ├─ создать <game>/openxray/appdata/{logs,savedgames,screenshots}
 │    ├─ при обновлении APK: сохранить пользовательские файлы → удалить gamedata →
 │    │   распаковать assets/<game>/overlay в <game>/openxray/gamedata
 │    ├─ записать <game>/openxray/fsgame*.ltx (пути к данным)
 │    └─ записать/обновить <game>/openxray/appdata/user.ltx (видео, fps, управление)
 └─ startActivity(GameActivity)
      ├─ intent extras: fsltx, ovlm, args, width/height, look_sens, btn_scale/alpha,
      │                 crash_file, shop_dir, audio_drivers, ui_render, gpu, coop_*
      └─ SDLActivity → dlopen(c++_shared, SDL2, xrsoc|xrcop) → SDL_main(args)
```

Разница только в:

* **какая библиотека** (`xrsoc` или `xrcop`);
* **какая папка данных** и какой `fsgame`;
* **какие аргументы** командной строки;
* **какой overlay** распаковывается из APK.

| Игра | Библиотека | Папка данных | Overlay | Ключевые аргументы |
|---|---|---|---|---|
| Anomaly | `libxrcop.so` | `<game>/db` | `assets/anomaly/overlay` | `-anomaly -lack_of_shaders -nosplash -force_flushlog` |
| True Stalker | `libxrcop.so` | `<game>/content/resources`, `content/patches` | `assets/ts/overlay` (+ `ts/coc`) | `-nosplash -force_flushlog -truestalker -gunslinger` |
| NS OGSR | `libxrsoc.so` | `<game>/gamedata.sq_*` | `assets/ns/overlay` | `-shoc -ns -nosplash -force_flushlog` |

---

## 11.2. Anomaly и «Monolith engine»

### Важно: Monolith в APK нет

Оригинальная Anomaly 1.5.3 на ПК работает на **X-Ray Monolith Edition** — 64-битном форке
X-Ray 1.6.02 / Call of Chernobyl 1.4.22 с DirectX 8–11. В этом Android-порте **бинарников Monolith
нет**. Вместо них стоит `libxrcop.so` — Android-порт OpenXRay с режимом совместимости с Anomaly.

Признаки этого прямо в бинарнике:

* глобальная переменная `AnomalyMode`;
* namespace `anomaly::` — 82 символа: `actor_fire`, `bullet_hit`, `before_hit`, `hit_modifier`,
  `dispersion_*`, `ironsights_factor`, `crosshair_*`, `footstep`, `key_hook`, `menu_mode`,
  `install_xml_hook`, `reload_hud`, `ScriptLight`, `ScriptGlow`, `register_console` и др.;
* поддержка **DLTX** (модификация LTX-секций) и **DXML** (хук чтения XML);
* `AnomalyMP()`, `mobile_arena_*`, `mobile_war_*`;
* строки `-anomaly`, `-lack_of_shaders`, `-gamma`, `-dl…`;
* игровые классы Anomaly/CoC: `game_sv_CaptureTheArtefact`, `game_cl_CaptureTheArtefact`,
  `CStalkerActionGetOutOfAnomaly`, `CStalkerActionDetectAnomaly` и т.д.

То есть данные Anomaly (архивы Monolith) используются как контент, а исполняет их
OpenXRay-совместимый движок.

### Что делает лаунчер

`ru.stalker.anomaly.GameFiles`:

```
OWN_DIR      = "openxray"
FSGAME       = "fsgame.ltx"
архивы       = db/configs/{ai,configs,scripts,spawns}.db0
               db/{files,shaders}.db0
               db/levels/level_*.db0 + levels.db0
               db/meshes/{anims,meshes,meshes_actors,meshes_dynamics,meshes_weapons}.db0
               db/sounds/*.db0
               db/textures/*.db0/db1…
```

`prepare()` (smali `GameFiles.smali`, метод `prepare`):

1. `ownDir = <game>/openxray`;
2. `gamedata = <game>/openxray/gamedata`, `appdata = <game>/openxray/appdata`;
3. если APK обновился (`versionCode:lastUpdateTime` ≠ `.overlay_stamp`) или шейдеров < 100:
   * сохраняет пользовательские файлы в `.mods_keep`;
   * **сохраняет `configs/axr_options.ltx`** (настройки Anomaly);
   * удаляет `gamedata` и распаковывает `assets/anomaly/overlay` → `openxray/gamedata`;
   * восстанавливает `axr_options.ltx` и пользовательские файлы;
4. пишет `openxray/fsgame.ltx`:

```
$app_data_root$ = $fs_root$\appdata\
$arch_dir$      = $fs_root$\..\db\          ; <game>/db
$arch_dir_configs$  = $arch_dir$\configs\
$arch_dir_maps$     = $arch_dir$\levels\
$arch_dir_meshes$   = $arch_dir$\meshes\
$arch_dir_sounds$   = $arch_dir$\sounds\
$arch_dir_textures$ = $arch_dir$\textures\
$arch_dir_resource$ = $arch_dir$\mods\
$arch_dir_patches$  = $arch_dir$\patches\
$arch_dir_addons$   = $arch_dir$\addons\
$arch_dir_mobile_mods$ = $arch_dir$\mobile_mods\   ; кроме MP-арен
$game_data$ = $fs_root$\gamedata\
```

5. если нет `user.ltx` — создаёт `configs/axr_options.ltx` с `video/hud/show_minimap = true`;
6. по объёму RAM выбирает пресет графики (0/1/2), пишет `vid_mode`, `rs_fps_limit`,
   `rs_v_sync`, `rs_perf_pressure_force`, `mobile_aim_assist`, `mouse_smooth`,
   `al_mobile_radius`, `texture_lod`;
7. `bindAnomalyKeys()` — добавляет `bind_sec` для `custom1…custom20`, `quick_use_*`, `freelook`,
   `cam_zoom_in` (мобильные кнопки);
8. `applyGamepad()`, `applyGraphics()`, `limitTextures()`.

### Откуда берутся данные

`ru.stalker.anomaly.GameDownload` + `DownloadService`:

* **P2P**: торрент `assets/p2p/anomaly-1.5.3.torrent`, infohash
  `d79ff81182be059b1b0f087f9b9fec0e52da52cc`, имя раздачи `db`, 67 файлов, 17,15 ГБ;
  web-seed `https://stalker-mobile.ru/files/p2p/anomaly-1.5.3/` и `http://192.144.58.41/...`;
  качается сразу в `<game>/db`;
* **архив**: `.7z` (ModDB/своё зеркало) или `.zip` — лаунчер **читает архив потоком** и
  распаковывает только записи `db/…` (`targetOf()`), без промежуточной копии 17 ГБ;
* **Яндекс.Диск / Google Drive / прямая ссылка** — папка `db` или архив;
* архив с сервера `Anomaly-1.5.3-Full.2.7z` больше не раздаётся (тысячи загрузок по 9,7 ГБ);
  в коде осталась константа `GAME_ARCHIVE_URL`, но она считается «недоступной»;
* проверка: 12 «главных» архивов + `missingArchives()`; лишние/повторные `(1)` архивы
  блокируют запуск (движок подхватывает все `.db` подряд).

### Аргументы движка

Собираются в `LauncherActivity.m424lambda$play$97…`:

```
-anomaly -lack_of_shaders -nosplash -force_flushlog
[-no_gl_thread]          ; pref no_gl_thread или производитель "ayn"
[-nointro]               ; по умолчанию включено
[-gl_strict]             ; pref gl_strict
-sid <social_id>
[-third_person]
[-modded]                ; есть моды
[-catalog_mods]          ; только моды из каталога
[-shop_resume]           ; недоделанная доставка магазина
[coop/arena аргументы]
[testArgs]
```

`-anomaly` включает `AnomalyMode`; `-lack_of_shaders` разрешает запуск без полного набора
шейдеров; `-force_flushlog` — сброс лога на диск (для отчётов о вылетах).

### Overlay Anomaly (28 МБ, 988 файлов)

* `shaders/gl` + `shaders/gl_r1` — 326 `.ps`, 183 `.vs`, 132 `.h`, 81 `.s`;
* `scripts/` — 24 скрипта (`axr_main`, `mobile_shop`, `mobile_sky`, `mobile_torch`, `mobile_radio`,
  `mobile_mask`, `mobile_invbox`, `pda`, `dynamic_news_manager`, `smart_terrain_warfare`, `heli_*`,
  `dxml_core`…);
* `configs/openxray.ltx`, `mod_system_zzz_mobile_arena.ltx`, MP-UI (`ui_game_dm/tdm`,
  `mp_buy_menu`, `spawn`, `skin_selector`, `chat_mp`…);
* `levels/{l02_garbage,l10_red_forest,zaton}/level_mp.*` — MP-арены;
* `textures/{award,ui,wood}`, `meshes/physics`.

---

## 11.3. True Stalker

True Stalker — отдельная игра на платформе Call of Chernobyl. В APK это профиль `ru.stalker.ts`,
движок — всё тот же `libxrcop.so`, но с собственным нативным слоем `truestalker::`.

### Данные

`ru.stalker.ts.GameFiles` ожидает **64 архива**:

```
content/patches/xpatch_ts_05.db0 … db3
content/resources/ai.db
content/resources/anims.db
content/resources/configs.db
content/resources/levels.db0 … db5
content/resources/meshes.db0 … db18
content/resources/root.db
content/resources/scripts.db
content/resources/shaders.db
content/resources/sounds.db0 … db1
content/resources/spawns.db
content/resources/textures.db0 … db22
content/resources/xlocalization.db
```

Опционально — **Call of Chernobyl**: папка `<game>/coc/database` с 50 архивами
(`ai.db`, `anims.db`, `configs.db`, `levels`, `meshes`, `textures`, `xpatch_*`…), проверяются
по размеру и CRC32 (`CocArchives`).

`fsgame.ltx` для TS:

```
$app_data_root$ = $fs_root$\appdata\
$game_arch_mp$  = $fs_root$\..\mp\
$arch_dir_resources$ = $fs_root$\..\content\resources\
$arch_dir_patches$   = $fs_root$\..\content\patches\
$arch_dir_language$  = $fs_root$\..\content\language\
$game_data$          = $fs_root$\gamedata\
```

То есть `fs_root = <game>/openxray`, а данные — в `<game>/content/...`.

### Что делает `prepare()`

1. `ownDir = <game>/openxray` (или `openxray_gs` в режиме Gunslinger, или `openxray_coc` в режиме CoC);
2. распаковывает `assets/ts/overlay` → `openxray/gamedata` (626 шейдеров + конфиги),
   сохраняя пользовательские файлы в `.mods_keep`;
3. в режиме **Gunslinger** удаляет конфликтующие UI-скрипты (`GS_SKIP`), подменяет
   `openxray.ltx`, шейдеры;
4. в режиме **CoC**:
   * копирует `coc/gamedata` пользователя поверх overlay;
   * удаляет все `mobile_*` скрипты и `configs/ui`;
   * кладёт `sound_theme.script` и `mobile_shop.script` из `assets/ts/coc`;
   * пишет `configs/localization.ltx` (`language = rus`);
   * меняет в `openxray.ltx` `game_mode = cop` → `game_mode = unlock`;
   * переписывает `fsgame.ltx`: убирает все `$arch_dir*`, добавляет
     `$arch_dir$ = $fs_root$\..\coc\`;
5. создаёт `user.ltx`, при отсутствии — пресет по RAM, `renderer = renderer_r3`;
6. `applyGamepad`, `applyGraphics`, миграции.

### Аргументы движка

`LauncherActivity.m10049lambda$play$93…`:

```
-nosplash -force_flushlog -truestalker -gunslinger
[-no_gl_thread]
[-gl_strict]
-sid <social_id>
[-third_person]
[-coc -unlock_game_mode]     ; если включён Call of Chernobyl
[-gunslinger]                ; если найден мод Gunslinger
[-gs_hardcore]               ; если включён хардкор Gunslinger
[-modded]
[coop/arena аргументы]
[testArgs]
```

### Нативный слой `truestalker`

В `libxrcop.so` есть namespace `truestalker` (52 символа) и отдельные флаги:

* `truestalker_engine_call(const char*, bool)`, `truestalker::selftest_frame()`;
* `truestalker::script_register(lua_State*)`,
  `script_register_game_object_truestalker(luabind::class_<CScriptGameObject>&)`;
* игровой API: `save_game2/3`, `set_game_chapter`, `s_chapter`, `s_chapter_visible`,
  `get_active_tutorial`, `playing_time_*`, `add_article`, `get_head_visual`,
  `set_head_visual`, `get_torch_condition`, `torch_recharge_battery`, `set_weapon_addons_state`,
  `block_outfit_slot`, `add/remove_disabled_map`, `remove_from_ranking`, `cam_lerp4/5/6`,
  `get_temperature`, `cheats_mode_active`, `as_actor`, `true_obj/false_obj/noop_*`;
* `GunslingerMode`, `GunslingerLensFov/Frame/NextFrame`, namespace `gunslinger::` (363 символа) —
  совместимость с модом Gunslinger;
* CoC-режим: `-unlock_game_mode`, `game_mode`, `coc_open_lua_io`.

### Динамический JNI (важная деталь)

У `ru.stalker.ts.GameActivity` в бинарнике есть **только один** JNI-экспорт:

```
Java_ru_stalker_ts_GameActivity_nativeBindTs
```

При загрузке библиотеки Java перечисляет все свои native-методы, строит JNI-сигнатуры
(`tsSig`) и вызывает `nativeBindTs(String[] names, String[] sigs)`.
Нативная сторона регистрирует эти методы через `RegisterNatives`, подставляя реализации
из CoP-ветки (`nativeHudState`, `nativeTouchCursor`, `nativeSetView`, `nativeCoopStatus`…).
Поэтому один `libxrcop.so` обслуживает `cop`, `cs`, `anomaly` и `ts` без отдельной сборки.

### Загрузка

`ru.stalker.ts.GameDownload`:

* ссылка по умолчанию: `https://stalker-mobile.ru/files/truestalker/`;
* объём: **35 250 896 588 Б** (~32,8 ГиБ);
* качает файлы `content/...` по списку `DIRECT_FILES`, докачка по Range, проверка размера;
* `DownloadService` — foreground + WakeLock, можно свернуть;
* альтернатива — скопировать `content` с ПК вручную; лаунчер ищет папку и проверяет 64 архива.

---

## 11.4. «Народная солянка» (NS OGSR)

Профиль `ru.stalker.ns`, движок — `libxrsoc.so` (SoC-ветка), но с огромным слоем совместимости
с OGSR/NS.

### Данные

В отличие от SoC, здесь не `gamedata.db0…dbb`, а **4 SQLite-архива** в корне папки игры:

```
gamedata.sq_base          32 610 357 248 Б
gamedata.sq_base_configs      16 809 984 Б
gamedata.sq_patch            646 078 464 Б
gamedata.sq_patch_2          502 706 176 Б
```

`fsgame_native.ltx`:

```
$app_data_root$ = $fs_root$\openxray\appdata\
$game_data$     = $fs_root$\openxray\gamedata\
$arch_dir$      = $fs_root$                 ; <game>/gamedata.sq_*
```

Для режима «Фотограф» используется второй профиль:

```
$arch_dir_foto$      = $fs_root$\foto\
$arch_dir_foto_lite$ = $fs_root$\foto\lite\
$game_data$          = $fs_root$\openxray_foto\gamedata\
```

(поэтому есть `fsgame_native.ltx` и `fsgame_foto.ltx`, `openxray` и `openxray_foto`).

### Что делает `prepare()`

1. `ownDir = <game>/openxray` (или `openxray_foto`);
2. распаковывает `assets/ns/overlay` → `openxray/gamedata` (957 файлов, 100,8 МБ);
   в режиме «Фотограф» удаляет `ui_main_menu.script` и `ui_load_dialog.script`;
3. сохраняет пользовательские файлы в `.mods_keep`;
4. пишет `fsgame_native.ltx` / `fsgame_foto.ltx`;
5. `limitTextures()` по RAM (для foto — агрессивнее);
6. `applyGamepad`, `applyGraphics`, миграции.

### Аргументы движка

`LauncherActivity.m6208lambda$play$108…`:

```
-shoc -ns -nosplash -force_flushlog
[-no_gl_thread]
[-nointro]
[-gl_strict]
-sid <social_id>
[-third_person]
[-modded]
[-foto]                 ; режим «Фотограф»
[coop/arena аргументы]
[testArgs]
```

* `-shoc` — режим Тени Чернобыля (ресурсы/классы SoC);
* `-ns` — включает NS/OGSR-слой: `g_ns_*` флаги, `ns_*` методы (`CInventory::ns_*`,
  `CActor::ns_*`, `CCar::ns_*`, `CCustomDetector::ns_*`, `CSoundRender_Core::ns_room_env` и т.д. —
  **968 символов** с `ns_`/`ogsr`);
* `-foto` — `FotoMode` и оптимизации A-Life (`foto alife`, `__foto_*`, `FOTO`-логи).

### Нативные особенности NS

* `ns_hud_state_to_ogsr` — конвертация HUD-состояния в формат OGSR;
* `CInventory::ns_bag`, `ns_belt_cells`, `ns_backpack_volume`, `ns_to_bag`,
  `ns_is_active_slot_blocked` — рюкзак/пояс OGSR;
* `CCar::ns_*` — машины (багажник, фары, первый вид);
* `CCustomDetector::ns_pick_actor_detector`, `ns_passive_hint` — детекторы;
* `CCustomOutfit::ns_upgrade_key`, `CInventoryItem::ns_install_upgrade` — апгрейды;
* `CEncyclopediaArticle::ns_article_type`, `CInfoPortion::ns_xml_article_stats` — статьи/инфопорции;
* `ns_room_env`, `ns_room_probe`, `ns_ray_pick`, `ns_fill_efx` — звук/EFX;
* `CUICellItem::ns_condition_bar_fallback`, `CUIInventoryCellItem::ns_build_icon` — UI.

### Загрузка

`ru.stalker.ns.DownloadService`:

1. **GitHub (основной путь)**: `ru.stalker.hub.NsGithub` качает 4 файла `gamedata.sq_*`
   из `https://github.com/D1m0n93/NS_OGSR_Resourses/releases/download/latest/`
   (плюс зеркала `ghfast.top`, `gh-proxy.com`, `ghproxy.net`, `gh.llkk.cc`),
   4 потока, докачка, SHA-256, всего 33 775 951 872 Б;
2. **торрент**: `assets/ns/NS_OGSR.torrent` (infohash `09d362155cc8554db920a9c30ee952f0ed85438a`,
   имя `NS_OGSR`, 4 файла, 33,78 ГБ) через `P2p`/`TorrentDownload`;
3. **вручную**: пользователь копирует 4 файла в `Download/NS_OGSR`;
4. устаревший путь `GameDownload` (gamedata.db0…dbb) остался в коде, но для текущей NS OGSR
   не используется.

Проверка — `nsImageCount()` (4 файла), `lackSummary()`, подсказки про `.001`-тома и
переименованные `(1)` копии.

### Overlay NS (100,8 МБ, 957 файлов)

* 43 скрипта: `amk/`, `dsh/`, `jr/`, `laucer/`, `nemrude/`, `news/`, `ogsr/`, `ph/`, `rx/`,
  `sol/`, `sr/`, `swm/`, `tasks/`, `dialogs/`, `spawn/`, `ui/`, `mobile_merc.script`,
  `random_quests`, `move_mgr`, `xr_conditions_impl`;
* 24 LTX, 113 XML, 113 `.s`, 307 `.ps`, 218 `.vs`;
* `spawns/all.spawn`, MP-уровни `l02_garbage`, `l03_agroprom`, `l05_bar`;
* `configs/mobile_mp_ns`, тексты, `tools`.

---

## 11.5. Сравнение «движковых» режимов

| | Anomaly | True Stalker | NS OGSR |
|---|---|---|---|
| Библиотека | `xrcop` | `xrcop` | `xrsoc` |
| Режим | `AnomalyMode` (`-anomaly`) | `truestalker::` (`-truestalker`) | `-shoc -ns` |
| Данные | `db/*.db0` | `content/resources/*.db` | `gamedata.sq_*` |
| Формат архивов | X-Ray `.db0` | X-Ray `.db` | SQLite `.sq_*` |
| Overlay | `anomaly/overlay` | `ts/overlay` | `ns/overlay` |
| Доп. режимы | GAMMA (`-gamma`), CoC (нет) | Gunslinger, CoC | «Фотограф» (`-foto`) |
| Размер данных | ~17 ГБ | ~35 ГБ | ~33,8 ГБ |
| JNI | статический | динамический (`nativeBindTs`) | статический |
| Нативных символов режима | 82 (`anomaly::`) | 52 (`truestalker::`) + 363 (`gunslinger::`) | 968 (`ns_*`/`ogsr`) |

## 11.6. Практический вывод

* **Anomaly**: это не Monolith-бинарник, а OpenXRay-порт с `AnomalyMode`; данные Monolith
  (`db/`) подключаются как архивы, overlay адаптирует скрипты/шейдеры/конфиги.
* **True Stalker**: данные `content/` + отдельный нативный слой `truestalker::`, динамическая
  регистрация JNI, опциональные Gunslinger и CoC.
* **NS OGSR**: данные `gamedata.sq_*` + огромный OGSR-слой в `xrsoc`, режим «Фотограф» с отдельным
  `fsgame` и второй папкой `openxray_foto`.

Все три сценария используют один и тот же конвейер лаунчера: найти папку → проверить архивы →
распаковать overlay → сгенерировать `fsgame`/`user.ltx` → запустить SDL-активити с аргументами.
