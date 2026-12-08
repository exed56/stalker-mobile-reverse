package ru.stalker.hub;

import android.animation.ValueAnimator;
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.view.View;
import android.view.animation.LinearInterpolator;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.TextView;

/* loaded from: classes.dex */
final class PromoSlot extends FrameLayout {
    private ValueAnimator animator;
    private float breath;
    private final Path clip;
    private int color;
    private final Paint fill;
    private final Paint glow;
    private final LinearLayout item;
    private final TextView label;
    private final int padNormal;
    private final int padPromo;
    private boolean promo;
    private final RectF r;
    private final Paint shine;
    private final Paint stroke;
    private float sweep;
    private final TextView tag;
    private final GradientDrawable tagBg;
    private final float unit;

    PromoSlot(Context context, LinearLayout linearLayout, TextView textView, float f) {
        super(context);
        this.fill = new Paint(1);
        Paint paint = new Paint(1);
        this.stroke = paint;
        Paint paint2 = new Paint(1);
        this.glow = paint2;
        this.shine = new Paint(1);
        this.r = new RectF();
        this.clip = new Path();
        GradientDrawable gradientDrawable = new GradientDrawable();
        this.tagBg = gradientDrawable;
        this.color = -50384;
        this.item = linearLayout;
        this.label = textView;
        this.unit = f;
        this.padNormal = linearLayout.getPaddingLeft();
        this.padPromo = Math.round(12.0f * f);
        setWillNotDraw(false);
        setClipChildren(false);
        addView(linearLayout, new FrameLayout.LayoutParams(-2, -1));
        TextView textView2 = new TextView(context);
        this.tag = textView2;
        textView2.setTypeface(Typeface.create("sans-serif-condensed", 1));
        textView2.setTextSize(0, 11.5f * f);
        textView2.setTextColor(-15658735);
        textView2.setLetterSpacing(0.03f);
        textView2.setSingleLine(true);
        textView2.setGravity(17);
        textView2.setIncludeFontPadding(false);
        float f2 = 7.0f * f;
        float f3 = 3.0f * f;
        textView2.setPadding(Math.round(f2), Math.round(f3), Math.round(f2), Math.round(f3));
        gradientDrawable.setCornerRadius(5.0f * f);
        textView2.setBackground(gradientDrawable);
        textView2.setVisibility(8);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        layoutParams.leftMargin = Math.round(f * 8.0f);
        linearLayout.addView(textView2, layoutParams);
        paint.setStyle(Paint.Style.STROKE);
        paint2.setStyle(Paint.Style.STROKE);
    }

    void setPromo(String str, int i) {
        boolean z = (str == null || str.isEmpty()) ? false : true;
        this.color = i;
        this.promo = z;
        this.tag.setText(z ? str : "");
        this.tag.setVisibility(z ? 0 : 8);
        float f = this.unit * 11.5f;
        this.tag.getPaint().setTextSize(f);
        float measureText = z ? this.tag.getPaint().measureText(str) : 0.0f;
        float f2 = this.unit;
        float f3 = 64.0f * f2;
        TextView textView = this.tag;
        if (measureText > f3) {
            f = Math.max(f2 * 8.0f, (f * f3) / measureText);
        }
        textView.setTextSize(0, f);
        this.tagBg.setColors(new int[]{Skin.blend(i, -1, 0.35f), i});
        this.tagBg.setOrientation(GradientDrawable.Orientation.TOP_BOTTOM);
        this.label.setTextColor(z ? -1 : -1514280);
        this.label.getPaint().setFakeBoldText(z);
        this.item.setPadding(z ? this.padPromo : this.padNormal, 0, z ? this.padPromo : this.padNormal, 0);
        requestLayout();
        invalidate();
        restart();
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        if (this.promo) {
            float f = this.unit * 4.0f;
            float width = getWidth();
            float height = getHeight();
            RectF rectF = this.r;
            float f2 = this.unit;
            rectF.set(f, f + f2, width - f, (height - f) - f2);
            float height2 = this.r.height() / 2.0f;
            for (int i = 3; i >= 1; i--) {
                float f3 = i;
                float f4 = ((this.breath * 1.4f) + 1.2f) * f3;
                float f5 = this.unit;
                float f6 = f4 * f5;
                this.glow.setStrokeWidth(f5 * 2.0f);
                this.glow.setColor((((int) (((this.breath * 46.0f) + 26.0f) / f3)) << 24) | (this.color & 16777215));
                float f7 = height2 + f6;
                canvas.drawRoundRect(this.r.left - f6, this.r.top - f6, this.r.right + f6, this.r.bottom + f6, f7, f7, this.glow);
            }
            this.fill.setShader(new LinearGradient(0.0f, this.r.top, 0.0f, this.r.bottom, Skin.blend(-435154928, this.color, (this.breath * 0.1f) + 0.42f), Skin.blend(-267777526, this.color, 0.16f), Shader.TileMode.CLAMP));
            canvas.drawRoundRect(this.r, height2, height2, this.fill);
            this.stroke.setStrokeWidth(this.unit * 1.6f);
            this.stroke.setColor(Skin.blend(this.color, -1, this.breath * 0.15f));
            canvas.drawRoundRect(this.r, height2, height2, this.stroke);
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void dispatchDraw(Canvas canvas) {
        super.dispatchDraw(canvas);
        if (this.promo) {
            float f = this.sweep;
            if (f <= 0.0f || f >= 1.0f) {
                return;
            }
            this.clip.reset();
            Path path = this.clip;
            RectF rectF = this.r;
            path.addRoundRect(rectF, rectF.height() / 2.0f, this.r.height() / 2.0f, Path.Direction.CW);
            float height = this.r.height() * 1.4f;
            float width = (this.r.left - height) + ((this.r.width() + (2.0f * height)) * this.sweep);
            this.shine.setShader(new LinearGradient(width - height, this.r.top, width + height, this.r.bottom, new int[]{16777215, 1728053247, 16777215}, (float[]) null, Shader.TileMode.CLAMP));
            canvas.save();
            canvas.clipPath(this.clip);
            canvas.drawRect(this.r, this.shine);
            canvas.restore();
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        restart();
    }

    @Override // android.view.ViewGroup, android.view.View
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
        this.tag.setScaleX(1.0f);
        this.tag.setScaleY(1.0f);
    }

    private void restart() {
        stop();
        if (this.promo && isAttachedToWindow() && isShown()) {
            ValueAnimator ofFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
            this.animator = ofFloat;
            ofFloat.setDuration(2800L);
            this.animator.setRepeatCount(-1);
            this.animator.setInterpolator(new LinearInterpolator());
            this.animator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: ru.stalker.hub.PromoSlot$$ExternalSyntheticLambda0
                @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                    PromoSlot.this.m5738lambda$restart$0$rustalkerhubPromoSlot(valueAnimator);
                }
            });
            this.animator.start();
        }
    }

    /* renamed from: lambda$restart$0$ru-stalker-hub-PromoSlot, reason: not valid java name */
    /* synthetic */ void m5738lambda$restart$0$rustalkerhubPromoSlot(ValueAnimator valueAnimator) {
        float floatValue = ((Float) valueAnimator.getAnimatedValue()).floatValue();
        float cos = (float) (0.5d - (Math.cos((floatValue * 3.141592653589793d) * 4.0d) * 0.5d));
        this.breath = cos;
        this.sweep = floatValue < 0.5f ? floatValue / 0.5f : 0.0f;
        float f = (cos * 0.07f) + 1.0f;
        this.tag.setScaleX(f);
        this.tag.setScaleY(f);
        invalidate();
    }
}
