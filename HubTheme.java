package ru.stalker.hub;

import android.graphics.Typeface;
import java.util.Locale;

/** Токены нового (Material-подобного) интерфейса хаба. Те же значения, что в Theme лаунчера Anomaly. */
final class HubTheme {
    private HubTheme() {}

    // Палитра «Зона» (те же значения, что в Theme лаунчера Anomaly)
    static final int BG               = 0xFF0C0E0D;
    static final int SURFACE          = 0xFF141816;
    static final int SURFACE_HIGH     = 0xFF1C211F;
    static final int OUTLINE          = 0xFF2A312E;
    static final int PRIMARY          = 0xFFAFCB86;
    static final int ON_PRIMARY       = 0xFF121C0A;
    static final int PRIMARY_CONTAINER= 0xFF27341E;
    static final int ON_SURFACE       = 0xFFE9ECE7;
    static final int ON_SURFACE_VAR   = 0xFF98A198;
    static final int ERROR            = 0xFFE57368;
    static final int ONLINE           = 0xFF5ED08A;

    // Полупрозрачные поверхности поверх фона-сцены
    static final int CARD = 0xCC1C211F;
    static final int CHIP = 0xCC1C211F;
    static final int TILE_DIM = 0x660C0E0D;

    // Лёгкая тень под текстом: фотография видна целиком, без чёрной закраски
    static final int SCRIM_STRONG = 0x730C0E0D;
    static final int SCRIM_MID    = 0x400C0E0D;
    static final int SCRIM_SOFT   = 0x330C0E0D;

    // Шрифты
    static final Typeface MEDIUM  = Typeface.create("sans-serif-medium", Typeface.NORMAL);
    static final Typeface REGULAR = Typeface.create("sans-serif", Typeface.NORMAL);

    /** «СТАЛКЕРЫ» -> «Сталкеры». */
    static String sentence(String s) {
        if (s == null || s.isEmpty()) return "";
        String low = s.toLowerCase(Locale.ROOT);
        return low.substring(0, 1).toUpperCase(Locale.ROOT) + low.substring(1);
    }

    /** «ТЕНЬ ЧЕРНОБЫЛЯ» -> «Тень Чернобыля», «ANOMALY» -> «Anomaly». Для названий игр. */
    static String title(String s) {
        if (s == null || s.isEmpty()) return "";
        StringBuilder sb = new StringBuilder(s.length());
        boolean start = true;
        for (int i = 0; i < s.length(); i++) {
            char c = s.charAt(i);
            if (Character.isLetter(c)) {
                sb.append(start ? Character.toUpperCase(c) : Character.toLowerCase(c));
                start = false;
            } else {
                sb.append(c);
                if (c == ' ' || c == '\n' || c == '-') start = true;
            }
        }
        return sb.toString();
    }

    /** Смешивание цветов (как HubActivity.blend, оставляет альфу первого цвета). */
    static int blend(int a, int b, float f) {
        float g = 1.0f - f;
        return android.graphics.Color.argb(android.graphics.Color.alpha(a),
                (int) ((android.graphics.Color.red(a) * g) + (android.graphics.Color.red(b) * f)),
                (int) ((android.graphics.Color.green(a) * g) + (android.graphics.Color.green(b) * f)),
                (int) ((android.graphics.Color.blue(a) * g) + (android.graphics.Color.blue(b) * f)));
    }
}
