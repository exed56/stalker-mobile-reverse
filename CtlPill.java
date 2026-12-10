package ru.stalker.anomaly;

import android.content.res.Resources;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.util.TypedValue;
import android.widget.TextView;

/**
 * Стиль экранов управления. Сюда patch_controls_smali.py перенаправляет оформление
 * из ControlsPanel и ControlsEditBar. Сам класс — подсветка выбранной вкладки.
 */
final class CtlPill extends Drawable {
    /** Один акцент вместо своего цвета у каждой схемы. */
    static final int[] SELECT = {0xFFAFCB86, 0xFFAFCB86, 0xFFAFCB86, 0xFFAFCB86, 0xFFAFCB86, 0xFFAFCB86};

    private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final RectF box = new RectF();

    /** Подпись конструктора как у прежней подчёркивающей полосы. */
    CtlPill(int fill, int line, int height) {
        paint.setColor(0x2EAFCB86);
    }

    @Override
    public void draw(Canvas canvas) {
        box.set(getBounds());
        float radius = box.height() / 2;
        canvas.drawRoundRect(box, radius, radius, paint);
    }

    @Override
    public void setAlpha(int alpha) {
    }

    @Override
    public void setColorFilter(ColorFilter filter) {
    }

    @Override
    public int getOpacity() {
        return -3;
    }

    static Typeface typeface(String family, int style) {
        return Typeface.create("sans-serif-medium", Typeface.NORMAL);
    }

    /** Без разрядки букв; слишком мелкие подписи чуть крупнее. */
    static void spacing(TextView view, float ignored) {
        view.setLetterSpacing(0);
        float min = TypedValue.applyDimension(TypedValue.COMPLEX_UNIT_SP, 11,
                view.getResources().getDisplayMetrics());
        if (view.getTextSize() < min) {
            view.setTextSize(11);
        }
    }

    /** Кнопки становятся пилюлями, у карточек углы круглее. */
    static void radius(GradientDrawable shape, float px) {
        float density = Resources.getSystem().getDisplayMetrics().density;
        shape.setCornerRadius(px <= 6.5f * density ? 100 * density : px * 2.25f);
    }
}
