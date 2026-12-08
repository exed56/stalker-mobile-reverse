package ru.stalker.cs;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BlurMaskFilter;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.ColorMatrix;
import android.graphics.ColorMatrixColorFilter;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.RadialGradient;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.drawable.Drawable;
import android.os.SystemClock;
import android.text.TextPaint;
import android.view.MotionEvent;
import android.view.View;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Random;
import org.json.JSONObject;

/* loaded from: classes.dex */
final class LiveArt {
    static final int AMBER = -30178;
    static final int AMBER_HI = -19641;
    static final int CREAM = -923953;
    static final int DIM = -5792634;
    static final int GOLD = -868018;
    static final int INK = -15594232;
    static final int RED = -2084309;
    static final int RED_HI = -42424;
    static final String[] SKILL_KEYS = {"aim", "tough", "tactic", "charm"};
    static final String[] SKILL_ICONS = {"aim", "shield", "binoc", "talk"};

    private LiveArt() {
    }

    static Bitmap bmp(Context context, String str) {
        return SocialArt.res(context, "lv_" + str);
    }

    static float px(Context context, float f) {
        return f * context.getResources().getDisplayMetrics().density;
    }

    static void cover(Canvas canvas, Bitmap bitmap, RectF rectF, float f, Paint paint) {
        if (bitmap == null) {
            return;
        }
        float max = Math.max(rectF.width() / bitmap.getWidth(), rectF.height() / bitmap.getHeight());
        float width = rectF.width() / max;
        float height = rectF.height() / max;
        float width2 = (bitmap.getWidth() - width) / 2.0f;
        float height2 = (bitmap.getHeight() - height) * f;
        canvas.drawBitmap(bitmap, new Rect(Math.round(width2), Math.round(height2), Math.round(width2 + width), Math.round(height2 + height)), rectF, paint);
    }

    static void plate(Canvas canvas, Bitmap bitmap, RectF rectF, float f, Paint paint) {
        if (bitmap == null) {
            return;
        }
        int width = bitmap.getWidth();
        int height = bitmap.getHeight();
        int round = Math.round(width * f);
        float min = Math.min(round * (rectF.height() / height), rectF.width() / 2.0f);
        canvas.drawBitmap(bitmap, new Rect(0, 0, round, height), new RectF(rectF.left, rectF.top, rectF.left + min, rectF.bottom), paint);
        int i = width - round;
        canvas.drawBitmap(bitmap, new Rect(round, 0, i, height), new RectF(rectF.left + min, rectF.top, rectF.right - min, rectF.bottom), paint);
        canvas.drawBitmap(bitmap, new Rect(i, 0, width, height), new RectF(rectF.right - min, rectF.top, rectF.right, rectF.bottom), paint);
    }

    static void nine(Canvas canvas, Bitmap bitmap, RectF rectF, float f, float f2, Paint paint) {
        if (bitmap == null) {
            return;
        }
        int width = bitmap.getWidth();
        int height = bitmap.getHeight();
        int round = Math.round(width * f);
        int round2 = Math.round(height * f);
        float min = Math.min(round * f2, rectF.width() / 2.0f);
        float min2 = Math.min(round2 * f2, rectF.height() / 2.0f);
        int[] iArr = {0, round, width - round, width};
        int[] iArr2 = {0, round2, height - round2, height};
        float[] fArr = {rectF.left, rectF.left + min, rectF.right - min, rectF.right};
        float[] fArr2 = {rectF.top, rectF.top + min2, rectF.bottom - min2, rectF.bottom};
        for (int i = 0; i < 3; i++) {
            int i2 = 0;
            while (i2 < 3) {
                int i3 = i + 1;
                int i4 = i2 + 1;
                canvas.drawBitmap(bitmap, new Rect(iArr[i], iArr2[i2], iArr[i3], iArr2[i4]), new RectF(fArr[i], fArr2[i2], fArr[i3], fArr2[i4]), paint);
                i2 = i4;
            }
        }
    }

    static String styleName(String str) {
        if (str == null) {
            str = "";
        }
        str.hashCode();
        switch (str) {
            case "hunter":
                return "ОХОТНИК";
            case "raider":
                return "РЕЙДЕР";
            case "rookie":
                return "НОВИЧОК";
            case "sniper":
                return "СНАЙПЕР";
            case "trader":
                return "ДЕЛЕЦ";
            case "assault":
                return "ШТУРМОВИК";
            case "drunk":
                return "ВЕСЕЛЬЧАК";
            case "ghost":
                return "ТИХОНЯ";
            default:
                return "БЫВАЛЫЙ";
        }
    }

    static String icon(String str) {
        if (str == null) {
            str = "";
        }
        str.hashCode();
        switch (str) {
            case "hunter":
                return "binoc";
            case "raider":
            case "assault":
                return "skull";
            case "sniper":
                return "aim";
            case "trader":
                return "hand";
            case "ghost":
                return "mask";
            default:
                return "shield";
        }
    }

    static String stars(double d, int i) {
        if (i <= 0 || d <= 0.0d) {
            return "нет оценок";
        }
        return "★ " + String.format(Locale.US, "%.1f", Double.valueOf(d)).replace('.', ',') + " (" + i + ")";
    }

    static String who(JSONObject jSONObject) {
        if (jSONObject == null) {
            return "Сталкер";
        }
        String str = "";
        String optString = jSONObject.optString("tag", "");
        String optString2 = jSONObject.optString("nick");
        if (!optString.isEmpty() && !"null".equals(optString)) {
            str = " [" + optString + "]";
        }
        return optString2 + str;
    }

    static final class Plate extends View {
        int badge;
        private Bitmap bg;
        private Bitmap coin;
        private boolean down;
        private Bitmap ic;
        String kind;
        String label;
        private final Paint p;
        int price;
        boolean pulse;
        String sub;
        private float textDp;
        private final TextPaint tp;

        Plate(Context context, String str, String str2) {
            super(context);
            this.price = -1;
            this.p = new Paint(3);
            TextPaint textPaint = new TextPaint(1);
            this.tp = textPaint;
            this.textDp = 17.0f;
            this.kind = str;
            this.label = str2;
            this.bg = LiveArt.bmp(context, "btn_" + str);
            this.coin = LiveArt.bmp(context, "coin");
            setClickable(true);
            textPaint.setTypeface(SocialArt.COND);
        }

        Plate icon(String str) {
            this.ic = LiveArt.bmp(getContext(), "ic_" + str);
            return this;
        }

        void reload() {
            this.bg = LiveArt.bmp(getContext(), "btn_" + this.kind);
            invalidate();
        }

        Plate size(float f) {
            this.textDp = f;
            return this;
        }

        Plate price(int i) {
            this.price = i;
            invalidate();
            return this;
        }

        @Override // android.view.View
        public boolean onTouchEvent(MotionEvent motionEvent) {
            if (!isEnabled()) {
                return false;
            }
            int actionMasked = motionEvent.getActionMasked();
            if (actionMasked == 0) {
                this.down = true;
                invalidate();
            } else if (actionMasked == 1 || actionMasked == 3) {
                this.down = false;
                invalidate();
            }
            return super.onTouchEvent(motionEvent);
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            String str;
            Bitmap bitmap;
            String str2;
            float width = getWidth();
            float height = getHeight();
            float px = LiveArt.px(getContext(), 1.0f);
            this.p.setAlpha(isEnabled() ? this.down ? 200 : 255 : 120);
            if (this.pulse) {
                float sin = (float) ((Math.sin(((System.currentTimeMillis() % 1400) / 1400.0f) * 3.141592653589793d * 2.0d) * 0.5d) + 0.5d);
                Paint paint = new Paint(1);
                paint.setColor(LiveArt.RED);
                paint.setAlpha((int) ((sin * 80.0f) + 60.0f));
                paint.setMaskFilter(new BlurMaskFilter(LiveArt.px(getContext(), 10.0f), BlurMaskFilter.Blur.NORMAL));
                float f = 4.0f * px;
                RectF rectF = new RectF(f, f, width - f, height - f);
                float f2 = 6.0f * px;
                canvas.drawRoundRect(rectF, f2, f2, paint);
                postInvalidateDelayed(50L);
            }
            boolean z = this.down;
            LiveArt.plate(canvas, this.bg, new RectF(0.0f, z ? px : 0.0f, width, (z ? px : 0.0f) + height), 0.09f, this.p);
            float px2 = LiveArt.px(getContext(), this.textDp);
            this.tp.setTextSize(px2);
            this.tp.setColor("steel".equals(this.kind) ? LiveArt.AMBER_HI : "amber".equals(this.kind) ? LiveArt.INK : LiveArt.CREAM);
            this.tp.setShadowLayer(px * 2.0f, 0.0f, px, "amber".equals(this.kind) ? 1728053247 : -872415232);
            this.tp.setLetterSpacing(0.04f);
            float f3 = this.ic != null ? (height * 0.42f) + (px * 8.0f) : 0.0f;
            String str3 = this.label;
            float f4 = (this.sub != null || this.price >= 0) ? height * 0.2f : 0.0f;
            float f5 = 0.78f * width;
            float f6 = f5 - f3;
            float min = Math.min(px2, height * (f4 > 0.0f ? 0.36f : 0.42f));
            this.tp.setTextSize(min);
            while (this.tp.measureText(str3) > f6 && min > LiveArt.px(getContext(), 8.0f)) {
                min *= 0.94f;
                this.tp.setTextSize(min);
            }
            float measureText = (((width - this.tp.measureText(str3)) - f3) / 2.0f) + f3;
            float f7 = height / 2.0f;
            float f8 = f4 * 0.45f;
            float f9 = (f7 - f8) + (0.35f * min);
            if (!this.down) {
                px = 0.0f;
            }
            float f10 = f9 + px;
            if (this.ic != null) {
                float f11 = height * 0.42f;
                float f12 = measureText - f3;
                float f13 = f11 / 2.0f;
                RectF rectF2 = new RectF(f12, (f7 - f13) - f8, f11 + f12, (f7 + f13) - f8);
                Paint paint2 = new Paint(3);
                if ("amber".equals(this.kind)) {
                    paint2.setColorFilter(new ColorMatrixColorFilter(dark()));
                }
                canvas.drawBitmap(this.ic, (Rect) null, rectF2, paint2);
            }
            canvas.drawText(str3, measureText, f10, this.tp);
            if (this.sub != null || this.price >= 0) {
                TextPaint textPaint = new TextPaint(this.tp);
                textPaint.setTextSize(0.7f * min);
                textPaint.setLetterSpacing(0.02f);
                if ("amber".equals(this.kind)) {
                    textPaint.setColor(-16120318);
                    textPaint.clearShadowLayer();
                    textPaint.setTypeface(SocialArt.COND);
                }
                int i = this.price;
                if (i >= 0) {
                    String fmt = ShopPage.fmt(i);
                    String str4 = this.sub;
                    if (str4 != null) {
                        str2 = "  " + str4;
                    } else {
                        str2 = "";
                    }
                    str = fmt + str2;
                } else {
                    str = this.sub;
                }
                while (true) {
                    if (textPaint.measureText(str) + (this.price >= 0 ? min * 0.8f : 0.0f) <= f5 || textPaint.getTextSize() <= LiveArt.px(getContext(), 7.0f)) {
                        break;
                    } else {
                        textPaint.setTextSize(textPaint.getTextSize() * 0.94f);
                    }
                }
                float measureText2 = textPaint.measureText(str);
                int i2 = this.price;
                float f14 = (width - (measureText2 + (i2 >= 0 ? min * 0.8f : 0.0f))) / 2.0f;
                float f15 = f10 + (min * 0.85f);
                if (i2 >= 0 && (bitmap = this.coin) != null) {
                    float f16 = 0.66f * min;
                    canvas.drawBitmap(bitmap, (Rect) null, new RectF(f14, f15 - (0.85f * f16), f14 + f16, (f16 * 0.15f) + f15), this.p);
                    f14 += min * 0.8f;
                }
                canvas.drawText(str, f14, f15, textPaint);
            }
            if (this.badge > 0) {
                float f17 = height * 0.2f;
                Paint paint3 = new Paint(1);
                paint3.setColor(LiveArt.RED);
                float f18 = width - (1.4f * f17);
                float f19 = 1.3f * f17;
                canvas.drawCircle(f18, f19, f17, paint3);
                TextPaint textPaint2 = new TextPaint(1);
                textPaint2.setTypeface(SocialArt.COND);
                textPaint2.setColor(-1);
                textPaint2.setTextSize(1.2f * f17);
                textPaint2.setTextAlign(Paint.Align.CENTER);
                canvas.drawText(String.valueOf(Math.min(99, this.badge)), f18, f19 + (f17 * 0.42f), textPaint2);
            }
        }

        private static ColorMatrix dark() {
            ColorMatrix colorMatrix = new ColorMatrix();
            colorMatrix.setScale(0.12f, 0.08f, 0.05f, 1.0f);
            return colorMatrix;
        }
    }

    static final class Portrait extends View {
        int avatar;
        boolean gold;
        private final Paint p;
        boolean red;
        String stamp;

        Portrait(Context context) {
            super(context);
            this.avatar = 1;
            this.p = new Paint(3);
        }

        Portrait of(JSONObject jSONObject) {
            this.avatar = jSONObject != null ? jSONObject.optInt("portrait", 1) : 1;
            invalidate();
            return this;
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float width = getWidth();
            float height = getHeight();
            float min = Math.min(width, height);
            RectF rectF = new RectF((width - min) / 2.0f, (height - min) / 2.0f, (width + min) / 2.0f, (height + min) / 2.0f);
            if (this.red) {
                Paint paint = new Paint(1);
                float f = min * 0.7f;
                paint.setShader(new RadialGradient(rectF.centerX(), rectF.centerY(), f, -1713360341, 14692907, Shader.TileMode.CLAMP));
                canvas.drawCircle(rectF.centerX(), rectF.centerY(), f, paint);
            }
            float f2 = 0.07f * min;
            RectF rectF2 = new RectF(rectF.left + f2, rectF.top + f2, rectF.right - f2, rectF.bottom - f2);
            Bitmap avatar = SocialArt.avatar(getContext(), this.avatar);
            if (avatar != null) {
                LiveArt.cover(canvas, avatar, rectF2, 0.2f, this.p);
            }
            Paint paint2 = new Paint();
            paint2.setShader(new LinearGradient(0.0f, rectF2.top, 0.0f, rectF2.bottom, 0, this.red ? -2009071616 : 1711276032, Shader.TileMode.CLAMP));
            canvas.drawRect(rectF2, paint2);
            Bitmap bmp = LiveArt.bmp(getContext(), this.gold ? "frame_gold" : "frame_portrait");
            if (bmp != null) {
                canvas.drawBitmap(bmp, (Rect) null, rectF, this.p);
            }
            if (this.stamp != null) {
                Bitmap bmp2 = LiveArt.bmp(getContext(), "stamp_" + this.stamp);
                if (bmp2 != null) {
                    float f3 = 0.9f * min;
                    float height2 = (bmp2.getHeight() * f3) / bmp2.getWidth();
                    float f4 = f3 / 2.0f;
                    float f5 = min * 0.06f;
                    canvas.drawBitmap(bmp2, (Rect) null, new RectF(rectF.centerX() - f4, (rectF.bottom - height2) - f5, rectF.centerX() + f4, rectF.bottom - f5), this.p);
                }
            }
        }
    }

    static final class Poster extends View {
        boolean legend;
        private final Paint p;
        int sum;
        private final TextPaint tp;
        JSONObject who;

        Poster(Context context) {
            super(context);
            this.p = new Paint(3);
            TextPaint textPaint = new TextPaint(1);
            this.tp = textPaint;
            textPaint.setTypeface(SocialArt.COND);
            setClickable(true);
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            Canvas canvas2;
            float width = getWidth();
            float height = getHeight();
            Bitmap bmp = LiveArt.bmp(getContext(), "poster");
            RectF rectF = new RectF(0.0f, 0.0f, width, height);
            if (this.legend) {
                Paint paint = new Paint(1);
                paint.setColor(LiveArt.GOLD);
                paint.setAlpha(110);
                paint.setMaskFilter(new BlurMaskFilter(LiveArt.px(getContext(), 8.0f), BlurMaskFilter.Blur.NORMAL));
                canvas2 = canvas;
                canvas2.drawRect(LiveArt.px(getContext(), 3.0f), LiveArt.px(getContext(), 3.0f), width - LiveArt.px(getContext(), 3.0f), height - LiveArt.px(getContext(), 3.0f), paint);
            } else {
                canvas2 = canvas;
            }
            if (bmp != null) {
                canvas2.drawBitmap(bmp, (Rect) null, rectF, this.p);
            }
            float f = 0.075f * height;
            RectF rectF2 = new RectF(0.11f * width, f, 0.89f * width, 0.575f * height);
            Context context = getContext();
            JSONObject jSONObject = this.who;
            Bitmap avatar = SocialArt.avatar(context, jSONObject != null ? jSONObject.optInt("portrait", 1) : 1);
            Paint paint2 = new Paint(2);
            ColorMatrix colorMatrix = new ColorMatrix();
            colorMatrix.setSaturation(0.35f);
            paint2.setColorFilter(new ColorMatrixColorFilter(colorMatrix));
            if (avatar != null) {
                LiveArt.cover(canvas2, avatar, rectF2, 0.15f, paint2);
            }
            Paint paint3 = new Paint();
            paint3.setShader(new LinearGradient(0.0f, rectF2.top, 0.0f, rectF2.bottom, 570425344, 1997022000, Shader.TileMode.CLAMP));
            canvas2.drawRect(rectF2, paint3);
            this.tp.setColor(-15851222);
            this.tp.setTextAlign(Paint.Align.CENTER);
            this.tp.setTextSize(f);
            JSONObject jSONObject2 = this.who;
            String optString = jSONObject2 == null ? "" : jSONObject2.optString("nick");
            while (this.tp.measureText(optString) > 0.84f * width && this.tp.getTextSize() > 0.04f * height) {
                TextPaint textPaint = this.tp;
                textPaint.setTextSize(textPaint.getTextSize() * 0.92f);
            }
            float f2 = width / 2.0f;
            canvas2.drawText(optString, f2, 0.645f * height, this.tp);
            JSONObject jSONObject3 = this.who;
            String optString2 = jSONObject3 != null ? jSONObject3.optString("tag", "") : "";
            if (!optString2.isEmpty() && !"null".equals(optString2)) {
                TextPaint textPaint2 = new TextPaint(this.tp);
                textPaint2.setTextSize(0.045f * height);
                textPaint2.setColor(-14002838);
                canvas2.drawText("[" + optString2 + "]", f2, 0.69f * height, textPaint2);
            }
            Bitmap bmp2 = LiveArt.bmp(getContext(), "coin");
            TextPaint textPaint3 = new TextPaint(this.tp);
            textPaint3.setTextSize(0.085f * height);
            textPaint3.setColor(-8776688);
            String fmt = ShopPage.fmt(this.sum);
            float f3 = 1.15f * f;
            float measureText = f2 - ((textPaint3.measureText(fmt) + f3) / 2.0f);
            if (bmp2 != null) {
                float f4 = 0.7f * height;
                canvas2.drawBitmap(bmp2, (Rect) null, new RectF(measureText, f4, measureText + f, f + f4), this.p);
            }
            textPaint3.setTextAlign(Paint.Align.LEFT);
            canvas2.drawText(fmt, measureText + f3, 0.77f * height, textPaint3);
            Bitmap bmp3 = LiveArt.bmp(getContext(), "stamp_wanted");
            if (bmp3 != null) {
                float f5 = 0.8f * width;
                float height2 = (bmp3.getHeight() * f5) / bmp3.getWidth();
                float f6 = (height - height2) - (height * 0.03f);
                canvas2.drawBitmap(bmp3, (Rect) null, new RectF((width - f5) / 2.0f, f6, (width + f5) / 2.0f, height2 + f6), this.p);
            }
        }
    }

    static final class HireCard extends View {
        JSONObject o;
        private final Paint p;
        int price;
        boolean sel;
        private final TextPaint tp;

        HireCard(Context context, JSONObject jSONObject) {
            super(context);
            this.price = -1;
            this.p = new Paint(3);
            TextPaint textPaint = new TextPaint(1);
            this.tp = textPaint;
            this.o = jSONObject;
            textPaint.setTypeface(SocialArt.COND);
            setClickable(true);
        }

        private void fitText(TextPaint textPaint, String str, float f, float f2) {
            textPaint.setTextSize(f);
            while (textPaint.measureText(str) > f2 && textPaint.getTextSize() > 6.0f) {
                textPaint.setTextSize(textPaint.getTextSize() * 0.93f);
            }
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float f;
            float f2;
            String upperCase;
            float f3;
            float f4;
            HireCard hireCard = this;
            Canvas canvas2 = canvas;
            float width = hireCard.getWidth();
            float height = hireCard.getHeight();
            float px = LiveArt.px(hireCard.getContext(), 1.0f);
            boolean equals = hireCard.o.has("row") ? "promo".equals(hireCard.o.optString("row")) : hireCard.o.optBoolean("top");
            boolean z = equals || hireCard.o.optBoolean("gold");
            if (hireCard.sel || z) {
                Paint paint = new Paint(1);
                paint.setColor(hireCard.sel ? LiveArt.AMBER_HI : LiveArt.GOLD);
                paint.setAlpha(hireCard.sel ? 170 : 90);
                paint.setMaskFilter(new BlurMaskFilter(9.0f * px, BlurMaskFilter.Blur.NORMAL));
                float f5 = px * 4.0f;
                RectF rectF = new RectF(f5, f5, width - f5, height - f5);
                float f6 = 8.0f * px;
                canvas2.drawRoundRect(rectF, f6, f6, paint);
            }
            Bitmap bmp = LiveArt.bmp(hireCard.getContext(), "card_tall");
            if (bmp != null) {
                f = 4.0f;
                f2 = 0.0f;
                LiveArt.nine(canvas2, bmp, new RectF(0.0f, 0.0f, width, height), 0.1f, (width / bmp.getWidth()) * 0.9f, hireCard.p);
            } else {
                f = 4.0f;
                f2 = 0.0f;
            }
            float f7 = 0.085f * width;
            RectF rectF2 = new RectF(f7, f7, width - f7, Math.min(0.56f * height, 0.95f * width) + f7);
            Bitmap avatar = SocialArt.avatar(hireCard.getContext(), hireCard.o.optInt("portrait", 1));
            if (avatar != null) {
                LiveArt.cover(canvas2, avatar, rectF2, 0.15f, hireCard.p);
            }
            Paint paint2 = new Paint();
            paint2.setShader(new LinearGradient(0.0f, rectF2.top, 0.0f, rectF2.bottom, 0, -872415232, Shader.TileMode.CLAMP));
            canvas2.drawRect(rectF2, paint2);
            Paint paint3 = new Paint(1);
            paint3.setStyle(Paint.Style.STROKE);
            paint3.setStrokeWidth(px);
            paint3.setColor(-2008562945);
            canvas2.drawRect(rectF2, paint3);
            float f8 = width - (2.2f * f7);
            hireCard.tp.setTextAlign(Paint.Align.CENTER);
            hireCard.tp.setColor(LiveArt.CREAM);
            hireCard.tp.setShadowLayer(px * 2.0f, f2, px, -16777216);
            String upperCase2 = hireCard.o.optString("nick").toUpperCase();
            hireCard.fitText(hireCard.tp, upperCase2, width * 0.15f, f8);
            float f9 = width / 2.0f;
            canvas2.drawText(upperCase2, f9, rectF2.bottom - (6.0f * px), hireCard.tp);
            hireCard.tp.setShadowLayer(f2, f2, f2, 0);
            float f10 = rectF2.bottom + (px * f);
            float f11 = height - (f7 * 0.8f);
            String optString = hireCard.o.optString("tag", "");
            if (optString.isEmpty() || "null".equals(optString)) {
                upperCase = SocialArt.FACTION_NAMES[SocialArt.factionIdx(hireCard.o.optString("faction"))].toUpperCase();
            } else {
                upperCase = "КЛАН " + optString;
            }
            String styleName = LiveArt.styleName(hireCard.o.optString("style"));
            if (hireCard.o.has("level")) {
                hireCard.mercLevel(canvas2, rectF2, px, width);
                f3 = width;
                hireCard.mercLines(canvas2, f10, f11, f3, f8, px, styleName, upperCase);
                f4 = px;
                hireCard = this;
                canvas2 = canvas;
            } else {
                f3 = width;
                f4 = px;
                hireCard.oldLines(canvas2, f10, f11, f3, f8, styleName, upperCase);
            }
            if (z) {
                TextPaint textPaint = new TextPaint(hireCard.tp);
                textPaint.setColor(LiveArt.INK);
                String str = equals ? "ТОП" : "ЛЕГЕНДА ЗОНЫ";
                float f12 = f3 * 0.075f;
                hireCard.fitText(textPaint, str, f12, 0.7f * f3);
                float measureText = textPaint.measureText(str) + (0.08f * f3);
                Paint paint4 = new Paint(1);
                paint4.setColor(LiveArt.GOLD);
                float f13 = measureText / 2.0f;
                RectF rectF3 = new RectF(f9 - f13, f2, f13 + f9, f3 * 0.1f);
                float f14 = 3.0f * f4;
                canvas2.drawRoundRect(rectF3, f14, f14, paint4);
                canvas2.drawText(str, f9, f12, textPaint);
            }
        }

        private void oldLines(Canvas canvas, float f, float f2, float f3, float f4, String str, String str2) {
            int[] iArr;
            int max = Math.max(1, Math.min(5, (this.o.optInt("rank") / 3000) + 1));
            StringBuilder sb = new StringBuilder();
            int i = 0;
            while (i < 5) {
                sb.append(i < max ? (char) 9733 : (char) 9734);
                i++;
            }
            String[] strArr = {str, str2, sb.toString(), "УБИЛ " + this.o.optInt("kills") + " · НАНЯТ " + this.o.optInt("hired")};
            int[] iArr2 = {LiveArt.AMBER_HI, LiveArt.DIM, LiveArt.GOLD, LiveArt.CREAM};
            float[] fArr = {0.11f, 0.085f, 0.1f, 0.085f};
            float f5 = f2 - f;
            int max2 = Math.max(1, Math.min(4, (int) (f5 / (0.13f * f3))));
            if (max2 >= 4) {
                iArr = new int[]{0, 1, 2, 3};
            } else {
                iArr = max2 == 3 ? new int[]{0, 2, 3} : max2 == 2 ? new int[]{0, 3} : new int[]{0};
            }
            float length = f5 / iArr.length;
            for (int i2 = 0; i2 < iArr.length; i2++) {
                int i3 = iArr[i2];
                TextPaint textPaint = new TextPaint(this.tp);
                textPaint.setColor(iArr2[i3]);
                fitText(textPaint, strArr[i3], fArr[i3] * f3, f4);
                canvas.drawText(strArr[i3], f3 / 2.0f, ((i2 + 0.72f) * length) + f, textPaint);
            }
        }

        private void mercLevel(Canvas canvas, RectF rectF, float f, float f2) {
            int max = Math.max(1, Math.min(4, this.o.optInt("level", 1)));
            TextPaint textPaint = new TextPaint(this.tp);
            textPaint.setTextAlign(Paint.Align.CENTER);
            textPaint.setColor(LiveArt.INK);
            textPaint.setShadowLayer(0.0f, 0.0f, 0.0f, 0);
            textPaint.setTextSize(0.085f * f2);
            String str = "УР " + max;
            float measureText = textPaint.measureText(str) + (0.07f * f2);
            float f3 = 0.12f * f2;
            float f4 = 3.0f * f;
            float f5 = rectF.left + f4;
            float max2 = Math.max(rectF.top + f4, (f2 * 0.1f) + (f * 2.0f));
            Paint paint = new Paint(1);
            paint.setColor(max >= 4 ? LiveArt.GOLD : max == 3 ? LiveArt.AMBER_HI : max == 2 ? -10833959 : -4215156);
            canvas.drawRoundRect(new RectF(f5, max2, f5 + measureText, max2 + f3), f4, f4, paint);
            canvas.drawText(str, f5 + (measureText / 2.0f), max2 + (f3 * 0.72f), textPaint);
        }

        private void mercLines(Canvas canvas, float f, float f2, float f3, float f4, float f5, String str, String str2) {
            int[] iArr;
            int i;
            String str3;
            int i2;
            String str4;
            float f6;
            int optInt = this.o.optInt("starsN");
            String stars = LiveArt.stars(this.o.optDouble("stars", 0.0d), optInt);
            int i3 = this.price;
            if (i3 < 0) {
                i3 = this.o.optInt("price");
            }
            int i4 = i3;
            float f7 = f2 - f;
            int i5 = 1;
            int max = Math.max(1, Math.min(5, (int) (f7 / (0.13f * f3))));
            int i6 = 3;
            int i7 = 4;
            if (max >= 5) {
                iArr = new int[]{0, 1, 2, 3, 4};
            } else if (max == 4) {
                iArr = new int[]{0, 2, 3, 4};
            } else if (max == 3) {
                iArr = new int[]{2, 3, 4};
            } else {
                iArr = max == 2 ? new int[]{2, 4} : new int[]{4};
            }
            int[] iArr2 = iArr;
            float length = f7 / iArr2.length;
            int i8 = 0;
            while (i8 < iArr2.length) {
                int i9 = iArr2[i8];
                float f8 = f + ((i8 + 0.72f) * length);
                if (i9 == i6) {
                    skills(canvas, f8, f3, f4, f5);
                    i = optInt;
                    str3 = stars;
                    i2 = i5;
                } else {
                    TextPaint textPaint = new TextPaint(this.tp);
                    int i10 = LiveArt.GOLD;
                    if (i9 == i7) {
                        String fmt = ShopPage.fmt(i4);
                        textPaint.setColor(LiveArt.GOLD);
                        fitText(textPaint, fmt, 0.12f * f3, 0.75f * f4);
                        float textSize = textPaint.getTextSize() * 0.9f;
                        float f9 = 4.0f * f5;
                        float measureText = (f3 / 2.0f) - (((textSize + f9) + textPaint.measureText(fmt)) / 2.0f);
                        Bitmap bmp = LiveArt.bmp(getContext(), "coin");
                        if (bmp != null) {
                            f6 = textSize;
                            i = optInt;
                            str3 = stars;
                            canvas.drawBitmap(bmp, (Rect) null, new RectF(measureText, f8 - (0.85f * textSize), measureText + f6, f8 + (0.15f * f6)), this.p);
                        } else {
                            f6 = textSize;
                            i = optInt;
                            str3 = stars;
                        }
                        textPaint.setTextAlign(Paint.Align.LEFT);
                        canvas.drawText(fmt, measureText + f6 + f9, f8, textPaint);
                        i2 = 1;
                    } else {
                        i = optInt;
                        str3 = stars;
                        if (i9 == 0) {
                            str4 = str;
                            i2 = 1;
                        } else {
                            i2 = 1;
                            str4 = i9 == 1 ? str2 : str3;
                        }
                        if (i9 == 0) {
                            i10 = LiveArt.AMBER_HI;
                        } else if (i9 == i2 || i <= 0) {
                            i10 = LiveArt.DIM;
                        }
                        textPaint.setColor(i10);
                        fitText(textPaint, str4, (i9 == 0 ? 0.11f : i9 == i2 ? 0.085f : 0.1f) * f3, f4);
                        canvas.drawText(str4, f3 / 2.0f, f8, textPaint);
                    }
                }
                i8++;
                i5 = i2;
                optInt = i;
                stars = str3;
                i6 = 3;
                i7 = 4;
            }
        }

        private void skills(Canvas canvas, float f, float f2, float f3, float f4) {
            float f5;
            JSONObject optJSONObject = this.o.optJSONObject("skills");
            float f6 = f3 / 4.0f;
            float min = Math.min(0.085f * f2, 0.48f * f6);
            float f7 = 0.14f * min;
            float f8 = 2.7f * f7;
            float f9 = f4 * 2.0f;
            float f10 = min + f9 + (f7 * 2.0f) + (f8 * 2.0f);
            float f11 = f - (0.38f * min);
            float f12 = (f2 / 2.0f) - (f3 / 2.0f);
            int i = 3;
            Paint paint = new Paint(3);
            Paint paint2 = new Paint(1);
            int i2 = 0;
            while (i2 < 4) {
                int max = optJSONObject == null ? 0 : Math.max(0, Math.min(i, optJSONObject.optInt(LiveArt.SKILL_KEYS[i2])));
                float f13 = (i2 * f6) + f12 + ((f6 - f10) / 2.0f);
                JSONObject jSONObject = optJSONObject;
                float f14 = f6;
                float f15 = min;
                Bitmap bmp = LiveArt.bmp(getContext(), "ic_" + LiveArt.SKILL_ICONS[i2]);
                paint.setAlpha(max > 0 ? 255 : 80);
                if (bmp != null) {
                    float f16 = f15 / 2.0f;
                    f5 = f8;
                    canvas.drawBitmap(bmp, (Rect) null, new RectF(f13, f11 - f16, f13 + f15, f11 + f16), paint);
                } else {
                    f5 = f8;
                }
                int i3 = 0;
                while (i3 < 3) {
                    paint2.setColor(i3 < max ? LiveArt.GOLD : 1437047942);
                    canvas.drawCircle(f13 + f15 + f9 + f7 + (f5 * i3), f11, f7, paint2);
                    i3++;
                }
                i2++;
                i = 3;
                f6 = f14;
                optJSONObject = jSONObject;
                min = f15;
                f8 = f5;
            }
        }
    }

    static final class Embers extends View {
        private final boolean[] ash;
        private long last;
        private final Paint p;
        private final float[] ph;
        private final float[] r;
        private final Random rnd;
        private final float[] v;
        private final int warm;
        private final float[] x;
        private final float[] y;

        Embers(Context context, int i) {
            super(context);
            this.x = new float[40];
            this.y = new float[40];
            this.v = new float[40];
            this.r = new float[40];
            this.ph = new float[40];
            this.ash = new boolean[40];
            this.p = new Paint(1);
            this.rnd = new Random();
            this.warm = i;
            for (int i2 = 0; i2 < this.x.length; i2++) {
                seed(i2, true);
            }
        }

        private void seed(int i, boolean z) {
            float f;
            float f2;
            this.x[i] = this.rnd.nextFloat();
            this.y[i] = z ? this.rnd.nextFloat() : 1.05f;
            this.ash[i] = this.rnd.nextFloat() < 0.4f;
            float[] fArr = this.v;
            float f3 = this.ash[i] ? 0.015f : 0.04f;
            float nextFloat = this.rnd.nextFloat();
            boolean z2 = this.ash[i];
            fArr[i] = f3 + (nextFloat * (z2 ? 0.02f : 0.06f));
            float[] fArr2 = this.r;
            float nextFloat2 = this.rnd.nextFloat();
            if (z2) {
                f = nextFloat2 * 1.6f;
                f2 = 1.2f;
            } else {
                f = nextFloat2 * 1.8f;
                f2 = 0.8f;
            }
            fArr2[i] = f + f2;
            this.ph[i] = this.rnd.nextFloat() * 6.28f;
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            long uptimeMillis = SystemClock.uptimeMillis();
            float min = this.last == 0 ? 0.016f : Math.min(0.05f, (uptimeMillis - r2) / 1000.0f);
            this.last = uptimeMillis;
            float width = getWidth();
            float height = getHeight();
            float px = LiveArt.px(getContext(), 1.0f);
            int i = 0;
            while (true) {
                float[] fArr = this.x;
                if (i < fArr.length) {
                    float[] fArr2 = this.y;
                    fArr2[i] = fArr2[i] - (this.v[i] * min);
                    float[] fArr3 = this.ph;
                    float f = fArr3[i] + (1.7f * min);
                    fArr3[i] = f;
                    fArr[i] = fArr[i] + (((float) Math.sin(f)) * 0.004f * min * 10.0f);
                    if (this.y[i] < -0.05f) {
                        seed(i, false);
                    }
                    float min2 = Math.min(1.0f, Math.max(0.0f, this.y[i] * 1.6f));
                    if (this.ash[i]) {
                        this.p.setColor((((int) (min2 * 70.0f)) << 24) | 12103840);
                    } else {
                        this.p.setColor((((int) (((Math.sin(this.ph[i] * 3.0f) * 100.0d) + 150.0d) * min2)) << 24) | (this.warm & 16777215));
                    }
                    canvas.drawCircle(this.x[i] * width, this.y[i] * height, this.r[i] * px, this.p);
                    i++;
                } else {
                    postInvalidateDelayed(33L);
                    return;
                }
            }
        }
    }

    static final class Ticker extends View {
        private final List<Integer> faces;
        private final List<CharSequence> items;
        private long last;
        private float off;
        private final Paint p;
        private float total;
        private final TextPaint tp;

        Ticker(Context context) {
            super(context);
            this.items = new ArrayList();
            this.faces = new ArrayList();
            TextPaint textPaint = new TextPaint(1);
            this.tp = textPaint;
            this.p = new Paint(3);
            textPaint.setTypeface(SocialArt.COND);
        }

        void add(String str, int i) {
            this.items.add(str);
            this.faces.add(Integer.valueOf(i));
            this.total = 0.0f;
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float f;
            float f2;
            float f3;
            float width = getWidth();
            float height = getHeight();
            float px = LiveArt.px(getContext(), 1.0f);
            Paint paint = new Paint();
            paint.setShader(new LinearGradient(0.0f, 0.0f, 0.0f, height, -535557114, -536214013, Shader.TileMode.CLAMP));
            canvas.drawRect(0.0f, 0.0f, width, height, paint);
            Paint paint2 = new Paint();
            paint2.setColor(1713288447);
            canvas.drawRect(0.0f, 0.0f, width, px, paint2);
            float f4 = height - px;
            float f5 = height;
            canvas.drawRect(0.0f, f4, width, f5, paint2);
            this.tp.setTextSize(0.42f * f5);
            this.tp.setColor(LiveArt.INK);
            float f6 = 0.6f;
            float measureText = this.tp.measureText("● ЭФИР ЗОНЫ") + (f5 * 0.6f);
            Paint paint3 = new Paint(1);
            paint3.setColor(LiveArt.RED);
            canvas.drawRect(0.0f, 0.0f, measureText, f5, paint3);
            this.tp.setColor(-1);
            float f7 = 0.66f * f5;
            canvas.drawText("● ЭФИР ЗОНЫ", 0.3f * f5, f7, this.tp);
            float f8 = 0.4f;
            if (this.items.isEmpty()) {
                this.tp.setColor(LiveArt.DIM);
                canvas.drawText("Тихо. Скоро здесь будут громкие события Зоны.", measureText + (f5 * 0.4f), f7, this.tp);
                return;
            }
            long uptimeMillis = SystemClock.uptimeMillis();
            float f9 = 0.0f;
            float min = this.last == 0 ? 0.0f : Math.min(0.05f, (uptimeMillis - r14) / 1000.0f);
            this.last = uptimeMillis;
            float f10 = 1.2f * f5;
            float f11 = 0.78f * f5;
            float f12 = 0.25f;
            if (this.total == 0.0f) {
                Iterator<CharSequence> it = this.items.iterator();
                while (it.hasNext()) {
                    this.total += f11 + (f5 * f12) + this.tp.measureText(it.next().toString()) + f10;
                    f8 = f8;
                    f6 = f6;
                    f12 = f12;
                }
            }
            float f13 = f6;
            float f14 = f12;
            this.off = (this.off + ((min * 60.0f) * px)) % Math.max(1.0f, this.total);
            canvas.save();
            canvas.clipRect(measureText, 0.0f, width, f5);
            float f15 = ((f5 * f8) + measureText) - this.off;
            while (f15 < width) {
                int i = 0;
                while (i < this.items.size() && f15 < width) {
                    String charSequence = this.items.get(i).toString();
                    float f16 = f5 * f14;
                    float measureText2 = f11 + f16 + this.tp.measureText(charSequence) + f10 + f15;
                    if (measureText2 > measureText) {
                        Bitmap avatar = SocialArt.avatar(getContext(), this.faces.get(i).intValue());
                        if (avatar != null) {
                            f3 = f9;
                            f = measureText;
                            f2 = f5;
                            LiveArt.cover(canvas, avatar, new RectF(f15, (f5 - f11) / 2.0f, f15 + f11, (f5 + f11) / 2.0f), 0.2f, this.p);
                        } else {
                            f = measureText;
                            f2 = f5;
                            f3 = f9;
                        }
                        this.tp.setColor(charSequence.contains("награ") ? LiveArt.GOLD : (charSequence.contains("убил") || charSequence.contains("отомст")) ? LiveArt.RED_HI : LiveArt.CREAM);
                        canvas.drawText(charSequence, f15 + f11 + f16, f7, this.tp);
                        this.tp.setColor(LiveArt.AMBER);
                        canvas.drawText("✦", measureText2 - (f10 * f13), f7, this.tp);
                    } else {
                        f = measureText;
                        f2 = f5;
                        f3 = f9;
                    }
                    i++;
                    f15 = measureText2;
                    measureText = f;
                    f9 = f3;
                    f5 = f2;
                }
                float f17 = measureText;
                float f18 = f5;
                float f19 = f9;
                if (this.total <= f19) {
                    break;
                }
                measureText = f17;
                f9 = f19;
                f5 = f18;
            }
            canvas.restore();
            postInvalidateDelayed(33L);
        }
    }

    static final class ItemTile extends View {
        boolean active;
        private boolean down;
        boolean gold;
        Bitmap icon;
        String line;
        int lineColor;
        String note;
        int noteColor;
        boolean owned;
        private final Paint p;
        int price;
        String title;
        private final TextPaint tp;

        ItemTile(Context context) {
            super(context);
            this.lineColor = LiveArt.DIM;
            this.price = -1;
            this.noteColor = -7351158;
            this.p = new Paint(3);
            TextPaint textPaint = new TextPaint(1);
            this.tp = textPaint;
            textPaint.setTypeface(SocialArt.COND);
            textPaint.setTextAlign(Paint.Align.CENTER);
            setClickable(true);
        }

        @Override // android.view.View
        public boolean onTouchEvent(MotionEvent motionEvent) {
            int actionMasked = motionEvent.getActionMasked();
            if (actionMasked == 0) {
                this.down = true;
                invalidate();
            } else if (actionMasked == 1 || actionMasked == 3) {
                this.down = false;
                invalidate();
            }
            return super.onTouchEvent(motionEvent);
        }

        private void fit(TextPaint textPaint, String str, float f, float f2) {
            textPaint.setTextSize(f);
            while (textPaint.measureText(str) > f2 && textPaint.getTextSize() > 6.0f) {
                textPaint.setTextSize(textPaint.getTextSize() * 0.93f);
            }
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float f;
            float width = getWidth();
            float height = getHeight();
            float px = LiveArt.px(getContext(), 1.0f);
            float f2 = this.down ? 0.97f : 1.0f;
            canvas.save();
            float f3 = width / 2.0f;
            canvas.scale(f2, f2, f3, height / 2.0f);
            float f4 = px * 2.0f;
            RectF rectF = new RectF(f4, f4, width - f4, height - f4);
            Paint paint = new Paint(1);
            paint.setShader(new LinearGradient(0.0f, rectF.top, 0.0f, rectF.bottom, -15590109, -15988473, Shader.TileMode.CLAMP));
            float f5 = 10.0f * px;
            canvas.drawRoundRect(rectF, f5, f5, paint);
            Paint paint2 = new Paint(1);
            paint2.setShader(new RadialGradient(f3, 0.36f * height, 0.55f * width, this.gold ? 1716435954 : 1428075775, 0, Shader.TileMode.CLAMP));
            canvas.drawRoundRect(rectF, f5, f5, paint2);
            Paint paint3 = new Paint(1);
            paint3.setStyle(Paint.Style.STROKE);
            paint3.setStrokeWidth((this.active ? 2.0f : 1.2f) * px);
            paint3.setColor(this.active ? -7351158 : this.gold ? -867255310 : -2011253505);
            canvas.drawRoundRect(rectF, f5, f5, paint3);
            float f6 = 0.1f * width;
            RectF rectF2 = new RectF(f6, 0.8f * f6, width - f6, 0.58f * height);
            if (this.icon != null) {
                float min = Math.min(rectF2.width() / this.icon.getWidth(), rectF2.height() / this.icon.getHeight());
                float width2 = (this.icon.getWidth() * min) / 2.0f;
                float height2 = (this.icon.getHeight() * min) / 2.0f;
                canvas.drawBitmap(this.icon, (Rect) null, new RectF(rectF2.centerX() - width2, rectF2.centerY() - height2, rectF2.centerX() + width2, rectF2.centerY() + height2), this.p);
            }
            float f7 = width - (f6 * 1.6f);
            this.tp.setColor(LiveArt.CREAM);
            this.tp.setShadowLayer(f4, 0.0f, px, -16777216);
            fit(this.tp, this.title, 0.105f * width, f7);
            canvas.drawText(this.title, f3, 0.68f * height, this.tp);
            this.tp.setShadowLayer(0.0f, 0.0f, 0.0f, 0);
            if (this.line != null) {
                TextPaint textPaint = new TextPaint(this.tp);
                textPaint.setTypeface(SocialArt.COND_REG);
                textPaint.setColor(this.lineColor);
                fit(textPaint, this.line, 0.078f * width, f7);
                canvas.drawText(this.line, f3, 0.775f * height, textPaint);
            }
            RectF rectF3 = new RectF(0.18f * width, 0.83f * height, width * 0.82f, height * 0.95f);
            Paint paint4 = new Paint(1);
            boolean z = this.owned;
            if (z || this.note != null) {
                String str = z ? "КУПЛЕНО" : this.note;
                paint4.setColor(z ? 857882398 : 855638016);
                canvas.drawRoundRect(rectF3, rectF3.height() / 2.0f, rectF3.height() / 2.0f, paint4);
                TextPaint textPaint2 = new TextPaint(this.tp);
                textPaint2.setColor(this.owned ? -7351158 : this.noteColor);
                fit(textPaint2, str, rectF3.height() * 0.62f, rectF3.width() * 0.9f);
                canvas.drawText(str, rectF3.centerX(), rectF3.centerY() + (textPaint2.getTextSize() * 0.35f), textPaint2);
            } else if (this.price >= 0) {
                paint4.setShader(new LinearGradient(0.0f, rectF3.top, 0.0f, rectF3.bottom, -12074241, -15691568, Shader.TileMode.CLAMP));
                canvas.drawRoundRect(rectF3, rectF3.height() / 2.0f, rectF3.height() / 2.0f, paint4);
                TextPaint textPaint3 = new TextPaint(this.tp);
                textPaint3.setColor(LiveArt.INK);
                int i = this.price;
                String fmt = i == 0 ? "БЕСПЛАТНО" : ShopPage.fmt(i);
                fit(textPaint3, fmt, rectF3.height() * 0.62f, rectF3.width() * 0.62f);
                Bitmap bmp = LiveArt.bmp(getContext(), "coin");
                float height3 = rectF3.height() * 0.72f;
                float centerX = rectF3.centerX() - (((this.price == 0 ? 0.0f : (px * 4.0f) + height3) + textPaint3.measureText(fmt)) / 2.0f);
                if (this.price == 0 || bmp == null) {
                    f = 0.35f;
                } else {
                    float f8 = height3 / 2.0f;
                    f = 0.35f;
                    canvas.drawBitmap(bmp, (Rect) null, new RectF(centerX, rectF3.centerY() - f8, centerX + height3, rectF3.centerY() + f8), this.p);
                }
                textPaint3.setTextAlign(Paint.Align.LEFT);
                canvas.drawText(fmt, centerX + (this.price != 0 ? height3 + (px * 4.0f) : 0.0f), rectF3.centerY() + (textPaint3.getTextSize() * f), textPaint3);
            }
            canvas.restore();
        }
    }

    static final class Stage extends View {
        boolean gold;
        private final Paint p;
        Bitmap twin;

        Stage(Context context) {
            super(context);
            this.p = new Paint(3);
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float width = getWidth();
            float height = getHeight();
            float sin = (float) ((Math.sin(((SystemClock.uptimeMillis() % 3000) / 3000.0f) * 3.141592653589793d * 2.0d) * 0.5d) + 0.5d);
            Paint paint = new Paint(1);
            paint.setShader(new RadialGradient(width / 2.0f, 0.88f * height, 0.5f * width, ((this.gold ? 15909198 : 16747038) & 16777215) | (((int) ((sin * 60.0f) + 90.0f)) << 24), 0, Shader.TileMode.CLAMP));
            canvas.drawOval(new RectF(0.0f, 0.7f * height, width, 1.05f * height), paint);
            if (this.twin != null) {
                float min = Math.min(width / r2.getWidth(), height / this.twin.getHeight());
                float width2 = this.twin.getWidth() * min;
                canvas.drawBitmap(this.twin, (Rect) null, new RectF((width - width2) / 2.0f, height - (this.twin.getHeight() * min), (width + width2) / 2.0f, height), this.p);
            }
            postInvalidateDelayed(50L);
        }
    }

    static final class Backdrop extends View {
        private final Bitmap b;
        private final Paint p;

        Backdrop(Context context, String str) {
            super(context);
            this.p = new Paint(2);
            this.b = LiveArt.bmp(context, str);
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float width = getWidth();
            float height = getHeight();
            Bitmap bitmap = this.b;
            if (bitmap != null) {
                LiveArt.cover(canvas, bitmap, new RectF(0.0f, 0.0f, width, height), 0.5f, this.p);
            } else {
                canvas.drawColor(-16054009);
            }
            Paint paint = new Paint();
            paint.setShader(new LinearGradient(0.0f, 0.0f, 0.0f, height, 1426063360, -872415232, Shader.TileMode.CLAMP));
            canvas.drawRect(0.0f, 0.0f, width, height, paint);
        }
    }

    static final class PanelBg extends Drawable {
        private final Bitmap b;
        private final float k;
        private final Paint p = new Paint(3);

        @Override // android.graphics.drawable.Drawable
        public int getOpacity() {
            return -3;
        }

        PanelBg(Context context) {
            this.b = LiveArt.bmp(context, "panel");
            this.k = LiveArt.px(context, 0.22f);
        }

        @Override // android.graphics.drawable.Drawable
        public void draw(Canvas canvas) {
            LiveArt.nine(canvas, this.b, new RectF(getBounds()), 0.12f, this.k, this.p);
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
}
