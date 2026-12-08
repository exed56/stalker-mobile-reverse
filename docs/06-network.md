# 06. Сеть, API, обновления, загрузки, P2P

## 6.1. Домены и сервисы

| Хост | Назначение |
|---|---|
| `stalker-mobile.ru` | сайт + REST API + торрент-трекер + кооп-релей |
| `cdn.stalker-mobile.ru` | CDN-релей для API (обход блокировок) |
| `storage.yandexcloud.net/stalker-mobile-update` | зеркало обновлений |
| `64.188.91.228` | HTTP-зеркало (`/files/`, `/files/update/`) |
| `192.144.58.41` | P2P-раздача Anomaly (`/files/p2p/anomaly-1.5.3/`, `/announce`) |
| `cloud-api.yandex.net` | публичные файлы Яндекс.Диска |
| `drive.usercontent.google.com` | Google Drive |
| `github.com/D1m0n93/NS_OGSR_Resourses` | релизы NS OGSR |
| `ghfast.top`, `gh-proxy.com`, `ghproxy.net`, `gh.llkk.cc` | зеркала GitHub |
| `stalker-mobile.ru:5450` | TCP-релей кооператива |
| `5.181.108.174` | релей MP-лобби |
| `pay.cloudtips.ru/p/0bc8dba7` | приём платежей |
| `t.me/stalker_mobile_official`, `vk.ru/club242532755` | соцсети |

## 6.2. REST API

Все запросы идут через `Channel.open()` (см. 6.3), поэтому при недоступности прямого канала
автоматически используются CDN.

| Endpoint | Метод | Назначение | Класс |
|---|---|---|---|
| `/api/version` (`?g=soc/cop/cs/anomaly`) | GET | последняя версия APK, changelog, mirrors, sha256, подпись | `UpdateChecker` |
| `/api/broadcast` | GET | новости/объявления | `Broadcasts`, `HubNews` |
| `/api/launcher-config?g=<game>` | GET | удалённые тексты, скрытие пунктов UI | `RemoteConfig` |
| `/api/presence` | POST | «онлайн» ( heartbeat) | `Presence`, `HubActivity` |
| `/api/promo` | GET | промо-слоты хаба | `HubActivity` |
| `/api/social/...` | GET/POST | профиль, рейтинги, кланы, войны, территории, награды | `SocialApi`, `WarPage` |
| `/api/social/prizes` | GET | призы соцсети | `HubActivity` |
| `/api/social/zone?lv=2` | GET | карта Зоны/уровни | `HubActivity` |
| `/api/shop/...` | GET/POST | каталог, покупка, доставка, баланс жетонов | `ShopApi` |
| `/api/shop/dogon?w=` | POST | отложенная покупка «догон» | `DogonJob` |
| `/api/reports` | POST | отчёт о вылете (лог, устройство, моды) | `CrashReporter` |
| `/files/mods/manifest.json` | GET | каталог модов | `ModDownload` |
| `/files/p2p/catalog.json` | GET | P2P-каталог | `P2p` |
| `/files/update/<файл>.json` | GET | метаданные обновления | `UpdateChecker` |
| `/announce` | HTTP | BitTorrent-трекер | libtorrent4j |

Типовой запрос авторизации: заголовки с `install_id` и профилем соцсети; тело — JSON.
Точные поля — в `SocialApi.body()`, `ShopApi`, `ModApi`.

## 6.3. `Channel` — CDN-релей

Смысл: если прямой доступ к `stalker-mobile.ru` заблокирован, клиент шлёт запросы на
`https://cdn.stalker-mobile.ru`, а сервер проксирует их к origin. Реализация:

* `ping()` → `GET /__sm/ping`; если ответ 200 и содержит `"channel"` — релей доступен;
* `open(url)`: если релей включён и URL «свой» (`routable`), возвращается обёртка `Conn`;
* `Conn.channel()` переписывает URL на `https://cdn.stalker-mobile.ru<path>` и передаёт:
  * `X-Sm-M` — исходный HTTP-метод (если не GET/HEAD);
  * `X-Sm-Ct` / `X-Sm-Ce` — Content-Type / Content-Encoding;
  * `X-Sm-B` — тело ≤ 12 288 байт в base64;
  * `X-Sm-Bid` — id для больших тел (тело шлётся частями `POST /__sm/part?id=<bid>&i=<n>`
    в заголовке `X-Sm-P`, по 12 288 байт);
  * ответ содержит `X-Sm-Channel: ok`;
* тело > 160 КБ или не-GET — напрямую (`direct()`), релей не используется;
* `routable()` разрешает только `/api/*` (кроме `/api/upload|admin|auth`) и
  `/files/update/*.json`, `/files/mods/manifest.json` — защита от SSRF;
* если релей включён, а URL «наш», но не routable — показывается toast:
  «Связь с сервером идёт через Яндекс, а моды, сборки и игры через него не качаются…».

Настройка хранится в `SharedPreferences("launcher").getBoolean("sm_channel")`, есть автопроверка
при старте (`autoProbe`).

## 6.4. Обновления APK

`UpdateChecker`:

1. запрашивает `/api/version?g=<game>` (или `/api/version`);
2. в ответе — `version`, `size`, `sha256`, `changelog`, массив `download` и `mirrors`;
3. зеркала по умолчанию:

```
https://stalker-mobile.ru/files/update/
http://64.188.91.228/files/update/
https://storage.yandexcloud.net/stalker-mobile-update/update/
```

4. скачивает через `DownloadManager` (или HttpURLConnection) с докачкой;
5. **проверяет ECDSA-подпись** метаданных встроенным ключом:

```
PublicKey: MFkwEwYHKoZIzj0CAQYIKoZIzj0DAQcDQgAE0ZXaWGMIxctg7Xt2RrDlMA9dd1Ctu9fQ6zOlByksv9gNlgbpZxSr/
           HHGv8QKIH9kp21LsFshnAF8r3hez2zrHw==
Алгоритм:  SHA256withECDSA (кривая secp256r1)
```

6. проверяет `sha256` файла, ставит через `PackageInstaller`/Intent, уведомление в канале `updates`;
7. периодическая проверка — `UpdateJobService` (JobScheduler, период 6 ч).

## 6.5. Загрузка данных игры

`GameDownload` (по игре):

* источники:
  * **Яндекс.Диск** — `cloud-api.yandex.net/v1/disk/public/resources` (+`download?public_key=`),
    рекурсивный обход папок, ищет `gamedata.db0…dbb` или `.zip`;
  * **Google Drive** — `drive.usercontent.google.com/download?id=…&export=download&confirm=t`
    (папки не поддерживаются, нужен zip);
  * **прямой URL** — свой сервер/архив;
  * **локальная папка** — пользователь уже скопировал файлы.
* ищет 12 архивов `gamedata.db0…dbb` (для 1.0006 — ещё `dbc`, `dbd`);
* докачка: `.download_<name>` + `Range`, CRC32, повтор до 40 раз, пауза при ошибках;
* проверка свободного места, сообщение «На телефоне закончилось место…»;
* после загрузки — `GameFiles.checkArchives()`.

NS OGSR (`NsGithub`):

* 4 файла: `gamedata.sq_base` (32,6 ГБ), `gamedata.sq_base_configs`, `gamedata.sq_patch`,
  `gamedata.sq_patch_2` — всего **33 775 951 872 Б**;
* GitHub Releases `D1m0n93/NS_OGSR_Resourses/releases/download/latest/`;
* 4 потока, докачка по частям, SHA-256 по каждому файлу (`BASE_SHA[16]`), зеркала GitHub;
* альтернатива — торрент `NS_OGSR.torrent`.

## 6.6. P2P (libtorrent4j)

`P2p` — полноценный торрент-клиент внутри лаунчера:

* каталог `https://stalker-mobile.ru/files/p2p/catalog.json`;
* трекеры: `https://stalker-mobile.ru/announce`, `http://170.168.119.216/announce`,
  `udp://tracker.opentrackr.org:1337/announce`, `udp://open.stealth.si:80/announce`,
  `udp://tracker.torrent.eu.org:451/announce`, `udp://exodus.desync.com:6969/announce`,
  `udp://explodie.org:6969/announce`, `https://tracker.gbitt.info:443/announce`;
* политика: раздача по умолчанию 2 (на мобильном минимум 16 КБ/с), резерв 256 МБ,
  пауза при сворачивании, остановка раздачи при высокой нагрузке/веб-загрузке;
* resume-данные, проверка хэшей, обработка ошибок (`HashFailedAlert`, `FileErrorAlert`);
* статистика `p2p_up/down/up_total/seed/mobile/port` в SharedPreferences;
* `P2pJob` — фоновая докачка, `TorrentDownload` — обёртка для NS/Anomaly.

Торренты в APK:

* `p2p/anomaly-1.5.3.torrent` — 67 файлов, 17,15 ГБ (распакованный `db/`);
* `ns/NS_OGSR.torrent` — 4 файла, 33,78 ГБ;
* `p2p/mods/*.torrent` — моды Gunslinger и «Фотограф».

## 6.7. Кооп-релей и MP

* Кооп: TCP-релей `stalker-mobile.ru:5450`. Хост открывает локальный `ServerSocket`, гость
  подключается к локальному порту; `CoopTunnel` мультиплексирует трафик через релей
  (свой протокол с кадрами, keepalive, чат, голос).
* MP-лобби: `MpLobby.RELAY_HOST = "5.181.108.174"`, режимы `dm/tdm/ah`, карты из `GameFiles.MP_MAPS`.
* Движок принимает аргументы вида:

```
-coop_host -coop_name <hex>
-start server(<map>/<mode>/ver=1.0/fraglimit=…/timelimit=…) client(localhost/name=…)
-mp_mode:dm -mp_bots:6 -mp_skin:<skin>
-start client(127.0.0.1/port=<port>/name=<nick>)
```

## 6.8. Платежи и магазин

* жетоны покупаются через `https://pay.cloudtips.ru/p/0bc8dba7` ( `PayActivity`, `TopupWeb`);
* `ShopApi` — каталог/покупка/доставка в игру (`nativeShopDeliver`), `shop_dir` —
  `<game>/openxray/appdata/shop`;
* `DogonJob` — «догон»: если покупка не доставлена (игра не запущена), через 10 мин JobService
  проверяет `/api/shop/dogon` и показывает уведомление;
* цены/пакеты: 300 ₽ → 330 жетонов, 800 → 920, 1500 → 1800, 2000 → 2400, 3000 → 3600,
  произвольная сумма 50–10 000 ₽.

## 6.9. Приватность

* `CrashReporter` — только с согласия (`PREF_CONSENT = "reports"`), `install_id` (хеш),
  лог, модель устройства, список модов;
* `Telemetry` — fps/frame time и этапы загрузки;
* `Presence` — «онлайн» (анонимный счётчик);
* кооп-логи уходят разработчикам (об этом сказано в UI).

Дальше: [07-multiplayer-coop.md](07-multiplayer-coop.md)
