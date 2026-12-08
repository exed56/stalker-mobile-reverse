# Stalker Mobile 1.0.71 — полный разбор APK

Полный реверс-инжиниринг APK `stalker-mobile-1.0.71.apk` (лаунчер + порт движка OpenXRay под Android).
Внутри — распакованные исходники Java, smali, ресурсы, ассеты, анализ нативных движков и документация
по всей структуре проекта.

## Что это за приложение

| Параметр | Значение |
|---|---|
| Файл | `stalker-mobile-1.0.71.apk` |
| SHA-256 | `c1fd9e8ee4a6a8fbeeb6ea921e981ebbf5b795669cd6f32d7b4098a5c1cfaa84` |
| Размер | 179 580 134 байт (171,3 МБ) |
| Package | `ru.stalker.soc` |
| versionName / versionCode | `1.0.71` / `271` |
| minSdk / targetSdk / compileSdk | 26 (Android 8.0) / 34 / 34 |
| ABI | только `arm64-v8a` |
| Подпись | самоподписанный сертификат `CN=STALKER Native, O=Personal, C=RU`; схемы v2 + v3 |
| Движок | OpenXRay 1.6.02 (X-Ray 1.6), сильно пропатченный под Android |
| Сборка движка | clang 19.0.1 / NDK r28c, LTO+PGO, `Dec 3 2026` |

Одно приложение содержит **6 игровых профилей**:

`ru.stalker.soc` (Тень Чернобыля), `ru.stalker.cop` (Зов Припяти), `ru.stalker.cs` (Чистое небо),
`ru.stalker.anomaly` (Anomaly 1.5.3), `ru.stalker.ns` (Народная солянка / NS OGSR),
`ru.stalker.ts` (True Stalker) — плюс общий хаб `ru.stalker.hub` и вырезанный/скрытый профиль `ru.stalker.gamma`.

Движок собран в **две** библиотеки:

* `libxrsoc.so` (57 МБ) — SoC-ветка, обслуживает `soc` и `ns`;
* `libxrcop.so` (58,9 МБ) — CoP-ветка, обслуживает `cop`, `cs`, `anomaly`, `ts` (+ остатки `gamma`).

## Структура поставки

```
reverse_apk/
├── stalker-mobile-1.0.71.apk      исходный APK
├── README.md                      этот файл
├── docs/                          документация (9 частей)
│   ├── 01-overview.md             обзор проекта и методика
│   ├── 02-apk-structure.md        анатомия APK, manifest, подпись
│   ├── 03-java-architecture.md    архитектура Java-кода
│   ├── 04-native-engine.md        нативные движки, символы, JNI, патчи
│   ├── 05-assets.md               assets: скрипты, шейдеры, конфиги, каталоги
│   ├── 06-network.md              API, CDN, обновления, загрузки, P2P
│   ├── 07-multiplayer-coop.md     MP, кооп, «живые» клоны, войны кланов
│   ├── 08-mods.md                 моды, архивы, whitelist, импорт
│   ├── 09-rebuild.md              пересборка и ограничения реверса
│   ├── 10-appendix-java-classes.md полный список классов по пакетам
│   └── 11-launch-anomaly-ts-ns.md как запускаются Anomaly, True Stalker и NS
├── src/
│   ├── java/                      декомпилированные исходники (jadx, 1179 .java)
│   ├── apk_full/                  полный apktool-проект (smali + res + assets + lib + manifest)
│   ├── res/                       декодированные ресурсы (2026 файлов)
│   ├── assets/                    распакованные assets (4748 файлов)
│   ├── AndroidManifest.xml        читаемый manifest
│   └── apktool.yml
├── native/
│   ├── xrsoc/                     анализ libxrsoc.so
│   │   ├── exports.raw.txt        все экспортируемые символы (74 599)
│   │   ├── exports.demangled.txt  демангленные имена (c++filt)
│   │   ├── imports.txt            импорты (604)
│   │   ├── rtti_types.txt         имена RTTI-типов (10 799)
│   │   ├── vtables.txt            таблицы виртуальных функций (1 327)
│   │   ├── classes.txt            индекс классов
│   │   ├── class_methods.txt      методы по классам
│   │   ├── free_functions.txt     свободные функции
│   │   ├── source_files.txt       пути исходников из __FILE__ (519)
│   │   ├── jni_exports.txt        JNI-функции (93)
│   │   ├── mobile_api.txt         mobile_* API (52)
│   │   └── headers/               реконструированные заголовки классов (1880)
│   ├── xrcop/                     то же для libxrcop.so
│   ├── recovered/                 JNI/mobile/coop сводки
│   └── README.md                  описание артефактов и как их перегенерировать
├── reference/
│   └── openxray-upstream/         исходники upstream OpenXRay (коммит e973013, 2026-11-23)
└── work/                          рабочие логи и промежуточные файлы
```

## Как это получено

* `jadx 1.5.1` — Java-декомпиляция (16 ошибок, см. docs/09);
* `apktool 2.11.1` — manifest, ресурсы, smali (14 133 файла);
* `nm`/`c++filt`/`readelf` — символы, RTTI, vtable, импорты нативных библиотек;
* собственный bencode-парсер — содержимое `.torrent`;
* upstream-репозиторий OpenXRay — база для сравнения и восстановления структуры движка.

Пересборка проверена: `apktool b --use-aapt2` → `zipalign -p 4` → `apksigner sign` даёт валидный APK
(179,7 МБ, v2/v3), см. `docs/09-rebuild.md`.

## Главные выводы

1. **Исходники Java восстановлены полностью** — это обычный Dalvik, jadx даёт читаемый код.
2. **Исходники движка в виде C++-текста из бинарника не восстановимы** (бинарь stripped, тел функций нет).
   Однако сборка экспортирует **67 872 C++-символа** и полные RTTI/vtable, поэтому структура классов,
   методов и модулей восстанавливается почти полностью; сгенерированы заголовки в `native/*/headers/`.
3. Игра использует **открытый upstream OpenXRay 1.6.02** как основу, а мобильные/кооперативные/сетевые
   возможности — это патчи форка (символы `mobile_*`, `coop_*`, `soc_live_*`, `mobile_war_*`, GAMMA-режим).
4. Данные игр (gamedata.db0…dbb, ~5,6 ГБ) **в APK не входят** — их даёт пользователь или лаунчер качает
   с Яндекс.Диска/Google Drive/своего сервера/P2P.
5. APK — это не только лаунчер: внутри полноценная социальная платформа (магазин за жетоны, «Легенды» —
   клоны реальных игроков в одиночной игре, войны кланов, рейды, барахолка, облачные сохранения, голосовой чат).

## Если репозиторий на GitHub

* APK не хранится в git (172 МБ) — он лежит в **Releases** этого репозитория.
* `reference/openxray-upstream` не включён — команда клонирования в `reference/README.md`.
* `src/apk_full/assets` и `src/apk_full/res` — дубликаты `src/assets`/`src/res`; перед сборкой
  запустите `tools/prepare_build.sh`, затем:

```bash
java -jar apktool.jar b src/apk_full -o rebuilt.apk --use-aapt2
```

## Правовая оговорка

Код движка OpenXRay распространяется по открытой лицензии (см. `reference/openxray-upstream/License.txt`).
Игровые данные S.T.A.L.K.E.R. принадлежат GSC Game World и в этой поставке отсутствуют.
Декомпиляция APK выполнена в исследовательских целях; не используйте её для нарушения лицензий и прав
правообладателей.
