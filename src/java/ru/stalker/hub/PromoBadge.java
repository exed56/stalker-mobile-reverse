package ru.stalker.hub;

import android.animation.ValueAnimator;
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.Typeface;
import android.view.View;
import android.view.animation.LinearInterpolator;

/* loaded from: classes.dex */
final class PromoBadge extends View {
    static final int BOUNCE = 2;
    static final int NONE = 3;
    static final int PULSE = 0;
    static final int SHINE = 1;
    private int anim;
    private ValueAnimator animator;
    private int color;
    private final Paint fill;
    private final Paint glow;
    private float phase;
    private final RectF r;
    private final Paint shine;
    private String text;
    private final Paint txt;
    private final float unit;

    PromoBadge(Context context, float f) {
        super(context);
        this.fill = new Paint(1);
        Paint paint = new Paint(1);
        this.glow = paint;
        this.shine = new Paint(1);
        Paint paint2 = new Paint(1);
        this.txt = paint2;
        this.r = new RectF();
        this.text = "";
        this.color = -50384;
        this.anim = 0;
        this.unit = f;
        paint2.setTypeface(Typeface.create("sans-serif-condensed", 1));
        paint2.setTextAlign(Paint.Align.CENTER);
        paint2.setColor(-1);
        paint2.setTextSize(f * 10.0f);
        paint2.setLetterSpacing(0.04f);
        paint.setStyle(Paint.Style.STROKE);
        setVisibility(8);
        setClickable(false);
    }

    static int animOf(String str) {
        if (str == null) {
            str = "";
        }
        str.hashCode();
        switch (str) {
            case "bounce":
                return 2;
            case "none":
                return 3;
            case "shine":
                return 1;
            default:
                return 0;
        }
    }

    void set(String str, int i, int i2) {
        if (str == null) {
            str = "";
        }
        this.text = str;
        this.color = i;
        this.anim = i2;
        setVisibility(str.isEmpty() ? 8 : 0);
        requestLayout();
        invalidate();
        restart();
    }

    void hide() {
        if (getVisibility() != 8) {
            set("", this.color, this.anim);
        }
    }

    @Override // android.view.View
    protected void onMeasure(int i, int i2) {
        int round = Math.round(this.unit * 17.0f);
        setMeasuredDimension(Math.round(this.txt.measureText(this.text)) + Math.round(this.unit * 14.0f) + Math.round(this.unit * 8.0f), round + Math.round(this.unit * 8.0f));
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        Canvas canvas2;
        float f = this.unit * 4.0f;
        float width = getWidth();
        float height = getHeight();
        this.r.set(f, f, width - f, height - f);
        float height2 = this.r.height() / 2.0f;
        float sin = (float) ((Math.sin(this.phase * 3.141592653589793d * 2.0d) * 0.5d) + 0.5d);
        if (this.anim == 0) {
            this.glow.setStrokeWidth(this.unit * 2.5f);
            this.glow.setColor((((int) ((sin * 100.0f) + 40.0f)) << 24) | (this.color & 16777215));
            float f2 = this.r.left - (this.unit * 1.5f);
            float f3 = this.r.top - (this.unit * 1.5f);
            float f4 = (this.unit * 1.5f) + this.r.right;
            float f5 = this.r.bottom;
            float f6 = this.unit;
            canvas2 = canvas;
            canvas2.drawRoundRect(f2, f3, f4, f5 + (f6 * 1.5f), (f6 * 1.5f) + height2, height2 + (f6 * 1.5f), this.glow);
        } else {
            canvas2 = canvas;
        }
        this.fill.setShader(new LinearGradient(0.0f, this.r.top, 0.0f, this.r.bottom, Skin.blend(this.color, -1, 0.18f), Skin.blend(this.color, -16777216, 0.25f), Shader.TileMode.CLAMP));
        canvas2.drawRoundRect(this.r, height2, height2, this.fill);
        if (this.anim == 1) {
            float height3 = (this.r.left - this.r.height()) + ((this.r.width() + (this.r.height() * 2.0f)) * this.phase);
            this.shine.setShader(new LinearGradient(height3 - this.r.height(), 0.0f, height3 + this.r.height(), 0.0f, new int[]{16777215, -1711276033, 16777215}, (float[]) null, Shader.TileMode.CLAMP));
            canvas2.save();
            canvas2.clipRect(this.r);
            canvas2.drawRoundRect(this.r, height2, height2, this.shine);
            canvas2.restore();
        }
        Paint paint = this.txt;
        float f7 = this.unit;
        paint.setShadowLayer(1.5f * f7, 0.0f, f7 * 0.5f, -1728053248);
        canvas2.drawText(this.text, width / 2.0f, (height / 2.0f) - ((this.txt.descent() + this.txt.ascent()) / 2.0f), this.txt);
    }

    @Override // android.view.View
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        restart();
    }

    @Override // android.view.View
    protected void onDetachedFromWindow() {
        stop();
        super.onDetachedFromWindow();
    }

    @Override // android.view.View
    protected void onVisibilityChanged(View view, int i) {
        super.onVisibilityChanged(view, i);
        restart();
    }

    private void stop() {
        ValueAnimator valueAnimator = this.animator;
        if (valueAnimator != null) {
            valueAnimator.cancel();
        }
        this.animator = null;
        setScaleX(1.0f);
        setScaleY(1.0f);
        setTranslationY(0.0f);
    }

    private void restart() {
        stop();
        if (!isAttachedToWindow() || !isShown() || this.text.isEmpty() || this.anim == 3) {
            return;
        }
        ValueAnimator ofFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
        this.animator = ofFloat;
        int i = this.anim;
        ofFloat.setDuration(i == 1 ? 2400L : i == 2 ? 1100L : 1400L);
        this.animator.setRepeatCount(-1);
        this.animator.setInterpolator(new LinearInterpolator());
        this.animator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: ru.stalker.hub.PromoBadge$$ExternalSyntheticLambda0
            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                PromoBadge.this.m5737lambda$restart$0$rustalkerhubPromoBadge(valueAnimator);
            }
        });
        this.animator.start();
    }

    /* renamed from: lambda$restart$0$ru-stalker-hub-PromoBadge, reason: not valid java name */
    /* synthetic */ void m5737lambda$restart$0$rustalkerhubPromoBadge(ValueAnimator valueAnimator) {
        float floatValue = ((Float) valueAnimator.getAnimatedValue()).floatValue();
        this.phase = floatValue;
        int i = this.anim;
        if (i == 0) {
            float sin = (((float) ((Math.sin(floatValue * 3.141592653589793d * 2.0d) * 0.5d) + 0.5d)) * 0.08f) + 1.0f;
            setScaleX(sin);
            setScaleY(sin);
        } else if (i == 2) {
            setTranslationY(this.unit * (-3.5f) * ((float) Math.abs(Math.sin(floatValue * 3.141592653589793d))));
        }
        invalidate();
    }
}
