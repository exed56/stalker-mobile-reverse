package ru.stalker.anomaly;

import android.animation.ValueAnimator;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapShader;
import android.graphics.BlurMaskFilter;
import android.graphics.Canvas;
import android.graphics.ColorMatrix;
import android.graphics.ColorMatrixColorFilter;
import android.graphics.LinearGradient;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RadialGradient;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.SweepGradient;
import android.os.SystemClock;
import android.text.TextPaint;
import android.text.TextUtils;
import android.view.MotionEvent;
import android.view.ScaleGestureDetector;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.DecelerateInterpolator;
import android.widget.ScrollView;
import java.lang.reflect.Array;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Random;
import org.json.JSONObject;
import ru.stalker.anomaly.SocialArt;
import ru.stalker.anomaly.SocialViews;
import ru.stalker.hub.Skin;

/* loaded from: classes.dex */
final class SocialViews {
    static final Locale RU = new Locale("ru");
    static final Map<String, float[]> LEVEL_POS = new HashMap();

    interface MapListener {
        void onFilter(int i);

        void onLevel(String str);
    }

    interface TopListener {
        void onBack();

        void onDm();

        void onMe();

        void onTab(int i);
    }

    private SocialViews() {
    }

    static {
        String[] strArr = {"zaton", "jupiter", "jupiter_underground", "pripyat", "labx8", "l01_escape", "l02_garbage", "l03_agroprom", "l03u_agr_underground", "l04_darkvalley", "l04u_labx18", "l05_bar", "l06_rostok", "l07_military", "l08_yantar", "l08u_brainlab", "l10_radar", "l10u_bunker", "l11_pripyat", "l12_stancia", "l12_stancia_2", "l12u_sarcofag", "l12u_control_monolith", "marsh", "escape", "garbage", "agroprom", "agroprom_underground", "darkvalley", "yantar", "red_forest", "military", "limansk", "hospital", "stancia_2"};
        float[][] fArr = {new float[]{0.37f, 0.16f}, new float[]{0.21f, 0.44f}, new float[]{0.46f, 0.45f}, new float[]{0.73f, 0.55f}, new float[]{0.8f, 0.62f}, new float[]{0.52f, 0.84f}, new float[]{0.31f, 0.73f}, new float[]{0.13f, 0.62f}, new float[]{0.16f, 0.67f}, new float[]{0.73f, 0.84f}, new float[]{0.77f, 0.89f}, new float[]{0.5f, 0.64f}, new float[]{0.41f, 0.56f}, new float[]{0.1f, 0.24f}, new float[]{0.27f, 0.29f}, new float[]{0.3f, 0.33f}, new float[]{0.61f, 0.3f}, new float[]{0.58f, 0.35f}, new float[]{0.75f, 0.5f}, new float[]{0.83f, 0.24f}, new float[]{0.86f, 0.27f}, new float[]{0.85f, 0.2f}, new float[]{0.88f, 0.17f}, new float[]{0.36f, 0.91f}, new float[]{0.52f, 0.84f}, new float[]{0.31f, 0.73f}, new float[]{0.13f, 0.62f}, new float[]{0.16f, 0.67f}, new float[]{0.73f, 0.84f}, new float[]{0.27f, 0.29f}, new float[]{0.19f, 0.27f}, new float[]{0.1f, 0.24f}, new float[]{0.22f, 0.18f}, new float[]{0.33f, 0.14f}, new float[]{0.86f, 0.27f}};
        for (int i = 0; i < 35; i++) {
            LEVEL_POS.put(strArr[i], fArr[i]);
        }
        String[][] strArr2 = {new String[]{"k00_marsh", "marsh"}, new String[]{"l10_red_forest", "red_forest"}, new String[]{"l10_limansk", "limansk"}, new String[]{"l11_hospital", "hospital"}};
        for (int i2 = 0; i2 < 4; i2++) {
            String[] strArr3 = strArr2[i2];
            Map<String, float[]> map = LEVEL_POS;
            map.put(strArr3[0], map.get(strArr3[1]));
        }
        String[] strArr4 = {"k01_darkscape", "k02_trucks_cemetery", "l09_deadcity", "l13_generators", "l13u_warlab", "y04_pole"};
        float[][] fArr2 = {new float[]{0.62f, 0.92f}, new float[]{0.6f, 0.7f}, new float[]{0.08f, 0.45f}, new float[]{0.93f, 0.12f}, new float[]{0.95f, 0.16f}, new float[]{0.44f, 0.8f}};
        for (int i3 = 0; i3 < 6; i3++) {
            LEVEL_POS.put(strArr4[i3], fArr2[i3]);
        }
        String[][] strArr5 = {new String[]{"dead_city", "l09_deadcity"}, new String[]{"generators", "l13_generators"}, new String[]{"warlab", "l13u_warlab"}, new String[]{"la15_darkscape", "k01_darkscape"}};
        for (int i4 = 0; i4 < 4; i4++) {
            String[] strArr6 = strArr5[i4];
            Map<String, float[]> map2 = LEVEL_POS;
            map2.put(strArr6[0], map2.get(strArr6[1]));
        }
        String[] strArr7 = {"atp_for_test22", "lost_village", "aver", "puzir"};
        float[][] fArr3 = {new float[]{0.1f, 0.36f}, new float[]{0.28f, 0.16f}, new float[]{0.52f, 0.78f}, new float[]{0.42f, 0.8f}};
        for (int i5 = 0; i5 < 4; i5++) {
            LEVEL_POS.put(strArr7[i5], fArr3[i5]);
        }
        Map<String, float[]> map3 = LEVEL_POS;
        map3.put("bar", map3.get("l05_bar"));
    }

    static float px(Context context, float f) {
        return SocialArt.dp(context, f);
    }

    static String plural(long j, String str, String str2, String str3) {
        return ShopPage.plural(j, str, str2, str3);
    }

    static int stateOf(JSONObject jSONObject) {
        JSONObject optJSONObject = jSONObject == null ? null : jSONObject.optJSONObject("online");
        if (optJSONObject == null) {
            return 0;
        }
        return "game".equals(optJSONObject.optString("state")) ? 2 : 1;
    }

    static float phase() {
        return (SystemClock.uptimeMillis() % 2400) / 2400.0f;
    }

    static final class TopBar extends View {
        static final int BETA_TAB = 7;
        private final RectF backRect;
        final int[] badges;
        long balance;
        private final Bitmap bar;
        private final Bitmap coins;
        int dm;
        private final Bitmap dmIcon;
        private final RectF dmRect;
        private final Bitmap[] icons;
        TopListener listener;
        private final Bitmap logo;
        private final RectF meRect;
        String nick;
        int online;
        private final Paint p;
        int portrait;
        private final RectF r;
        private final Bitmap ring;
        int sel;
        private final Bitmap tabOn;
        private final RectF[] tabRects;
        private final TextPaint tp;
        static final String[] TABS = {"Зона", "Досье", "Рейтинг", "Друзья", "Кланы", "Подарки", "Контракты", "Отряд"};
        private static final int[] ICONS = {ru.stalker.soc.R.drawable.anomaly__sc_ti_zone, ru.stalker.soc.R.drawable.anomaly__sc_ti_dossier, ru.stalker.soc.R.drawable.anomaly__sc_ti_top, ru.stalker.soc.R.drawable.anomaly__sc_ti_friends, ru.stalker.soc.R.drawable.anomaly__sc_ti_clan, ru.stalker.soc.R.drawable.anomaly__sc_ti_gift, ru.stalker.soc.R.drawable.anomaly__sc_ti_contract, ru.stalker.soc.R.drawable.anomaly__sc_ti_squad};

        TopBar(Context context) {
            super(context);
            String[] strArr = TABS;
            this.badges = new int[strArr.length];
            this.online = -1;
            this.balance = -1L;
            this.p = new Paint(3);
            this.tp = new TextPaint(1);
            this.r = new RectF();
            this.tabRects = new RectF[strArr.length];
            this.backRect = new RectF();
            this.meRect = new RectF();
            this.dmRect = new RectF();
            this.icons = new Bitmap[strArr.length];
            this.bar = SocialArt.bmp(context, SocialArt.TOPBAR[0]);
            this.tabOn = SocialArt.bmp(context, ru.stalker.soc.R.drawable.anomaly__sc_ui_tab_on);
            this.ring = SocialArt.bmp(context, ru.stalker.soc.R.drawable.anomaly__sc_ui_ring);
            this.coins = SocialArt.bmp(context, ru.stalker.soc.R.drawable.anomaly__sc_coins);
            this.logo = SocialArt.bmp(context, Lang.english() ? ru.stalker.soc.R.drawable.anomaly__sc_hub_logo_en : ru.stalker.soc.R.drawable.anomaly__sc_hub_logo);
            this.dmIcon = SocialArt.bmp(context, ru.stalker.soc.R.drawable.anomaly__sc_tg_dm);
            for (int i = 0; i < TABS.length; i++) {
                this.icons[i] = SocialArt.bmp(context, ICONS[i]);
                this.tabRects[i] = new RectF();
            }
            setClickable(true);
        }

        private float px(float f) {
            return SocialViews.px(getContext(), f);
        }

        @Override // android.view.View
        protected void onMeasure(int i, int i2) {
            setMeasuredDimension(View.MeasureSpec.getSize(i), Math.round(px(48.0f)));
        }

        @Override // android.view.View
        public boolean onTouchEvent(MotionEvent motionEvent) {
            if (motionEvent.getAction() == 1 && this.listener != null) {
                float x = motionEvent.getX();
                float y = motionEvent.getY();
                if (this.backRect.contains(x, y)) {
                    this.listener.onBack();
                } else if (this.meRect.contains(x, y)) {
                    this.listener.onMe();
                } else if (this.dmRect.contains(x, y)) {
                    this.listener.onDm();
                }
            }
            super.onTouchEvent(motionEvent);
            return true;
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            String str;
            this.p.setColor(-1);
            this.p.setShader(null);
            this.p.setColorFilter(null);
            this.p.setMaskFilter(null);
            float width = getWidth();
            float height = getHeight();
            this.p.setShader(new LinearGradient(0.0f, 0.0f, 0.0f, height, -15592945, -16119287, Shader.TileMode.CLAMP));
            canvas.drawRoundRect(0.0f, 0.0f, width, height, px(6.0f), px(6.0f), this.p);
            this.p.setShader(null);
            this.p.setColor(1089002688);
            this.p.setStyle(Paint.Style.STROKE);
            this.p.setStrokeWidth(Math.max(1.0f, px(1.0f)));
            Canvas canvas2 = canvas;
            canvas2.drawRoundRect(px(0.5f), px(0.5f), width - px(0.5f), height - px(0.5f), px(6.0f), px(6.0f), this.p);
            this.p.setStyle(Paint.Style.FILL);
            float px = (height / 2.0f) - px(1.0f);
            float px2 = px(13.0f);
            float px3 = px(26.0f);
            float f = px3 + px2;
            this.backRect.set(0.0f, 0.0f, px(8.0f) + f, height);
            this.p.setShader(new RadialGradient(px3 - (0.3f * px2), px - (0.4f * px2), px2 * 1.4f, -12961742, -15593200, Shader.TileMode.CLAMP));
            canvas2.drawCircle(px3, px, px2, this.p);
            this.p.setShader(null);
            this.p.setStyle(Paint.Style.STROKE);
            this.p.setStrokeWidth(px(1.3f));
            this.p.setColor(-1712813764);
            canvas2.drawCircle(px3, px, px2, this.p);
            this.p.setColor(-1846292);
            this.p.setStrokeWidth(px(2.0f));
            this.p.setStrokeCap(Paint.Cap.ROUND);
            this.p.setStrokeJoin(Paint.Join.ROUND);
            Path path = new Path();
            path.moveTo(px3 + px(2.5f), px - px(5.0f));
            path.lineTo(px3 - px(2.5f), px);
            path.lineTo(px3 + px(2.5f), px(5.0f) + px);
            canvas2.drawPath(path, this.p);
            this.p.setStyle(Paint.Style.FILL);
            float px4 = f + px(12.0f);
            if (this.logo != null) {
                float px5 = height - px(10.0f);
                float width2 = (this.logo.getWidth() * px5) / this.logo.getHeight();
                float f2 = px5 / 2.0f;
                this.r.set(px4, px - f2, px4 + width2, f2 + px);
                this.p.setColor(-1);
                canvas2.drawBitmap(this.logo, (Rect) null, this.r, this.p);
                px4 += width2 + px(14.0f);
            }
            this.tp.setTypeface(SocialArt.COND);
            this.tp.setTextSize(px(10.0f));
            this.tp.setLetterSpacing(0.16f);
            this.tp.setColor(-11347768);
            int i = this.online;
            if (i >= 0) {
                str = "● " + i + " В ЭФИРЕ";
            } else {
                str = "● СВЯЗЬ…";
            }
            canvas2.drawText(Lang.t(str), px4, px(4.0f) + px, this.tp);
            this.tp.setLetterSpacing(0.0f);
            this.tp.setTextSize(px(12.5f));
            String str2 = this.nick;
            if (str2 == null) {
                str2 = Lang.t("Создать сталкера");
            }
            String str3 = str2;
            float min = Math.min(px(110.0f), this.tp.measureText(str3));
            float px6 = px(34.0f);
            float px7 = (((width - px(22.0f)) - min) - px6) - px(8.0f);
            this.meRect.set(px7 - px(4.0f), 0.0f, width, height);
            float f3 = px6 / 2.0f;
            float f4 = px7 + px6;
            this.r.set(px7, px - f3, f4, f3 + px);
            if (this.nick != null) {
                this.p.setColor(-1);
                SocialViews.drawRingAvatar(canvas2, SocialArt.avatar(getContext(), this.portrait), this.r, this.ring, this.p);
            } else {
                this.p.setColor(-15395825);
                canvas2.drawCircle(this.r.centerX(), this.r.centerY(), px6 * 0.36f, this.p);
                this.p.setColor(-1537732);
                this.p.setStrokeWidth(px(2.2f));
                canvas2.drawLine(this.r.centerX() - px(6.0f), this.r.centerY(), this.r.centerX() + px(6.0f), this.r.centerY(), this.p);
                canvas2 = canvas;
                canvas2.drawLine(this.r.centerX(), this.r.centerY() - px(6.0f), this.r.centerX(), px(6.0f) + this.r.centerY(), this.p);
                SocialArt.fit(canvas2, this.ring, this.r, this.p);
            }
            float px8 = f4 + px(7.0f);
            this.tp.setColor(-1846292);
            canvas2.drawText(TextUtils.ellipsize(str3, this.tp, min, TextUtils.TruncateAt.END).toString(), px8, px - px(1.0f), this.tp);
            if (this.balance >= 0) {
                this.r.set(px8, px(2.0f) + px, px(12.0f) + px8, px(14.0f) + px);
                this.p.setColor(-1);
                SocialArt.fit(canvas2, this.coins, this.r, this.p);
                this.tp.setTextSize(px(11.0f));
                this.tp.setColor(-346497);
                canvas2.drawText(ShopPage.fmt(this.balance), px8 + px(15.0f), px(12.0f) + px, this.tp);
            }
            this.dmRect.setEmpty();
            if (this.nick == null || this.dmIcon == null) {
                return;
            }
            float px9 = px(30.0f);
            float px10 = (px7 - px(16.0f)) - px9;
            float f5 = px10 + px9;
            this.dmRect.set(px10 - px(6.0f), 0.0f, px(6.0f) + f5, height);
            float f6 = px9 / 2.0f;
            float f7 = px - f6;
            this.r.set(px10, f7, f5, px + f6);
            SocialArt.tinted(canvas2, this.dmIcon, this.r, this.dm <= 0 ? -4870502 : -346497, this.p);
            if (this.dm > 0) {
                SocialViews.drawBadge(canvas2, f5 - px(2.0f), px(3.0f) + f7, this.dm, this.p, this.tp, getContext());
            }
        }

        private float drawBeta(Canvas canvas, float f, float f2) {
            float textSize = this.tp.getTextSize();
            float letterSpacing = this.tp.getLetterSpacing();
            int color = this.tp.getColor();
            this.tp.setTextSize(px(7.5f));
            this.tp.setLetterSpacing(0.1f);
            float measureText = this.tp.measureText("БЕТА") + px(6.0f) + f;
            this.r.set(f, f2 - px(6.0f), measureText, px(5.0f) + f2);
            this.p.setStyle(Paint.Style.STROKE);
            this.p.setStrokeWidth(px(1.0f));
            this.p.setColor(-1537732);
            canvas.drawRoundRect(this.r, px(2.0f), px(2.0f), this.p);
            this.p.setStyle(Paint.Style.FILL);
            this.tp.setColor(-1537732);
            canvas.drawText("БЕТА", f + px(3.0f), f2 + px(2.5f), this.tp);
            this.tp.setTextSize(textSize);
            this.tp.setLetterSpacing(letterSpacing);
            this.tp.setColor(color);
            return measureText + px(4.0f);
        }
    }

    static void drawBadge(Canvas canvas, float f, float f2, int i, Paint paint, TextPaint textPaint, Context context) {
        String valueOf = i > 99 ? "99+" : String.valueOf(i);
        float textSize = textPaint.getTextSize();
        float letterSpacing = textPaint.getLetterSpacing();
        textPaint.setTextSize(px(context, 9.5f));
        textPaint.setLetterSpacing(0.0f);
        float max = Math.max(px(context, 15.0f), textPaint.measureText(valueOf) + px(context, 8.0f)) / 2.0f;
        float px = px(context, 15.0f) / 2.0f;
        RectF rectF = new RectF(f - max, f2 - px, max + f, f2 + px);
        paint.setColor(1726305087);
        paint.setMaskFilter(new BlurMaskFilter(px(context, 4.0f), BlurMaskFilter.Blur.NORMAL));
        canvas.drawRoundRect(rectF, px, px, paint);
        paint.setMaskFilter(null);
        paint.setColor(-1748161);
        canvas.drawRoundRect(rectF, px, px, paint);
        textPaint.setColor(-1);
        Paint.Align textAlign = textPaint.getTextAlign();
        textPaint.setTextAlign(Paint.Align.CENTER);
        canvas.drawText(Lang.t(valueOf), f, f2 - ((textPaint.descent() + textPaint.ascent()) / 2.0f), textPaint);
        textPaint.setTextAlign(textAlign);
        textPaint.setTextSize(textSize);
        textPaint.setLetterSpacing(letterSpacing);
    }

    static void drawRingAvatar(Canvas canvas, Bitmap bitmap, RectF rectF, Bitmap bitmap2, Paint paint) {
        float width = rectF.width() * 0.13f;
        drawCircleBitmap(canvas, bitmap, new RectF(rectF.left + width, rectF.top + width, rectF.right - width, rectF.bottom - width), paint);
        SocialArt.fit(canvas, bitmap2, rectF, paint);
    }

    static void drawCircleBitmap(Canvas canvas, Bitmap bitmap, RectF rectF, Paint paint) {
        if (bitmap == null) {
            return;
        }
        BitmapShader bitmapShader = new BitmapShader(bitmap, Shader.TileMode.CLAMP, Shader.TileMode.CLAMP);
        Matrix matrix = new Matrix();
        float max = Math.max(rectF.width() / bitmap.getWidth(), rectF.height() / bitmap.getHeight());
        matrix.setScale(max, max);
        matrix.postTranslate(rectF.centerX() - ((bitmap.getWidth() * max) / 2.0f), rectF.top - ((bitmap.getHeight() * max) * 0.04f));
        bitmapShader.setLocalMatrix(matrix);
        paint.setShader(bitmapShader);
        canvas.drawOval(rectF, paint);
        paint.setShader(null);
    }

    static Avatar avatarOf(Context context, int i, JSONObject jSONObject) {
        Avatar avatar = new Avatar(context, i, jSONObject != null ? jSONObject.optInt("portrait", 1) : 1);
        avatar.frame = HubViews.frameOf(context, jSONObject);
        return avatar;
    }

    static final class Avatar extends View {
        static final int PHOTO = 2;
        static final int RING = 1;
        static final int SQUARE = 0;
        private final Path clip;
        Bitmap frame;
        String look;
        final int mode;
        private final Paint p;
        int portrait;
        private final RectF r;
        boolean selected;
        int state;

        Avatar(Context context, int i, int i2) {
            super(context);
            this.p = new Paint(3);
            this.r = new RectF();
            this.clip = new Path();
            this.mode = i;
            this.portrait = i2;
        }

        void set(int i) {
            this.portrait = i;
            invalidate();
        }

        private float px(float f) {
            return SocialViews.px(getContext(), f);
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            if (this.frame != null && this.mode != 2) {
                drawFramed(canvas);
            } else {
                drawPortrait(canvas);
            }
        }

        private void drawFramed(Canvas canvas) {
            float width = getWidth();
            float height = getHeight();
            float min = Math.min(width, height) / 1.42f;
            this.r.set((width - min) / 2.0f, (height - min) / 2.0f, (width + min) / 2.0f, (height + min) / 2.0f);
            this.p.setShader(null);
            this.p.setColorFilter(null);
            this.p.setMaskFilter(null);
            this.p.setColor(-1);
            SocialViews.drawCircleBitmap(canvas, SocialArt.avatar(getContext(), this.portrait), this.r, this.p);
            HubViews.drawFrame(canvas, this.frame, this.r, this.p);
            if (this.state > 0) {
                float px = px(5.0f);
                float f = 0.6f * px;
                float f2 = this.r.right - f;
                float f3 = this.r.bottom - f;
                this.p.setColor(-15987446);
                canvas.drawCircle(f2, f3, px(2.0f) + px, this.p);
                int i = this.state == 2 ? -9708437 : -2050987;
                this.p.setColor(i);
                this.p.setShadowLayer(px(4.0f), 0.0f, 0.0f, i);
                canvas.drawCircle(f2, f3, px, this.p);
                this.p.clearShadowLayer();
            }
        }

        private void drawPortrait(Canvas canvas) {
            Bitmap res;
            this.p.setColor(-1);
            this.p.setShader(null);
            this.p.setColorFilter(null);
            this.p.setMaskFilter(null);
            float width = getWidth();
            float height = getHeight();
            Bitmap avatar = SocialArt.avatar(getContext(), this.portrait);
            int i = this.mode;
            if (i == 1) {
                this.r.set(0.0f, 0.0f, width, height);
                SocialViews.drawRingAvatar(canvas, avatar, this.r, SocialArt.bmp(getContext(), ru.stalker.soc.R.drawable.anomaly__sc_ui_ring), this.p);
                return;
            }
            if (i == 2) {
                if (this.look == null) {
                    res = null;
                } else {
                    res = SocialArt.res(getContext(), "sc_frame_photo_" + this.look);
                }
                if (res == null) {
                    res = SocialArt.bmp(getContext(), ru.stalker.soc.R.drawable.anomaly__sc_frame_photo);
                }
                Bitmap bitmap = res;
                float min = Math.min(width / bitmap.getWidth(), height / bitmap.getHeight());
                float width2 = bitmap.getWidth() * min;
                float height2 = bitmap.getHeight() * min;
                float f = (width - width2) / 2.0f;
                float f2 = (height - height2) / 2.0f;
                this.r.set((56.0f * min) + f, (55.0f * min) + f2, (744.0f * min) + f, (min * 506.0f) + f2);
                canvas.save();
                canvas.clipRect(this.r);
                SocialArt.cover(canvas, avatar, this.r, 0.5f, 0.38f, this.p);
                this.p.setColor(771751936);
                float f3 = this.r.top;
                while (f3 < this.r.bottom) {
                    canvas.drawRect(this.r.left, f3, this.r.right, f3 + px(1.0f), this.p);
                    f3 += px(3.0f);
                }
                this.p.setShader(new RadialGradient(this.r.centerX(), this.r.centerY() - (this.r.height() * 0.1f), this.r.width() * 0.75f, new int[]{0, 0, -2013265920}, new float[]{0.0f, 0.6f, 1.0f}, Shader.TileMode.CLAMP));
                canvas.drawRect(this.r, this.p);
                this.p.setShader(null);
                canvas.restore();
                this.p.setColor(-1);
                this.r.set(f, f2, width2 + f, height2 + f2);
                canvas.drawBitmap(bitmap, (Rect) null, this.r, this.p);
                return;
            }
            float px = px(4.0f);
            this.r.set(px(1.0f), px(1.0f), width - px(1.0f), height - px(1.0f));
            this.clip.reset();
            this.clip.addRoundRect(this.r, px, px, Path.Direction.CW);
            canvas.save();
            canvas.clipPath(this.clip);
            SocialArt.cover(canvas, avatar, this.r, 0.5f, 0.4f, this.p);
            canvas.restore();
            this.p.setStyle(Paint.Style.STROKE);
            this.p.setStrokeWidth(px(this.selected ? 2.5f : 1.0f));
            this.p.setColor(this.selected ? -1537732 : 872415231);
            canvas.drawRoundRect(this.r, px, px, this.p);
            this.p.setStyle(Paint.Style.FILL);
            if (this.selected) {
                float px2 = width - px(10.0f);
                float px3 = px(10.0f);
                this.p.setColor(-1537732);
                canvas.drawCircle(px2, px3, px(7.5f), this.p);
                this.p.setColor(-15068666);
                this.p.setStyle(Paint.Style.STROKE);
                this.p.setStrokeWidth(px(1.8f));
                this.p.setStrokeCap(Paint.Cap.ROUND);
                Path path = new Path();
                path.moveTo(px2 - px(3.5f), px3);
                path.lineTo(px2 - px(1.0f), px(2.6f) + px3);
                path.lineTo(px2 + px(3.5f), px3 - px(2.6f));
                canvas.drawPath(path, this.p);
                this.p.setStyle(Paint.Style.FILL);
            }
            if (this.state > 0) {
                float px4 = px(5.5f);
                float px5 = (width - px4) - px(1.0f);
                float px6 = (height - px4) - px(1.0f);
                this.p.setColor(-15987446);
                canvas.drawCircle(px5, px6, px(2.0f) + px4, this.p);
                int i2 = this.state == 2 ? -9708437 : -2050987;
                this.p.setColor(i2);
                this.p.setShadowLayer(px(4.0f), 0.0f, 0.0f, i2);
                canvas.drawCircle(px5, px6, px4, this.p);
                this.p.clearShadowLayer();
            }
        }
    }

    static final class Hex extends View {
        int color;
        int emblem;
        private final Paint p;
        private final Path path;
        private final RectF r;

        Hex(Context context, int i, int i2) {
            super(context);
            this.p = new Paint(3);
            this.r = new RectF();
            this.path = new Path();
            this.emblem = i;
            this.color = i2;
        }

        void set(int i, int i2) {
            this.emblem = i;
            this.color = i2;
            invalidate();
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            this.p.setColor(-1);
            this.p.setShader(null);
            this.p.setColorFilter(null);
            this.p.setMaskFilter(null);
            draw(canvas, getContext(), 0.0f, 0.0f, getWidth(), getHeight(), this.emblem, this.color, this.p, this.r, this.path);
        }

        static void draw(Canvas canvas, Context context, float f, float f2, float f3, float f4, int i, int i2, Paint paint, RectF rectF, Path path) {
            Bitmap bmp = SocialArt.bmp(context, ru.stalker.soc.R.drawable.anomaly__sc_ui_hex);
            float min = Math.min(f3 / bmp.getWidth(), f4 / bmp.getHeight());
            float width = bmp.getWidth() * min;
            float height = bmp.getHeight() * min;
            float f5 = f + ((f3 - width) / 2.0f);
            float f6 = f2 + ((f4 - height) / 2.0f);
            int clanColor = SocialArt.clanColor(i2);
            paint.setColor(-1);
            float f7 = f5 + (width / 2.0f);
            float f8 = (height / 2.0f) + f6;
            float f9 = 0.4f * width;
            float f10 = 0.42f * height;
            path.reset();
            int i3 = 0;
            while (i3 < 6) {
                float f11 = height;
                double d = ((i3 * 3.141592653589793d) / 3.0d) - 1.5707963267948966d;
                float cos = f7 + (((float) Math.cos(d)) * f9);
                float f12 = f8;
                float sin = f12 + (((float) Math.sin(d)) * f10);
                if (i3 == 0) {
                    path.moveTo(cos, sin);
                } else {
                    path.lineTo(cos, sin);
                }
                i3++;
                f8 = f12;
                height = f11;
            }
            float f13 = height;
            float f14 = f8;
            path.close();
            float f15 = width * 0.5f;
            int i4 = 16777215 & clanColor;
            paint.setShader(new RadialGradient(f7, f14 - (f13 * 0.08f), f15, new int[]{1996488704 | i4, -16054265}, (float[]) null, Shader.TileMode.CLAMP));
            canvas.drawPath(path, paint);
            paint.setShader(null);
            float f16 = 0.27f * width;
            rectF.set(f7 - f16, f14 - f16, f7 + f16, f14 + f16);
            paint.setMaskFilter(new BlurMaskFilter(Math.max(1.0f, 0.05f * width), BlurMaskFilter.Blur.NORMAL));
            SocialArt.tinted(canvas, SocialArt.symbol(context, i), rectF, i4 | (-1728053248), paint);
            paint.setMaskFilter(null);
            SocialArt.tinted(canvas, SocialArt.symbol(context, i), rectF, clanColor, paint);
            paint.setColor(-1);
            rectF.set(f5, f6, f5 + width, f6 + f13);
            canvas.drawBitmap(bmp, (Rect) null, rectF, paint);
        }
    }

    static final class Plate extends View {
        static final int[] AMBER_SPEC = {ru.stalker.soc.R.drawable.anomaly__plate_amber, 240, 70, 240, 70};
        static final int[] STEEL_SPEC = {ru.stalker.soc.R.drawable.anomaly__plate, 180, 70, 180, 70};
        final boolean amber;
        boolean busy;
        private final Paint p;
        private float press;
        private final RectF r;
        String text;
        float textDp;
        private final TextPaint tp;

        Plate(Context context, String str, boolean z) {
            super(context);
            this.textDp = 15.0f;
            this.p = new Paint(3);
            this.tp = new TextPaint(1);
            this.r = new RectF();
            this.text = str;
            this.amber = z;
            setClickable(true);
        }

        void setText(String str) {
            this.text = str;
            invalidate();
        }

        @Override // android.view.View
        public void setPressed(boolean z) {
            super.setPressed(z);
            animate().scaleX(z ? 0.96f : 1.0f).scaleY(z ? 0.96f : 1.0f).setDuration(z ? 60L : 180L).start();
            this.press = z ? 1.0f : 0.0f;
            invalidate();
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            this.p.setColor(-1);
            this.p.setShader(null);
            this.p.setColorFilter(null);
            this.p.setMaskFilter(null);
            float width = getWidth();
            float height = getHeight();
            float px = SocialViews.px(getContext(), 6.0f);
            float max = Math.max(1.0f, SocialViews.px(getContext(), 1.0f));
            if (this.amber) {
                max = SocialViews.px(getContext(), 3.0f);
            }
            this.r.set(max, max, width - max, height - max);
            Skin.drawPlate(canvas, this.p, this.r, px, this.amber, isEnabled(), this.press, "anomaly", getResources().getDisplayMetrics().density);
            this.p.setAlpha(255);
            this.tp.setTypeface(SocialArt.COND);
            this.tp.setTextSize(SocialViews.px(getContext(), this.textDp));
            this.tp.setLetterSpacing(0.2f);
            this.tp.setTextAlign(Paint.Align.CENTER);
            String upperCase = this.busy ? "…" : Lang.t(this.text).toUpperCase(SocialViews.RU);
            float px2 = width - SocialViews.px(getContext(), 20.0f);
            if (this.tp.measureText(upperCase) > px2) {
                TextPaint textPaint = this.tp;
                textPaint.setTextSize((textPaint.getTextSize() * px2) / this.tp.measureText(upperCase));
            }
            this.tp.setLetterSpacing(0.14f);
            this.tp.setColor(Skin.buttonText("anomaly", this.amber, isEnabled()));
            canvas.drawText(upperCase, width / 2.0f, (height / 2.0f) - ((this.tp.descent() + this.tp.ascent()) / 2.0f), this.tp);
        }
    }

    static final class Seal extends View {
        final String label;
        private final Paint p;
        private final RectF r;
        private final TextPaint tp;
        final String value;

        Seal(Context context, String str, String str2) {
            super(context);
            this.p = new Paint(3);
            this.tp = new TextPaint(1);
            this.r = new RectF();
            this.value = str;
            this.label = str2;
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            this.p.setColor(-1);
            this.p.setShader(null);
            this.p.setColorFilter(null);
            this.p.setMaskFilter(null);
            float width = getWidth();
            float height = getHeight();
            float min = Math.min(width, height);
            this.r.set((width - min) / 2.0f, (height - min) / 2.0f, (width + min) / 2.0f, (height + min) / 2.0f);
            SocialArt.fit(canvas, SocialArt.bmp(getContext(), ru.stalker.soc.R.drawable.anomaly__sc_ui_seal), this.r, this.p);
            this.tp.setTypeface(SocialArt.COND);
            this.tp.setTextAlign(Paint.Align.CENTER);
            this.tp.setTextSize(0.27f * min);
            this.tp.setColor(-346497);
            this.tp.setShadowLayer(0.1f * min, 0.0f, 0.0f, -1427601092);
            float f = width / 2.0f;
            float f2 = height / 2.0f;
            canvas.drawText(Lang.t(this.value), f, (0.04f * min) + f2, this.tp);
            this.tp.clearShadowLayer();
            this.tp.setTextSize(0.115f * min);
            this.tp.setLetterSpacing(0.12f);
            this.tp.setColor(-3294249);
            this.tp.setShadowLayer(2.0f, 0.0f, 1.0f, -16777216);
            canvas.drawText(Lang.t(this.label.toUpperCase(SocialViews.RU)), f, f2 + (min * 0.2f), this.tp);
            this.tp.clearShadowLayer();
            this.tp.setLetterSpacing(0.0f);
        }
    }

    static final class Tile extends View {
        int count;
        Bitmap icon;
        private final Paint p;
        private final RectF r;
        private final TextPaint tp;

        Tile(Context context, Bitmap bitmap, int i) {
            super(context);
            this.p = new Paint(3);
            this.tp = new TextPaint(1);
            this.r = new RectF();
            this.icon = bitmap;
            this.count = i;
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            this.p.setColor(-1);
            this.p.setShader(null);
            this.p.setColorFilter(null);
            this.p.setMaskFilter(null);
            float width = getWidth();
            float height = getHeight();
            this.r.set(0.0f, 0.0f, width, height);
            canvas.drawBitmap(SocialArt.bmp(getContext(), ru.stalker.soc.R.drawable.anomaly__sc_ui_tile), (Rect) null, this.r, this.p);
            this.p.setShader(new RadialGradient(width / 2.0f, 0.55f * height, 0.45f * width, 870877500, 15239484, Shader.TileMode.CLAMP));
            canvas.drawRect(this.r, this.p);
            this.p.setShader(null);
            if (this.icon != null) {
                this.r.set(0.13f * width, 0.15f * height, 0.87f * width, 0.85f * height);
                SocialArt.fit(canvas, this.icon, this.r, this.p);
            }
            if (this.count > 1) {
                this.tp.setTypeface(SocialArt.COND);
                this.tp.setTextSize(SocialViews.px(getContext(), 9.5f));
                this.tp.setColor(-1846292);
                this.tp.setTextAlign(Paint.Align.RIGHT);
                this.tp.setShadowLayer(2.0f, 0.0f, 1.0f, -16777216);
                canvas.drawText(Lang.t("×" + this.count), width - (width * 0.12f), height - (0.12f * height), this.tp);
                this.tp.clearShadowLayer();
            }
        }
    }

    static final class DogTag extends View {
        String nick;
        private final Paint p;
        private final RectF r;
        String sub;
        private final TextPaint tp;

        DogTag(Context context, String str, String str2) {
            super(context);
            this.p = new Paint(3);
            this.tp = new TextPaint(1);
            this.r = new RectF();
            this.nick = str;
            this.sub = str2;
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            this.p.setColor(-1);
            this.p.setShader(null);
            this.p.setColorFilter(null);
            this.p.setMaskFilter(null);
            Bitmap bmp = SocialArt.bmp(getContext(), ru.stalker.soc.R.drawable.anomaly__sc_ui_dogtag);
            float width = getWidth();
            float height = getHeight();
            float min = Math.min(width / bmp.getWidth(), height / bmp.getHeight());
            float width2 = bmp.getWidth() * min;
            float height2 = bmp.getHeight() * min;
            float f = (width - width2) / 2.0f;
            float f2 = (height - height2) / 2.0f;
            this.r.set(f, f2, f + width2, f2 + height2);
            canvas.drawBitmap(bmp, (Rect) null, this.r, this.p);
            float f3 = (0.36f * width2) + f;
            float f4 = f + (width2 * 0.95f);
            float f5 = f2 + (0.5f * height2);
            this.tp.setTypeface(SocialArt.COND);
            this.tp.setTextAlign(Paint.Align.CENTER);
            this.tp.setLetterSpacing(0.16f);
            float f6 = 0.24f * height2;
            this.tp.setTextSize(f6);
            String upperCase = this.nick.toUpperCase(SocialViews.RU);
            float measureText = this.tp.measureText(upperCase);
            float f7 = f4 - f3;
            if (measureText > f7) {
                this.tp.setTextSize(Math.max(0.45f * f6, (f6 * f7) / measureText));
            }
            String charSequence = TextUtils.ellipsize(upperCase, this.tp, f7, TextUtils.TruncateAt.END).toString();
            this.tp.setColor(1728053247);
            float f8 = (f3 + f4) / 2.0f;
            float f9 = (0.02f * height2) + f5;
            canvas.drawText(Lang.t(charSequence), f8, 1.2f + f9, this.tp);
            this.tp.setColor(-14013914);
            canvas.drawText(Lang.t(charSequence), f8, f9, this.tp);
            if (this.sub != null) {
                this.tp.setTextSize(0.1f * height2);
                this.tp.setColor(-12961228);
                canvas.drawText(Lang.t(this.sub), f8, f5 + (height2 * 0.2f), this.tp);
            }
            this.tp.setLetterSpacing(0.0f);
        }
    }

    static final class Pda extends View {
        String label;
        String level;
        boolean live;
        private final Paint p;
        private final RectF r;
        private final TextPaint tp;

        Pda(Context context, String str, String str2, boolean z) {
            super(context);
            this.p = new Paint(3);
            this.tp = new TextPaint(1);
            this.r = new RectF();
            this.level = str;
            this.label = str2;
            this.live = z;
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float f;
            float f2;
            float f3;
            this.p.setColor(-1);
            this.p.setShader(null);
            this.p.setColorFilter(null);
            this.p.setMaskFilter(null);
            Bitmap bmp = SocialArt.bmp(getContext(), ru.stalker.soc.R.drawable.anomaly__sc_ui_pda);
            float width = getWidth();
            float height = getHeight();
            float min = Math.min(width / bmp.getWidth(), height / bmp.getHeight());
            float width2 = bmp.getWidth() * min;
            float height2 = bmp.getHeight() * min;
            float f4 = (width - width2) / 2.0f;
            float f5 = (height - height2) / 2.0f;
            this.r.set((104.0f * min) + f4, (168.0f * min) + f5, (696.0f * min) + f4, (min * 478.0f) + f5);
            canvas.save();
            canvas.clipRect(this.r);
            this.p.setColor(-16118005);
            canvas.drawRect(this.r, this.p);
            float[] fArr = this.level == null ? null : SocialViews.LEVEL_POS.get(this.level);
            Bitmap bmp2 = SocialArt.bmp(getContext(), ru.stalker.soc.R.drawable.anomaly__sc_map);
            if (fArr == null || bmp2 == null) {
                f = 0.0f;
                f2 = 5.0f;
                f3 = 1.0f;
            } else {
                float width3 = bmp2.getWidth() / 3.2f;
                f2 = 5.0f;
                float height3 = (this.r.height() * width3) / this.r.width();
                float width4 = fArr[0] * bmp2.getWidth();
                float height4 = fArr[1] * bmp2.getHeight();
                f3 = 1.0f;
                float max = Math.max(0.0f, Math.min(bmp2.getWidth() - width3, width4 - (width3 / 2.0f)));
                float max2 = Math.max(0.0f, Math.min(bmp2.getHeight() - height3, height4 - (height3 / 2.0f)));
                canvas.drawBitmap(bmp2, new Rect(Math.round(max), Math.round(max2), Math.round(max + width3), Math.round(max2 + height3)), this.r, this.p);
                this.p.setColor(1075460648);
                canvas.drawRect(this.r, this.p);
                float width5 = this.r.left + (((width4 - max) / width3) * this.r.width());
                float height5 = this.r.top + (((height4 - max2) / height3) * this.r.height());
                int i = this.live ? -9708437 : -2050987;
                float phase = SocialViews.phase();
                this.p.setStyle(Paint.Style.STROKE);
                this.p.setStrokeWidth(SocialViews.px(getContext(), 1.5f));
                this.p.setColor((16777215 & i) | (((int) ((1.0f - phase) * 200.0f)) << 24));
                canvas.drawCircle(width5, height5, SocialViews.px(getContext(), (phase * 16.0f) + 5.0f), this.p);
                this.p.setStyle(Paint.Style.FILL);
                this.p.setColor(i);
                f = 0.0f;
                this.p.setShadowLayer(SocialViews.px(getContext(), 6.0f), 0.0f, 0.0f, i);
                canvas.drawCircle(width5, height5, SocialViews.px(getContext(), 4.5f), this.p);
                this.p.clearShadowLayer();
            }
            this.p.setColor(805306368);
            float f6 = this.r.top;
            while (f6 < this.r.bottom) {
                canvas.drawRect(this.r.left, f6, this.r.right, SocialViews.px(getContext(), f3) + f6, this.p);
                f6 += SocialViews.px(getContext(), 3.0f);
                f = f;
                f3 = 1.0f;
            }
            float f7 = f;
            this.tp.setTypeface(SocialArt.COND);
            this.tp.setTextSize(SocialViews.px(getContext(), 8.5f));
            this.tp.setLetterSpacing(0.14f);
            this.tp.setColor(-1846292);
            this.tp.setShadowLayer(3.0f, f7, f7, -16777216);
            canvas.drawText(Lang.t(TextUtils.ellipsize(this.label, this.tp, this.r.width() - SocialViews.px(getContext(), 10.0f), TextUtils.TruncateAt.END).toString()), this.r.left + SocialViews.px(getContext(), f2), this.r.top + SocialViews.px(getContext(), 11.0f), this.tp);
            this.tp.clearShadowLayer();
            canvas.restore();
            this.p.setColor(-1);
            this.r.set(f4, f5, width2 + f4, height2 + f5);
            canvas.drawBitmap(bmp, (Rect) null, this.r, this.p);
            if (fArr != null) {
                postInvalidateDelayed(40L);
            }
        }
    }

    static final class Stage extends View {
        private final Path beam;
        private final long born;
        boolean coins;
        private final float[][] dust;
        Bitmap item;
        String name;
        private final Paint p;
        private final RectF r;
        String sub;
        String tier;
        int tierColor;
        private final TextPaint tp;

        Stage(Context context) {
            super(context);
            this.tierColor = -18326;
            this.p = new Paint(3);
            this.tp = new TextPaint(1);
            this.r = new RectF();
            this.beam = new Path();
            float[][] fArr = (float[][]) Array.newInstance((Class<?>) Float.TYPE, 28, 3);
            this.dust = fArr;
            this.born = SystemClock.uptimeMillis();
            Random random = new Random(7L);
            for (float[] fArr2 : fArr) {
                fArr2[0] = random.nextFloat();
                fArr2[1] = random.nextFloat();
                fArr2[2] = (random.nextFloat() * 0.7f) + 0.3f;
            }
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            this.p.setColor(-1);
            this.p.setShader(null);
            this.p.setColorFilter(null);
            this.p.setMaskFilter(null);
            float width = getWidth();
            float height = getHeight();
            float uptimeMillis = (SystemClock.uptimeMillis() - this.born) / 1000.0f;
            float f = width / 2.0f;
            this.p.setShader(new RadialGradient(f, height, Math.max(width, height), -15266277, -16119288, Shader.TileMode.CLAMP));
            canvas.drawRect(0.0f, 0.0f, width, height, this.p);
            this.p.setShader(new RadialGradient(f, height * 0.56f, Math.min(width, height) * 0.75f, (Math.round(((((float) Math.sin(1.6f * uptimeMillis)) * 0.15f) + 0.85f) * 64.0f) << 24) | 15763764, 15239484, Shader.TileMode.CLAMP));
            canvas.drawRect(0.0f, 0.0f, width, height, this.p);
            this.beam.reset();
            float f2 = (-height) * 0.1f;
            this.beam.moveTo(0.42f * width, f2);
            this.beam.lineTo(0.58f * width, f2);
            float f3 = 0.92f * height;
            this.beam.lineTo(0.82f * width, f3);
            this.beam.lineTo(0.18f * width, f3);
            this.beam.close();
            this.p.setShader(new LinearGradient(0.0f, 0.0f, 0.0f, height, 620480154, 16500378, Shader.TileMode.CLAMP));
            canvas.drawPath(this.beam, this.p);
            float f4 = height * 0.84f;
            float f5 = width * 0.38f;
            this.p.setShader(new RadialGradient(f, f4, f5, 1441302844, 15239484, Shader.TileMode.CLAMP));
            canvas.save();
            float f6 = 1.0f;
            canvas.scale(1.0f, 0.16f, f, f4);
            canvas.drawCircle(f, f4, f5, this.p);
            canvas.restore();
            this.p.setShader(null);
            float[][] fArr = this.dust;
            int length = fArr.length;
            char c = 0;
            int i = 0;
            while (i < length) {
                float[] fArr2 = fArr[i];
                float f7 = fArr2[1];
                float f8 = fArr2[2];
                float sin = fArr2[c] + (((float) Math.sin((f8 * uptimeMillis) + (9.0f * r19))) * 0.01f);
                this.p.setColor((((int) ((180.0f * fArr2[2]) * ((((float) Math.sin(((uptimeMillis * 2.0f) * r14) + (fArr2[1] * 7.0f))) * 0.5f) + 0.5f))) << 24) | 16763808);
                canvas.drawCircle(sin * width, ((((f7 - ((0.012f * uptimeMillis) * f8)) % f6) + f6) % f6) * height, SocialViews.px(getContext(), fArr2[2] + 0.8f), this.p);
                i++;
                length = length;
                f6 = 1.0f;
                c = 0;
            }
            if (this.item != null) {
                canvas.save();
                float f9 = height * 0.5f;
                canvas.rotate(this.coins ? 0.0f : -4.0f, f, f9);
                float min = this.coins ? Math.min(width, height) * 0.62f : 0.78f * width;
                if (this.coins) {
                    f9 = min;
                }
                float f10 = min / 2.0f;
                float f11 = 0.47f * height;
                float f12 = f9 / 2.0f;
                this.r.set(f - f10, f11 - f12, f + f10, f11 + f12);
                this.p.setColor(-1442840576);
                this.p.setMaskFilter(new BlurMaskFilter(SocialViews.px(getContext(), 14.0f), BlurMaskFilter.Blur.NORMAL));
                canvas.drawOval(new RectF(this.r.left + (this.r.width() * 0.1f), this.r.bottom - (this.r.height() * 0.12f), this.r.right - (this.r.width() * 0.1f), this.r.bottom + (this.r.height() * 0.12f)), this.p);
                this.p.setMaskFilter(null);
                this.p.setColor(-1);
                SocialArt.fit(canvas, this.item, this.r, this.p);
                canvas.restore();
            }
            float px = SocialViews.px(getContext(), 12.0f);
            if (this.tier != null) {
                this.tp.setTypeface(SocialArt.COND);
                this.tp.setTextSize(SocialViews.px(getContext(), 9.5f));
                this.tp.setLetterSpacing(0.2f);
                this.r.set(px, px, this.tp.measureText(this.tier) + SocialViews.px(getContext(), 16.0f) + px, SocialViews.px(getContext(), 20.0f) + px);
                this.p.setColor((this.tierColor & 16777215) | 436207616);
                canvas.drawRect(this.r, this.p);
                this.p.setStyle(Paint.Style.STROKE);
                this.p.setStrokeWidth(SocialViews.px(getContext(), 1.0f));
                this.p.setColor((this.tierColor & 16777215) | (-1728053248));
                canvas.drawRect(this.r, this.p);
                this.p.setStyle(Paint.Style.FILL);
                this.tp.setColor(this.tierColor);
                canvas.drawText(Lang.t(this.tier), SocialViews.px(getContext(), 8.0f) + px, this.r.centerY() - ((this.tp.descent() + this.tp.ascent()) / 2.0f), this.tp);
            }
            if (this.name != null) {
                this.tp.setTypeface(SocialArt.COND);
                this.tp.setLetterSpacing(0.03f);
                this.tp.setTextSize(SocialViews.px(getContext(), 23.0f));
                this.tp.setColor(-1846292);
                this.tp.setShadowLayer(3.0f, 0.0f, 2.0f, -16777216);
                float f13 = width - (2.0f * px);
                float f14 = height - px;
                canvas.drawText(Lang.t(TextUtils.ellipsize(this.name, this.tp, f13, TextUtils.TruncateAt.END).toString()), px, f14 - SocialViews.px(getContext(), 17.0f), this.tp);
                this.tp.clearShadowLayer();
                if (this.sub != null) {
                    this.tp.setTextSize(SocialViews.px(getContext(), 10.5f));
                    this.tp.setLetterSpacing(0.1f);
                    this.tp.setColor(-1537732);
                    canvas.drawText(Lang.t(TextUtils.ellipsize(this.sub.toUpperCase(SocialViews.RU), this.tp, f13, TextUtils.TruncateAt.END).toString()), px, f14, this.tp);
                }
            }
            if (isShown()) {
                postInvalidateDelayed(33L);
            }
        }
    }

    static final class ZoneMap extends View {
        static final String[] FILTERS = {"ВСЕ", "ЗОВ", "ТЕНЬ", "НЕБО", "АНОМАЛИЯ", "СОЛЯНКА", "TRUE STALKER"};
        static final String[] FILTER_GAMES = {null, "cop", "soc", "cs", "anomaly", "ns", "ts"};
        private final Path clip;
        private float downX;
        private float downY;
        private boolean dragging;
        int filter;
        final Map<String, Object[]> flags;
        String focusLevel;
        private float fx;
        private float fy;
        private final List<Object[]> hits;
        private final RectF in;
        int inGame;
        int inLauncher;
        MapListener listener;
        private final Paint p;
        final List<JSONObject> people;
        private final RectF r;
        private final RectF[] segRects;
        private final RectF src;
        private float startFx;
        private float startFy;
        private final TextPaint tp;

        boolean shown(String str) {
            int i = this.filter;
            if (i == 0) {
                return true;
            }
            String[] strArr = FILTER_GAMES;
            return i < strArr.length && strArr[i].equals(str);
        }

        ZoneMap(Context context) {
            super(context);
            this.people = new ArrayList();
            this.flags = new HashMap();
            this.fx = 0.5f;
            this.fy = 0.5f;
            this.p = new Paint(3);
            this.tp = new TextPaint(1);
            this.r = new RectF();
            this.in = new RectF();
            this.src = new RectF();
            this.segRects = new RectF[FILTERS.length];
            int i = 0;
            while (true) {
                RectF[] rectFArr = this.segRects;
                if (i >= rectFArr.length) {
                    this.hits = new ArrayList();
                    this.clip = new Path();
                    setClickable(true);
                    return;
                }
                rectFArr[i] = new RectF();
                i++;
            }
        }

        private float px(float f) {
            return SocialViews.px(getContext(), f);
        }

        void setPeople(List<JSONObject> list, int i, int i2) {
            this.people.clear();
            this.people.addAll(list);
            this.inGame = i;
            this.inLauncher = i2;
            invalidate();
        }

        @Override // android.view.View
        public boolean onTouchEvent(MotionEvent motionEvent) {
            int actionMasked = motionEvent.getActionMasked();
            if (actionMasked == 0) {
                this.downX = motionEvent.getX();
                this.downY = motionEvent.getY();
                this.startFx = this.fx;
                this.startFy = this.fy;
                this.dragging = false;
                getParent().requestDisallowInterceptTouchEvent(true);
            } else if (actionMasked != 1) {
                if (actionMasked == 2) {
                    float x = motionEvent.getX() - this.downX;
                    float y = motionEvent.getY() - this.downY;
                    if (!this.dragging && Math.hypot(x, y) > px(8.0f)) {
                        this.dragging = true;
                    }
                    if (this.dragging && this.src.width() > 0.0f) {
                        Bitmap bmp = SocialArt.bmp(getContext(), ru.stalker.soc.R.drawable.anomaly__sc_map);
                        float width = this.src.width() / this.in.width();
                        this.fx = this.startFx - ((x * width) / bmp.getWidth());
                        this.fy = this.startFy - ((y * width) / bmp.getHeight());
                        invalidate();
                    }
                }
            } else if (!this.dragging && this.listener != null) {
                float x2 = motionEvent.getX();
                float y2 = motionEvent.getY();
                for (int i = 0; i < FILTERS.length; i++) {
                    if (this.segRects[i].contains(x2, y2)) {
                        this.listener.onFilter(i);
                        return true;
                    }
                }
                for (Object[] objArr : this.hits) {
                    float[] fArr = (float[]) objArr[0];
                    if (Math.hypot(x2 - fArr[0], y2 - fArr[1]) < px(26.0f)) {
                        this.listener.onLevel((String) objArr[1]);
                        return true;
                    }
                }
                this.listener.onLevel(null);
            }
            return true;
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            int i;
            int i2;
            JSONObject jSONObject;
            char c;
            RectF rectF;
            ZoneMap zoneMap = this;
            Canvas canvas2 = canvas;
            zoneMap.p.setColor(-1);
            zoneMap.p.setShader(null);
            zoneMap.p.setColorFilter(null);
            zoneMap.p.setMaskFilter(null);
            float width = zoneMap.getWidth();
            float height = zoneMap.getHeight();
            Bitmap bmp = SocialArt.bmp(zoneMap.getContext(), ru.stalker.soc.R.drawable.anomaly__sc_map);
            float px = zoneMap.px(9.0f);
            zoneMap.in.set(px, px, width - px, height - px);
            canvas2.save();
            zoneMap.clip.reset();
            zoneMap.clip.addRoundRect(zoneMap.in, zoneMap.px(3.0f), zoneMap.px(3.0f), Path.Direction.CW);
            canvas2.clipPath(zoneMap.clip);
            float max = Math.max(zoneMap.in.width() / bmp.getWidth(), zoneMap.in.height() / bmp.getHeight()) * 1.08f;
            float width2 = zoneMap.in.width() / max;
            float height2 = zoneMap.in.height() / max;
            float f = width2 / 2.0f;
            float f2 = 1.0f;
            zoneMap.fx = Math.max(f / bmp.getWidth(), Math.min(1.0f - (f / bmp.getWidth()), zoneMap.fx));
            float f3 = height2 / 2.0f;
            zoneMap.fy = Math.max(f3 / bmp.getHeight(), Math.min(1.0f - (f3 / bmp.getHeight()), zoneMap.fy));
            float width3 = (zoneMap.fx * bmp.getWidth()) - f;
            float height3 = (zoneMap.fy * bmp.getHeight()) - f3;
            float f4 = width2 + width3;
            float f5 = height2 + height3;
            zoneMap.src.set(width3, height3, f4, f5);
            zoneMap.p.setColor(-1);
            canvas2.drawBitmap(bmp, new Rect(Math.round(width3), Math.round(height3), Math.round(f4), Math.round(f5)), zoneMap.in, zoneMap.p);
            zoneMap.p.setColor(940581912);
            canvas2.drawRect(zoneMap.in, zoneMap.p);
            zoneMap.p.setColor(307419336);
            float f6 = zoneMap.in.left;
            while (f6 < zoneMap.in.right) {
                canvas2.drawRect(f6, zoneMap.in.top, f6 + 1.0f, zoneMap.in.bottom, zoneMap.p);
                f6 += zoneMap.px(40.0f);
                canvas2 = canvas;
            }
            for (float f7 = zoneMap.in.top; f7 < zoneMap.in.bottom; f7 += zoneMap.px(40.0f)) {
                canvas.drawRect(zoneMap.in.left, f7, zoneMap.in.right, f7 + 1.0f, zoneMap.p);
            }
            float phase = SocialViews.phase();
            canvas.save();
            canvas.rotate(phase * 360.0f, zoneMap.in.centerX(), zoneMap.in.centerY());
            zoneMap.p.setShader(new SweepGradient(zoneMap.in.centerX(), zoneMap.in.centerY(), new int[]{5429448, 5429448, 642963656, 1521156080}, new float[]{0.0f, 0.84f, 0.985f, 1.0f}));
            canvas.drawCircle(zoneMap.in.centerX(), zoneMap.in.centerY(), Math.max(zoneMap.in.width(), zoneMap.in.height()), zoneMap.p);
            zoneMap.p.setShader(null);
            canvas.restore();
            Bitmap res = SocialArt.res(zoneMap.getContext(), "sc_flag");
            Iterator<Map.Entry<String, Object[]>> it = zoneMap.flags.entrySet().iterator();
            while (true) {
                i = 2;
                i2 = 0;
                if (!it.hasNext()) {
                    break;
                }
                Map.Entry<String, Object[]> next = it.next();
                float[] fArr = SocialViews.LEVEL_POS.get(next.getKey());
                if (fArr != null && res != null && zoneMap.shown((String) next.getValue()[0])) {
                    float width4 = (zoneMap.in.left + (((fArr[0] * bmp.getWidth()) - width3) * max)) - zoneMap.px(30.0f);
                    float height4 = zoneMap.in.top + (((fArr[1] * bmp.getHeight()) - height3) * max) + zoneMap.px(2.0f);
                    float px2 = zoneMap.px(30.0f);
                    float f8 = px2 / 2.0f;
                    Iterator<Map.Entry<String, Object[]>> it2 = it;
                    zoneMap.r.set(width4 - f8, height4 - px2, width4 + f8, height4);
                    zoneMap.p.setColor(-1);
                    zoneMap.p.setShadowLayer(zoneMap.px(4.0f), 0.0f, 0.0f, -872415232);
                    SocialArt.tinted(canvas, res, zoneMap.r, ((Integer) next.getValue()[1]).intValue(), zoneMap.p);
                    zoneMap.p.clearShadowLayer();
                    zoneMap.tp.setTypeface(SocialArt.COND);
                    zoneMap.tp.setTextSize(zoneMap.px(9.0f));
                    zoneMap.tp.setLetterSpacing(0.08f);
                    zoneMap.tp.setTextAlign(Paint.Align.CENTER);
                    zoneMap.tp.setShadowLayer(zoneMap.px(3.0f), 0.0f, 0.0f, -16777216);
                    zoneMap.tp.setColor(((Integer) next.getValue()[1]).intValue());
                    canvas.drawText(Lang.t("[" + String.valueOf(next.getValue()[2]) + "]"), width4, height4 + zoneMap.px(10.0f), zoneMap.tp);
                    zoneMap.tp.clearShadowLayer();
                    zoneMap.tp.setTextAlign(Paint.Align.LEFT);
                    zoneMap.tp.setLetterSpacing(0.0f);
                    it = it2;
                }
            }
            HashMap hashMap = new HashMap();
            ArrayList<String> arrayList = new ArrayList();
            for (JSONObject jSONObject2 : zoneMap.people) {
                JSONObject optJSONObject = jSONObject2.optJSONObject("online");
                if (optJSONObject != null) {
                    if ("game".equals(optJSONObject.optString("state")) && zoneMap.shown(optJSONObject.optString("game"))) {
                        String optString = optJSONObject.optString("level", "");
                        if (SocialViews.LEVEL_POS.containsKey(optString)) {
                            if (!hashMap.containsKey(optString)) {
                                hashMap.put(optString, new ArrayList());
                                arrayList.add(optString);
                            }
                            ((List) hashMap.get(optString)).add(jSONObject2);
                        }
                    }
                }
            }
            zoneMap.hits.clear();
            ArrayList arrayList2 = new ArrayList();
            for (String str : arrayList) {
                float[] fArr2 = SocialViews.LEVEL_POS.get(str);
                float width5 = zoneMap.in.left + (((fArr2[0] * bmp.getWidth()) - width3) * max);
                float height5 = zoneMap.in.top + (((fArr2[1] * bmp.getHeight()) - height3) * max);
                float px3 = zoneMap.px(str.equals(zoneMap.focusLevel) ? 19.0f : 16.0f);
                arrayList2.add(new RectF((width5 - px3) - zoneMap.px(2.0f), ((height5 - zoneMap.px(12.0f)) - (px3 * 2.0f)) - zoneMap.px(2.0f), width5 + px3 + zoneMap.px(2.0f), height5 + zoneMap.px(4.0f)));
                arrayList = arrayList;
            }
            char c2 = 0;
            for (String str2 : arrayList) {
                List list = (List) hashMap.get(str2);
                float[] fArr3 = SocialViews.LEVEL_POS.get(str2);
                float width6 = zoneMap.in.left + (((fArr3[i2] * bmp.getWidth()) - width3) * max);
                float height6 = zoneMap.in.top + (((fArr3[1] * bmp.getHeight()) - height3) * max);
                List<Object[]> list2 = zoneMap.hits;
                float px4 = height6 - zoneMap.px(20.0f);
                float[] fArr4 = new float[i];
                fArr4[i2] = width6;
                fArr4[1] = px4;
                list2.add(new Object[]{fArr4, str2});
                JSONObject jSONObject3 = (JSONObject) list.get(i2);
                Iterator it3 = list.iterator();
                while (true) {
                    if (it3.hasNext()) {
                        jSONObject = (JSONObject) it3.next();
                        if (jSONObject.optBoolean("friend")) {
                            break;
                        }
                    } else {
                        jSONObject = jSONObject3;
                        break;
                    }
                }
                boolean equals = str2.equals(zoneMap.focusLevel);
                HashMap hashMap2 = hashMap;
                Bitmap bitmap = bmp;
                zoneMap.drawPin(canvas, width6, height6, jSONObject, list.size() - 1, equals);
                ZoneMap zoneMap2 = zoneMap;
                JSONObject optJSONObject2 = jSONObject.optJSONObject("online");
                String upperCase = (optJSONObject2 == null ? str2 : optJSONObject2.optString("levelName", str2)).toUpperCase(SocialViews.RU);
                float f9 = width3;
                String str3 = list.size() + " " + SocialViews.plural(list.size(), "СТАЛКЕР", "СТАЛКЕРА", "СТАЛКЕРОВ");
                zoneMap2.tp.setTypeface(SocialArt.COND);
                zoneMap2.tp.setTextSize(zoneMap2.px(10.5f));
                zoneMap2.tp.setLetterSpacing(0.22f);
                float measureText = zoneMap2.tp.measureText(upperCase);
                zoneMap2.tp.setTextSize(zoneMap2.px(8.5f));
                zoneMap2.tp.setLetterSpacing(0.14f);
                float max2 = Math.max(measureText, zoneMap2.tp.measureText(str3));
                float px5 = zoneMap2.px(24.0f);
                float px6 = zoneMap2.px(equals ? 19.0f : 16.0f);
                float px7 = (height6 - zoneMap2.px(12.0f)) - px6;
                float f10 = px7 - (px5 / 2.0f);
                char c3 = 0;
                float f11 = width6 - (max2 / 2.0f);
                float[][] fArr5 = {new float[]{width6 + px6 + zoneMap2.px(6.0f), f10}, new float[]{((width6 - px6) - zoneMap2.px(6.0f)) - max2, f10}, new float[]{f11, ((px7 - px6) - zoneMap2.px(6.0f)) - px5}, new float[]{f11, height6 + zoneMap2.px(6.0f)}};
                int i3 = 0;
                while (true) {
                    if (i3 >= 4) {
                        c = 0;
                        rectF = null;
                        break;
                    }
                    float[] fArr6 = fArr5[i3];
                    float f12 = fArr6[c3];
                    float f13 = fArr6[1];
                    float[][] fArr7 = fArr5;
                    rectF = new RectF(f12, f13, f12 + max2, f13 + px5);
                    c = 0;
                    if (rectF.left >= zoneMap2.in.left + zoneMap2.px(4.0f) && rectF.right <= zoneMap2.in.right - zoneMap2.px(4.0f) && rectF.top >= zoneMap2.in.top + zoneMap2.px(34.0f) && rectF.bottom <= zoneMap2.in.bottom - zoneMap2.px(34.0f)) {
                        Iterator it4 = arrayList2.iterator();
                        while (it4.hasNext()) {
                            if (RectF.intersects((RectF) it4.next(), rectF)) {
                                break;
                            }
                        }
                        break;
                    }
                    i3++;
                    fArr5 = fArr7;
                    c3 = 0;
                }
                if (rectF != null) {
                    arrayList2.add(rectF);
                    zoneMap2.tp.setShadowLayer(zoneMap2.px(5.0f), 0.0f, 0.0f, -16777216);
                    zoneMap2.tp.setTextSize(zoneMap2.px(10.5f));
                    zoneMap2.tp.setLetterSpacing(0.22f);
                    zoneMap2.tp.setColor(-253504532);
                    canvas.drawText(Lang.t(upperCase), rectF.left, rectF.top + zoneMap2.px(10.0f), zoneMap2.tp);
                    zoneMap2.tp.setTextSize(zoneMap2.px(8.5f));
                    zoneMap2.tp.setLetterSpacing(0.14f);
                    zoneMap2.tp.setColor(-11347768);
                    canvas.drawText(Lang.t(str3), rectF.left, rectF.top + zoneMap2.px(21.0f), zoneMap2.tp);
                    zoneMap2.tp.clearShadowLayer();
                }
                zoneMap2.tp.setLetterSpacing(0.0f);
                zoneMap = zoneMap2;
                width3 = f9;
                hashMap = hashMap2;
                i = 2;
                i2 = 0;
                c2 = c;
                bmp = bitmap;
            }
            Canvas canvas3 = canvas;
            ZoneMap zoneMap3 = zoneMap;
            zoneMap3.p.setColor(637534208);
            float f14 = zoneMap3.in.top;
            while (f14 < zoneMap3.in.bottom) {
                Canvas canvas4 = canvas3;
                canvas4.drawRect(zoneMap3.in.left, f14, zoneMap3.in.right, f14 + zoneMap3.px(f2), zoneMap3.p);
                canvas3 = canvas4;
                f14 += zoneMap3.px(3.0f);
                f2 = 1.0f;
            }
            zoneMap3.p.setShader(new RadialGradient(zoneMap3.in.centerX(), zoneMap3.in.centerY(), Math.max(zoneMap3.in.width(), zoneMap3.in.height()) * 0.62f, new int[]{0, 0, -1442840576}, new float[]{0.0f, 0.62f, 1.0f}, Shader.TileMode.CLAMP));
            canvas3.drawRect(zoneMap3.in, zoneMap3.p);
            zoneMap3.p.setShader(null);
            zoneMap3.tp.setTypeface(SocialArt.COND);
            zoneMap3.tp.setTextSize(zoneMap3.px(9.5f));
            zoneMap3.tp.setLetterSpacing(0.14f);
            float px8 = zoneMap3.in.left + zoneMap3.px(8.0f);
            float px9 = zoneMap3.in.top + zoneMap3.px(8.0f);
            float px10 = zoneMap3.px(22.0f);
            float[] fArr8 = new float[FILTERS.length];
            int i4 = 0;
            float f15 = 0.0f;
            while (true) {
                String[] strArr = FILTERS;
                if (i4 >= strArr.length) {
                    break;
                }
                float measureText2 = zoneMap3.tp.measureText(strArr[i4]) + zoneMap3.px(18.0f);
                fArr8[i4] = measureText2;
                f15 += measureText2;
                i4++;
            }
            float f16 = f15 + px8;
            float f17 = px9 + px10;
            zoneMap3.r.set(px8, px9, f16, f17);
            zoneMap3.p.setColor(-536475898);
            canvas3.drawRoundRect(zoneMap3.r, zoneMap3.px(3.0f), zoneMap3.px(3.0f), zoneMap3.p);
            float f18 = px8;
            int i5 = 0;
            while (true) {
                String[] strArr2 = FILTERS;
                if (i5 >= strArr2.length) {
                    break;
                }
                float f19 = px10;
                zoneMap3.segRects[i5].set(f18, px9 - zoneMap3.px(6.0f), f18 + fArr8[i5], f17 + zoneMap3.px(6.0f));
                if (i5 == zoneMap3.filter) {
                    zoneMap3.r.set(f18, px9, fArr8[i5] + f18, f17);
                    zoneMap3.p.setShader(new LinearGradient(0.0f, zoneMap3.r.top, 0.0f, zoneMap3.r.bottom, -1075119, -4036062, Shader.TileMode.CLAMP));
                    canvas3.drawRoundRect(zoneMap3.r, zoneMap3.px(3.0f), zoneMap3.px(3.0f), zoneMap3.p);
                    zoneMap3.p.setShader(null);
                }
                zoneMap3.tp.setColor(i5 == zoneMap3.filter ? -15068666 : -7370122);
                canvas3.drawText(Lang.t(strArr2[i5]), zoneMap3.px(9.0f) + f18, ((f19 / 2.0f) + px9) - ((zoneMap3.tp.descent() + zoneMap3.tp.ascent()) / 2.0f), zoneMap3.tp);
                f18 += fArr8[i5];
                i5++;
                px10 = f19;
            }
            zoneMap3.r.set(px8, px9, f16, f17);
            zoneMap3.p.setStyle(Paint.Style.STROKE);
            zoneMap3.p.setStrokeWidth(zoneMap3.px(1.0f));
            zoneMap3.p.setColor(1726515516);
            canvas3.drawRoundRect(zoneMap3.r, zoneMap3.px(3.0f), zoneMap3.px(3.0f), zoneMap3.p);
            zoneMap3.p.setStyle(Paint.Style.FILL);
            zoneMap3.tp.setLetterSpacing(0.0f);
            zoneMap3.tp.setTextSize(zoneMap3.px(10.0f));
            String str4 = "в игре " + zoneMap3.inGame;
            String str5 = "в лаунчере " + zoneMap3.inLauncher;
            zoneMap3.r.set(zoneMap3.in.left + zoneMap3.px(8.0f), zoneMap3.in.bottom - zoneMap3.px(30.0f), zoneMap3.in.left + zoneMap3.px(8.0f) + zoneMap3.tp.measureText(str4) + zoneMap3.tp.measureText(str5) + zoneMap3.px(44.0f), zoneMap3.in.bottom - zoneMap3.px(8.0f));
            zoneMap3.p.setColor(-804911354);
            canvas3.drawRoundRect(zoneMap3.r, zoneMap3.px(3.0f), zoneMap3.px(3.0f), zoneMap3.p);
            float px11 = zoneMap3.r.left + zoneMap3.px(10.0f);
            float centerY = zoneMap3.r.centerY();
            zoneMap3.p.setColor(-9708437);
            zoneMap3.p.setShadowLayer(zoneMap3.px(4.0f), 0.0f, 0.0f, -9708437);
            canvas3.drawCircle(px11, centerY, zoneMap3.px(3.5f), zoneMap3.p);
            zoneMap3.p.clearShadowLayer();
            zoneMap3.tp.setColor(-3949624);
            canvas3.drawText(Lang.t(str4), zoneMap3.px(7.0f) + px11, centerY - ((zoneMap3.tp.descent() + zoneMap3.tp.ascent()) / 2.0f), zoneMap3.tp);
            float px12 = px11 + zoneMap3.px(7.0f) + zoneMap3.tp.measureText(str4) + zoneMap3.px(12.0f);
            zoneMap3.p.setColor(-2050987);
            canvas3.drawCircle(px12, centerY, zoneMap3.px(3.5f), zoneMap3.p);
            canvas3.drawText(Lang.t(str5), px12 + zoneMap3.px(7.0f), centerY - ((zoneMap3.tp.descent() + zoneMap3.tp.ascent()) / 2.0f), zoneMap3.tp);
            zoneMap3.tp.setTextSize(zoneMap3.px(9.0f));
            zoneMap3.tp.setLetterSpacing(0.12f);
            zoneMap3.tp.setColor(-648881976);
            zoneMap3.tp.setTextAlign(Paint.Align.RIGHT);
            zoneMap3.tp.setShadowLayer(zoneMap3.px(3.0f), 0.0f, 0.0f, -16777216);
            canvas3.drawText(Lang.t("КПК · СЕТЬ ЗОНЫ"), zoneMap3.in.right - zoneMap3.px(9.0f), zoneMap3.in.top + zoneMap3.px(16.0f), zoneMap3.tp);
            canvas3.drawText(Lang.t("51°20' С. Ш. 30°05' В. Д."), zoneMap3.in.right - zoneMap3.px(9.0f), zoneMap3.in.top + zoneMap3.px(28.0f), zoneMap3.tp);
            zoneMap3.tp.clearShadowLayer();
            zoneMap3.tp.setTextAlign(Paint.Align.LEFT);
            zoneMap3.tp.setLetterSpacing(0.0f);
            canvas3.restore();
            zoneMap3.r.set(0.0f, 0.0f, width, height);
            zoneMap3.p.setColor(-1);
            SocialArt.nine(canvas3, SocialArt.bmp(zoneMap3.getContext(), SocialArt.WINDOW[0]), SocialArt.WINDOW, zoneMap3.r, zoneMap3.px(0.2f), zoneMap3.p);
            if (zoneMap3.isShown()) {
                zoneMap3.postInvalidateDelayed(33L);
            }
        }

        private void drawPin(Canvas canvas, float f, float f2, JSONObject jSONObject, int i, boolean z) {
            float f3;
            float px = px(z ? 19.0f : 16.0f);
            float px2 = (f2 - px(12.0f)) - px;
            this.p.setColor(-9708437);
            this.p.setShadowLayer(px(6.0f), 0.0f, 0.0f, -9708437);
            canvas.drawCircle(f, f2, px(3.5f), this.p);
            this.p.clearShadowLayer();
            this.p.setStrokeWidth(px(2.0f));
            float f4 = px2 + px;
            canvas.drawLine(f, f2 - px(3.0f), f, f4, this.p);
            float phase = SocialViews.phase();
            this.p.setStyle(Paint.Style.STROKE);
            this.p.setStrokeWidth(px(1.5f));
            this.p.setColor(7068779 | (((int) ((1.0f - phase) * 150.0f)) << 24));
            canvas.drawCircle(f, px2, px(3.0f) + px + (px(12.0f) * phase), this.p);
            this.p.setStyle(Paint.Style.FILL);
            this.p.setShader(new SweepGradient(f, px2, new int[]{-9708437, -1, -9708437, -14667744, -9708437}, (float[]) null));
            this.p.setShadowLayer(px(8.0f), 0.0f, 0.0f, -9708437);
            canvas.drawCircle(f, px2, px, this.p);
            this.p.clearShadowLayer();
            this.p.setShader(null);
            float f5 = px2 - px;
            RectF rectF = new RectF((f - px) + px(2.5f), px(2.5f) + f5, (f + px) - px(2.5f), f4 - px(2.5f));
            this.p.setColor(-1);
            SocialViews.drawCircleBitmap(canvas, SocialArt.avatar(getContext(), jSONObject.optInt("portrait")), rectF, this.p);
            if (i > 0) {
                String str = "+" + i;
                this.tp.setTypeface(SocialArt.COND);
                this.tp.setTextSize(px(9.5f));
                float measureText = this.tp.measureText(str) + px(8.0f);
                float px3 = px(15.0f);
                float f6 = (px * 0.55f) + f;
                RectF rectF2 = new RectF(f6, f5 - px(3.0f), measureText + f6, (f5 - px(3.0f)) + px3);
                this.p.setColor(-15921396);
                f3 = 2.0f;
                float f7 = px3 / 2.0f;
                canvas.drawRoundRect(rectF2, f7, f7, this.p);
                this.p.setStyle(Paint.Style.STROKE);
                this.p.setStrokeWidth(px(1.0f));
                this.p.setColor(-9708437);
                canvas.drawRoundRect(rectF2, f7, f7, this.p);
                this.p.setStyle(Paint.Style.FILL);
                this.tp.setColor(-1846292);
                canvas.drawText(Lang.t(str), rectF2.left + px(4.0f), rectF2.centerY() - ((this.tp.descent() + this.tp.ascent()) / 2.0f), this.tp);
            } else {
                f3 = 2.0f;
            }
            if (z) {
                this.tp.setTypeface(SocialArt.COND);
                this.tp.setTextSize(px(10.5f));
                String optString = jSONObject.optString("nick");
                float measureText2 = this.tp.measureText(optString) + px(12.0f);
                float f8 = f - (measureText2 / f3);
                float px4 = px(8.0f) + f2;
                RectF rectF3 = new RectF(f8, px4, measureText2 + f8, px(16.0f) + px4);
                this.p.setColor(-653784825);
                canvas.drawRect(rectF3, this.p);
                this.p.setColor(-9708437);
                canvas.drawRect(rectF3.left, rectF3.top, rectF3.left + px(f3), rectF3.bottom, this.p);
                this.tp.setColor(-1846292);
                canvas.drawText(Lang.t(optString), f8 + px(7.0f), rectF3.centerY() - ((this.tp.descent() + this.tp.ascent()) / f3), this.tp);
            }
        }
    }

    static final class SectionMap extends View {
        static final String[] GAMES;
        static final float MAX_ZOOM = 6.0f;
        private ValueAnimator anim;
        private final Path clip;
        int countAn;
        int countCop;
        int countCs;
        int countNs;
        int countSoc;
        private float downX;
        private float downY;
        private boolean dragging;
        String game;
        private final RectF in;
        Listener listener;
        private final Matrix m;
        final Map<String, Object[]> owners;
        private float ox;
        private float oy;
        private final Paint p;
        final Map<String, List<JSONObject>> people;
        private final RectF r;
        private final ScaleGestureDetector scaler;
        private boolean scaling;
        private final RectF[] seg;
        String selected;
        private final RectF sr;
        private float startOx;
        private float startOy;
        private final TextPaint tp;
        private final RectF zin;
        private float zoom;
        private final RectF zout;
        static final Sec[] SECS = {new Sec("zaton", "cop", 0.2998f, 0.0879f, 0.7002f, 0.4883f), new Sec("jupiter", "cop", 0.0664f, 0.5498f, 0.4668f, 0.9502f), new Sec("pripyat", "cop", 0.5664f, 0.5508f, 0.9316f, 0.916f), new Sec("jupiter_underground", "cop", 0.51f, 0.8f, -1.0f, -1.0f), new Sec("l12_stancia", "soc", 0.2521f, 0.004f, 0.7144f, 0.1991f), new Sec("l11_pripyat", "soc", 0.447f, 0.2178f, 0.7727f, 0.3757f), new Sec("l10_radar", "soc", 0.5138f, 0.3803f, 0.745f, 0.4818f), new Sec("l07_military", "soc", 0.4059f, 0.4813f, 0.5874f, 0.5607f), new Sec("l09_deadcity", "soc", 0.0048f, 0.4826f, 0.2474f, 0.5916f), new Sec("l06_rostok", "soc", 0.2569f, 0.5636f, 0.3992f, 0.688f), new Sec("l05_bar", "soc", 0.3992f, 0.5636f, 0.5415f, 0.688f), new Sec("l08_yantar", "soc", 0.0993f, 0.6271f, 0.255f, 0.6951f), new Sec("l04_darkvalley", "soc", 0.5521f, 0.6446f, 0.9685f, 0.8267f), new Sec("l02_garbage", "soc", 0.3649f, 0.711f, 0.5463f, 0.7928f), new Sec("l03_agroprom", "soc", 0.1643f, 0.739f, 0.3391f, 0.8116f), new Sec("l01_escape", "soc", 0.3496f, 0.8129f, 0.5606f, 0.9975f), new Sec("stancia_2", "cs", 0.2989f, 0.0433f, 0.6409f, 0.1176f), new Sec("hospital", "cs", 0.1958f, 0.2629f, 0.2455f, 0.3064f), new Sec("limansk", "cs", 0.0735f, 0.3381f, 0.1843f, 0.4346f), new Sec("red_forest", "cs", 0.1996f, 0.4024f, 0.3734f, 0.4784f), new Sec("military", "cs", 0.4164f, 0.4872f, 0.574f, 0.5561f), new Sec("yantar", "cs", 0.107f, 0.6296f, 0.2483f, 0.6914f), new Sec("darkvalley", "cs", 0.7058f, 0.6851f, 0.8243f, 0.7887f), new Sec("garbage", "cs", 0.3629f, 0.7148f, 0.5578f, 0.7999f), new Sec("agroprom", "cs", 0.1671f, 0.7448f, 0.3276f, 0.815f), new Sec("escape", "cs", 0.3524f, 0.8175f, 0.5492f, 0.9895f), new Sec("marsh", "cs", 0.0315f, 0.8555f, 0.3467f, 0.9933f), new Sec("a/k00_marsh", "anomaly", 0.0215f, 0.8022f, 0.3438f, 0.9275f), new Sec("a/l01_escape", "anomaly", 0.3496f, 0.7677f, 0.5508f, 0.9241f), new Sec("a/k01_darkscape", "anomaly", 0.6846f, 0.7863f, 0.9961f, 0.9081f), new Sec("a/y04_pole", "anomaly", 0.5645f, 0.7916f, -1.0f, -1.0f), new Sec("a/l02_garbage", "anomaly", 0.3604f, 0.6743f, 0.5596f, 0.7517f), new Sec("a/l03_agroprom", "anomaly", 0.1602f, 0.7016f, 0.3242f, 0.7654f), new Sec("a/l04_darkvalley", "anomaly", 0.7109f, 0.6473f, 0.832f, 0.7415f), new Sec("a/k02_trucks_cemetery", "anomaly", 0.6895f, 0.5247f, 1.0f, 0.6465f), new Sec("a/l05_bar", "anomaly", 0.3975f, 0.5368f, 0.543f, 0.65f), new Sec("a/l06_rostok", "anomaly", 0.252f, 0.5368f, 0.3975f, 0.65f), new Sec("a/l08_yantar", "anomaly", 0.0986f, 0.5968f, 0.2432f, 0.653f), new Sec("a/l07_military", "anomaly", 0.415f, 0.4674f, 0.5762f, 0.53f), new Sec("a/l09_deadcity", "anomaly", 0.0f, 0.4632f, 0.2422f, 0.5623f), new Sec("a/l10_radar", "anomaly", 0.5146f, 0.3702f, 0.751f, 0.4624f), new Sec("a/l10_red_forest", "anomaly", 0.1934f, 0.3903f, 0.3711f, 0.4594f), new Sec("a/l10_limansk", "anomaly", 0.0645f, 0.3318f, 0.1777f, 0.4195f), new Sec("a/l11_hospital", "anomaly", 0.1895f, 0.2635f, 0.2402f, 0.303f), new Sec("a/jupiter", "anomaly", 0.2705f, 0.2973f, 0.4482f, 0.3664f), new Sec("a/jupiter_underground", "anomaly", 0.415f, 0.3364f, -1.0f, -1.0f), new Sec("a/zaton", "anomaly", 0.2842f, 0.2179f, 0.4619f, 0.287f), new Sec("a/pripyat", "anomaly", 0.6631f, 0.2726f, 0.8672f, 0.3519f), new Sec("a/l11_pripyat", "anomaly", 0.6572f, 0.317f, -1.0f, -1.0f), new Sec("a/l12_stancia", "anomaly", 0.3145f, 0.1131f, 0.7109f, 0.1879f), new Sec("a/l12_stancia_2", "anomaly", 0.3145f, 0.0383f, 0.7109f, 0.1131f), new Sec("a/l13_generators", "anomaly", 0.1904f, 0.0f, 0.4043f, 0.068f), new Sec("n/zaton", "ns", 0.6274f, 0.0525f, 0.8228f, 0.2043f), new Sec("n/generators", "ns", 0.1465f, 0.1898f, 0.1953f, 0.2278f), new Sec("n/l12_stancia_2", "ns", 0.1235f, 0.031f, 0.3599f, 0.1195f), new Sec("n/l12_stancia", "ns", 0.1235f, 0.1195f, 0.3599f, 0.2125f), new Sec("n/jupiter", "ns", 0.6055f, 0.2051f, 0.8008f, 0.3569f), new Sec("n/l11_pripyat", "ns", 0.2231f, 0.2225f, 0.3896f, 0.3663f), new Sec("n/pripyat", "ns", 0.3896f, 0.228f, 0.5273f, 0.3609f), new Sec("n/hospital", "ns", 0.0947f, 0.2635f, 0.1201f, 0.303f), new Sec("n/lost_village", "ns", 0.1025f, 0.3113f, 0.1514f, 0.3388f), new Sec("n/limansk", "ns", 0.0322f, 0.3318f, 0.0889f, 0.4195f), new Sec("n/l10_radar", "ns", 0.2573f, 0.3702f, 0.3755f, 0.4627f), new Sec("n/red_forest", "ns", 0.0967f, 0.3903f, 0.1855f, 0.4594f), new Sec("n/atp_for_test22", "ns", 0.1201f, 0.4965f, 0.1689f, 0.5345f), new Sec("n/dead_city", "ns", 0.0376f, 0.4995f, 0.0864f, 0.5375f), new Sec("n/l07_military", "ns", 0.2021f, 0.462f, 0.2949f, 0.5342f), new Sec("n/l05_bar", "ns", 0.2117f, 0.5368f, 0.2715f, 0.65f), new Sec("n/l06_rostok", "ns", 0.1314f, 0.5368f, 0.2117f, 0.65f), new Sec("n/l08_yantar", "ns", 0.0454f, 0.5945f, 0.125f, 0.6565f), new Sec("n/aver", "ns", 0.2686f, 0.6188f, 0.3418f, 0.6758f), new Sec("n/puzir", "ns", 0.2637f, 0.7339f, 0.3125f, 0.7718f), new Sec("n/l04_darkvalley", "ns", 0.2769f, 0.6105f, 0.4897f, 0.7761f), new Sec("n/l02_garbage", "ns", 0.1812f, 0.6708f, 0.2739f, 0.7454f), new Sec("n/l03_agroprom", "ns", 0.0786f, 0.6963f, 0.168f, 0.7624f), new Sec("n/l01_escape", "ns", 0.1733f, 0.7635f, 0.2812f, 0.9313f), new Sec("n/la15_darkscape", "ns", 0.3198f, 0.7859f, 0.4932f, 0.9153f), new Sec("n/marsh", "ns", 0.0107f, 0.8022f, 0.1719f, 0.9275f), new Sec("t/escape", "ts", 0.3496f, 0.8129f, 0.5606f, 0.9975f), new Sec("t/garbage", "ts", 0.3649f, 0.711f, 0.5463f, 0.7928f), new Sec("t/agroprom", "ts", 0.1643f, 0.739f, 0.3391f, 0.8116f), new Sec("t/darkvalley", "ts", 0.5521f, 0.6446f, 0.9685f, 0.8267f), new Sec("t/bar", "ts", 0.3992f, 0.5636f, 0.5415f, 0.688f), new Sec("t/yantar", "ts", 0.0993f, 0.6271f, 0.255f, 0.6951f), new Sec("t/military", "ts", 0.4059f, 0.4813f, 0.5874f, 0.5607f), new Sec("t/ts_nshep", "ts", 0.0f, 0.0f, -1.0f, -1.0f)};
        static final Map<String, String> PARENT = new HashMap();
        static final Map<String, String> PARENT_AN = new HashMap();
        static final Map<String, String> PARENT_NS = new HashMap();
        static final Map<String, String> PARENT_TS = new HashMap();
        static final Map<String, String> NAMES = new HashMap();

        interface Listener {
            void onGame(String str);

            void onSelect(String str);
        }

        static final class Sec {
            final String game;
            final String level;
            final boolean point;
            final RectF r;

            Sec(String str, String str2, float f, float f2, float f3, float f4) {
                this.level = str;
                this.game = str2;
                boolean z = f3 < 0.0f;
                this.point = z;
                if (z) {
                    f3 = f;
                    f4 = f2;
                }
                this.r = !"cop".equals(str2) ? new RectF(1.0f - f4, f, 1.0f - f2, f3) : new RectF(f, f2, f3, f4);
            }
        }

        static {
            String str = "l03_agroprom";
            String[][] strArr = {new String[]{"labx8", "pripyat"}, new String[]{"l03u_agr_underground", "l03_agroprom"}, new String[]{"l04u_labx18", "l04_darkvalley"}, new String[]{"l08u_brainlab", "l08_yantar"}, new String[]{"l10u_bunker", "l10_radar"}, new String[]{"l12u_sarcofag", "l12_stancia"}, new String[]{"l12u_control_monolith", "l12_stancia"}, new String[]{"l12_stancia_2", "l12_stancia"}, new String[]{"agroprom_underground", "agroprom"}};
            for (int i = 0; i < 9; i++) {
                String[] strArr2 = strArr[i];
                PARENT.put(strArr2[0], strArr2[1]);
            }
            String str2 = "Армейские склады";
            String str3 = "Бар";
            String str4 = "Янтарь";
            String str5 = "Агропром";
            String[][] strArr3 = {new String[]{"zaton", "Затон"}, new String[]{"jupiter", "Юпитер"}, new String[]{"pripyat", "Припять"}, new String[]{"jupiter_underground", "Путепровод"}, new String[]{"l12_stancia", "ЧАЭС"}, new String[]{"l11_pripyat", "Припять"}, new String[]{"l10_radar", "Радар"}, new String[]{"l07_military", "Армейские склады"}, new String[]{"l09_deadcity", "Мёртвый город"}, new String[]{"l06_rostok", "Дикая территория"}, new String[]{"l05_bar", "Бар"}, new String[]{"l08_yantar", "Янтарь"}, new String[]{"l04_darkvalley", "Тёмная долина"}, new String[]{"l02_garbage", "Свалка"}, new String[]{"l03_agroprom", "Агропром"}, new String[]{"l01_escape", "Кордон"}};
            int i2 = 0;
            while (i2 < 16) {
                String[] strArr4 = strArr3[i2];
                NAMES.put(strArr4[0], strArr4[1]);
                i2++;
                str3 = str3;
            }
            String str6 = str3;
            String str7 = "darkvalley";
            String[][] strArr5 = {new String[]{"marsh", "Болота"}, new String[]{"escape", "Кордон"}, new String[]{"garbage", "Свалка"}, new String[]{"agroprom", "Агропром"}, new String[]{"darkvalley", "Тёмная долина"}, new String[]{"yantar", "Янтарь"}, new String[]{"red_forest", "Рыжий лес"}, new String[]{"military", "Армейские склады"}, new String[]{"limansk", "Лиманск"}, new String[]{"hospital", "Госпиталь"}, new String[]{"stancia_2", "ЧАЭС"}};
            int i3 = 0;
            while (i3 < 11) {
                String[] strArr6 = strArr5[i3];
                NAMES.put(strArr6[0], strArr6[1]);
                i3++;
                str7 = str7;
            }
            String str8 = str7;
            String[][] strArr7 = {new String[]{"labx8", "pripyat"}, new String[]{"l03u_agr_underground", "l03_agroprom"}, new String[]{"l04u_labx18", "l04_darkvalley"}, new String[]{"l08u_brainlab", "l08_yantar"}, new String[]{"l10u_bunker", "l10_radar"}, new String[]{"l12u_sarcofag", "l12_stancia"}, new String[]{"l12u_control_monolith", "l12_stancia"}, new String[]{"l13u_warlab", "l13_generators"}};
            int i4 = 0;
            while (i4 < 8) {
                String[] strArr8 = strArr7[i4];
                PARENT_AN.put(strArr8[0], strArr8[1]);
                i4++;
                strArr7 = strArr7;
            }
            String[][] strArr9 = {new String[]{"k00_marsh", "Болота"}, new String[]{"l01_escape", "Кордон"}, new String[]{"k01_darkscape", "Тёмная лощина"}, new String[]{"y04_pole", "Поляна"}, new String[]{"l02_garbage", "Свалка"}, new String[]{"l03_agroprom", "Агропром"}, new String[]{"l04_darkvalley", "Тёмная долина"}, new String[]{"k02_trucks_cemetery", "Кладбище техники"}, new String[]{"l05_bar", str6}, new String[]{"l06_rostok", "Дикая территория"}, new String[]{"l08_yantar", "Янтарь"}, new String[]{"l07_military", "Армейские склады"}, new String[]{"l09_deadcity", "Мёртвый город"}, new String[]{"l10_radar", "Радар"}, new String[]{"l10_red_forest", "Рыжий лес"}, new String[]{"l10_limansk", "Лиманск"}, new String[]{"l11_hospital", "Госпиталь"}, new String[]{"jupiter", "Юпитер"}, new String[]{"jupiter_underground", "Путепровод"}, new String[]{"zaton", "Затон"}, new String[]{"pripyat", "Окраины Припяти"}, new String[]{"l11_pripyat", "Центр Припяти"}, new String[]{"l12_stancia", "Юг ЧАЭС"}, new String[]{"l12_stancia_2", "Север ЧАЭС"}, new String[]{"l13_generators", "Генераторы"}};
            int i5 = 0;
            while (i5 < 25) {
                String[] strArr10 = strArr9[i5];
                NAMES.put("a/" + strArr10[0], strArr10[1]);
                i5++;
                str5 = str5;
                str = str;
            }
            String str9 = str5;
            String str10 = str;
            String[][] strArr11 = {new String[]{"zaton", "Затон"}, new String[]{"generators", "Генераторы"}, new String[]{"l12_stancia_2", "ЧАЭС-2"}, new String[]{"l12_stancia", "ЧАЭС-1"}, new String[]{"jupiter", "Юпитер"}, new String[]{"l11_pripyat", "Припять"}, new String[]{"pripyat", "Восточная Припять"}, new String[]{"hospital", "Госпиталь"}, new String[]{"lost_village", "Старая деревня"}, new String[]{"limansk", "Лиманск"}, new String[]{"l10_radar", "Радар"}, new String[]{"red_forest", "Красный лес"}, new String[]{"atp_for_test22", "АТП"}, new String[]{"dead_city", "Мёртвый город"}, new String[]{"l07_military", "Армейские склады"}, new String[]{"l05_bar", str6}, new String[]{"l06_rostok", "Дикая территория"}, new String[]{"l08_yantar", "Янтарь"}, new String[]{"aver", "Неразведанная земля"}, new String[]{"puzir", "Забытый лес"}, new String[]{"l04_darkvalley", "Тёмная долина"}, new String[]{"l02_garbage", "Свалка"}, new String[]{str10, str9}, new String[]{"l01_escape", "Кордон"}, new String[]{"la15_darkscape", "Лощина"}, new String[]{"marsh", "Болота"}};
            int i6 = 0;
            while (i6 < 26) {
                String[] strArr12 = strArr11[i6];
                NAMES.put("n/" + strArr12[0], strArr12[1]);
                i6++;
                str2 = str2;
                str4 = str4;
            }
            String str11 = str4;
            String str12 = str2;
            String[][] strArr13 = {new String[]{"l03u_agr_underground", str10}, new String[]{"l04u_labx18", "l04_darkvalley"}, new String[]{"l08u_brainlab", "l08_yantar"}, new String[]{"l10u_bunker", "l10_radar"}, new String[]{"l12u_sarcofag", "l12_stancia"}, new String[]{"l12u_control_monolith", "l12_stancia"}, new String[]{"labx8", "zaton"}, new String[]{"jupiter_underground", "jupiter"}, new String[]{"warlab", "generators"}, new String[]{"av_peshera", "aver"}, new String[]{"peshera", str10}};
            for (int i7 = 0; i7 < 11; i7++) {
                String[] strArr14 = strArr13[i7];
                PARENT_NS.put(strArr14[0], strArr14[1]);
            }
            String[][] strArr15 = {new String[]{"escape", "Кордон"}, new String[]{"garbage", "Свалка"}, new String[]{"agroprom", str9}, new String[]{str8, "Тёмная долина"}, new String[]{"ts_nshep", "Новошепеличи"}, new String[]{"bar", str6}, new String[]{"yantar", str11}, new String[]{"military", str12}};
            for (int i8 = 0; i8 < 8; i8++) {
                String[] strArr16 = strArr15[i8];
                NAMES.put("t/" + strArr16[0], strArr16[1]);
            }
            String[][] strArr17 = {new String[]{"agroprom_underground", "agroprom"}, new String[]{"labx18", str8}, new String[]{"ts_valley_katakomb", str8}, new String[]{"ts_military_katakomb", "military"}, new String[]{"ts_millab", "military"}};
            for (int i9 = 0; i9 < 5; i9++) {
                String[] strArr18 = strArr17[i9];
                PARENT_TS.put(strArr18[0], strArr18[1]);
            }
            GAMES = new String[]{"cop", "soc", "cs", "anomaly", "ns"};
        }

        static String key(String str, String str2) {
            StringBuilder sb;
            if ("anomaly".equals(str)) {
                sb = new StringBuilder("a/");
            } else if ("ns".equals(str)) {
                sb = new StringBuilder("n/");
            } else {
                if (!"ts".equals(str)) {
                    return str2;
                }
                sb = new StringBuilder("t/");
            }
            sb.append(str2);
            return sb.toString();
        }

        static String sectionOf(String str, String str2) {
            if (str2 == null) {
                return null;
            }
            String lowerCase = str2.toLowerCase(Locale.ROOT);
            if ("anomaly".equals(str)) {
                Map<String, String> map = PARENT_AN;
                if (map.containsKey(lowerCase)) {
                    lowerCase = map.get(lowerCase);
                }
                return key(str, lowerCase);
            }
            if ("ns".equals(str)) {
                Map<String, String> map2 = PARENT_NS;
                if (map2.containsKey(lowerCase)) {
                    lowerCase = map2.get(lowerCase);
                }
                return key(str, lowerCase);
            }
            if (!"ts".equals(str)) {
                Map<String, String> map3 = PARENT;
                return map3.containsKey(lowerCase) ? map3.get(lowerCase) : lowerCase;
            }
            Map<String, String> map4 = PARENT_TS;
            if (map4.containsKey(lowerCase)) {
                lowerCase = map4.get(lowerCase);
            }
            return key(str, lowerCase);
        }

        static String nameOf(String str) {
            Map<String, String> map = NAMES;
            return map.containsKey(str) ? map.get(str) : str;
        }

        static Sec find(String str) {
            for (Sec sec : SECS) {
                if (sec.level.equals(str)) {
                    return sec;
                }
            }
            return null;
        }

        SectionMap(Context context) {
            super(context);
            this.game = "cop";
            this.people = new HashMap();
            this.owners = new HashMap();
            this.zoom = 1.0f;
            this.ox = Float.NaN;
            this.oy = Float.NaN;
            this.p = new Paint(3);
            this.tp = new TextPaint(1);
            this.r = new RectF();
            this.in = new RectF();
            this.sr = new RectF();
            this.seg = new RectF[]{new RectF(), new RectF(), new RectF(), new RectF(), new RectF()};
            this.zin = new RectF();
            this.zout = new RectF();
            this.clip = new Path();
            this.m = new Matrix();
            setClickable(true);
            this.scaler = new ScaleGestureDetector(context, new ScaleGestureDetector.SimpleOnScaleGestureListener() { // from class: ru.stalker.anomaly.SocialViews.SectionMap.1
                @Override // android.view.ScaleGestureDetector.SimpleOnScaleGestureListener, android.view.ScaleGestureDetector.OnScaleGestureListener
                public boolean onScale(ScaleGestureDetector scaleGestureDetector) {
                    SectionMap.this.zoomAt(scaleGestureDetector.getScaleFactor(), scaleGestureDetector.getFocusX(), scaleGestureDetector.getFocusY());
                    return true;
                }
            });
        }

        private float px(float f) {
            return SocialViews.px(getContext(), f);
        }

        Bitmap map() {
            return SocialArt.res(getContext(), "sc_zmap_" + this.game);
        }

        private float baseScale(Bitmap bitmap) {
            return Math.min(this.in.width() / bitmap.getWidth(), this.in.height() / bitmap.getHeight());
        }

        private float[] fitted(Bitmap bitmap, float f, float f2, float f3) {
            float baseScale = baseScale(bitmap) * f;
            float width = bitmap.getWidth() * baseScale;
            float height = bitmap.getHeight() * baseScale;
            return new float[]{f, width <= this.in.width() ? this.in.centerX() - (width / 2.0f) : Math.min(this.in.left, Math.max(this.in.right - width, f2)), height <= this.in.height() ? this.in.centerY() - (height / 2.0f) : Math.min(this.in.top, Math.max(this.in.bottom - height, f3))};
        }

        private void clamp(Bitmap bitmap) {
            float[] fitted = fitted(bitmap, this.zoom, this.ox, this.oy);
            this.ox = fitted[1];
            this.oy = fitted[2];
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void zoomAt(float f, float f2, float f3) {
            Bitmap map = map();
            if (map == null || Float.isNaN(this.ox)) {
                return;
            }
            ValueAnimator valueAnimator = this.anim;
            if (valueAnimator != null) {
                valueAnimator.cancel();
            }
            float max = Math.max(1.0f, Math.min(MAX_ZOOM, this.zoom * f));
            float f4 = max / this.zoom;
            this.ox = f2 - ((f2 - this.ox) * f4);
            this.oy = f3 - ((f3 - this.oy) * f4);
            this.zoom = max;
            clamp(map);
            invalidate();
        }

        private float[] target(Bitmap bitmap, String str) {
            Sec find = find(str);
            if (find == null || !find.game.equals(this.game)) {
                return fitted(bitmap, 1.0f, 0.0f, 0.0f);
            }
            float baseScale = baseScale(bitmap);
            float max = Math.max(1.0f, Math.min(MAX_ZOOM, Math.min((this.in.width() * 0.62f) / ((Math.max(find.r.width(), 0.14f) * bitmap.getWidth()) * baseScale), (this.in.height() * 0.62f) / ((Math.max(find.r.height(), 0.14f) * bitmap.getHeight()) * baseScale))));
            float f = baseScale * max;
            return fitted(bitmap, max, this.in.centerX() - ((find.r.centerX() * bitmap.getWidth()) * f), this.in.centerY() - ((find.r.centerY() * bitmap.getHeight()) * f));
        }

        void setGame(String str) {
            if (str.equals(this.game)) {
                return;
            }
            ValueAnimator valueAnimator = this.anim;
            if (valueAnimator != null) {
                valueAnimator.cancel();
            }
            this.game = str;
            this.selected = null;
            this.zoom = 1.0f;
            this.ox = Float.NaN;
            invalidate();
        }

        void show(String str) {
            String str2 = this.selected;
            if (str == null) {
                if (str2 == null) {
                    return;
                }
            } else if (str.equals(str2)) {
                return;
            }
            this.selected = str;
            Bitmap map = map();
            if (map == null || Float.isNaN(this.ox) || this.in.width() <= 0.0f) {
                this.ox = Float.NaN;
                invalidate();
                return;
            }
            final float[] target = target(map, str);
            final float f = this.zoom;
            final float f2 = this.ox;
            final float f3 = this.oy;
            ValueAnimator valueAnimator = this.anim;
            if (valueAnimator != null) {
                valueAnimator.cancel();
            }
            ValueAnimator ofFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
            this.anim = ofFloat;
            ofFloat.setDuration(420L);
            this.anim.setInterpolator(new DecelerateInterpolator(1.6f));
            this.anim.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: ru.stalker.anomaly.SocialViews$SectionMap$$ExternalSyntheticLambda0
                @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                public final void onAnimationUpdate(ValueAnimator valueAnimator2) {
                    SocialViews.SectionMap.this.m1612lambda$show$0$rustalkeranomalySocialViews$SectionMap(f, target, f2, f3, valueAnimator2);
                }
            });
            this.anim.start();
        }

        /* renamed from: lambda$show$0$ru-stalker-anomaly-SocialViews$SectionMap, reason: not valid java name */
        /* synthetic */ void m1612lambda$show$0$rustalkeranomalySocialViews$SectionMap(float f, float[] fArr, float f2, float f3, ValueAnimator valueAnimator) {
            float floatValue = ((Float) valueAnimator.getAnimatedValue()).floatValue();
            this.zoom = f + ((fArr[0] - f) * floatValue);
            this.ox = f2 + ((fArr[1] - f2) * floatValue);
            this.oy = f3 + ((fArr[2] - f3) * floatValue);
            invalidate();
        }

        @Override // android.view.View
        protected void onSizeChanged(int i, int i2, int i3, int i4) {
            super.onSizeChanged(i, i2, i3, i4);
            this.ox = Float.NaN;
        }

        private void screen(Sec sec, Bitmap bitmap, RectF rectF) {
            float baseScale = baseScale(bitmap) * this.zoom;
            rectF.set(this.ox + (sec.r.left * bitmap.getWidth() * baseScale), this.oy + (sec.r.top * bitmap.getHeight() * baseScale), this.ox + (sec.r.right * bitmap.getWidth() * baseScale), this.oy + (sec.r.bottom * bitmap.getHeight() * baseScale));
        }

        @Override // android.view.View
        public boolean onTouchEvent(MotionEvent motionEvent) {
            this.scaler.onTouchEvent(motionEvent);
            if (this.scaler.isInProgress()) {
                this.scaling = true;
                getParent().requestDisallowInterceptTouchEvent(true);
                return true;
            }
            Bitmap map = map();
            int actionMasked = motionEvent.getActionMasked();
            if (actionMasked == 0) {
                ValueAnimator valueAnimator = this.anim;
                if (valueAnimator != null) {
                    valueAnimator.cancel();
                }
                this.downX = motionEvent.getX();
                this.downY = motionEvent.getY();
                this.startOx = this.ox;
                this.startOy = this.oy;
                this.dragging = false;
                this.scaling = false;
                getParent().requestDisallowInterceptTouchEvent(true);
            } else if (actionMasked != 1) {
                if (actionMasked == 2) {
                    float x = motionEvent.getX() - this.downX;
                    float y = motionEvent.getY() - this.downY;
                    if (!this.dragging && Math.hypot(x, y) > px(8.0f)) {
                        this.dragging = true;
                    }
                    if (this.dragging && map != null && !this.scaling) {
                        this.ox = this.startOx + x;
                        this.oy = this.startOy + y;
                        clamp(map);
                        invalidate();
                    }
                }
            } else if (!this.dragging && !this.scaling && this.listener != null && map != null) {
                float x2 = motionEvent.getX();
                float y2 = motionEvent.getY();
                int i = 0;
                while (true) {
                    String[] strArr = GAMES;
                    if (i >= strArr.length) {
                        if (this.zin.contains(x2, y2)) {
                            zoomAt(1.5f, this.in.centerX(), this.in.centerY());
                            return true;
                        }
                        if (this.zout.contains(x2, y2)) {
                            zoomAt(0.6666667f, this.in.centerX(), this.in.centerY());
                            return true;
                        }
                        String str = null;
                        for (Sec sec : SECS) {
                            if (sec.game.equals(this.game)) {
                                screen(sec, map, this.sr);
                                if (sec.point) {
                                    if (Math.hypot(x2 - this.sr.left, y2 - this.sr.top) >= px(22.0f)) {
                                    }
                                    if (!sec.point || str == null) {
                                        str = sec.level;
                                    }
                                } else {
                                    if (!this.sr.contains(x2, y2)) {
                                    }
                                    if (!sec.point) {
                                    }
                                    str = sec.level;
                                }
                            }
                        }
                        if (str != null || this.selected != null) {
                            this.listener.onSelect(str);
                        }
                        return true;
                    }
                    if (this.seg[i].contains(x2, y2)) {
                        this.listener.onGame(strArr[i]);
                        return true;
                    }
                    i++;
                }
            }
            return true;
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            int i;
            float f;
            float f2;
            this.p.setShader(null);
            this.p.setColorFilter(null);
            this.p.setMaskFilter(null);
            float width = getWidth();
            float height = getHeight();
            float px = px(9.0f);
            this.in.set(px, px, width - px, height - px);
            Bitmap map = map();
            canvas.save();
            this.clip.reset();
            this.clip.addRoundRect(this.in, px(3.0f), px(3.0f), Path.Direction.CW);
            canvas.clipPath(this.clip);
            this.p.setColor(-15855347);
            canvas.drawRect(this.in, this.p);
            if (map != null) {
                if (Float.isNaN(this.ox)) {
                    float[] target = target(map, this.selected);
                    this.zoom = target[0];
                    this.ox = target[1];
                    this.oy = target[2];
                }
                float baseScale = baseScale(map) * this.zoom;
                Bitmap res = SocialArt.res(getContext(), "sc_zmap_" + this.game + "_bg");
                float width2 = ((float) map.getWidth()) * baseScale;
                float height2 = ((float) map.getHeight()) * baseScale;
                if (res == null || (width2 >= this.in.width() - 1.0f && height2 >= this.in.height() - 1.0f)) {
                    i = 0;
                    f2 = 1.0f;
                    f = 2.0f;
                } else {
                    f = 2.0f;
                    i = 0;
                    float max = Math.max(this.in.width() / res.getWidth(), this.in.height() / res.getHeight());
                    this.m.setScale(max, max);
                    f2 = 1.0f;
                    this.m.postTranslate(this.in.centerX() - ((res.getWidth() * max) / 2.0f), this.in.centerY() - ((res.getHeight() * max) / 2.0f));
                    this.p.setColor(-1);
                    canvas.drawBitmap(res, this.m, this.p);
                    this.p.setColor(-1207498746);
                    canvas.drawRect(this.in, this.p);
                    RectF rectF = this.r;
                    float f3 = this.ox;
                    float f4 = this.oy;
                    rectF.set(f3, f4, f3 + width2, f4 + height2);
                    this.p.setShadowLayer(px(14.0f), 0.0f, 0.0f, -16777216);
                    this.p.setColor(-16777216);
                    canvas.drawRect(this.r, this.p);
                    this.p.clearShadowLayer();
                }
                this.m.setScale(baseScale, baseScale);
                this.m.postTranslate(this.ox, this.oy);
                this.p.setColor(-1);
                canvas.drawBitmap(map, this.m, this.p);
                this.p.setColor(-1643837686);
                canvas.drawRect(this.in, this.p);
                Sec[] secArr = SECS;
                int length = secArr.length;
                for (int i2 = i; i2 < length; i2++) {
                    Sec sec = secArr[i2];
                    if (sec.game.equals(this.game) && !sec.point) {
                        screen(sec, map, this.sr);
                        canvas.save();
                        canvas.clipRect(this.sr);
                        this.p.setColor(-1);
                        canvas.drawBitmap(map, this.m, this.p);
                        canvas.restore();
                    }
                }
                Sec[] secArr2 = SECS;
                int length2 = secArr2.length;
                for (int i3 = i; i3 < length2; i3++) {
                    Sec sec2 = secArr2[i3];
                    if (sec2.game.equals(this.game) && !sec2.level.equals(this.selected)) {
                        drawSection(canvas, sec2, map);
                    }
                }
                Sec find = find(this.selected);
                if (find != null && find.game.equals(this.game)) {
                    drawSection(canvas, find, map);
                }
                if (width2 < this.in.width() - f2 || height2 < this.in.height() - f2) {
                    RectF rectF2 = this.r;
                    float f5 = this.ox;
                    float f6 = this.oy;
                    rectF2.set(f5, f6, width2 + f5, height2 + f6);
                    this.p.setStyle(Paint.Style.STROKE);
                    this.p.setStrokeWidth(px(f2));
                    this.p.setColor(1726515516);
                    canvas.drawRect(this.r, this.p);
                    this.p.setStyle(Paint.Style.FILL);
                }
                drawCompass(canvas);
            } else {
                i = 0;
                f = 2.0f;
            }
            this.p.setColor(436207616);
            float f7 = this.in.top;
            while (f7 < this.in.bottom) {
                canvas.drawRect(this.in.left, f7, this.in.right, px(1.0f) + f7, this.p);
                f7 += px(3.0f);
            }
            drawGameSwitch(canvas);
            drawZoom(canvas);
            if (this.selected == null && this.zoom < 1.05f) {
                this.tp.setTypeface(SocialArt.COND);
                this.tp.setTextSize(px(10.0f));
                this.tp.setLetterSpacing(0.08f);
                this.r.set(this.in.left + px(8.0f), this.in.bottom - px(28.0f), this.in.left + px(8.0f) + this.tp.measureText("Коснитесь локации") + px(16.0f), this.in.bottom - px(8.0f));
                this.p.setColor(-804911354);
                canvas.drawRoundRect(this.r, px(3.0f), px(3.0f), this.p);
                this.tp.setColor(-4015417);
                canvas.drawText(Lang.t("Коснитесь локации"), this.r.left + px(8.0f), this.r.centerY() - ((this.tp.descent() + this.tp.ascent()) / f), this.tp);
                this.tp.setLetterSpacing(0.0f);
            }
            canvas.restore();
            this.r.set(0.0f, 0.0f, width, height);
            this.p.setColor(-1);
            SocialArt.nine(canvas, SocialArt.bmp(getContext(), SocialArt.WINDOW[i]), SocialArt.WINDOW, this.r, px(0.2f), this.p);
            if (isShown()) {
                postInvalidateDelayed(50L);
            }
        }

        private void drawSection(Canvas canvas, Sec sec, Bitmap bitmap) {
            String str;
            int i;
            screen(sec, bitmap, this.sr);
            List<JSONObject> list = this.people.get(sec.level);
            int size = list == null ? 0 : list.size();
            Object[] objArr = this.owners.get(sec.level);
            int intValue = objArr != null ? ((Integer) objArr[0]).intValue() : -1537732;
            boolean equals = sec.level.equals(this.selected);
            float phase = SocialViews.phase();
            if (sec.point) {
                float f = this.sr.left;
                float f2 = this.sr.top;
                float px = px(equals ? 11.0f : 9.0f);
                this.p.setStyle(Paint.Style.FILL);
                this.p.setColor(-435483638);
                canvas.drawCircle(f, f2, px, this.p);
                this.p.setStyle(Paint.Style.STROKE);
                this.p.setStrokeWidth(px(equals ? 2.5f : 1.6f));
                Paint paint = this.p;
                if (size > 0) {
                    intValue = -9708437;
                }
                paint.setColor(intValue);
                canvas.drawCircle(f, f2, px, this.p);
                this.p.setStyle(Paint.Style.FILL);
                this.tp.setTypeface(SocialArt.COND);
                this.tp.setTextSize(px(9.5f));
                this.tp.setTextAlign(Paint.Align.CENTER);
                this.tp.setColor(-1846292);
                canvas.drawText(String.valueOf(size), f, f2 - ((this.tp.descent() + this.tp.ascent()) / 2.0f), this.tp);
                this.tp.setTextAlign(Paint.Align.LEFT);
                this.tp.setShadowLayer(px(4.0f), 0.0f, 0.0f, -16777216);
                this.tp.setTextSize(px(9.5f));
                this.tp.setLetterSpacing(0.12f);
                this.tp.setColor(-253504532);
                canvas.drawText(Lang.t(nameOf(sec.level).toUpperCase(SocialViews.RU)), f + px + px(4.0f), f2 + px(3.0f), this.tp);
                this.tp.clearShadowLayer();
                this.tp.setLetterSpacing(0.0f);
                return;
            }
            this.p.setStyle(Paint.Style.FILL);
            int i2 = 16777215 & intValue;
            this.p.setColor(i2 | ((equals ? 56 : objArr != null ? 34 : 12) << 24));
            canvas.drawRoundRect(this.sr, px(4.0f), px(4.0f), this.p);
            this.p.setStyle(Paint.Style.STROKE);
            if (equals) {
                this.p.setStrokeWidth(px(2.6f));
                this.p.setColor(intValue);
                this.p.setShadowLayer(px(10.0f), 0.0f, 0.0f, intValue);
                canvas.drawRoundRect(this.sr, px(4.0f), px(4.0f), this.p);
                this.p.clearShadowLayer();
            } else {
                this.p.setStrokeWidth(px(objArr != null ? 1.8f : 1.2f));
                this.p.setColor(i2 | ((objArr != null ? 208 : 128) << 24));
                canvas.drawRoundRect(this.sr, px(4.0f), px(4.0f), this.p);
            }
            if (equals) {
                float px2 = px(10.0f);
                this.p.setStrokeWidth(px(3.0f));
                this.p.setColor(-1846292);
                canvas.drawLine(this.sr.left, this.sr.top, this.sr.left + px2, this.sr.top, this.p);
                canvas.drawLine(this.sr.left, this.sr.top, this.sr.left, this.sr.top + px2, this.p);
                canvas.drawLine(this.sr.right, this.sr.bottom, this.sr.right - px2, this.sr.bottom, this.p);
                canvas.drawLine(this.sr.right, this.sr.bottom, this.sr.right, this.sr.bottom - px2, this.p);
            }
            this.p.setStyle(Paint.Style.FILL);
            String upperCase = nameOf(sec.level).toUpperCase(SocialViews.RU);
            this.tp.setTypeface(SocialArt.COND);
            this.tp.setTextSize(px(9.0f));
            this.tp.setLetterSpacing(0.14f);
            boolean z = this.sr.width() < px(66.0f) || this.sr.height() < px(60.0f) || this.tp.measureText(upperCase) + px(22.0f) > this.sr.width();
            boolean z2 = this.sr.width() < px(90.0f) || this.sr.height() < px(80.0f);
            if (z) {
                drawTiny(canvas, sec, upperCase, size, objArr, intValue);
                return;
            }
            Canvas canvas2 = canvas;
            int i3 = size;
            this.tp.setTypeface(SocialArt.COND);
            this.tp.setTextSize(px(z2 ? 9.0f : 10.5f));
            this.tp.setLetterSpacing(0.14f);
            float measureText = this.tp.measureText(upperCase);
            if (i3 > 0) {
                str = i3 + " в игре";
            } else {
                str = "тихо";
            }
            this.tp.setTextSize(px(z2 ? 8.0f : 9.0f));
            float min = Math.min(this.sr.width() - px(8.0f), Math.max(measureText, this.tp.measureText("● " + str)) + px(14.0f));
            float px3 = px(z2 ? 26.0f : 31.0f);
            if (min > px(30.0f)) {
                this.r.set(this.sr.left + px(4.0f), this.sr.top + px(4.0f), this.sr.left + px(4.0f) + min, this.sr.top + px(4.0f) + px3);
                this.p.setColor(-653784825);
                canvas2.drawRoundRect(this.r, px(3.0f), px(3.0f), this.p);
                this.p.setColor(intValue);
                String str2 = str;
                i = intValue;
                canvas.drawRect(this.r.left, this.r.top + px(3.0f), this.r.left + px(2.2f), this.r.bottom - px(3.0f), this.p);
                canvas2 = canvas;
                this.tp.setTextSize(px(z2 ? 9.0f : 10.5f));
                this.tp.setLetterSpacing(0.14f);
                this.tp.setColor(-1715217);
                canvas2.drawText(Lang.t(TextUtils.ellipsize(upperCase, this.tp, min - px(12.0f), TextUtils.TruncateAt.END).toString()), this.r.left + px(7.0f), this.r.top + px(z2 ? 11.0f : 13.0f), this.tp);
                this.tp.setTextSize(px(z2 ? 8.0f : 9.0f));
                this.tp.setLetterSpacing(0.06f);
                this.tp.setColor(i3 > 0 ? -9708437 : -7370122);
                canvas2.drawText(Lang.t("● " + str2), this.r.left + px(7.0f), this.r.bottom - px(z2 ? 5.0f : 7.0f), this.tp);
            } else {
                i = intValue;
            }
            this.tp.setLetterSpacing(0.0f);
            if (objArr != null) {
                Bitmap res = SocialArt.res(getContext(), "sc_flag");
                float px4 = px(z2 ? 20.0f : 26.0f);
                this.r.set((this.sr.right - px4) - px(2.0f), this.sr.top + px(2.0f), this.sr.right - px(2.0f), this.sr.top + px(2.0f) + px4);
                if (res != null) {
                    this.p.setShadowLayer(px(4.0f), 0.0f, 0.0f, -872415232);
                    SocialArt.tinted(canvas2, res, this.r, i, this.p);
                    this.p.clearShadowLayer();
                }
                this.tp.setTypeface(SocialArt.COND);
                this.tp.setTextSize(px(8.5f));
                this.tp.setTextAlign(Paint.Align.CENTER);
                this.tp.setShadowLayer(px(3.0f), 0.0f, 0.0f, -16777216);
                this.tp.setColor(i);
                canvas2.drawText(Lang.t("[" + String.valueOf(objArr[1]) + "]"), this.r.centerX(), this.r.bottom + px(8.0f), this.tp);
                this.tp.clearShadowLayer();
                this.tp.setTextAlign(Paint.Align.LEFT);
            }
            if (i3 > 0) {
                int min2 = Math.min(3, i3);
                float px5 = px(z2 ? 20.0f : 26.0f);
                float f3 = 0.62f * px5;
                int i4 = min2 - 1;
                float f4 = (i4 * f3) + px5;
                float centerX = this.sr.centerX() - (f4 / 2.0f);
                float px6 = (this.sr.bottom - px5) - px(MAX_ZOOM);
                if (px6 < this.sr.top + px(36.0f) && !z2) {
                    px6 = (this.sr.centerY() - (px5 / 2.0f)) + px(8.0f);
                }
                while (i4 >= 0) {
                    JSONObject jSONObject = list.get(i4);
                    float f5 = (i4 * f3) + centerX;
                    float f6 = px5;
                    this.r.set(f5, px6, f5 + px5, px6 + f6);
                    this.p.setColor(-9708437);
                    this.p.setShadowLayer(px(5.0f), 0.0f, 0.0f, (((int) (((1.0f - phase) * 100.0f) + 120.0f)) << 24) | 7068779);
                    canvas2.drawCircle(this.r.centerX(), this.r.centerY(), (f6 / 2.0f) + px(1.6f), this.p);
                    this.p.clearShadowLayer();
                    this.p.setColor(-1);
                    SocialViews.drawCircleBitmap(canvas2, SocialArt.avatar(getContext(), jSONObject.optInt("portrait", 1)), this.r, this.p);
                    i4--;
                    px5 = f6;
                }
                if (i3 > min2) {
                    String str3 = "+" + (i3 - min2);
                    this.tp.setTypeface(SocialArt.COND);
                    this.tp.setTextSize(px(9.5f));
                    float measureText2 = this.tp.measureText(str3) + px(8.0f);
                    float px7 = px(15.0f);
                    float f7 = centerX + f4;
                    this.r.set(f7 - px(4.0f), px6 - px(4.0f), (f7 - px(4.0f)) + measureText2, (px6 - px(4.0f)) + px7);
                    this.p.setColor(-15921396);
                    float f8 = px7 / 2.0f;
                    canvas2.drawRoundRect(this.r, f8, f8, this.p);
                    this.tp.setColor(-1846292);
                    canvas2.drawText(Lang.t(str3), this.r.left + px(4.0f), this.r.centerY() - ((this.tp.descent() + this.tp.ascent()) / 2.0f), this.tp);
                }
            }
        }

        private void drawTiny(Canvas canvas, Sec sec, String str, int i, Object[] objArr, int i2) {
            String[] strArr;
            this.tp.setTypeface(SocialArt.COND);
            this.tp.setLetterSpacing(0.08f);
            this.tp.setTextSize(px(8.5f));
            float width = this.sr.width() - px(4.0f);
            int indexOf = str.indexOf(32);
            if (this.tp.measureText(str) <= width || indexOf < 0) {
                strArr = new String[]{str};
            } else {
                strArr = new String[]{str.substring(0, indexOf), str.substring(indexOf + 1)};
            }
            float f = 0.0f;
            for (String str2 : strArr) {
                f = Math.max(f, this.tp.measureText(str2));
            }
            if (f > width) {
                this.tp.setTextSize(Math.max(px(6.5f), (px(8.5f) * width) / f));
            }
            float textSize = this.tp.getTextSize() * 1.1f;
            float centerY = (this.sr.centerY() - (((strArr.length * textSize) + (i > 0 ? px(10.0f) : 0.0f)) / 2.0f)) - (this.tp.ascent() * 0.85f);
            this.tp.setTextAlign(Paint.Align.CENTER);
            this.tp.setShadowLayer(px(3.0f), 0.0f, 0.0f, -16777216);
            this.tp.setColor(-1452045);
            for (String str3 : strArr) {
                canvas.drawText(Lang.t(str3), this.sr.centerX(), centerY, this.tp);
                centerY += textSize;
            }
            if (i > 0) {
                this.tp.setTextSize(px(8.5f));
                this.tp.setColor(-9708437);
                canvas.drawText(Lang.t("● " + i), this.sr.centerX(), centerY + px(2.0f), this.tp);
            }
            this.tp.clearShadowLayer();
            this.tp.setTextAlign(Paint.Align.LEFT);
            this.tp.setLetterSpacing(0.0f);
            if (objArr != null) {
                Bitmap res = SocialArt.res(getContext(), "sc_flag");
                float px = px(16.0f);
                this.r.set(this.sr.right - (0.7f * px), this.sr.top - (0.75f * px), this.sr.right + (0.3f * px), this.sr.top + (px * 0.25f));
                if (res != null) {
                    this.p.setShadowLayer(px(3.0f), 0.0f, 0.0f, -872415232);
                    SocialArt.tinted(canvas, res, this.r, i2, this.p);
                    this.p.clearShadowLayer();
                }
            }
        }

        private void drawCompass(Canvas canvas) {
            float px = px(13.0f);
            float px2 = (this.in.right - px) - px(10.0f);
            float px3 = this.in.top + px + px(10.0f);
            this.p.setColor(-435812602);
            canvas.drawCircle(px2, px3, px, this.p);
            this.p.setStyle(Paint.Style.STROKE);
            this.p.setStrokeWidth(px(1.0f));
            this.p.setColor(-1998026436);
            canvas.drawCircle(px2, px3, px, this.p);
            this.p.setStyle(Paint.Style.FILL);
            canvas.save();
            if (!"cop".equals(this.game)) {
                canvas.rotate(90.0f, px2, px3);
            }
            this.clip.reset();
            this.clip.moveTo(px2, (px3 - px) + px(3.0f));
            this.clip.lineTo(px(4.0f) + px2, px3);
            this.clip.lineTo(px2 - px(4.0f), px3);
            this.clip.close();
            this.p.setColor(-2075844);
            canvas.drawPath(this.clip, this.p);
            this.clip.reset();
            float f = px + px3;
            this.clip.moveTo(px2, f - px(3.0f));
            this.clip.lineTo(px(4.0f) + px2, px3);
            this.clip.lineTo(px2 - px(4.0f), px3);
            this.clip.close();
            this.p.setColor(-4673376);
            canvas.drawPath(this.clip, this.p);
            canvas.restore();
            this.tp.setTypeface(SocialArt.COND);
            this.tp.setTextSize(px(9.0f));
            this.tp.setTextAlign(Paint.Align.CENTER);
            this.tp.setColor(-1846292);
            this.tp.setShadowLayer(px(3.0f), 0.0f, 0.0f, -16777216);
            canvas.drawText(Lang.t("СЕВЕР"), px2, f + px(10.0f), this.tp);
            this.tp.clearShadowLayer();
            this.tp.setTextAlign(Paint.Align.LEFT);
        }

        private void drawGameSwitch(Canvas canvas) {
            String[] strArr;
            String[] strArr2 = {"ЗОВ · " + this.countCop, "ТЕНЬ · " + this.countSoc, "НЕБО · " + this.countCs, "АНОМАЛИЯ · " + this.countAn, "СОЛЯНКА · " + this.countNs};
            this.tp.setTypeface(SocialArt.COND);
            this.tp.setTextSize(px(9.5f));
            this.tp.setLetterSpacing(0.12f);
            int i = 0;
            float f = 0.0f;
            for (int i2 = 0; i2 < 5; i2++) {
                f += this.tp.measureText(strArr2[i2]) + px(20.0f);
            }
            if (f > this.in.width() - px(16.0f)) {
                float f2 = 5;
                this.tp.setTextSize(px(9.5f) * Math.max(0.6f, ((this.in.width() - px(16.0f)) - (px(20.0f) * f2)) / (f - (f2 * px(20.0f)))));
            }
            float px = this.in.left + px(8.0f);
            float px2 = this.in.top + px(8.0f);
            float px3 = px(24.0f);
            float[] fArr = new float[5];
            float f3 = 0.0f;
            for (int i3 = 0; i3 < 5; i3++) {
                float measureText = this.tp.measureText(strArr2[i3]) + px(20.0f);
                fArr[i3] = measureText;
                f3 += measureText;
            }
            float f4 = f3 + px;
            float f5 = px2 + px3;
            this.r.set(px, px2, f4, f5);
            this.p.setColor(-435812602);
            canvas.drawRoundRect(this.r, px(3.0f), px(3.0f), this.p);
            float f6 = px;
            while (true) {
                String[] strArr3 = GAMES;
                if (i < strArr3.length) {
                    float f7 = fArr[i];
                    boolean equals = strArr3[i].equals(this.game);
                    float f8 = f7 + f6;
                    this.seg[i].set(f6, px2 - px(MAX_ZOOM), f8, px(MAX_ZOOM) + f5);
                    if (equals) {
                        this.r.set(f6, px2, f8, f5);
                        this.p.setShader(new LinearGradient(0.0f, this.r.top, 0.0f, this.r.bottom, -1075119, -4036062, Shader.TileMode.CLAMP));
                        strArr = strArr2;
                        canvas.drawRoundRect(this.r, px(3.0f), px(3.0f), this.p);
                        this.p.setShader(null);
                    } else {
                        strArr = strArr2;
                    }
                    this.tp.setColor(equals ? -15068666 : -5856626);
                    canvas.drawText(Lang.t(strArr[i]), f6 + px(10.0f), ((px3 / 2.0f) + px2) - ((this.tp.descent() + this.tp.ascent()) / 2.0f), this.tp);
                    i++;
                    f6 = f8;
                    strArr2 = strArr;
                } else {
                    this.r.set(px, px2, f4, f5);
                    this.p.setStyle(Paint.Style.STROKE);
                    this.p.setStrokeWidth(px(1.0f));
                    this.p.setColor(1726515516);
                    canvas.drawRoundRect(this.r, px(3.0f), px(3.0f), this.p);
                    this.p.setStyle(Paint.Style.FILL);
                    this.tp.setLetterSpacing(0.0f);
                    return;
                }
            }
        }

        private void drawZoom(Canvas canvas) {
            float px = px(30.0f);
            float px2 = (this.in.right - px) - px(8.0f);
            float f = 2.0f * px;
            float px3 = (this.in.bottom - f) - px(14.0f);
            float f2 = px2 + px;
            float f3 = px + px3;
            this.zin.set(px2, px3, f2, f3);
            this.zout.set(px2, f3 + px(MAX_ZOOM), f2, px3 + f + px(MAX_ZOOM));
            int i = 0;
            while (i < 2) {
                RectF rectF = i == 0 ? this.zin : this.zout;
                this.p.setColor(-435812602);
                canvas.drawRoundRect(rectF, px(4.0f), px(4.0f), this.p);
                this.p.setStyle(Paint.Style.STROKE);
                this.p.setStrokeWidth(px(1.0f));
                this.p.setColor(-1998026436);
                canvas.drawRoundRect(rectF, px(4.0f), px(4.0f), this.p);
                this.p.setStrokeWidth(px(2.2f));
                this.p.setColor(-1846292);
                canvas.drawLine(rectF.centerX() - px(MAX_ZOOM), rectF.centerY(), rectF.centerX() + px(MAX_ZOOM), rectF.centerY(), this.p);
                if (i == 0) {
                    canvas.drawLine(rectF.centerX(), rectF.centerY() - px(MAX_ZOOM), rectF.centerX(), px(MAX_ZOOM) + rectF.centerY(), this.p);
                }
                this.p.setStyle(Paint.Style.FILL);
                i++;
            }
        }
    }

    static final class SectionThumb extends View {
        private final Path clip;
        final int color;
        private final Paint p;
        private final RectF r;
        final SectionMap.Sec sec;

        SectionThumb(Context context, SectionMap.Sec sec, int i) {
            super(context);
            this.p = new Paint(3);
            this.r = new RectF();
            this.clip = new Path();
            this.sec = sec;
            this.color = i;
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            Context context = getContext();
            Bitmap res = SocialArt.res(context, "sc_zmap_" + this.sec.game);
            this.r.set(0.0f, 0.0f, (float) getWidth(), (float) getHeight());
            this.clip.reset();
            this.clip.addRoundRect(this.r, SocialViews.px(context, 4.0f), SocialViews.px(context, 4.0f), Path.Direction.CW);
            canvas.save();
            canvas.clipPath(this.clip);
            this.p.setColor(-15396081);
            canvas.drawRect(this.r, this.p);
            if (res != null) {
                float centerX = this.sec.r.centerX() * res.getWidth();
                float centerY = this.sec.r.centerY() * res.getHeight();
                float max = Math.max(this.r.width() / (this.sec.point ? res.getWidth() * 0.12f : this.sec.r.width() * res.getWidth()), this.r.height() / (this.sec.point ? res.getHeight() * 0.12f : res.getHeight() * this.sec.r.height()));
                float width = (this.r.width() / max) / 2.0f;
                float height = (this.r.height() / max) / 2.0f;
                Rect rect = new Rect(Math.round(centerX - width), Math.round(centerY - height), Math.round(centerX + width), Math.round(centerY + height));
                this.p.setColor(-1);
                canvas.drawBitmap(res, rect, this.r, this.p);
            }
            canvas.restore();
            this.p.setStyle(Paint.Style.STROKE);
            this.p.setStrokeWidth(SocialViews.px(context, 1.6f));
            this.p.setColor(this.color);
            canvas.drawRoundRect(this.r, SocialViews.px(context, 4.0f), SocialViews.px(context, 4.0f), this.p);
            this.p.setStyle(Paint.Style.FILL);
        }
    }

    static final class InfluenceBar extends View {
        final int color;
        final String label;
        final long max;
        final boolean mine;
        private final Paint p;
        private final RectF r;
        private final TextPaint tp;
        final long value;

        InfluenceBar(Context context, String str, long j, long j2, int i, boolean z) {
            super(context);
            this.p = new Paint(1);
            this.tp = new TextPaint(1);
            this.r = new RectF();
            this.label = str;
            this.value = j;
            this.max = Math.max(1L, j2);
            this.color = i;
            this.mine = z;
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            Context context = getContext();
            float width = getWidth();
            float height = getHeight();
            this.r.set(0.0f, 0.0f, width, height);
            this.p.setColor(-16053752);
            canvas.drawRoundRect(this.r, SocialViews.px(context, 3.0f), SocialViews.px(context, 3.0f), this.p);
            this.r.set(0.0f, 0.0f, Math.max(SocialViews.px(context, 6.0f), (this.value * width) / this.max), height);
            Paint paint = this.p;
            float f = this.r.right;
            int i = this.color;
            paint.setShader(new LinearGradient(0.0f, 0.0f, f, 0.0f, (16777215 & i) | 1711276032, i, Shader.TileMode.CLAMP));
            canvas.drawRoundRect(this.r, SocialViews.px(context, 3.0f), SocialViews.px(context, 3.0f), this.p);
            this.p.setShader(null);
            if (this.mine) {
                this.r.set(0.0f, 0.0f, width, height);
                this.p.setStyle(Paint.Style.STROKE);
                this.p.setStrokeWidth(SocialViews.px(context, 1.4f));
                this.p.setColor(-1846292);
                canvas.drawRoundRect(this.r, SocialViews.px(context, 3.0f), SocialViews.px(context, 3.0f), this.p);
                this.p.setStyle(Paint.Style.FILL);
            }
            this.tp.setTypeface(SocialArt.COND);
            this.tp.setTextSize(SocialViews.px(context, 11.0f));
            this.tp.setShadowLayer(SocialViews.px(context, 3.0f), 0.0f, 0.0f, -16777216);
            this.tp.setColor(-1);
            float descent = (height / 2.0f) - ((this.tp.descent() + this.tp.ascent()) / 2.0f);
            canvas.drawText(Lang.t(this.label), SocialViews.px(context, 7.0f), descent, this.tp);
            this.tp.setTextAlign(Paint.Align.RIGHT);
            canvas.drawText(Lang.t(ShopPage.fmt(this.value)), width - SocialViews.px(context, 7.0f), descent, this.tp);
            this.tp.setTextAlign(Paint.Align.LEFT);
            this.tp.clearShadowLayer();
        }
    }

    static final class XpBar extends View {
        long from;
        int level;
        private final Paint p;
        String place;
        private final RectF r;
        String title;
        long to;
        private final TextPaint tp;
        long xp;

        XpBar(Context context) {
            super(context);
            this.level = 1;
            this.p = new Paint(3);
            this.tp = new TextPaint(1);
            this.r = new RectF();
        }

        void set(JSONObject jSONObject, String str) {
            this.level = jSONObject.optInt("level", 1);
            this.xp = jSONObject.optLong("xp");
            long optLong = jSONObject.optLong("from");
            this.from = optLong;
            this.to = jSONObject.optLong("to", optLong + 1);
            this.title = jSONObject.optString("title", SocialArt.RANK_NAMES[SocialArt.rankIdx(this.level)]);
            this.place = str;
            invalidate();
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            this.p.setColor(-1);
            this.p.setShader(null);
            this.p.setColorFilter(null);
            this.p.setMaskFilter(null);
            Context context = getContext();
            float width = getWidth();
            float height = getHeight();
            this.r.set(0.0f, 0.0f, height, height);
            this.p.setColor(-1);
            this.p.setMaskFilter(new BlurMaskFilter(0.12f * height, BlurMaskFilter.Blur.NORMAL));
            SocialArt.tinted(canvas, SocialArt.rank(context, this.level), this.r, -1998026436, this.p);
            this.p.setMaskFilter(null);
            SocialArt.fit(canvas, SocialArt.rank(context, this.level), this.r, this.p);
            float px = height + SocialViews.px(context, 10.0f);
            this.tp.setTypeface(SocialArt.COND);
            this.tp.setTextSize(SocialViews.px(context, 19.0f));
            this.tp.setLetterSpacing(0.04f);
            this.tp.setColor(-346497);
            this.tp.setShadowLayer(SocialViews.px(context, 8.0f), 0.0f, 0.0f, -1998026436);
            String str = "УР. " + this.level;
            float f = 0.42f * height;
            canvas.drawText(Lang.t(str), px, f, this.tp);
            this.tp.clearShadowLayer();
            float measureText = this.tp.measureText(str);
            this.tp.setTextSize(SocialViews.px(context, 11.5f));
            this.tp.setLetterSpacing(0.18f);
            this.tp.setColor(-1846292);
            String str2 = this.title;
            canvas.drawText(Lang.t(str2 == null ? "" : str2.toUpperCase(SocialViews.RU)), measureText + px + SocialViews.px(context, 9.0f), f, this.tp);
            if (this.place != null) {
                this.tp.setTextAlign(Paint.Align.RIGHT);
                this.tp.setColor(-11347768);
                canvas.drawText(Lang.t(this.place), width, f, this.tp);
                this.tp.setTextAlign(Paint.Align.LEFT);
            }
            float f2 = 0.58f * height;
            float px2 = SocialViews.px(context, 9.0f);
            this.r.set(px, f2, width, f2 + px2);
            this.p.setColor(-16053752);
            float f3 = px2 / 2.0f;
            canvas.drawRoundRect(this.r, f3, f3, this.p);
            float max = this.to > this.from ? Math.max(0.0f, Math.min(1.0f, (this.xp - r7) / (r2 - r7))) : 1.0f;
            if (max > 0.0f) {
                RectF rectF = new RectF(this.r.left, this.r.top, this.r.left + Math.max(px2, this.r.width() * max), this.r.bottom);
                this.p.setShader(new LinearGradient(rectF.left, 0.0f, rectF.right, 0.0f, -5153511, -346497, Shader.TileMode.CLAMP));
                canvas.drawRoundRect(rectF, f3, f3, this.p);
                this.p.setShader(new LinearGradient(0.0f, rectF.top, 0.0f, rectF.bottom, 1442840575, 16777215, Shader.TileMode.CLAMP));
                canvas.drawRoundRect(rectF.left, rectF.top, rectF.right, rectF.centerY(), f3, f3, this.p);
                this.p.setShader(null);
            }
            this.p.setStyle(Paint.Style.STROKE);
            this.p.setStrokeWidth(SocialViews.px(context, 1.0f));
            this.p.setColor(1726515516);
            canvas.drawRoundRect(this.r, f3, f3, this.p);
            this.p.setStyle(Paint.Style.FILL);
            this.tp.setTypeface(SocialArt.COND_REG);
            this.tp.setLetterSpacing(0.0f);
            this.tp.setTextSize(SocialViews.px(context, 10.5f));
            this.tp.setColor(-7567756);
            canvas.drawText(Lang.t(ShopPage.fmt(this.xp) + " / " + ShopPage.fmt(this.to) + " опыта"), px, height * 0.98f, this.tp);
        }
    }

    static final class LevelChip extends View {
        final int level;
        private final Paint p;
        private final RectF r;
        private final TextPaint tp;

        LevelChip(Context context, int i) {
            super(context);
            this.p = new Paint(3);
            this.tp = new TextPaint(1);
            this.r = new RectF();
            this.level = i;
        }

        @Override // android.view.View
        protected void onMeasure(int i, int i2) {
            this.tp.setTypeface(SocialArt.COND);
            this.tp.setTextSize(SocialViews.px(getContext(), 10.5f));
            setMeasuredDimension(Math.round(SocialViews.px(getContext(), 20.0f) + this.tp.measureText(String.valueOf(this.level))), Math.round(SocialViews.px(getContext(), 18.0f)));
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            this.p.setColor(-1);
            this.p.setShader(null);
            this.p.setColorFilter(null);
            this.p.setMaskFilter(null);
            float height = getHeight();
            this.r.set(0.0f, 0.0f, height, height);
            SocialArt.fit(canvas, SocialArt.rank(getContext(), this.level), this.r, this.p);
            this.tp.setTypeface(SocialArt.COND);
            this.tp.setTextSize(SocialViews.px(getContext(), 10.5f));
            this.tp.setColor(-346497);
            canvas.drawText(String.valueOf(this.level), SocialViews.px(getContext(), 2.0f) + height, (height / 2.0f) - ((this.tp.descent() + this.tp.ascent()) / 2.0f), this.tp);
        }
    }

    static final class StatTile extends View {
        final int color;
        final Bitmap icon;
        final String label;
        private final Paint p;
        private final RectF r;
        private final TextPaint tp;
        final String value;

        StatTile(Context context, String str, String str2, String str3, int i) {
            super(context);
            this.p = new Paint(3);
            this.tp = new TextPaint(1);
            this.r = new RectF();
            this.icon = SocialArt.stat(context, str);
            this.value = str2;
            this.label = str3;
            this.color = i;
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            this.p.setColor(-1);
            this.p.setShader(null);
            this.p.setColorFilter(null);
            this.p.setMaskFilter(null);
            Context context = getContext();
            float width = getWidth();
            float height = getHeight();
            this.r.set(0.0f, 0.0f, width, height);
            this.p.setColor(-1);
            SocialArt.nine(canvas, SocialArt.bmp(context, SocialArt.CARD[0]), SocialArt.CARD, this.r, SocialViews.px(context, 0.14f), this.p);
            float f = height / 2.0f;
            this.p.setShader(new RadialGradient(height * 0.55f, f, height * 0.9f, (this.color & 16777215) | 637534208, 0, Shader.TileMode.CLAMP));
            canvas.drawRect(SocialViews.px(context, 4.0f), SocialViews.px(context, 4.0f), width - SocialViews.px(context, 4.0f), height - SocialViews.px(context, 4.0f), this.p);
            this.p.setShader(null);
            float f2 = 0.42f * height;
            float f3 = f2 / 2.0f;
            this.r.set(SocialViews.px(context, 12.0f), f - f3, SocialViews.px(context, 12.0f) + f2, f + f3);
            if (this.icon != null) {
                this.p.setMaskFilter(new BlurMaskFilter(SocialViews.px(context, 4.0f), BlurMaskFilter.Blur.NORMAL));
                SocialArt.tinted(canvas, this.icon, this.r, (this.color & 16777215) | (-1728053248), this.p);
                this.p.setMaskFilter(null);
                SocialArt.tinted(canvas, this.icon, this.r, this.color, this.p);
            }
            float px = this.r.right + SocialViews.px(context, 10.0f);
            this.tp.setTypeface(SocialArt.COND);
            this.tp.setTextSize(SocialViews.px(context, 19.0f));
            this.tp.setColor(-1846292);
            float f4 = width - px;
            canvas.drawText(Lang.t(TextUtils.ellipsize(this.value, this.tp, f4 - SocialViews.px(context, 6.0f), TextUtils.TruncateAt.END).toString()), px, 0.52f * height, this.tp);
            this.tp.setTypeface(SocialArt.COND_REG);
            this.tp.setTextSize(SocialViews.px(context, 10.5f));
            this.tp.setColor(-7567756);
            canvas.drawText(Lang.t(TextUtils.ellipsize(this.label, this.tp, f4 - SocialViews.px(context, 6.0f), TextUtils.TruncateAt.END).toString()), px, height * 0.8f, this.tp);
        }
    }

    static final class Medal extends View {
        final boolean done;
        final long goal;
        final String id;
        private final Paint p;
        private final RectF r;
        final String title;
        private final TextPaint tp;
        final long value;

        Medal(Context context, JSONObject jSONObject) {
            super(context);
            this.p = new Paint(3);
            this.tp = new TextPaint(1);
            this.r = new RectF();
            this.id = jSONObject.optString("id");
            this.title = jSONObject.optString("title");
            this.done = jSONObject.optBoolean("done");
            this.value = jSONObject.optLong("value");
            this.goal = Math.max(1L, jSONObject.optLong("goal", 1L));
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            this.p.setColor(-1);
            this.p.setShader(null);
            this.p.setColorFilter(null);
            this.p.setMaskFilter(null);
            Context context = getContext();
            float width = getWidth();
            float min = Math.min(width, getHeight() * 0.7f);
            float f = width / 2.0f;
            float f2 = min / 2.0f;
            this.r.set(f - f2, 0.0f, f2 + f, min);
            Bitmap medal = SocialArt.medal(context, this.id);
            if (medal != null) {
                if (!this.done) {
                    ColorMatrix colorMatrix = new ColorMatrix();
                    colorMatrix.setSaturation(0.0f);
                    this.p.setColorFilter(new ColorMatrixColorFilter(colorMatrix));
                    this.p.setAlpha(90);
                } else {
                    this.p.setColor(-1);
                    float f3 = 0.6f * min;
                    this.p.setShader(new RadialGradient(this.r.centerX(), this.r.centerY(), f3, 1156622644, 0, Shader.TileMode.CLAMP));
                    canvas.drawCircle(this.r.centerX(), this.r.centerY(), f3, this.p);
                    this.p.setShader(null);
                }
                SocialArt.fit(canvas, medal, this.r, this.p);
                this.p.setColorFilter(null);
                this.p.setAlpha(255);
            }
            this.tp.setTypeface(SocialArt.COND);
            this.tp.setTextAlign(Paint.Align.CENTER);
            this.tp.setTextSize(SocialViews.px(context, 10.5f));
            this.tp.setColor(this.done ? -1846292 : -7567756);
            canvas.drawText(Lang.t(TextUtils.ellipsize(this.title, this.tp, width - SocialViews.px(context, 2.0f), TextUtils.TruncateAt.END).toString()), f, SocialViews.px(context, 12.0f) + min, this.tp);
            if (!this.done) {
                float f4 = 0.7f * width;
                float f5 = (width - f4) / 2.0f;
                float px = SocialViews.px(context, 17.0f) + min;
                float px2 = SocialViews.px(context, 3.0f);
                this.p.setColor(-15067117);
                float f6 = px2 + px;
                canvas.drawRect(f5, px, f5 + f4, f6, this.p);
                this.p.setColor(-1537732);
                canvas.drawRect(f5, px, f5 + (f4 * Math.min(1.0f, this.value / this.goal)), f6, this.p);
            }
            this.tp.setTextAlign(Paint.Align.LEFT);
        }
    }

    static final class MutantCard extends View {
        private final Path clip;
        final long n;
        final String name;
        private final Paint p;
        private final RectF r;
        final String species;
        private final TextPaint tp;

        MutantCard(Context context, String str, String str2, long j) {
            super(context);
            this.p = new Paint(3);
            this.tp = new TextPaint(1);
            this.r = new RectF();
            this.clip = new Path();
            this.species = str;
            this.name = str2;
            this.n = j;
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            this.p.setColor(-1);
            this.p.setShader(null);
            this.p.setColorFilter(null);
            this.p.setMaskFilter(null);
            Context context = getContext();
            float width = getWidth();
            float height = getHeight();
            float min = Math.min(width, height - SocialViews.px(context, 16.0f));
            this.r.set((width - min) / 2.0f, 0.0f, (width + min) / 2.0f, min);
            this.clip.reset();
            this.clip.addRoundRect(this.r, SocialViews.px(context, 5.0f), SocialViews.px(context, 5.0f), Path.Direction.CW);
            canvas.save();
            canvas.clipPath(this.clip);
            this.p.setColor(-1);
            SocialArt.cover(canvas, SocialArt.mutant(context, this.species), this.r, 0.5f, 0.4f, this.p);
            this.p.setShader(new LinearGradient(0.0f, this.r.top + (min * 0.55f), 0.0f, this.r.bottom, 0, -587202560, Shader.TileMode.CLAMP));
            canvas.drawRect(this.r, this.p);
            this.p.setShader(null);
            canvas.restore();
            this.p.setStyle(Paint.Style.STROKE);
            this.p.setStrokeWidth(SocialViews.px(context, 1.0f));
            this.p.setColor(1441302844);
            canvas.drawRoundRect(this.r, SocialViews.px(context, 5.0f), SocialViews.px(context, 5.0f), this.p);
            this.p.setStyle(Paint.Style.FILL);
            this.tp.setTypeface(SocialArt.COND);
            this.tp.setTextAlign(Paint.Align.CENTER);
            this.tp.setTextSize(SocialViews.px(context, 18.0f));
            this.tp.setColor(-346497);
            this.tp.setShadowLayer(SocialViews.px(context, 4.0f), 0.0f, 0.0f, -16777216);
            canvas.drawText(Lang.t("×" + ShopPage.fmt(this.n)), this.r.centerX(), this.r.bottom - SocialViews.px(context, 7.0f), this.tp);
            this.tp.clearShadowLayer();
            this.tp.setTextSize(SocialViews.px(context, 10.5f));
            this.tp.setColor(-1846292);
            canvas.drawText(Lang.t(TextUtils.ellipsize(this.name, this.tp, width, TextUtils.TruncateAt.END).toString()), width / 2.0f, height - SocialViews.px(context, 2.0f), this.tp);
            this.tp.setTextAlign(Paint.Align.LEFT);
        }
    }

    static final class Scroll extends ScrollView {
        private final Path arrow;
        private final Paint p;
        private final RectF r;
        private long t0;

        Scroll(Context context) {
            super(context);
            this.p = new Paint(1);
            this.r = new RectF();
            this.arrow = new Path();
            this.t0 = SystemClock.uptimeMillis();
            setWillNotDraw(false);
        }

        @Override // android.view.View
        protected void onScrollChanged(int i, int i2, int i3, int i4) {
            super.onScrollChanged(i, i2, i3, i4);
            this.t0 = SystemClock.uptimeMillis();
        }

        @Override // android.view.ViewGroup, android.view.View
        protected void dispatchDraw(Canvas canvas) {
            super.dispatchDraw(canvas);
            View childAt = getChildCount() > 0 ? getChildAt(0) : null;
            if (childAt == null) {
                return;
            }
            int height = getHeight();
            int height2 = childAt.getHeight();
            if (height2 <= height + 2) {
                return;
            }
            Context context = getContext();
            int scrollY = getScrollY();
            float px = SocialViews.px(context, 6.0f);
            float f = height;
            float f2 = f - (px * 2.0f);
            float max = Math.max(SocialViews.px(context, 24.0f), (f * f2) / height2);
            float f3 = scrollY;
            float f4 = px + f3;
            float f5 = (((f2 - max) * f3) / (height2 - height)) + f4;
            float width = getWidth() - SocialViews.px(context, 3.0f);
            this.p.setStyle(Paint.Style.FILL);
            this.p.setColor(652773692);
            this.r.set(width - SocialViews.px(context, 1.5f), f4, SocialViews.px(context, 1.5f) + width, f2 + f4);
            canvas.drawRoundRect(this.r, SocialViews.px(context, 2.0f), SocialViews.px(context, 2.0f), this.p);
            this.p.setColor(-639071940);
            this.r.set(width - SocialViews.px(context, 1.5f), f5, width + SocialViews.px(context, 1.5f), max + f5);
            canvas.drawRoundRect(this.r, SocialViews.px(context, 2.0f), SocialViews.px(context, 2.0f), this.p);
        }
    }

    static final class Scene extends View {
        final Bitmap b;
        private final Path clip;
        private final Paint p;
        private final RectF r;

        Scene(Context context, String str) {
            super(context);
            this.p = new Paint(3);
            this.r = new RectF();
            this.clip = new Path();
            this.b = SocialArt.res(context, "sc_" + str);
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            Context context = getContext();
            float width = getWidth();
            float height = getHeight();
            this.r.set(0.0f, 0.0f, width, height);
            this.clip.reset();
            this.clip.addRoundRect(this.r, SocialViews.px(context, 6.0f), SocialViews.px(context, 6.0f), Path.Direction.CW);
            canvas.save();
            canvas.clipPath(this.clip);
            this.p.setShader(null);
            this.p.setColor(-15396081);
            canvas.drawRect(this.r, this.p);
            if (this.b != null) {
                this.p.setColor(-1);
                SocialArt.cover(canvas, this.b, this.r, 0.5f, 0.45f, this.p);
            }
            this.p.setShader(new LinearGradient(0.0f, height * 0.2f, 0.0f, height, 0, -234354938, Shader.TileMode.CLAMP));
            canvas.drawRect(this.r, this.p);
            this.p.setShader(new LinearGradient(0.0f, 0.0f, width * 0.75f, 0.0f, -1509423354, 526086, Shader.TileMode.CLAMP));
            canvas.drawRect(this.r, this.p);
            this.p.setShader(null);
            canvas.restore();
            this.p.setStyle(Paint.Style.STROKE);
            this.p.setStrokeWidth(SocialViews.px(context, 1.0f));
            this.p.setColor(1088981308);
            canvas.drawRoundRect(this.r, SocialViews.px(context, 6.0f), SocialViews.px(context, 6.0f), this.p);
            this.p.setStyle(Paint.Style.FILL);
        }
    }

    static final class ContractCard extends View {
        private final long born;
        boolean busy;
        JSONObject c;
        private final Path clip;
        private final RectF f;
        private final Paint p;
        private final RectF r;
        private final TextPaint tp;

        ContractCard(Context context, JSONObject jSONObject) {
            super(context);
            this.p = new Paint(3);
            this.tp = new TextPaint(1);
            this.r = new RectF();
            this.f = new RectF();
            this.clip = new Path();
            this.born = SystemClock.uptimeMillis();
            this.c = jSONObject;
            setBackground(new SocialArt.Nine(context, SocialArt.CARD, 0.2f));
            setClickable(true);
        }

        boolean claimable() {
            return this.c.optBoolean("done") && !this.c.optBoolean("claimed");
        }

        private String amount(long j) {
            String optString = this.c.optString("icon");
            return optString.equals("st:time") ? SocialPage.hours(j) : optString.equals("st:dist") ? SocialPage.km(j) : optString.equals("st:money") ? SocialPage.big(j) : ShopPage.fmt(j);
        }

        /* JADX WARN: Removed duplicated region for block: B:16:0x0244  */
        /* JADX WARN: Removed duplicated region for block: B:25:0x0327  */
        /* JADX WARN: Removed duplicated region for block: B:28:0x0364  */
        /* JADX WARN: Removed duplicated region for block: B:43:0x02b0  */
        @Override // android.view.View
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        protected void onDraw(android.graphics.Canvas r38) {
            /*
                Method dump skipped, instructions count: 1251
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: ru.stalker.anomaly.SocialViews.ContractCard.onDraw(android.graphics.Canvas):void");
        }
    }

    static final class Pips extends View {
        int days;
        private final Paint p;
        int total;

        Pips(Context context) {
            super(context);
            this.total = 7;
            this.p = new Paint(1);
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            Context context = getContext();
            float height = getHeight();
            float px = SocialViews.px(context, 5.0f);
            float width = getWidth();
            float min = Math.min(height, (width - ((r6 - 1) * px)) / this.total);
            int i = this.days;
            int i2 = 0;
            int i3 = i <= 0 ? 0 : ((i - 1) % this.total) + 1;
            while (i2 < this.total) {
                float f = min / 2.0f;
                float f2 = (i2 * (min + px)) + f;
                float f3 = height / 2.0f;
                if (i2 < i3) {
                    float f4 = 0.15f * min;
                    this.p.setShader(new RadialGradient(f2 - f4, f3 - f4, 0.7f * min, -346497, -5153511, Shader.TileMode.CLAMP));
                    canvas.drawCircle(f2, f3, f, this.p);
                    this.p.setShader(null);
                } else {
                    this.p.setColor(-16053752);
                    canvas.drawCircle(f2, f3, f, this.p);
                }
                this.p.setStyle(Paint.Style.STROKE);
                this.p.setStrokeWidth(SocialViews.px(context, 1.0f));
                this.p.setColor(i2 < i3 ? -855913564 : 1441302844);
                canvas.drawCircle(f2, f3, f - SocialViews.px(context, 0.5f), this.p);
                this.p.setStyle(Paint.Style.FILL);
                i2++;
            }
        }
    }

    static final class FactionCard extends View {
        private final RectF dst;
        final String faction;
        final long n;
        final String name;
        private final Paint p;
        private final RectF r;
        private final TextPaint tp;

        FactionCard(Context context, String str, String str2, long j) {
            super(context);
            this.p = new Paint(3);
            this.tp = new TextPaint(1);
            this.r = new RectF();
            this.dst = new RectF();
            this.faction = str;
            this.name = str2;
            this.n = j;
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float f;
            Context context = getContext();
            float width = getWidth();
            float height = getHeight();
            float min = Math.min(width, height - SocialViews.px(context, 16.0f));
            this.r.set((width - min) / 2.0f, 0.0f, (width + min) / 2.0f, min);
            this.p.setShader(new LinearGradient(0.0f, this.r.top, 0.0f, this.r.bottom, -14015972, -15594476, Shader.TileMode.CLAMP));
            canvas.drawRoundRect(this.r, SocialViews.px(context, 5.0f), SocialViews.px(context, 5.0f), this.p);
            this.p.setShader(null);
            Bitmap killedFaction = SocialArt.killedFaction(context, this.faction);
            if (killedFaction != null) {
                float f2 = 0.1f * min;
                float f3 = min - (f2 * 2.0f);
                float min2 = Math.min(f3 / killedFaction.getWidth(), f3 / killedFaction.getHeight());
                float height2 = killedFaction.getHeight() * min2;
                f = 2.0f;
                float width2 = (killedFaction.getWidth() * min2) / 2.0f;
                float f4 = (f3 - height2) / 2.0f;
                float f5 = 0.04f * min;
                this.dst.set(this.r.centerX() - width2, ((this.r.top + f2) + f4) - f5, this.r.centerX() + width2, (((this.r.top + f2) + f4) - f5) + height2);
                this.p.setColor(-1);
                canvas.drawBitmap(killedFaction, (Rect) null, this.dst, this.p);
            } else {
                f = 2.0f;
            }
            this.p.setShader(new LinearGradient(0.0f, this.r.top + (min * 0.6f), 0.0f, this.r.bottom, 0, -872415232, Shader.TileMode.CLAMP));
            canvas.drawRoundRect(this.r, SocialViews.px(context, 5.0f), SocialViews.px(context, 5.0f), this.p);
            this.p.setShader(null);
            this.p.setStyle(Paint.Style.STROKE);
            this.p.setStrokeWidth(SocialViews.px(context, 1.0f));
            this.p.setColor(1441302844);
            canvas.drawRoundRect(this.r, SocialViews.px(context, 5.0f), SocialViews.px(context, 5.0f), this.p);
            this.p.setStyle(Paint.Style.FILL);
            this.tp.setTypeface(SocialArt.COND);
            this.tp.setTextAlign(Paint.Align.CENTER);
            this.tp.setTextSize(SocialViews.px(context, 18.0f));
            this.tp.setColor(-346497);
            this.tp.setShadowLayer(SocialViews.px(context, 4.0f), 0.0f, 0.0f, -16777216);
            canvas.drawText(Lang.t("×" + ShopPage.fmt(this.n)), this.r.centerX(), this.r.bottom - SocialViews.px(context, 7.0f), this.tp);
            this.tp.clearShadowLayer();
            this.tp.setTextSize(SocialViews.px(context, 10.5f));
            this.tp.setColor(-1846292);
            canvas.drawText(Lang.t(TextUtils.ellipsize(this.name, this.tp, width, TextUtils.TruncateAt.END).toString()), width / f, height - SocialViews.px(context, f), this.tp);
            this.tp.setTextAlign(Paint.Align.LEFT);
        }
    }

    static final class Podium extends View {
        boolean clans;
        private final RectF[] hits;
        private final Paint p;
        private final Path path;
        private final RectF r;
        Tap tap;
        final JSONObject[] top;
        private final TextPaint tp;
        final String[] values;

        interface Tap {
            void on(int i);
        }

        Podium(Context context) {
            super(context);
            this.top = new JSONObject[3];
            this.values = new String[3];
            this.p = new Paint(3);
            this.tp = new TextPaint(1);
            this.r = new RectF();
            this.hits = new RectF[]{new RectF(), new RectF(), new RectF()};
            this.path = new Path();
            setClickable(true);
        }

        @Override // android.view.View
        public boolean onTouchEvent(MotionEvent motionEvent) {
            if (motionEvent.getAction() == 1 && this.tap != null) {
                for (int i = 0; i < 3; i++) {
                    if (this.top[i] != null && this.hits[i].contains(motionEvent.getX(), motionEvent.getY())) {
                        this.tap.on(i);
                    }
                }
            }
            super.onTouchEvent(motionEvent);
            return true;
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float f;
            float[] fArr;
            float[] fArr2;
            int i;
            float f2;
            float f3;
            char c;
            int i2;
            float f4;
            char c2;
            Object obj;
            float f5;
            String optString;
            char c3 = 65535;
            this.p.setColor(-1);
            Object obj2 = null;
            this.p.setShader(null);
            this.p.setColorFilter(null);
            this.p.setMaskFilter(null);
            Context context = getContext();
            float width = getWidth();
            float height = getHeight();
            Bitmap res = SocialArt.res(context, "sc_podium");
            float min = Math.min(0.8f * width, 1.75f * height);
            float f6 = 0.5f;
            float height2 = res == null ? height * 0.5f : (res.getHeight() * min) / res.getWidth();
            float f7 = 2.0f;
            float f8 = height - height2;
            this.r.set((width - min) / 2.0f, f8, (width + min) / 2.0f, height);
            this.p.setColor(-1);
            if (res != null) {
                canvas.drawBitmap(res, (Rect) null, this.r, this.p);
            }
            int i3 = 3;
            float[] fArr3 = {0.5f, 0.175f, 0.825f};
            float[] fArr4 = {0.03f, 0.2f, 0.34f};
            float[][] fArr5 = {new float[]{0.375f, 0.19f, 0.625f, 0.55f}, new float[]{0.06f, 0.395f, 0.285f, 0.705f}, new float[]{0.715f, 0.54f, 0.94f, 0.79f}};
            int[] iArr = {-11654, -2564896, -3110320};
            float phase = SocialViews.phase();
            int i4 = 0;
            while (i4 < i3) {
                if (this.top[i4] == null) {
                    i2 = i3;
                    fArr = fArr3;
                    fArr2 = fArr4;
                    i = i4;
                    f5 = f7;
                    c2 = c3;
                    obj = obj2;
                    f2 = min;
                    f = f6;
                    f4 = f8;
                } else {
                    float f9 = this.r.left + (fArr3[i4] * min);
                    float f10 = this.r.top;
                    float f11 = fArr4[i4];
                    float f12 = f10 + (height2 * f11);
                    float min2 = Math.min((f11 * height2) + f8, 0.2f * min) * (i4 == 0 ? 0.86f : 0.74f);
                    float f13 = min2 / f7;
                    float px = (f12 - f13) - SocialViews.px(context, 3.0f);
                    float f14 = 0.15f * min;
                    float f15 = px - f13;
                    f = f6;
                    this.hits[i4].set(f9 - f14, f15, f9 + f14, this.r.bottom);
                    float f16 = min2 * 1.15f;
                    this.p.setShader(new RadialGradient(f9, px, f16, (iArr[i4] & 16777215) | (((int) ((((((float) Math.sin(((phase + (i4 * 0.3f)) * 3.141592653589793d) * 2.0d)) * f) + f) * 48.0f) + 64.0f)) << 24), 0, Shader.TileMode.CLAMP));
                    canvas.drawCircle(f9, px, f16, this.p);
                    this.p.setShader(null);
                    RectF rectF = new RectF(f9 - f13, f15, f9 + f13, px + f13);
                    if (this.clans) {
                        JSONObject jSONObject = this.top[i4];
                        f3 = 1.2f;
                        f4 = f8;
                        i = i4;
                        fArr = fArr3;
                        fArr2 = fArr4;
                        f2 = min;
                        c = 1;
                        i2 = 3;
                        Hex.draw(canvas, context, rectF.left - (0.05f * min2), rectF.top - (0.1f * min2), rectF.width() * 1.1f, rectF.height() * 1.2f, jSONObject.optInt("emblem"), jSONObject.optInt("color"), this.p, new RectF(), this.path);
                        obj = null;
                        c2 = 65535;
                    } else {
                        fArr = fArr3;
                        fArr2 = fArr4;
                        i = i4;
                        f2 = min;
                        f3 = 1.2f;
                        c = 1;
                        i2 = 3;
                        f4 = f8;
                        Paint paint = this.p;
                        int i5 = iArr[i];
                        c2 = 65535;
                        obj = null;
                        paint.setShader(new SweepGradient(f9, px, new int[]{i5, -1, i5, -12965360, i5}, (float[]) null));
                        canvas.drawCircle(f9, px, f13 + SocialViews.px(context, 3.5f), this.p);
                        this.p.setShader(null);
                        this.p.setColor(-1);
                        SocialViews.drawCircleBitmap(canvas, SocialArt.avatar(context, this.top[i].optInt("portrait", 1)), rectF, this.p);
                    }
                    float f17 = 0.17f * min2;
                    float f18 = min2 * 0.36f;
                    float f19 = f9 + f18;
                    float f20 = px + f18;
                    this.p.setColor(-15987960);
                    f5 = 2.0f;
                    canvas.drawCircle(f19, f20, SocialViews.px(context, 2.0f) + f17, this.p);
                    this.p.setColor(iArr[i]);
                    canvas.drawCircle(f19, f20, f17, this.p);
                    this.tp.setTypeface(SocialArt.COND);
                    this.tp.setTextAlign(Paint.Align.CENTER);
                    this.tp.setTextSize(f17 * 1.3f);
                    this.tp.setColor(-15068666);
                    canvas.drawText(String.valueOf(i + 1), f19, f20 - ((this.tp.descent() + this.tp.ascent()) / 2.0f), this.tp);
                    RectF rectF2 = new RectF(this.r.left + (fArr5[i][0] * f2), this.r.top + (fArr5[i][c] * height2), this.r.left + (f2 * fArr5[i][2]), this.r.top + (fArr5[i][i2] * height2));
                    if (this.clans) {
                        optString = "[" + this.top[i].optString("tag") + "] " + this.top[i].optString("name");
                    } else {
                        optString = this.top[i].optString("nick");
                    }
                    this.tp.setTextSize(Math.min(SocialViews.px(context, i == 0 ? 15.0f : 13.0f), rectF2.height() * 0.32f));
                    this.tp.setLetterSpacing(0.04f);
                    String charSequence = TextUtils.ellipsize(optString, this.tp, rectF2.width() * 0.84f, TextUtils.TruncateAt.END).toString();
                    float centerY = rectF2.centerY() - SocialViews.px(context, 2.0f);
                    this.tp.setColor(-2130706433);
                    canvas.drawText(Lang.t(charSequence), rectF2.centerX(), centerY + f3, this.tp);
                    this.tp.setColor(-14805496);
                    canvas.drawText(Lang.t(charSequence), rectF2.centerX(), centerY, this.tp);
                    this.tp.setLetterSpacing(0.0f);
                    this.tp.setTextSize(Math.min(SocialViews.px(context, 11.5f), rectF2.height() * 0.24f));
                    this.tp.setColor(-870443512);
                    String str = this.values[i];
                    if (str == null) {
                        str = "";
                    }
                    canvas.drawText(Lang.t(str), rectF2.centerX(), centerY + (this.tp.getTextSize() * 1.25f), this.tp);
                    this.tp.setTextAlign(Paint.Align.LEFT);
                }
                obj2 = obj;
                c3 = c2;
                f8 = f4;
                fArr4 = fArr2;
                min = f2;
                fArr3 = fArr;
                f6 = f;
                f7 = f5;
                i4 = i + 1;
                i3 = i2;
            }
            if (isShown()) {
                postInvalidateDelayed(60L);
            }
        }
    }

    static final class Grid extends ViewGroup {
        int cellH;
        int fixedCols;
        int gap;
        int minCell;

        Grid(Context context, int i, int i2) {
            super(context);
            this.minCell = Math.round(SocialViews.px(context, i));
            this.cellH = i2;
            this.gap = Math.round(SocialViews.px(context, 7.0f));
        }

        int cols(int i) {
            int i2 = this.fixedCols;
            if (i2 > 0) {
                return i2;
            }
            int i3 = this.gap;
            return Math.max(1, (i + i3) / (this.minCell + i3));
        }

        @Override // android.view.View
        protected void onMeasure(int i, int i2) {
            int size = View.MeasureSpec.getSize(i);
            int cols = cols(size);
            int i3 = (size - (this.gap * (cols - 1))) / cols;
            int childCount = getChildCount();
            int i4 = this.cellH;
            if (i4 <= 0) {
                i4 = i3;
            }
            for (int i5 = 0; i5 < childCount; i5++) {
                getChildAt(i5).measure(View.MeasureSpec.makeMeasureSpec(i3, 1073741824), View.MeasureSpec.makeMeasureSpec(i4, 1073741824));
            }
            int i6 = ((childCount + cols) - 1) / cols;
            setMeasuredDimension(size, i6 != 0 ? (i4 * i6) + ((i6 - 1) * this.gap) : 0);
        }

        @Override // android.view.ViewGroup, android.view.View
        protected void onLayout(boolean z, int i, int i2, int i3, int i4) {
            int i5 = i3 - i;
            int cols = cols(i5);
            int i6 = (i5 - (this.gap * (cols - 1))) / cols;
            int i7 = this.cellH;
            if (i7 <= 0) {
                i7 = i6;
            }
            for (int i8 = 0; i8 < getChildCount(); i8++) {
                int i9 = this.gap;
                int i10 = (i8 % cols) * (i6 + i9);
                int i11 = (i8 / cols) * (i9 + i7);
                getChildAt(i8).layout(i10, i11, i10 + i6, i11 + i7);
            }
        }
    }
}
