package ru.stalker.anomaly;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapShader;
import android.graphics.Canvas;
import android.graphics.LinearGradient;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RadialGradient;
import android.graphics.RectF;
import android.graphics.Shader;
import android.os.SystemClock;
import android.view.View;
import java.util.Locale;
import org.json.JSONArray;
import org.json.JSONObject;

/* loaded from: classes.dex */
final class MpHq {
    static final String[] RANK_TITLES = {"Новобранец", "Боец", "Ветеран", "Мастер", "Элита", "Легенда"};
    static final int[] RANK_FROM = {0, 300, 1000, 2500, 5000, 10000};
    static final int[] RANK_COLORS = {-6641746, -10499733, -11884289, -5214977, -871885, -45763};
    static final int[] MEDALS = {-871885, -3550762, -3309750};

    private MpHq() {
    }

    static int rankOf(long j) {
        int i = 0;
        int i2 = 0;
        while (true) {
            if (i >= RANK_FROM.length) {
                return i2;
            }
            if (j >= r2[i]) {
                i2 = i;
            }
            i++;
        }
    }

    static int rankColor(int i) {
        return RANK_COLORS[Math.max(0, Math.min(r0.length - 1, i))];
    }

    static String rankTitle(int i) {
        return RANK_TITLES[Math.max(0, Math.min(r0.length - 1, i))];
    }

    static int rankIn(JSONObject jSONObject) {
        if (jSONObject == null) {
            return -1;
        }
        JSONObject optJSONObject = jSONObject.optJSONObject("mp");
        if (optJSONObject != null) {
            return optJSONObject.optInt("rank", rankOf(optJSONObject.optLong("points")));
        }
        if (jSONObject.has("mp")) {
            return jSONObject.optInt("mp", 0);
        }
        return -1;
    }

    static String num(long j) {
        return String.format(Locale.ROOT, "%,d", Long.valueOf(j)).replace(',', ' ');
    }

    static String kd(long j, long j2) {
        Locale locale = Locale.ROOT;
        double d = j;
        if (j2 > 0) {
            d /= j2;
        }
        return String.format(locale, "%.1f", Double.valueOf(d)).replace('.', ',');
    }

    static void drawRank(Canvas canvas, float f, float f2, float f3, int i, Paint paint) {
        float f4;
        float f5;
        Paint paint2;
        Canvas canvas2 = canvas;
        int rankColor = rankColor(i);
        Paint.Style style = paint.getStyle();
        if (i >= 5) {
            float f6 = f3 * 1.6f;
            f4 = f;
            f5 = f2;
            paint.setShader(new RadialGradient(f4, f2, f6, MpLobby.tint(rankColor, 144), MpLobby.tint(rankColor, 0), Shader.TileMode.CLAMP));
            canvas2.drawCircle(f4, f5, f6, paint);
            paint.setShader(null);
        } else {
            f4 = f;
            f5 = f2;
        }
        Path path = new Path();
        float f7 = f5 - f3;
        path.moveTo(f4, f7);
        float f8 = 0.86f * f3;
        float f9 = f5 - (0.62f * f3);
        path.lineTo(f4 + f8, f9);
        float f10 = 0.78f * f3;
        float f11 = f5 + (0.25f * f3);
        path.lineTo(f4 + f10, f11);
        float f12 = 0.55f * f3;
        float f13 = f5 + f10;
        float f14 = f5 + f3;
        path.quadTo(f4 + f12, f13, f4, f14);
        path.quadTo(f4 - f12, f13, f4 - f10, f11);
        path.lineTo(f4 - f8, f9);
        path.close();
        paint.setStyle(Paint.Style.FILL);
        float f15 = f4;
        paint.setShader(new LinearGradient(f4, f7, f, f14, MpLobby.shade(rankColor, 0.95f, 255), MpLobby.shade(rankColor, 0.38f, 255), Shader.TileMode.CLAMP));
        canvas2.drawPath(path, paint);
        paint.setShader(null);
        paint.setStyle(Paint.Style.STROKE);
        paint.setStrokeWidth(Math.max(1.0f, 0.11f * f3));
        paint.setColor(((-12566464) | rankColor) & (-419430401));
        canvas2.drawPath(path, paint);
        paint.setStrokeJoin(Paint.Join.ROUND);
        paint.setStrokeCap(Paint.Cap.ROUND);
        paint.setColor(-218103809);
        paint.setStrokeWidth(Math.max(1.5f, 0.16f * f3));
        if (i == 0) {
            float f16 = 0.34f * f3;
            paint2 = paint;
            canvas2.drawLine(f15 - f16, f2, f15 + f16, f2, paint2);
        } else {
            paint2 = paint;
            if (i <= 3) {
                float f17 = 0.3f * f3;
                float f18 = 0.08f * f3;
                float f19 = (f2 - (((i - 1) * f17) / 2.0f)) - f18;
                for (int i2 = 0; i2 < i; i2++) {
                    float f20 = (i2 * f17) + f19;
                    Path path2 = new Path();
                    float f21 = 0.42f * f3;
                    float f22 = f20 - f18;
                    path2.moveTo(f15 - f21, f22);
                    path2.lineTo(f15, f20 + (0.22f * f3));
                    path2.lineTo(f15 + f21, f22);
                    canvas2.drawPath(path2, paint2);
                }
            } else {
                paint2.setStyle(Paint.Style.FILL);
                canvas2.drawPath(star(f15, f2 + (0.02f * f3), 0.5f * f3, 0.21f * f3), paint2);
                if (i >= 5) {
                    paint2.setStyle(Paint.Style.STROKE);
                    paint2.setStrokeWidth(Math.max(1.0f, 0.07f * f3));
                    int i3 = 0;
                    while (i3 < 8) {
                        double d = (i3 * 0.7853981633974483d) + 0.39269908169872414d;
                        canvas2.drawLine((((float) Math.cos(d)) * f3 * 1.12f) + f15, f2 + (((float) Math.sin(d)) * f3 * 1.12f), (((float) Math.cos(d)) * f3 * 1.38f) + f15, f2 + (((float) Math.sin(d)) * f3 * 1.38f), paint2);
                        i3++;
                        canvas2 = canvas;
                    }
                }
            }
        }
        paint2.setStyle(style);
    }

    static Path star(float f, float f2, float f3, float f4) {
        Path path = new Path();
        for (int i = 0; i < 10; i++) {
            double d = (i * 0.6283185307179586d) - 1.5707963267948966d;
            float f5 = i % 2 == 0 ? f3 : f4;
            float cos = (((float) Math.cos(d)) * f5) + f;
            float sin = (((float) Math.sin(d)) * f5) + f2;
            if (i == 0) {
                path.moveTo(cos, sin);
            } else {
                path.lineTo(cos, sin);
            }
        }
        path.close();
        return path;
    }

    static void drawAvatar(Canvas canvas, Context context, JSONObject jSONObject, float f, float f2, float f3, int i, Paint paint) {
        Bitmap avatar = SocialArt.avatar(context, jSONObject != null ? jSONObject.optInt("portrait", 1) : 1);
        if (avatar != null) {
            BitmapShader bitmapShader = new BitmapShader(avatar, Shader.TileMode.CLAMP, Shader.TileMode.CLAMP);
            Matrix matrix = new Matrix();
            float min = (f3 * 2.0f) / Math.min(avatar.getWidth(), avatar.getHeight());
            matrix.setScale(min, min);
            matrix.postTranslate(f - ((avatar.getWidth() * min) / 2.0f), f2 - ((avatar.getHeight() * min) / 2.0f));
            bitmapShader.setLocalMatrix(matrix);
            paint.setColor(-1);
            paint.setShader(bitmapShader);
            canvas.drawCircle(f, f2, f3, paint);
            paint.setShader(null);
        }
        paint.setStyle(Paint.Style.STROKE);
        paint.setStrokeWidth(Math.max(1.5f, 0.1f * f3));
        paint.setColor(i);
        canvas.drawCircle(f, f2, f3, paint);
        paint.setStyle(Paint.Style.FILL);
        Bitmap frameOf = HubViews.frameOf(context, jSONObject);
        if (frameOf != null) {
            HubViews.drawFrame(canvas, frameOf, new RectF(f - f3, f2 - f3, f + f3, f2 + f3), paint);
        }
    }

    static float dp(Context context, float f) {
        return CsHome.dp(context, f);
    }

    static Paint text(Context context, float f, int i, boolean z) {
        Paint paint = new Paint(1);
        paint.setTypeface(z ? MpLobby.COND : MpLobby.COND_REG);
        paint.setTextSize(f * context.getResources().getDisplayMetrics().scaledDensity);
        paint.setColor(i);
        paint.setLetterSpacing(0.04f);
        return paint;
    }

    static void plate(Canvas canvas, float f, float f2, int i, Paint paint) {
        float min = Math.min(f, f2) * 0.12f;
        Path path = new Path();
        path.moveTo(0.0f, 0.0f);
        path.lineTo(f - min, 0.0f);
        path.lineTo(f, min);
        path.lineTo(f, f2);
        path.lineTo(min, f2);
        path.lineTo(0.0f, f2 - min);
        path.close();
        paint.setStyle(Paint.Style.FILL);
        paint.setShader(new LinearGradient(0.0f, 0.0f, 0.0f, f2, -535818995, -268040955, Shader.TileMode.CLAMP));
        canvas.drawPath(path, paint);
        paint.setShader(null);
        paint.setStyle(Paint.Style.STROKE);
        paint.setStrokeWidth(Math.max(1.0f, 0.006f * f));
        paint.setColor(MpLobby.tint(i, 136));
        canvas.drawPath(path, paint);
        paint.setStyle(Paint.Style.FILL);
        paint.setColor(i);
        canvas.drawRect(min * 0.5f, 0.0f, f * 0.4f, Math.max(2.0f, f2 * 0.025f), paint);
    }

    static final class RankBadge extends View {
        int idx;
        private final Paint p;

        RankBadge(Context context, int i) {
            super(context);
            this.p = new Paint(1);
            this.idx = i;
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float min = Math.min(getWidth(), getHeight());
            float width = getWidth() / 2.0f;
            float height = getHeight() / 2.0f;
            int i = this.idx;
            MpHq.drawRank(canvas, width, height, min * (i >= 5 ? 0.3f : 0.42f), i, this.p);
        }
    }

    static final class FighterPlate extends View {
        JSONObject me;
        private final Paint p;
        private final long t0;
        JSONObject week;

        FighterPlate(Context context) {
            super(context);
            this.p = new Paint(3);
            this.t0 = SystemClock.uptimeMillis();
            setClickable(true);
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            int i;
            float f;
            float f2;
            String str;
            String str2;
            Context context = getContext();
            float width = getWidth();
            float height = getHeight();
            JSONObject jSONObject = this.me;
            JSONObject optJSONObject = jSONObject == null ? null : jSONObject.optJSONObject("mp");
            long optLong = optJSONObject == null ? 0L : optJSONObject.optLong("points");
            int rankOf = MpHq.rankOf(optLong);
            int rankColor = MpHq.rankColor(rankOf);
            MpHq.plate(canvas, width, height, rankColor, this.p);
            Paint text = MpHq.text(context, 8.5f, -6641746, true);
            text.setLetterSpacing(0.16f);
            canvas.drawText("ТВОЙ БОЕЦ", MpHq.dp(context, 10.0f), MpHq.dp(context, 15.0f), text);
            JSONObject jSONObject2 = optJSONObject;
            float sin = (float) ((Math.sin((SystemClock.uptimeMillis() - this.t0) / 600.0d) * 0.5d) + 0.5d);
            float dp = MpHq.dp(context, 34.0f);
            float f3 = 0.52f * height;
            float dp2 = MpHq.dp(context, 21.0f);
            float f4 = dp2 * 1.7f;
            this.p.setShader(new RadialGradient(dp, f3, f4, MpLobby.tint(rankColor, Math.round(sin * 48.0f) + 48), MpLobby.tint(rankColor, 0), Shader.TileMode.CLAMP));
            canvas.drawCircle(dp, f3, f4, this.p);
            this.p.setShader(null);
            MpHq.drawRank(canvas, dp, f3, dp2 * (rankOf >= 5 ? 0.78f : 1.0f), rankOf, this.p);
            float dp3 = MpHq.dp(context, 66.0f);
            float dp4 = width - MpHq.dp(context, 10.0f);
            Paint text2 = MpHq.text(context, 14.5f, rankColor, true);
            String upperCase = MpHq.rankTitle(rankOf).toUpperCase(SocialViews.RU);
            float f5 = dp4 - dp3;
            MpLobby.shrink(text2, upperCase, f5);
            canvas.drawText(upperCase, dp3, MpHq.dp(context, 37.0f), text2);
            canvas.drawText(MpHq.num(optLong) + " ОЧК.", dp3, MpHq.dp(context, 53.0f), MpHq.text(context, 11.0f, -1511694, true));
            float dp5 = MpHq.dp(context, 60.0f);
            float dp6 = MpHq.dp(context, 4.0f);
            this.p.setColor(1090519039);
            float f6 = dp6 + dp5;
            canvas.drawRect(dp3, dp5, dp4, f6, this.p);
            int i2 = rankOf + 1;
            if (i2 < MpHq.RANK_FROM.length) {
                i = i2;
                f = dp3;
                f2 = (optLong - MpHq.RANK_FROM[rankOf]) / (MpHq.RANK_FROM[i] - MpHq.RANK_FROM[rankOf]);
            } else {
                i = i2;
                f = dp3;
                f2 = 1.0f;
            }
            float f7 = f;
            this.p.setShader(new LinearGradient(f7, 0.0f, dp4, 0.0f, MpLobby.shade(rankColor, 0.6f, 255), rankColor, Shader.TileMode.CLAMP));
            int i3 = i;
            canvas.drawRect(f7, dp5, f7 + (Math.max(0.02f, Math.min(1.0f, f2)) * f5), f6, this.p);
            this.p.setShader(null);
            Paint text3 = MpHq.text(context, 8.5f, -6641746, false);
            if (i3 < MpHq.RANK_FROM.length) {
                str = "ДО «" + MpHq.rankTitle(i3).toUpperCase(SocialViews.RU) + "» " + MpHq.num(MpHq.RANK_FROM[i3] - optLong);
            } else {
                str = "ВЫСШЕЕ ЗВАНИЕ";
            }
            MpLobby.shrink(text3, str, f5);
            canvas.drawText(str, f7, MpHq.dp(context, 75.0f), text3);
            Paint text4 = MpHq.text(context, 9.5f, -1511694, true);
            if (this.me == null) {
                str2 = "ЗАВЕДИТЕ СТАЛКЕРА";
            } else if (jSONObject2 == null || jSONObject2.optInt("matches") == 0) {
                str2 = "СЫГРАЙ БОЙ — ПОЛУЧИ ЗВАНИЕ";
            } else {
                str2 = "БОЁВ " + jSONObject2.optInt("matches") + "  ·  ПОБЕД " + jSONObject2.optInt("wins") + "  ·  У/С " + MpHq.kd(jSONObject2.optLong("kills"), jSONObject2.optLong("deaths"));
            }
            MpLobby.shrink(text4, str2, width - MpHq.dp(context, 20.0f));
            canvas.drawText(str2, MpHq.dp(context, 10.0f), height - MpHq.dp(context, 22.0f), text4);
            if (this.week != null) {
                Paint text5 = MpHq.text(context, 9.0f, MpHq.MEDALS[0], true);
                String str3 = "НЕДЕЛЯ: #" + this.week.optInt("place") + " · " + MpHq.num(this.week.optLong("v")) + " ОЧК.";
                MpLobby.shrink(text5, str3, width - MpHq.dp(context, 20.0f));
                canvas.drawText(str3, MpHq.dp(context, 10.0f), height - MpHq.dp(context, 9.0f), text5);
            } else {
                canvas.drawText("НЕДЕЛЯ: ЕЩЁ НЕ В ТАБЛИЦЕ", MpHq.dp(context, 10.0f), height - MpHq.dp(context, 9.0f), MpHq.text(context, 9.0f, -6641746, false));
            }
            if (rankOf >= 4) {
                postInvalidateDelayed(50L);
            }
        }
    }

    static final class TopStrip extends View {
        private final Paint p;
        JSONArray top;

        TopStrip(Context context) {
            super(context);
            this.p = new Paint(3);
            setClickable(true);
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            Context context;
            int i;
            float f;
            boolean z;
            TopStrip topStrip = this;
            Context context2 = topStrip.getContext();
            float width = topStrip.getWidth();
            float height = topStrip.getHeight();
            MpHq.plate(canvas, width, height, MpHq.MEDALS[0], topStrip.p);
            boolean z2 = true;
            Paint text = MpHq.text(context2, 8.5f, MpHq.MEDALS[0], true);
            text.setLetterSpacing(0.16f);
            canvas.drawText("ЛУЧШИЕ НЕДЕЛИ", MpHq.dp(context2, 10.0f), MpHq.dp(context2, 14.0f), text);
            Paint text2 = MpHq.text(context2, 8.5f, -6641746, true);
            text2.setTextAlign(Paint.Align.RIGHT);
            canvas.drawText("ВЕСЬ РЕЙТИНГ  ›", width - MpHq.dp(context2, 10.0f), MpHq.dp(context2, 14.0f), text2);
            JSONArray jSONArray = topStrip.top;
            int min = jSONArray == null ? 0 : Math.min(3, jSONArray.length());
            if (min == 0) {
                Paint text3 = MpHq.text(context2, 10.5f, -1511694, true);
                text3.setTextAlign(Paint.Align.CENTER);
                canvas.drawText("НА ЭТОЙ НЕДЕЛЕ ЕЩЁ НИКТО — СТАНЬ ПЕРВЫМ", width / 2.0f, height * 0.66f, text3);
                return;
            }
            float f2 = width / 3.0f;
            int i2 = 0;
            while (i2 < min) {
                JSONObject optJSONObject = topStrip.top.optJSONObject(i2);
                JSONObject optJSONObject2 = optJSONObject == null ? null : optJSONObject.optJSONObject("profile");
                if (optJSONObject2 == null) {
                    context = context2;
                    z = z2;
                } else {
                    float dp = (i2 * f2) + MpHq.dp(context2, 26.0f);
                    float f3 = 0.6f * height;
                    float dp2 = MpHq.dp(context2, 15.0f);
                    int i3 = i2 + 1;
                    int i4 = MpHq.MEDALS[Math.min(2, optJSONObject.optInt("place", i3) - 1)];
                    JSONObject jSONObject = optJSONObject2;
                    MpHq.drawAvatar(canvas, context2, jSONObject, dp, f3, dp2, i4, topStrip.p);
                    context = context2;
                    Paint text4 = MpHq.text(context, 9.0f, -15068664, z2);
                    text4.setTextAlign(Paint.Align.CENTER);
                    topStrip.p.setColor(i4);
                    float f4 = 0.82f * dp2;
                    float f5 = dp - f4;
                    float f6 = f3 - f4;
                    canvas.drawCircle(f5, f6, MpHq.dp(context, 6.5f), topStrip.p);
                    canvas.drawText(String.valueOf(optJSONObject.optInt("place", i3)), f5, f6 + MpHq.dp(context, 3.2f), text4);
                    int rankIn = MpHq.rankIn(jSONObject);
                    if (rankIn >= 0) {
                        float f7 = f3 + (0.7f * dp2);
                        float dp3 = MpHq.dp(context, 6.5f);
                        Paint paint = topStrip.p;
                        i = i4;
                        f = 9.0f;
                        MpHq.drawRank(canvas, dp + (0.85f * dp2), f7, dp3, rankIn, paint);
                    } else {
                        i = i4;
                        f = 9.0f;
                    }
                    float dp4 = dp + dp2 + MpHq.dp(context, 7.0f);
                    float dp5 = ((i3 * f2) - dp4) - MpHq.dp(context, 4.0f);
                    z = true;
                    Paint text5 = MpHq.text(context, 10.0f, HubViews.nickColor(jSONObject, -1511694), true);
                    String optString = jSONObject.optString("nick");
                    MpLobby.shrink(text5, optString, dp5);
                    canvas.drawText(optString, dp4, f3 - MpHq.dp(context, 1.0f), text5);
                    Paint text6 = MpHq.text(context, f, i, true);
                    String str = MpHq.num(optJSONObject.optLong("v")) + " ОЧК.";
                    MpLobby.shrink(text6, str, dp5);
                    canvas.drawText(str, dp4, f3 + MpHq.dp(context, 11.0f), text6);
                }
                i2++;
                topStrip = this;
                z2 = z;
                context2 = context;
            }
        }
    }

    static final class LiveTicker extends View {
        int fighting;
        JSONArray live;
        private final Paint p;
        private final long t0;

        LiveTicker(Context context) {
            super(context);
            this.p = new Paint(1);
            this.t0 = SystemClock.uptimeMillis();
            setClickable(true);
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            int i;
            JSONObject jSONObject;
            String str;
            Context context = getContext();
            float width = getWidth();
            float height = getHeight();
            JSONArray jSONArray = this.live;
            int length = jSONArray == null ? 0 : jSONArray.length();
            MpHq.plate(canvas, width, height, -1140913, this.p);
            long uptimeMillis = SystemClock.uptimeMillis() - this.t0;
            this.p.setColor(MpLobby.tint(-16502, length > 0 ? Math.round(((float) ((Math.sin(uptimeMillis / 260.0d) * 0.5d) + 0.5d)) * 127.0f) + 128 : 96));
            float f = 0.36f * height;
            canvas.drawCircle(MpHq.dp(context, 14.0f), f, MpHq.dp(context, 4.0f), this.p);
            Paint text = MpHq.text(context, 10.5f, -1511694, true);
            text.setLetterSpacing(0.1f);
            if (length == 0) {
                canvas.drawText("СЕЙЧАС БОЁВ НЕТ", MpHq.dp(context, 24.0f), f + MpHq.dp(context, 4.0f), text);
                canvas.drawText("НАЖМИ «В БОЙ» — СОПЕРНИКИ ПОДТЯНУТСЯ", MpHq.dp(context, 24.0f), height * 0.76f, MpHq.text(context, 9.0f, -6641746, false));
                return;
            }
            JSONObject optJSONObject = this.live.optJSONObject((int) ((uptimeMillis / 4000) % length));
            if (optJSONObject == null) {
                return;
            }
            String str2 = "ИДЁТ БОЙ · " + optJSONObject.optString("mapName").toUpperCase(SocialViews.RU);
            MpLobby.shrink(text, str2, 0.66f * width);
            canvas.drawText(str2, MpHq.dp(context, 24.0f), MpHq.dp(context, 4.0f) + f, text);
            Paint text2 = MpHq.text(context, 9.0f, -1915659, true);
            text2.setTextAlign(Paint.Align.RIGHT);
            canvas.drawText(this.fighting + " В БОЯХ", width - MpHq.dp(context, 10.0f), f + MpHq.dp(context, 4.0f), text2);
            JSONArray optJSONArray = optJSONObject.optJSONArray("board");
            if (optJSONArray == null || optJSONArray.length() == 0) {
                i = 0;
                jSONObject = null;
            } else {
                i = 0;
                jSONObject = optJSONArray.optJSONObject(0);
            }
            String str3 = "";
            if (jSONObject == null) {
                str = "";
            } else {
                str = "ЛИДЕР: " + leaderName(jSONObject) + " — " + jSONObject.optInt("k") + " УБ.";
            }
            String upperCase = optJSONObject.optString("modeName").toUpperCase(SocialViews.RU);
            int length2 = optJSONArray == null ? i : optJSONArray.length();
            String players = MpLobby.players(optJSONArray == null ? i : optJSONArray.length());
            if (!str.isEmpty()) {
                str3 = " · " + str;
            }
            String str4 = upperCase + " · " + length2 + " " + players + str3;
            Paint text3 = MpHq.text(context, 9.0f, -6641746, true);
            MpLobby.shrink(text3, str4, width - MpHq.dp(context, 34.0f));
            canvas.drawText(str4, MpHq.dp(context, 24.0f), height * 0.76f, text3);
            postInvalidateDelayed(60L);
        }

        static String leaderName(JSONObject jSONObject) {
            JSONObject optJSONObject = jSONObject.optJSONObject("profile");
            return (optJSONObject != null ? optJSONObject.optString("nick") : jSONObject.optString("n")).toUpperCase(SocialViews.RU);
        }
    }

    static final class RankRow extends View {
        private final int accent;
        private final JSONObject e;
        private final boolean mine;
        private final Paint p;
        private final JSONObject pr;

        RankRow(Context context, JSONObject jSONObject, boolean z, int i) {
            super(context);
            this.p = new Paint(3);
            this.e = jSONObject;
            this.pr = jSONObject == null ? null : jSONObject.optJSONObject("profile");
            this.mine = z;
            this.accent = i;
            setClickable(true);
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            String str;
            String str2;
            Context context = getContext();
            float width = getWidth();
            float height = getHeight();
            float f = height / 2.0f;
            int optInt = this.e.optInt("place");
            int i = 0;
            int max = Math.max(0, MpHq.rankIn(this.pr));
            int rankColor = MpHq.rankColor(max);
            if (optInt >= 1 && optInt <= 3) {
                i = MpHq.MEDALS[optInt - 1];
            }
            this.p.setShader(new LinearGradient(0.0f, 0.0f, width, 0.0f, this.mine ? MpLobby.tint(this.accent, 85) : i != 0 ? MpLobby.tint(i, 48) : -870968300, -1727132403, Shader.TileMode.CLAMP));
            int i2 = i;
            canvas.drawRect(0.0f, 0.0f, width, height, this.p);
            this.p.setShader(null);
            this.p.setStyle(Paint.Style.STROKE);
            this.p.setStrokeWidth(Math.max(1.0f, MpHq.dp(context, 1.0f)));
            this.p.setColor(this.mine ? MpLobby.tint(this.accent, 204) : 872415231);
            canvas.drawRect(0.0f, 0.0f, width, height, this.p);
            this.p.setStyle(Paint.Style.FILL);
            Paint text = MpHq.text(context, i2 != 0 ? 15.0f : 12.5f, i2 != 0 ? i2 : -6641746, true);
            text.setTextAlign(Paint.Align.CENTER);
            if (optInt <= 0) {
                str = "—";
            } else if (i2 != 0) {
                str = String.valueOf(optInt);
            } else {
                str = "#" + optInt;
            }
            canvas.drawText(str, MpHq.dp(context, 22.0f), f + MpHq.dp(context, 5.0f), text);
            JSONObject jSONObject = this.pr;
            float dp = MpHq.dp(context, 60.0f);
            float dp2 = MpHq.dp(context, 15.0f);
            if (i2 == 0) {
                i2 = MpLobby.tint(rankColor, 204);
            }
            MpHq.drawAvatar(canvas, context, jSONObject, dp, f, dp2, i2, this.p);
            MpHq.drawRank(canvas, MpHq.dp(context, 73.0f), f + MpHq.dp(context, 10.0f), MpHq.dp(context, 6.5f), max, this.p);
            float dp3 = MpHq.dp(context, 88.0f);
            float dp4 = width - MpHq.dp(context, 150.0f);
            JSONObject jSONObject2 = this.pr;
            JSONObject optJSONObject = jSONObject2 == null ? null : jSONObject2.optJSONObject("clan");
            String str3 = "";
            if (optJSONObject != null) {
                str2 = "[" + optJSONObject.optString("tag") + "] ";
            } else {
                str2 = "";
            }
            JSONObject jSONObject3 = this.pr;
            String str4 = str2 + (jSONObject3 == null ? "" : jSONObject3.optString("nick")) + (this.mine ? "  (ВЫ)" : "");
            Paint text2 = MpHq.text(context, 13.0f, HubViews.nickColor(this.pr, -1511694), true);
            float f2 = dp4 - dp3;
            MpLobby.shrink(text2, str4, f2);
            canvas.drawText(str4, dp3, f - MpHq.dp(context, 2.0f), text2);
            String titleOf = HubViews.titleOf(this.pr);
            String upperCase = MpHq.rankTitle(max).toUpperCase(SocialViews.RU);
            if (titleOf != null) {
                str3 = "  ·  " + titleOf;
            }
            String str5 = upperCase + str3;
            Paint text3 = MpHq.text(context, 9.5f, rankColor, true);
            MpLobby.shrink(text3, str5, f2);
            canvas.drawText(str5, dp3, MpHq.dp(context, 12.0f) + f, text3);
            Paint text4 = MpHq.text(context, 15.0f, -1511694, true);
            text4.setTextAlign(Paint.Align.RIGHT);
            canvas.drawText(MpHq.num(this.e.optLong("v")), width - MpHq.dp(context, 12.0f), f - MpHq.dp(context, 1.0f), text4);
            Paint text5 = MpHq.text(context, 9.0f, -6641746, true);
            text5.setTextAlign(Paint.Align.RIGHT);
            canvas.drawText("У/С " + MpHq.kd(this.e.optLong("kills"), this.e.optLong("deaths")) + "  ·  ПОБЕД " + this.e.optInt("wins") + "  ·  БОЁВ " + this.e.optInt("matches"), width - MpHq.dp(context, 12.0f), MpHq.dp(context, 12.0f) + f, text5);
        }
    }

    static final class BattleStrip extends View {
        String cta;
        int fighting;
        JSONObject mp;
        private final Paint p;
        String sub;
        private final long t0;

        BattleStrip(Context context) {
            super(context);
            this.fighting = -1;
            this.p = new Paint(1);
            this.t0 = SystemClock.uptimeMillis();
            setClickable(true);
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float f;
            String str;
            Context context = getContext();
            float width = getWidth();
            float height = getHeight();
            JSONObject jSONObject = this.mp;
            long optLong = jSONObject == null ? 0L : jSONObject.optLong("points");
            int rankOf = MpHq.rankOf(optLong);
            int rankColor = MpHq.rankColor(rankOf);
            MpHq.plate(canvas, width, height, rankColor, this.p);
            float min = Math.min(0.34f * height, MpHq.dp(context, 20.0f));
            float dp = min + MpHq.dp(context, 10.0f);
            float f2 = height / 2.0f;
            float f3 = min * 1.7f;
            this.p.setShader(new RadialGradient(dp, f2, f3, MpLobby.tint(rankColor, Math.round(((float) ((Math.sin((SystemClock.uptimeMillis() - this.t0) / 600.0d) * 0.5d) + 0.5d)) * 48.0f) + 40), MpLobby.tint(rankColor, 0), Shader.TileMode.CLAMP));
            canvas.drawCircle(dp, f2, f3, this.p);
            this.p.setShader(null);
            MpHq.drawRank(canvas, dp, f2, (rankOf >= 5 ? 0.78f : 1.0f) * min, rankOf, this.p);
            float dp2 = dp + min + MpHq.dp(context, 10.0f);
            float dp3 = width - MpHq.dp(context, 10.0f);
            if (this.cta != null) {
                Paint text = MpHq.text(context, 10.5f, -1511694, true);
                text.setLetterSpacing(0.12f);
                text.setTextAlign(Paint.Align.RIGHT);
                f = text.measureText(this.cta) + MpHq.dp(context, 8.0f);
                float f4 = height * 0.42f;
                canvas.drawText(this.cta, dp3, f4, text);
                if (this.fighting > 0) {
                    Paint text2 = MpHq.text(context, 8.5f, -8397946, true);
                    text2.setTextAlign(Paint.Align.RIGHT);
                    canvas.drawText("● " + this.fighting + " В БОЮ", dp3, f4 + MpHq.dp(context, 13.0f), text2);
                }
            } else {
                f = 0.0f;
            }
            float f5 = (dp3 - dp2) - f;
            Paint text3 = MpHq.text(context, 8.0f, -6641746, true);
            text3.setLetterSpacing(0.16f);
            MpLobby.shrink(text3, "СЕТЕВЫЕ БОИ · ЗВАНИЕ", f5);
            float f6 = height * 0.26f;
            canvas.drawText("СЕТЕВЫЕ БОИ · ЗВАНИЕ", dp2, f6, text3);
            Paint text4 = MpHq.text(context, 14.0f, rankColor, true);
            String upperCase = MpHq.rankTitle(rankOf).toUpperCase(SocialViews.RU);
            if (optLong > 0) {
                str = "  ·  " + MpHq.num(optLong) + " ОЧК.";
            } else {
                str = "";
            }
            String str2 = upperCase + str;
            MpLobby.shrink(text4, str2, f5);
            canvas.drawText(str2, dp2, MpHq.dp(context, 16.0f) + f6, text4);
            float dp4 = MpHq.dp(context, 22.0f) + f6;
            float dp5 = MpHq.dp(context, 3.5f);
            this.p.setColor(1090519039);
            float f7 = dp5 + dp4;
            canvas.drawRect(dp2, dp4, dp2 + f5, f7, this.p);
            float f8 = rankOf + 1 < MpHq.RANK_FROM.length ? (optLong - MpHq.RANK_FROM[rankOf]) / (MpHq.RANK_FROM[r1] - MpHq.RANK_FROM[rankOf]) : 1.0f;
            this.p.setColor(rankColor);
            canvas.drawRect(dp2, dp4, dp2 + (Math.max(0.02f, Math.min(1.0f, f8)) * f5), f7, this.p);
            String str3 = this.sub;
            if (str3 == null) {
                JSONObject jSONObject2 = this.mp;
                if (jSONObject2 == null || jSONObject2.optInt("matches") == 0) {
                    str3 = "СЫГРАЙТЕ БОЙ — ПОЛУЧИТЕ ЗВАНИЕ";
                } else {
                    str3 = "БОЁВ " + this.mp.optInt("matches") + " · ПОБЕД " + this.mp.optInt("wins") + " · У/С " + MpHq.kd(this.mp.optLong("kills"), this.mp.optLong("deaths"));
                }
            }
            Paint text5 = MpHq.text(context, 9.0f, -1511694, true);
            MpLobby.shrink(text5, str3, f5);
            canvas.drawText(str3, dp2, MpHq.dp(context, 12.0f) + f7, text5);
            if (rankOf >= 4 || this.fighting > 0) {
                postInvalidateDelayed(60L);
            }
        }
    }

    static final class ResultView extends View {
        private final long after;
        private final long before;
        private final JSONObject last;
        private final Paint p;
        private final int r0;
        private final int r1;
        private final long t0;

        ResultView(Context context, JSONObject jSONObject, long j) {
            super(context);
            this.p = new Paint(1);
            this.t0 = SystemClock.uptimeMillis();
            this.last = jSONObject;
            this.after = j;
            long max = Math.max(0L, j - jSONObject.optLong("points"));
            this.before = max;
            this.r0 = MpHq.rankOf(max);
            this.r1 = MpHq.rankOf(j);
        }

        /* JADX WARN: Removed duplicated region for block: B:30:0x02eb  */
        /* JADX WARN: Removed duplicated region for block: B:37:0x0374  */
        /* JADX WARN: Removed duplicated region for block: B:40:0x0422  */
        /* JADX WARN: Removed duplicated region for block: B:43:0x0431  */
        /* JADX WARN: Removed duplicated region for block: B:46:0x048a  */
        /* JADX WARN: Removed duplicated region for block: B:54:0x0512  */
        /* JADX WARN: Removed duplicated region for block: B:57:? A[RETURN, SYNTHETIC] */
        /* JADX WARN: Removed duplicated region for block: B:58:0x04b5  */
        /* JADX WARN: Removed duplicated region for block: B:59:0x0437  */
        /* JADX WARN: Removed duplicated region for block: B:60:0x0428  */
        /* JADX WARN: Removed duplicated region for block: B:61:0x0378  */
        /* JADX WARN: Removed duplicated region for block: B:63:0x02fd  */
        @Override // android.view.View
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        protected void onDraw(android.graphics.Canvas r38) {
            /*
                Method dump skipped, instructions count: 1304
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: ru.stalker.anomaly.MpHq.ResultView.onDraw(android.graphics.Canvas):void");
        }
    }
}
