package ru.stalker.anomaly;

import android.animation.ValueAnimator;
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RadialGradient;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.SweepGradient;
import android.graphics.drawable.Drawable;
import android.os.SystemClock;
import android.text.TextPaint;
import android.text.TextUtils;
import android.util.TypedValue;
import android.view.MotionEvent;
import android.view.View;
import android.view.animation.DecelerateInterpolator;
import android.widget.LinearLayout;
import android.widget.TextView;
import java.util.Locale;
import ru.stalker.anomaly.CopWidgets;

/* loaded from: classes.dex */
final class CopWidgets {
    static final int AMBER = -1537732;
    static final int AMBER_DEEP = -5153511;
    static final int AMBER_HI = -346497;
    static final int CREAM = -1317649;
    static final int DIM = -6514809;
    static final int GLASS = -871757043;
    static final int GREEN = -7610246;
    static final int RED = -38315;
    static final int TEAL = -13665;

    private CopWidgets() {
    }

    static float dp(Context context, float f) {
        return TypedValue.applyDimension(1, f, context.getResources().getDisplayMetrics());
    }

    static final class PlayButton extends TextView {
        private final Paint body;
        private final long born;
        private final Paint edge;
        private final Paint halo;
        private float press;
        private final RectF r;
        private final Path shape;
        private final Paint shine;
        private final Paint stripe;
        private final Path stripes;

        PlayButton(Context context) {
            super(context);
            this.body = new Paint(1);
            Paint paint = new Paint(1);
            this.edge = paint;
            Paint paint2 = new Paint(1);
            this.halo = paint2;
            this.stripe = new Paint(1);
            this.shine = new Paint(1);
            this.shape = new Path();
            this.stripes = new Path();
            this.r = new RectF();
            this.born = SystemClock.uptimeMillis();
            setGravity(17);
            setTypeface(SettingsWidgets.COND);
            setTextSize(2, 25.0f);
            setLetterSpacing(0.32f);
            setAllCaps(true);
            setTextColor(-16511724);
            setClickable(true);
            setFocusable(true);
            paint.setStyle(Paint.Style.STROKE);
            paint2.setStyle(Paint.Style.STROKE);
            setLayerType(2, null);
        }

        @Override // android.view.View
        protected void onSizeChanged(int i, int i2, int i3, int i4) {
            float f = i2;
            float f2 = 0.28f * f;
            float dp = CopWidgets.dp(getContext(), 3.0f);
            this.r.set(dp, dp, i - dp, f - dp);
            this.shape.reset();
            this.shape.moveTo(this.r.left + f2, this.r.top);
            this.shape.lineTo(this.r.right, this.r.top);
            this.shape.lineTo(this.r.right, this.r.bottom - f2);
            this.shape.lineTo(this.r.right - f2, this.r.bottom);
            this.shape.lineTo(this.r.left, this.r.bottom);
            this.shape.lineTo(this.r.left, this.r.top + f2);
            this.shape.close();
            this.body.setShader(new LinearGradient(0.0f, this.r.top, 0.0f, this.r.bottom, new int[]{CopWidgets.AMBER_HI, CopWidgets.AMBER, CopWidgets.AMBER_DEEP}, new float[]{0.0f, 0.45f, 1.0f}, Shader.TileMode.CLAMP));
            this.stripes.reset();
            float f3 = 0.22f * f;
            for (float f4 = -i2; f4 < 1.2f * f; f4 += 2.0f * f3) {
                this.stripes.moveTo(this.r.left + f4, this.r.bottom);
                this.stripes.lineTo(this.r.left + f4 + f3, this.r.bottom);
                this.stripes.lineTo(this.r.left + f4 + f3 + f, this.r.top);
                this.stripes.lineTo(this.r.left + f4 + f, this.r.top);
                this.stripes.close();
            }
            this.stripe.setColor(-804909806);
            this.edge.setStrokeWidth(CopWidgets.dp(getContext(), 1.4f));
            this.edge.setColor(-274774);
            this.halo.setStrokeWidth(CopWidgets.dp(getContext(), 6.0f));
        }

        @Override // android.widget.TextView, android.view.View
        public boolean onTouchEvent(MotionEvent motionEvent) {
            if (isEnabled()) {
                if (motionEvent.getAction() == 0) {
                    animatePress(1.0f);
                } else if (motionEvent.getAction() == 1 || motionEvent.getAction() == 3) {
                    animatePress(0.0f);
                }
            }
            return super.onTouchEvent(motionEvent);
        }

        private void animatePress(float f) {
            ValueAnimator ofFloat = ValueAnimator.ofFloat(this.press, f);
            ofFloat.setDuration(f > this.press ? 90L : 260L);
            ofFloat.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: ru.stalker.anomaly.CopWidgets$PlayButton$$ExternalSyntheticLambda0
                @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                    CopWidgets.PlayButton.this.m136lambda$animatePress$0$rustalkeranomalyCopWidgets$PlayButton(valueAnimator);
                }
            });
            ofFloat.start();
        }

        /* renamed from: lambda$animatePress$0$ru-stalker-anomaly-CopWidgets$PlayButton, reason: not valid java name */
        /* synthetic */ void m136lambda$animatePress$0$rustalkeranomalyCopWidgets$PlayButton(ValueAnimator valueAnimator) {
            float floatValue = ((Float) valueAnimator.getAnimatedValue()).floatValue();
            this.press = floatValue;
            setScaleX(1.0f - (floatValue * 0.025f));
            setScaleY(1.0f - (this.press * 0.04f));
            invalidate();
        }

        @Override // android.widget.TextView, android.view.View
        protected void onDraw(Canvas canvas) {
            int width = getWidth();
            int height = getHeight();
            float uptimeMillis = (SystemClock.uptimeMillis() - this.born) / 1000.0f;
            float sin = (((float) Math.sin(uptimeMillis * 2.2d)) * 0.5f) + 0.5f;
            if (isEnabled()) {
                this.halo.setColor(CopWidgets.AMBER);
                this.halo.setAlpha(Math.round((sin * 60.0f) + 40.0f));
                canvas.drawPath(this.shape, this.halo);
            }
            canvas.drawPath(this.shape, this.body);
            canvas.save();
            canvas.clipPath(this.shape);
            canvas.save();
            float f = height;
            canvas.clipRect(this.r.left, this.r.top, this.r.left + (0.95f * f), this.r.bottom);
            canvas.drawPath(this.stripes, this.stripe);
            canvas.restore();
            canvas.save();
            float f2 = 0.55f * f;
            canvas.clipRect(this.r.right - f2, this.r.top, this.r.right, this.r.bottom);
            canvas.translate((this.r.right - f2) - this.r.left, 0.0f);
            canvas.drawPath(this.stripes, this.stripe);
            canvas.restore();
            float f3 = (uptimeMillis % 4.2f) / 1.1f;
            if (f3 < 1.0f && isEnabled()) {
                float f4 = ((-width) * 0.3f) + (f3 * width * 1.6f);
                this.shine.setShader(new LinearGradient(f4 - f, 0.0f, f4 + f, 0.0f, new int[]{16777215, 1728053247, 16777215}, (float[]) null, Shader.TileMode.CLAMP));
                canvas.drawRect(this.r, this.shine);
            }
            if (this.press > 0.0f) {
                this.shine.setShader(null);
                this.shine.setColor(-1);
                this.shine.setAlpha(Math.round(this.press * 55.0f));
                canvas.drawRect(this.r, this.shine);
            }
            canvas.restore();
            canvas.drawPath(this.shape, this.edge);
            super.onDraw(canvas);
            if (isEnabled()) {
                postInvalidateOnAnimation();
            }
        }
    }

    static final class MenuLink extends TextView {
        private final Paint bar;
        private float press;

        MenuLink(Context context, String str) {
            super(context);
            this.bar = new Paint(1);
            setText(str);
            setTypeface(SettingsWidgets.COND);
            setTextSize(2, 15.5f);
            setLetterSpacing(0.22f);
            setAllCaps(true);
            setTextColor(CopWidgets.CREAM);
            setGravity(16);
            setShadowLayer(CopWidgets.dp(context, 4.0f), 0.0f, CopWidgets.dp(context, 1.0f), -301989888);
            int round = Math.round(CopWidgets.dp(context, 6.0f));
            setPadding(Math.round(CopWidgets.dp(context, 14.0f)), round, Math.round(CopWidgets.dp(context, 6.0f)), round);
            setClickable(true);
            setFocusable(true);
        }

        @Override // android.widget.TextView, android.view.View
        public boolean onTouchEvent(MotionEvent motionEvent) {
            if (motionEvent.getAction() == 0) {
                animatePress(1.0f);
            } else if (motionEvent.getAction() == 1 || motionEvent.getAction() == 3) {
                animatePress(0.0f);
            }
            return super.onTouchEvent(motionEvent);
        }

        private void animatePress(float f) {
            ValueAnimator ofFloat = ValueAnimator.ofFloat(this.press, f);
            ofFloat.setDuration(f > this.press ? 80L : 320L);
            ofFloat.setInterpolator(new DecelerateInterpolator());
            ofFloat.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: ru.stalker.anomaly.CopWidgets$MenuLink$$ExternalSyntheticLambda0
                @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                    CopWidgets.MenuLink.this.m134lambda$animatePress$0$rustalkeranomalyCopWidgets$MenuLink(valueAnimator);
                }
            });
            ofFloat.start();
        }

        /* renamed from: lambda$animatePress$0$ru-stalker-anomaly-CopWidgets$MenuLink, reason: not valid java name */
        /* synthetic */ void m134lambda$animatePress$0$rustalkeranomalyCopWidgets$MenuLink(ValueAnimator valueAnimator) {
            float floatValue = ((Float) valueAnimator.getAnimatedValue()).floatValue();
            this.press = floatValue;
            setTranslationX(floatValue * CopWidgets.dp(getContext(), 5.0f));
            setTextColor(CopWidgets.mix(CopWidgets.CREAM, CopWidgets.AMBER_HI, this.press));
            invalidate();
        }

        @Override // android.widget.TextView, android.view.View
        protected void onDraw(Canvas canvas) {
            float dp = CopWidgets.dp(getContext(), 1.0f);
            float height = getHeight();
            this.bar.setColor(CopWidgets.AMBER);
            this.bar.setAlpha(Math.round((this.press * 105.0f) + 150.0f));
            float f = ((this.press * 0.3f) + 0.34f) * height;
            canvas.drawRect(0.0f, (height - f) / 2.0f, dp * 3.0f, (height + f) / 2.0f, this.bar);
            super.onDraw(canvas);
        }
    }

    static final class MenuTile extends View {
        static final int ICON_CONTROLS = 2;
        static final int ICON_LOG = 3;
        static final int ICON_SETTINGS = 1;
        static final int ICON_SHOP = 0;
        private final long born;
        private final boolean featured;
        private final Paint fill;
        private final Paint gloss;
        private final Paint icon;
        private final RectF ir;
        private final int kind;
        private String label;
        private String note;
        private final Path path;
        private float press;
        private final RectF r;
        private final Paint stroke;
        private final Paint sub;
        private final Paint title;

        MenuTile(Context context, String str, int i, boolean z) {
            super(context);
            this.fill = new Paint(1);
            Paint paint = new Paint(1);
            this.stroke = paint;
            Paint paint2 = new Paint(1);
            this.icon = paint2;
            Paint paint3 = new Paint(1);
            this.title = paint3;
            Paint paint4 = new Paint(1);
            this.sub = paint4;
            this.gloss = new Paint(1);
            this.path = new Path();
            this.r = new RectF();
            this.ir = new RectF();
            this.note = "";
            this.born = SystemClock.uptimeMillis();
            this.label = str.toUpperCase(Locale.ROOT);
            this.kind = i;
            this.featured = z;
            paint3.setTypeface(SettingsWidgets.COND);
            paint3.setLetterSpacing(z ? 0.24f : 0.16f);
            paint3.setTextSize(CopWidgets.dp(context, z ? 17.0f : 12.5f));
            paint3.setShadowLayer(CopWidgets.dp(context, 3.0f), 0.0f, CopWidgets.dp(context, 1.0f), -872415232);
            paint4.setTypeface(SettingsWidgets.COND_REG);
            paint4.setTextSize(CopWidgets.dp(context, 11.5f));
            paint4.setLetterSpacing(0.06f);
            paint.setStyle(Paint.Style.STROKE);
            paint2.setStyle(Paint.Style.STROKE);
            paint2.setStrokeCap(Paint.Cap.ROUND);
            paint2.setStrokeJoin(Paint.Join.ROUND);
            setClickable(true);
            setFocusable(true);
        }

        void setNote(String str) {
            if (str == null) {
                str = "";
            }
            this.note = str;
            invalidate();
        }

        void setLabel(String str) {
            this.label = str == null ? "" : str.toUpperCase(Locale.ROOT);
            invalidate();
        }

        @Override // android.view.View
        public boolean onTouchEvent(MotionEvent motionEvent) {
            if (motionEvent.getAction() == 0) {
                animatePress(1.0f);
            } else if (motionEvent.getAction() == 1 || motionEvent.getAction() == 3) {
                animatePress(0.0f);
            }
            return super.onTouchEvent(motionEvent);
        }

        private void animatePress(float f) {
            ValueAnimator ofFloat = ValueAnimator.ofFloat(this.press, f);
            ofFloat.setDuration(f > this.press ? 70L : 300L);
            ofFloat.setInterpolator(new DecelerateInterpolator());
            ofFloat.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: ru.stalker.anomaly.CopWidgets$MenuTile$$ExternalSyntheticLambda0
                @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                    CopWidgets.MenuTile.this.m135lambda$animatePress$0$rustalkeranomalyCopWidgets$MenuTile(valueAnimator);
                }
            });
            ofFloat.start();
        }

        /* renamed from: lambda$animatePress$0$ru-stalker-anomaly-CopWidgets$MenuTile, reason: not valid java name */
        /* synthetic */ void m135lambda$animatePress$0$rustalkeranomalyCopWidgets$MenuTile(ValueAnimator valueAnimator) {
            float floatValue = ((Float) valueAnimator.getAnimatedValue()).floatValue();
            this.press = floatValue;
            float f = 1.0f - (floatValue * 0.035f);
            setScaleX(f);
            setScaleY(f);
            invalidate();
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            int i;
            Canvas canvas2;
            float f;
            int i2;
            Canvas canvas3 = canvas;
            float dp = CopWidgets.dp(getContext(), 1.0f);
            float width = getWidth();
            float height = getHeight();
            this.r.set(dp, dp, width - dp, height - dp);
            if (this.featured) {
                this.fill.setColor(-1);
                this.fill.setShader(new LinearGradient(0.0f, 0.0f, width, height, new int[]{CopWidgets.mix(-1075119, -344177, this.press), -3313371, -8043247}, (float[]) null, Shader.TileMode.CLAMP));
                this.path.reset();
                float f2 = 0.32f * height;
                this.path.moveTo(this.r.left, this.r.top);
                this.path.lineTo(this.r.right - f2, this.r.top);
                this.path.lineTo(this.r.right, this.r.top + f2);
                this.path.lineTo(this.r.right, this.r.bottom);
                this.path.lineTo(this.r.left + f2, this.r.bottom);
                this.path.lineTo(this.r.left, this.r.bottom - f2);
                this.path.close();
                canvas3.drawPath(this.path, this.fill);
                this.fill.setShader(null);
                canvas3.save();
                canvas3.clipPath(this.path);
                float uptimeMillis = ((-width) * 0.3f) + ((((SystemClock.uptimeMillis() - this.born) % 3600) / 3600.0f) * width * 1.8f);
                this.gloss.setShader(new LinearGradient(uptimeMillis - height, 0.0f, uptimeMillis + height, 0.0f, new int[]{16777215, 1726927613, 16777215}, (float[]) null, Shader.TileMode.CLAMP));
                canvas3.drawRect(this.r, this.gloss);
                this.fill.setColor(570425344);
                for (float f3 = this.r.right - (1.6f * height); f3 < this.r.right + height; f3 += dp * 9.0f) {
                    this.path.reset();
                    this.path.moveTo(f3, this.r.bottom);
                    float f4 = (4.0f * dp) + f3;
                    this.path.lineTo(f4, this.r.bottom);
                    this.path.lineTo(f4 + height, this.r.top);
                    this.path.lineTo(f3 + height, this.r.top);
                    this.path.close();
                    canvas3.drawPath(this.path, this.fill);
                }
                canvas3.restore();
                this.stroke.setStrokeWidth(1.2f * dp);
                this.stroke.setColor(CopWidgets.mix(-275548, -1, this.press));
                this.path.reset();
                this.path.moveTo(this.r.left, this.r.top);
                this.path.lineTo(this.r.right - f2, this.r.top);
                this.path.lineTo(this.r.right, this.r.top + f2);
                this.path.lineTo(this.r.right, this.r.bottom);
                this.path.lineTo(this.r.left + f2, this.r.bottom);
                this.path.lineTo(this.r.left, this.r.bottom - f2);
                this.path.close();
                canvas3.drawPath(this.path, this.stroke);
                postInvalidateDelayed(33L);
                f = 5.0f;
                i2 = CopWidgets.AMBER_HI;
                i = CopWidgets.AMBER;
            } else {
                float uptimeMillis2 = (SystemClock.uptimeMillis() - this.born) / 1000.0f;
                float sin = (((float) Math.sin((1.7f * uptimeMillis2) + (this.kind * 1.3f))) * 0.5f) + 0.5f;
                this.fill.setShader(new LinearGradient(0.0f, this.r.top, 0.0f, this.r.bottom, new int[]{CopWidgets.mix(-803991024, -535880407, this.press), CopWidgets.mix(-670628088, -536473834, this.press)}, (float[]) null, Shader.TileMode.CLAMP));
                canvas3.drawRect(this.r, this.fill);
                this.fill.setShader(null);
                this.fill.setColor(184549375);
                float f5 = this.r.top;
                while (f5 < this.r.bottom) {
                    canvas3.drawRect(this.r.left, f5, this.r.right, (0.6f * dp) + f5, this.fill);
                    f5 += 3.0f * dp;
                    canvas3 = canvas;
                }
                i = CopWidgets.AMBER;
                float f6 = ((uptimeMillis2 + (this.kind * 0.9f)) % 5.0f) / 5.0f;
                if (f6 < 0.35f) {
                    float f7 = this.r.top + ((this.r.bottom - this.r.top) * (f6 / 0.35f));
                    float f8 = f7 - (dp * 10.0f);
                    float f9 = f7 + (dp * 2.0f);
                    this.gloss.setShader(new LinearGradient(0.0f, f8, 0.0f, f9, new int[]{15239484, 820545852, 15239484}, (float[]) null, Shader.TileMode.CLAMP));
                    canvas2 = canvas;
                    f = 5.0f;
                    canvas2.drawRect(this.r.left, f8, this.r.right, f9, this.gloss);
                } else {
                    canvas2 = canvas;
                    f = 5.0f;
                }
                this.stroke.setStrokeWidth(dp);
                this.stroke.setColor(CopWidgets.mix(1441302844, -857175748, Math.max(this.press, sin * 0.35f)));
                canvas2.drawRect(this.r, this.stroke);
                this.stroke.setStrokeWidth(dp * 2.0f);
                this.stroke.setColor(CopWidgets.mix(CopWidgets.AMBER, CopWidgets.AMBER_HI, sin));
                float f10 = ((sin * 3.0f) + 9.0f) * dp;
                float f11 = this.r.left;
                float f12 = this.r.top;
                float f13 = this.r.left + f10;
                float f14 = this.r.top;
                Paint paint = this.stroke;
                i2 = CopWidgets.AMBER_HI;
                canvas2.drawLine(f11, f12, f13, f14, paint);
                canvas.drawLine(this.r.left, this.r.top, this.r.left, this.r.top + f10, this.stroke);
                canvas.drawLine(this.r.right - f10, this.r.bottom, this.r.right, this.r.bottom, this.stroke);
                canvas3 = canvas;
                canvas3.drawLine(this.r.right, this.r.bottom - f10, this.r.right, this.r.bottom, this.stroke);
                postInvalidateDelayed(33L);
            }
            this.icon.setColor(this.featured ? -16379366 : CopWidgets.mix(i, i2, this.press));
            if (this.featured) {
                this.icon.clearShadowLayer();
            } else {
                this.icon.setShadowLayer(CopWidgets.dp(getContext(), f), 0.0f, 0.0f, -1712813764);
            }
            this.icon.setStrokeWidth((this.featured ? 2.2f : 1.9f) * dp);
            this.title.setColor(this.featured ? -16379366 : CopWidgets.mix(CopWidgets.CREAM, i2, this.press));
            if (this.featured) {
                this.title.clearShadowLayer();
            }
            if (this.featured) {
                drawIcon(canvas3, this.r.left + (0.62f * height), height / 2.0f, 0.46f * height);
                float f15 = this.r.left + (1.15f * height);
                Paint.FontMetrics fontMetrics = this.title.getFontMetrics();
                boolean isEmpty = this.note.isEmpty();
                float f16 = !isEmpty ? 0.47f * height : ((height - fontMetrics.ascent) - fontMetrics.descent) / 2.0f;
                float textSize = this.title.getTextSize();
                float f17 = (this.r.right - f15) - (0.28f * height);
                if (this.title.measureText(this.label) > f17) {
                    Paint paint2 = this.title;
                    paint2.setTextSize((f17 * textSize) / paint2.measureText(this.label));
                }
                canvas3.drawText(Lang.t(this.label), f15, f16, this.title);
                this.title.setTextSize(textSize);
                if (isEmpty) {
                    return;
                }
                this.sub.setColor(-872015062);
                canvas3.drawText(Lang.t(TextUtils.ellipsize(this.note, new TextPaint(this.sub), Math.max(dp * 10.0f, (this.r.right - f15) - (height * 0.1f)), TextUtils.TruncateAt.END).toString()), f15, f16 + (this.sub.getTextSize() * 1.25f), this.sub);
                return;
            }
            drawIcon(canvas3, width / 2.0f, 0.38f * height, Math.min(0.34f * height, 0.26f * width));
            String str = this.label;
            float f18 = width - (dp * 10.0f);
            float measureText = this.title.measureText(str);
            float textSize2 = this.title.getTextSize();
            if (measureText > f18) {
                this.title.setTextSize((f18 * textSize2) / measureText);
            }
            canvas3.drawText(Lang.t(str), (width - this.title.measureText(str)) / 2.0f, height * 0.82f, this.title);
            this.title.setTextSize(textSize2);
        }

        private void drawIcon(Canvas canvas, float f, float f2, float f3) {
            float f4 = f3 / 2.0f;
            this.path.reset();
            int i = this.kind;
            if (i == 0) {
                float f5 = f4 * 0.78f;
                float f6 = f2 - f5;
                this.path.moveTo(f - (1.05f * f4), f6);
                this.path.lineTo(f - (0.72f * f4), f6);
                float f7 = 0.42f * f4;
                float f8 = f2 + f7;
                this.path.lineTo(f - f7, f8);
                this.path.lineTo(f + f5, f8);
                float f9 = f2 - f7;
                this.path.lineTo((1.0f * f4) + f, f9);
                float f10 = f4 * 0.62f;
                this.path.lineTo(f - f10, f9);
                canvas.drawPath(this.path, this.icon);
                canvas.drawLine(f - (0.52f * f4), f2, f + (0.88f * f4), f2, this.icon);
                float f11 = f - (0.3f * f4);
                float f12 = f2 + f5;
                float f13 = f4 * 0.13f;
                canvas.drawCircle(f11, f12, f13, this.icon);
                canvas.drawCircle(f + f10, f12, f13, this.icon);
                return;
            }
            int i2 = 0;
            if (i == 1) {
                while (i2 < 16) {
                    double d = 8;
                    double d2 = (i2 * 3.141592653589793d) / d;
                    int i3 = i2 + 1;
                    double d3 = (i3 * 3.141592653589793d) / d;
                    float f14 = i2 % 2 == 0 ? f4 : 0.74f * f4;
                    float cos = (((float) Math.cos(d2)) * f14) + f;
                    float sin = (((float) Math.sin(d2)) * f14) + f2;
                    float cos2 = (((float) Math.cos(d3)) * f14) + f;
                    float sin2 = f2 + (((float) Math.sin(d3)) * f14);
                    if (i2 == 0) {
                        this.path.moveTo(cos, sin);
                    } else {
                        this.path.lineTo(cos, sin);
                    }
                    this.path.lineTo(cos2, sin2);
                    i2 = i3;
                }
                this.path.close();
                canvas.drawPath(this.path, this.icon);
                canvas.drawCircle(f, f2, f4 * 0.32f, this.icon);
                return;
            }
            if (i == 2) {
                float f15 = 0.62f * f4;
                this.ir.set(f - f4, f2 - (0.56f * f4), f + f4, f2 + f15);
                float f16 = 0.5f * f4;
                canvas.drawRoundRect(this.ir, f16, f16, this.icon);
                canvas.drawLine(f - f15, f2, f - (0.22f * f4), f2, this.icon);
                float f17 = f - (0.42f * f4);
                float f18 = 0.2f * f4;
                canvas.drawLine(f17, f2 - f18, f17, f2 + f18, this.icon);
                float f19 = 0.08f * f4;
                canvas.drawCircle(f + (0.38f * f4), f2 - (0.1f * f4), f19, this.icon);
                canvas.drawCircle(f + (0.6f * f4), f2 + (f4 * 0.14f), f19, this.icon);
                return;
            }
            float f20 = f - (0.66f * f4);
            float f21 = f2 - f4;
            this.path.moveTo(f20, f21);
            this.path.lineTo(f + (0.3f * f4), f21);
            float f22 = (0.7f * f4) + f;
            this.path.lineTo(f22, f2 - (0.6f * f4));
            float f23 = f2 + f4;
            this.path.lineTo(f22, f23);
            this.path.lineTo(f20, f23);
            this.path.close();
            canvas.drawPath(this.path, this.icon);
            for (int i4 = 0; i4 < 3; i4++) {
                float f24 = (i4 * f4 * 0.36f) + (f2 - (0.25f * f4));
                canvas.drawLine(f - (f4 * 0.38f), f24, (f4 * 0.42f) + f, f24, this.icon);
            }
        }
    }

    static final class SocialTile extends View {
        private int badge;
        private final Paint badgeText;
        private final long born;
        private final RectF br;
        private final Paint fill;
        private String label;
        private String note;
        private int online;
        private final Path path;
        private float press;
        private final RectF r;
        private final Paint stroke;
        private final Paint sub;
        private final Paint title;

        SocialTile(Context context) {
            super(context);
            this.fill = new Paint(1);
            Paint paint = new Paint(1);
            this.stroke = paint;
            Paint paint2 = new Paint(1);
            this.title = paint2;
            Paint paint3 = new Paint(1);
            this.sub = paint3;
            Paint paint4 = new Paint(1);
            this.badgeText = paint4;
            this.path = new Path();
            this.r = new RectF();
            this.br = new RectF();
            this.born = SystemClock.uptimeMillis();
            this.label = "СТАЛКЕРЫ";
            this.note = "Сообщество Зоны";
            this.online = -1;
            paint2.setTypeface(SettingsWidgets.COND);
            paint2.setLetterSpacing(0.2f);
            paint2.setTextSize(CopWidgets.dp(context, 17.0f));
            paint2.setShadowLayer(CopWidgets.dp(context, 3.0f), 0.0f, CopWidgets.dp(context, 1.0f), -872415232);
            paint3.setTypeface(SettingsWidgets.COND_REG);
            paint3.setTextSize(CopWidgets.dp(context, 11.5f));
            paint3.setLetterSpacing(0.06f);
            paint4.setTypeface(SettingsWidgets.COND);
            paint4.setTextSize(CopWidgets.dp(context, 11.5f));
            paint4.setTextAlign(Paint.Align.CENTER);
            paint4.setColor(-1);
            paint.setStyle(Paint.Style.STROKE);
            setClickable(true);
            setFocusable(true);
        }

        void setOnline(int i) {
            this.online = i;
            invalidate();
        }

        void setBadge(int i) {
            this.badge = i;
            invalidate();
        }

        void setLabel(String str) {
            this.label = str == null ? "" : str.toUpperCase(Locale.ROOT);
            invalidate();
        }

        void setNote(String str) {
            if (str == null) {
                str = "";
            }
            this.note = str;
            invalidate();
        }

        @Override // android.view.View
        public boolean onTouchEvent(MotionEvent motionEvent) {
            if (motionEvent.getAction() == 0) {
                animatePress(1.0f);
            } else if (motionEvent.getAction() == 1 || motionEvent.getAction() == 3) {
                animatePress(0.0f);
            }
            return super.onTouchEvent(motionEvent);
        }

        private void animatePress(float f) {
            ValueAnimator ofFloat = ValueAnimator.ofFloat(this.press, f);
            ofFloat.setDuration(f > this.press ? 70L : 300L);
            ofFloat.setInterpolator(new DecelerateInterpolator());
            ofFloat.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: ru.stalker.anomaly.CopWidgets$SocialTile$$ExternalSyntheticLambda0
                @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                    CopWidgets.SocialTile.this.m137lambda$animatePress$0$rustalkeranomalyCopWidgets$SocialTile(valueAnimator);
                }
            });
            ofFloat.start();
        }

        /* renamed from: lambda$animatePress$0$ru-stalker-anomaly-CopWidgets$SocialTile, reason: not valid java name */
        /* synthetic */ void m137lambda$animatePress$0$rustalkeranomalyCopWidgets$SocialTile(ValueAnimator valueAnimator) {
            float floatValue = ((Float) valueAnimator.getAnimatedValue()).floatValue();
            this.press = floatValue;
            float f = 1.0f - (floatValue * 0.035f);
            setScaleX(f);
            setScaleY(f);
            invalidate();
        }

        private void shape(float f) {
            this.path.reset();
            this.path.moveTo(this.r.left, this.r.top);
            this.path.lineTo(this.r.right - f, this.r.top);
            this.path.lineTo(this.r.right, this.r.top + f);
            this.path.lineTo(this.r.right, this.r.bottom);
            this.path.lineTo(this.r.left + f, this.r.bottom);
            this.path.lineTo(this.r.left, this.r.bottom - f);
            this.path.close();
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float dp = CopWidgets.dp(getContext(), 1.0f);
            float width = getWidth();
            float height = getHeight();
            float uptimeMillis = (SystemClock.uptimeMillis() - this.born) / 1000.0f;
            float sin = (((float) Math.sin(1.9f * uptimeMillis)) * 0.5f) + 0.5f;
            this.r.set(dp, dp, width - dp, height - dp);
            float f = 0.32f * height;
            shape(f);
            this.fill.setShader(new LinearGradient(0.0f, 0.0f, width, height, new int[]{CopWidgets.mix(-267247594, -266587104, this.press), -267709427, -267908600}, (float[]) null, Shader.TileMode.CLAMP));
            canvas.drawPath(this.path, this.fill);
            this.fill.setShader(null);
            canvas.save();
            canvas.clipPath(this.path);
            this.fill.setColor(211615664);
            float f2 = this.r.top;
            while (f2 < this.r.bottom) {
                canvas.drawRect(this.r.left, f2, this.r.right, (0.6f * dp) + f2, this.fill);
                f2 += 3.0f * dp;
                f = f;
            }
            float f3 = f;
            float f4 = this.r.left + (0.56f * height);
            float f5 = height / 2.0f;
            float f6 = 0.3f;
            float f7 = height * 0.3f;
            float f8 = height * 0.9f;
            this.fill.setShader(new RadialGradient(f4, f5, f8, new int[]{1079562858, 5821034}, (float[]) null, Shader.TileMode.CLAMP));
            canvas.drawCircle(f4, f5, f8, this.fill);
            this.fill.setShader(null);
            canvas.restore();
            this.stroke.setStrokeWidth(1.2f * dp);
            this.stroke.setColor(CopWidgets.mix(-1873227158, -5705548, Math.max(this.press, 0.4f * sin)));
            canvas.drawPath(this.path, this.stroke);
            this.stroke.setStrokeWidth(1.4f * dp);
            this.stroke.setColor(-864034676);
            canvas.drawCircle(f4, f5, f7, this.stroke);
            this.stroke.setColor(1719656588);
            canvas.drawCircle(f4, f5, f7 * 0.55f, this.stroke);
            canvas.drawLine(f4 - f7, f5, f4 + f7, f5, this.stroke);
            float f9 = f5;
            canvas.drawLine(f4, f5 - f7, f4, f5 + f7, this.stroke);
            float f10 = ((uptimeMillis * 0.55f) % 1.0f) * 360.0f;
            this.fill.setShader(new SweepGradient(f4, f9, new int[]{5821034, 5821034, -1336356246}, new float[]{0.0f, 0.7f, 1.0f}));
            canvas.save();
            canvas.rotate(f10, f4, f9);
            canvas.drawCircle(f4, f9, f7, this.fill);
            canvas.restore();
            this.fill.setShader(null);
            float[][] fArr = {new float[]{0.42f, -0.35f, 0.15f}, new float[]{-0.5f, 0.28f, 0.55f}, new float[]{0.15f, 0.6f, 0.8f}};
            int i = 0;
            for (int i2 = 3; i < i2; i2 = 3) {
                float[] fArr2 = fArr[i];
                float f11 = dp;
                float f12 = f9;
                float atan2 = ((float) ((((f10 - ((Math.atan2(fArr2[1], fArr2[0]) * 180.0d) / 3.141592653589793d)) % 360.0d) + 360.0d) % 360.0d)) / 360.0f;
                this.fill.setColor(CopWidgets.mix(-10956182, -1507360, Math.max(0.0f, 1.0f - (atan2 * 3.0f))));
                this.fill.setAlpha(Math.round(((Math.max(0.0f, 1.0f - (atan2 * 1.5f)) * 0.55f) + 0.45f) * 255.0f));
                canvas.drawCircle((fArr2[0] * f7) + f4, f12 + (fArr2[1] * f7), 2.1f * f11, this.fill);
                i++;
                dp = f11;
                f9 = f12;
                f6 = f6;
            }
            float f13 = dp;
            float f14 = f6;
            this.fill.setAlpha(255);
            float f15 = this.r.left + (1.08f * height);
            float f16 = f13 * 8.0f;
            float f17 = (this.r.right - f15) - f16;
            this.title.getFontMetrics();
            float f18 = height * 0.47f;
            this.title.setColor(CopWidgets.mix(CopWidgets.CREAM, -3604528, this.press));
            String str = this.label;
            float textSize = this.title.getTextSize();
            if (this.title.measureText(str) > f17) {
                Paint paint = this.title;
                paint.setTextSize((f17 * textSize) / paint.measureText(str));
            }
            canvas.drawText(Lang.t(str), f15, f18, this.title);
            this.title.setTextSize(textSize);
            int i3 = this.online;
            String str2 = i3 >= 0 ? i3 + " в сети" : this.note;
            if (this.online >= 0) {
                this.fill.setColor(-10759589);
                float textSize2 = ((this.sub.getTextSize() * 1.25f) + f18) - (this.sub.getTextSize() * 0.33f);
                this.fill.setAlpha(Math.round(((sin * f14) + f14) * 255.0f));
                float f19 = (3.5f * f13) + f15;
                canvas.drawCircle(f19, textSize2, f13 * ((sin * 2.0f) + 4.0f), this.fill);
                this.fill.setAlpha(255);
                canvas.drawCircle(f19, textSize2, f13 * 3.0f, this.fill);
                f15 += 11.0f * f13;
            }
            this.sub.setColor(this.online >= 0 ? -7411558 : -860305232);
            float f20 = 10.0f * f13;
            canvas.drawText(Lang.t(TextUtils.ellipsize(str2, new TextPaint(this.sub), Math.max(f20, (this.r.right - f15) - f16), TextUtils.TruncateAt.END).toString()), f15, f18 + (this.sub.getTextSize() * 1.25f), this.sub);
            int i4 = this.badge;
            if (i4 > 0) {
                String valueOf = i4 > 99 ? "99+" : String.valueOf(i4);
                float f21 = f13 * 19.0f;
                float max = Math.max(f21, this.badgeText.measureText(valueOf) + f20) / 2.0f;
                float f22 = (this.r.right - (f3 * 0.55f)) - max;
                float f23 = this.r.top + (f13 * 4.0f);
                this.br.set(f22 - max, f23, f22 + max, f23 + f21);
                this.fill.setColor(1725057084);
                float f24 = f13 * 2.0f * sin;
                canvas.drawRoundRect(this.br.left - f24, this.br.top - f24, this.br.right + f24, this.br.bottom + f24, f21, f21, this.fill);
                this.fill.setColor(-2996164);
                float f25 = f21 / 2.0f;
                canvas.drawRoundRect(this.br, f25, f25, this.fill);
                canvas.drawText(Lang.t(valueOf), this.br.centerX(), this.br.centerY() - ((this.badgeText.descent() + this.badgeText.ascent()) / 2.0f), this.badgeText);
            }
            postInvalidateDelayed(33L);
        }
    }

    static final class DonateBadge extends View {
        private final Paint body;
        private final long born;
        private final Paint edge;
        private final Paint heart;
        private final Path heartPath;
        private String line1;
        private String line2;
        private float press;
        private final Path pulse;
        private final RectF r;
        private final Paint ring;
        private final Path shape;
        private final Paint stripe;
        private final Paint sub;
        private final Paint title;
        private final Paint wave;

        void setLines(String str, String str2) {
            this.line1 = str.toUpperCase(Locale.ROOT);
            this.line2 = str2;
            requestLayout();
            invalidate();
        }

        DonateBadge(Context context, String str, String str2) {
            super(context);
            this.body = new Paint(1);
            Paint paint = new Paint(1);
            this.edge = paint;
            Paint paint2 = new Paint(1);
            this.wave = paint2;
            this.heart = new Paint(1);
            Paint paint3 = new Paint(1);
            this.title = paint3;
            Paint paint4 = new Paint(1);
            this.sub = paint4;
            Paint paint5 = new Paint(1);
            this.ring = paint5;
            this.stripe = new Paint(1);
            this.shape = new Path();
            this.pulse = new Path();
            this.heartPath = new Path();
            this.r = new RectF();
            this.born = SystemClock.uptimeMillis();
            this.line1 = str.toUpperCase(Locale.ROOT);
            this.line2 = str2;
            paint3.setTypeface(SettingsWidgets.COND);
            paint3.setTextSize(CopWidgets.dp(context, 15.5f));
            paint3.setLetterSpacing(0.14f);
            paint3.setColor(-795138);
            paint3.setShadowLayer(CopWidgets.dp(context, 3.0f), 0.0f, CopWidgets.dp(context, 1.0f), -872415232);
            paint4.setTypeface(SettingsWidgets.COND_REG);
            paint4.setTextSize(CopWidgets.dp(context, 11.0f));
            paint4.setLetterSpacing(0.05f);
            paint4.setColor(CopWidgets.AMBER_HI);
            paint.setStyle(Paint.Style.STROKE);
            paint2.setStyle(Paint.Style.STROKE);
            paint2.setStrokeJoin(Paint.Join.ROUND);
            paint2.setStrokeCap(Paint.Cap.ROUND);
            paint5.setStyle(Paint.Style.STROKE);
            setClickable(true);
            setFocusable(true);
        }

        @Override // android.view.View
        protected void onMeasure(int i, int i2) {
            float dp = CopWidgets.dp(getContext(), 1.0f);
            setMeasuredDimension(Math.round((54.0f * dp) + Math.max(this.title.measureText(this.line1), this.sub.measureText(this.line2)) + (20.0f * dp)), Math.round(dp * 44.0f));
        }

        @Override // android.view.View
        public boolean onTouchEvent(MotionEvent motionEvent) {
            if (motionEvent.getAction() == 0) {
                animatePress(1.0f);
            } else if (motionEvent.getAction() == 1 || motionEvent.getAction() == 3) {
                animatePress(0.0f);
            }
            return super.onTouchEvent(motionEvent);
        }

        private void animatePress(float f) {
            ValueAnimator ofFloat = ValueAnimator.ofFloat(this.press, f);
            ofFloat.setDuration(f > this.press ? 80L : 280L);
            ofFloat.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: ru.stalker.anomaly.CopWidgets$DonateBadge$$ExternalSyntheticLambda0
                @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                    CopWidgets.DonateBadge.this.m133lambda$animatePress$0$rustalkeranomalyCopWidgets$DonateBadge(valueAnimator);
                }
            });
            ofFloat.start();
        }

        /* renamed from: lambda$animatePress$0$ru-stalker-anomaly-CopWidgets$DonateBadge, reason: not valid java name */
        /* synthetic */ void m133lambda$animatePress$0$rustalkeranomalyCopWidgets$DonateBadge(ValueAnimator valueAnimator) {
            float floatValue = ((Float) valueAnimator.getAnimatedValue()).floatValue();
            this.press = floatValue;
            setScaleX(1.0f - (floatValue * 0.03f));
            setScaleY(1.0f - (this.press * 0.05f));
            invalidate();
        }

        @Override // android.view.View
        protected void onSizeChanged(int i, int i2, int i3, int i4) {
            float dp = CopWidgets.dp(getContext(), 1.0f);
            float f = i2;
            float f2 = 0.3f * f;
            float f3 = 2.0f * dp;
            this.r.set(f3, f3, i - f3, f - f3);
            this.shape.reset();
            this.shape.moveTo(this.r.left + f2, this.r.top);
            this.shape.lineTo(this.r.right, this.r.top);
            this.shape.lineTo(this.r.right, this.r.bottom - f2);
            this.shape.lineTo(this.r.right - f2, this.r.bottom);
            this.shape.lineTo(this.r.left, this.r.bottom);
            this.shape.lineTo(this.r.left, this.r.top + f2);
            this.shape.close();
            this.body.setShader(new LinearGradient(0.0f, this.r.top, 0.0f, this.r.bottom, new int[]{-5036518, -8514548, -12449786}, new float[]{0.0f, 0.5f, 1.0f}, Shader.TileMode.CLAMP));
            this.edge.setStrokeWidth(1.3f * dp);
            this.wave.setStrokeWidth(dp * 1.6f);
            this.stripe.setColor(369098752);
        }

        /* JADX WARN: Removed duplicated region for block: B:19:0x0168  */
        /* JADX WARN: Removed duplicated region for block: B:22:0x0171  */
        @Override // android.view.View
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        protected void onDraw(android.graphics.Canvas r26) {
            /*
                Method dump skipped, instructions count: 668
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: ru.stalker.anomaly.CopWidgets.DonateBadge.onDraw(android.graphics.Canvas):void");
        }
    }

    static final class ChannelBadge extends View {
        private final Paint body;
        private final long born;
        private final Paint edge;
        private final Drawable icon;
        private String line1;
        private String line2;
        private float press;
        private final RectF r;
        private final Path shape;
        private final Paint shine;
        private final Paint sub;
        private final Paint title;

        void setLines(String str, String str2) {
            this.line1 = str.toUpperCase(Locale.ROOT);
            this.line2 = str2;
            requestLayout();
            invalidate();
        }

        ChannelBadge(Context context, String str, String str2, Drawable drawable) {
            super(context);
            this.body = new Paint(1);
            Paint paint = new Paint(1);
            this.edge = paint;
            Paint paint2 = new Paint(1);
            this.title = paint2;
            Paint paint3 = new Paint(1);
            this.sub = paint3;
            this.shine = new Paint(1);
            this.shape = new Path();
            this.r = new RectF();
            this.born = SystemClock.uptimeMillis();
            this.line1 = str.toUpperCase(Locale.ROOT);
            this.line2 = str2;
            this.icon = drawable;
            paint2.setTypeface(SettingsWidgets.COND);
            paint2.setTextSize(CopWidgets.dp(context, 15.5f));
            paint2.setLetterSpacing(0.14f);
            paint2.setColor(-15985);
            paint2.setShadowLayer(CopWidgets.dp(context, 3.0f), 0.0f, CopWidgets.dp(context, 1.0f), -872415232);
            paint3.setTypeface(SettingsWidgets.COND_REG);
            paint3.setTextSize(CopWidgets.dp(context, 11.0f));
            paint3.setLetterSpacing(0.05f);
            paint3.setColor(-1325999873);
            paint.setStyle(Paint.Style.STROKE);
            setClickable(true);
            setFocusable(true);
        }

        @Override // android.view.View
        protected void onMeasure(int i, int i2) {
            float dp = CopWidgets.dp(getContext(), 1.0f);
            setMeasuredDimension(Math.round((52.0f * dp) + Math.max(this.title.measureText(this.line1), this.sub.measureText(this.line2)) + (20.0f * dp)), Math.round(dp * 44.0f));
        }

        @Override // android.view.View
        public boolean onTouchEvent(MotionEvent motionEvent) {
            if (motionEvent.getAction() == 0) {
                animatePress(1.0f);
            } else if (motionEvent.getAction() == 1 || motionEvent.getAction() == 3) {
                animatePress(0.0f);
            }
            return super.onTouchEvent(motionEvent);
        }

        private void animatePress(float f) {
            ValueAnimator ofFloat = ValueAnimator.ofFloat(this.press, f);
            ofFloat.setDuration(f > this.press ? 80L : 280L);
            ofFloat.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: ru.stalker.anomaly.CopWidgets$ChannelBadge$$ExternalSyntheticLambda0
                @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                    CopWidgets.ChannelBadge.this.m132lambda$animatePress$0$rustalkeranomalyCopWidgets$ChannelBadge(valueAnimator);
                }
            });
            ofFloat.start();
        }

        /* renamed from: lambda$animatePress$0$ru-stalker-anomaly-CopWidgets$ChannelBadge, reason: not valid java name */
        /* synthetic */ void m132lambda$animatePress$0$rustalkeranomalyCopWidgets$ChannelBadge(ValueAnimator valueAnimator) {
            float floatValue = ((Float) valueAnimator.getAnimatedValue()).floatValue();
            this.press = floatValue;
            setScaleX(1.0f - (floatValue * 0.03f));
            setScaleY(1.0f - (this.press * 0.05f));
            invalidate();
        }

        @Override // android.view.View
        protected void onSizeChanged(int i, int i2, int i3, int i4) {
            float dp = CopWidgets.dp(getContext(), 1.0f);
            float f = i2;
            float f2 = 0.3f * f;
            float f3 = 2.0f * dp;
            this.r.set(f3, f3, i - f3, f - f3);
            this.shape.reset();
            this.shape.moveTo(this.r.left + f2, this.r.top);
            this.shape.lineTo(this.r.right, this.r.top);
            this.shape.lineTo(this.r.right, this.r.bottom - f2);
            this.shape.lineTo(this.r.right - f2, this.r.bottom);
            this.shape.lineTo(this.r.left, this.r.bottom);
            this.shape.lineTo(this.r.left, this.r.top + f2);
            this.shape.close();
            this.body.setShader(new LinearGradient(0.0f, this.r.top, 0.0f, this.r.bottom, new int[]{-535682512, -536210918, -536541172}, new float[]{0.0f, 0.5f, 1.0f}, Shader.TileMode.CLAMP));
            this.edge.setStrokeWidth(dp * 1.3f);
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            CopWidgets.dp(getContext(), 1.0f);
            int width = getWidth();
            int height = getHeight();
            canvas.drawPath(this.shape, this.body);
            canvas.save();
            canvas.clipPath(this.shape);
            float uptimeMillis = ((((SystemClock.uptimeMillis() - this.born) / 1000.0f) + 1.7f) % 4.6f) / 1.2f;
            if (uptimeMillis < 1.0f) {
                float f = ((-width) * 0.3f) + (uptimeMillis * width * 1.6f);
                float f2 = height;
                this.shine.setShader(new LinearGradient(f - f2, 0.0f, f + f2, 0.0f, new int[]{2796526, 1076538350, 2796526}, (float[]) null, Shader.TileMode.CLAMP));
                canvas.drawRect(this.r, this.shine);
            }
            canvas.restore();
            this.edge.setColor(CopWidgets.mix(-13980690, -4200193, this.press));
            canvas.drawPath(this.shape, this.edge);
            if (this.icon != null) {
                float f3 = height;
                int round = Math.round(0.46f * f3);
                int round2 = Math.round((this.r.left + (f3 * 0.62f)) - (round / 2.0f));
                int round3 = Math.round((height - round) / 2.0f);
                this.icon.setBounds(round2, round3, round2 + round, round + round3);
                this.icon.draw(canvas);
            }
            float f4 = height;
            float f5 = this.r.left + (1.12f * f4);
            float f6 = f4 * 0.47f;
            canvas.drawText(Lang.t(this.line1), f5, f6, this.title);
            canvas.drawText(Lang.t(this.line2), f5, f6 + (this.sub.getTextSize() * 1.25f), this.sub);
            postInvalidateDelayed(33L);
        }
    }

    static int mix(int i, int i2, float f) {
        int i3 = (i >> 16) & 255;
        int i4 = (i >> 8) & 255;
        int i5 = i & 255;
        return (Math.round((i >>> 24) + (((i2 >>> 24) - r7) * f)) << 24) | (Math.round(i3 + ((((i2 >> 16) & 255) - i3) * f)) << 16) | (Math.round(i4 + ((((i2 >> 8) & 255) - i4) * f)) << 8) | Math.round(i5 + (((i2 & 255) - i5) * f));
    }

    static final class PdaCard extends LinearLayout {
        private final Paint bg;
        private final long born;
        final TextView clock;
        private final Paint corner;
        private final Paint frame;
        private final Paint led;
        final TextView place;
        private final LinearLayout rows;
        private final Paint scan;
        final TextView sub;
        final TextView tag;

        PdaCard(Context context) {
            super(context);
            Paint paint = new Paint(1);
            this.frame = paint;
            Paint paint2 = new Paint(1);
            this.corner = paint2;
            Paint paint3 = new Paint();
            this.bg = paint3;
            Paint paint4 = new Paint();
            this.scan = paint4;
            this.led = new Paint(1);
            this.born = SystemClock.uptimeMillis();
            setOrientation(1);
            setWillNotDraw(false);
            int round = Math.round(CopWidgets.dp(context, 14.0f));
            setPadding(round, Math.round(CopWidgets.dp(context, 10.0f)), round, Math.round(CopWidgets.dp(context, 12.0f)));
            LinearLayout linearLayout = new LinearLayout(context);
            linearLayout.setOrientation(0);
            linearLayout.setGravity(16);
            TextView label = label(context, "КПК · СВЯЗЬ С ЗОНОЙ", 10.5f, CopWidgets.TEAL);
            this.tag = label;
            label.setLetterSpacing(0.28f);
            label.setPadding(Math.round(CopWidgets.dp(context, 14.0f)), 0, 0, 0);
            linearLayout.addView(label, new LinearLayout.LayoutParams(0, -2, 1.0f));
            TextView label2 = label(context, "", 10.5f, CopWidgets.DIM);
            this.clock = label2;
            label2.setLetterSpacing(0.15f);
            linearLayout.addView(label2);
            addView(linearLayout);
            TextView label3 = label(context, "", 22.0f, CopWidgets.CREAM);
            this.place = label3;
            label3.setLetterSpacing(0.12f);
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
            layoutParams.topMargin = Math.round(CopWidgets.dp(context, 6.0f));
            addView(label3, layoutParams);
            TextView label4 = label(context, "", 11.5f, CopWidgets.DIM);
            this.sub = label4;
            label4.setTypeface(SettingsWidgets.COND_REG);
            label4.setLetterSpacing(0.04f);
            addView(label4);
            View view = new View(context);
            view.setBackgroundColor(1088981308);
            LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, Math.max(1, Math.round(CopWidgets.dp(context, 1.0f))));
            layoutParams2.topMargin = Math.round(CopWidgets.dp(context, 9.0f));
            layoutParams2.bottomMargin = Math.round(CopWidgets.dp(context, 6.0f));
            addView(view, layoutParams2);
            LinearLayout linearLayout2 = new LinearLayout(context);
            this.rows = linearLayout2;
            linearLayout2.setOrientation(1);
            addView(linearLayout2);
            paint.setStyle(Paint.Style.STROKE);
            paint.setStrokeWidth(CopWidgets.dp(context, 1.0f));
            paint.setColor(1441302844);
            paint2.setStyle(Paint.Style.STROKE);
            paint2.setStrokeWidth(CopWidgets.dp(context, 2.0f));
            paint2.setColor(CopWidgets.AMBER);
            paint3.setColor(CopWidgets.GLASS);
            paint4.setColor(218103807);
        }

        static TextView label(Context context, String str, float f, int i) {
            TextView textView = new TextView(context);
            textView.setText(str);
            textView.setTextSize(2, f);
            textView.setTextColor(i);
            textView.setTypeface(SettingsWidgets.COND);
            textView.setSingleLine(true);
            textView.setEllipsize(TextUtils.TruncateAt.END);
            return textView;
        }

        void setRows(String[][] strArr) {
            this.rows.removeAllViews();
            Context context = getContext();
            for (String[] strArr2 : strArr) {
                LinearLayout linearLayout = new LinearLayout(context);
                linearLayout.setOrientation(0);
                linearLayout.setGravity(16);
                TextView label = label(context, strArr2[0], 10.5f, CopWidgets.DIM);
                label.setLetterSpacing(0.2f);
                linearLayout.addView(label, new LinearLayout.LayoutParams(Math.round(CopWidgets.dp(context, 86.0f)), -2));
                linearLayout.addView(label(context, strArr2[1], 12.5f, strArr2.length > 2 ? (int) Long.parseLong(strArr2[2], 16) : CopWidgets.CREAM), new LinearLayout.LayoutParams(0, -2, 1.0f));
                LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
                layoutParams.topMargin = Math.round(CopWidgets.dp(context, 3.0f));
                this.rows.addView(linearLayout, layoutParams);
            }
        }

        @Override // android.widget.LinearLayout, android.view.View
        protected void onDraw(Canvas canvas) {
            int width = getWidth();
            int height = getHeight();
            float dp = CopWidgets.dp(getContext(), 1.0f);
            float f = width;
            float f2 = height;
            canvas.drawRect(0.0f, 0.0f, f, f2, this.bg);
            for (float f3 = 0.0f; f3 < f2; f3 += 3.0f * dp) {
                canvas.drawLine(0.0f, f3, f, f3, this.scan);
            }
            float f4 = dp / 2.0f;
            canvas.drawRect(f4, f4, f - f4, f2 - f4, this.frame);
            float f5 = dp * 14.0f;
            canvas.drawLine(0.0f, dp, f5, dp, this.corner);
            canvas.drawLine(dp, 0.0f, dp, f5, this.corner);
            float f6 = f2 - dp;
            canvas.drawLine(f - f5, f6, f, f6, this.corner);
            float f7 = f - dp;
            canvas.drawLine(f7, f2 - f5, f7, f2, this.corner);
            this.led.setColor((((((float) (SystemClock.uptimeMillis() - this.born)) / 1000.0f) % 1.6f) > 1.1f ? 1 : (((((float) (SystemClock.uptimeMillis() - this.born)) / 1000.0f) % 1.6f) == 1.1f ? 0 : -1)) < 0 ? -9633872 : -14788038);
            canvas.drawCircle(getPaddingLeft() + (4.0f * dp), getPaddingTop() + (7.5f * dp), dp * 3.2f, this.led);
            super.onDraw(canvas);
            postInvalidateDelayed(400L);
        }
    }
}
