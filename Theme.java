package ru.stalker.anomaly;

import android.graphics.Typeface;
import java.util.Locale;

/** Единые токены интерфейса лаунчера (палитра «Зона»). */
final class Theme {
    private Theme() {}

    // Палитра «Зона»: угольный фон с зелёным подтоном, один приглушённый акцент цвета лишайника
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

    // Затемнение сцены: сверху лёгкое, в центре почти прозрачно, снизу плотно
    static final int SCRIM_STRONG = 0xF00C0E0D;
    static final int SCRIM_MID    = 0x990C0E0D;
    static final int SCRIM_SOFT   = 0x330C0E0D;

    // Размеры (dp)
    static final float RADIUS_CARD = 14f;
    static final float RADIUS_BUTTON = 14f;
    static final float RADIUS_DIALOG = 22f;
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
