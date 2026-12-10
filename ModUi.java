package ru.stalker.anomaly;

import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.StateListDrawable;
import android.widget.TextView;
import java.util.Locale;

/**
 * Сюда patch_mods_smali.py перенаправляет вызовы оформления из экранов модов:
 * кнопки, разрядку букв, тени и КАПС.
 */
public final class ModUi {
    private ModUi() {
    }

    /** Кнопка-пилюля как на главном экране. */
    static TextView slat(ModsPage.Host host, String label, boolean primary, float minHeightDp) {
        TextView button = host.slat(label, primary, minHeightDp);
        float d = button.getResources().getDisplayMetrics().density;
        button.setAllCaps(false);
        button.setLetterSpacing(0);
        button.setTypeface(SettingsWidgets.COND);
        button.setTextSize(primary ? 15 : 14);
        button.setTextColor(primary ? 0xFF121C0A : ModArt.ON_SURFACE);
        button.setShadowLayer(0, 0, 0, 0);
        StateListDrawable states = new StateListDrawable();
        states.addState(new int[]{android.R.attr.state_pressed},
                pill(d, primary ? 0xFF93AF6C : 0xFF2A312E, primary ? 0 : 0xFF3A4536));
        states.addState(new int[]{}, pill(d, primary ? ModArt.PRIMARY : ModArt.SURFACE_HIGH,
                primary ? 0 : 0xFF39423D));
        button.setBackground(states);
        button.setPadding((int) (18 * d), (int) (4 * d), (int) (18 * d), (int) (4 * d));
        return button;
    }

    private static GradientDrawable pill(float d, int fill, int stroke) {
        GradientDrawable shape = new GradientDrawable();
        shape.setCornerRadius(100 * d);
        shape.setColor(fill);
        if (stroke != 0) {
            shape.setStroke(Math.max(1, (int) d), stroke);
        }
        return shape;
    }

    static void spacing(TextView view, float ignored) {
        view.setLetterSpacing(0);
    }

    static void shadow(TextView view, float radius, float dx, float dy, int color) {
    }

    static void allCaps(TextView view, boolean ignored) {
        view.setAllCaps(false);
    }

    /** Вместо КАПСА только заглавная первая буква. */
    static String caps(String text, Locale locale) {
        if (text.isEmpty()) {
            return text;
        }
        return text.substring(0, 1).toUpperCase(locale) + text.substring(1);
    }
}
