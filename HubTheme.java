package ru.stalker.hub;

import android.graphics.Typeface;
import java.util.Locale;

/** Токены нового (Material-подобного) интерфейса хаба. Те же значения, что в Theme лаунчера Anomaly. */
final class HubTheme {
    private HubTheme() {}

    // Цвета (тёмная схема, один акцент)
    static final int BG               = 0xFF121316;
    static final int SURFACE          = 0xFF1C1D21;
    static final int SURFACE_HIGH     = 0xFF26272C;
    static final int OUTLINE          = 0xFF3A3B40;
    static final int PRIMARY          = 0xFFFFB74D;
    static final int ON_PRIMARY       = 0xFF2B1700;
    static final int PRIMARY_CONTAINER= 0xFF4A3000;
    static final int ON_SURFACE       = 0xFFE6E1E5;
    static final int ON_SURFACE_VAR   = 0xFFA9A4AE;
    static final int ERROR            = 0xFFFF6B6B;
    static final int ONLINE           = 0xFF7BD88F;

    // Полупрозрачные поверхности поверх фона-сцены
    static final int CARD = 0xE626272C;
    static final int CHIP = 0xCC26272C;
    static final int TILE_DIM = 0x66121316;

    // Затемнение сцены (слева плотнее, чтобы читался текст)
    static final int SCRIM_STRONG = 0xE6121316;
    static final int SCRIM_MID    = 0x99121316;
    static final int SCRIM_SOFT   = 0x40121316;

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
