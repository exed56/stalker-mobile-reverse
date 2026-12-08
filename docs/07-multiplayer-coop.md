# 07. Сетевая игра, кооператив, «Легенды», войны кланов

## 7.1. Сетевая игра (MP)

### Режимы

| Код | Название | Движок |
|---|---|---|
| `dm` | Бой насмерть | `game_sv_Deathmatch`, `game_cl_Deathmatch` |
| `tdm` | Командный бой | `game_sv_TeamDeathmatch` |
| `ah` | Охота за артефактами | `game_sv_CaptureTheArtefact`, `game_cl_CaptureTheArtefact` |

### Карты

`GameFiles.MP_MAPS`:

```
l02_garbage   Свалка · 16×16
l03_agroprom  Агропром · 16×16
l05_bar       Бар · 16×16
mp_pool       Бассейн
mp_workshop   Цех
mp_darkvalley Тёмная долина
mp_agroprom   Агропром
mp_lost_village Заброшенная деревня
mp_factory    Завод
mp_atp        АТП
mp_railroad   Железная дорога
mp_rostok     Росток
mp_military_1 Армейские склады
```

Ограничения (`MP_LIMITED`): на `l02_garbage`, `l03_agroprom`, `l05_bar`, `mp_pool` — только `dm,tdm`.

### Боты и арены

* `mp_bots` (SharedPreferences, по умолчанию **вкл**);
* для SP-арен (`l02/l03/l05`) — `-mp_bots:30`, иначе `-mp_bots:6`;
* лимиты арен: `tdm` → `fraglimit=250`, `dm` → `fraglimit=30`, `timelimit=20`;
* скины: `mobile_mp_skins.ltx` (10+ фракционных моделей), выбор в «Снаряжение», платно за жетоны;
* `MpLobby` — лобби, поиск боя, «свои бои», рейтинг, друзья; релей `5.181.108.174`;
* `MpHq` — звания (`Новобранец…Легенда`), иконки, аватары, K/D, звёзды.

### Движковые расширения MP

В `libxrsoc.so`/`libxrcop.so` есть `mobile_arena_*` и `mobile_war_*` — серверная логика
мобильных арен и «войн»:

* `mobile_arena_update`, `mobile_arena_active`, `mobile_arena_bot_goal`, `mobile_arena_kill`,
  `mobile_arena_message(NET_Packet&)`;
* `mobile_war_setup`, `mobile_war_update`, `mobile_war_snapshot`, `mobile_war_bot_kit`,
  `mobile_war_kit_request`, `mobile_war_on_kill`, `mobile_war_hold_spawn`, `mobile_war_player_x`,
  `mobile_war_mode_of/key`, `mobile_war_send_kit`, `mobile_war_set_kit`, `mobile_war_quiet_deaths`.

Java-сторона: `ArenaHud`, `WarHud`, `SquadHud`, `MpLobby`, `MpHq`, `nativeArenaPoll`, `nativeWarKit`.

## 7.2. Кооператив (до 3 игроков)

### Роли и аргументы

`CoopApi.engineArgs()`:

* хост:

```
-coop_host [-coop_name <hex>] [-mp_mode:dm] [-mp_bots:6]
-start server(<map>/<mode>/ver=1.0[/fraglimit=…/timelimit=…]) client(localhost/name=<nick>)
```

* гость:

```
[-coop_name <hex>] -start client(127.0.0.1/port=<5447|5448>/name=<nick>)
```

Порт гостя: 5447 (обычно) или 5448 (пакет `.guest2`).
Ник кодируется в hex (кириллица → UTF-8/hex), чтобы не ломать парсер движка.

### Туннель `CoopTunnel`

Релей: `stalker-mobile.ru:5450` (`CoopApi.RELAY`).

* хост открывает локальный `ServerSocket` (движок подключается к `127.0.0.1`), гость — свой;
* TCP-соединение к релею, рукопожатие текстовой строкой:

```
<HOST|JOIN> <room> <key> [<player_mark> [<extra>]]
```

`player_mark` = первые 8 байт `SHA-256("stalker-coop:<room>:<player>")` в hex — привязка к комнате.

* бинарный протокол кадров: `[type:1][channel:1][len:2 BE][payload]`;
  * type 1 — «канал открыт» (гость → хост);
  * type 2 — данные;
  * type 3 — «канал закрыт»;
  * type 4 — ping/keepalive (хост каждые 30 с);
  * type 68 (`'D'`) — служебный кадр с подтипом и `uint16` длиной;
* несколько логических каналов (игровой трафик, чат, голос);
* кольцевые буферы для докачки после разрыва: хост 1,5 МБ, гость 512 КБ, окно resume 18 с;
* `CoopKeepAlive` — foreground-сервис в процессе `:game_<g>`, чтобы Android не убил игру;
* `CoopLog` — журнал связи и игры (уходит разработчикам при включённой телеметрии);
* `CoopChat` — быстрые фразы («Иду», «Жди меня», «Сюда!», «Помогите!»…);
* `VoiceChat` — голосовой чат через тот же релей (отдельный канал, PTT).

### Игровая интеграция

* `mobile_coop.script` перехватывает выброс (`surge_manager.CSurgeManager`), чтобы не убивать
  напарников вне укрытий, и наносит им урон через `level.coop_hit(i, 10)`;
* `coop_revive` / `coop_downed_update` в `CActor` — система «ранения/подъёма»;
* `CInventory::CoopPlaceInSlot`, `coop_copy_shown_slot`, `coop_copy_sync_active` — синхронизация
  слотов и активного предмета;
* `coop_anim_send/receive`, `coop_ammo_*`, `coop_outfit_*` — анимации, патроны, костюмы;
* `CLevel::SpawnCoopSpectator` — наблюдатель после смерти;
* `coop_follow_teleport`, `coop_follow_update` — телепорт отстающих к хосту;
* `mobile_merc.script` — наёмник-компаньон (общий для SP и коопа).

## 7.3. «Легенды» — клоны реальных игроков в одиночной игре

Самая необычная часть проекта. Пока игрок играет, лаунчер раз в 2 минуты снимает «снимок»
(костюм, оружие, звание, локация) и отправляет на сервер. Сервер собирает из снимка **двойника** —
NPC с ником игрока, его снаряжением и характером (снайпер, налётчик, штурмовик, тень). Двойники
появляются в одиночных играх других людей (и наоборот).

Механика (из `LivePage`, `SocialApi`, `LiveSync`):

* **Встречи**: двойник выходит сзади-сбоку в 45–70 м через 2–7 минут после начала ходки; плашка
  с аватаром/ником на 10 секунд; можно поговорить.
* **Режимы**: «Открытая Зона» (PvP-встречи), «Мирный» (без нападений), «Выключить всё».
* **Кровники**: убил тебя/твоего двойника — враг на неделю; «Отомстить» (50), «Выследить» (80),
  «Натравить» (120).
* **Розыск**: награда 100–20 000 за голову; охотники — клоны других игроков; доля Зоны 10%;
  можно выкупить голову за 1,5 суммы.
* **Наём**: клон игрока идёт напарником на ходку; цена 100–500, хозяину 10–25%; до 2 напарников;
  оценка 1–5 звёзд.
* **Рейды**: 3 часа, клон-рейдер приходит врагом; добыча (до 3 вещей), склад, барахолка (−20%),
  фонд недели.
* **Арсенал**: 22 ствола (ПМ → Гаусс), 10 костюмов (кожанка → экзоскелет), наборы «Наём»/«Рейд»,
  здоровье ×1,5/×2/×3.
* **Облик**: своя фраза, последние слова, нашивка, бронежилет, охрана, витрина найма,
  «Живой разговор», «Легенда Зоны» (990/30 дней).

Движковая часть — `soc_live_*` (см. docs/04): `soc_live_update`, `soc_live_meet_of`,
`soc_live_talk_event/take/drop`, `soc_live_actor_died`, `soc_live_died`, `soc_live_hit_scale`,
`soc_live_cp1251` (кодировка ников). Java-часть — `LivePage`, `LiveSync`, `LiveHud`, `LiveArt`,
`LiveTalkLines`; JNI — `nativeLiveSnap`, `nativeLiveStatus`, `nativeLiveTalkPoll/Push`,
`nativeCoopHostLive`.

## 7.4. Войны кланов и соцсеть

`SocialPage`, `WarPage`, `SocialApi`:

* профиль сталкера, клан, территории, войны, контракты, сезоны;
* доски: рейтинг, кланы онлайн, кланы битв, бойцы битв, «Кольцо», «Камень», доставки, трофеи,
  У/С, в голову, MVP;
* серверные события: `koltso`, `serdce`, `trofei` (серверы), `peredel`, `shturm`, `lihoradka`,
  `vybros` (телефоны/режимы);
* достижения: убийства, сюжет, клан, территория, война, контракт, подарок, друг, серия, MP-победы;
* «Стена павших» (`FallenWall`, `FallenPlaque`), «Легенды» (`Legends`, `LegendCard`),
  медали (`MedalToast`), «Помощь» (`HelpCall`), отряды (`SquadHud`, `MercPanel`).

## 7.5. Экономика

* жетоны — внутренняя валюта (покупка, награды, рейды, барахолка);
* магазин (`ShopApi`) — оружие, патроны, броня, медицина, еда, гранаты, обвесы, артефакты,
  снаряжение, трофеи; доставка в игру через `nativeShopDeliver`;
* «догон» (`DogonJob`) — если игра закрыта, покупка доставляется позже;
* продажа добычи, лоты на барахолке (до 5 бесплатных, 3 дня, 20% продавцу).

Дальше: [08-mods.md](08-mods.md)
