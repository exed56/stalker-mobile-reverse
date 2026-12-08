# native/ — анализ нативных движков

Здесь лежат результаты разбора `libxrsoc.so` и `libxrcop.so` (OpenXRay 1.6.02 + мобильные патчи).

## Файлы (для каждой библиотеки)

| Файл | Что содержит |
|---|---|
| `exports.raw.txt` | все определённые динамические символы (`nm -D`) |
| `exports.demangled.txt` | те же символы после `c++filt` |
| `imports.txt` | неопределённые символы (зависимости от libc/SDL/GLES/OpenAL) |
| `rtti_types.txt` | имена RTTI-типов (`_ZTS`) — классы, шаблоны, enum'ы |
| `vtables.txt` | классы с виртуальными таблицами (`_ZTV`) |
| `classes.txt` | индекс: класс → число методов |
| `class_methods.txt` | все методы по классам (демангленные) |
| `free_functions.txt` | свободные функции (в т.ч. `mobile_*`, `coop_*`) |
| `source_files.txt` | пути исходников, извлечённые из строк `__FILE__` |
| `jni_exports.txt` | JNI-функции `Java_ru_stalker_*` |
| `mobile_api.txt` | список `mobile_*` (только xrsoc) |
| `headers/` | сгенерированные заголовки классов (методы, без тел) |

## recovered/

| Файл | Что содержит |
|---|---|
| `mobile_api.h` | список сигнатур мобильного API (комментарии) |
| `coop_functions.txt` | функции кооператива |
| `jni_xrsoc.txt`, `jni_xrcop.txt` | сводные списки JNI |

## Как перегенерировать

```bash
nm -D --defined-only libxrsoc.so | awk '{print $3}' > exports.raw.txt
c++filt < exports.raw.txt > exports.demangled.txt
python3 ../work/tools/index_syms.py xrsoc
python3 ../work/tools/gen_headers.py xrsoc
```

## Важно

Тел функций в бинарниках нет (stripped). Заголовки — это **объявления**, восстановленные из
символов; типы возврата заменены на `auto`. Реальную реализацию нужно брать из upstream
OpenXRay (`../reference/openxray-upstream`) и дописывать мобильные патчи.
