package ru.stalker.anomaly;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapShader;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.ColorMatrix;
import android.graphics.ColorMatrixColorFilter;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.RadialGradient;
import android.graphics.Shader;
import android.os.SystemClock;
import android.view.View;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.HashMap;
import java.util.Locale;
import org.json.JSONArray;
import org.json.JSONObject;

/* loaded from: classes.dex */
final class Legends {
    static final String BLOODSUCKER = "bloodsucker";
    static final String BURER = "burer";
    static final String CONTROLLER = "controller";
    static final String PSEUDOGIANT = "pseudogiant";
    static final String[] KINDS = {BLOODSUCKER, BURER, CONTROLLER, PSEUDOGIANT};
    private static final HashMap<String, Bitmap> faces = new HashMap<>();

    private Legends() {
    }

    static String kind(JSONObject jSONObject) {
        return jSONObject == null ? BLOODSUCKER : norm(jSONObject.optString("kind"));
    }

    static String norm(String str) {
        if (str == null) {
            return BLOODSUCKER;
        }
        for (String str2 : KINDS) {
            if (str2.equals(str)) {
                return str2;
            }
        }
        return BLOODSUCKER;
    }

    static String name(String str) {
        String norm = norm(str);
        norm.hashCode();
        switch (norm) {
            case "burer":
                return "бюрер";
            case "controller":
                return "контролёр";
            case "pseudogiant":
                return "псевдогигант";
            default:
                return "кровосос";
        }
    }

    static String gen(String str) {
        return name(str) + "а";
    }

    static String cap(String str) {
        String name = name(str);
        return name.substring(0, 1).toUpperCase(Locale.ROOT) + name.substring(1);
    }

    static String up(String str) {
        return name(str).toUpperCase(new Locale("ru"));
    }

    static String sign(String str) {
        String norm = norm(str);
        norm.hashCode();
        switch (norm) {
            case "burer":
                return "Летят ящики, оружие рвёт из рук — это он";
            case "controller":
                return "Темнеет в глазах, голова раскалывается — это он";
            case "pseudogiant":
                return "Земля дрожит под ногами — это он";
            default:
                return "Красный свет — это он";
        }
    }

    static int color(String str) {
        String norm = norm(str);
        norm.hashCode();
        switch (norm) {
            case "burer":
                return -2064850;
            case "controller":
                return -2058404;
            case "pseudogiant":
                return -2521791;
            default:
                return -1756629;
        }
    }

    static String victims(int i) {
        if (i <= 0) {
            return "";
        }
        return "на счету " + i + " " + ShopPage.plural(i, "сталкер", "сталкера", "сталкеров");
    }

    static String victimsShort(int i) {
        return i + " " + ShopPage.plural(i, "жертва", "жертвы", "жертв");
    }

    static String faceRes(String str) {
        String norm = norm(str);
        if (BLOODSUCKER.equals(norm)) {
            return "sc_legend_face";
        }
        return "sc_legend_" + norm;
    }

    static Bitmap face(Context context, String str) {
        String norm = norm(str);
        HashMap<String, Bitmap> hashMap = faces;
        synchronized (hashMap) {
            if (hashMap.containsKey(norm)) {
                return hashMap.get(norm);
            }
            Bitmap res = SocialArt.res(context, faceRes(norm));
            if (res == null) {
                res = SocialArt.mutant(context, PSEUDOGIANT.equals(norm) ? "giant" : norm);
            }
            if (res == null) {
                res = SocialArt.res(context, "sc_legend_face");
            }
            synchronized (hashMap) {
                hashMap.put(norm, res);
            }
            return res;
        }
    }

    static final class Faces {
        private final Context c;
        private final HashMap<String, BitmapShader> shaders = new HashMap<>();
        private final Matrix m = new Matrix();

        Faces(Context context) {
            this.c = context;
        }

        void draw(Canvas canvas, Paint paint, String str, float f, float f2, float f3, int i, ColorFilter colorFilter) {
            String norm = Legends.norm(str);
            Bitmap face = Legends.face(this.c, norm);
            if (face == null) {
                return;
            }
            BitmapShader bitmapShader = this.shaders.get(norm);
            if (bitmapShader == null) {
                bitmapShader = new BitmapShader(face, Shader.TileMode.CLAMP, Shader.TileMode.CLAMP);
                this.shaders.put(norm, bitmapShader);
            }
            float min = ((f3 * 2.0f) / Math.min(face.getWidth(), face.getHeight())) * 1.25f;
            this.m.setScale(min, min);
            this.m.postTranslate(f - ((face.getWidth() * min) / 2.0f), f2 - ((face.getHeight() * min) * 0.42f));
            bitmapShader.setLocalMatrix(this.m);
            Paint.Style style = paint.getStyle();
            paint.setStyle(Paint.Style.FILL);
            paint.setShader(bitmapShader);
            paint.setColorFilter(colorFilter);
            paint.setAlpha(i);
            canvas.drawCircle(f, f2, f3, paint);
            paint.setShader(null);
            paint.setColorFilter(null);
            paint.setAlpha(255);
            paint.setStyle(style);
        }
    }

    static String nickOf(JSONObject jSONObject, String str) {
        if (jSONObject == null) {
            return "";
        }
        JSONObject optJSONObject = jSONObject.optJSONObject(str);
        if (optJSONObject != null) {
            return optJSONObject.optString("nick");
        }
        Object opt = jSONObject.opt(str);
        return opt instanceof String ? (String) opt : "";
    }

    static String hm(long j) {
        return new SimpleDateFormat("HH:mm", Locale.ROOT).format(new Date(j));
    }

    static String dayHm(long j) {
        return new SimpleDateFormat("dd.MM HH:mm", Locale.ROOT).format(new Date(j));
    }

    static String life(long j) {
        long max = Math.max(1L, Math.round(j / 60000.0d));
        if (max < 60) {
            return max + " мин";
        }
        long j2 = max / 60;
        if (j2 < 24) {
            long j3 = max % 60;
            if (j3 > 0) {
                return j2 + " ч " + j3 + " мин";
            }
            return j2 + " ч";
        }
        long j4 = j2 / 24;
        long j5 = j2 % 24;
        if (j5 <= 0) {
            return j4 + " дн";
        }
        return j4 + " дн " + j5 + " ч";
    }

    static JSONObject nextSlot(JSONObject jSONObject, long j) {
        JSONObject jSONObject2 = null;
        JSONArray optJSONArray = jSONObject == null ? null : jSONObject.optJSONArray("slots");
        for (int i = 0; optJSONArray != null && i < optJSONArray.length(); i++) {
            JSONObject optJSONObject = optJSONArray.optJSONObject(i);
            if (optJSONObject != null && "planned".equals(optJSONObject.optString("state")) && optJSONObject.optLong("at") > j && (jSONObject2 == null || optJSONObject.optLong("at") < jSONObject2.optLong("at"))) {
                jSONObject2 = optJSONObject;
            }
        }
        return jSONObject2;
    }

    static final class FaceView extends View {
        static final int ALIVE = 0;
        static final int DEAD = 1;
        static final int IDLE = 2;
        private final Faces faces;
        private final ColorMatrixColorFilter grey;
        final String kind;
        private final Paint p;
        final int state;
        final int victims;

        FaceView(Context context, String str, int i, int i2) {
            super(context);
            this.p = new Paint(3);
            this.faces = new Faces(context);
            this.kind = Legends.norm(str);
            this.state = i;
            this.victims = i2;
            ColorMatrix colorMatrix = new ColorMatrix();
            colorMatrix.setSaturation(0.1f);
            this.grey = new ColorMatrixColorFilter(colorMatrix);
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float width = getWidth();
            float height = getHeight();
            float min = Math.min(width, height) * 0.38f;
            float f = width / 2.0f;
            float f2 = height / 2.0f;
            float f3 = getResources().getDisplayMetrics().density;
            float sin = this.state == 0 ? (((float) Math.sin(SystemClock.uptimeMillis() * 0.005d)) * 0.45f) + 0.55f : 0.5f;
            int i = this.state;
            int i2 = i == 1 ? -21142 : i == 0 ? -42428 : -5003122;
            if (i == 0) {
                this.p.setStyle(Paint.Style.FILL);
                float f4 = min * 1.3f;
                this.p.setShader(new RadialGradient(f, f2, f4, (Math.round(160.0f * sin) << 24) | (Legends.color(this.kind) & 16777215), 0, Shader.TileMode.CLAMP));
                canvas.drawCircle(f, f2, f4, this.p);
                this.p.setShader(null);
            }
            Faces faces = this.faces;
            Paint paint = this.p;
            ColorMatrixColorFilter colorMatrixColorFilter = null;
            String str = this.kind;
            int i3 = this.state;
            int i4 = i3 == 1 ? 200 : 255;
            if (i3 == 1) {
                colorMatrixColorFilter = this.grey;
            }
            faces.draw(canvas, paint, str, f, f2, min, i4, colorMatrixColorFilter);
            Canvas canvas2 = canvas;
            this.p.setStyle(Paint.Style.STROKE);
            this.p.setStrokeWidth(Math.max(1.5f, 0.07f * min));
            Paint paint2 = this.p;
            if (this.state == 0) {
                i2 = (Math.round(sin * 255.0f) << 24) | (i2 & 16777215);
            }
            paint2.setColor(i2);
            canvas2.drawCircle(f, f2, min, this.p);
            if (this.state == 1) {
                float f5 = min * 0.5f;
                this.p.setStrokeWidth(Math.max(1.5f, 0.08f * min));
                this.p.setColor(-855659158);
                float f6 = f - f5;
                float f7 = f2 - f5;
                float f8 = f + f5;
                float f9 = f2 + f5;
                canvas2.drawLine(f6, f7, f8, f9, this.p);
                canvas2 = canvas;
                canvas2.drawLine(f6, f9, f8, f7, this.p);
            }
            if (this.victims > 0) {
                float max = Math.max(7.0f * f3, 0.32f * min);
                float f10 = f + (0.78f * min);
                float f11 = f2 - (min * 0.74f);
                this.p.setStyle(Paint.Style.FILL);
                this.p.setColor(-4709604);
                canvas2.drawCircle(f10, f11, max, this.p);
                this.p.setStyle(Paint.Style.STROKE);
                this.p.setStrokeWidth(Math.max(1.0f, f3));
                this.p.setColor(-15595512);
                canvas2.drawCircle(f10, f11, max, this.p);
                this.p.setStyle(Paint.Style.FILL);
                this.p.setColor(-3360);
                this.p.setTypeface(SocialArt.COND);
                this.p.setTextAlign(Paint.Align.CENTER);
                this.p.setTextSize(1.15f * max);
                int i5 = this.victims;
                canvas2.drawText(i5 > 99 ? "99+" : String.valueOf(i5), f10, f11 + (max * 0.4f), this.p);
            }
            if (this.state == 0) {
                postInvalidateDelayed(60L);
            }
        }
    }
}
