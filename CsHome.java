package ru.stalker.anomaly;

import android.animation.ObjectAnimator;
import android.animation.ValueAnimator;
import android.app.Activity;
import android.app.Dialog;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffXfermode;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.SweepGradient;
import android.graphics.Typeface;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.os.SystemClock;
import android.text.SpannableStringBuilder;
import android.text.TextPaint;
import android.text.TextUtils;
import android.text.style.ForegroundColorSpan;
import android.text.style.RelativeSizeSpan;
import android.util.DisplayMetrics;
import android.util.Property;
import android.util.TypedValue;
import android.view.MotionEvent;
import android.view.View;
import android.view.Window;
import android.view.animation.DecelerateInterpolator;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import java.util.Locale;
import java.util.Objects;
import java.util.function.IntConsumer;
import ru.stalker.anomaly.CsHome;

/* loaded from: classes.dex */
final class CsHome {
    static final int ACC = 0xFFFFB74D;
    static final int ACC_GLOW = 0x00000000;
    static final int ACC_PRESS_TEXT = 0xFFFFD8A0;
    static final int ACC_TEXT = 0xFFFFB74D;
    static final int GLASS_BOTTOM = 0xF01C1D21;
    static final int GLASS_TOP = 0xF01C1D21;
    static final int ICE = 0xFFE6E1E5;
    static final int ICON_CONTROLS = 2;
    static final int ICON_GAMEPAD = 3;
    static final int ICON_LOG = 4;
    static final int ICON_PLAY = 0;
    static final int ICON_SETTINGS = 1;
    static final int LINE = 0xFF3A3B40;
    static final int MIST = 0xFFA9A4AE;
    static final int SKY = 0xFFFFB74D;
    static final int SKY_DEEP = 0xFFC68A2E;
    static final int SKY_HI = 0xFFFFD8A0;
    private static Bitmap btnBmp;
    private static Bitmap selBmp;
    static final Typeface COND = Typeface.create("sans-serif-condensed", 1);
    static final Typeface COND_REG = Typeface.create("sans-serif-condensed", 0);
    private static final Rect SRC = new Rect();
    private static final RectF DST = new RectF();

    interface Actions {
        void donate();

        void game(String str);

        void google();

        default void language(String str) {
        }

        void menu(int i);

        void mp();

        void news();

        void perm();

        void play();

        void shop();

        void site();

        void social();

        void update();

        void vk();
    }

    static int resBtn() {
        return ru.stalker.soc.R.drawable.anomaly__an_btn;
    }

    static int resLogo() {
        return ru.stalker.soc.R.drawable.anomaly__an_logo;
    }

    static int resSel() {
        return ru.stalker.soc.R.drawable.anomaly__an_sel;
    }

    private CsHome() {
    }

    static float dp(Context context, float f) {
        return TypedValue.applyDimension(1, f, context.getResources().getDisplayMetrics());
    }

    static final class BetaBadge extends View {
        private final Bitmap bmp;
        private final RectF dst;
        private final Paint paint;
        private final Paint shine;
        private final long t0;

        BetaBadge(Context context, int i) {
            super(context);
            this.paint = new Paint(3);
            Paint paint = new Paint(1);
            this.shine = paint;
            this.dst = new RectF();
            this.t0 = SystemClock.uptimeMillis();
            this.bmp = BitmapFactory.decodeResource(context.getResources(), i);
            paint.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.SRC_ATOP));
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            if (this.bmp == null) {
                return;
            }
            float r7 = (SystemClock.uptimeMillis() - this.t0) / 1000.0f;
            float sin = (((float) Math.sin(2.6f * r7)) * 0.5f) + 0.5f;
            float width = getWidth();
            float height = getHeight();
            float min = (Math.min(width / this.bmp.getWidth(), height / this.bmp.getHeight()) / 1.08f) * ((0.05f * sin) + 1.0f);
            float width2 = this.bmp.getWidth() * min;
            float height2 = this.bmp.getHeight() * min;
            float sin2 = ((float) Math.sin(1.3f * r7)) * height * 0.03f;
            this.dst.set((width - width2) / 2.0f, ((height - height2) / 2.0f) + sin2, (width + width2) / 2.0f, ((height2 + height) / 2.0f) + sin2);
            int saveLayer = canvas.saveLayer(0.0f, 0.0f, width, height, null);
            this.paint.setAlpha(Math.round((sin * 50.0f) + 205.0f));
            canvas.drawBitmap(this.bmp, (Rect) null, this.dst, this.paint);
            float uptimeMillis = (((SystemClock.uptimeMillis() - this.t0) / 1000.0f) % 3.4f) / 1.1f;
            if (uptimeMillis < 1.0f) {
                float f = (this.dst.left - (0.3f * width2)) + (1.6f * width2 * uptimeMillis);
                float f2 = width2 * 0.16f;
                this.shine.setShader(new LinearGradient(f - f2, 0.0f, f + f2, 0.0f, new int[]{16777215, -1593835521, 16777215}, (float[]) null, Shader.TileMode.CLAMP));
                canvas.drawRect(this.dst, this.shine);
            }
            canvas.restoreToCount(saveLayer);
            if (isShown()) {
                postInvalidateOnAnimation();
            }
        }

        @Override // android.view.View
        protected void onVisibilityChanged(View view, int i) {
            super.onVisibilityChanged(view, i);
            if (isShown()) {
                invalidate();
            }
        }
    }

    static final class Hud {
        TextView banner;
        TextView beta;
        TextView clock;
        CommunityCard community;
        GameCard cop;
        TextView donate;
        TextView give;
        GoogleChip google;
        TextView info;
        LangToggle lang;
        final TextView[] menu = new TextView[4];
        TextView mp;
        TextView news;
        TextView perm;
        TextView permButton;
        TextView place;
        TextView play;
        TextView shop;
        TextView site;
        GameCard soc;
        TextView status;
        TextView sub;
        Summary summary;
        TextView tag;
        TextView tagline;
        TextView tg;
        GlowButton update;
        TextView version;

        Hud() {
        }

        void setRows(String[][] strArr) {
            this.summary.setRows(strArr);
        }
    }

    static void glass(Canvas canvas, RectF rectF, float f, float f2, Paint paint) {
        float rad = f * Theme.RADIUS_DIALOG;
        paint.setShader(null);
        paint.setStyle(Paint.Style.FILL);
        paint.setColor(Theme.SURFACE_HIGH);
        canvas.drawRoundRect(rectF, rad, rad, paint);
        paint.setStyle(Paint.Style.STROKE);
        paint.setStrokeWidth(f);
        paint.setColor(Theme.OUTLINE);
        float h = f / 2.0f;
        canvas.drawRoundRect(rectF.left + h, rectF.top + h, rectF.right - h, rectF.bottom - h, rad, rad, paint);
        paint.setStyle(Paint.Style.FILL);
    }

    static int mix(int i, int i2, float f) {
        float max = Math.max(0.0f, Math.min(1.0f, f));
        int i3 = i >>> 24;
        int i4 = (i >> 16) & 255;
        int i5 = (i >> 8) & 255;
        return Math.round((i & 255) + (((i2 & 255) - (i & 255)) * max)) | (Math.round(i3 + (((i2 >>> 24) - i3) * max)) << 24) | (Math.round(i4 + ((((i2 >> 16) & 255) - i4) * max)) << 16) | (Math.round(i5 + ((((i2 >> 8) & 255) - i5) * max)) << 8);
    }

    static GlowButton socialButton(Context context, String str, Drawable drawable) {
        GlowButton glowButton = new GlowButton(context, str);
        glowButton.setTextSize(2, 12.0f);
        glowButton.setLetterSpacing(0.02f);
        glowButton.setStyle(1);
        if (drawable != null) {
            int round = Math.round(dp(context, 15.0f));
            drawable.setBounds(0, 0, round, round);
            glowButton.setCompoundDrawables(drawable, null, null, null);
            glowButton.setCompoundDrawablePadding(Math.round(dp(context, 6.0f)));
            glowButton.setPadding(Math.round(dp(context, 10.0f)), 0, Math.round(dp(context, 8.0f)), 0);
        }
        return glowButton;
    }

    static final class VkIcon extends Drawable {
        private final Paint bg;
        private final Paint fg;

        @Override // android.graphics.drawable.Drawable
        public int getOpacity() {
            return -3;
        }

        VkIcon() {
            Paint paint = new Paint(1);
            this.bg = paint;
            Paint paint2 = new Paint(1);
            this.fg = paint2;
            paint.setColor(-36096);
            paint2.setColor(-1);
            paint2.setTypeface(Typeface.create(Typeface.SANS_SERIF, 1));
            paint2.setTextAlign(Paint.Align.CENTER);
        }

        @Override // android.graphics.drawable.Drawable
        public void draw(Canvas canvas) {
            Rect bounds = getBounds();
            float width = bounds.width();
            float height = bounds.height();
            canvas.drawRoundRect(new RectF(bounds), width * 0.28f, 0.28f * height, this.bg);
            this.fg.setTextSize(height * 0.5f);
            this.fg.setLetterSpacing(-0.06f);
            Paint.FontMetrics fontMetrics = this.fg.getFontMetrics();
            canvas.drawText("VK", bounds.exactCenterX(), bounds.exactCenterY() - ((fontMetrics.ascent + fontMetrics.descent) / 2.0f), this.fg);
        }

        @Override // android.graphics.drawable.Drawable
        public void setAlpha(int i) {
            this.bg.setAlpha(i);
            this.fg.setAlpha(i);
        }

        @Override // android.graphics.drawable.Drawable
        public void setColorFilter(ColorFilter colorFilter) {
            this.fg.setColorFilter(colorFilter);
        }
    }

    static TextView label(Context context, String str, float f, int i, Typeface typeface, float f2) {
        TextView textView = new TextView(context);
        textView.setText(str);
        textView.setTextSize(2, f);
        textView.setTextColor(i);
        textView.setTypeface(typeface);
        textView.setLetterSpacing(f2);
        textView.setIncludeFontPadding(false);
        textView.setShadowLayer(dp(context, 3.0f), 0.0f, dp(context, 1.0f), -436207616);
        return textView;
    }

    static void put(FrameLayout frameLayout, View view, float f, float f2, float f3, float f4) {
        Context context = frameLayout.getContext();
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(f3 < 0.0f ? -2 : Math.round(dp(context, f3)), f4 >= 0.0f ? Math.round(dp(context, f4)) : -2, 8388659);
        layoutParams.leftMargin = Math.round(dp(context, f));
        layoutParams.topMargin = Math.round(dp(context, f2));
        frameLayout.addView(view, layoutParams);
    }

    static final class Rule extends View {
        private final long born;
        private final Paint p;

        Rule(Context context) {
            super(context);
            this.p = new Paint(1);
            this.born = SystemClock.uptimeMillis();
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float dp = CsHome.dp(getContext(), 1.0f);
            float width = getWidth();
            float height = getHeight() - dp;
            this.p.setColor(CsHome.LINE);
            float f = 0.5f * dp;
            canvas.drawRect(0.0f, height - f, width, height + f, this.p);
            for (float f2 = 0.0f; f2 <= width; f2 += 16.0f * dp) {
                canvas.drawRect(f2, height - (3.0f * dp), f2 + dp, height, this.p);
            }
            float f3 = 80.0f * dp;
            float uptimeMillis = ((((SystemClock.uptimeMillis() - this.born) % 6000) / 6000.0f) * (width + f3)) - f3;
            float f4 = uptimeMillis + f3;
            this.p.setShader(new LinearGradient(uptimeMillis, 0.0f, f4, 0.0f, new int[]{15636303, -855916401, 15636303}, (float[]) null, Shader.TileMode.CLAMP));
            canvas.drawRect(Math.max(0.0f, uptimeMillis), height - dp, Math.min(width, f4), height + dp, this.p);
            this.p.setShader(null);
            postInvalidateOnAnimation();
        }
    }

    static final class Signal extends View {
        private final long born;
        private final Paint p;

        Signal(Context context) {
            super(context);
            this.p = new Paint(1);
            this.born = SystemClock.uptimeMillis();
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float dp = CsHome.dp(getContext(), 1.0f);
            float width = getWidth();
            float height = getHeight();
            int uptimeMillis = ((int) (((SystemClock.uptimeMillis() - this.born) / 1400) % 2)) + 3;
            float f = dp * 3.0f;
            float f2 = (width - (4.0f * f)) / 5.0f;
            int i = 0;
            while (i < 5) {
                float f3 = i;
                float f4 = ((0.175f * f3) + 0.3f) * height;
                float f5 = f3 * (f2 + f);
                this.p.setColor(i < uptimeMillis ? CsHome.SKY_HI : 1082285375);
                canvas.drawRect(f5, height - f4, f5 + f2, height, this.p);
                i++;
            }
            postInvalidateDelayed(700L);
        }
    }

    static final class DockButton extends TextView {
        private final long born;
        private final Path icon;
        private final Paint ip;
        private final int kind;
        private final Paint p;
        private float press;
        private final boolean primary;
        private final RectF r;

        DockButton(Context context, String str, int i, boolean z) {
            super(context);
            this.p = new Paint(1);
            Paint paint = new Paint(1);
            this.ip = paint;
            this.r = new RectF();
            this.icon = new Path();
            this.born = SystemClock.uptimeMillis();
            this.kind = i;
            this.primary = z;
            setText(str);
            setAllCaps(true);
            setTypeface(CsHome.COND);
            setIncludeFontPadding(false);
            setClickable(true);
            setFocusable(true);
            setSingleLine(true);
            setEllipsize(TextUtils.TruncateAt.END);
            if (z) {
                setTextSize(2, 22.0f);
                setLetterSpacing(0.3f);
                setTextColor(-264961);
                setGravity(17);
                setPadding(Math.round(CsHome.dp(context, 46.0f)), 0, Math.round(CsHome.dp(context, 12.0f)), 0);
                setShadowLayer(CsHome.dp(context, 6.0f), 0.0f, CsHome.dp(context, 1.0f), -1438835195);
            } else {
                setTextSize(2, 11.0f);
                setLetterSpacing(0.16f);
                setTextColor(CsHome.ICE);
                setGravity(81);
                setPadding(Math.round(CsHome.dp(context, 4.0f)), 0, Math.round(CsHome.dp(context, 4.0f)), Math.round(CsHome.dp(context, 12.0f)));
                setShadowLayer(CsHome.dp(context, 3.0f), 0.0f, CsHome.dp(context, 1.0f), -436207616);
            }
            paint.setStyle(Paint.Style.STROKE);
            paint.setStrokeCap(Paint.Cap.ROUND);
            paint.setStrokeJoin(Paint.Join.ROUND);
            setLayerType(2, null);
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
            ofFloat.setDuration(f > this.press ? 80L : 280L);
            ofFloat.setInterpolator(new DecelerateInterpolator());
            ofFloat.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: ru.stalker.anomaly.CsHome$DockButton$$ExternalSyntheticLambda0
                @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                    CsHome.DockButton.this.m139lambda$animatePress$0$rustalkeranomalyCsHome$DockButton(valueAnimator);
                }
            });
            ofFloat.start();
        }

        /* renamed from: lambda$animatePress$0$ru-stalker-anomaly-CsHome$DockButton, reason: not valid java name */
        /* synthetic */ void m139lambda$animatePress$0$rustalkeranomalyCsHome$DockButton(ValueAnimator valueAnimator) {
            float floatValue = ((Float) valueAnimator.getAnimatedValue()).floatValue();
            this.press = floatValue;
            setScaleX(1.0f - (floatValue * 0.03f));
            setScaleY(1.0f - (this.press * 0.03f));
            invalidate();
        }

        @Override // android.view.View
        protected void onSizeChanged(int i, int i2, int i3, int i4) {
            float f;
            float f2;
            float f3;
            float dp = CsHome.dp(getContext(), 1.0f);
            float f4 = i;
            float f5 = i2;
            this.r.set(dp, dp, f4 - dp, f5 - dp);
            this.icon.reset();
            if (this.primary) {
                float f6 = 0.34f * f5;
                f = f5 / 2.0f;
                f3 = f6;
                f2 = 30.0f * dp;
            } else {
                float f7 = 0.3f * f5;
                f = f5 * 0.4f;
                f2 = f4 / 2.0f;
                f3 = f7;
            }
            buildIcon(this.icon, this.kind, f2, f, f3, dp);
        }

        @Override // android.widget.TextView, android.view.View
        protected void onDraw(Canvas canvas) {
            float dp = CsHome.dp(getContext(), 1.0f);
            float uptimeMillis = (SystemClock.uptimeMillis() - this.born) / 1000.0f;
            if (this.primary) {
                float sin = (((float) Math.sin(uptimeMillis * 2.0d)) * 0.5f) + 0.5f;
                if (isEnabled()) {
                    this.p.setStyle(Paint.Style.STROKE);
                    this.p.setStrokeWidth(5.0f * dp);
                    this.p.setColor(-1140913);
                    this.p.setAlpha(Math.round((sin * 55.0f) + 35.0f));
                    canvas.drawRect(this.r, this.p);
                    this.p.setStyle(Paint.Style.FILL);
                }
                this.p.setShader(new LinearGradient(0.0f, this.r.top, 0.0f, this.r.bottom, new int[]{CsHome.mix(-613021, -211302, this.press), -2983889, CsHome.SKY_DEEP}, new float[]{0.0f, 0.5f, 1.0f}, Shader.TileMode.CLAMP));
                canvas.drawRect(this.r, this.p);
                this.p.setShader(null);
                this.p.setColor(872415231);
                canvas.drawRect(this.r.left, this.r.top, this.r.right, this.r.top + (this.r.height() * 0.45f), this.p);
                float f = (uptimeMillis % 4.6f) / 1.2f;
                if (f < 1.0f && isEnabled()) {
                    float height = (this.r.left - this.r.height()) + (f * (this.r.width() + (this.r.height() * 2.0f)));
                    this.p.setShader(new LinearGradient(height - this.r.height(), 0.0f, height + this.r.height(), 0.0f, new int[]{16777215, 1442840575, 16777215}, (float[]) null, Shader.TileMode.CLAMP));
                    canvas.drawRect(this.r, this.p);
                    this.p.setShader(null);
                }
                this.p.setStyle(Paint.Style.STROKE);
                this.p.setStrokeWidth(dp);
                this.p.setColor(-856433153);
                canvas.drawRect(this.r, this.p);
                this.p.setStrokeWidth(2.0f * dp);
                this.p.setColor(-1);
                float f2 = dp * 10.0f;
                canvas.drawLine(this.r.left, this.r.top, this.r.left + f2, this.r.top, this.p);
                canvas.drawLine(this.r.left, this.r.top, this.r.left, this.r.top + f2, this.p);
                canvas.drawLine(this.r.right, this.r.bottom, this.r.right - f2, this.r.bottom, this.p);
                canvas.drawLine(this.r.right, this.r.bottom, this.r.right, this.r.bottom - f2, this.p);
                this.p.setStyle(Paint.Style.FILL);
                this.ip.setStyle(Paint.Style.FILL);
                this.ip.setColor(-264961);
                canvas.drawPath(this.icon, this.ip);
                this.ip.setStyle(Paint.Style.STROKE);
            } else {
                CsHome.glass(canvas, this.r, dp, this.press, this.p);
                this.ip.setStrokeWidth(dp * 1.8f);
                this.ip.setColor(CsHome.mix(CsHome.SKY_HI, -1, this.press));
                canvas.drawPath(this.icon, this.ip);
            }
            super.onDraw(canvas);
            if (this.primary && isEnabled()) {
                postInvalidateOnAnimation();
            }
        }

        static void buildIcon(Path path, int i, float f, float f2, float f3, float f4) {
            if (i == 0) {
                float f5 = f - (0.42f * f3);
                float f6 = 0.55f * f3;
                path.moveTo(f5, f2 - f6);
                path.lineTo(f + (0.58f * f3), f2);
                path.lineTo(f5, f2 + f6);
                path.close();
                return;
            }
            int i2 = 0;
            if (i == 1) {
                float f7 = f3 * 0.52f;
                float f8 = 0.38f * f3;
                while (i2 < 16) {
                    double d = ((i2 * 6.283185307179586d) / 16.0d) - 0.09817477042468103d;
                    double d2 = 0.19634954084936207d + d;
                    float f9 = i2 % 2 == 0 ? f7 : f8;
                    float cos = (((float) Math.cos(d)) * f9) + f;
                    float sin = (((float) Math.sin(d)) * f9) + f2;
                    float cos2 = (((float) Math.cos(d2)) * f9) + f;
                    float sin2 = (((float) Math.sin(d2)) * f9) + f2;
                    if (i2 == 0) {
                        path.moveTo(cos, sin);
                    } else {
                        path.lineTo(cos, sin);
                    }
                    path.lineTo(cos2, sin2);
                    i2++;
                }
                path.close();
                path.addCircle(f, f2, f3 * 0.16f, Path.Direction.CW);
                return;
            }
            if (i == 2) {
                float f10 = 0.72f * f3;
                float f11 = f3 * 0.4f;
                RectF rectF = new RectF(f - f10, f2 - f11, f10 + f, f2 + f11);
                float f12 = 0.12f * f3;
                path.addRoundRect(rectF, f12, f12, Path.Direction.CW);
                path.addCircle(f - (0.36f * f3), f2, 0.2f * f3, Path.Direction.CW);
                float f13 = 0.07f * f3;
                path.addCircle(f + (f3 * 0.28f), f2 - (f3 * 0.1f), f13, Path.Direction.CW);
                path.addCircle((f3 * 0.46f) + f, f2 + f12, f13, Path.Direction.CW);
                return;
            }
            if (i == 3) {
                float f14 = 0.55f * f3;
                float f15 = f - f14;
                float f16 = f2 - (0.3f * f3);
                path.moveTo(f15, f16);
                path.lineTo(f14 + f, f16);
                float f17 = 0.78f * f3;
                float f18 = 0.8f * f3;
                float f19 = f3 * 0.05f;
                float f20 = f2 + f19;
                path.quadTo(f + f17, f16, f + f18, f20);
                float f21 = 0.86f * f3;
                float f22 = f + f21;
                float f23 = 0.32f * f3;
                float f24 = f2 + f23;
                path.lineTo(f22, f24);
                float f25 = f2 + (0.5f * f3);
                float f26 = 0.68f * f3;
                float f27 = 0.46f * f3;
                float f28 = f2 + f27;
                path.quadTo(f22, f25, f + f26, f28);
                float f29 = f3 * 0.4f;
                float f30 = (0.2f * f3) + f2;
                path.lineTo(f + f29, f30);
                float f31 = f - f29;
                path.lineTo(f31, f30);
                path.lineTo(f - f26, f28);
                float f32 = f - f21;
                path.quadTo(f32, f25, f32, f24);
                path.lineTo(f - f18, f20);
                path.quadTo(f - f17, f16, f15, f16);
                path.close();
                float f33 = f2 - (0.04f * f3);
                path.moveTo(f - (f3 * 0.52f), f33);
                path.lineTo(f - (f3 * 0.28f), f33);
                path.moveTo(f31, f2 - (f3 * 0.16f));
                path.lineTo(f31, (0.08f * f3) + f2);
                path.addCircle(f + f23, f2 - (f3 * 0.1f), f19, Path.Direction.CW);
                path.addCircle(f + f27, (0.03f * f3) + f2, f19, Path.Direction.CW);
                return;
            }
            float f34 = 0.42f * f3;
            float f35 = 0.56f * f3;
            path.addRect(new RectF(f - f34, f2 - f35, f34 + f, f35 + f2), Path.Direction.CW);
            while (i2 < 4) {
                float f36 = (f2 - (f3 * 0.3f)) + (i2 * f3 * 0.2f);
                float f37 = 0.24f * f3;
                path.moveTo(f - f37, f36);
                if (i2 == 3) {
                    f37 = 0.06f * f3;
                }
                path.lineTo(f37 + f, f36);
                i2++;
            }
        }
    }

    static final class Summary extends LinearLayout {
        final LinearLayout links;
        private final Paint p;
        private final RectF r;
        private final LinearLayout rows;

        Summary(Context context) {
            super(context);
            this.p = new Paint(1);
            this.r = new RectF();
            setOrientation(1);
            setWillNotDraw(false);
            int round = Math.round(CsHome.dp(context, 14.0f));
            setPadding(round, Math.round(CsHome.dp(context, 12.0f)), round, Math.round(CsHome.dp(context, 10.0f)));
            addView(CsHome.label(context, "СВОДКА", 10.5f, CsHome.SKY_HI, CsHome.COND, 0.38f));
            LinearLayout linearLayout = new LinearLayout(context);
            this.rows = linearLayout;
            linearLayout.setOrientation(1);
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
            layoutParams.topMargin = Math.round(CsHome.dp(context, 8.0f));
            addView(linearLayout, layoutParams);
            LinearLayout linearLayout2 = new LinearLayout(context);
            this.links = linearLayout2;
            linearLayout2.setOrientation(0);
            LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, Math.round(CsHome.dp(context, 26.0f)));
            layoutParams2.topMargin = Math.round(CsHome.dp(context, 8.0f));
            addView(linearLayout2, layoutParams2);
        }

        TextView link(String str, final Runnable runnable) {
            TextView label = CsHome.label(getContext(), str, 11.5f, CsHome.SKY_HI, CsHome.COND, 0.12f);
            label.setGravity(16);
            label.setAllCaps(true);
            label.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.CsHome$Summary$$ExternalSyntheticLambda0
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    runnable.run();
                }
            });
            this.links.addView(label, new LinearLayout.LayoutParams(0, -1, 1.0f));
            return label;
        }

        void setRows(String[][] strArr) {
            Context context = getContext();
            this.rows.removeAllViews();
            for (String[] strArr2 : strArr) {
                LinearLayout linearLayout = new LinearLayout(context);
                linearLayout.setOrientation(0);
                linearLayout.setGravity(16);
                linearLayout.addView(CsHome.label(context, strArr2[0], 9.5f, CsHome.MIST, CsHome.COND, 0.22f), new LinearLayout.LayoutParams(Math.round(CsHome.dp(context, 76.0f)), -2));
                TextView label = CsHome.label(context, strArr2[1], 12.0f, strArr2.length > 2 ? (int) Long.parseLong(strArr2[2], 16) : CsHome.ICE, CsHome.COND, 0.02f);
                label.setSingleLine(true);
                label.setEllipsize(TextUtils.TruncateAt.END);
                linearLayout.addView(label, new LinearLayout.LayoutParams(0, -2, 1.0f));
                this.rows.addView(linearLayout, new LinearLayout.LayoutParams(-1, Math.round(CsHome.dp(context, 21.0f))));
            }
        }

        @Override // android.widget.LinearLayout, android.view.View
        protected void onDraw(Canvas canvas) {
            float dp = CsHome.dp(getContext(), 1.0f);
            this.r.set(0.0f, 0.0f, getWidth(), getHeight());
            CsHome.glass(canvas, this.r, dp, 0.0f, this.p);
            float top = this.links.getTop() - CsHome.dp(getContext(), 4.0f);
            this.p.setColor(CsHome.LINE);
            canvas.drawRect(CsHome.dp(getContext(), 14.0f), top, getWidth() - CsHome.dp(getContext(), 14.0f), top + dp, this.p);
            super.onDraw(canvas);
        }
    }

    static Bitmap bmp(Context context, int i) {
        BitmapFactory.Options options = new BitmapFactory.Options();
        options.inScaled = false;
        return BitmapFactory.decodeResource(context.getResources(), i, options);
    }

    static Bitmap btn(Context context) {
        if (btnBmp == null) {
            btnBmp = bmp(context, resBtn());
        }
        return btnBmp;
    }

    static Bitmap sel(Context context) {
        if (selBmp == null) {
            selBmp = bmp(context, resSel());
        }
        return selBmp;
    }

    /** Кнопка: 0 = заливка акцентом, 1 = тональная, 2 = текстовая с рамкой. */
    static final class GlowButton extends TextView {
        private final Paint p;
        private final RectF r;
        private float press;
        private int style;

        GlowButton(Context context, String str) {
            super(context);
            this.p = new Paint(1);
            this.r = new RectF();
            setText(str);
            setTypeface(Theme.MEDIUM);
            setTextSize(2, 14.0f);
            setLetterSpacing(0.01f);
            setGravity(17);
            setIncludeFontPadding(false);
            setMaxLines(1);
            setAllCaps(false);
            setClickable(true);
            setFocusable(true);
            setStyle(1);
        }

        void setStyle(int i) {
            this.style = i;
            setTextColor(i == 0 ? Theme.ON_PRIMARY : i == 2 ? Theme.PRIMARY : Theme.ON_SURFACE);
            invalidate();
        }

        @Override // android.widget.TextView, android.view.View
        public boolean onTouchEvent(MotionEvent motionEvent) {
            if (isEnabled()) {
                int a = motionEvent.getAction();
                if (a == 0) {
                    animatePress(1.0f);
                } else if (a == 1 || a == 3) {
                    animatePress(0.0f);
                }
            }
            return super.onTouchEvent(motionEvent);
        }

        private void animatePress(float f) {
            ValueAnimator va = ValueAnimator.ofFloat(this.press, f);
            va.setDuration(f > this.press ? 80L : 220L);
            va.setInterpolator(new DecelerateInterpolator());
            va.addUpdateListener(v -> {
                this.press = ((Float) v.getAnimatedValue()).floatValue();
                invalidate();
            });
            va.start();
        }

        @Override // android.widget.TextView, android.view.View
        protected void onDraw(Canvas canvas) {
            float dp = CsHome.dp(getContext(), 1.0f);
            float w = getWidth();
            float h = getHeight();
            float rad = h / 2.0f;
            boolean on = isEnabled();
            this.p.setStyle(Paint.Style.FILL);
            if (this.style == 0 || this.style == 1) {
                int fill = this.style == 0 ? Theme.PRIMARY : Theme.SURFACE_HIGH;
                this.p.setColor(on ? fill : CsHome.mix(fill, Theme.BG, 0.62f));
                this.r.set(0.0f, 0.0f, w, h);
                canvas.drawRoundRect(this.r, rad, rad, this.p);
            } else {
                this.p.setStyle(Paint.Style.STROKE);
                this.p.setStrokeWidth(dp);
                this.p.setColor(Theme.OUTLINE);
                this.r.set(dp / 2.0f, dp / 2.0f, w - (dp / 2.0f), h - (dp / 2.0f));
                canvas.drawRoundRect(this.r, rad, rad, this.p);
                this.p.setStyle(Paint.Style.FILL);
            }
            if (this.press > 0.0f) {
                int base = this.style == 0 ? 0 : 255;
                this.p.setColor(android.graphics.Color.argb(Math.round(this.press * 40.0f), base, base, base));
                this.r.set(0.0f, 0.0f, w, h);
                canvas.drawRoundRect(this.r, rad, rad, this.p);
            }
            super.onDraw(canvas);
        }
    }
    static void slice3(Canvas canvas, Bitmap bitmap, float f, float f2, Paint paint) {
        int width = bitmap.getWidth();
        int height = bitmap.getHeight();
        int round = Math.round(width * 0.09f);
        float min = Math.min(f / 2.0f, (round * f2) / height);
        Rect rect = SRC;
        rect.set(0, 0, round, height);
        RectF rectF = DST;
        rectF.set(0.0f, 0.0f, min, f2);
        canvas.drawBitmap(bitmap, rect, rectF, paint);
        int i = width - round;
        rect.set(round, 0, i, height);
        float f3 = f - min;
        rectF.set(min, 0.0f, f3, f2);
        canvas.drawBitmap(bitmap, rect, rectF, paint);
        rect.set(i, 0, width, height);
        rectF.set(f3, 0.0f, f, f2);
        canvas.drawBitmap(bitmap, rect, rectF, paint);
    }

    static final class GameCard extends View {
        private final Bitmap art;
        private final Path clip;
        private String note;
        private final Paint p;
        private float press;
        private final RectF r;
        private final TextPaint sp;
        private final String title;
        private final TextPaint tp;

        GameCard(Context context, int i, String str, String str2) {
            super(context);
            this.p = new Paint(3);
            this.tp = new TextPaint(1);
            this.sp = new TextPaint(1);
            this.r = new RectF();
            this.clip = new Path();
            this.art = CsHome.bmp(context, i);
            this.title = str;
            this.note = str2;
            setClickable(true);
            setFocusable(true);
            DisplayMetrics dm = context.getResources().getDisplayMetrics();
            this.tp.setTypeface(Theme.MEDIUM);
            this.tp.setColor(Theme.ON_SURFACE);
            this.tp.setTextSize(TypedValue.applyDimension(2, 14.0f, dm));
            this.sp.setTypeface(Theme.MEDIUM);
            this.sp.setColor(Theme.PRIMARY);
            this.sp.setTextSize(TypedValue.applyDimension(2, 12.0f, dm));
        }

        void setNote(String str) {
            this.note = str;
            invalidate();
        }

        @Override // android.view.View
        public boolean onTouchEvent(MotionEvent motionEvent) {
            int a = motionEvent.getAction();
            if (a == 0) {
                animatePress(1.0f);
            } else if (a == 1 || a == 3) {
                animatePress(0.0f);
            }
            return super.onTouchEvent(motionEvent);
        }

        private void animatePress(float f) {
            ValueAnimator va = ValueAnimator.ofFloat(this.press, f);
            va.setDuration(f > this.press ? 80L : 220L);
            va.setInterpolator(new DecelerateInterpolator());
            va.addUpdateListener(v -> {
                this.press = ((Float) v.getAnimatedValue()).floatValue();
                invalidate();
            });
            va.start();
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float dp = CsHome.dp(getContext(), 1.0f);
            float w = getWidth();
            float h = getHeight();
            float rad = Theme.RADIUS_CARD * dp;
            this.r.set(0.0f, 0.0f, w, h);
            this.clip.reset();
            this.clip.addRoundRect(this.r, rad, rad, Path.Direction.CW);
            canvas.save();
            canvas.clipPath(this.clip);
            float k = Math.max(w / this.art.getWidth(), h / this.art.getHeight());
            float hw = (this.art.getWidth() * k) / 2.0f;
            float hh = (this.art.getHeight() * k) / 2.0f;
            canvas.drawBitmap(this.art, (Rect) null, new RectF(this.r.centerX() - hw, this.r.centerY() - hh, this.r.centerX() + hw, this.r.centerY() + hh), this.p);
            this.p.setShader(new LinearGradient(0.0f, h * 0.30f, 0.0f, h, 0x00121316, 0xE6121316, Shader.TileMode.CLAMP));
            canvas.drawRect(this.r, this.p);
            this.p.setShader(null);
            if (this.press > 0.0f) {
                this.p.setColor(android.graphics.Color.argb(Math.round(this.press * 36.0f), 255, 255, 255));
                canvas.drawRect(this.r, this.p);
            }
            canvas.restore();
            this.p.setStyle(Paint.Style.STROKE);
            this.p.setStrokeWidth(dp);
            this.p.setColor(Theme.OUTLINE);
            canvas.drawRoundRect(dp / 2.0f, dp / 2.0f, w - (dp / 2.0f), h - (dp / 2.0f), rad, rad, this.p);
            this.p.setStyle(Paint.Style.FILL);
            float pad = 12.0f * dp;
            String t = Lang.t(this.title);
            float size = this.tp.getTextSize();
            float avail = w - (2.0f * pad);
            float m = this.tp.measureText(t);
            if (m > avail) {
                this.tp.setTextSize((avail * size) / m);
            }
            canvas.drawText(t, pad, (h - pad) - this.sp.getTextSize() - (4.0f * dp), this.tp);
            this.tp.setTextSize(size);
            canvas.drawText(Lang.t(this.note), pad, h - pad, this.sp);
        }
    }
    static final class CommunityCard extends View {
        private int badge;
        private final TextPaint big;
        private final TextPaint num;
        private int online;
        private final Paint p;
        private float press;
        private String right;
        private final TextPaint small;
        private String sub;

        CommunityCard(Context context) {
            super(context);
            this.p = new Paint(1);
            this.big = new TextPaint(1);
            this.small = new TextPaint(1);
            this.num = new TextPaint(1);
            this.online = -1;
            this.sub = "СООБЩЕСТВО · КЛАНЫ · РЕЙТИНГ · ПОДАРКИ";
            this.right = "ОТКРЫТЬ";
            setClickable(true);
            setFocusable(true);
            DisplayMetrics dm = context.getResources().getDisplayMetrics();
            this.big.setTypeface(Theme.MEDIUM);
            this.big.setColor(Theme.ON_SURFACE);
            this.big.setTextSize(TypedValue.applyDimension(2, 16.0f, dm));
            this.small.setTypeface(Theme.REGULAR);
            this.small.setColor(Theme.ON_SURFACE_VAR);
            this.small.setTextSize(TypedValue.applyDimension(2, 12.0f, dm));
            this.num.setTypeface(Theme.MEDIUM);
            this.num.setColor(Theme.ON_SURFACE);
            this.num.setTextSize(TypedValue.applyDimension(2, 18.0f, dm));
        }

        void setOnline(int i) {
            this.online = i;
            invalidate();
        }

        void setBadge(int i) {
            this.badge = i;
            invalidate();
        }

        void setLines(String str, String str2) {
            this.sub = str;
            this.right = str2;
            invalidate();
        }

        @Override // android.view.View
        public boolean onTouchEvent(MotionEvent motionEvent) {
            int a = motionEvent.getAction();
            if (a == 0) {
                animatePress(1.0f);
            } else if (a == 1 || a == 3) {
                animatePress(0.0f);
            }
            return super.onTouchEvent(motionEvent);
        }

        private void animatePress(float f) {
            ValueAnimator va = ValueAnimator.ofFloat(this.press, f);
            va.setDuration(f > this.press ? 80L : 220L);
            va.setInterpolator(new DecelerateInterpolator());
            va.addUpdateListener(v -> {
                this.press = ((Float) v.getAnimatedValue()).floatValue();
                invalidate();
            });
            va.start();
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float dp = CsHome.dp(getContext(), 1.0f);
            float w = getWidth();
            float h = getHeight();
            float rad = Theme.RADIUS_CARD * dp;
            float cy = h / 2.0f;
            this.p.setStyle(Paint.Style.FILL);
            this.p.setColor(Theme.SURFACE_HIGH);
            canvas.drawRoundRect(0.0f, 0.0f, w, h, rad, rad, this.p);
            if (this.press > 0.0f) {
                this.p.setColor(android.graphics.Color.argb(Math.round(this.press * 30.0f), 255, 255, 255));
                canvas.drawRoundRect(0.0f, 0.0f, w, h, rad, rad, this.p);
            }
            // иконка «люди» в круге
            float ir = 20.0f * dp;
            float ix = 16.0f * dp + ir;
            this.p.setColor(Theme.PRIMARY_CONTAINER);
            canvas.drawCircle(ix, cy, ir, this.p);
            this.p.setColor(Theme.PRIMARY);
            canvas.drawCircle(ix, cy - (4.0f * dp), 5.0f * dp, this.p);
            canvas.drawRoundRect(ix - (9.0f * dp), cy + (3.0f * dp), ix + (9.0f * dp), cy + (11.0f * dp), 4.0f * dp, 4.0f * dp, this.p);
            float tx = (16.0f * dp) + (ir * 2.0f) + (14.0f * dp);
            canvas.drawText(Theme.sentence(Lang.t("СТАЛКЕРЫ")), tx, cy - (2.0f * dp), this.big);
            String sub = Theme.sentence(Lang.t(this.online >= 0 ? "КЛАНЫ · РЕЙТИНГ · ПОДАРКИ" : this.sub));
            canvas.drawText(sub, tx, cy + (16.0f * dp), this.small);
            float right = w - (16.0f * dp);
            if (this.online >= 0) {
                String n = String.valueOf(this.online);
                float nw = this.num.measureText(n);
                canvas.drawText(n, right - nw, cy + (2.0f * dp), this.num);
                this.p.setColor(Theme.ONLINE);
                canvas.drawCircle(right - nw - (8.0f * dp), cy - (5.0f * dp), 3.0f * dp, this.p);
                String z = Theme.sentence(Lang.t("В ЗОНЕ"));
                canvas.drawText(z, right - this.small.measureText(z), cy + (18.0f * dp), this.small);
            } else {
                this.small.setColor(Theme.PRIMARY);
                String o = Theme.sentence(Lang.t(this.right)) + "  \u203A";
                canvas.drawText(o, right - this.small.measureText(o), cy + (4.0f * dp), this.small);
                this.small.setColor(Theme.ON_SURFACE_VAR);
            }
            if (this.badge > 0) {
                String b = this.badge > 99 ? "99+" : String.valueOf(this.badge);
                float br = 10.0f * dp;
                float bx = w - (14.0f * dp);
                float by = 14.0f * dp;
                this.p.setColor(Theme.ERROR);
                canvas.drawCircle(bx, by, br, this.p);
                this.small.setColor(-1);
                canvas.drawText(b, bx - (this.small.measureText(b) / 2.0f), by + (this.small.getTextSize() * 0.36f), this.small);
                this.small.setColor(Theme.ON_SURFACE_VAR);
            }
        }
    }
    static final class GoogleChip {
        static final int HIDDEN = 0;
        static final int LINK = 1;
        static final int LINKED = 3;
        static final int RESTORE = 2;
        private boolean busy;
        private String email;
        private final GoogleIcon icon;
        private int state;
        final GlowButton view;

        GoogleChip(Context context) {
            GoogleIcon googleIcon = new GoogleIcon();
            this.icon = googleIcon;
            this.state = 0;
            this.email = "";
            GlowButton socialButton = CsHome.socialButton(context, "Войти", googleIcon);
            this.view = socialButton;
            socialButton.setVisibility(8);
        }

        int state() {
            return this.state;
        }

        String email() {
            return this.email;
        }

        void set(int i, String str) {
            this.state = i;
            if (str == null) {
                str = "";
            }
            this.email = str;
            update();
        }

        void setBusy(boolean z) {
            this.busy = z;
            update();
        }

        private void update() {
            this.view.setVisibility(this.state == 0 ? 8 : 0);
            this.view.setText(this.busy ? "Вход…" : this.state == 3 ? "Гугл" : "Войти");
            this.view.setEnabled(!this.busy);
            this.icon.linked = this.state == 3;
            this.icon.invalidateSelf();
        }
    }

    static final class GoogleIcon extends Drawable {
        boolean linked;
        private final Paint p = new Paint(1);

        @Override // android.graphics.drawable.Drawable
        public int getOpacity() {
            return -3;
        }

        GoogleIcon() {
        }

        static void drawG(Canvas canvas, float f, float f2, float f3, Paint paint) {
            float f4 = 0.38f * f3;
            float f5 = f4 / 2.0f;
            float f6 = f3 - f5;
            RectF rectF = new RectF(f - f6, f2 - f6, f + f6, f6 + f2);
            paint.setStyle(Paint.Style.STROKE);
            paint.setStrokeWidth(f4);
            paint.setStrokeCap(Paint.Cap.BUTT);
            paint.setColor(-1424587);
            canvas.drawArc(rectF, 200.0f, 116.0f, false, paint);
            paint.setColor(-297979);
            canvas.drawArc(rectF, 148.0f, 53.0f, false, paint);
            paint.setColor(-13326253);
            canvas.drawArc(rectF, 45.0f, 104.0f, false, paint);
            paint.setColor(-12417548);
            canvas.drawArc(rectF, -2.0f, 48.0f, false, paint);
            paint.setStyle(Paint.Style.FILL);
            canvas.drawRect(f - (0.02f * f3), f2 - f5, f + f3, f2 + (f5 * 0.98f), paint);
        }

        @Override // android.graphics.drawable.Drawable
        public void draw(Canvas canvas) {
            Rect bounds = getBounds();
            float width = bounds.width() / 2.0f;
            float exactCenterX = bounds.exactCenterX();
            float exactCenterY = bounds.exactCenterY();
            this.p.setStyle(Paint.Style.FILL);
            this.p.setColor(-1);
            canvas.drawCircle(exactCenterX, exactCenterY, width, this.p);
            drawG(canvas, exactCenterX, exactCenterY, 0.66f * width, this.p);
            if (this.linked) {
                float f = width * 0.46f;
                float f2 = 0.55f * f;
                float f3 = bounds.right - f2;
                float f4 = bounds.bottom - f2;
                this.p.setColor(-16051946);
                canvas.drawCircle(f3, f4, 1.22f * f, this.p);
                this.p.setColor(-13326253);
                canvas.drawCircle(f3, f4, f, this.p);
                this.p.setStyle(Paint.Style.STROKE);
                this.p.setStrokeWidth(0.32f * f);
                this.p.setStrokeCap(Paint.Cap.ROUND);
                this.p.setColor(-1);
                Path path = new Path();
                path.moveTo(f3 - (0.45f * f), (0.02f * f) + f4);
                path.lineTo(f3 - (0.1f * f), (0.38f * f) + f4);
                path.lineTo(f3 + (0.48f * f), f4 - (f * 0.35f));
                canvas.drawPath(path, this.p);
                this.p.setStyle(Paint.Style.FILL);
            }
        }

        @Override // android.graphics.drawable.Drawable
        public void setAlpha(int i) {
            this.p.setAlpha(i);
        }

        @Override // android.graphics.drawable.Drawable
        public void setColorFilter(ColorFilter colorFilter) {
            this.p.setColorFilter(colorFilter);
        }
    }

    static final class GlobeDrawable extends Drawable {
        private final Paint p;
        private final int size;

        @Override // android.graphics.drawable.Drawable
        public int getOpacity() {
            return -3;
        }

        GlobeDrawable(Context context, int i) {
            Paint paint = new Paint(1);
            this.p = paint;
            int round = Math.round(CsHome.dp(context, 13.0f));
            this.size = round;
            paint.setStyle(Paint.Style.STROKE);
            paint.setStrokeWidth(CsHome.dp(context, 1.2f));
            paint.setColor(i);
            setBounds(0, 0, round, round);
        }

        @Override // android.graphics.drawable.Drawable
        public void draw(Canvas canvas) {
            Rect bounds = getBounds();
            float exactCenterX = bounds.exactCenterX();
            float exactCenterY = bounds.exactCenterY();
            float width = (bounds.width() / 2.0f) - this.p.getStrokeWidth();
            canvas.drawCircle(exactCenterX, exactCenterY, width, this.p);
            float f = 0.45f * width;
            canvas.drawOval(new RectF(exactCenterX - f, exactCenterY - width, f + exactCenterX, exactCenterY + width), this.p);
            canvas.drawLine(exactCenterX - width, exactCenterY, exactCenterX + width, exactCenterY, this.p);
            float f2 = 0.86f * width;
            float f3 = exactCenterX - f2;
            float f4 = width * 0.5f;
            float f5 = exactCenterY - f4;
            float f6 = exactCenterX + f2;
            canvas.drawLine(f3, f5, f6, f5, this.p);
            float f7 = exactCenterY + f4;
            canvas.drawLine(f3, f7, f6, f7, this.p);
        }

        @Override // android.graphics.drawable.Drawable
        public int getIntrinsicWidth() {
            return this.size;
        }

        @Override // android.graphics.drawable.Drawable
        public int getIntrinsicHeight() {
            return this.size;
        }

        @Override // android.graphics.drawable.Drawable
        public void setAlpha(int i) {
            this.p.setAlpha(i);
        }

        @Override // android.graphics.drawable.Drawable
        public void setColorFilter(ColorFilter colorFilter) {
            this.p.setColorFilter(colorFilter);
        }
    }

    static LinearLayout neonBox(Context context) {
        return new LinearLayout(context) { // from class: ru.stalker.anomaly.CsHome.1
            private final Paint p = new Paint(1);
            private final RectF r = new RectF();

            {
                setWillNotDraw(false);
            }

            @Override // android.widget.LinearLayout, android.view.View
            protected void onDraw(Canvas canvas) {
                float dp = CsHome.dp(getContext(), 1.0f);
                this.r.set(0.0f, 0.0f, getWidth(), getHeight());
                this.p.setColor(-234092786);
                float f = 4.0f * dp;
                canvas.drawRoundRect(this.r, f, f, this.p);
                this.p.setStyle(Paint.Style.STROKE);
                for (int i = 5; i >= 1; i--) {
                    this.p.setStrokeWidth(i * dp * 1.4f);
                    this.p.setColor(((((6 - i) * 8) + 10) << 24) | 15636303);
                    canvas.drawRoundRect(this.r, f, f, this.p);
                }
                this.p.setStrokeWidth(dp * 1.2f);
                this.p.setColor(-1140913);
                canvas.drawRoundRect(this.r, f, f, this.p);
                this.p.setStyle(Paint.Style.FILL);
                super.onDraw(canvas);
            }
        };
    }

    static void menu(Activity activity, String str, CharSequence charSequence, String[] strArr, final IntConsumer intConsumer) {
        if (activity.isFinishing() || activity.isDestroyed()) {
            return;
        }
        final Dialog dialog = new Dialog(activity);
        dialog.requestWindowFeature(1);
        LinearLayout neonBox = neonBox(activity);
        neonBox.setOrientation(1);
        int round = Math.round(dp(activity, 20.0f));
        neonBox.setPadding(round, Math.round(dp(activity, 16.0f)), round, Math.round(dp(activity, 10.0f)));
        TextView label = label(activity, str, 16.0f, -854022, COND, 0.16f);
        label.setAllCaps(true);
        label.setShadowLayer(dp(activity, 9.0f), 0.0f, 0.0f, ACC_GLOW);
        neonBox.addView(label);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, Math.round(dp(activity, 8.0f)));
        layoutParams.topMargin = Math.round(dp(activity, 6.0f));
        neonBox.addView(new Sep(activity), layoutParams);
        if (charSequence != null) {
            TextView label2 = label(activity, "", 11.5f, -3549990, COND_REG, 0.01f);
            label2.setText(charSequence);
            label2.setLineSpacing(0.0f, 1.12f);
            LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, -2);
            layoutParams2.topMargin = Math.round(dp(activity, 6.0f));
            layoutParams2.bottomMargin = Math.round(dp(activity, 6.0f));
            neonBox.addView(label2, layoutParams2);
        }
        int idx = 0;
        while (idx < strArr.length) {
            final int i = idx;
            final boolean z = i == strArr.length - 1;
            GlowLink glowLink = new GlowLink(activity, strArr[i]);
            glowLink.setTextSize(2, z ? 12.0f : 13.5f);
            if (!z) {
                glowLink.setTextColor(-1905938);
            }
            glowLink.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.CsHome$$ExternalSyntheticLambda0
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    CsHome.lambda$menu$0(dialog, z, intConsumer, i, view);
                }
            });
            neonBox.addView(glowLink, new LinearLayout.LayoutParams(-1, Math.round(dp(activity, z ? 34.0f : 40.0f))));
            idx++;
        }
        Lang.watch(neonBox);
        dialog.setContentView(neonBox);
        Window window = dialog.getWindow();
        if (window != null) {
            window.setBackgroundDrawable(new ColorDrawable(0));
            window.setLayout(Math.round(dp(activity, 380.0f)), -2);
            window.setDimAmount(0.7f);
        }
        dialog.show();
    }

    static /* synthetic */ void lambda$menu$0(Dialog dialog, boolean z, IntConsumer intConsumer, int i, View view) {
        dialog.dismiss();
        if (z) {
            return;
        }
        intConsumer.accept(i);
    }

    /* JADX WARN: Multi-variable type inference failed */
    static void dialog(Activity activity, String str, CharSequence charSequence, String str2, Runnable runnable, String str3, Runnable runnable2, String str4) {
        LinearLayout linearLayout;
        LinearLayout linearLayout2;
        boolean z;
        Dialog dialog;
        if (activity.isFinishing() || activity.isDestroyed()) {
            return;
        }
        Dialog dialog2 = new Dialog(activity);
        dialog2.requestWindowFeature(1);
        View decorView = activity.getWindow().getDecorView();
        DisplayMetrics displayMetrics = activity.getResources().getDisplayMetrics();
        int width = decorView.getWidth() > 0 ? decorView.getWidth() : displayMetrics.widthPixels;
        int height = decorView.getHeight() > 0 ? decorView.getHeight() : displayMetrics.heightPixels;
        int max = Math.max(1, Math.min(width - Math.round(dp(activity, 24.0f)), Math.round(dp(activity, 500.0f))));
        int max2 = Math.max(1, Math.min(height - Math.round(dp(activity, 16.0f)), Math.round(dp(activity, 430.0f))));
        int i = (((float) max) < dp(activity, 435.0f) || activity.getResources().getConfiguration().fontScale > 1.15f) ? 1 : 0;
        LinearLayout neonBox = neonBox(activity);
        neonBox.setOrientation(1);
        if (i != 0) {
            ScrollView scrollView = new ScrollView(activity);
            scrollView.setFillViewport(true);
            neonBox.addView(scrollView, new LinearLayout.LayoutParams(-1, -1));
            LinearLayout linearLayout3 = new LinearLayout(activity);
            linearLayout3.setOrientation(1);
            scrollView.addView(linearLayout3, new FrameLayout.LayoutParams(-1, -2));
            linearLayout = linearLayout3;
        } else {
            linearLayout = neonBox;
        }
        int round = Math.round(dp(activity, 22.0f));
        linearLayout.setPadding(round, Math.round(dp(activity, 18.0f)), round, Math.round(dp(activity, 16.0f)));
        LinearLayout linearLayout4 = linearLayout;
        TextView label = label(activity, str, 18.0f, -854022, COND, 0.16f);
        label.setAllCaps(true);
        label.setShadowLayer(dp(activity, 9.0f), 0.0f, 0.0f, ACC_GLOW);
        linearLayout4.addView(label);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, Math.round(dp(activity, 8.0f)));
        layoutParams.topMargin = Math.round(dp(activity, 6.0f));
        linearLayout4.addView(new Sep(activity), layoutParams);
        TextView label2 = label(activity, "", 12.5f, -2694939, COND_REG, 0.01f);
        label2.setText(charSequence);
        label2.setLineSpacing(0.0f, 1.15f);
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams2.topMargin = Math.round(dp(activity, 8.0f));
        if (i != 0) {
            linearLayout4.addView(label2, layoutParams2);
        } else {
            ScrollView scrollView2 = new ScrollView(activity);
            scrollView2.addView(label2);
            layoutParams2.height = 0;
            layoutParams2.weight = 1.0f;
            linearLayout4.addView(scrollView2, layoutParams2);
        }
        LinearLayout linearLayout5 = new LinearLayout(activity);
        linearLayout5.setOrientation(i);
        linearLayout5.setGravity(16);
        if (str4 != null) {
            linearLayout2 = linearLayout4;
            boolean z2 = i != 0;
            dialog = dialog2;
            addDialogAction(linearLayout5, dialog, str4, null, false, z2);
            z = z2;
        } else {
            linearLayout2 = linearLayout4;
            z = i != 0;
            dialog = dialog2;
        }
        if (str3 != null) {
            addDialogAction(linearLayout5, dialog, str3, runnable2, false, z);
        }
        if (str2 != null) {
            addDialogAction(linearLayout5, dialog, str2, runnable, true, z);
        }
        LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams3.topMargin = Math.round(dp(activity, 12.0f));
        linearLayout2.addView(linearLayout5, layoutParams3);
        dialog.setContentView(neonBox);
        Window window = dialog.getWindow();
        if (window != null) {
            window.setBackgroundDrawable(new ColorDrawable(0));
            window.setDimAmount(0.7f);
        }
        dialog.show();
        if (window != null) {
            window.setLayout(max, max2);
        }
    }

    private static void addDialogAction(LinearLayout linearLayout, final Dialog dialog, String str, final Runnable runnable, boolean z, boolean z2) {
        Context context = linearLayout.getContext();
        TextView glowButton = z ? new GlowButton(context, str) : new GlowLink(context, str);
        glowButton.setTextSize(2, z ? 14.0f : 12.5f);
        glowButton.setMinHeight(Math.round(dp(context, 44.0f)));
        glowButton.setSingleLine(false);
        int round = Math.round(dp(context, 8.0f));
        glowButton.setPadding(round, round, round, round);
        glowButton.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.CsHome$$ExternalSyntheticLambda17
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                CsHome.lambda$addDialogAction$1(dialog, runnable, view);
            }
        });
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(z2 ? -1 : 0, -2, z2 ? 0.0f : z ? 1.5f : 1.0f);
        if (linearLayout.getChildCount() > 0) {
            if (z2) {
                layoutParams.topMargin = round;
            } else {
                layoutParams.leftMargin = round;
            }
        }
        linearLayout.addView(glowButton, layoutParams);
    }

    static /* synthetic */ void lambda$addDialogAction$1(Dialog dialog, Runnable runnable, View view) {
        dialog.dismiss();
        if (runnable != null) {
            runnable.run();
        }
    }

    static final class GlowLink extends TextView {
        private float sel;

        GlowLink(Context context, String str) {
            super(context);
            setText(str);
            setAllCaps(false);
            setTypeface(Theme.MEDIUM);
            setTextSize(2, 14.0f);
            setLetterSpacing(0.01f);
            setTextColor(Theme.ON_SURFACE_VAR);
            setGravity(8388627);
            setIncludeFontPadding(false);
            setClickable(true);
        }

        @Override // android.widget.TextView, android.view.View
        public boolean onTouchEvent(MotionEvent motionEvent) {
            int a = motionEvent.getAction();
            if (a == 0) {
                setTextColor(Theme.PRIMARY);
            } else if (a == 1 || a == 3) {
                setTextColor(Theme.ON_SURFACE_VAR);
            }
            return super.onTouchEvent(motionEvent);
        }
    }
    static final class Sep extends View {
        private final Paint p;

        Sep(Context context) {
            super(context);
            this.p = new Paint(1);
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float width = getWidth();
            float height = getHeight();
            float dp = CsHome.dp(getContext(), 1.0f);
            this.p.setShader(new LinearGradient(0.0f, 0.0f, width, 0.0f, new int[]{11450300, 1085192124, 1085192124, 11450300}, new float[]{0.0f, 0.25f, 0.75f, 1.0f}, Shader.TileMode.CLAMP));
            float f = height / 2.0f;
            float f2 = dp / 2.0f;
            canvas.drawRect(0.0f, f - f2, width, f + f2, this.p);
            float f3 = width * 0.4f;
            float f4 = width * 0.6f;
            this.p.setShader(new LinearGradient(f3, 0.0f, f4, 0.0f, new int[]{15918840, -571283720, 15918840}, (float[]) null, Shader.TileMode.CLAMP));
            canvas.drawRect(f3, f - dp, f4, f + dp, this.p);
            this.p.setShader(null);
        }
    }

    static final class LangToggle extends View {
        private String lang;
        private Listener listener;
        private final Paint p;
        private final RectF r;

        interface Listener {
            void pick(String str);
        }

        LangToggle(Context context) {
            super(context);
            Paint paint = new Paint(1);
            this.p = paint;
            this.r = new RectF();
            this.lang = "rus";
            paint.setTypeface(CsHome.COND);
            paint.setTextAlign(Paint.Align.CENTER);
            paint.setLetterSpacing(0.12f);
            setClickable(true);
            setContentDescription("Язык игры");
        }

        void setListener(Listener listener) {
            this.listener = listener;
        }

        void setLang(String str) {
            this.lang = "eng".equals(str) ? "eng" : "rus";
            invalidate();
        }

        @Override // android.view.View
        public boolean onTouchEvent(MotionEvent motionEvent) {
            if (motionEvent.getAction() == 1) {
                String str = motionEvent.getX() < ((float) getWidth()) / 2.0f ? "rus" : "eng";
                if (!str.equals(this.lang)) {
                    setLang(str);
                    Listener listener = this.listener;
                    if (listener != null) {
                        listener.pick(str);
                    }
                }
                performClick();
            }
            return true;
        }

        @Override // android.view.View
        public boolean performClick() {
            return super.performClick();
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float dp = CsHome.dp(getContext(), 1.0f);
            float width = getWidth();
            float height = getHeight();
            float f = width / 2.0f;
            float f2 = 3.0f * dp;
            float f3 = 5.0f * dp;
            float f4 = width - dp;
            float f5 = height - dp;
            this.r.set(dp, dp, f4, f5);
            this.p.setStyle(Paint.Style.FILL);
            this.p.setShader(null);
            this.p.setColor(Theme.SURFACE_HIGH);
            canvas.drawRoundRect(this.r, f3, f3, this.p);
            boolean equals = "rus".equals(this.lang);
            this.r.set(equals ? f2 : (dp * 0.5f) + f, f2, equals ? f - (dp * 0.5f) : width - f2, height - f2);
            this.p.setColor(Theme.PRIMARY);
            float f6 = 0.7f * f3;
            canvas.drawRoundRect(this.r, f6, f6, this.p);
            this.p.setShader(null);
            this.p.setStyle(Paint.Style.STROKE);
            this.p.setStrokeWidth(1.6f * dp);
            this.p.setColor(Theme.OUTLINE);
            this.r.set(dp, dp, f4, f5);
            canvas.drawRoundRect(this.r, f3, f3, this.p);
            this.p.setStyle(Paint.Style.FILL);
            this.p.setTextSize(0.5f * height);
            Paint.FontMetrics fontMetrics = this.p.getFontMetrics();
            float f7 = (height / 2.0f) - ((fontMetrics.ascent + fontMetrics.descent) / 2.0f);
            this.p.setColor(equals ? Theme.ON_PRIMARY : Theme.ON_SURFACE_VAR);
            canvas.drawText("RU", f / 2.0f, f7, this.p);
            this.p.setColor(equals ? Theme.ON_SURFACE_VAR : Theme.ON_PRIMARY);
            canvas.drawText("EN", f * 1.5f, f7, this.p);
        }
    }

    private static TextView tx(Context context, String str, float f, int i, Typeface typeface, float f2) {
        TextView textView = label(context, str, f, i, typeface, f2);
        textView.setShadowLayer(0.0f, 0.0f, 0.0f, 0);
        return textView;
    }

    private static GlowButton button(Context context, String str, int style, float size, final Runnable action) {
        GlowButton b = new GlowButton(context, str);
        b.setStyle(style);
        b.setTextSize(2, size);
        b.setOnClickListener(v -> action.run());
        return b;
    }

    static FrameLayout build(Context context, Hud hud, final Actions actions, String str, int i, final String str2, String str3, int i2, final String str4) {
        FrameLayout frameLayout = new FrameLayout(context);
        frameLayout.setClipChildren(false);

        // затемнение сцены: слева плотнее, справа прозрачнее
        View scrim = new View(context);
        scrim.setBackground(new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT, new int[]{Theme.SCRIM_STRONG, Theme.SCRIM_MID, Theme.SCRIM_SOFT}));
        frameLayout.addView(scrim, new FrameLayout.LayoutParams(-1, -1));

        // сцена 800x400 dp по центру
        FrameLayout stage = new FrameLayout(context);
        stage.setClipChildren(false);
        stage.setClipToPadding(false);
        frameLayout.addView(stage, new FrameLayout.LayoutParams(Math.round(dp(context, 800.0f)), Math.round(dp(context, 400.0f)), 17));

        // ---- левая колонка ----
        ImageView logo = new ImageView(context);
        logo.setImageResource(resLogo());
        logo.setAdjustViewBounds(true);
        logo.setScaleType(ImageView.ScaleType.FIT_START);
        put(stage, logo, 32.0f, 20.0f, 240.0f, 92.0f);

        GlowButton play = button(context, "Играть", 0, 16.0f, actions::play);
        hud.play = play;
        put(stage, play, 32.0f, 124.0f, 248.0f, 56.0f);

        GlowButton perm = button(context, "Дать доступ", 0, 16.0f, actions::perm);
        perm.setVisibility(8);
        hud.permButton = perm;
        put(stage, perm, 32.0f, 124.0f, 248.0f, 56.0f);

        GlowButton mp = button(context, "Сетевая игра", 1, 14.0f, actions::mp);
        hud.mp = mp;
        put(stage, mp, 32.0f, 188.0f, 248.0f, 44.0f);

        GlowButton shop = button(context, "Магазин", 1, 14.0f, actions::shop);
        hud.shop = shop;
        put(stage, shop, 32.0f, 240.0f, 120.0f, 44.0f);

        GlowButton give = button(context, "Пожертвовать", 1, 14.0f, actions::donate);
        hud.give = give;
        hud.donate = give;
        put(stage, give, 160.0f, 240.0f, 120.0f, 44.0f);

        String[] names = {"Настройки", "Моды"};
        int[] ids = {0, 4};
        for (int k = 0; k < 2; k++) {
            GlowLink link = new GlowLink(context, names[k]);
            link.setTextSize(2, 14.0f);
            final int id = ids[k];
            link.setOnClickListener(v -> actions.menu(id));
            hud.menu[k] = link;
            put(stage, link, 32.0f, 292.0f + (k * 28.0f), 248.0f, 24.0f);
        }

        // статусы (нужен доступ / ход загрузки / подсказка)
        LinearLayout statusBox = new LinearLayout(context);
        statusBox.setOrientation(1);
        hud.perm = tx(context, "Нужен доступ к файлам, чтобы читать архивы игры", 12.0f, Theme.ERROR, Theme.REGULAR, 0.0f);
        hud.status = tx(context, "", 12.0f, Theme.ON_SURFACE, Theme.REGULAR, 0.0f);
        hud.info = tx(context, "", 11.0f, Theme.ON_SURFACE_VAR, Theme.REGULAR, 0.0f);
        TextView[] lines = {hud.perm, hud.status, hud.info};
        for (TextView tv : lines) {
            tv.setGravity(8388611);
            tv.setMaxLines(1);
            tv.setEllipsize(TextUtils.TruncateAt.END);
            tv.setVisibility(8);
            statusBox.addView(tv, new LinearLayout.LayoutParams(-1, -2));
        }
        put(stage, statusBox, 32.0f, 336.0f, 248.0f, -1.0f);

        // ---- правая колонка ----
        hud.place = tx(context, "", 13.0f, Theme.ON_SURFACE, Theme.MEDIUM, 0.0f);
        hud.place.setGravity(8388613);
        hud.place.setSingleLine(true);
        put(stage, hud.place, 470.0f, 20.0f, 300.0f, -1.0f);
        hud.sub = tx(context, "", 12.0f, Theme.ON_SURFACE_VAR, Theme.REGULAR, 0.0f);
        hud.sub.setGravity(8388613);
        hud.sub.setSingleLine(true);
        put(stage, hud.sub, 470.0f, 40.0f, 300.0f, -1.0f);

        TextView langLabel = tx(context, "Язык", 12.0f, Theme.ON_SURFACE_VAR, Theme.REGULAR, 0.0f);
        langLabel.setGravity(8388629);
        put(stage, langLabel, 558.0f, 62.0f, 106.0f, 30.0f);
        hud.lang = new LangToggle(context);
        LangToggle langToggle = hud.lang;
        Objects.requireNonNull(actions);
        langToggle.setListener(actions::language);
        put(stage, hud.lang, 670.0f, 62.0f, 100.0f, 30.0f);

        hud.community = new CommunityCard(context);
        hud.community.setOnClickListener(v -> actions.social());
        put(stage, hud.community, 460.0f, 104.0f, 310.0f, 64.0f);

        hud.banner = tx(context, "", 12.0f, Theme.PRIMARY, Theme.MEDIUM, 0.0f);
        hud.banner.setGravity(8388611);
        hud.banner.setMaxLines(2);
        hud.banner.setEllipsize(TextUtils.TruncateAt.END);
        hud.banner.setVisibility(8);
        put(stage, hud.banner, 460.0f, 176.0f, 310.0f, -1.0f);

        TextView others = tx(context, "Другие части", 12.0f, Theme.ON_SURFACE_VAR, Theme.MEDIUM, 0.0f);
        put(stage, others, 460.0f, 204.0f, 300.0f, -1.0f);

        hud.soc = new GameCard(context, i, str, "Скачать");
        hud.soc.setOnClickListener(v -> actions.game(str2));
        put(stage, hud.soc, 460.0f, 226.0f, 151.0f, 100.0f);
        hud.cop = new GameCard(context, i2, str3, "Скачать");
        hud.cop.setOnClickListener(v -> actions.game(str4));
        put(stage, hud.cop, 619.0f, 226.0f, 151.0f, 100.0f);

        // ---- подвал ----
        hud.version = tx(context, "", 11.0f, Theme.ON_SURFACE_VAR, Theme.REGULAR, 0.0f);
        hud.version.setSingleLine(true);
        hud.version.setGravity(16);
        put(stage, hud.version, 32.0f, 366.0f, 260.0f, 30.0f);

        GlowButton update = button(context, "Обновить", 0, 12.0f, actions::update);
        update.setVisibility(8);
        hud.update = update;
        put(stage, update, 32.0f, 362.0f, 196.0f, 32.0f);

        TextView site = tx(context, "stalker-mobile.ru", 12.0f, Theme.ON_SURFACE_VAR, Theme.REGULAR, 0.0f);
        site.setGravity(16);
        site.setCompoundDrawables(new GlobeDrawable(context, Theme.ON_SURFACE_VAR), null, null, null);
        site.setCompoundDrawablePadding(Math.round(dp(context, 6.0f)));
        site.setOnClickListener(v -> actions.site());
        hud.site = site;
        FrameLayout.LayoutParams siteLp = new FrameLayout.LayoutParams(-2, Math.round(dp(context, 30.0f)), 49);
        siteLp.topMargin = Math.round(dp(context, 366.0f));
        stage.addView(site, siteLp);

        TextView hint = tx(context, "Подпишитесь: при блокировке там будут ссылки и обновления", 11.0f, Theme.ON_SURFACE_VAR, Theme.REGULAR, 0.0f);
        hint.setMaxLines(2);
        put(stage, hint, 460.0f, 334.0f, 310.0f, -1.0f);

        hud.google = new GoogleChip(context);
        hud.google.view.setOnClickListener(v -> actions.google());
        put(stage, hud.google.view, 460.0f, 364.0f, 76.0f, 32.0f);

        GlowButton tg = socialButton(context, "Телеграм", context.getDrawable(ru.stalker.soc.R.drawable.anomaly__ic_telegram));
        tg.setOnClickListener(v -> actions.news());
        hud.tg = tg;
        hud.news = tg;
        put(stage, tg, 544.0f, 364.0f, 108.0f, 32.0f);

        GlowButton vk = socialButton(context, "ВКонтакте", new VkIcon());
        vk.setOnClickListener(v -> actions.vk());
        put(stage, vk, 660.0f, 364.0f, 110.0f, 32.0f);

        hud.beta = hud.version;
        hud.clock = label(context, "", 1.0f, 0, Theme.REGULAR, 0.0f);
        hud.tag = label(context, "", 1.0f, 0, Theme.REGULAR, 0.0f);
        hud.tagline = label(context, "", 1.0f, 0, Theme.REGULAR, 0.0f);
        hud.summary = new Summary(context);
        return frameLayout;
    }
}
