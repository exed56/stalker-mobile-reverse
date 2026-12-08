package ru.stalker.anomaly;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.BitmapShader;
import android.graphics.Canvas;
import android.graphics.ColorMatrix;
import android.graphics.ColorMatrixColorFilter;
import android.graphics.LinearGradient;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.RadialGradient;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Shader;
import android.os.SystemClock;
import android.text.TextPaint;
import android.text.TextUtils;
import android.view.MotionEvent;
import android.view.View;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.HashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Random;
import org.json.JSONArray;
import org.json.JSONObject;
import ru.stalker.anomaly.Legends;

/* loaded from: classes.dex */
final class FallenWall extends View {
    private static final int CREAM = -1252408;
    private static final int DIM = -7567236;
    private static final int EMBER = -34258;
    private static final int GOLD = -871885;
    private static final int GOLD_HI = -11414;
    private static final int RED = -1756629;
    private static final int RED_HI = -42428;
    private static final int STONE_HI = -4606810;
    private final Map<Integer, Bitmap> avatars;
    private Bitmap bg;
    private final boolean book;
    private final RectF bookBtn;
    private JSONObject byKind;
    private final List<RectF> candles;
    private final float d;
    private final Legends.Faces faces;
    private Bitmap grain;
    private final Host host;
    private final List<JSONObject> list;
    private final Paint p;
    private final List<RectF> plaques;
    private boolean pressBook;
    private int pressed;
    private final RectF r;
    private final TextPaint tHead;
    private final TextPaint tNick;
    private final TextPaint tSmall;
    private final TextPaint tStamp;
    private int total;

    interface Host {
        void honor(JSONObject jSONObject, Runnable runnable);

        void openBook();

        void openProfile(String str);
    }

    FallenWall(Context context, Host host, boolean z) {
        super(context);
        this.p = new Paint(3);
        TextPaint textPaint = new TextPaint(1);
        this.tHead = textPaint;
        TextPaint textPaint2 = new TextPaint(1);
        this.tNick = textPaint2;
        TextPaint textPaint3 = new TextPaint(1);
        this.tSmall = textPaint3;
        TextPaint textPaint4 = new TextPaint(1);
        this.tStamp = textPaint4;
        this.r = new RectF();
        this.avatars = new HashMap();
        this.list = new ArrayList();
        this.plaques = new ArrayList();
        this.candles = new ArrayList();
        this.bookBtn = new RectF();
        this.pressed = -1;
        this.host = host;
        this.book = z;
        this.d = context.getResources().getDisplayMetrics().density;
        this.faces = new Legends.Faces(context);
        TextPaint[] textPaintArr = {textPaint, textPaint2, textPaint3, textPaint4};
        for (int i = 0; i < 4; i++) {
            textPaintArr[i].setTypeface(SettingsWidgets.COND);
        }
        this.tHead.setLetterSpacing(0.08f);
        this.tStamp.setLetterSpacing(0.12f);
        this.tStamp.setTextAlign(Paint.Align.CENTER);
        try {
            this.bg = BitmapFactory.decodeResource(getResources(), ru.stalker.soc.R.drawable.anomaly__fallen_bg);
        } catch (Throwable unused) {
        }
        this.grain = makeGrain();
    }

    private float dp(float f) {
        return f * this.d;
    }

    private static Bitmap makeGrain() {
        Bitmap createBitmap = Bitmap.createBitmap(128, 128, Bitmap.Config.ARGB_8888);
        Random random = new Random(1132L);
        for (int i = 0; i < 128; i++) {
            for (int i2 = 0; i2 < 128; i2++) {
                int nextInt = random.nextInt(14);
                int i3 = nextInt + 26;
                if (random.nextInt(60) == 0) {
                    i3 = nextInt + 56;
                }
                createBitmap.setPixel(i2, i, (i3 << 16) | (-16777216) | (i3 << 8) | (i3 + 2));
            }
        }
        return createBitmap;
    }

    void setData(JSONArray jSONArray, JSONObject jSONObject) {
        this.list.clear();
        for (int i = 0; jSONArray != null && i < jSONArray.length(); i++) {
            if (jSONArray.optJSONObject(i) != null) {
                this.list.add(jSONArray.optJSONObject(i));
            }
        }
        int size = this.list.size();
        if (jSONObject != null) {
            size = jSONObject.optInt("total", size);
        }
        this.total = size;
        this.byKind = jSONObject != null ? jSONObject.optJSONObject("byKind") : null;
        requestLayout();
        invalidate();
    }

    private int cols(float f) {
        if (f > dp(900.0f)) {
            return 3;
        }
        return f > dp(560.0f) ? 2 : 1;
    }

    private float plaqueH() {
        return dp(124.0f);
    }

    private float headH() {
        return dp(this.book ? 70.0f : 120.0f);
    }

    @Override // android.view.View
    protected void onMeasure(int i, int i2) {
        setMeasuredDimension(View.MeasureSpec.getSize(i), Math.max((int) (headH() + (((int) Math.ceil(Math.max(1, this.list.size()) / cols(r5))) * (plaqueH() + dp(12.0f))) + dp(this.book ? 24.0f : 92.0f)), View.MeasureSpec.getSize(i2)));
    }

    private static String when(long j) {
        Calendar calendar = Calendar.getInstance();
        Calendar calendar2 = Calendar.getInstance();
        calendar.setTimeInMillis(j);
        String format = String.format(Locale.ROOT, "%d:%02d", Integer.valueOf(calendar.get(11)), Integer.valueOf(calendar.get(12)));
        if (calendar.get(6) == calendar2.get(6) && calendar.get(1) == calendar2.get(1)) {
            return "сегодня, " + format;
        }
        calendar2.add(6, -1);
        if (calendar.get(6) != calendar2.get(6)) {
            return String.format(Locale.ROOT, "%02d.%02d, %s", Integer.valueOf(calendar.get(5)), Integer.valueOf(calendar.get(2) + 1), format);
        }
        return "вчера, " + format;
    }

    private Bitmap avatar(int i) {
        Bitmap bitmap;
        if (!this.avatars.containsKey(Integer.valueOf(i))) {
            try {
                bitmap = SocialArt.avatar(getContext(), i);
            } catch (Throwable unused) {
                bitmap = null;
            }
            this.avatars.put(Integer.valueOf(i), bitmap);
        }
        return this.avatars.get(Integer.valueOf(i));
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        float f;
        long j;
        int i;
        int i2;
        long j2;
        long uptimeMillis = SystemClock.uptimeMillis();
        int width = getWidth();
        int height = getHeight();
        this.p.setShader(null);
        this.p.setColor(-16119544);
        float f2 = width;
        float f3 = height;
        Canvas canvas2 = canvas;
        canvas2.drawRect(0.0f, 0.0f, f2, f3, this.p);
        if (this.bg != null) {
            float max = Math.max(f2 / r2.getWidth(), Math.min(f3, dp(700.0f)) / this.bg.getHeight());
            this.r.set(0.0f, 0.0f, this.bg.getWidth() * max, this.bg.getHeight() * max);
            RectF rectF = this.r;
            rectF.offset((f2 - rectF.width()) / 2.0f, 0.0f);
            this.p.setAlpha(150);
            canvas2.drawBitmap(this.bg, (Rect) null, this.r, this.p);
            this.p.setAlpha(255);
        }
        this.p.setShader(new LinearGradient(0.0f, 0.0f, 0.0f, f3, new int[]{-1728053248, -871757560, -234223352}, new float[]{0.0f, 0.35f, 1.0f}, Shader.TileMode.CLAMP));
        canvas2.drawRect(0.0f, 0.0f, f2, f3, this.p);
        this.p.setShader(null);
        float dp = dp(16.0f);
        this.tHead.setTextSize(dp(this.book ? 22.0f : 26.0f));
        this.tHead.setColor(CREAM);
        this.tHead.setShadowLayer(dp(6.0f), 0.0f, dp(2.0f), -16777216);
        canvas2.drawText(this.book ? "КНИГА ПАВШИХ" : "СТЕНА ПАВШИХ", dp, dp(26.0f) + dp, this.tHead);
        this.tHead.clearShadowLayer();
        this.tSmall.setTextSize(dp(11.5f));
        this.tSmall.setColor(DIM);
        canvas2.drawText(this.book ? "Все, кого забрали легенды, — помним каждого" : "Павшие от легенд за сутки. В 18:00 по Москве их память уходит в «Книгу павших»", dp, dp(46.0f) + dp, this.tSmall);
        char c = 0;
        if (this.book) {
            f = 2.0f;
            j = uptimeMillis;
            i = DIM;
        } else {
            float dp2 = dp(60.0f) + dp;
            this.r.set(dp, dp2, Math.min(f2 - dp, dp(520.0f) + dp), dp(44.0f) + dp2);
            this.p.setColor(-871231732);
            canvas2.drawRoundRect(this.r, dp(10.0f), dp(10.0f), this.p);
            this.p.setStyle(Paint.Style.STROKE);
            this.p.setStrokeWidth(dp(1.0f));
            this.p.setColor(1441083947);
            canvas2.drawRoundRect(this.r, dp(10.0f), dp(10.0f), this.p);
            this.p.setStyle(Paint.Style.FILL);
            this.tNick.setTextSize(dp(15.0f));
            this.tNick.setColor(CREAM);
            String str = this.total == 0 ? "За сутки легенды никого не забрали" : "За сутки легенды забрали ";
            float dp3 = this.r.left + dp(14.0f);
            float centerY = this.r.centerY() + dp(5.0f);
            canvas2.drawText(str, dp3, centerY, this.tNick);
            float measureText = dp3 + this.tNick.measureText(str);
            if (this.total > 0) {
                this.tNick.setColor(RED_HI);
                String valueOf = String.valueOf(this.total);
                this.tNick.setTextSize(dp(20.0f));
                canvas2.drawText(valueOf, measureText, dp(1.0f) + centerY, this.tNick);
                float measureText2 = measureText + this.tNick.measureText(valueOf) + dp(5.0f);
                this.tNick.setTextSize(dp(15.0f));
                this.tNick.setColor(CREAM);
                String plural = SocialViews.plural(this.total, "сталкера", "сталкеров", "сталкеров");
                canvas2.drawText(plural, measureText2, centerY, this.tNick);
                String[] strArr = {"bloodsucker", "controller", "burer", "pseudogiant"};
                float measureText3 = measureText2 + this.tNick.measureText(plural) + dp(14.0f);
                int i3 = 0;
                while (i3 < 4) {
                    String str2 = strArr[i3];
                    JSONObject jSONObject = this.byKind;
                    int optInt = jSONObject != null ? jSONObject.optInt(str2) : 0;
                    if (optInt <= 0 || measureText3 + dp(48.0f) > this.r.right) {
                        i2 = i3;
                        j2 = uptimeMillis;
                    } else {
                        i2 = i3;
                        j2 = uptimeMillis;
                        this.faces.draw(canvas, this.p, str2, measureText3 + dp(11.0f), this.r.centerY(), dp(11.0f), 255, null);
                        canvas2 = canvas;
                        this.tSmall.setColor(STONE_HI);
                        canvas2.drawText("×" + optInt, measureText3 + dp(25.0f), centerY, this.tSmall);
                        measureText3 += dp(52.0f);
                    }
                    i3 = i2 + 1;
                    uptimeMillis = j2;
                    c = 0;
                }
            }
            j = uptimeMillis;
            i = DIM;
            f = 2.0f;
        }
        this.plaques.clear();
        this.candles.clear();
        int cols = cols(f2);
        float dp4 = dp(12.0f);
        float f4 = ((f2 - (dp * f)) - ((cols - 1) * dp4)) / cols;
        float plaqueH = plaqueH();
        float headH = headH() + dp(6.0f);
        if (this.list.isEmpty()) {
            this.tSmall.setTextSize(dp(13.0f));
            this.tSmall.setColor(i);
            canvas2.drawText(this.book ? "Книга пока пуста" : "Стена пуста — сегодня Зона никого не забрала. Пока", dp, headH + dp(30.0f), this.tSmall);
        }
        for (int i4 = 0; i4 < this.list.size(); i4++) {
            JSONObject jSONObject2 = this.list.get(i4);
            float f5 = ((i4 % cols) * (f4 + dp4)) + dp;
            float f6 = headH + ((i4 / cols) * (plaqueH + dp4));
            RectF rectF2 = new RectF(f5, f6, f5 + f4, f6 + plaqueH);
            this.plaques.add(rectF2);
            canvas2 = canvas;
            drawPlaque(canvas2, jSONObject2, rectF2, i4, j);
        }
        this.bookBtn.setEmpty();
        if (!this.book) {
            float ceil = headH + (((int) Math.ceil(Math.max(1, this.list.size()) / r9)) * (plaqueH + dp4)) + dp(10.0f);
            float f7 = f2 / f;
            this.bookBtn.set(f7 - dp(130.0f), ceil, f7 + dp(130.0f), dp(48.0f) + ceil);
            this.p.setColor(this.pressBook ? -13754090 : -14804976);
            canvas2.drawRoundRect(this.bookBtn, dp(10.0f), dp(10.0f), this.p);
            this.p.setStyle(Paint.Style.STROKE);
            this.p.setStrokeWidth(dp(1.2f));
            this.p.setColor(GOLD);
            canvas2.drawRoundRect(this.bookBtn, dp(10.0f), dp(10.0f), this.p);
            this.p.setStyle(Paint.Style.FILL);
            this.tStamp.setTextSize(dp(15.0f));
            this.tStamp.setColor(GOLD_HI);
            canvas2.drawText("КНИГА ПАВШИХ", this.bookBtn.centerX(), this.bookBtn.centerY() + dp(5.0f), this.tStamp);
        }
        postInvalidateDelayed(50L);
    }

    private void drawPlaque(Canvas canvas, JSONObject jSONObject, RectF rectF, int i, long j) {
        float f;
        int i2;
        float dp = dp(6.0f);
        int optInt = jSONObject.optInt("left");
        boolean z = !this.book && optInt > 0 && optInt < 3600;
        this.p.setColor(-1442840576);
        this.r.set(rectF.left + dp(2.0f), rectF.top + dp(4.0f), rectF.right + dp(2.0f), rectF.bottom + dp(5.0f));
        canvas.drawRoundRect(this.r, dp, dp, this.p);
        BitmapShader bitmapShader = new BitmapShader(this.grain, Shader.TileMode.REPEAT, Shader.TileMode.REPEAT);
        Matrix matrix = new Matrix();
        float f2 = this.d;
        matrix.setScale(f2 * 0.9f, f2 * 0.9f);
        float f3 = i;
        matrix.postTranslate(37.0f * f3, f3 * 53.0f);
        bitmapShader.setLocalMatrix(matrix);
        this.p.setShader(bitmapShader);
        canvas.drawRoundRect(rectF, dp, dp, this.p);
        this.p.setShader(new LinearGradient(0.0f, rectF.top, 0.0f, rectF.bottom, 822083583, 1342177280, Shader.TileMode.CLAMP));
        canvas.drawRoundRect(rectF, dp, dp, this.p);
        this.p.setShader(null);
        this.p.setStyle(Paint.Style.STROKE);
        this.p.setStrokeWidth(dp(1.4f));
        this.r.set(rectF.left + dp(5.0f), rectF.top + dp(5.0f), rectF.right - dp(5.0f), rectF.bottom - dp(5.0f));
        this.p.setColor(872415231);
        canvas.drawRoundRect(this.r, dp(3.0f), dp(3.0f), this.p);
        this.r.offset(dp(1.0f), dp(1.0f));
        this.p.setColor(1711276032);
        canvas.drawRoundRect(this.r, dp(3.0f), dp(3.0f), this.p);
        this.p.setStyle(Paint.Style.FILL);
        if (this.pressed == i) {
            this.p.setColor(419430399);
            canvas.drawRoundRect(rectF, dp, dp, this.p);
        }
        if (z) {
            float f4 = 1.0f - (optInt / 3600.0f);
            f = 1.0f;
            this.p.setShader(new LinearGradient(0.0f, rectF.bottom, 0.0f, rectF.top, SettingsWidgets.alpha(EMBER, ((((float) Math.sin((j / 160.0d) + i)) * 0.4f) + 0.6f) * 0.45f * f4), 0, Shader.TileMode.CLAMP));
            canvas.drawRoundRect(rectF, dp, dp, this.p);
            this.p.setShader(null);
            Random random = new Random(i * 7919);
            for (int i3 = 0; i3 < 14; i3++) {
                float nextFloat = (((j / 1000.0f) * ((random.nextFloat() * 0.3f) + 0.2f)) + random.nextFloat()) % 1.0f;
                float nextFloat2 = rectF.left + (random.nextFloat() * rectF.width());
                float height = rectF.bottom - ((rectF.height() * nextFloat) * 0.9f);
                float f5 = 1.0f - nextFloat;
                this.p.setColor(SettingsWidgets.alpha(EMBER, f5 * f4));
                canvas.drawCircle(nextFloat2, height, (dp(1.4f) * f5) + dp(0.4f), this.p);
            }
        } else {
            f = 1.0f;
        }
        float min = Math.min(dp(38.0f), rectF.height() * 0.34f);
        float dp2 = rectF.left + dp(14.0f) + min;
        float height2 = rectF.top + (rectF.height() / 2.0f);
        this.p.setColor(-16316922);
        canvas.drawCircle(dp2, height2, dp(3.0f) + min, this.p);
        Bitmap avatar = avatar(jSONObject.optInt("portrait", 1));
        if (avatar != null) {
            BitmapShader bitmapShader2 = new BitmapShader(avatar, Shader.TileMode.CLAMP, Shader.TileMode.CLAMP);
            Matrix matrix2 = new Matrix();
            i2 = optInt;
            float min2 = (min * 2.0f) / Math.min(avatar.getWidth(), avatar.getHeight());
            matrix2.setScale(min2, min2);
            matrix2.postTranslate(dp2 - ((avatar.getWidth() * min2) / 2.0f), height2 - ((avatar.getHeight() * min2) / 2.0f));
            bitmapShader2.setLocalMatrix(matrix2);
            this.p.setShader(bitmapShader2);
            this.p.setColorFilter(new ColorMatrixColorFilter(new ColorMatrix(new float[]{0.33f, 0.5f, 0.17f, 0.0f, 8.0f, 0.33f, 0.5f, 0.17f, 0.0f, 6.0f, 0.3f, 0.45f, 0.15f, 0.0f, 4.0f, 0.0f, 0.0f, 0.0f, 1.0f, 0.0f})));
            canvas.drawCircle(dp2, height2, min, this.p);
            this.p.setColorFilter(null);
            this.p.setShader(null);
        } else {
            i2 = optInt;
        }
        this.p.setStyle(Paint.Style.STROKE);
        this.p.setStrokeWidth(dp(1.6f));
        this.p.setColor(1442840575);
        canvas.drawCircle(dp2, height2, dp(1.5f) + min, this.p);
        this.p.setStyle(Paint.Style.FILL);
        float dp3 = dp2 + min + dp(14.0f);
        float dp4 = (rectF.right - dp(12.0f)) - dp3;
        this.tNick.setTextSize(dp(18.0f));
        String charSequence = TextUtils.ellipsize(jSONObject.optString("nick", "Сталкер"), this.tNick, dp4 - dp(30.0f), TextUtils.TruncateAt.END).toString();
        this.tNick.setColor(-872415232);
        canvas.drawText(charSequence, dp(f) + dp3, rectF.top + dp(31.0f), this.tNick);
        this.tNick.setColor(-1646384);
        canvas.drawText(charSequence, dp3, rectF.top + dp(30.0f), this.tNick);
        this.tSmall.setTextSize(dp(11.0f));
        this.tSmall.setColor(STONE_HI);
        String optString = jSONObject.optString("levelName", "");
        if ("null".equals(optString)) {
            optString = "";
        }
        canvas.drawText(TextUtils.ellipsize((optString.isEmpty() ? "" : optString + " · ") + when(jSONObject.optLong("at")), this.tSmall, dp4, TextUtils.TruncateAt.END).toString(), dp3, rectF.top + dp(50.0f), this.tSmall);
        this.faces.draw(canvas, this.p, jSONObject.optString("kind"), dp3 + dp(10.0f), dp(72.0f) + rectF.top, dp(10.0f), 255, null);
        this.p.setStyle(Paint.Style.STROKE);
        this.p.setStrokeWidth(dp(1.0f));
        this.p.setColor(RED);
        canvas.drawCircle(dp(10.0f) + dp3, rectF.top + dp(72.0f), dp(10.0f), this.p);
        this.p.setStyle(Paint.Style.FILL);
        this.tSmall.setColor(-30088);
        String optString2 = jSONObject.optString("legend", "легенда");
        canvas.drawText(Character.toUpperCase(optString2.charAt(0)) + optString2.substring(1), dp(26.0f) + dp3, rectF.top + dp(76.0f), this.tSmall);
        this.tSmall.setColor(DIM);
        String str = "Почтили: " + jSONObject.optInt("honors");
        if (z) {
            str = str + "  ·  уходит в Книгу через " + Math.max(1, i2 / 60) + " мин";
        }
        canvas.drawText(TextUtils.ellipsize(str, this.tSmall, dp4, TextUtils.TruncateAt.END).toString(), dp3, rectF.bottom - dp(14.0f), this.tSmall);
        RectF rectF2 = new RectF(rectF.right - dp(40.0f), rectF.bottom - dp(46.0f), rectF.right - dp(10.0f), rectF.bottom - dp(10.0f));
        this.candles.add(rectF2);
        boolean optBoolean = jSONObject.optBoolean("honored");
        this.p.setColor(-1450042);
        this.r.set(rectF2.centerX() - dp(4.0f), rectF2.top + dp(12.0f), rectF2.centerX() + dp(4.0f), rectF2.bottom - dp(2.0f));
        canvas.drawRoundRect(this.r, dp(2.0f), dp(2.0f), this.p);
        if (optBoolean || this.book) {
            float sin = (((float) Math.sin((j / 70.0d) + (i * 3))) * 0.2f) + 0.8f;
            this.p.setShader(new RadialGradient(rectF2.centerX(), rectF2.top + dp(8.0f), dp(16.0f), SettingsWidgets.alpha(GOLD_HI, 0.5f * sin), 0, Shader.TileMode.CLAMP));
            canvas.drawCircle(rectF2.centerX(), rectF2.top + dp(8.0f), dp(16.0f), this.p);
            this.p.setShader(null);
            this.p.setColor(SettingsWidgets.alpha(GOLD_HI, sin));
            this.r.set(rectF2.centerX() - dp(3.0f), rectF2.top + dp(2.0f), rectF2.centerX() + dp(3.0f), rectF2.top + dp(12.0f));
            canvas.drawOval(this.r, this.p);
        } else {
            this.p.setColor(-12963800);
            canvas.drawRect(rectF2.centerX() - dp(0.6f), rectF2.top + dp(7.0f), dp(0.6f) + rectF2.centerX(), rectF2.top + dp(12.0f), this.p);
        }
        String optString3 = jSONObject.optString("avenger", "");
        if (optString3.isEmpty() || "null".equals(optString3)) {
            return;
        }
        canvas.save();
        float dp5 = rectF.right - dp(58.0f);
        float dp6 = rectF.top + dp(26.0f);
        canvas.rotate(-10.0f, dp5, dp6);
        this.tStamp.setTextSize(dp(12.0f));
        float measureText = (this.tStamp.measureText("ОТОМЩЁН") + dp(14.0f)) / 2.0f;
        this.r.set(dp5 - measureText, dp6 - dp(13.0f), measureText + dp5, dp(6.0f) + dp6);
        this.p.setStyle(Paint.Style.STROKE);
        this.p.setStrokeWidth(dp(1.8f));
        this.p.setColor(SettingsWidgets.alpha(GOLD, 0.9f));
        canvas.drawRoundRect(this.r, dp(3.0f), dp(3.0f), this.p);
        this.p.setStyle(Paint.Style.FILL);
        this.tStamp.setColor(GOLD_HI);
        canvas.drawText("ОТОМЩЁН", dp5, dp6, this.tStamp);
        canvas.restore();
    }

    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        float x = motionEvent.getX();
        float y = motionEvent.getY();
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 0) {
            this.pressed = -1;
            this.pressBook = this.bookBtn.contains(x, y);
            for (int i = 0; i < this.plaques.size(); i++) {
                if (this.plaques.get(i).contains(x, y)) {
                    this.pressed = i;
                }
            }
            invalidate();
            return this.pressed >= 0 || this.pressBook;
        }
        if (actionMasked != 1) {
            if (actionMasked != 3) {
                return true;
            }
            this.pressed = -1;
            this.pressBook = false;
            invalidate();
            return true;
        }
        if (this.pressBook && this.bookBtn.contains(x, y)) {
            performHapticFeedback(1);
            this.host.openBook();
        } else {
            int i2 = this.pressed;
            if (i2 >= 0 && i2 < this.list.size() && this.plaques.get(this.pressed).contains(x, y)) {
                JSONObject jSONObject = this.list.get(this.pressed);
                performHapticFeedback(1);
                RectF rectF = this.candles.get(this.pressed);
                RectF rectF2 = new RectF(rectF.left - dp(10.0f), rectF.top - dp(10.0f), rectF.right + dp(6.0f), rectF.bottom + dp(6.0f));
                if (!this.book && rectF2.contains(x, y) && !jSONObject.optBoolean("honored")) {
                    this.host.honor(jSONObject, new Runnable() { // from class: ru.stalker.anomaly.FallenWall$$ExternalSyntheticLambda0
                        @Override // java.lang.Runnable
                        public final void run() {
                            FallenWall.this.invalidate();
                        }
                    });
                } else if (!jSONObject.optString("profile").isEmpty() && !"null".equals(jSONObject.optString("profile"))) {
                    this.host.openProfile(jSONObject.optString("profile"));
                }
            }
        }
        this.pressed = -1;
        this.pressBook = false;
        invalidate();
        return true;
    }
}
