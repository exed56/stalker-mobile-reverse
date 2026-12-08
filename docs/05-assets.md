# 05. Assets: скрипты, шейдеры, конфиги

`assets/` — 4 748 файлов, 157 МБ (сжато 31,8 МБ). Это **не данные игры**, а слой, который лаунчер
распаковывает поверх `gamedata` при каждом обновлении APK, плюс каталоги модов и торренты.

## 5.1. Структура

```
assets/
├── soc/      628 файлов, 5,9 МБ   (overlay: shaders, scripts, config, levels)
├── cop/      855 файлов, 14,0 МБ  (+ overlay/textures, meshes; coc/ — Call of Chernobyl)
├── cs/       674 файла, 10,1 МБ
├── anomaly/  988 файлов, 24,1 МБ  (+ mods/, mods_catalog.json, whitelist, i18n, toc.tsv)
├── ns/       957 файлов, 100,8 МБ (overlay + NS_OGSR.torrent)
├── ts/       640 файлов, 2,1 МБ   (+ coc/ — True Stalker)
└── p2p/      торренты Anomaly и модов, index.json
```

Типы файлов во всех играх:

| Расширение | Кол-во | Что это |
|---|---:|---|
| `.ps` | 1 750 | пиксельные шейдеры (HLSL-подобный X-Ray Shader Language) |
| `.vs` | 1 061 | вершинные шейдеры |
| `.h` | 722 | заголовки шейдеров (`common.h`, `lmodel.h`, `shadow.h`…) |
| `.s` | 432 | X-Ray shader-скрипты (`function normal(shader,…) : blend/zb/aref/sampler`) |
| `.xml` | 367 | UI-окна, тексты, локализация |
| `.webp` | 160 | картинки каталога модов (превью) |
| `.script` | 108 | **Lua 5.1** игровые скрипты |
| `.ltx` | 39 | INI-подобные конфиги |
| `.spawn` | 16 | спавны уровней |
| `.nav` | 15 | навигационные сетки |
| `.game` | 15 | графы уровней |
| `.arena` | 15 | арены MP |
| `.dds` | 11 | текстуры |
| `.torrent` | 6 | P2P-раздачи |
| `.json` | 5 | каталоги/манифесты |

## 5.2. Overlay по играм

### SoC (`assets/soc/overlay`)

* `scripts/`: `ui_main_menu.script`, `ui_load_dialog.script`, `mobile_shop.script`, `mobile_merc.script`;
* `config/`: `mobile_mercs.ltx`, `mobile_mp_skins.ltx`, тексты `st_mobile_coop.xml`, UI экипировки
  (`ui_team_panels_{dm,tdm,ahunt}.xml`);
* `levels/`: MP-версии `l02_garbage`, `l03_agroprom`, `l05_bar` (`level_mp.{spawn,nav,game,arena}`);
* `shaders/gl` (265 ps / 165 vs / 117 h / 58 s) и `shaders/gl_r1` — полный набор шейдеров.

### CoP (`assets/cop/overlay`)

* 24 скрипта: `mobile_coop.script`, `mobile_shop.script`, `mobile_merc.script`, `travel_manager.script`,
  `ui_*` (меню, сон, сохранения, опции), `bind_smart_cover.script`, `xr_logic.script` и др.;
* `configs/` + `textures/` + `meshes/` + уровни;
* `assets/cop/coc/` — мини-мод **Call of Chernobyl 1.4.22**: `manifest.json`, `SOURCE.txt`,
  `mobile_shop.script`, `sound_theme.script`, картинки.

### CS (`assets/cs/overlay`)

* 11 скриптов (`mobile_coop`, `mobile_merc`, `mobile_shop`, `sim_faction`, `pda`, `guiders`…);
* XML локализации, LTX, уровни, шейдеры.

### Anomaly (`assets/anomaly/overlay`)

* 24 скрипта: `axr_main`, `mobile_shop`, `mobile_sky`, `mobile_torch`, `mobile_radio`, `mobile_mask`,
  `mobile_invbox`, `pda`, `dynamic_news_manager`, `smart_terrain_warfare`, `heli_*`, `dxml_core` и др.;
* `configs/` (в т.ч. `openxray.ltx`), `meshes/`, `textures/`, `levels/`;
* `mods/` — 160 `.webp`-превью и баннеров каталога;
* `mods_catalog.json` — **101 мод** с категориями (Графика 30, Геймплей 26, Интерфейс 22, Звук 7,
  Сюжет 7, Оружие 5, Библиотеки 3, Исправления 1), ссылками на GitHub/ModDB, размерами;
* `mods_whitelist.txt` — 1 406 разрешённых путей внутри модов;
* `i18n/en.json` — английские переводы строк лаунчера;
* `anomaly-1.5.3.toc.tsv` — оглавление сборки (94 записи: `db/configs/ai.db0`, `changes151to152.txt`…);
* `mod_ref.txt` — справочник для проверки модов (тайминги/секции).

### NS / Народная солянка (`assets/ns/overlay`, 105 МБ)

* 43 скрипта и 24 LTX; крупные подсистемы: `amk/`, `dsh/`, `jr/`, `laucer/`, `nemrude/`, `news/`,
  `ogsr/`, `ph/`, `rx/`, `sol/`, `sr/`, `swm/`, `tasks/`, `dialogs/`, `spawn/`, `ui/`;
* `spawns/all.spawn` (крупный), `levels/` MP-версии, `textures/`, `configs/mobile_mp_ns`;
* `NS_OGSR.torrent` — раздача 33,7 ГБ (`gamedata.sq_base` и патчи).

### True Stalker (`assets/ts/overlay`)

* только `shaders/gl` + `configs/` (7 XML локализации, `openxray.ltx`, `st_mobile_gs.xml`);
* `assets/ts/coc/` — CoC-совместимый мини-мод (`manifest.json`, `mobile_shop.script`,
  `sound_theme.script`, `SOURCE.txt`).

## 5.3. Ключевые игровые скрипты

### `mobile_merc.script` — наёмник-компаньон (AI)

Реализует поведение бота-напарника на Lua:

* `evaluator_merc` / `evaluator_urgent` — оценка обстановки;
* `action_merc:initialize/pick/set/stand/go/follow/regroup/hold` — GOAP-подобные действия;
* учитывает укрытия, расстояние, состояние актора, приказы (`MercPanel` в Java).

### `mobile_coop.script` — кооп-логика

* перехватывает `surge_manager.CSurgeManager.kill_all_unhided`, чтобы при выбросе не убивать
  напарников вне укрытий (`level.coop_hit(i, 10)` вместо смерти);
* функции `level.coop_count()`, `level.coop_pos(i)`, `level.coop_hit(i, dmg)`,
  `level.coop_no_revive(bool)` — экспортируются движком (см. `coop_*` в docs/04).

### `mobile_shop.script` / `mobile_torch.script` / `mobile_radio.script`

Магазин, фонарь, радио — мост между серверным магазином и инвентарём игры.

### UI-скрипты

`ui_main_menu.script`, `ui_load_dialog.script`, `ui_save_dialog.script`, `ui_mm_opt_*` —
адаптация меню под мобильный ввод (кнопки, тач, геймпад).

## 5.4. Шейдеры

Формат X-Ray: `.ps`/`.vs` — код на Cg/HLSL-подобном языке с `#include`; `.s` — описание проходов
(`blend`, `zb`, `aref`, `sampler`); `.h` — общие функции. На Android всё это транслируется в
GLSL ES 3.x (см. docs/04).

Основные семейства:

* `deffer_*` — G-buffer (R2/GL);
* `accum_*` — освещение (sun/spot/omni, MSAA-варианты);
* `shadow_*`, `smap*` — тени;
* `ssao*`, `bloom*`, `dof*`, `rain*`, `clouds*`, `particles_*`;
* `gl_r1/*` — упрощённый R1;
* `stub_*`, `font*`, `hud*`, `model_*` — UI/модели.

## 5.5. Каталоги модов

`assets/anomaly/mods_catalog.json` — массив из 101 объекта:

```json
{
  "id": "anomaly_dependencies",
  "title": "Anomaly Dependencies …",
  "author": "artifax (ahuyn), HarukaSai",
  "source": "https://github.com/ahuyn/anomaly-dependencies",
  "download": "https://github.com/…/.zip",
  "version": "коммит 7a65764 от 09.03.2024",
  "size_mb": 0.1,
  "category": "Библиотеки",
  "tagline": "…",
  "description": ["…"]
}
```

`mods_whitelist.txt` (у каждой игры ~1 400 строк) — список путей, которые разрешено извлекать из
архива мода (защита от zip-slip и подмены системных файлов).

`p2p/mods/index.json` — торрент-каталог модов (Gunslinger, «Фотограф» и др.) с SHA-1 и размерами.

## 5.6. Торренты

| Файл | Имя | Размер | Файлов | Трекеры |
|---|---|---:|---:|---|
| `p2p/anomaly-1.5.3.torrent` | `db` | 17,15 ГБ | 67 | `stalker-mobile.ru/announce` |
| `ns/NS_OGSR.torrent` | `NS_OGSR` | 33,78 ГБ | 4 | `retracker.local`, публичные UDP-трекеры |
| `p2p/mods/foto-1.0-28.10.2026-base.torrent` | мод «Фотограф» | — | — | — |
| `p2p/mods/gunslinger-12.04.2026-{base,sks,lr300}.torrent` | Gunslinger | ~2,1 ГБ | — | — |

Anomaly-торрент содержит не архивы игры, а уже распакованный `db/`:

```
configs/ai.db0, configs/configs.db0, configs/scripts.db0, configs/spawns.db0,
files.db0, levels/level_*.db0 (67 файлов)
```

NS-торрент — 4 больших файла (`gamedata.sq_base` 32,6 ГБ, `gamedata.sq_base_configs`,
`gamedata.sq_patch`, `gamedata.sq_patch_2`) — формат SQLite-архивов OpenXRay.

## 5.7. Форматы

| Формат | Описание |
|---|---|
| `.script` | Lua 5.1 (LuaJIT), кодировка Windows-1251 |
| `.ltx` | INI-подобный конфиг X-Ray (`[section]`, `key = value`) |
| `.xml` | UI-окна, локализация (`rus/eng/ukr/pol/ger/cze`) |
| `.ps/.vs/.s/.h` | шейдеры и их описания |
| `.spawn/.nav/.game/.arena` | бинарные данные уровней |
| `.db0…dbb` | архивы gamedata (вне APK) |
| `.sq_*` | SQLite-архивы (NS OGSR) |
| `.ogf/.omf/.anm` | модели/анимации (встречаются в overlay) |

Дальше: [06-network.md](06-network.md)
