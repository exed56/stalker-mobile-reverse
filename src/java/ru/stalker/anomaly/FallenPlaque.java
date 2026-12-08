package ru.stalker.anomaly;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.BitmapShader;
import android.graphics.Canvas;
import android.graphics.ColorMatrix;
import android.graphics.ColorMatrixColorFilter;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.RadialGradient;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Shader;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.text.TextPaint;
import android.text.TextUtils;
import android.view.MotionEvent;
import android.view.View;
import java.io.File;
import java.io.FileOutputStream;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.util.Calendar;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;
import ru.stalker.anomaly.Legends;
import ru.stalker.anomaly.ShopApi;

/* loaded from: classes.dex */
final class FallenPlaque extends View {
    private static final int CREAM = -1252408;
    private static final int DIM = -6646140;
    private static final int GOLD = -871885;
    private static final int GOLD_HI = -11414;
    private static final int RED = -1756629;
    private static final int RED_HI = -42428;
    private static final int RED_LO = -7464170;
    private static final float SHOW_M = 15.0f;
    private static final float SOCK_B = 0.758f;
    private static final float SOCK_L = 0.063f;
    private static final float SOCK_R = 0.2215f;
    private static final float SOCK_T = 0.233f;
    private static final int STEEL = -12961748;
    private static final int TEXT = -1514280;
    private static final float TXT_B = 0.85f;
    private static final float TXT_L = 0.262f;
    private static final float TXT_R = 0.945f;
    private static final float TXT_T = 0.205f;
    private float appear;
    private final Map<String, Bitmap> avatars;
    private final RectF btn;
    private boolean busy;
    private final Map<String, JSONObject> byId;
    private final RectF card;
    private final RectF close;
    private final float d;
    private final Set<String> dismissed;
    private final Legends.Faces faces;
    private final Gate gate;
    private final Handler h;
    private long honoredAt;
    private final ExecutorService io;
    private long lastFetch;
    private int nearDist;
    private String nearId;
    private final Paint p;
    private Bitmap plate;
    private Bitmap plateBtn;
    private boolean pressBtn;
    private final RectF r;
    private final File shopDir;
    private long shownAt;
    private boolean started;
    private final TextPaint tBtn;
    private final TextPaint tSmall;
    private final TextPaint tStamp;
    private final TextPaint tTitle;
    private final Runnable tick;

    interface Gate {
        boolean open();
    }

    FallenPlaque(Context context, Gate gate, File file) {
        super(context);
        this.h = new Handler(Looper.getMainLooper());
        this.io = Executors.newSingleThreadExecutor();
        this.p = new Paint(3);
        TextPaint textPaint = new TextPaint(1);
        this.tTitle = textPaint;
        TextPaint textPaint2 = new TextPaint(1);
        this.tSmall = textPaint2;
        TextPaint textPaint3 = new TextPaint(1);
        this.tBtn = textPaint3;
        TextPaint textPaint4 = new TextPaint(1);
        this.tStamp = textPaint4;
        this.r = new RectF();
        this.card = new RectF();
        this.btn = new RectF();
        this.byId = new HashMap();
        this.avatars = new HashMap();
        this.nearId = "";
        this.nearDist = 99;
        this.lastFetch = -1000000L;
        this.dismissed = new HashSet();
        this.close = new RectF();
        this.tick = new Runnable() { // from class: ru.stalker.anomaly.FallenPlaque.1
            @Override // java.lang.Runnable
            public void run() {
                if (FallenPlaque.this.started) {
                    long uptimeMillis = SystemClock.uptimeMillis();
                    if (uptimeMillis - FallenPlaque.this.lastFetch > 60000) {
                        FallenPlaque.this.lastFetch = uptimeMillis;
                        FallenPlaque.this.fetch();
                    }
                    FallenPlaque.this.readNear();
                    if (FallenPlaque.this.appear >= 1.0f && FallenPlaque.this.shownAt > 0 && !FallenPlaque.this.nearId.isEmpty() && (uptimeMillis - FallenPlaque.this.shownAt > 12000 || (FallenPlaque.this.honoredAt > 0 && uptimeMillis - FallenPlaque.this.honoredAt > 3000))) {
                        FallenPlaque.this.dismissed.add(FallenPlaque.this.nearId);
                    }
                    boolean z = FallenPlaque.this.gate.open() && ((float) FallenPlaque.this.nearDist) <= FallenPlaque.SHOW_M && FallenPlaque.this.byId.containsKey(FallenPlaque.this.nearId) && !FallenPlaque.this.dismissed.contains(FallenPlaque.this.nearId) && SocialApi.plaquesOn(FallenPlaque.this.getContext());
                    float f = z ? 1.0f : 0.0f;
                    if (Math.abs(FallenPlaque.this.appear - f) > 0.001f) {
                        if (z && FallenPlaque.this.appear == 0.0f) {
                            FallenPlaque.this.shownAt = uptimeMillis;
                            FallenPlaque.this.honoredAt = 0L;
                        }
                        FallenPlaque.this.appear += (f - FallenPlaque.this.appear) * 0.18f;
                        if (Math.abs(FallenPlaque.this.appear - f) < 0.02f) {
                            FallenPlaque.this.appear = f;
                        }
                        FallenPlaque.this.invalidate();
                    } else if (z) {
                        FallenPlaque.this.invalidate();
                    }
                    FallenPlaque.this.h.postDelayed(this, (z || FallenPlaque.this.appear > 0.0f) ? 33L : 400L);
                }
            }
        };
        this.gate = gate;
        this.shopDir = file;
        this.d = context.getResources().getDisplayMetrics().density * SocialApi.plaqueScale(context);
        this.faces = new Legends.Faces(context);
        textPaint.setTypeface(SettingsWidgets.COND);
        textPaint.setColor(CREAM);
        textPaint2.setTypeface(SettingsWidgets.COND);
        textPaint2.setColor(DIM);
        textPaint2.setLetterSpacing(0.04f);
        textPaint3.setTypeface(SettingsWidgets.COND);
        textPaint3.setLetterSpacing(0.08f);
        textPaint3.setTextAlign(Paint.Align.CENTER);
        textPaint4.setTypeface(SettingsWidgets.COND);
        textPaint4.setLetterSpacing(0.12f);
        textPaint4.setTextAlign(Paint.Align.CENTER);
    }

    private float dp(float f) {
        return f * this.d;
    }

    void start() {
        if (this.started || this.shopDir == null) {
            return;
        }
        this.started = true;
        this.h.post(this.tick);
    }

    void stop() {
        this.started = false;
        this.h.removeCallbacksAndMessages(null);
        this.io.shutdownNow();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void fetch() {
        this.io.execute(new Runnable() { // from class: ru.stalker.anomaly.FallenPlaque$$ExternalSyntheticLambda2
            @Override // java.lang.Runnable
            public final void run() {
                FallenPlaque.this.m167lambda$fetch$1$rustalkeranomalyFallenPlaque();
            }
        });
    }

    /* renamed from: lambda$fetch$1$ru-stalker-anomaly-FallenPlaque, reason: not valid java name */
    /* synthetic */ void m167lambda$fetch$1$rustalkeranomalyFallenPlaque() {
        try {
            ShopApi.Reply reply = SocialApi.get("fallen?g=anomaly&me=" + SocialApi.id(getContext()));
            JSONArray optJSONArray = (reply == null || !reply.ok()) ? null : reply.body.optJSONArray("list");
            if (optJSONArray == null) {
                return;
            }
            StringBuilder sb = new StringBuilder();
            final HashMap hashMap = new HashMap();
            for (int i = 0; i < optJSONArray.length(); i++) {
                JSONObject optJSONObject = optJSONArray.optJSONObject(i);
                JSONArray optJSONArray2 = optJSONObject == null ? null : optJSONObject.optJSONArray("pos");
                String optString = optJSONObject != null ? optJSONObject.optString("level", "") : "";
                if (optJSONArray2 != null && optJSONArray2.length() == 3 && !optString.isEmpty() && optString.matches("[a-z0-9_]+")) {
                    String optString2 = optJSONObject.optString("id");
                    if (optString2.matches("\\d{1,12}")) {
                        hashMap.put(optString2, optJSONObject);
                        sb.append(optString2);
                        sb.append('|');
                        sb.append(optString);
                        sb.append('|');
                        sb.append(optJSONArray2.optDouble(0));
                        sb.append('|');
                        sb.append(optJSONArray2.optDouble(1));
                        sb.append('|');
                        sb.append(optJSONArray2.optDouble(2));
                        sb.append('|');
                        sb.append(optJSONObject.optString("kind"));
                        sb.append('\n');
                    }
                }
            }
            File file = new File(this.shopDir, "fallen.txt");
            byte[] bytes = sb.toString().getBytes(StandardCharsets.US_ASCII);
            File file2 = new File(this.shopDir, "fallen.txt.tmp");
            FileOutputStream fileOutputStream = new FileOutputStream(file2);
            try {
                fileOutputStream.write(bytes);
                fileOutputStream.close();
                if (!file2.renameTo(file)) {
                    file2.delete();
                }
                this.h.post(new Runnable() { // from class: ru.stalker.anomaly.FallenPlaque$$ExternalSyntheticLambda1
                    @Override // java.lang.Runnable
                    public final void run() {
                        FallenPlaque.this.m166lambda$fetch$0$rustalkeranomalyFallenPlaque(hashMap);
                    }
                });
            } finally {
            }
        } catch (Exception unused) {
        }
    }

    /* renamed from: lambda$fetch$0$ru-stalker-anomaly-FallenPlaque, reason: not valid java name */
    /* synthetic */ void m166lambda$fetch$0$rustalkeranomalyFallenPlaque(Map map) {
        this.byId.clear();
        this.byId.putAll(map);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void readNear() {
        File file = new File(this.shopDir, "fallen_near.txt");
        String str = "";
        try {
            if (file.isFile() && file.length() < 256 && System.currentTimeMillis() - file.lastModified() < 30000) {
                str = new String(Files.readAllBytes(file.toPath()), StandardCharsets.US_ASCII).trim();
            }
        } catch (Exception unused) {
        }
        String[] split = str.split("\\|");
        if (split.length >= 2 && split[0].matches("\\d{1,12}")) {
            this.nearId = split[0];
            try {
                this.nearDist = Integer.parseInt(split[1]);
                return;
            } catch (NumberFormatException unused2) {
                this.nearDist = 99;
                return;
            }
        }
        this.nearDist = 99;
    }

    private void honor() {
        final JSONObject jSONObject = this.byId.get(this.nearId);
        if (jSONObject == null || this.busy || jSONObject.optBoolean("honored")) {
            return;
        }
        this.busy = true;
        final String str = this.nearId;
        this.io.execute(new Runnable() { // from class: ru.stalker.anomaly.FallenPlaque$$ExternalSyntheticLambda3
            @Override // java.lang.Runnable
            public final void run() {
                FallenPlaque.this.m169lambda$honor$3$rustalkeranomalyFallenPlaque(str, jSONObject);
            }
        });
    }

    /* renamed from: lambda$honor$3$ru-stalker-anomaly-FallenPlaque, reason: not valid java name */
    /* synthetic */ void m169lambda$honor$3$rustalkeranomalyFallenPlaque(String str, final JSONObject jSONObject) {
        final int i = -1;
        try {
            ShopApi.Reply post = SocialApi.post("fallen", SocialApi.body("action", "honor", "fallen", str));
            if (post != null && post.ok()) {
                i = post.body.optInt("honors", -1);
            }
        } catch (Exception unused) {
        }
        this.h.post(new Runnable() { // from class: ru.stalker.anomaly.FallenPlaque$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                FallenPlaque.this.m168lambda$honor$2$rustalkeranomalyFallenPlaque(i, jSONObject);
            }
        });
    }

    /* renamed from: lambda$honor$2$ru-stalker-anomaly-FallenPlaque, reason: not valid java name */
    /* synthetic */ void m168lambda$honor$2$rustalkeranomalyFallenPlaque(int i, JSONObject jSONObject) {
        this.busy = false;
        if (i < 0) {
            return;
        }
        try {
            jSONObject.put("honored", true);
            jSONObject.put("honors", i);
        } catch (JSONException unused) {
        }
        this.honoredAt = SystemClock.uptimeMillis();
        invalidate();
    }

    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        if (this.appear < 0.5f) {
            return false;
        }
        float x = motionEvent.getX();
        float y = motionEvent.getY();
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 0) {
            if (this.btn.contains(x, y)) {
                this.pressBtn = true;
                invalidate();
                return true;
            }
            if (!this.card.contains(x, y)) {
                return false;
            }
            this.dismissed.add(this.nearId);
            invalidate();
            return true;
        }
        if (actionMasked != 1) {
            if (actionMasked == 3) {
                this.pressBtn = false;
                invalidate();
                return true;
            }
            return this.pressBtn;
        }
        if (this.pressBtn && this.btn.contains(x, y)) {
            performHapticFeedback(1);
            honor();
        }
        this.pressBtn = false;
        invalidate();
        return true;
    }

    private Bitmap avatar(int i) {
        Bitmap bitmap;
        String valueOf = String.valueOf(i);
        if (!this.avatars.containsKey(valueOf)) {
            try {
                bitmap = SocialArt.avatar(getContext(), i);
            } catch (Throwable unused) {
                bitmap = null;
            }
            this.avatars.put(valueOf, bitmap);
        }
        return this.avatars.get(valueOf);
    }

    private static String when(long j) {
        Calendar calendar = Calendar.getInstance();
        Calendar calendar2 = Calendar.getInstance();
        calendar.setTimeInMillis(j);
        String format = String.format(Locale.ROOT, "%d:%02d", Integer.valueOf(calendar.get(11)), Integer.valueOf(calendar.get(12)));
        return ((calendar.get(6) == calendar2.get(6) && calendar.get(1) == calendar2.get(1)) ? "сегодня, " : "вчера, ") + format;
    }

    private Bitmap res(int i) {
        try {
            return BitmapFactory.decodeResource(getResources(), i);
        } catch (Throwable unused) {
            return null;
        }
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        JSONObject jSONObject;
        boolean z;
        float f;
        int i;
        String str;
        float f2;
        float f3;
        String str2;
        this.btn.setEmpty();
        this.card.setEmpty();
        if (this.appear > 0.01f && (jSONObject = this.byId.get(this.nearId)) != null) {
            if (this.plate == null) {
                this.plate = res(ru.stalker.soc.R.drawable.anomaly__fallen_plate);
            }
            if (this.plateBtn == null) {
                this.plateBtn = res(ru.stalker.soc.R.drawable.anomaly__fallen_btn);
            }
            long uptimeMillis = SystemClock.uptimeMillis();
            float f4 = this.appear;
            int round = Math.round(255.0f * f4);
            float min = Math.min(dp(470.0f), getWidth() - dp(32.0f));
            float height = this.plate != null ? (r2.getHeight() * min) / this.plate.getWidth() : min / 2.97f;
            float width = ((getWidth() - min) - dp(18.0f)) + ((1.0f - f4) * dp(40.0f));
            float height2 = getHeight() * 0.2f;
            this.card.set(width, height2, width + min, height2 + height);
            this.p.setShader(null);
            this.p.setStyle(Paint.Style.FILL);
            if (this.plate != null) {
                this.p.setAlpha(round);
                canvas.drawBitmap(this.plate, (Rect) null, this.card, this.p);
                this.p.setAlpha(255);
            } else {
                this.p.setColor(SettingsWidgets.alpha(-15066859, f4));
                canvas.drawRect(this.card, this.p);
            }
            double d = uptimeMillis;
            this.p.setShader(new RadialGradient(this.card.left + (0.14f * min), this.card.top + (height * 0.5f), min * 0.5f, SettingsWidgets.alpha(RED, 0.16f * f4 * ((((float) Math.sin(d / 90.0d)) * 0.12f) + 0.8f + (((float) Math.sin(d / 37.0d)) * 0.08f))), 0, Shader.TileMode.CLAMP));
            float f5 = 0.03f * min;
            float f6 = height * 0.12f;
            canvas.drawRect(this.card.left + f5, this.card.top + f6, this.card.right - f5, this.card.bottom - f6, this.p);
            this.p.setShader(null);
            this.r.set(this.card.left + (SOCK_L * min), this.card.top + (SOCK_T * height), this.card.left + (SOCK_R * min), this.card.top + (SOCK_B * height));
            Bitmap avatar = avatar(jSONObject.optInt("portrait", 1));
            if (avatar != null) {
                f = 2.0f;
                BitmapShader bitmapShader = new BitmapShader(avatar, Shader.TileMode.CLAMP, Shader.TileMode.CLAMP);
                Matrix matrix = new Matrix();
                float max = Math.max(this.r.width() / avatar.getWidth(), this.r.height() / avatar.getHeight());
                matrix.setScale(max, max);
                matrix.postTranslate(this.r.centerX() - ((avatar.getWidth() * max) / 2.0f), this.r.centerY() - ((avatar.getHeight() * max) / 2.0f));
                bitmapShader.setLocalMatrix(matrix);
                ColorMatrix colorMatrix = new ColorMatrix();
                colorMatrix.setSaturation(0.35f);
                this.p.setColorFilter(new ColorMatrixColorFilter(colorMatrix));
                this.p.setShader(bitmapShader);
                this.p.setAlpha(Math.round(235.0f * f4));
                canvas.drawRect(this.r, this.p);
                this.p.setShader(null);
                this.p.setColorFilter(null);
                this.p.setAlpha(255);
                z = false;
                this.p.setShader(new RadialGradient(this.r.centerX(), this.r.centerY(), this.r.width() * TXT_B, new int[]{0, 0, SettingsWidgets.alpha(-16777216, 0.75f * f4)}, new float[]{0.0f, 0.55f, 1.0f}, Shader.TileMode.CLAMP));
                canvas.drawRect(this.r, this.p);
                this.p.setShader(null);
            } else {
                z = false;
                f = 2.0f;
            }
            float min2 = Math.min(this.r.width(), this.r.height()) * 0.2f;
            float f7 = 0.55f * min2;
            float f8 = this.r.right - f7;
            float f9 = this.r.bottom - f7;
            this.p.setColor(SettingsWidgets.alpha(-15396081, f4));
            canvas.drawCircle(f8, f9, dp(f) + min2, this.p);
            this.faces.draw(canvas, this.p, jSONObject.optString("kind"), f8, f9, min2, round, null);
            this.p.setStyle(Paint.Style.STROKE);
            this.p.setStrokeWidth(dp(1.4f));
            this.p.setColor(SettingsWidgets.alpha(RED, f4));
            canvas.drawCircle(f8, f9, min2, this.p);
            this.p.setStyle(Paint.Style.FILL);
            float f10 = this.card.left + (TXT_L * min);
            float f11 = (min * TXT_R) + this.card.left;
            float f12 = f11 - f10;
            float f13 = this.card.top + (TXT_T * height);
            float f14 = this.card.top + (height * TXT_B);
            float f15 = f14 - f13;
            float f16 = 0.115f * f15;
            this.tSmall.setTextSize(f16);
            this.tSmall.setColor(SettingsWidgets.alpha(RED_HI, f4));
            this.tSmall.setShadowLayer(dp(1.0f), 0.0f, dp(1.0f), -1073741824);
            canvas.drawText("ПАЛ ОТ ЛЕГЕНДЫ", f10, f13 + (0.19f * f15), this.tSmall);
            this.tTitle.setTextSize(0.22f * f15);
            this.tTitle.setColor(SettingsWidgets.alpha(CREAM, f4));
            this.tTitle.setShadowLayer(dp(1.5f), 0.0f, dp(1.0f), -536870912);
            canvas.drawText(TextUtils.ellipsize("Здесь пал " + jSONObject.optString("nick", "сталкер"), this.tTitle, f12, TextUtils.TruncateAt.END).toString(), f10, f13 + (0.43f * f15), this.tTitle);
            this.tTitle.clearShadowLayer();
            this.tSmall.setTextSize(f15 * 0.12f);
            this.tSmall.setColor(SettingsWidgets.alpha(TEXT, f4));
            String optString = jSONObject.optString("legend", "легенда");
            String optString2 = jSONObject.optString("levelName", "");
            if ("null".equals(optString2)) {
                optString2 = "";
            }
            char upperCase = Character.toUpperCase(optString.charAt(0));
            String substring = optString.substring(1);
            String when = when(jSONObject.optLong("at"));
            if (optString2.isEmpty()) {
                str = "";
                i = round;
            } else {
                i = round;
                str = "  ·  " + optString2;
            }
            String str3 = upperCase + substring + "  ·  " + when + str;
            String optString3 = jSONObject.optString("avenger", "");
            boolean z2 = (optString3.isEmpty() || "null".equals(optString3)) ? false : true;
            float f17 = f13 + (f15 * 0.61f);
            canvas.drawText(TextUtils.ellipsize(str3, this.tSmall, z2 ? f12 * 0.5f : f12, TextUtils.TruncateAt.END).toString(), f10, f17, this.tSmall);
            boolean optBoolean = jSONObject.optBoolean("honored");
            float f18 = f15 * 0.27f;
            this.btn.set(f11 - Math.min(0.56f * f12, dp(190.0f)), f14 - f18, f11, f14);
            this.tSmall.setTextSize(f16);
            this.tSmall.setColor(SettingsWidgets.alpha(DIM, f4));
            canvas.drawText("Почтили: " + jSONObject.optInt("honors"), f10, this.btn.centerY() - ((this.tSmall.ascent() + this.tSmall.descent()) / 2.0f), this.tSmall);
            this.tSmall.clearShadowLayer();
            canvas.save();
            if (this.pressBtn && !optBoolean) {
                canvas.scale(0.96f, 0.96f, this.btn.centerX(), this.btn.centerY());
            }
            float dp = dp(3.0f);
            this.p.setColor(SettingsWidgets.alpha(-16777216, 0.6f * f4));
            canvas.drawRoundRect(this.btn.left - dp(1.5f), this.btn.top - dp(1.5f), this.btn.right + dp(1.5f), this.btn.bottom + dp(1.5f), dp, dp, this.p);
            if (this.plateBtn != null) {
                canvas.save();
                canvas.clipRect(this.btn);
                if (optBoolean) {
                    ColorMatrix colorMatrix2 = new ColorMatrix();
                    colorMatrix2.setSaturation(0.0f);
                    colorMatrix2.postConcat(new ColorMatrix(new float[]{0.55f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.5f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.35f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 1.0f, 0.0f}));
                    this.p.setColorFilter(new ColorMatrixColorFilter(colorMatrix2));
                }
                this.p.setAlpha(i);
                canvas.drawBitmap(this.plateBtn, (Rect) null, this.btn, this.p);
                this.p.setColorFilter(null);
                this.p.setAlpha(255);
                canvas.restore();
            }
            this.p.setStyle(Paint.Style.STROKE);
            if (optBoolean) {
                f2 = 1.0f;
                f3 = Math.max(0.0f, 1.0f - ((uptimeMillis - this.honoredAt) / 1500.0f));
            } else {
                f2 = 1.0f;
                f3 = 0.0f;
            }
            this.p.setStrokeWidth(dp(f2) + (dp(2.0f) * f3));
            this.p.setColor(SettingsWidgets.alpha(optBoolean ? GOLD : -10872300, f4));
            canvas.drawRoundRect(this.btn, dp, dp, this.p);
            this.p.setStyle(Paint.Style.FILL);
            this.tBtn.setTextSize(f18 * 0.42f);
            this.tBtn.setColor(SettingsWidgets.alpha(optBoolean ? GOLD_HI : -2848, f4));
            this.tBtn.setShadowLayer(dp(2.0f), 0.0f, dp(1.0f), -268435456);
            if (optBoolean) {
                str2 = "ВЫ ПОЧТИЛИ";
            } else {
                str2 = this.busy ? "…" : "ПОЧТИТЬ ПАМЯТЬ";
            }
            canvas.drawText(str2, this.btn.centerX(), this.btn.centerY() - ((this.tBtn.ascent() + this.tBtn.descent()) / 2.0f), this.tBtn);
            this.tBtn.clearShadowLayer();
            canvas.restore();
            float dp2 = dp(9.0f);
            float dp3 = this.card.right - dp(16.0f);
            float dp4 = this.card.top + dp(16.0f);
            this.close.set(dp3 - dp2, dp4 - dp2, dp3 + dp2, dp4 + dp2);
            this.p.setStyle(Paint.Style.STROKE);
            this.p.setStrokeWidth(dp(2.0f));
            this.p.setColor(SettingsWidgets.alpha(CREAM, f4 * TXT_B));
            float f19 = dp2 * 0.6f;
            float f20 = dp3 - f19;
            float f21 = dp4 - f19;
            float f22 = dp3 + f19;
            float f23 = f19 + dp4;
            canvas.drawLine(f20, f21, f22, f23, this.p);
            canvas.drawLine(f22, f21, f20, f23, this.p);
            this.p.setStyle(Paint.Style.FILL);
            if (z2) {
                canvas.save();
                float dp5 = f11 - dp(52.0f);
                float f24 = f13 + (f15 * 0.2f);
                canvas.rotate(-10.0f, dp5, f24);
                float f25 = 0.13f * f15;
                this.tStamp.setTextSize(f25);
                float measureText = (this.tStamp.measureText("ОТОМЩЁН") + dp(14.0f)) / 2.0f;
                this.r.set(dp5 - measureText, f24 - f25, measureText + dp5, (0.06f * f15) + f24);
                this.p.setStyle(Paint.Style.STROKE);
                this.p.setStrokeWidth(dp(2.0f));
                this.p.setColor(SettingsWidgets.alpha(GOLD, 0.95f * f4));
                canvas.drawRoundRect(this.r, dp(3.0f), dp(3.0f), this.p);
                this.p.setStyle(Paint.Style.FILL);
                this.tStamp.setColor(SettingsWidgets.alpha(GOLD_HI, f4));
                canvas.drawText("ОТОМЩЁН", dp5, f24 + dp(1.0f), this.tStamp);
                canvas.restore();
                this.tSmall.setTextSize(0.1f * f15);
                this.tSmall.setColor(SettingsWidgets.alpha(GOLD, f4));
                this.tSmall.setTextAlign(Paint.Align.RIGHT);
                canvas.drawText(TextUtils.ellipsize("отомстил " + optString3, this.tSmall, f12 * 0.5f, TextUtils.TruncateAt.END).toString(), f11, f17, this.tSmall);
                this.tSmall.setTextAlign(Paint.Align.LEFT);
            }
        }
    }
}
