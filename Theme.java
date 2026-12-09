package ru.stalker.anomaly;

import android.graphics.Typeface;
import java.util.Locale;

/** Единые токены нового (Material-подобного) интерфейса лаунчера. */
final class Theme {
    private Theme() {}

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

    // Затемнение поверх фона-сцены (слева плотнее, чтобы читался текст)
    static final int SCRIM_STRONG = 0xE6121316;
    static final int SCRIM_MID    = 0x99121316;
    static final int SCRIM_SOFT   = 0x40121316;

    // Размеры (dp)
    static final float RADIUS_CARD = 16f;
    static final float RADIUS_DIALOG = 24f;
    static final float GAP = 8f;

    // Шрифты
    static final Typeface MEDIUM  = Typeface.create("sans-serif-medium", Typeface.NORMAL);
    static final Typeface REGULAR = Typeface.create("sans-serif", Typeface.NORMAL);

    /** «СТАЛКЕРЫ» -> «Сталкеры». Ключи для Lang.t остаются прежними, регистр меняем уже после перевода. */
    static String sentence(String s) {
        if (s == null || s.isEmpty()) return "";
        String low = s.toLowerCase(Locale.ROOT);
        return low.substring(0, 1).toUpperCase(Locale.ROOT) + low.substring(1);
    }
}
