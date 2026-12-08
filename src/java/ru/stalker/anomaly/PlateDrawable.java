package ru.stalker.anomaly;

import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.LightingColorFilter;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.drawable.Drawable;

/* loaded from: classes.dex */
final class PlateDrawable extends Drawable {
    private final Bitmap bmp;
    private final boolean brass;
    private final float capFrac;
    private final RectF dst;
    private final Paint paint;
    private boolean pressed;
    private final Rect src;
    private static final ColorFilter PRESSED = new LightingColorFilter(-1987588, 5670);
    static final ColorFilter BRASS = new LightingColorFilter(-4040712, 206403);
    private static final ColorFilter BRASS_PRESSED = new LightingColorFilter(-3047430, 4590423);

    @Override // android.graphics.drawable.Drawable
    public int getOpacity() {
        return -3;
    }

    @Override // android.graphics.drawable.Drawable
    public boolean isStateful() {
        return true;
    }

    @Override // android.graphics.drawable.Drawable
    public void setColorFilter(ColorFilter colorFilter) {
    }

    PlateDrawable(Bitmap bitmap, float f) {
        this(bitmap, f, false);
    }

    PlateDrawable(Bitmap bitmap, float f, boolean z) {
        this.paint = new Paint(3);
        this.src = new Rect();
        this.dst = new RectF();
        this.bmp = bitmap;
        this.capFrac = f;
        this.brass = z;
    }

    @Override // android.graphics.drawable.Drawable
    public void draw(Canvas canvas) {
        Rect bounds = getBounds();
        int width = this.bmp.getWidth();
        int height = this.bmp.getHeight();
        int round = Math.round(width * this.capFrac);
        float round2 = Math.round(Math.min(round * (bounds.height() / height), bounds.width() / 2.0f));
        this.paint.setColorFilter(this.brass ? this.pressed ? BRASS_PRESSED : BRASS : this.pressed ? PRESSED : null);
        this.src.set(0, 0, round, height);
        this.dst.set(bounds.left, bounds.top, bounds.left + round2, bounds.bottom);
        canvas.drawBitmap(this.bmp, this.src, this.dst, this.paint);
        int i = width - round;
        this.src.set(round, 0, i, height);
        this.dst.set(bounds.left + round2, bounds.top, bounds.right - round2, bounds.bottom);
        canvas.drawBitmap(this.bmp, this.src, this.dst, this.paint);
        this.src.set(i, 0, width, height);
        this.dst.set(bounds.right - round2, bounds.top, bounds.right, bounds.bottom);
        canvas.drawBitmap(this.bmp, this.src, this.dst, this.paint);
    }

    @Override // android.graphics.drawable.Drawable
    protected boolean onStateChange(int[] iArr) {
        boolean z = false;
        for (int i : iArr) {
            if (i == 16842919) {
                z = true;
            }
        }
        if (z == this.pressed) {
            return false;
        }
        this.pressed = z;
        invalidateSelf();
        return true;
    }

    @Override // android.graphics.drawable.Drawable
    public void setAlpha(int i) {
        this.paint.setAlpha(i);
        invalidateSelf();
    }
}
