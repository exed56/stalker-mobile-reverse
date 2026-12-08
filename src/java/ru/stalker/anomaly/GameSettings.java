package ru.stalker.anomaly;

import android.content.Context;
import android.content.SharedPreferences;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import org.json.JSONObject;

/* loaded from: classes.dex */
final class GameSettings {
    static final List<Opt> ALL = new ArrayList();
    private static final Map<String, Opt> BY_KEY = new HashMap();
    static final String[] OFF_ON;
    static final String[] OFF_ON_NAMES;
    static final String PREF_PENDING = "gset_pending";
    static final int PRESET_HIGH = 3;
    private static final String[] PRESET_KEYS;
    static final String[] PRESET_NAMES;
    static final String[] PRESET_NOTES;
    static final int[] PRESET_RES;
    private static final String[][] PRESET_VALUES;
    static final int SEC_FX = 2;
    static final int SEC_IMAGE = 3;
    static final int SEC_LIGHT = 1;
    static final int SEC_QUALITY = 0;
    private static final String[][] TWINS;

    enum Kind {
        TOGGLE,
        CHOICE,
        SLIDER
    }

    static final class Opt {
        boolean cheapWhenOn;
        final int cost;
        final String def;
        final String hint;
        boolean invert;
        final String key;
        final Kind kind;
        final String label;
        float max;
        float min;
        String[] names;
        final int section;
        String unit = "%";
        String[] values;

        Opt(String str, int i, Kind kind, String str2, int i2, String str3, String str4) {
            this.key = str;
            this.section = i;
            this.kind = kind;
            this.def = str2;
            this.cost = i2;
            this.label = str3;
            this.hint = str4;
        }

        Opt choices(String[] strArr, String[] strArr2) {
            this.values = strArr;
            this.names = strArr2;
            return this;
        }

        Opt range(float f, float f2) {
            this.min = f;
            this.max = f2;
            return this;
        }

        Opt inverted() {
            this.invert = true;
            return this;
        }

        Opt unit(String str) {
            this.unit = str;
            return this;
        }

        Opt cheapOn() {
            this.cheapWhenOn = true;
            return this;
        }

        float level(String str) {
            int i = AnonymousClass1.$SwitchMap$ru$stalker$anomaly$GameSettings$Kind[this.kind.ordinal()];
            boolean z = true;
            if (i == 1) {
                if (!"on".equalsIgnoreCase(str) && !"1".equals(str)) {
                    z = false;
                }
                return this.cheapWhenOn ? z ? 0.0f : 1.0f : z ? 1.0f : 0.0f;
            }
            if (i == 2) {
                int index = index(str);
                if (this.values.length <= 1) {
                    return 1.0f;
                }
                if (index < 0) {
                    return 0.5f;
                }
                return index / (r0.length - 1);
            }
            float parse = GameSettings.parse(str, GameSettings.parse(this.def, this.min));
            float f = this.min;
            float max = Math.max(0.0f, Math.min(1.0f, (parse - f) / (this.max - f)));
            return this.invert ? 1.0f - max : max;
        }

        /* JADX WARN: Code restructure failed: missing block: B:13:0x0028, code lost:
        
            return r0;
         */
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        int index(java.lang.String r5) {
            /*
                r4 = this;
                java.lang.String[] r0 = r4.values
                r1 = -1
                if (r0 == 0) goto L29
                if (r5 != 0) goto L8
                goto L29
            L8:
                r0 = 0
            L9:
                java.lang.String[] r2 = r4.values
                int r3 = r2.length
                if (r0 >= r3) goto L29
                r2 = r2[r0]
                java.lang.String r3 = r5.trim()
                boolean r2 = r2.equalsIgnoreCase(r3)
                if (r2 != 0) goto L28
                java.lang.String[] r2 = r4.values
                r2 = r2[r0]
                boolean r2 = ru.stalker.anomaly.GameSettings.sameNumber(r2, r5)
                if (r2 == 0) goto L25
                goto L28
            L25:
                int r0 = r0 + 1
                goto L9
            L28:
                return r0
            L29:
                return r1
            */
            throw new UnsupportedOperationException("Method not decompiled: ru.stalker.anomaly.GameSettings.Opt.index(java.lang.String):int");
        }

        String fromLevel(float f) {
            if (this.invert) {
                f = 1.0f - f;
            }
            float f2 = this.min;
            return GameSettings.fmt(f2 + ((this.max - f2) * Math.max(0.0f, Math.min(1.0f, f))));
        }

        String display(String str) {
            int i = AnonymousClass1.$SwitchMap$ru$stalker$anomaly$GameSettings$Kind[this.kind.ordinal()];
            if (i == 1) {
                return (level(str) > 0.5f) != this.cheapWhenOn ? "Вкл" : "Выкл";
            }
            if (i == 2) {
                int index = index(str);
                return index < 0 ? str : this.names[index];
            }
            float parse = GameSettings.parse(str, GameSettings.parse(this.def, this.min));
            if ("°".equals(this.unit)) {
                return Math.round(parse) + "°";
            }
            if ("×".equals(this.unit)) {
                return String.format(Locale.US, "%.2f", Float.valueOf(parse)).replace('.', ',');
            }
            return Math.round(level(str) * 100.0f) + "%";
        }
    }

    /* renamed from: ru.stalker.anomaly.GameSettings$1, reason: invalid class name */
    static /* synthetic */ class AnonymousClass1 {
        static final /* synthetic */ int[] $SwitchMap$ru$stalker$anomaly$GameSettings$Kind;

        static {
            int[] iArr = new int[Kind.values().length];
            $SwitchMap$ru$stalker$anomaly$GameSettings$Kind = iArr;
            try {
                iArr[Kind.TOGGLE.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                $SwitchMap$ru$stalker$anomaly$GameSettings$Kind[Kind.CHOICE.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
        }
    }

    static {
        String[] strArr = {"off", "on"};
        OFF_ON = strArr;
        String[] strArr2 = {"Выкл", "Вкл"};
        OFF_ON_NAMES = strArr2;
        add(new Opt("rs_vis_distance", 0, Kind.SLIDER, "1.", 2, "Дальность видимости", "Как далеко прорисован мир. Дальше — больше объектов в кадре")).range(0.4f, 1.5f);
        add(new Opt("al_mobile_radius", 0, Kind.CHOICE, "350", 2, "Радиус жизни вокруг героя", "В этом радиусе НПС и монстры живут полной жизнью, дальше — упрощённо. Меньше — больше кадров и реже вылеты от нехватки памяти")).choices(new String[]{"250", "350", "500", "750"}, new String[]{"250 м", "350 м", "500 м", "750 м (как на ПК)"});
        add(new Opt("r__geometry_lod", 0, Kind.SLIDER, "0.75", 2, "Детализация объектов", "С какого расстояния модели становятся упрощёнными")).range(0.1f, 1.5f);
        add(new Opt("r__detail_density", 0, Kind.SLIDER, "0.6", 2, "Плотность травы", "Гуще трава — больше нагрузка в полях и на болотах")).range(0.1f, 0.99f).inverted();
        add(new Opt("r__detail_radius", 0, Kind.CHOICE, "49", 2, "Дальность травы", "До какого расстояния прорисована трава")).choices(new String[]{"49", "75", "100", "150"}, new String[]{"Близко", "Средне", "Далеко", "Очень далеко"});
        add(new Opt("texture_lod", 0, Kind.CHOICE, "1", 1, "Качество текстур", "Чёткость поверхностей. Выше — больше памяти телефона")).choices(new String[]{"4", "3", "2", "1", "0"}, new String[]{"Миним.", "Низкое", "Среднее", "Высокое", "Максим."});
        add(new Opt("r__optimize_static_geom", 0, Kind.CHOICE, "1", 2, "Детали построек вдали", "Мелкие детали домов и уровня вдали не рисуются. Ниже — больше кадров")).choices(new String[]{"4", "3", "2", "1", "0"}, new String[]{"Минимум", "Низкая", "Средняя", "Высокая", "Полная"});
        add(new Opt("r__optimize_dynamic_geom", 0, Kind.CHOICE, "1", 2, "Детали предметов вдали", "Мелкие предметы и мусор вдали не рисуются. Ниже — больше кадров")).choices(new String[]{"4", "3", "2", "1", "0"}, new String[]{"Минимум", "Низкая", "Средняя", "Высокая", "Полная"});
        add(new Opt("r__optimize_shadow_geom", 0, Kind.TOGGLE, "on", 2, "Упрощённые тени мелочи", "Мелкие предметы не отбрасывают тени от солнца — заметно быстрее, почти не видно")).choices(strArr, strArr2).cheapOn();
        add(new Opt("r__detail_height", 0, Kind.SLIDER, "1.", 1, "Высота травы", "Выше трава — богаче поле, но больше закрывает обзор")).range(0.5f, 2.0f).unit("×");
        add(new Opt("r__tf_aniso", 0, Kind.CHOICE, "8", 1, "Фильтрация текстур", "Чёткость дороги и земли под углом, вдали")).choices(new String[]{"1", "2", "4", "8", "16"}, new String[]{"Выкл", "2×", "4×", "8×", "16×"});
        add(new Opt("renderer", 1, Kind.CHOICE, "renderer_r1", 3, "Освещение", "Статическое — свет из карт уровня, как на слабых компьютерах: заметно быстрее. Солнце, тени и остальной свет ниже — только в динамическом")).choices(new String[]{"renderer_r1", "renderer_r2", "renderer_r3", "renderer_r4"}, new String[]{"Статическое (DX8)", "Полное (DX9)", "Динамическое (DX10)", "Максимальное (DX11)"});
        add(new Opt("r2_sun", 1, Kind.TOGGLE, "on", 2, "Освещение солнцем", "Прямой свет солнца. Без него днём темно и плоско")).choices(strArr, strArr2);
        add(new Opt("r2_sun_shadows", 1, Kind.TOGGLE, "on", 3, "Тени от солнца", "Самая тяжёлая часть солнца. Без теней свет остаётся, а игра заметно быстрее")).choices(strArr, strArr2);
        add(new Opt("rs_sun_shadows_auto", 1, Kind.TOGGLE, "0", 0, "Автоотключение теней", "Если кадров долго не хватает, тени от солнца выключаются до следующего уровня. Без них солнце светит и в домах")).choices(new String[]{"0", "1"}, strArr2);
        add(new Opt("r2_sun_quality", 1, Kind.CHOICE, "st_opt_medium", 3, "Качество солнечных теней", "Чёткость и дальность теней от солнца")).choices(new String[]{"st_opt_low", "st_opt_medium", "st_opt_high"}, new String[]{"Низкое", "Среднее", "Высокое"});
        add(new Opt("r2_smap_size", 1, Kind.CHOICE, "2048", 2, "Размер карты теней", "Больше — резче края теней, но больше памяти и нагрузки")).choices(new String[]{"1024", "1536", "2048", "3072", "4096"}, new String[]{"1024", "1536", "2048", "3072", "4096"});
        add(new Opt("r2_sun_details", 1, Kind.TOGGLE, "off", 2, "Тени от травы", "Трава и кусты отбрасывают тень от солнца")).choices(strArr, strArr2);
        add(new Opt("r2_ssao", 1, Kind.CHOICE, "st_opt_high", 3, "Затенение в углах", "Мягкая тень в углах и щелях — объём картинки")).choices(new String[]{"st_opt_off", "st_opt_low", "st_opt_medium", "st_opt_high"}, new String[]{"Выкл", "Низкое", "Среднее", "Высокое"});
        add(new Opt("r2_sun_shafts", 1, Kind.CHOICE, "st_opt_medium", 3, "Солнечные лучи", "Лучи света сквозь листву и окна")).choices(new String[]{"st_opt_off", "st_opt_low", "st_opt_medium", "st_opt_high"}, new String[]{"Выкл", "Низкие", "Средние", "Высокие"});
        add(new Opt("r2_sunshafts_mode", 1, Kind.CHOICE, "screen_space", 2, "Вид солнечных лучей", "Как в «Аномалии»: экранные — лёгкие лучи сквозь листву, объёмные — тяжелее, оба вместе — красивее всего")).choices(new String[]{"off", "screen_space", "volumetric", "combined"}, new String[]{"Выкл", "Экранные", "Объёмные", "Оба"});
        add(new Opt("r__lens_flares", 1, Kind.TOGGLE, "on", 1, "Блики объектива", "Блики от солнца и ярких ламп, как в камере")).choices(strArr, strArr2);
        add(new Opt("r2_volumetric_lights", 1, Kind.TOGGLE, "on", 3, "Объёмный свет", "Видимые конусы света от фонарей и ламп")).choices(strArr, strArr2);
        add(new Opt("r2_slight_fade", 1, Kind.SLIDER, "0.5", 2, "Дальность освещения", "С какого расстояния видны лампы и костры")).range(0.2f, 1.0f);
        add(new Opt("ai_use_torch_dynamic_lights", 1, Kind.TOGGLE, "on", 2, "Фонари у сталкеров", "Сталкеры ночью светят настоящими фонарями")).choices(strArr, strArr2);
        add(new Opt("g_3d_scopes", 2, Kind.TOGGLE, "1", 0, "Картинка внутри 3D-прицела", "Выключите для плавности. Если в прицеле стало темно, включите настройку снова.")).choices(new String[]{"0", "1"}, strArr2);
        add(new Opt("r2_dof_enable", 2, Kind.TOGGLE, "on", 2, "Размытие вдали", "Дальний план мягко размыт, как в объективе")).choices(strArr, strArr2);
        add(new Opt("r3_water_refl", 2, Kind.CHOICE, "st_opt_high", 2, "Отражения в воде", "Что отражается в лужах и озёрах")).choices(new String[]{"st_opt_off", "st_opt_low", "st_opt_medium", "st_opt_high", "st_opt_ultra"}, new String[]{"Выкл", "Низкие", "Средние", "Высокие", "Ультра"});
        add(new Opt("r3_dynamic_wet_surfaces", 2, Kind.TOGGLE, "on", 2, "Мокрые поверхности", "В дождь земля и стены блестят от воды")).choices(strArr, strArr2);
        add(new Opt("r2_steep_parallax", 2, Kind.TOGGLE, "on", 2, "Рельеф поверхностей", "Кирпичи и камни выглядят выпуклыми")).choices(strArr, strArr2);
        add(new Opt("r2_soft_particles", 2, Kind.TOGGLE, "on", 1, "Мягкие частицы", "Дым и пыль без резких краёв у стен и земли")).choices(strArr, strArr2);
        add(new Opt("r2_soft_water", 2, Kind.TOGGLE, "on", 1, "Мягкая вода", "Плавный край воды у берега")).choices(strArr, strArr2);
        add(new Opt("r2_ls_bloom_fast", 2, Kind.TOGGLE, "off", 1, "Упрощённое свечение", "Включено — свечение ярких мест дешевле, но грубее")).choices(strArr, strArr2).cheapOn();
        add(new Opt("r__rain_drops", 2, Kind.SLIDER, "1.", 1, "Капли дождя", "Если дождь мешает видеть — уменьшите или уберите совсем")).range(0.0f, 1.0f);
        add(new Opt("r2_ls_squality", 2, Kind.SLIDER, "1.", 1, "Дальность частиц", "Искры, дым и аномалии видны издалека")).range(0.5f, 1.0f);
        add(new Opt("rs_c_brightness", 3, Kind.SLIDER, "1.", 0, "Яркость", "Общая яркость картинки")).range(0.8f, 1.3f).unit("×");
        add(new Opt("rs_c_contrast", 3, Kind.SLIDER, "1.", 0, "Контраст", "Разница между светлым и тёмным")).range(0.8f, 1.3f).unit("×");
        add(new Opt("rs_c_gamma", 3, Kind.SLIDER, "1.", 0, "Гамма", "Светлее тени без пересвета ярких мест. Если темно — сначала её")).range(0.8f, 1.4f).unit("×");
        add(new Opt("r__exposure", 3, Kind.SLIDER, "1.", 0, "Экспозиция", "Динамическое освещение: светлее или темнее весь кадр. На статике используйте «Яркость» и «Гамму».")).range(0.5f, 2.0f).unit("×");
        add(new Opt("r__saturation", 3, Kind.SLIDER, "1.", 0, "Насыщенность", "Динамическое освещение: меньше — блёклые цвета, больше — насыщенные.")).range(0.0f, 2.0f).unit("×");
        add(new Opt("r__gamma", 3, Kind.SLIDER, "1.", 0, "Тон кадра", "Динамическое освещение: больше — светлее тени.")).range(0.5f, 2.2f).unit("×");
        add(new Opt("hud_crosshair_style", 3, Kind.CHOICE, "0", 0, "Перекрестие", "Крест, как в оригинале, или аккуратная точка в центре экрана")).choices(new String[]{"0", "1"}, new String[]{"Крест", "Точка"});
        add(new Opt("ui_text_scale", 3, Kind.CHOICE, "1.", 0, "Размер текста", "Реплики в разговоре, задания и описания предметов — крупнее, читать с телефона удобнее")).choices(new String[]{"1.", "1.25", "1.5", "1.75", "2."}, new String[]{"Обычный", "Крупнее", "Крупный", "Очень крупный", "Максимум"});
        add(new Opt("fov", 3, Kind.SLIDER, "67.5", 1, "Угол обзора", "Шире — больше видно по краям широкого экрана")).range(55.0f, 90.0f).unit("°");
        add(new Opt("hud_fov", 3, Kind.SLIDER, "0.45", 0, "Угол обзора рук", "Меньше — оружие и руки крупнее и ближе, больше — дальше и мельче")).range(0.2f, 0.8f);
        add(new Opt("anomaly_sky", 3, Kind.TOGGLE, "off", 0, "Небо", "«Ясное» — чаще солнце и голубое небо, реже тучи и дождь, без гроз и тумана. «Как в моде» — мрачная погода «Аномалии» и её настройки")).choices(strArr, new String[]{"Как в моде", "Ясное"});
        add(new Opt("g_3d_pda", 3, Kind.TOGGLE, "off", 0, "КПК в руке", "КПК достаётся в руку, его окно — на экране КПК. Ведите пальцем, чтобы двигать курсор, касание — нажатие. «Перезарядка» опускает и поднимает КПК")).choices(strArr, strArr2);
        add(new Opt("g_language", 3, Kind.CHOICE, "rus", 0, "Язык игры (Game language)", "Язык текстов в игре. English — game texts in English (the launcher stays in Russian)")).choices(new String[]{"rus", "eng"}, new String[]{"Русский", "English"});
        add(new Opt("rs_fps", 3, Kind.TOGGLE, "off", 0, "Счётчик кадров", "Показывать в игре число кадров в секунду")).choices(strArr, strArr2);
        add(new Opt("mouse_invert", 3, Kind.TOGGLE, "off", 0, "Инверсия обзора по вертикали", "Палец вверх — взгляд вниз. Сохраняется в настройках игры и не сбрасывается переустановкой мода")).choices(strArr, strArr2);
        add(new Opt("r__dvb_safe", 3, Kind.TOGGLE, "on", 0, "Защита интерфейса от полос", "Интерфейс, текст и частицы получают свой буфер на каждый кадр. Лечит полосы и треугольники поверх картинки. Выключайте только для сравнения")).choices(strArr, strArr2);
        PRESET_NAMES = new String[]{"Минимум", "Экономно", "Баланс", "Высоко", "Максимум"};
        PRESET_NOTES = new String[]{"Слабые телефоны", "Меньше нагрев", "Красиво и ровно", "Как в оригинале", "Мощные телефоны"};
        PRESET_RES = new int[]{480, 600, 0, 0, 0};
        PRESET_KEYS = new String[]{"rs_vis_distance", "r__geometry_lod", "r__detail_density", "r__detail_radius", "r3_dynamic_wet_surfaces", "texture_lod", "r__tf_aniso", "r2_sun", "r2_sun_quality", "r2_smap_size", "r2_sun_details", "r2_ssao", "r2_sun_shafts", "r2_volumetric_lights", "r2_slight_fade", "ai_use_torch_dynamic_lights", "r2_dof_enable", "r3_water_refl", "r2_steep_parallax", "r2_soft_particles", "r2_soft_water", "r2_ls_bloom_fast", "r2_ls_squality", "r2_sun_shadows", "renderer", "r__optimize_static_geom", "r__optimize_dynamic_geom", "r__optimize_shadow_geom", "r2_sunshafts_mode"};
        PRESET_VALUES = new String[][]{new String[]{"0.4", "0.2", "0.9", "49", "off", "3", "1", "on", "st_opt_low", "1024", "off", "st_opt_off", "st_opt_off", "off", "0.2", "off", "off", "st_opt_off", "off", "off", "off", "off", "0.5", "off", "renderer_r1", "4", "4", "on", "off"}, new String[]{"0.7", "0.4", "0.8", "49", "off", "2", "2", "on", "st_opt_low", "1024", "off", "st_opt_off", "st_opt_off", "off", "0.3", "off", "off", "st_opt_off", "off", "off", "off", "off", "0.75", "on", "renderer_r1", "3", "3", "on", "off"}, new String[]{"0.85", "0.6", "0.6", "49", "off", "1", "4", "on", "st_opt_low", "1536", "off", "st_opt_off", "st_opt_off", "off", "0.4", "on", "off", "st_opt_low", "off", "on", "on", "off", "0.85", "on", "renderer_r1", "2", "2", "on", "screen_space"}, new String[]{"1.", "0.75", "0.3", "49", "on", "1", "4", "on", "st_opt_medium", "2048", "off", "st_opt_high", "st_opt_medium", "on", "0.5", "on", "on", "st_opt_high", "on", "on", "on", "off", "1.", "on", "renderer_r3", "1", "1", "on", "screen_space"}, new String[]{"1.3", "1.", "0.2", "100", "on", "0", "16", "on", "st_opt_high", "3072", "on", "st_opt_high", "st_opt_high", "on", "0.8", "on", "on", "st_opt_ultra", "on", "on", "on", "off", "1.", "on", "renderer_r3", "0", "0", "off", "combined"}};
        TWINS = new String[][]{new String[]{"r2_sun_shafts", "r2_sunshafts_quality"}};
    }

    private static Opt add(Opt opt) {
        ALL.add(opt);
        BY_KEY.put(opt.key, opt);
        return opt;
    }

    static Opt opt(String str) {
        return BY_KEY.get(str);
    }

    static List<Opt> section(int i) {
        ArrayList arrayList = new ArrayList();
        for (Opt opt : ALL) {
            if (opt.section == i) {
                arrayList.add(opt);
            }
        }
        return arrayList;
    }

    static Map<String, String> preset(int i) {
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        int i2 = 0;
        while (true) {
            String[] strArr = PRESET_KEYS;
            if (i2 >= strArr.length) {
                return linkedHashMap;
            }
            linkedHashMap.put(strArr[i2], PRESET_VALUES[i][i2]);
            i2++;
        }
    }

    static int matchPreset(Map<String, String> map) {
        for (int i = 0; i < PRESET_VALUES.length; i++) {
            boolean z = true;
            int i2 = 0;
            while (true) {
                String[] strArr = PRESET_KEYS;
                if (i2 >= strArr.length || !z) {
                    break;
                }
                String str = strArr[i2];
                z = same(str, map.get(str), PRESET_VALUES[i][i2]);
                i2++;
            }
            if (z) {
                return i;
            }
        }
        return -1;
    }

    static boolean differsFromPreset(int i, String str, String str2) {
        if (i < 0) {
            return false;
        }
        int i2 = 0;
        while (true) {
            String[] strArr = PRESET_KEYS;
            if (i2 >= strArr.length) {
                return false;
            }
            if (strArr[i2].equals(str)) {
                return !same(str, str2, PRESET_VALUES[i][i2]);
            }
            i2++;
        }
    }

    static boolean inPreset(String str) {
        for (String str2 : PRESET_KEYS) {
            if (str2.equals(str)) {
                return true;
            }
        }
        return false;
    }

    static int nearestPreset(Map<String, String> map) {
        int i = 3;
        int i2 = Integer.MAX_VALUE;
        for (int i3 = 0; i3 < PRESET_VALUES.length; i3++) {
            int i4 = 0;
            int i5 = 0;
            while (true) {
                String[] strArr = PRESET_KEYS;
                if (i4 >= strArr.length) {
                    break;
                }
                String str = strArr[i4];
                if (!same(str, map.get(str), PRESET_VALUES[i3][i4])) {
                    i5++;
                }
                i4++;
            }
            if (i5 < i2) {
                i = i3;
                i2 = i5;
            }
        }
        return i;
    }

    static float gpuLoad(Map<String, String> map, float f, int i) {
        float f2 = 0.0f;
        float f3 = 0.0f;
        for (Opt opt : ALL) {
            if (opt.cost != 0) {
                float f4 = opt.cost * opt.cost;
                f3 += opt.level(map.get(opt.key)) * f4;
                f2 += f4;
            }
        }
        return Math.max(0.0f, Math.min(1.0f, (((((f2 > 0.0f ? f3 / f2 : 0.0f) * 0.75f) + 0.25f) * ((Math.max(0.15f, Math.min(1.3f, f)) * 0.65f) + 0.35f)) * (((i > 0 ? Math.min(1.25f, i / 60.0f) : 1.25f) * 0.55f) + 0.45f)) / 1.1f));
    }

    static String loadName(float f) {
        if (f < 0.3f) {
            return "Лёгкая";
        }
        return f < 0.55f ? "Умеренная" : f < 0.78f ? "Высокая" : "Очень высокая";
    }

    static File userLtx(File file) {
        if (file == null) {
            return null;
        }
        return new File(new File(GameFiles.ownDir(file), "appdata"), "user.ltx");
    }

    static Map<String, String> load(Context context, File file) {
        HashMap hashMap = new HashMap();
        for (Opt opt : ALL) {
            hashMap.put(opt.key, opt.def);
        }
        File userLtx = userLtx(file);
        if (userLtx != null) {
            Map<String, String> read = read(userLtx);
            for (Opt opt2 : ALL) {
                String str = read.get(opt2.key);
                if (str != null && !str.isEmpty()) {
                    hashMap.put(opt2.key, str);
                }
            }
        }
        hashMap.putAll(pending(context));
        return hashMap;
    }

    static void set(Context context, File file, Map<String, String> map) {
        if (map.isEmpty()) {
            return;
        }
        SharedPreferences prefs = prefs(context);
        Map<String, String> pending = pending(context);
        pending.putAll(map);
        prefs.edit().putString(PREF_PENDING, new JSONObject(pending).toString()).apply();
        File userLtx = userLtx(file);
        if (userLtx != null) {
            try {
                write(userLtx, map);
            } catch (IOException unused) {
            }
        }
    }

    static String current(Context context, File file, String str, String str2) {
        String str3 = pending(context).get(str);
        if (str3 != null) {
            return str3;
        }
        File userLtx = userLtx(file);
        String str4 = userLtx != null ? read(userLtx).get(str) : null;
        return (str4 == null || str4.isEmpty()) ? str2 : str4;
    }

    static void migrateGamepadY(Context context, File file) throws IOException {
        SharedPreferences prefs = prefs(context);
        if (prefs.getBoolean("gpad_y_mig2", false)) {
            return;
        }
        prefs.edit().putBoolean("gpad_y_mig2", true).apply();
        String str = read(file).get("gamepad_stick_sens_y");
        if (str == null || !sameNumber(str, "0.7") || pending(context).containsKey("gamepad_stick_sens_y")) {
            return;
        }
        HashMap hashMap = new HashMap();
        hashMap.put("gamepad_stick_sens_y", "0.16");
        write(file, hashMap);
    }

    static void migrateBloomStrength(Context context, File file) throws IOException {
        SharedPreferences prefs = prefs(context);
        if (prefs.getBoolean("bloom_scale_mig", false)) {
            return;
        }
        prefs.edit().putBoolean("bloom_scale_mig", true).apply();
        Map<String, String> read = read(file);
        HashMap hashMap = new HashMap();
        String str = read.get("r2_ls_bloom_kernel_scale");
        if (str == null || sameNumber(str, "0.7")) {
            hashMap.put("r2_ls_bloom_kernel_scale", "0.05");
        }
        if ("on".equals(read.get("r2_ls_bloom_fast")) && !pending(context).containsKey("r2_ls_bloom_fast")) {
            hashMap.put("r2_ls_bloom_fast", "off");
        }
        if (hashMap.isEmpty()) {
            return;
        }
        write(file, hashMap);
    }

    static void migrateHudFovDrift(Context context, File file) throws IOException {
        SharedPreferences prefs = prefs(context);
        if (prefs.getBoolean("hud_fov_drift_mig", false)) {
            return;
        }
        String str = read(file).get("hud_fov");
        if (str != null && !pending(context).containsKey("hud_fov")) {
            try {
                double parseDouble = Double.parseDouble(str.trim()) * 100.0d;
                if (Math.abs(parseDouble - Math.rint(parseDouble)) > 0.001d) {
                    HashMap hashMap = new HashMap();
                    hashMap.put("hud_fov", "0.45");
                    write(file, hashMap);
                }
            } catch (NumberFormatException unused) {
            }
        }
        prefs.edit().putBoolean("hud_fov_drift_mig", true).apply();
    }

    static void migrateSunShadows(Context context, File file) throws IOException {
        SharedPreferences prefs = prefs(context);
        if (prefs.getBoolean("sun_shadow_mig", false)) {
            return;
        }
        if ("off".equals(read(file).get("r2_sun"))) {
            LinkedHashMap linkedHashMap = new LinkedHashMap();
            linkedHashMap.put("r2_sun", "on");
            linkedHashMap.put("r2_sun_shadows", "off");
            write(file, linkedHashMap);
        }
        prefs.edit().putBoolean("sun_shadow_mig", true).apply();
    }

    static boolean migrateStaticLight(Context context, File file, String str) {
        File userLtx;
        String str2;
        SharedPreferences prefs = prefs(context);
        if (!prefs.getBoolean("r1_mig", false) && (userLtx = userLtx(file)) != null && userLtx.exists() && str != null && !str.isEmpty()) {
            prefs.edit().putBoolean("r1_mig", true).apply();
            if (!strongGpu(str) && !pending(context).containsKey("renderer") && (str2 = read(userLtx).get("renderer")) != null && str2.startsWith("renderer_r") && !str2.equals("renderer_r1")) {
                HashMap hashMap = new HashMap();
                hashMap.put("renderer", "renderer_r1");
                set(context, file, hashMap);
                return true;
            }
        }
        return false;
    }

    static boolean undoForcedFx(Context context, File file) {
        File userLtx;
        SharedPreferences prefs = prefs(context);
        int i = 0;
        if (!prefs.getBoolean("fx_unforce_0360", false) && (userLtx = userLtx(file)) != null && userLtx.exists()) {
            prefs.edit().putBoolean("fx_unforce_0360", true).apply();
            Map<String, String> read = read(userLtx);
            String str = read.get("renderer");
            if (str != null && !"renderer_r1".equals(str.trim())) {
                HashSet hashSet = new HashSet(Arrays.asList("r2_sun_shafts", "r2_ssao", "r2_volumetric_lights", "r2_soft_particles", "r2_soft_water", "r3_dynamic_wet_surfaces", "r2_steep_parallax"));
                int i2 = 3;
                int i3 = Integer.MAX_VALUE;
                for (int i4 = 0; i4 < PRESET_VALUES.length; i4++) {
                    int i5 = 0;
                    int i6 = 0;
                    while (true) {
                        String[] strArr = PRESET_KEYS;
                        if (i5 >= strArr.length) {
                            break;
                        }
                        if (!hashSet.contains(strArr[i5]) && !"renderer".equals(strArr[i5])) {
                            String str2 = strArr[i5];
                            if (!same(str2, read.get(str2), PRESET_VALUES[i4][i5])) {
                                i6++;
                            }
                        }
                        i5++;
                    }
                    if (i6 < i3) {
                        i2 = i4;
                        i3 = i6;
                    }
                }
                HashMap hashMap = new HashMap();
                while (true) {
                    String[] strArr2 = PRESET_KEYS;
                    if (i >= strArr2.length) {
                        break;
                    }
                    if (hashSet.contains(strArr2[i])) {
                        String[][] strArr3 = PRESET_VALUES;
                        int fxRank = fxRank(strArr3[i2][i]);
                        int fxRank2 = fxRank(read.get(strArr2[i]));
                        if (fxRank >= 0 && fxRank2 >= 0 && fxRank < fxRank2) {
                            hashMap.put(strArr2[i], strArr3[i2][i]);
                        }
                    }
                    i++;
                }
                if (!hashMap.isEmpty()) {
                    set(context, file, hashMap);
                }
                return true;
            }
        }
        return false;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    static int fxRank(String str) {
        char c;
        if (str == null) {
            return -1;
        }
        String lowerCase = str.trim().toLowerCase(Locale.ROOT);
        lowerCase.hashCode();
        switch (lowerCase.hashCode()) {
            case -1809653812:
                if (lowerCase.equals("st_opt_high")) {
                    c = 0;
                    break;
                }
                c = 65535;
                break;
            case -252585278:
                if (lowerCase.equals("st_opt_ultra")) {
                    c = 1;
                    break;
                }
                c = 65535;
                break;
            case 48:
                if (lowerCase.equals("0")) {
                    c = 2;
                    break;
                }
                c = 65535;
                break;
            case 49:
                if (lowerCase.equals("1")) {
                    c = 3;
                    break;
                }
                c = 65535;
                break;
            case 3551:
                if (lowerCase.equals("on")) {
                    c = 4;
                    break;
                }
                c = 65535;
                break;
            case 109935:
                if (lowerCase.equals("off")) {
                    c = 5;
                    break;
                }
                c = 65535;
                break;
            case 523808543:
                if (lowerCase.equals("st_opt_medium")) {
                    c = 6;
                    break;
                }
                c = 65535;
                break;
            case 772912106:
                if (lowerCase.equals("st_opt_low")) {
                    c = 7;
                    break;
                }
                c = 65535;
                break;
            case 772914693:
                if (lowerCase.equals("st_opt_off")) {
                    c = '\b';
                    break;
                }
                c = 65535;
                break;
            default:
                c = 65535;
                break;
        }
        switch (c) {
        }
        return -1;
    }

    static boolean strongGpu(String str) {
        String trim = str.split("\\|")[0].replace("(TM)", "").replaceAll("\\s+", " ").trim();
        Matcher matcher = Pattern.compile("Adreno (\\d+)").matcher(trim);
        if (matcher.find()) {
            int parseInt = Integer.parseInt(matcher.group(1));
            return parseInt >= 829 || (parseInt >= 740 && parseInt < 800) || parseInt == 660 || parseInt == 720 || parseInt == 725;
        }
        if (trim.contains("Immortalis")) {
            return true;
        }
        Matcher matcher2 = Pattern.compile("Mali-G(\\d+)").matcher(trim);
        if (matcher2.find()) {
            int parseInt2 = Integer.parseInt(matcher2.group(1));
            return parseInt2 == 1 || parseInt2 == 720 || parseInt2 == 725 || parseInt2 >= 900;
        }
        Matcher matcher3 = Pattern.compile("Xclipse (\\d+)").matcher(trim);
        return matcher3.find() && Integer.parseInt(matcher3.group(1)) >= 940;
    }

    static void applyPending(Context context, File file) throws IOException {
        Map<String, String> pending = pending(context);
        if (pending.isEmpty()) {
            return;
        }
        write(file, pending);
        prefs(context).edit().remove(PREF_PENDING).apply();
    }

    static Map<String, String> pending(Context context) {
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        String string = prefs(context).getString(PREF_PENDING, null);
        if (string != null) {
            try {
                JSONObject jSONObject = new JSONObject(string);
                Iterator<String> keys = jSONObject.keys();
                while (keys.hasNext()) {
                    String next = keys.next();
                    linkedHashMap.put(next, jSONObject.optString(next));
                }
            } catch (Exception unused) {
            }
        }
        return linkedHashMap;
    }

    private static SharedPreferences prefs(Context context) {
        return context.getSharedPreferences("launcher_anomaly", 4);
    }

    static Map<String, String> read(File file) {
        int indexOf;
        HashMap hashMap = new HashMap();
        String readText = GameFiles.readText(file);
        if (readText != null) {
            for (String str : readText.split("\n")) {
                String trim = str.trim();
                if (!trim.isEmpty() && !trim.startsWith(";") && (indexOf = trim.indexOf(32)) > 0) {
                    hashMap.put(trim.substring(0, indexOf), trim.substring(indexOf + 1).trim());
                }
            }
        }
        return hashMap;
    }

    private static Map<String, String> withTwins(Map<String, String> map) {
        LinkedHashMap linkedHashMap = new LinkedHashMap(map);
        for (String[] strArr : TWINS) {
            if (map.containsKey(strArr[0])) {
                linkedHashMap.put(strArr[1], map.get(strArr[0]));
            }
        }
        return linkedHashMap;
    }

    static void capTextures(int i) {
        int i2;
        Opt opt = opt("texture_lod");
        if (opt == null || opt.values == null) {
            return;
        }
        ArrayList arrayList = new ArrayList();
        ArrayList arrayList2 = new ArrayList();
        for (int i3 = 0; i3 < opt.values.length; i3++) {
            try {
                i2 = Integer.parseInt(opt.values[i3]);
            } catch (NumberFormatException unused) {
                i2 = 0;
            }
            if (i2 >= i) {
                arrayList.add(opt.values[i3]);
                arrayList2.add(opt.names[i3]);
            }
        }
        if (arrayList.size() == opt.values.length || arrayList.isEmpty()) {
            return;
        }
        opt.choices((String[]) arrayList.toArray(new String[0]), (String[]) arrayList2.toArray(new String[0]));
    }

    static void write(File file, Map<String, String> map) throws IOException {
        Map<String, String> withTwins = withTwins(map);
        String readText = GameFiles.readText(file);
        if (readText == null) {
            readText = "rs_fullscreen on\r\nrs_always_active on\r\nmouse_sens 0.12\r\n";
        }
        String str = readText.contains("\r\n") ? "\r\n" : "\n";
        ArrayList arrayList = new ArrayList();
        String[] split = readText.split("\n");
        int length = split.length;
        for (int i = 0; i < length; i++) {
            String str2 = split[i];
            if (str2.endsWith("\r")) {
                str2 = str2.substring(0, str2.length() - 1);
            }
            if (!str2.trim().isEmpty()) {
                arrayList.add(str2);
            }
        }
        for (Map.Entry<String, String> entry : withTwins.entrySet()) {
            String str3 = entry.getKey() + " ";
            String str4 = entry.getKey() + " " + entry.getValue();
            boolean z = false;
            for (int i2 = 0; i2 < arrayList.size(); i2++) {
                String trim = ((String) arrayList.get(i2)).trim();
                if (trim.startsWith(str3) || trim.equals(entry.getKey())) {
                    arrayList.set(i2, str4);
                    z = true;
                }
            }
            if (!z) {
                arrayList.add(str4);
            }
        }
        StringBuilder sb = new StringBuilder();
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            sb.append((String) it.next());
            sb.append(str);
        }
        File parentFile = file.getParentFile();
        if (parentFile != null && !parentFile.isDirectory() && !parentFile.mkdirs()) {
            throw new IOException("нет папки " + String.valueOf(parentFile));
        }
        File file2 = new File(parentFile, file.getName() + ".tmp");
        FileOutputStream fileOutputStream = new FileOutputStream(file2);
        try {
            fileOutputStream.write(sb.toString().getBytes(StandardCharsets.UTF_8));
            try {
                FileOutputStream fileOutputStream2 = fileOutputStream;
                fileOutputStream.getFD().sync();
            } catch (Exception unused) {
            }
            fileOutputStream.close();
            if (file2.renameTo(file)) {
                return;
            }
            GameFiles.writeText(file, sb.toString());
            file2.delete();
        } catch (Throwable th) {
            try {
                fileOutputStream.close();
            } catch (Throwable th2) {
                th.addSuppressed(th2);
            }
            throw th;
        }
    }

    static float parse(String str, float f) {
        if (str != null) {
            try {
                return Float.parseFloat(str.trim());
            } catch (Exception unused) {
            }
        }
        return f;
    }

    static boolean sameNumber(String str, String str2) {
        if (str != null && str2 != null) {
            try {
                if (Math.abs(Float.parseFloat(str.trim()) - Float.parseFloat(str2.trim())) < 0.004f) {
                    return true;
                }
            } catch (Exception unused) {
            }
        }
        return false;
    }

    static boolean same(String str, String str2, String str3) {
        if (str2 == null || str3 == null) {
            return str2 == str3;
        }
        if (str2.trim().equalsIgnoreCase(str3.trim())) {
            return true;
        }
        return sameNumber(str2, str3);
    }

    static String fmt(float f) {
        String format = String.format(Locale.US, "%.3f", Float.valueOf(f));
        while (format.contains(".") && format.endsWith("0")) {
            format = format.substring(0, format.length() - 1);
        }
        return format.endsWith(".") ? format.substring(0, format.length() - 1) : format;
    }

    private GameSettings() {
    }
}
