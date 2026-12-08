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
    static final int ACC = -1140913;
    static final int ACC_GLOW = -572490710;
    static final int ACC_PRESS_TEXT = -596225;
    static final int ACC_TEXT = -541299;
    static final int GLASS_BOTTOM = -670235120;
    static final int GLASS_TOP = -1004399349;
    static final int ICE = -857864;
    static final int ICON_CONTROLS = 2;
    static final int ICON_GAMEPAD = 3;
    static final int ICON_LOG = 4;
    static final int ICON_PLAY = 0;
    static final int ICON_SETTINGS = 1;
    static final int LINE = 1440712768;
    static final int MIST = -7099979;
    static final int SKY = -1140913;
    static final int SKY_DEEP = -5875430;
    static final int SKY_HI = -275290;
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
        paint.setStyle(Paint.Style.FILL);
        paint.setShader(new LinearGradient(0.0f, rectF.top, 0.0f, rectF.bottom, GLASS_TOP, GLASS_BOTTOM, Shader.TileMode.CLAMP));
        canvas.drawRect(rectF, paint);
        paint.setShader(null);
        paint.setColor(352321535);
        canvas.drawRect(rectF.left, rectF.top, rectF.right, rectF.top + f, paint);
        paint.setStyle(Paint.Style.STROKE);
        paint.setStrokeWidth(f);
        paint.setColor(mix(LINE, -856183697, f2));
        float f3 = f / 2.0f;
        canvas.drawRect(rectF.left + f3, rectF.top + f3, rectF.right - f3, rectF.bottom - f3, paint);
        paint.setStrokeWidth(f * 2.0f);
        paint.setColor(mix(-856778929, -1458177, f2));
        float f4 = f * 9.0f;
        canvas.drawLine(rectF.left + f, rectF.top + f, rectF.left + f4, rectF.top + f, paint);
        canvas.drawLine(rectF.left + f, rectF.top + f, rectF.left + f, rectF.top + f4, paint);
        canvas.drawLine(rectF.right - f, rectF.top + f, rectF.right - f4, rectF.top + f, paint);
        canvas.drawLine(rectF.right - f, rectF.top + f, rectF.right - f, rectF.top + f4, paint);
        canvas.drawLine(rectF.left + f, rectF.bottom - f, rectF.left + f4, rectF.bottom - f, paint);
        canvas.drawLine(rectF.left + f, rectF.bottom - f, rectF.left + f, rectF.bottom - f4, paint);
        canvas.drawLine(rectF.right - f, rectF.bottom - f, rectF.right - f4, rectF.bottom - f, paint);
        canvas.drawLine(rectF.right - f, rectF.bottom - f, rectF.right - f, rectF.bottom - f4, paint);
        paint.setStyle(Paint.Style.FILL);
    }

    static int mix(int i, int i2, float f) {
        float max = Math.max(0.0f, Math.min(1.0f, f));
        int i3 = i >>> 24;
        int i4 = (i >> 16) & 255;
        int i5 = (i >> 8) & 255;
        return Math.round((i & 255) + (((i2 & 255) - r7) * max)) | (Math.round(i3 + (((i2 >>> 24) - i3) * max)) << 24) | (Math.round(i4 + ((((i2 >> 16) & 255) - i4) * max)) << 16) | (Math.round(i5 + ((((i2 >> 8) & 255) - i5) * max)) << 8);
    }

    static GlowButton socialButton(Context context, String str, Drawable drawable) {
        GlowButton glowButton = new GlowButton(context, str);
        glowButton.setTextSize(2, 10.0f);
        glowButton.setLetterSpacing(0.06f);
        glowButton.setTextColor(-989450);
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

    static final class GlowButton extends TextView {
        private final Paint add;
        private final long born;
        private final RectF inner;
        private final Paint p;
        private float press;
        private final RectF r;

        GlowButton(Context context, String str) {
            super(context);
            this.p = new Paint(3);
            Paint paint = new Paint(2);
            this.add = paint;
            this.r = new RectF();
            this.inner = new RectF();
            this.born = SystemClock.uptimeMillis();
            setText(str);
            setTypeface(CsHome.COND);
            setTextSize(2, 20.0f);
            setLetterSpacing(0.32f);
            setTextColor(CsHome.ACC_TEXT);
            setGravity(17);
            setIncludeFontPadding(false);
            setMaxLines(1);
            setAllCaps(true);
            setClickable(true);
            setFocusable(true);
            setShadowLayer(CsHome.dp(context, 10.0f), 0.0f, 0.0f, CsHome.ACC_GLOW);
            paint.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.ADD));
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
            ofFloat.setDuration(f > this.press ? 90L : 420L);
            ofFloat.setInterpolator(new DecelerateInterpolator());
            ofFloat.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: ru.stalker.anomaly.CsHome$GlowButton$$ExternalSyntheticLambda0
                @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                    CsHome.GlowButton.this.m141lambda$animatePress$0$rustalkeranomalyCsHome$GlowButton(valueAnimator);
                }
            });
            ofFloat.start();
        }

        /* renamed from: lambda$animatePress$0$ru-stalker-anomaly-CsHome$GlowButton, reason: not valid java name */
        /* synthetic */ void m141lambda$animatePress$0$rustalkeranomalyCsHome$GlowButton(ValueAnimator valueAnimator) {
            float floatValue = ((Float) valueAnimator.getAnimatedValue()).floatValue();
            this.press = floatValue;
            setTextColor(CsHome.mix(CsHome.ACC_TEXT, CsHome.ACC_PRESS_TEXT, floatValue));
            invalidate();
        }

        @Override // android.widget.TextView, android.view.View
        protected void onDraw(Canvas canvas) {
            float width = getWidth();
            float height = getHeight();
            float uptimeMillis = (SystemClock.uptimeMillis() - this.born) / 1000.0f;
            boolean isEnabled = isEnabled();
            float sin = isEnabled ? (((float) Math.sin(uptimeMillis * 1.7d)) * 0.5f) + 0.5f : 0.0f;
            Bitmap btn = CsHome.btn(getContext());
            this.p.setAlpha(255);
            CsHome.slice3(canvas, btn, width, height, this.p);
            this.add.setAlpha(Math.round((sin * 70.0f) + 40.0f + (this.press * 120.0f)));
            CsHome.slice3(canvas, btn, width, height, this.add);
            this.inner.set(0.035f * width, 0.2f * height, 0.965f * width, 0.8f * height);
            float f = (uptimeMillis % 5.2f) / 1.3f;
            if (f < 1.0f && isEnabled) {
                float height2 = (this.inner.left - (this.inner.height() * 2.0f)) + (f * (this.inner.width() + (this.inner.height() * 4.0f)));
                this.p.setShader(new LinearGradient(height2 - (this.inner.height() * 1.5f), 0.0f, (this.inner.height() * 1.5f) + height2, 0.0f, new int[]{16777215, 956301311, 16777215}, (float[]) null, Shader.TileMode.CLAMP));
                canvas.drawRect(this.inner, this.p);
                this.p.setShader(null);
            }
            if (this.press > 0.0f) {
                Bitmap sel = CsHome.sel(getContext());
                this.add.setAlpha(Math.round(this.press * 200.0f));
                float f2 = 0.9f * width;
                float f3 = height / 2.0f;
                float height3 = ((sel.getHeight() * f2) / sel.getWidth()) / 2.0f;
                canvas.drawBitmap(sel, (Rect) null, new RectF((width - f2) / 2.0f, f3 - height3, (width + f2) / 2.0f, f3 + height3), this.add);
            }
            super.onDraw(canvas);
            if (isEnabled) {
                postInvalidateDelayed(30L);
            }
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
        private final Paint add;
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
            Paint paint = new Paint(2);
            this.add = paint;
            TextPaint textPaint = new TextPaint(1);
            this.tp = textPaint;
            TextPaint textPaint2 = new TextPaint(1);
            this.sp = textPaint2;
            this.r = new RectF();
            this.clip = new Path();
            this.art = CsHome.bmp(context, i);
            this.title = str;
            this.note = str2;
            setClickable(true);
            setFocusable(true);
            textPaint.setTypeface(CsHome.COND);
            textPaint.setColor(-593671);
            textPaint.setTextSize(TypedValue.applyDimension(2, 12.5f, context.getResources().getDisplayMetrics()));
            textPaint.setLetterSpacing(0.16f);
            textPaint.setShadowLayer(CsHome.dp(context, 4.0f), 0.0f, CsHome.dp(context, 1.0f), -268435456);
            textPaint2.setTypeface(CsHome.COND);
            textPaint2.setColor(CsHome.ACC_TEXT);
            textPaint2.setTextSize(TypedValue.applyDimension(2, 9.5f, context.getResources().getDisplayMetrics()));
            textPaint2.setLetterSpacing(0.22f);
            textPaint2.setShadowLayer(CsHome.dp(context, 3.0f), 0.0f, CsHome.dp(context, 1.0f), -268435456);
            paint.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.ADD));
            setLayerType(2, null);
        }

        void setNote(String str) {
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
            ofFloat.setDuration(f > this.press ? 90L : 420L);
            ofFloat.setInterpolator(new DecelerateInterpolator());
            ofFloat.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: ru.stalker.anomaly.CsHome$GameCard$$ExternalSyntheticLambda0
                @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                    CsHome.GameCard.this.m140lambda$animatePress$0$rustalkeranomalyCsHome$GameCard(valueAnimator);
                }
            });
            ofFloat.start();
        }

        /* renamed from: lambda$animatePress$0$ru-stalker-anomaly-CsHome$GameCard, reason: not valid java name */
        /* synthetic */ void m140lambda$animatePress$0$rustalkeranomalyCsHome$GameCard(ValueAnimator valueAnimator) {
            this.press = ((Float) valueAnimator.getAnimatedValue()).floatValue();
            invalidate();
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float dp = CsHome.dp(getContext(), 1.0f);
            float width = getWidth();
            float f = dp * 3.0f;
            this.r.set(dp, dp, width - dp, getHeight() - dp);
            this.clip.reset();
            this.clip.addRoundRect(this.r, f, f, Path.Direction.CW);
            canvas.save();
            canvas.clipPath(this.clip);
            float max = Math.max(this.r.width() / this.art.getWidth(), this.r.height() / this.art.getHeight()) * ((this.press * 0.04f) + 1.04f);
            float width2 = (this.art.getWidth() * max) / 2.0f;
            float height = (this.art.getHeight() * max) / 2.0f;
            canvas.drawBitmap(this.art, (Rect) null, new RectF(this.r.centerX() - width2, this.r.centerY() - height, this.r.centerX() + width2, this.r.centerY() + height), this.p);
            this.p.setShader(new LinearGradient(0.0f, this.r.top + (this.r.height() * 0.35f), 0.0f, this.r.bottom, 459529, -435748087, Shader.TileMode.CLAMP));
            canvas.drawRect(this.r, this.p);
            this.p.setShader(null);
            if (this.press > 0.0f) {
                Bitmap sel = CsHome.sel(getContext());
                this.add.setAlpha(Math.round(this.press * 200.0f));
                float f2 = 1.1f * width;
                float height2 = (sel.getHeight() * f2) / sel.getWidth();
                canvas.drawBitmap(sel, (Rect) null, new RectF((width - f2) / 2.0f, this.r.bottom - (0.62f * height2), (width + f2) / 2.0f, this.r.bottom + (height2 * 0.38f)), this.add);
            }
            canvas.restore();
            this.p.setStyle(Paint.Style.STROKE);
            this.p.setStrokeWidth(dp);
            this.p.setColor(CsHome.mix(1726912335, -1, this.press * 0.6f));
            canvas.drawRoundRect(this.r, f, f, this.p);
            this.p.setStrokeWidth(1.6f * dp);
            this.p.setColor(CsHome.mix(-856778929, -1, this.press));
            float f3 = dp * 8.0f;
            canvas.drawLine(this.r.left + f, this.r.top, this.r.left + f3 + f, this.r.top, this.p);
            canvas.drawLine(this.r.right - f, this.r.bottom, (this.r.right - f3) - f, this.r.bottom, this.p);
            this.p.setStyle(Paint.Style.FILL);
            float f4 = dp * 9.0f;
            String upperCase = Lang.t(this.title).toUpperCase(Locale.ROOT);
            float textSize = this.tp.getTextSize();
            float width3 = this.r.width() - (2.0f * f4);
            float measureText = this.tp.measureText(upperCase);
            if (measureText > width3) {
                this.tp.setTextSize((width3 * textSize) / measureText);
            }
            canvas.drawText(upperCase, this.r.left + f4, ((this.r.bottom - f4) - this.sp.getTextSize()) - f, this.tp);
            this.tp.setTextSize(textSize);
            canvas.drawText(Lang.t(this.note).toUpperCase(Locale.ROOT) + "  ›", this.r.left + f4, this.r.bottom - f4, this.sp);
        }
    }

    static final class CommunityCard extends View {
        private final Paint add;
        private int badge;
        private final TextPaint big;
        private final long born;
        private final TextPaint num;
        private int online;
        private final Paint p;
        private float press;
        private String right;
        private final TextPaint small;
        private String sub;

        CommunityCard(Context context) {
            super(context);
            this.p = new Paint(3);
            Paint paint = new Paint(2);
            this.add = paint;
            TextPaint textPaint = new TextPaint(1);
            this.big = textPaint;
            TextPaint textPaint2 = new TextPaint(1);
            this.small = textPaint2;
            TextPaint textPaint3 = new TextPaint(1);
            this.num = textPaint3;
            this.born = SystemClock.uptimeMillis();
            this.online = -1;
            this.sub = "СООБЩЕСТВО · КЛАНЫ · РЕЙТИНГ · ПОДАРКИ";
            this.right = "ОТКРЫТЬ";
            setClickable(true);
            setFocusable(true);
            DisplayMetrics displayMetrics = context.getResources().getDisplayMetrics();
            textPaint.setTypeface(CsHome.COND);
            textPaint.setColor(-527622);
            textPaint.setTextSize(TypedValue.applyDimension(2, 22.0f, displayMetrics));
            textPaint.setLetterSpacing(0.24f);
            textPaint.setShadowLayer(CsHome.dp(context, 9.0f), 0.0f, 0.0f, CsHome.ACC_GLOW);
            textPaint2.setTypeface(CsHome.COND);
            textPaint2.setColor(-6311751);
            textPaint2.setTextSize(TypedValue.applyDimension(2, 8.5f, displayMetrics));
            textPaint2.setLetterSpacing(0.2f);
            textPaint3.setTypeface(CsHome.COND);
            textPaint3.setColor(CsHome.ACC_TEXT);
            textPaint3.setTextSize(TypedValue.applyDimension(2, 17.0f, displayMetrics));
            textPaint3.setShadowLayer(CsHome.dp(context, 6.0f), 0.0f, 0.0f, CsHome.ACC_GLOW);
            paint.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.ADD));
            setLayerType(2, null);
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
            if (motionEvent.getAction() == 0) {
                animatePress(1.0f);
            } else if (motionEvent.getAction() == 1 || motionEvent.getAction() == 3) {
                animatePress(0.0f);
            }
            return super.onTouchEvent(motionEvent);
        }

        private void animatePress(float f) {
            ValueAnimator ofFloat = ValueAnimator.ofFloat(this.press, f);
            ofFloat.setDuration(f > this.press ? 90L : 420L);
            ofFloat.setInterpolator(new DecelerateInterpolator());
            ofFloat.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: ru.stalker.anomaly.CsHome$CommunityCard$$ExternalSyntheticLambda0
                @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                    CsHome.CommunityCard.this.m138lambda$animatePress$0$rustalkeranomalyCsHome$CommunityCard(valueAnimator);
                }
            });
            ofFloat.start();
        }

        /* renamed from: lambda$animatePress$0$ru-stalker-anomaly-CsHome$CommunityCard, reason: not valid java name */
        /* synthetic */ void m138lambda$animatePress$0$rustalkeranomalyCsHome$CommunityCard(ValueAnimator valueAnimator) {
            this.press = ((Float) valueAnimator.getAnimatedValue()).floatValue();
            invalidate();
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float f;
            float f2;
            float f3;
            float dp = CsHome.dp(getContext(), 1.0f);
            float width = getWidth();
            float height = getHeight();
            float uptimeMillis = (SystemClock.uptimeMillis() - this.born) / 1000.0f;
            Bitmap btn = CsHome.btn(getContext());
            CsHome.slice3(canvas, btn, width, height, this.p);
            double d = uptimeMillis;
            this.add.setAlpha(Math.round((((((float) Math.sin(1.5d * d)) * 0.5f) + 0.5f) * 40.0f) + 30.0f + (this.press * 120.0f)));
            CsHome.slice3(canvas, btn, width, height, this.add);
            if (this.press > 0.0f) {
                Bitmap sel = CsHome.sel(getContext());
                f = 1.0f;
                this.add.setAlpha(Math.round(this.press * 190.0f));
                float f4 = 0.95f * width;
                f3 = 2.0f;
                float f5 = height / 2.0f;
                float height2 = ((sel.getHeight() * f4) / sel.getWidth()) / 2.0f;
                f2 = 0.5f;
                canvas.drawBitmap(sel, (Rect) null, new RectF((width - f4) / 2.0f, f5 - height2, (f4 + width) / 2.0f, f5 + height2), this.add);
            } else {
                f = 1.0f;
                f2 = 0.5f;
                f3 = 2.0f;
            }
            float f6 = 32.0f * dp;
            float f7 = height / f3;
            float f8 = height * 0.24f;
            this.p.setStyle(Paint.Style.STROKE);
            float f9 = 1.4f * dp;
            this.p.setStrokeWidth(f9);
            this.p.setColor(-1427204273);
            canvas.drawCircle(f6, f7, f8, this.p);
            canvas.drawCircle(f6, f7, 0.55f * f8, this.p);
            this.p.setStyle(Paint.Style.FILL);
            this.p.setShader(new SweepGradient(f6, f7, new int[]{16777215, -1712416945, 16777215}, new float[]{0.0f, 0.12f, 0.13f}));
            canvas.save();
            canvas.rotate((uptimeMillis * 140.0f) % 360.0f, f6, f7);
            canvas.drawCircle(f6, f7, f8, this.p);
            canvas.restore();
            this.p.setShader(null);
            this.p.setColor(-1);
            canvas.drawCircle((0.35f * f8) + f6, f7 - (0.3f * f8), 1.8f * dp, this.p);
            canvas.drawCircle(f6 - (0.45f * f8), (f8 * 0.2f) + f7, f9, this.p);
            float f10 = 58.0f * dp;
            canvas.drawText(Lang.t("СТАЛКЕРЫ"), f10, (this.big.getTextSize() * 0.15f) + f7, this.big);
            canvas.drawText(Lang.t(this.online >= 0 ? "КЛАНЫ · РЕЙТИНГ · ПОДАРКИ" : this.sub), f10, (this.big.getTextSize() * 0.15f) + f7 + (this.small.getTextSize() * 1.6f), this.small);
            float f11 = width - (18.0f * dp);
            int i = this.online;
            if (i >= 0) {
                String valueOf = String.valueOf(i);
                float measureText = f11 - this.num.measureText(valueOf);
                float f12 = (dp * f) + f7;
                canvas.drawText(Lang.t(valueOf), measureText, f12, this.num);
                this.small.setColor(-6311751);
                String t = Lang.t("В ЗОНЕ");
                canvas.drawText(Lang.t(t), f11 - this.small.measureText(t), f12 + (this.small.getTextSize() * 1.5f), this.small);
                float sin = (((float) Math.sin(d * 3.0d)) * f2) + f2;
                this.p.setColor(-9510790);
                this.p.setAlpha(Math.round((sin * 135.0f) + 120.0f));
                canvas.drawCircle(measureText - (8.0f * dp), f7 - (this.num.getTextSize() * 0.32f), 3.0f * dp, this.p);
                this.p.setAlpha(255);
            } else {
                this.small.setColor(CsHome.ACC_TEXT);
                String str = Lang.t(this.right) + "  ›";
                canvas.drawText(Lang.t(str), f11 - this.small.measureText(str), f7 + (this.small.getTextSize() * 0.4f), this.small);
                this.small.setColor(-6311751);
            }
            int i2 = this.badge;
            if (i2 > 0) {
                String valueOf2 = i2 > 99 ? "99+" : String.valueOf(i2);
                float f13 = 9.0f * dp;
                this.p.setColor(-1750982);
                float f14 = dp * 14.0f;
                float f15 = width - f14;
                canvas.drawCircle(f15, f14, f13, this.p);
                this.small.setColor(-1);
                canvas.drawText(Lang.t(valueOf2), f15 - (this.small.measureText(valueOf2) / f3), f14 + (this.small.getTextSize() * 0.36f), this.small);
                this.small.setColor(-6311751);
            }
            postInvalidateDelayed(40L);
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
        final int i = 0;
        while (i < strArr.length) {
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
            i++;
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
            boolean z2 = i;
            dialog = dialog2;
            addDialogAction(linearLayout5, dialog, str4, null, false, z2);
            z = z2;
        } else {
            linearLayout2 = linearLayout4;
            z = i;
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
        private final Paint add;
        private final RectF r;
        private float sel;

        GlowLink(Context context, String str) {
            super(context);
            Paint paint = new Paint(2);
            this.add = paint;
            this.r = new RectF();
            setText(str);
            setAllCaps(true);
            setTypeface(CsHome.COND);
            setTextSize(2, 15.0f);
            setLetterSpacing(0.14f);
            setTextColor(-5326916);
            setGravity(17);
            setIncludeFontPadding(false);
            setClickable(true);
            setShadowLayer(CsHome.dp(context, 4.0f), 0.0f, CsHome.dp(context, 1.0f), -268435456);
            paint.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.ADD));
            setLayerType(2, null);
        }

        @Override // android.widget.TextView, android.view.View
        public boolean onTouchEvent(MotionEvent motionEvent) {
            if (motionEvent.getAction() == 0) {
                animateSel(1.0f, 110L);
            } else if (motionEvent.getAction() == 1 || motionEvent.getAction() == 3) {
                animateSel(0.0f, 520L);
            }
            return super.onTouchEvent(motionEvent);
        }

        private void animateSel(float f, long j) {
            ValueAnimator ofFloat = ValueAnimator.ofFloat(this.sel, f);
            ofFloat.setDuration(j);
            ofFloat.setInterpolator(new DecelerateInterpolator());
            ofFloat.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: ru.stalker.anomaly.CsHome$GlowLink$$ExternalSyntheticLambda0
                @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                    CsHome.GlowLink.this.m142lambda$animateSel$0$rustalkeranomalyCsHome$GlowLink(valueAnimator);
                }
            });
            ofFloat.start();
        }

        /* renamed from: lambda$animateSel$0$ru-stalker-anomaly-CsHome$GlowLink, reason: not valid java name */
        /* synthetic */ void m142lambda$animateSel$0$rustalkeranomalyCsHome$GlowLink(ValueAnimator valueAnimator) {
            float floatValue = ((Float) valueAnimator.getAnimatedValue()).floatValue();
            this.sel = floatValue;
            setTextColor(CsHome.mix(-5326916, -529921, floatValue));
            setShadowLayer(CsHome.dp(getContext(), (this.sel * 8.0f) + 4.0f), 0.0f, 0.0f, CsHome.mix(-268435456, CsHome.ACC_GLOW, this.sel));
            invalidate();
        }

        @Override // android.widget.TextView, android.view.View
        protected void onDraw(Canvas canvas) {
            if (this.sel > 0.01f) {
                Bitmap sel = CsHome.sel(getContext());
                float width = getWidth();
                float height = getHeight();
                float f = 1.15f * width;
                float max = Math.max(1.6f * height, (sel.getHeight() * f) / sel.getWidth());
                float f2 = height / 2.0f;
                float f3 = max / 2.0f;
                this.r.set((width - f) / 2.0f, f2 - f3, (width + f) / 2.0f, f2 + f3);
                this.add.setAlpha(Math.round(this.sel * 230.0f));
                canvas.drawBitmap(sel, (Rect) null, this.r, this.add);
            }
            super.onDraw(canvas);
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
            this.p.setColor(-233830376);
            canvas.drawRoundRect(this.r, f3, f3, this.p);
            boolean equals = "rus".equals(this.lang);
            this.r.set(equals ? f2 : (dp * 0.5f) + f, f2, equals ? f - (dp * 0.5f) : width - f2, height - f2);
            this.p.setShader(new LinearGradient(0.0f, this.r.top, 0.0f, this.r.bottom, -12376, -2065365, Shader.TileMode.CLAMP));
            float f6 = 0.7f * f3;
            canvas.drawRoundRect(this.r, f6, f6, this.p);
            this.p.setShader(null);
            this.p.setStyle(Paint.Style.STROKE);
            this.p.setStrokeWidth(1.6f * dp);
            this.p.setColor(-18821);
            this.r.set(dp, dp, f4, f5);
            canvas.drawRoundRect(this.r, f3, f3, this.p);
            this.p.setStyle(Paint.Style.FILL);
            this.p.setTextSize(0.5f * height);
            Paint.FontMetrics fontMetrics = this.p.getFontMetrics();
            float f7 = (height / 2.0f) - ((fontMetrics.ascent + fontMetrics.descent) / 2.0f);
            this.p.setColor(equals ? -14741242 : CsHome.ICE);
            canvas.drawText("RU", f / 2.0f, f7, this.p);
            this.p.setColor(equals ? CsHome.ICE : -14741242);
            canvas.drawText("EN", f * 1.5f, f7, this.p);
        }
    }

    static FrameLayout build(Context context, Hud hud, final Actions actions, String str, int i, final String str2, String str3, int i2, final String str4) {
        FrameLayout frameLayout = new FrameLayout(context);
        frameLayout.setClipChildren(false);
        View view = new View(context);
        view.setBackground(new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT, new int[]{-1207631353, 1879376391, 268763655, 328199}));
        frameLayout.addView(view, new FrameLayout.LayoutParams(-1, -1));
        View view2 = new View(context);
        view2.setBackground(new GradientDrawable(GradientDrawable.Orientation.BOTTOM_TOP, new int[]{-804978169, 328199}));
        frameLayout.addView(view2, new FrameLayout.LayoutParams(-1, Math.round(dp(context, 90.0f)), 80));
        FrameLayout frameLayout2 = new FrameLayout(context);
        frameLayout2.setClipChildren(false);
        frameLayout2.setClipToPadding(false);
        frameLayout.addView(frameLayout2, new FrameLayout.LayoutParams(Math.round(dp(context, 800.0f)), Math.round(dp(context, 400.0f)), 17));
        ImageView imageView = new ImageView(context);
        imageView.setImageResource(resLogo());
        imageView.setAdjustViewBounds(true);
        imageView.setScaleType(ImageView.ScaleType.FIT_CENTER);
        put(frameLayout2, imageView, 33.0f, 12.0f, 250.0f, 96.0f);
        ObjectAnimator ofFloat = ObjectAnimator.ofFloat(imageView, (Property<ImageView, Float>) View.ALPHA, 0.9f, 1.0f);
        ofFloat.setDuration(3200L);
        ofFloat.setRepeatMode(2);
        ofFloat.setRepeatCount(-1);
        ofFloat.start();
        GlowButton glowButton = new GlowButton(context, "Играть");
        glowButton.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.CsHome$$ExternalSyntheticLambda1
            @Override // android.view.View.OnClickListener
            public final void onClick(View view3) {
                CsHome.Actions.this.play();
            }
        });
        hud.play = glowButton;
        put(frameLayout2, glowButton, 34.0f, 116.0f, 248.0f, 50.0f);
        GlowButton glowButton2 = new GlowButton(context, "Дать доступ");
        glowButton2.setTextSize(2, 16.0f);
        glowButton2.setLetterSpacing(0.22f);
        glowButton2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.CsHome$$ExternalSyntheticLambda8
            @Override // android.view.View.OnClickListener
            public final void onClick(View view3) {
                CsHome.Actions.this.perm();
            }
        });
        glowButton2.setVisibility(8);
        hud.permButton = glowButton2;
        put(frameLayout2, glowButton2, 34.0f, 116.0f, 248.0f, 50.0f);
        GlowButton glowButton3 = new GlowButton(context, "Сетевая игра");
        glowButton3.setTextSize(2, 14.0f);
        glowButton3.setLetterSpacing(0.22f);
        glowButton3.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.CsHome$$ExternalSyntheticLambda9
            @Override // android.view.View.OnClickListener
            public final void onClick(View view3) {
                CsHome.Actions.this.mp();
            }
        });
        hud.mp = glowButton3;
        float f = 14.0f;
        put(frameLayout2, glowButton3, 34.0f, 172.0f, 248.0f, 36.0f);
        BetaBadge betaBadge = new BetaBadge(context, ru.stalker.soc.R.drawable.anomaly__beta_tag);
        betaBadge.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.CsHome$$ExternalSyntheticLambda10
            @Override // android.view.View.OnClickListener
            public final void onClick(View view3) {
                CsHome.Actions.this.mp();
            }
        });
        put(frameLayout2, betaBadge, 286.0f, 170.0f, 108.0f, 32.0f);
        GlowButton glowButton4 = new GlowButton(context, "Магазин");
        glowButton4.setTextSize(2, 12.5f);
        glowButton4.setLetterSpacing(0.2f);
        glowButton4.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.CsHome$$ExternalSyntheticLambda11
            @Override // android.view.View.OnClickListener
            public final void onClick(View view3) {
                CsHome.Actions.this.shop();
            }
        });
        hud.shop = glowButton4;
        put(frameLayout2, glowButton4, 34.0f, 214.0f, 119.0f, 36.0f);
        GlowButton glowButton5 = new GlowButton(context, "Пожертвовать");
        glowButton5.setTextSize(2, 12.5f);
        glowButton5.setLetterSpacing(0.12f);
        glowButton5.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.CsHome$$ExternalSyntheticLambda12
            @Override // android.view.View.OnClickListener
            public final void onClick(View view3) {
                CsHome.Actions.this.donate();
            }
        });
        hud.give = glowButton5;
        hud.donate = glowButton5;
        put(frameLayout2, glowButton5, 163.0f, 214.0f, 119.0f, 36.0f);
        String[] strArr = {"Настройки", "Моды"};
        int[] iArr = {0, 4};
        int i3 = 0;
        while (i3 < 2) {
            GlowLink glowLink = new GlowLink(context, strArr[i3]);
            glowLink.setTextSize(2, f);
            final int i4 = iArr[i3];
            glowLink.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.CsHome$$ExternalSyntheticLambda13
                @Override // android.view.View.OnClickListener
                public final void onClick(View view3) {
                    CsHome.Actions.this.menu(i4);
                }
            });
            hud.menu[i3] = glowLink;
            float f2 = 260.0f + (i3 * 30.0f);
            int i5 = i3;
            put(frameLayout2, glowLink, 48.0f, f2, 220.0f, 24.0f);
            if (i5 < 1) {
                put(frameLayout2, new Sep(context), 58.0f, f2 + 25.0f, 200.0f, 6.0f);
            }
            i3 = i5 + 1;
            f = 14.0f;
        }
        LinearLayout linearLayout = new LinearLayout(context);
        linearLayout.setOrientation(1);
        linearLayout.setGravity(1);
        Typeface typeface = COND;
        hud.perm = label(context, "Нужен доступ к файлам, чтобы читать архивы игры", 10.0f, -26006, typeface, 0.02f);
        hud.status = label(context, "", 10.0f, ICE, typeface, 0.02f);
        hud.info = label(context, "", 9.5f, -26006, COND_REG, 0.02f);
        TextView[] textViewArr = {hud.perm, hud.status, hud.info};
        for (int i6 = 0; i6 < 3; i6++) {
            TextView textView = textViewArr[i6];
            textView.setGravity(1);
            textView.setMaxLines(1);
            textView.setEllipsize(TextUtils.TruncateAt.END);
            textView.setVisibility(8);
            linearLayout.addView(textView, new LinearLayout.LayoutParams(-1, -2));
        }
        put(frameLayout2, linearLayout, 8.0f, 334.0f, 300.0f, -1.0f);
        Typeface typeface2 = COND;
        hud.place = label(context, "", 12.0f, -1516306, typeface2, 0.38f);
        hud.place.setGravity(8388613);
        hud.place.setSingleLine(true);
        put(frameLayout2, hud.place, 470.0f, 18.0f, 300.0f, -1.0f);
        hud.sub = label(context, "", 10.0f, -4010283, COND_REG, 0.08f);
        hud.sub.setGravity(8388613);
        hud.sub.setSingleLine(true);
        put(frameLayout2, hud.sub, 470.0f, 36.0f, 300.0f, -1.0f);
        TextView label = label(context, "ЯЗЫК", 10.0f, ICE, typeface2, 0.3f);
        label.setGravity(8388629);
        put(frameLayout2, label, 558.0f, 56.0f, 106.0f, 30.0f);
        hud.lang = new LangToggle(context);
        LangToggle langToggle = hud.lang;
        Objects.requireNonNull(actions);
        langToggle.setListener(new LangToggle.Listener() { // from class: ru.stalker.anomaly.CsHome$$ExternalSyntheticLambda14
            @Override // ru.stalker.anomaly.CsHome.LangToggle.Listener
            public final void pick(String str5) {
                CsHome.Actions.this.language(str5);
            }
        });
        put(frameLayout2, hud.lang, 670.0f, 56.0f, 100.0f, 30.0f);
        hud.community = new CommunityCard(context);
        hud.community.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.CsHome$$ExternalSyntheticLambda15
            @Override // android.view.View.OnClickListener
            public final void onClick(View view3) {
                CsHome.Actions.this.social();
            }
        });
        put(frameLayout2, hud.community, 460.0f, 150.0f, 310.0f, 66.0f);
        hud.banner = label(context, "", 10.5f, ACC_TEXT, typeface2, 0.02f);
        hud.banner.setGravity(8388613);
        hud.banner.setMaxLines(2);
        hud.banner.setEllipsize(TextUtils.TruncateAt.END);
        hud.banner.setVisibility(8);
        put(frameLayout2, hud.banner, 460.0f, 112.0f, 310.0f, -1.0f);
        TextView label2 = label(context, "ДРУГИЕ ЧАСТИ", 9.0f, -6310978, typeface2, 0.34f);
        label2.setGravity(8388613);
        put(frameLayout2, label2, 470.0f, 224.0f, 300.0f, -1.0f);
        hud.soc = new GameCard(context, i, str, "Скачать");
        hud.soc.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.CsHome$$ExternalSyntheticLambda16
            @Override // android.view.View.OnClickListener
            public final void onClick(View view3) {
                CsHome.Actions.this.game(str2);
            }
        });
        put(frameLayout2, hud.soc, 460.0f, 238.0f, 150.0f, 92.0f);
        hud.cop = new GameCard(context, i2, str3, "Скачать");
        hud.cop.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.CsHome$$ExternalSyntheticLambda2
            @Override // android.view.View.OnClickListener
            public final void onClick(View view3) {
                CsHome.Actions.this.game(str4);
            }
        });
        put(frameLayout2, hud.cop, 620.0f, 238.0f, 150.0f, 92.0f);
        put(frameLayout2, new Sep(context), 30.0f, 349.0f, 740.0f, 6.0f);
        hud.version = label(context, "", 10.0f, -6310978, typeface2, 0.2f);
        hud.version.setSingleLine(true);
        hud.version.setAllCaps(true);
        hud.version.setGravity(16);
        put(frameLayout2, hud.version, 30.0f, 358.0f, 260.0f, 30.0f);
        GlowButton glowButton6 = new GlowButton(context, "Обновить");
        glowButton6.setTextSize(2, 11.0f);
        glowButton6.setLetterSpacing(0.16f);
        glowButton6.setVisibility(8);
        glowButton6.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.CsHome$$ExternalSyntheticLambda3
            @Override // android.view.View.OnClickListener
            public final void onClick(View view3) {
                CsHome.Actions.this.update();
            }
        });
        hud.update = glowButton6;
        put(frameLayout2, glowButton6, 26.0f, 357.0f, 196.0f, 32.0f);
        TextView label3 = label(context, "stalker-mobile.ru", 11.0f, -1516306, typeface2, 0.14f);
        label3.setAllCaps(true);
        label3.setGravity(16);
        label3.setCompoundDrawables(new GlobeDrawable(context, ACC_TEXT), null, null, null);
        label3.setCompoundDrawablePadding(Math.round(dp(context, 7.0f)));
        label3.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.CsHome$$ExternalSyntheticLambda4
            @Override // android.view.View.OnClickListener
            public final void onClick(View view3) {
                CsHome.Actions.this.site();
            }
        });
        hud.site = label3;
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-2, Math.round(dp(context, 30.0f)), 49);
        layoutParams.topMargin = Math.round(dp(context, 358.0f));
        frameLayout2.addView(label3, layoutParams);
        TextView label4 = label(context, "", 8.0f, -4929842, typeface2, 0.05f);
        SpannableStringBuilder spannableStringBuilder = new SpannableStringBuilder("ПОДПИШИТЕСЬ ОБЯЗАТЕЛЬНО\n");
        spannableStringBuilder.setSpan(new ForegroundColorSpan(-527623), 0, spannableStringBuilder.length() - 1, 0);
        spannableStringBuilder.setSpan(new RelativeSizeSpan(1.1f), 0, spannableStringBuilder.length() - 1, 0);
        spannableStringBuilder.append((CharSequence) "при блокировке там будут ссылки и обновления");
        label4.setText(spannableStringBuilder);
        label4.setGravity(17);
        label4.setLineSpacing(0.0f, 1.05f);
        label4.setMaxLines(2);
        put(frameLayout2, label4, 554.0f, 332.0f, 220.0f, -1.0f);
        GlowButton socialButton = socialButton(context, "Телеграм", context.getDrawable(ru.stalker.soc.R.drawable.anomaly__ic_telegram));
        socialButton.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.CsHome$$ExternalSyntheticLambda5
            @Override // android.view.View.OnClickListener
            public final void onClick(View view3) {
                CsHome.Actions.this.news();
            }
        });
        hud.tg = socialButton;
        hud.news = socialButton;
        put(frameLayout2, socialButton, 554.0f, 357.0f, 108.0f, 32.0f);
        GlowButton socialButton2 = socialButton(context, "ВКонтакте", new VkIcon());
        socialButton2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.CsHome$$ExternalSyntheticLambda6
            @Override // android.view.View.OnClickListener
            public final void onClick(View view3) {
                CsHome.Actions.this.vk();
            }
        });
        put(frameLayout2, socialButton2, 666.0f, 357.0f, 108.0f, 32.0f);
        hud.google = new GoogleChip(context);
        hud.google.view.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.CsHome$$ExternalSyntheticLambda7
            @Override // android.view.View.OnClickListener
            public final void onClick(View view3) {
                CsHome.Actions.this.google();
            }
        });
        put(frameLayout2, hud.google.view, 474.0f, 357.0f, 76.0f, 32.0f);
        hud.beta = hud.version;
        hud.clock = label(context, "", 1.0f, 0, typeface2, 0.0f);
        hud.tag = label(context, "", 1.0f, 0, typeface2, 0.0f);
        hud.tagline = label(context, "", 1.0f, 0, typeface2, 0.0f);
        hud.summary = new Summary(context);
        return frameLayout;
    }
}
