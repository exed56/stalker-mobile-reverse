package ru.stalker.anomaly;

import android.animation.ValueAnimator;
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.RadialGradient;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.Typeface;
import android.os.SystemClock;
import android.util.TypedValue;
import android.view.View;
import android.view.animation.DecelerateInterpolator;

/* loaded from: classes.dex */
final class OnlineBadge extends View {
    private static final int AMBER = -2523081;
    private static final Typeface COND = Typeface.create("sans-serif-condensed", 1);
    private static final Typeface COND_REG = Typeface.create("sans-serif-condensed", 0);
    private static final int CREAM = -2110997;
    private static final int DIM = -5791090;
    private static final int GREEN = -7413638;
    private static final int GREEN_DIM = -10638772;
    private ValueAnimator anim;
    private final Paint bg;
    private final Paint cap;
    private final Paint dot;
    private final Paint edge;
    private final Paint glow;
    private final Paint num;
    private int playing;
    private final RectF rect;
    private final Paint ring;
    private final Paint sep;
    private float shown;
    private final Paint sub;
    private final long t0;
    private int today;

    OnlineBadge(Context context) {
        super(context);
        this.playing = -1;
        this.today = -1;
        this.t0 = SystemClock.uptimeMillis();
        this.bg = new Paint(1);
        Paint paint = new Paint(1);
        this.edge = paint;
        Paint paint2 = new Paint(1);
        this.ring = paint2;
        this.dot = new Paint(1);
        this.glow = new Paint(1);
        Paint paint3 = new Paint(1);
        this.num = paint3;
        Paint paint4 = new Paint(1);
        this.cap = paint4;
        Paint paint5 = new Paint(1);
        this.sub = paint5;
        Paint paint6 = new Paint(1);
        this.sep = paint6;
        this.rect = new RectF();
        paint.setStyle(Paint.Style.STROKE);
        paint.setStrokeWidth(dp(1.0f));
        paint2.setStyle(Paint.Style.STROKE);
        paint2.setStrokeWidth(dp(1.4f));
        Typeface typeface = COND;
        paint3.setTypeface(typeface);
        paint3.setColor(CREAM);
        paint3.setTextSize(sp(26.0f));
        paint3.setShadowLayer(dp(4.0f), 0.0f, dp(1.0f), -872415232);
        paint4.setTypeface(typeface);
        paint4.setColor(AMBER);
        paint4.setTextSize(sp(11.5f));
        paint4.setLetterSpacing(0.14f);
        paint5.setTypeface(COND_REG);
        paint5.setColor(DIM);
        paint5.setTextSize(sp(11.5f));
        paint6.setColor(870304235);
        paint6.setStrokeWidth(dp(1.0f));
        setVisibility(8);
    }

    void set(int i, int i2) {
        if (i >= 0 || i2 >= 0) {
            this.playing = i;
            this.today = i2;
            int big = big();
            if (big <= 0) {
                setVisibility(8);
                return;
            }
            boolean z = getVisibility() != 0;
            if (z) {
                setAlpha(0.0f);
                setVisibility(0);
                animate().alpha(1.0f).setDuration(400L).start();
            }
            requestLayout();
            ValueAnimator valueAnimator = this.anim;
            if (valueAnimator != null) {
                valueAnimator.cancel();
            }
            ValueAnimator ofFloat = ValueAnimator.ofFloat(z ? Math.max(0.0f, big * 0.6f) : this.shown, big);
            this.anim = ofFloat;
            ofFloat.setDuration(z ? 1200L : 900L);
            this.anim.setInterpolator(new DecelerateInterpolator(1.6f));
            this.anim.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: ru.stalker.anomaly.OnlineBadge$$ExternalSyntheticLambda0
                @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                public final void onAnimationUpdate(ValueAnimator valueAnimator2) {
                    OnlineBadge.this.m837lambda$set$0$rustalkeranomalyOnlineBadge(valueAnimator2);
                }
            });
            this.anim.start();
        }
    }

    /* renamed from: lambda$set$0$ru-stalker-anomaly-OnlineBadge, reason: not valid java name */
    /* synthetic */ void m837lambda$set$0$rustalkeranomalyOnlineBadge(ValueAnimator valueAnimator) {
        this.shown = ((Float) valueAnimator.getAnimatedValue()).floatValue();
        invalidate();
    }

    private int big() {
        int i = this.playing;
        return i > 0 ? i : this.today;
    }

    private String caption() {
        StringBuilder sb;
        String str;
        String plural = plural(big(), "СТАЛКЕР", "СТАЛКЕРА", "СТАЛКЕРОВ");
        if (this.playing > 0) {
            sb = new StringBuilder();
            sb.append(plural);
            str = " В ЗОНЕ";
        } else {
            sb = new StringBuilder();
            sb.append(plural);
            str = " ЗА СУТКИ";
        }
        sb.append(str);
        return sb.toString();
    }

    private String subline() {
        if (this.playing <= 0) {
            return "заходили в Зону сегодня";
        }
        int i = this.today;
        if (i <= 0) {
            return "играют сейчас";
        }
        return "играют сейчас  ·  " + i + " за сутки";
    }

    static String plural(int i, String str, String str2, String str3) {
        int i2 = i % 10;
        int i3 = i % 100;
        return (i2 != 1 || i3 == 11) ? (i2 < 2 || i2 > 4 || (i3 >= 12 && i3 <= 14)) ? str3 : str2 : str;
    }

    @Override // android.view.View
    protected void onMeasure(int i, int i2) {
        setMeasuredDimension(Math.round(dp(52.0f) + this.num.measureText(String.valueOf(Math.max(big(), 0)) + "0") + dp(12.0f) + Math.max(this.cap.measureText(caption()), this.sub.measureText(subline())) + dp(18.0f)), Math.round(dp(52.0f)));
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        float width = getWidth();
        float height = getHeight();
        float f = height / 2.0f;
        this.rect.set(dp(0.5f), dp(0.5f), width - dp(0.5f), height - dp(0.5f));
        this.bg.setShader(new LinearGradient(0.0f, 0.0f, width, 0.0f, -536015093, -1207235832, Shader.TileMode.CLAMP));
        canvas.drawRoundRect(this.rect, f, f, this.bg);
        this.edge.setShader(new LinearGradient(0.0f, 0.0f, width, 0.0f, -1719812518, 870304235, Shader.TileMode.CLAMP));
        canvas.drawRoundRect(this.rect, f, f, this.edge);
        float dp = dp(26.0f);
        float uptimeMillis = ((SystemClock.uptimeMillis() - this.t0) % ((long) 2200.0f)) / 2200.0f;
        for (int i = 0; i < 2; i++) {
            float f2 = ((i * 0.5f) + uptimeMillis) % 1.0f;
            float dp2 = dp(5.0f) + (dp(15.0f) * f2);
            this.ring.setColor(GREEN);
            float f3 = 1.0f - f2;
            this.ring.setAlpha(Math.round(200.0f * f3 * f3));
            canvas.drawCircle(dp, f, dp2, this.ring);
        }
        this.glow.setShader(new RadialGradient(dp, f, dp(11.0f), 1720639610, 9363578, Shader.TileMode.CLAMP));
        canvas.drawCircle(dp, f, dp(11.0f), this.glow);
        this.dot.setShader(new RadialGradient(dp - dp(1.2f), f - dp(1.2f), dp(5.0f), -2555960, GREEN_DIM, Shader.TileMode.CLAMP));
        canvas.drawCircle(dp, f, dp(4.6f), this.dot);
        String valueOf = String.valueOf(Math.round(this.shown));
        float dp3 = dp(48.0f);
        canvas.drawText(Lang.t(valueOf), dp3, f - ((this.num.descent() + this.num.ascent()) / 2.0f), this.num);
        float measureText = this.num.measureText(valueOf) + dp(10.0f) + dp3;
        canvas.drawLine(measureText, f - dp(13.0f), measureText, f + dp(13.0f), this.sep);
        float dp4 = measureText + dp(10.0f);
        canvas.drawText(Lang.t(caption()), dp4, f - dp(3.0f), this.cap);
        canvas.drawText(Lang.t(subline()), dp4, f + dp(12.0f), this.sub);
        if (getVisibility() == 0 && isAttachedToWindow()) {
            postInvalidateDelayed(33L);
        }
    }

    private float dp(float f) {
        return TypedValue.applyDimension(1, f, getResources().getDisplayMetrics());
    }

    private float sp(float f) {
        return TypedValue.applyDimension(2, f, getResources().getDisplayMetrics());
    }
}
