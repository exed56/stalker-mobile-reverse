# 09. Пересборка и ограничения реверса

## 9.1. Пересборка APK из smali

В `src/apk_full/` лежит полный проект apktool: `AndroidManifest.xml`, `res/`, `assets/`, `lib/`,
`smali/` (14 133 файла), `smali_classes2/`, `apktool.yml`.

```bash
# ВАЖНО: обычный `apktool b` падает на ресурсах, нужен --use-aapt2
java -jar apktool.jar b src/apk_full -o rebuilt.apk --use-aapt2

# выравнивание и подпись (пути к build-tools)
~/Android/Sdk/build-tools/36.0.0/zipalign -p 4 rebuilt.apk rebuilt-aligned.apk

~/Android/Sdk/build-tools/36.0.0/apksigner sign \
  --ks my.keystore --ks-key-alias mykey \
  --out stalker-mobile-1.0.71-mod.apk rebuilt-aligned.apk
```

Проверено на этой машине:

```
apktool 2.11.1 + --use-aapt2  → rebuilt.apk  179 688 795 Б
zipalign -p 4                → aligned.apk
apksigner sign (тестовый RSA) → signed.apk
apksigner verify             → v2: true, v3: true
```

Итоговый размер отличается от оригинала на ~108 КБ (пересборка ресурсов/DEX), структура сохраняется.

Замечания:

* APK подписан схемами **v2 + v3** сертификатом `CN=STALKER Native` (JAR-файлы v1 присутствуют,
  но v1-проверка не проходит). Для установки поверх оригинала нужна та же подпись (ключ автора
  недоступен) — иначе Android потребует удалить приложение (сохранения/настройки потеряются).
* `apktool.yml` содержит `doNotCompress` для `webp/png/jpg` и шейдеров — сохраняйте его.
* Если apktool ругается на ресурсы, используйте `--use-aapt2`.
* Java-код уже декомпилирован в `src/java/`; для правок удобнее менять smali или собрать проект
  заново в Android Studio (но тогда придётся воссоздать Gradle-проект).

Проверка сборки: лог — `work/apktool_build.log`.

## 9.2. Пересборка нативного движка

Полностью восстановить C++-исходники из `.so` **невозможно**:

* `.symtab` и DWARF удалены, остались только динамические символы;
* тела функций, локальные переменные, типы полей и константы отсутствуют;
* оптимизация LTO инлайнит и переставляет код.

Что можно сделать:

1. Взять **OpenXRay 1.6.02** (upstream уже в `reference/openxray-upstream`, коммит `e973013`).
2. Собрать под Android:
   * NDK r28c, clang 19, CMake;
   * SDL2, OpenAL Soft, GLES3, LuaJIT;
   * включить `xrRenderGL` (GLES) и `xrRender_R1`.
3. Реализовать мобильные патчи по контракту:
   * JNI-методы из `native/recovered/jni_xrsoc.txt` / `jni_xrcop.txt`;
   * `mobile_*` API из `native/xrsoc/mobile_api.txt`;
   * `coop_*` из `native/recovered/coop_functions.txt`;
   * `soc_live_*`, `mobile_war_*`, `mobile_arena_*`, GAMMA- и TS-ветки.
4. Сверить сигнатуры с `native/*/headers/` (1 880 / 1 846 заголовков) и `class_methods.txt`.

Это даст **функционально совместимый** движок, но не побайтово идентичный.

## 9.3. Что декомпилировалось не полностью

jadx завершился с 16 ошибками. Восстановление через smali доступно в `src/apk_full/smali*`.
Наиболее заметные «дыры» (повторяются в каждом игровом пакете):

* `SDLActivity.setOrientationBis`, `SDLSurface.surfaceChanged` — стандартный SDL, не критично;
* `SessionManager.fetchMagnet`, анонимный `run()` — libtorrent4j;
* `MpLobby.liveRow/fillCard/buildTop` — сложные лямбды;
* `LauncherActivity.checkGameLanguage/sendRunReport/coopSocialTest`;
* `LivePage.buildSkin/bountyDialog`, `LiveHud.talkEvent/ask`;
* `AvatarForge.readPhoto`;
* `WarPage.cbCard/gathering/mercGear`, `WarHud.drawRadar/drawFeed`;
* `LooseZipImport.install`, `LiveSync.fetch`, `Channel.Conn.ensure`;
* `Telemetry.sample`, `ShopPacks.needed/icon`, `MpHq.ResultView.onDraw`, `ZoneBackdrop.onDraw`.

Все они присутствуют в smali и при необходимости восстанавливаются вручную.

## 9.4. Что восстановлено полностью

* Java-код (1 179 файлов), кроме 16 методов;
* manifest, ресурсы, assets (4 748 файлов);
* smali (14 133 файла);
* структура нативных классов/методов (67 872 C++ символа, 10 799 RTTI-типов, 1 327 vtable);
* все игровые скрипты, конфиги, шейдеры (это настоящий исходный код);
* каталоги модов, whitelist, торренты, API-контракты, протокол коопа.

## 9.5. Полезные команды

```bash
# символы
nm -D --defined-only libxrsoc.so | c++filt | less
# конкретный класс
grep '^CActor::' native/xrsoc/exports.demangled.txt
# все методы класса
awk '/===== CActor /,/===== C[A-Z]/' native/xrsoc/class_methods.txt | head -100
# JNI
cat native/recovered/jni_xrsoc.txt
# исходники upstream
grep -rn 'class CActor' reference/openxray-upstream/src/xrGame/actor.h
# торрент
python3 - <<'PY'
# bencode-парсер см. work/tools
PY
```

## 9.6. Юридические ограничения

* Код OpenXRay — открытый (см. `reference/openxray-upstream/License.txt`), его можно использовать
  и модифицировать по лицензии.
* Игровые данные S.T.A.L.K.E.R. (gamedata.db*, текстуры, звуки, модели) принадлежат
  GSC Game World; в APK их нет, и распространять их нельзя.
* Названия, логотипы, персонажи — товарные знаки правообладателей.
* Этот разбор — исследовательский; не используйте его для обхода платежей, распространения
  пиратских копий или нарушения EULA.

## 9.7. Итог

Получен **максимально полный обратный инжиниринг**:

* приложение разобрано до Java/smali/ресурсов;
* движок — до структуры классов, методов, модулей и списка патчей;
* игровая логика — до исходных Lua/LTX/XML/шейдеров;
* сеть, кооп, магазин, «Легенды», моды — до контрактов API и протоколов.

Единственное, что принципиально не восстановимо, — **тела C++-функций**. Всё остальное
задокументировано и разложено по папкам.
