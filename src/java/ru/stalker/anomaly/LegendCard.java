package ru.stalker.anomaly;

import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Canvas;
import android.graphics.ColorMatrix;
import android.graphics.ColorMatrixColorFilter;
import android.graphics.Paint;
import android.graphics.RadialGradient;
import android.graphics.RectF;
import android.graphics.Shader;
import android.view.MotionEvent;
import android.view.View;
import java.text.SimpleDateFormat;
import java.util.Calendar;
import java.util.Date;
import java.util.Locale;
import org.json.JSONArray;
import org.json.JSONObject;
import ru.stalker.anomaly.Legends;

/* loaded from: classes.dex */
final class LegendCard extends View {
    private static final int CREAM = -989492;
    private static final int DIM = -5003122;
    private static final int GOLD_HI = -21142;
    private static final int RED = -1756629;
    private static final int RED_HI = -42428;
    private JSONObject day;
    private final Legends.Faces faces;
    private final ColorMatrixColorFilter grey;
    private final Paint p;
    private final SharedPreferences prefs;
    private final RectF r;
    private final RectF sw;
    private float swAnim;

    LegendCard(Context context) {
        super(context);
        this.p = new Paint(3);
        this.r = new RectF();
        this.sw = new RectF();
        this.swAnim = -1.0f;
        this.prefs = context.getSharedPreferences("launcher_anomaly", 4);
        this.faces = new Legends.Faces(context);
        ColorMatrix colorMatrix = new ColorMatrix();
        colorMatrix.setSaturation(0.15f);
        this.grey = new ColorMatrixColorFilter(colorMatrix);
        setClickable(true);
    }

    private static String tr(String str) {
        return Lang.t(str);
    }

    void set(JSONObject jSONObject) {
        this.day = jSONObject;
        invalidate();
    }

    private boolean on() {
        return this.prefs.getBoolean("legend_on", true);
    }

    private float dp(float f) {
        return f * getResources().getDisplayMetrics().density;
    }

    private static int tint(int i, int i2) {
        return (i & 16777215) | (Math.max(0, Math.min(255, i2)) << 24);
    }

    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        float x = motionEvent.getX();
        float y = motionEvent.getY();
        boolean z = x >= this.sw.left - dp(14.0f) && x <= this.sw.right + dp(10.0f) && y >= this.sw.top - dp(12.0f) && y <= this.sw.bottom + dp(14.0f);
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 0) {
            setPressed(!z);
            return true;
        }
        if (actionMasked != 1) {
            if (actionMasked != 3) {
                return true;
            }
            setPressed(false);
            return true;
        }
        setPressed(false);
        if (z) {
            this.prefs.edit().putBoolean("legend_on", !on()).apply();
            performHapticFeedback(1);
            invalidate();
        } else {
            performClick();
        }
        return true;
    }

    @Override // android.view.View
    public boolean performClick() {
        return super.performClick();
    }

    @Override // android.view.View
    protected void drawableStateChanged() {
        super.drawableStateChanged();
        invalidate();
    }

    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    /* JADX WARN: Removed duplicated region for block: B:136:0x0acb  */
    /* JADX WARN: Removed duplicated region for block: B:139:0x0b07  */
    /* JADX WARN: Removed duplicated region for block: B:142:0x0b28  */
    /* JADX WARN: Removed duplicated region for block: B:145:0x0b3b  */
    /* JADX WARN: Removed duplicated region for block: B:148:0x0b3f  */
    /* JADX WARN: Removed duplicated region for block: B:160:0x0ace  */
    @Override // android.view.View
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    protected void onDraw(android.graphics.Canvas r67) {
        /*
            Method dump skipped, instructions count: 2934
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.anomaly.LegendCard.onDraw(android.graphics.Canvas):void");
    }

    private static boolean hasAlive(JSONArray jSONArray) {
        for (int i = 0; jSONArray != null && i < jSONArray.length(); i++) {
            JSONObject optJSONObject = jSONArray.optJSONObject(i);
            if (optJSONObject != null && "alive".equals(optJSONObject.optString("state"))) {
                return true;
            }
        }
        return false;
    }

    private void drawSlots(Canvas canvas, JSONArray jSONArray, float f, float f2, int i, boolean z, long j) {
        float f3;
        String str;
        float f4;
        float f5;
        int i2;
        float f6;
        char c;
        int i3;
        int i4;
        int i5;
        int i6;
        char c2;
        int i7;
        int i8;
        int tint;
        int length = jSONArray.length();
        float dp = dp(8.0f);
        float f7 = i;
        float f8 = 2.0f;
        float f9 = (f7 - (dp * 2.0f)) / length;
        float min = Math.min(0.3f * f2, 0.26f * f9);
        char c3 = 0;
        float dp2 = dp(3.0f);
        this.p.setStyle(Paint.Style.FILL);
        this.p.setColor(1073741824);
        char c4 = 52429;
        canvas.drawRect(dp(1.0f), f, f7 - dp(1.0f), f + dp(0.8f), this.p);
        this.p.setColor(tint(RED, 48));
        float dp3 = dp(1.0f);
        float dp4 = f7 - dp(1.0f);
        float dp5 = f + dp(0.8f);
        Paint paint = this.p;
        Canvas canvas2 = canvas;
        int i9 = RED;
        canvas2.drawRect(dp3, f, dp4, dp5, paint);
        float sin = (((float) Math.sin(j * 0.006d)) * 0.45f) + 0.55f;
        int i10 = 0;
        int i11 = 0;
        while (i11 < length) {
            JSONObject optJSONObject = jSONArray.optJSONObject(i11);
            if (optJSONObject == null) {
                i4 = i10;
                i3 = i9;
                c = c4;
                i2 = length;
                f6 = dp;
                f3 = f8;
                c2 = c3;
                i5 = i11;
            } else {
                String optString = optJSONObject.optString("state");
                String kind = Legends.kind(optJSONObject);
                boolean equals = "alive".equals(optString);
                boolean equals2 = "killed".equals(optString);
                int i12 = ("canceled".equals(optString) || "off".equals(optString)) ? 1 : i10;
                String optString2 = optJSONObject.optString("atText");
                if (optString2.isEmpty()) {
                    optString2 = hm(optJSONObject.optLong("at"));
                }
                this.p.setTypeface(SocialArt.COND);
                f3 = f8;
                this.p.setTextSize(dp(9.0f));
                this.p.setLetterSpacing(0.0f);
                float measureText = this.p.measureText(optString2);
                float max = Math.max(dp(6.0f), Math.min(min, (((0.92f * f9) - measureText) - dp2) / f3));
                float f10 = (i11 * f9) + dp + ((f9 - (((max * f3) + dp2) + measureText)) / f3) + max;
                float f11 = f + (0.48f * f2);
                if (equals && z) {
                    float f12 = max * 2.1f;
                    str = optString2;
                    f4 = f10;
                    f5 = f11;
                    this.p.setShader(new RadialGradient(f10, f11, f12, tint(i9, Math.round(144.0f * sin)), tint(i9, i10), Shader.TileMode.CLAMP));
                    canvas2.drawCircle(f4, f5, f12, this.p);
                    this.p.setShader(null);
                } else {
                    str = optString2;
                    f4 = f10;
                    f5 = f11;
                }
                Legends.Faces faces = this.faces;
                int i13 = i11;
                Paint paint2 = this.p;
                int i14 = (i12 == 0 && z) ? equals2 ? 170 : 255 : 110;
                ColorMatrixColorFilter colorMatrixColorFilter = (i12 == 0 && !equals2 && z) ? null : this.grey;
                String str2 = str;
                i2 = length;
                f6 = dp;
                float f13 = f4;
                c = 52429;
                i3 = RED;
                i4 = 0;
                i5 = i13;
                faces.draw(canvas, paint2, kind, f13, f5, max, i14, colorMatrixColorFilter);
                canvas2 = canvas;
                float f14 = f5;
                this.p.setStyle(Paint.Style.STROKE);
                this.p.setStrokeWidth(dp(equals ? 1.6f : 1.2f));
                Paint paint3 = this.p;
                if (equals) {
                    i6 = tint(RED_HI, Math.round((z ? sin : 0.5f) * 255.0f));
                } else {
                    i6 = equals2 ? GOLD_HI : i12 != 0 ? 1442840575 : -1431066482;
                }
                paint3.setColor(i6);
                canvas2.drawCircle(f13, f14, max, this.p);
                if (equals2) {
                    this.p.setStrokeWidth(dp(1.6f));
                    float f15 = max * 0.55f;
                    float f16 = f13 - f15;
                    float f17 = f14 - f15;
                    float f18 = f13 + f15;
                    float f19 = f15 + f14;
                    canvas2.drawLine(f16, f17, f18, f19, this.p);
                    canvas2 = canvas;
                    canvas2.drawLine(f16, f19, f18, f17, this.p);
                }
                this.p.setStyle(Paint.Style.FILL);
                int optInt = optJSONObject.optInt("victims");
                if (optInt > 0) {
                    float f20 = (max * 0.8f) + f13;
                    float f21 = f14 - (0.75f * max);
                    float dp6 = dp(6.5f);
                    this.p.setColor(-4709604);
                    canvas2.drawCircle(f20, f21, dp6, this.p);
                    this.p.setColor(-3360);
                    this.p.setTypeface(SocialArt.COND);
                    this.p.setTextSize(dp(8.5f));
                    this.p.setLetterSpacing(0.0f);
                    this.p.setTextAlign(Paint.Align.CENTER);
                    c2 = 0;
                    canvas2.drawText(optInt > 99 ? "99" : String.valueOf(optInt), f20, f21 + dp(3.0f), this.p);
                } else {
                    c2 = 0;
                }
                this.p.setTextAlign(Paint.Align.LEFT);
                this.p.setTypeface(SocialArt.COND);
                this.p.setTextSize(dp(9.0f));
                this.p.setLetterSpacing(0.0f);
                Paint paint4 = this.p;
                if (equals) {
                    tint = tint(RED_HI, z ? 255 : 153);
                } else {
                    if (equals2) {
                        i7 = 192;
                        i8 = GOLD_HI;
                    } else {
                        i7 = i12 != 0 ? 112 : 208;
                        i8 = DIM;
                    }
                    tint = tint(i8, i7);
                }
                paint4.setColor(tint);
                canvas2.drawText(str2, f13 + max + dp2, dp(3.5f) + f14, this.p);
            }
            i11 = i5 + 1;
            c3 = c2;
            f8 = f3;
            length = i2;
            dp = f6;
            c4 = c;
            i9 = i3;
            i10 = i4;
        }
        this.p.setTextAlign(Paint.Align.LEFT);
    }

    private static String hm(long j) {
        return new SimpleDateFormat("HH:mm", Locale.ROOT).format(new Date(j));
    }

    private static String atTail(long j) {
        if (j <= 0) {
            return "";
        }
        return ", " + hm(j);
    }

    private static boolean sameDay(long j) {
        Calendar calendar = Calendar.getInstance();
        Calendar calendar2 = Calendar.getInstance();
        calendar.setTimeInMillis(j);
        return calendar.get(1) == calendar2.get(1) && calendar.get(6) == calendar2.get(6);
    }

    private static String clock(long j) {
        return j >= 3600 ? String.format(Locale.ROOT, "%d:%02d:%02d", Long.valueOf(j / 3600), Long.valueOf((j / 60) % 60), Long.valueOf(j % 60)) : String.format(Locale.ROOT, "%d:%02d", Long.valueOf(j / 60), Long.valueOf(j % 60));
    }

    private static int blend(int i, int i2, float f) {
        int i3 = (i >> 16) & 255;
        int i4 = (i >> 8) & 255;
        return Math.round((i & 255) + (((i2 & 255) - r5) * f)) | (Math.round(i3 + ((((i2 >> 16) & 255) - i3) * f)) << 16) | (-16777216) | (Math.round(i4 + ((((i2 >> 8) & 255) - i4) * f)) << 8);
    }

    private void fit(String str, float f, float f2, float f3) {
        this.p.setTextSize(dp(f2));
        while (f2 > f3 && this.p.measureText(str) > f) {
            f2 -= 0.5f;
            this.p.setTextSize(dp(f2));
        }
    }

    private String cut(String str, float f) {
        if (this.p.measureText(str) <= f) {
            return str;
        }
        while (str.length() > 2) {
            if (this.p.measureText(str + "…") <= f) {
                break;
            }
            str = str.substring(0, str.length() - 1);
        }
        return str + "…";
    }
}
