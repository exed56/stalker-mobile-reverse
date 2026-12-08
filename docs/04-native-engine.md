# 04. Нативные движки

## 4.1. Две библиотеки

| | `libxrsoc.so` | `libxrcop.so` |
|---|---|---|
| Размер | 57 018 664 Б | 58 917 720 Б |
| Build ID | `8167f1ea5c9b2b623425f93fcab2f86a426bbc5e` | `387db3093265eb510f6b05a6841c33961be7790f` |
| Игры | `soc`, `ns` | `cop`, `cs`, `anomaly`, `ts`, `gamma` |
| Зависимости | `liblog, libandroid, libGLESv3, libEGL, libopenal, libSDL2, libdl, libm, libc++_shared, libc` | то же |
| JNI-функций | 93 (`Java_ru_stalker_{soc,ns}_GameActivity_*`) | 153 (`Java_ru_stalker_{anomaly,cop,cs,gamma}_GameActivity_*`, `ts` — динамически) |
| C++ символов | 67 872 | 66 434 |
| RTTI-типов | 10 799 | 10 529 |
| vtable | 1 327 | 1 295 |
| Путей исходников | 519 | 507 |
| Импортов | 604 | 618 |
| Сборка | clang 19.0.1, NDK r28c, LTO+PGO, `Dec 3 2026` | то же |

Обе библиотеки — это **один и тот же OpenXRay 1.6.02**, собранный с разными игровыми `#define`
(SoC-ветка и CoP-ветка). Внутри обе содержат:

* `xrCore` — строки, конфиги, архивы, потоки, математика;
* `xrEngine` — ядро, кадр, ввод, консоль, скриптовый слой;
* `xrGame` — вся игра: актор, AI, инвентарь, оружие, аномалии, ALife, MP, UI;
* `xrRenderGL` (namespace `xray::render::render_gl`) — GLES3-рендер (R2-подобный);
* `xrRender_R1` (namespace `xray::render::render_r1`) — облегчённый R1;
* `xrPhysics`, `xrSound` (OpenAL), `xrScriptEngine` (LuaJIT + luabind), `xrUICore`,
  `xrServerEntities`, `xrNetServer`, `xrAICore`, `xrParticles`, `xrCDB`, `xrMaterialSystem`, `xrGameSpy`;
* стороннее: **LuaJIT 2.1.0-beta3**, **luabind**, **Dear ImGui 1.92.6 WIP**, **OpenAL Soft**,
  **libvorbis/libtheora**, **gli**, **bcdec**, **NvStripifier**, **xrXML (TinyXML)**.

## 4.2. Как устроена загрузка движка

`GameActivity` наследует `org.libsdl.app.SDLActivity`:

```java
protected String[] getLibraries() {
    return new String[]{"c++_shared", "SDL2", "xrsoc"};   // или "xrcop"
}
```

`SDLActivity` грузит библиотеки в обратном порядке и вызывает `SDL_main` (он экспортируется из `.so`).
`SDL_main` — точка входа движка; аргументы приходят из `getArguments()` (intent extra `args`).
Пути и режимы передаются через переменные окружения (см. docs/03, `onCreate`):

```
XRAY_FSLTX, XRAY_OVLM, XRAY_CRASH_FILE, XRAY_EARLY_LOG, XRAY_TEX_CACHE,
XRAY_FRAME_TRACE, XRAY_STATUS_FILE, XRAY_HANG_FILE, XRAY_SIGNAL_LOG,
XRAY_STAGES_FILE, XRAY_PERF_FILE,
ALSOFT_LOGFILE, ALSOFT_LOGLEVEL, ALSOFT_DRIVERS,
SDL_ANDROID_BUFFER_WIDTH/HEIGHT, SDL_JOYSTICK_HIDAPI
```

Движок сам ищет `fsgame.ltx` по путям:

```
/sdcard/OpenXRay/fsgame.ltx
/storage/emulated/0/OpenXRay/fsgame.ltx
%s/openxray/fsgame.ltx        <- основной (путь от лаунчера)
```

## 4.3. Что даёт таблица символов

`.so` собраны с экспортом символов (аналог `-rdynamic`), поэтому `nm -D` показывает **имена всех
неинлайновых функций** с полными сигнатурами (деманглинг `c++filt`). Пример:

```
_ZN10CAI_Trader11BuyArtefactEP9CArtefact   ->  CAI_Trader::BuyArtefact(CArtefact*)
_ZN10C2DFrustum14CreateFromRectERK5_rectIfE ->  C2DFrustum::CreateFromRect(_rect<float> const&)
```

Это позволило восстановить:

* `native/*/classes.txt` — 4 595 (soc) / 4 253 (cop) классов;
* `native/*/class_methods.txt` — методы по классам;
* `native/*/rtti_types.txt` — имена типов (включая шаблоны и enum'ы);
* `native/*/vtables.txt` — классы с виртуальными таблицами;
* `native/*/headers/` — **1 880 / 1 846 сгенерированных заголовков** с объявлениями методов
  (типы возврата в символах отсутствуют — стоят заглушки `auto`).

Топ-классы по числу методов (`soc`):

| Класс | Методов |
|---|---:|
| `CScriptGameObject` | 582 |
| `CActor` | 214 |
| `CAI_Stalker` | 175 |
| `CUIActorMenu` | 172 |
| `CCar` | 166 |
| `CPHShell` | 164 |
| `CLevel` | 151 |
| `CWeapon` | 139 |
| `CPHElement` | 124 |
| `CUIMpTradeWnd` | 117 |
| `game_sv_CaptureTheArtefact` | 110 |
| `CAI_Rat` | 110 |
| `CBaseMonster` | 102 |

## 4.4. Дерево исходников (по строкам `__FILE__`)

В бинарнике сохранились пути ассертов:

```
/Users/sergej/Downloads/S.T.A.L.K.E.R/native/xray-16/src/...
```

Распределение по модулям (519 уникальных файлов):

| Модуль | Файлов |
|---|---:|
| `xrGame` | 274 (в т.ч. `xrGame/ui` — 50, `xrGame/ai` — 13) |
| `Layers/xrRender` | 66 |
| `xrCore` | 27 |
| `xrEngine` | 25 |
| `xrPhysics` | 21 |
| `xrServerEntities` | 20 |
| `xrUICore` | 19 |
| `xrAICore` | 14 (в т.ч. Navigation — 11) |
| `xrSound` | 7 |
| `xrScriptEngine` | 7 |
| `xrNetServer` | 4 |
| `xrMaterialSystem` | 3 |
| `xrCDB` | 3 |
| `xrParticles` | 2 |
| `xrGameSpy` | 2 |
| `Layers/xrRenderGL` | 11 |
| `Layers/xrRenderPC_GL` | 3 |
| `Layers/xrRenderPC_R1` | 7 |

Полный список — `native/xrsoc/source_files.txt` и `native/xrcop/source_files.txt`.
Он почти полностью совпадает с деревом upstream `reference/openxray-upstream/src`,
что подтверждает: база — обычный OpenXRay.

## 4.5. Рендереры

В библиотеке два независимых слоя, оба на GLES:

### `xray::render::render_gl` (2 014 символов)

Основной GLES3-рендер (аналог R2). Классы: `CRender` (74 метода), `CResourceManager` (76),
`CBackend`, `CTexture`, `CModelPool`, `CKinematics(Animated)`, `CDetailManager`, `CRenderTarget`,
`CWallmarksEngine`, `CPSLibrary`, `dxUIRender`, `dxRenderFactory`, `R_dsgraph`, `light`,
`R_constants`, `smapvis`, `CHW`, `CHOM`, `adopt_sampler/compiler`, `D3DXRenderBase`.

Строки подтверждают GLES-режим:

```
* [GLES] Active Renderer: [%s]
* [GLES] Active Vendor: [%s]
#define XR_GLES_
-gles_glsl320
gles-monolithic-v2
GLAD_GL_ANDROID_extension_pack_es31a
```

Шейдеры — те же x-ray `.ps/.vs` (HLSL-подобный язык), транслируемые в GLSL ES 3.x;
в ассетах лежат десятки `shaders/gl/*` и `shaders/gl_r1/*` (см. docs/05).

### `xray::render::render_r1` (1 851 символ)

Упрощённый рендер R1 (`CRender`, `CResourceManager`, `dxUIRender`, `R_tree`, `smapvis`, …) —
для слабых GPU и режима «Экономно».

## 4.6. Мобильный слой (патчи форка)

Символы, которых **нет** в upstream OpenXRay (проверено по клону), — это и есть мобильные патчи.

### 4.6.1. `mobile_*` — 52 глобальные функции

Мост между движком и Java/UI:

```
mobile_arena_active / mobile_arena_update / mobile_arena_bot_goal / mobile_arena_kill / mobile_arena_message
mobile_war_setup / mobile_war_update / mobile_war_active / mobile_war_bot_goal / mobile_war_bot_kit
mobile_war_can_spawn_now / mobile_war_hold_spawn / mobile_war_kit_request / mobile_war_message
mobile_war_mode_key / mobile_war_mode_of / mobile_war_on_kill / mobile_war_owns_score
mobile_war_player_x / mobile_war_quiet_deaths / mobile_war_send_kit / mobile_war_set_kit
mobile_war_snapshot
mobile_bot_actor / mobile_bots_update
mobile_menu_hide / mobile_menu_overlay / mobile_menu_publish / mobile_menu_take_action
mobile_talk_open / mobile_talk_close / mobile_talk_visible / mobile_talk_question / mobile_talk_answer
mobile_talk_note / mobile_talk_overlay / mobile_talk_take_action / mobile_talk_clear_questions
mobile_talk_remove_answer
mobile_inspect_start / mobile_inspect_active
mobile_mp_rank / mobile_mp_rank_color
mobile_ui_icon / mobile_place_caption
mobile_outfit_params_text / mobile_artefact_params_text
mobile_haptic / mobile_utf8 / mobile_on_emulator / mobile_buy_refused
mobile_stats_mp_update
```

Полный список с сигнатурами — `native/xrsoc/mobile_api.txt` и `native/recovered/mobile_api.h`.

### 4.6.2. `coop_*` — кооператив

Найдено ~40 функций: `coop_host_active`, `coop_guest_now`, `coop_host_nick`, `coop_nick`,
`coop_count`, `coop_pos`, `coop_hit`, `coop_revive` (в `CActor`), `coop_anim_send/receive`,
`coop_ammo_update/apply_local`, `coop_outfit_update/receive`, `coop_chat_server/receive`,
`coop_follow_update/teleport`, `coop_safe_spot`, `coop_quest_item_hint`, `coop_npc_strap_state`,
`coop_relation_owner`, `coop_remote_actor`, `coop_own_item` и др.

Методы `CActor`: `coop_downed_update`, `coop_revive`; `CInventory::CoopPlaceInSlot`;
`CLevel::RegisterCoopSections`, `CLevel::SpawnCoopSpectator`.
Список — `native/recovered/coop_functions.txt`.

### 4.6.3. `soc_live_*` — «живые» клоны игроков

```
soc_live_update, soc_live_meet_of, soc_live_talk_event, soc_live_talk_take,
soc_live_talk_drop, soc_live_actor_died, soc_live_died, soc_live_hit_scale, soc_live_cp1251
```

Это движковая часть системы «Легенды»: сервер присылает снапшот игрока, движок спавнит его клона
в одиночной игре, обрабатывает встречу/диалог/смерть.

### 4.6.4. GAMMA

В `libxrcop.so` есть режим GAMMA-мода: `GammaMode`, `AnomalyMode`, `CCC_Gamma*`,
`GammaWeaponSSRS`, `gamma_*` трассировки, `Java_ru_stalker_gamma_*` (18 JNI-методов), парсинг
`gamma-ogf:/gamma-omf:`. Java-пакет `ru.stalker.gamma` в APK отсутствует — функция скрыта/вырезана,
но нативно готова.

### 4.6.5. True Stalker

`nativeBindTs` + динамическая регистрация JNI в `ts.GameActivity`; отдельные `g_ts_spawn_prof*`
и совместимость с CoC/True Stalker-шейдерами.

### 4.6.6. Прочее

* `mobile_haptic(int, float)` — вибрация из движка;
* `mobile_utf8(const char*)` — конвертация CP1251 → UTF-8 для Java;
* `mobile_on_emulator()` — эвристика эмулятора;
* `CActor::MobileBotInput`, `CUIActorMenu::MobileActions/MobileFindCell/MobileShown/MobileSync`,
  `CMapManager::m_uiSpotXmlMobile` — мобильные ветки UI/управления.

## 4.7. JNI-мост

Список экспортов: `native/xrsoc/jni_exports.txt` (93), `native/xrcop/jni_exports.txt` (153).

Схема имён стандартная:

```
Java_ru_stalker_<game>_GameActivity_nativeHudState
```

`xrcop` содержит JNI для `anomaly`, `cop`, `cs` и `gamma`, а `ts` регистрирует методы динамически.
`xrsoc` — для `soc` и `ns`.

Сводные файлы: `native/recovered/jni_xrsoc.txt`, `native/recovered/jni_xrcop.txt`.

## 4.8. Консольные переменные и команды

В `.so` зашиты сотни `r_*`, `rs_*`, `sv_*`, `g_*`, `ai_*` переменных. Примеры мобильных/форковых:

```
g_mobile_aim_assist, g_mobile_switch_distance, g_mobile_tut_cut,
g_touch_cursor_x/y/dx/dy/time,
g_coop_live_request, g_ts_spawn_prof, g_ts_spawn_prof_frame,
g_alife_spawn_loading, g_alife_unloading,
r__dvb_safe, r__dyn_opt_dist, r__geometry_lod, r__smap_size,
rs_perf_pressure_force, rs_fps_limit, rs_cpu_pin
```

Именно их лаунчер пишет в `appdata/user.ltx` (пресеты «Экономно/Баланс/Высоко»).

## 4.9. Как получить «настоящие» исходники движка

1. Взять upstream **OpenXRay 1.6.02** — он уже лежит в `reference/openxray-upstream`
   (коммит `e973013`, 2026-11-23).
2. Собрать под Android по инструкциям upstream (`CMake`, NDK, SDL2).
3. Добавить мобильные патчи. Их полный список восстанавливается из:
   * `native/*/exports.demangled.txt` (новые символы);
   * `native/*/rtti_types.txt` (новые типы);
   * `strings` (новые cvars, тексты, пути);
   * Java-контракта JNI (`native/recovered/jni_*.txt`).
   Тел функций в бинарнике нет — их придётся писать заново по сигнатурам и поведению.
4. Игровые скрипты/шейдеры/конфиги — **это настоящий исходный код**, он лежит в `src/assets/<game>/overlay`
   (Lua, LTX, XML, GLSL/HLSL). Их можно править и пересобирать без движка.

Дальше: [05-assets.md](05-assets.md)
