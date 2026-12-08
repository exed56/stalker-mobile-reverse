package ru.stalker.anomaly;

import android.app.AlertDialog;
import android.app.Dialog;
import android.content.Context;
import android.content.DialogInterface;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RadialGradient;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.text.TextUtils;
import android.util.DisplayMetrics;
import android.view.KeyEvent;
import android.view.View;
import android.view.Window;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.HorizontalScrollView;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import java.text.SimpleDateFormat;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Calendar;
import java.util.Collections;
import java.util.Comparator;
import java.util.Date;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.TimeZone;
import java.util.function.LongConsumer;
import org.json.JSONArray;
import org.json.JSONObject;
import ru.stalker.anomaly.ShopApi;
import ru.stalker.anomaly.SocialViews;
import ru.stalker.anomaly.WarPage;

/* loaded from: classes.dex */
final class WarPage {
    static final int AMBER = -749248;
    static final int ASH = -7433061;
    static final int BONE = -1185572;
    static final int DIM = -9735816;
    static final int EMBER = -38356;
    static final int FOE = -44729;
    static final int FRIEND = -11544948;
    static final int GLASS_BOT = -267842544;
    static final int GLASS_TOP = -267117789;
    private static final int GOLD = -11174;
    static final int HEART = -12589358;
    static final int LINE = 822083583;
    private static final int MATCH = -1;
    private static final int WRAP = -2;
    private final Bridge b;
    private JSONObject cb;
    private final Context ctx;
    private View gatherRoot;
    private JSONObject home;
    private int mercTab;
    private String shopTab;
    private int waitTries;
    static final String[] SERVER = {"koltso", "serdce", "trofei"};
    static final String[] PHONE = {"peredel", "shturm", "lihoradka", "vybros"};
    private static final String[][] BOARDS = {new String[]{"rating", "Рейтинг"}, new String[]{"clans", "Кланы онлайн"}, new String[]{"cb_clans", "Кланы битв"}, new String[]{"cb_fighters", "Бойцы битв"}, new String[]{"survived", "Кольцо"}, new String[]{"kamen", "Камень"}, new String[]{"deliveries", "Доставки"}, new String[]{"trophies", "Трофеи"}, new String[]{"kd", "У/С"}, new String[]{"hs", "В голову"}, new String[]{"mvp", "Лучшие"}};
    private final Handler ui = new Handler(Looper.getMainLooper());
    private final boolean playable = false;
    private int sideTab = MATCH;

    interface Bridge {
        void error(String str, Runnable runnable);

        void get(String str, Callback callback);

        void go(Runnable runnable);

        void loading(String str);

        String me();

        JSONObject myClan();

        void openClan(String str);

        void post(String str, JSONObject jSONObject, Callback callback);

        void show(View view);

        void startRoom(JSONObject jSONObject);

        void toast(String str);
    }

    interface Callback {
        void done(ShopApi.Reply reply);
    }

    interface Pick {
        void on(int i);
    }

    interface PickS {
        void on(String str);
    }

    WarPage(Context context, Bridge bridge) {
        this.ctx = context;
        this.b = bridge;
    }

    static int accent(String str) {
        if (str == null) {
            str = "";
        }
        str.hashCode();
        switch (str) {
            case "koltso":
                return EMBER;
            case "serdce":
                return HEART;
            case "shturm":
                return -9459457;
            case "trofei":
                return AMBER;
            case "vybros":
                return -16244;
            case "peredel":
                return -7353494;
            case "lihoradka":
                return -36952;
            default:
                return -1465494;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int px(float f) {
        return Math.round(SocialArt.dp(this.ctx, f));
    }

    private TextView text(String str, float f, int i, boolean z) {
        TextView textView = new TextView(this.ctx);
        textView.setText(str);
        textView.setTextSize(2, f);
        textView.setTextColor(i);
        textView.setTypeface(z ? SocialArt.COND : SocialArt.COND_REG);
        textView.setIncludeFontPadding(false);
        return textView;
    }

    private LinearLayout col() {
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        return linearLayout;
    }

    private LinearLayout row() {
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        return linearLayout;
    }

    private LinearLayout.LayoutParams full(int i) {
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(MATCH, WRAP);
        layoutParams.topMargin = px(i);
        return layoutParams;
    }

    final class Glass extends Drawable {
        private final int accent;
        private final Paint p;
        private final RectF r;
        private final boolean solid;

        @Override // android.graphics.drawable.Drawable
        public int getOpacity() {
            return -3;
        }

        @Override // android.graphics.drawable.Drawable
        public void setAlpha(int i) {
        }

        @Override // android.graphics.drawable.Drawable
        public void setColorFilter(ColorFilter colorFilter) {
        }

        Glass(WarPage warPage, int i) {
            this(i, false);
        }

        Glass(int i, boolean z) {
            this.p = new Paint(1);
            this.r = new RectF();
            this.accent = i;
            this.solid = z;
        }

        @Override // android.graphics.drawable.Drawable
        public void draw(Canvas canvas) {
            Rect bounds = getBounds();
            this.r.set(bounds);
            float px = WarPage.this.px(6.0f);
            this.p.setStyle(Paint.Style.FILL);
            Paint paint = this.p;
            float f = bounds.top;
            float f2 = bounds.bottom;
            boolean z = this.solid;
            paint.setShader(new LinearGradient(0.0f, f, 0.0f, f2, z ? -15459549 : WarPage.GLASS_TOP, z ? -16184304 : WarPage.GLASS_BOT, Shader.TileMode.CLAMP));
            canvas.drawRoundRect(this.r, px, px, this.p);
            this.p.setShader(null);
            this.p.setStyle(Paint.Style.STROKE);
            this.p.setStrokeWidth(WarPage.this.px(1.0f));
            this.p.setColor(WarPage.LINE);
            this.r.inset(WarPage.this.px(0.5f), WarPage.this.px(0.5f));
            canvas.drawRoundRect(this.r, px, px, this.p);
            if (this.accent != 0) {
                this.p.setStyle(Paint.Style.FILL);
                this.p.setShader(new LinearGradient(bounds.left, 0.0f, bounds.right, 0.0f, new int[]{0, this.accent, 0}, (float[]) null, Shader.TileMode.CLAMP));
                canvas.drawRect(bounds.left + px, bounds.top, bounds.right - px, bounds.top + WarPage.this.px(2.0f), this.p);
                this.p.setShader(null);
            }
        }
    }

    private TextView button(String str, final int i, final boolean z, View.OnClickListener onClickListener) {
        TextView text = text(str, z ? 15.0f : 13.0f, z ? -16118512 : BONE, true);
        text.setGravity(17);
        text.setLetterSpacing(0.06f);
        text.setSingleLine(true);
        text.setEllipsize(TextUtils.TruncateAt.END);
        text.setPadding(px(10.0f), px(z ? 11.0f : 8.0f), px(10.0f), px(z ? 11.0f : 8.0f));
        text.setBackground(new Drawable() { // from class: ru.stalker.anomaly.WarPage.1
            private final Paint p = new Paint(1);
            private final RectF r = new RectF();

            @Override // android.graphics.drawable.Drawable
            public int getOpacity() {
                return -3;
            }

            @Override // android.graphics.drawable.Drawable
            public void setAlpha(int i2) {
            }

            @Override // android.graphics.drawable.Drawable
            public void setColorFilter(ColorFilter colorFilter) {
            }

            @Override // android.graphics.drawable.Drawable
            public void draw(Canvas canvas) {
                this.r.set(getBounds());
                this.r.inset(WarPage.this.px(1.0f), WarPage.this.px(1.0f));
                float px = WarPage.this.px(4.0f);
                if (z) {
                    this.p.setStyle(Paint.Style.FILL);
                    Paint paint = this.p;
                    float f = this.r.top;
                    float f2 = this.r.bottom;
                    int i2 = i;
                    paint.setShader(new LinearGradient(0.0f, f, 0.0f, f2, i2, WarPage.darker(i2), Shader.TileMode.CLAMP));
                    canvas.drawRoundRect(this.r, px, px, this.p);
                    this.p.setShader(null);
                    return;
                }
                this.p.setStyle(Paint.Style.FILL);
                this.p.setColor(-1073083119);
                canvas.drawRoundRect(this.r, px, px, this.p);
                this.p.setStyle(Paint.Style.STROKE);
                this.p.setStrokeWidth(WarPage.this.px(1.2f));
                this.p.setColor(i);
                canvas.drawRoundRect(this.r, px, px, this.p);
            }
        });
        text.setOnClickListener(onClickListener);
        return text;
    }

    static int darker(int i) {
        int i2 = (i >> 16) & 255;
        int i3 = (i >> 8) & 255;
        return (((i & 255) * 6) / 10) | (((i2 * 6) / 10) << 16) | (-16777216) | (((i3 * 6) / 10) << 8);
    }

    private static int parseColor(String str, int i) {
        if (str != null) {
            try {
                if (!str.isEmpty()) {
                    return Integer.parseInt(str.replace("#", ""), 16) | (-16777216);
                }
            } catch (NumberFormatException unused) {
            }
        }
        return i;
    }

    private View head(String str, String str2, int i) {
        LinearLayout row = row();
        View view = new View(this.ctx);
        view.setBackgroundColor(i);
        row.addView(view, new LinearLayout.LayoutParams(px(3.0f), px(16.0f)));
        TextView text = text(str.toUpperCase(Locale.ROOT), 15.0f, BONE, true);
        text.setLetterSpacing(0.08f);
        text.setPadding(px(8.0f), 0, 0, 0);
        text.setSingleLine(true);
        row.addView(text, new LinearLayout.LayoutParams(WRAP, WRAP));
        row.setPadding(0, px(14.0f), 0, px(6.0f));
        if (str2 == null) {
            return row;
        }
        if (str2.length() <= 22) {
            TextView text2 = text(str2, 11.5f, ASH, false);
            text2.setSingleLine(true);
            text2.setEllipsize(TextUtils.TruncateAt.END);
            text2.setGravity(8388613);
            text2.setPadding(px(8.0f), 0, 0, 0);
            row.addView(text2, new LinearLayout.LayoutParams(0, WRAP, 1.0f));
            return row;
        }
        LinearLayout col = col();
        row.setPadding(0, 0, 0, 0);
        col.addView(row);
        TextView text3 = text(str2, 11.5f, ASH, false);
        text3.setPadding(px(11.0f), px(3.0f), 0, 0);
        col.addView(text3);
        col.setPadding(0, px(14.0f), 0, px(6.0f));
        return col;
    }

    private View bar(final float f, final int i, int i2) {
        View view = new View(this.ctx) { // from class: ru.stalker.anomaly.WarPage.2
            private final Paint p = new Paint(1);
            private final RectF r = new RectF();

            @Override // android.view.View
            protected void onDraw(Canvas canvas) {
                this.r.set(0.0f, 0.0f, getWidth(), getHeight());
                this.p.setColor(WarPage.LINE);
                canvas.drawRoundRect(this.r, getHeight() / 2.0f, getHeight() / 2.0f, this.p);
                this.r.right = getWidth() * Math.max(0.0f, Math.min(1.0f, f));
                this.p.setShader(new LinearGradient(0.0f, 0.0f, Math.max(1.0f, this.r.right), 0.0f, WarPage.darker(i), i, Shader.TileMode.CLAMP));
                canvas.drawRoundRect(this.r, getHeight() / 2.0f, getHeight() / 2.0f, this.p);
                this.p.setShader(null);
            }
        };
        view.setLayoutParams(new LinearLayout.LayoutParams(MATCH, px(i2)));
        return view;
    }

    private View medal(final int i, final String str, int i2) {
        View view = new View(this.ctx) { // from class: ru.stalker.anomaly.WarPage.3
            private final Paint p = new Paint(1);
            private final Paint tp = new Paint(1);
            private final Path pa = new Path();

            @Override // android.view.View
            protected void onDraw(Canvas canvas) {
                float width = getWidth();
                float height = getHeight();
                float f = width / 2.0f;
                float f2 = height / 2.0f;
                float min = (Math.min(width, height) / 2.0f) - WarPage.this.px(3.0f);
                float f3 = min * 1.4f;
                this.p.setShader(new RadialGradient(f, f2, f3, 1711276032 | (i & 16777215), 0, Shader.TileMode.CLAMP));
                canvas.drawCircle(f, f2, f3, this.p);
                this.p.setShader(null);
                this.pa.reset();
                for (int i3 = 0; i3 < 6; i3++) {
                    double d = (i3 * 1.0471975511965976d) - 1.5707963267948966d;
                    float cos = (((float) Math.cos(d)) * min) + f;
                    float sin = (((float) Math.sin(d)) * min) + f2;
                    if (i3 == 0) {
                        this.pa.moveTo(cos, sin);
                    } else {
                        this.pa.lineTo(cos, sin);
                    }
                }
                this.pa.close();
                this.p.setStyle(Paint.Style.FILL);
                Paint paint = this.p;
                int i4 = i;
                paint.setShader(new LinearGradient(0.0f, f2 - min, 0.0f, f2 + min, i4, WarPage.darker(WarPage.darker(i4)), Shader.TileMode.CLAMP));
                canvas.drawPath(this.pa, this.p);
                this.p.setShader(null);
                this.p.setStyle(Paint.Style.STROKE);
                this.p.setStrokeWidth(WarPage.this.px(1.5f));
                this.p.setColor(-855638017);
                canvas.drawPath(this.pa, this.p);
                this.p.setStyle(Paint.Style.FILL);
                this.tp.setTypeface(SocialArt.COND);
                this.tp.setTextAlign(Paint.Align.CENTER);
                this.tp.setColor(-16118512);
                this.tp.setTextSize(0.62f * min);
                canvas.drawText(str, f, f2 + (min * 0.22f), this.tp);
            }
        };
        float f = i2;
        view.setLayoutParams(new LinearLayout.LayoutParams(px(f), px(f)));
        return view;
    }

    private Drawable modeArt(final String str, final int i) {
        final Bitmap res = SocialArt.res(this.ctx, "wb_mode_" + str);
        final int indexOf = Arrays.asList(PHONE).indexOf(str);
        Bitmap bitmap = null;
        final Bitmap res2 = (res != null || indexOf < 0) ? null : SocialArt.res(this.ctx, "cb_hero");
        if (res2 != null) {
            bitmap = SocialArt.res(this.ctx, "cb_b_variant_" + str);
        }
        final Bitmap bitmap2 = bitmap;
        return new Drawable() { // from class: ru.stalker.anomaly.WarPage.4
            private final Paint p = new Paint(3);

            @Override // android.graphics.drawable.Drawable
            public int getOpacity() {
                return -3;
            }

            @Override // android.graphics.drawable.Drawable
            public void setAlpha(int i2) {
            }

            @Override // android.graphics.drawable.Drawable
            public void setColorFilter(ColorFilter colorFilter) {
            }

            @Override // android.graphics.drawable.Drawable
            public void draw(Canvas canvas) {
                int i2;
                Rect bounds = getBounds();
                RectF rectF = new RectF(bounds);
                float px = WarPage.this.px(6.0f);
                canvas.save();
                Path path = new Path();
                path.addRoundRect(rectF, px, px, Path.Direction.CW);
                canvas.clipPath(path);
                int i3 = 16777215;
                if (res != null) {
                    float max = Math.max(bounds.width() / res.getWidth(), bounds.height() / res.getHeight());
                    float height = (res.getHeight() * max) / 2.0f;
                    canvas.drawBitmap(res, (Rect) null, new RectF(bounds.right - (res.getWidth() * max), bounds.centerY() - height, bounds.right, bounds.centerY() + height), this.p);
                } else if (res2 != null) {
                    float max2 = Math.max(bounds.width() / res2.getWidth(), bounds.height() / res2.getHeight()) * 1.5f;
                    float width = res2.getWidth() * max2;
                    float height2 = res2.getHeight() * max2;
                    float width2 = bounds.left - ((width - bounds.width()) * (((indexOf * 0.7f) / 3.0f) + 0.15f));
                    float f = height2 / 2.0f;
                    canvas.drawBitmap(res2, (Rect) null, new RectF(width2, bounds.centerY() - f, width + width2, bounds.centerY() + f), this.p);
                    this.p.setColor((i & 16777215) | 570425344);
                    canvas.drawRect(bounds, this.p);
                    if (bitmap2 != null) {
                        float min = Math.min(bounds.height() * 0.62f, bounds.width() * 0.62f);
                        RectF rectF2 = new RectF((bounds.right - min) - WarPage.this.px(2.0f), bounds.centerY() - (0.62f * min), bounds.right - WarPage.this.px(2.0f), bounds.centerY() + (min * 0.38f));
                        this.p.setAlpha(170);
                        canvas.drawBitmap(bitmap2, (Rect) null, rectF2, this.p);
                        this.p.setAlpha(255);
                    }
                } else {
                    this.p.setShader(new LinearGradient(0.0f, bounds.top, 0.0f, bounds.bottom, -15722464, -16381941, Shader.TileMode.CLAMP));
                    canvas.drawRect(bounds, this.p);
                    this.p.setShader(null);
                    float f2 = 0.6f;
                    float height3 = bounds.right - (bounds.height() * 0.6f);
                    float centerY = bounds.centerY();
                    this.p.setShader(new RadialGradient(height3, centerY, bounds.height(), (i & 16777215) | 1426063360, 0, Shader.TileMode.CLAMP));
                    canvas.drawCircle(height3, centerY, bounds.height(), this.p);
                    this.p.setShader(null);
                    this.p.setStyle(Paint.Style.STROKE);
                    this.p.setColor((i & 16777215) | (-1442840576));
                    this.p.setStrokeWidth(WarPage.this.px(2.0f));
                    float height4 = bounds.height() * 0.32f;
                    if ("koltso".equals(str)) {
                        for (int i4 = 1; i4 <= 3; i4++) {
                            canvas.drawCircle(height3, centerY, i4 * height4 * 0.7f, this.p);
                        }
                    } else {
                        int i5 = 0;
                        if ("serdce".equals(str)) {
                            Path path2 = new Path();
                            path2.moveTo(height3, centerY - height4);
                            float f3 = height4 * 0.7f;
                            path2.lineTo(height3 + f3, centerY);
                            path2.lineTo(height3, centerY + height4);
                            path2.lineTo(height3 - f3, centerY);
                            path2.close();
                            canvas.drawPath(path2, this.p);
                            int i6 = 0;
                            while (i6 < 8) {
                                double d = i6 * 0.7853981633974483d;
                                canvas.drawLine((((float) Math.cos(d)) * height4 * 1.2f) + height3, (((float) Math.sin(d)) * height4 * 1.2f) + centerY, (((float) Math.cos(d)) * height4 * 1.7f) + height3, centerY + (((float) Math.sin(d)) * height4 * 1.7f), this.p);
                                i6++;
                                i3 = i3;
                            }
                        } else {
                            i2 = 16777215;
                            while (i5 < 5) {
                                float f4 = (height3 - height4) + ((i5 % 3) * height4 * 0.9f);
                                float f5 = (centerY - (height4 * f2)) + ((i5 / 3) * height4);
                                float f6 = 0.22f * height4;
                                float f7 = 0.35f * height4;
                                canvas.drawRoundRect(new RectF(f4 - f6, f5 - f7, f4 + f6, f5 + f7), WarPage.this.px(2.0f), WarPage.this.px(2.0f), this.p);
                                i5++;
                                f2 = 0.6f;
                            }
                            this.p.setStyle(Paint.Style.FILL);
                            this.p.setShader(new LinearGradient(bounds.left, 0.0f, bounds.right, 0.0f, new int[]{-234353905, -1073214705, 268962575}, new float[]{0.0f, 0.45f, 1.0f}, Shader.TileMode.CLAMP));
                            canvas.drawRect(bounds, this.p);
                            this.p.setShader(null);
                            canvas.restore();
                            this.p.setStyle(Paint.Style.STROKE);
                            this.p.setStrokeWidth(WarPage.this.px(1.0f));
                            this.p.setColor((i & i2) | Integer.MIN_VALUE);
                            rectF.inset(WarPage.this.px(0.5f), WarPage.this.px(0.5f));
                            canvas.drawRoundRect(rectF, px, px, this.p);
                            this.p.setStyle(Paint.Style.FILL);
                        }
                    }
                    i2 = i3;
                    this.p.setStyle(Paint.Style.FILL);
                    this.p.setShader(new LinearGradient(bounds.left, 0.0f, bounds.right, 0.0f, new int[]{-234353905, -1073214705, 268962575}, new float[]{0.0f, 0.45f, 1.0f}, Shader.TileMode.CLAMP));
                    canvas.drawRect(bounds, this.p);
                    this.p.setShader(null);
                    canvas.restore();
                    this.p.setStyle(Paint.Style.STROKE);
                    this.p.setStrokeWidth(WarPage.this.px(1.0f));
                    this.p.setColor((i & i2) | Integer.MIN_VALUE);
                    rectF.inset(WarPage.this.px(0.5f), WarPage.this.px(0.5f));
                    canvas.drawRoundRect(rectF, px, px, this.p);
                    this.p.setStyle(Paint.Style.FILL);
                }
                i2 = 16777215;
                this.p.setShader(new LinearGradient(bounds.left, 0.0f, bounds.right, 0.0f, new int[]{-234353905, -1073214705, 268962575}, new float[]{0.0f, 0.45f, 1.0f}, Shader.TileMode.CLAMP));
                canvas.drawRect(bounds, this.p);
                this.p.setShader(null);
                canvas.restore();
                this.p.setStyle(Paint.Style.STROKE);
                this.p.setStrokeWidth(WarPage.this.px(1.0f));
                this.p.setColor((i & i2) | Integer.MIN_VALUE);
                rectF.inset(WarPage.this.px(0.5f), WarPage.this.px(0.5f));
                canvas.drawRoundRect(rectF, px, px, this.p);
                this.p.setStyle(Paint.Style.FILL);
            }
        };
    }

    static boolean online(String str) {
        return "koltso".equals(str) || "serdce".equals(str) || "trofei".equals(str);
    }

    static String variantName(String str) {
        if (str == null) {
            str = "";
        }
        str.hashCode();
        switch (str) {
            case "koltso":
                return "Кольцо";
            case "serdce":
                return "Сердце Зоны";
            case "shturm":
                return "Штурм";
            case "trofei":
                return "Трофеи";
            case "vybros":
                return "Последний выброс";
            case "lihoradka":
                return "Лихорадка";
            default:
                return "Передел";
        }
    }

    void open() {
        String str;
        this.b.loading("Связываюсь со штабом войны…");
        final JSONObject[] jSONObjectArr = new JSONObject[2];
        final String[] strArr = new String[1];
        final int[] iArr = {2};
        final Runnable runnable = new Runnable() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda79
            @Override // java.lang.Runnable
            public final void run() {
                WarPage.this.m1830lambda$open$0$rustalkeranomalyWarPage(iArr, jSONObjectArr, strArr);
            }
        };
        String me = this.b.me();
        Bridge bridge = this.b;
        String str2 = "";
        if (me != null) {
            str = "&me=" + me;
        } else {
            str = "";
        }
        bridge.get("war?v=home" + str, new Callback() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda80
            @Override // ru.stalker.anomaly.WarPage.Callback
            public final void done(ShopApi.Reply reply) {
                WarPage.lambda$open$1(jSONObjectArr, strArr, runnable, reply);
            }
        });
        Bridge bridge2 = this.b;
        if (me != null) {
            str2 = "?me=" + me;
        }
        bridge2.get("clan-battles" + str2, new Callback() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda81
            @Override // ru.stalker.anomaly.WarPage.Callback
            public final void done(ShopApi.Reply reply) {
                WarPage.lambda$open$2(jSONObjectArr, runnable, reply);
            }
        });
    }

    /* renamed from: lambda$open$0$ru-stalker-anomaly-WarPage, reason: not valid java name */
    /* synthetic */ void m1830lambda$open$0$rustalkeranomalyWarPage(int[] iArr, JSONObject[] jSONObjectArr, String[] strArr) {
        int i = iArr[0] - 1;
        iArr[0] = i;
        if (i > 0) {
            return;
        }
        JSONObject jSONObject = jSONObjectArr[0];
        if (jSONObject == null && jSONObjectArr[1] == null) {
            Bridge bridge = this.b;
            String str = strArr[0];
            if (str == null) {
                str = "Нет связи с сервером";
            }
            bridge.error(str, new WarPage$$ExternalSyntheticLambda14(this));
            return;
        }
        if (jSONObject == null) {
            jSONObject = noServer();
        }
        this.home = jSONObject;
        this.cb = jSONObjectArr[1];
        render(jSONObject);
    }

    static /* synthetic */ void lambda$open$1(JSONObject[] jSONObjectArr, String[] strArr, Runnable runnable, ShopApi.Reply reply) {
        if (reply != null && reply.ok()) {
            jSONObjectArr[0] = reply.body;
        } else if (reply != null) {
            strArr[0] = SocialApi.error(reply);
        }
        runnable.run();
    }

    static /* synthetic */ void lambda$open$2(JSONObject[] jSONObjectArr, Runnable runnable, ShopApi.Reply reply) {
        if (reply != null && reply.ok()) {
            jSONObjectArr[1] = reply.body;
        }
        runnable.run();
    }

    private static JSONObject noServer() {
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put("server", false);
            JSONArray jSONArray = new JSONArray();
            for (String str : SERVER) {
                jSONArray.put(new JSONObject().put("key", str).put("name", variantName(str)));
            }
            jSONObject.put("modes", jSONArray);
        } catch (Exception unused) {
        }
        return jSONObject;
    }

    private void reloadBattles() {
        String str;
        String me = this.b.me();
        Bridge bridge = this.b;
        if (me != null) {
            str = "?me=" + me;
        } else {
            str = "";
        }
        bridge.get("clan-battles" + str, new Callback() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda17
            @Override // ru.stalker.anomaly.WarPage.Callback
            public final void done(ShopApi.Reply reply) {
                WarPage.this.m1842lambda$reloadBattles$3$rustalkeranomalyWarPage(reply);
            }
        });
    }

    /* renamed from: lambda$reloadBattles$3$ru-stalker-anomaly-WarPage, reason: not valid java name */
    /* synthetic */ void m1842lambda$reloadBattles$3$rustalkeranomalyWarPage(ShopApi.Reply reply) {
        if (reply != null && reply.ok()) {
            this.cb = reply.body;
        }
        JSONObject jSONObject = this.home;
        if (jSONObject != null) {
            render(jSONObject);
        }
    }

    private void render(JSONObject jSONObject) {
        LinearLayout row = row();
        row.setGravity(112);
        int i = 0;
        row.setBaselineAligned(false);
        row.setPadding(0, px(2.0f), 0, px(2.0f));
        row.addView(fighterCard(jSONObject), new LinearLayout.LayoutParams(0, MATCH, 0.24f));
        LinearLayout col = col();
        boolean optBoolean = jSONObject.optBoolean("server", true);
        col.addView(rowLabel("БИТВА КЛАНОВ · ОНЛАЙН", !optBoolean ? "сервер боёв сейчас недоступен" : "новые режимы на сервере Зоны · клан на клан, по вызову", optBoolean ? ASH : -26006, EMBER));
        LinearLayout row2 = row();
        row2.setBaselineAligned(false);
        JSONArray optJSONArray = jSONObject.optJSONArray("modes");
        JSONArray optJSONArray2 = jSONObject.optJSONArray("quick");
        int i2 = 0;
        while (optJSONArray != null && i2 < optJSONArray.length()) {
            JSONObject optJSONObject = optJSONArray.optJSONObject(i2);
            for (int i3 = i; optJSONArray2 != null && i3 < optJSONArray2.length(); i3++) {
                if (optJSONObject.optString("key").equals(optJSONArray2.optJSONObject(i3).optString("mode"))) {
                    optJSONArray2.optJSONObject(i3).optJSONArray("battles");
                }
            }
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, MATCH, 1.0f);
            if (i2 > 0) {
                layoutParams.leftMargin = px(6.0f);
            }
            row2.addView(phoneTile(optJSONObject.optString("key"), optJSONObject.optInt("timeLimitMin") > 0 ? optJSONObject.optInt("timeLimitMin") + " мин" : null, optJSONObject.optString("goal"), optBoolean), layoutParams);
            i2++;
            i = 0;
        }
        col.addView(row2, new LinearLayout.LayoutParams(MATCH, 0, 1.0f));
        JSONObject jSONObject2 = this.cb;
        JSONObject optJSONObject2 = jSONObject2 != null ? jSONObject2.optJSONObject("event") : null;
        col.addView(rowLabel("БИТВА КЛАНОВ · НА ЛОКАЦИЯХ", optJSONObject2 != null ? "сейчас: " + optJSONObject2.optString("name") : "клан на клан, до 16 на 16, по вызову", optJSONObject2 != null ? -27588 : ASH, AMBER), full(6));
        LinearLayout row3 = row();
        int i4 = 0;
        row3.setBaselineAligned(false);
        int i5 = 0;
        while (true) {
            String[] strArr = PHONE;
            if (i5 < strArr.length) {
                LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(i4, MATCH, 1.0f);
                if (i5 > 0) {
                    layoutParams2.leftMargin = px(6.0f);
                }
                row3.addView(phoneTile(strArr[i5], null, null, true), layoutParams2);
                i5++;
                i4 = 0;
            } else {
                col.addView(row3, new LinearLayout.LayoutParams(MATCH, 0, 1.0f));
                LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(0, MATCH, 0.5f);
                layoutParams3.leftMargin = px(8.0f);
                layoutParams3.rightMargin = px(8.0f);
                row.addView(col, layoutParams3);
                row.addView(sidePanel(jSONObject), new LinearLayout.LayoutParams(0, MATCH, 0.26f));
                this.b.show(row);
                return;
            }
        }
    }

    private View rowLabel(String str, String str2, int i, int i2) {
        LinearLayout row = row();
        row.setPadding(px(2.0f), 0, px(2.0f), px(4.0f));
        View view = new View(this.ctx);
        view.setBackgroundColor(i2);
        row.addView(view, new LinearLayout.LayoutParams(px(3.0f), px(11.0f)));
        TextView text = text(str, 10.5f, BONE, true);
        text.setLetterSpacing(0.14f);
        text.setSingleLine(true);
        text.setPadding(px(6.0f), 0, 0, 0);
        row.addView(text);
        TextView text2 = text(str2, 10.0f, i, false);
        text2.setSingleLine(true);
        text2.setEllipsize(TextUtils.TruncateAt.END);
        text2.setPadding(px(8.0f), 0, 0, 0);
        row.addView(text2, new LinearLayout.LayoutParams(0, WRAP, 1.0f));
        return row;
    }

    private View tile(final String str, String str2, String str3, String str4, int i, String str5, boolean z, View.OnClickListener onClickListener) {
        int accent = accent(str);
        LinearLayout col = col();
        col.setBackground(modeArt(str, accent));
        col.setPadding(px(8.0f), px(7.0f), px(8.0f), px(7.0f));
        final TextView text = text(variantName(str).toUpperCase(Locale.ROOT), 14.0f, BONE, true);
        text.setLetterSpacing(0.03f);
        text.setSingleLine(true);
        text.addOnLayoutChangeListener(new View.OnLayoutChangeListener() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda7
            @Override // android.view.View.OnLayoutChangeListener
            public final void onLayoutChange(View view, int i2, int i3, int i4, int i5, int i6, int i7, int i8, int i9) {
                WarPage.lambda$tile$5(text, view, i2, i3, i4, i5, i6, i7, i8, i9);
            }
        });
        LinearLayout row = row();
        row.addView(text, new LinearLayout.LayoutParams(0, px(19.0f), 1.0f));
        if (str2 != null) {
            TextView text2 = text(str2, 9.5f, ASH, false);
            text2.setSingleLine(true);
            text2.setPadding(px(4.0f), 0, 0, 0);
            row.addView(text2);
        }
        col.addView(row);
        TextView text3 = text(str3, 9.5f, accent, true);
        text3.setMaxLines(2);
        text3.setEllipsize(TextUtils.TruncateAt.END);
        text3.setPadding(0, px(2.0f), 0, 0);
        col.addView(text3);
        col.addView(new View(this.ctx), new LinearLayout.LayoutParams(1, 0, 1.0f));
        TextView text4 = text(str4, 9.5f, i, true);
        text4.setSingleLine(true);
        text4.setEllipsize(TextUtils.TruncateAt.END);
        text4.setPadding(0, 0, 0, px(5.0f));
        col.addView(text4);
        col.addView(compact(button(str5, accent, z, onClickListener)), full(0));
        col.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda8
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                WarPage.this.m1853lambda$tile$6$rustalkeranomalyWarPage(str, view);
            }
        });
        return col;
    }

    static /* synthetic */ void lambda$tile$5(final TextView textView, View view, int i, int i2, int i3, int i4, int i5, int i6, int i7, int i8) {
        int paddingLeft = ((i3 - i) - textView.getPaddingLeft()) - textView.getPaddingRight();
        if (paddingLeft <= 0) {
            return;
        }
        final float textSize = textView.getTextSize();
        float f = 0.6f * textSize;
        while (textSize > f && textView.getPaint().measureText(textView.getText().toString()) > paddingLeft) {
            textSize -= 1.0f;
            textView.getPaint().setTextSize(textSize);
        }
        if (textSize != textView.getTextSize()) {
            textView.post(new Runnable() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda60
                @Override // java.lang.Runnable
                public final void run() {
                    textView.setTextSize(0, textSize);
                }
            });
        }
    }

    /* renamed from: lambda$tile$6$ru-stalker-anomaly-WarPage, reason: not valid java name */
    /* synthetic */ void m1853lambda$tile$6$rustalkeranomalyWarPage(String str, View view) {
        new AlertDialog.Builder(this.ctx).setTitle(variantName(str)).setMessage(rules(str)).setPositiveButton("Понятно", (DialogInterface.OnClickListener) null).show();
    }

    private String rules(String str) {
        String[] strArr = {"variants", "onlineVariants"};
        for (int i = 0; i < 2; i++) {
            String str2 = strArr[i];
            JSONObject jSONObject = this.cb;
            JSONArray optJSONArray = jSONObject != null ? jSONObject.optJSONArray(str2) : null;
            for (int i2 = 0; optJSONArray != null && i2 < optJSONArray.length(); i2++) {
                if (str.equals(optJSONArray.optJSONObject(i2).optString("key"))) {
                    return optJSONArray.optJSONObject(i2).optString("about") + ".";
                }
            }
        }
        return variantName(str) + ".";
    }

    private View serverTile(JSONObject jSONObject, JSONArray jSONArray, boolean z) {
        String str;
        final String optString = jSONObject.optString("key");
        String optString2 = jSONObject.optString("goal");
        String str2 = jSONObject.optInt("timeLimitMin") > 0 ? jSONObject.optInt("timeLimitMin") + " мин" : null;
        int i = 0;
        int i2 = 0;
        for (int i3 = 0; jSONArray != null && i3 < jSONArray.length(); i3++) {
            JSONObject optJSONObject = jSONArray.optJSONObject(i3);
            if ("live".equals(optJSONObject.optString("status"))) {
                i++;
                JSONArray optJSONArray = optJSONObject.optJSONArray("humans");
                if (optJSONArray != null) {
                    i2 += optJSONArray.optInt(0) + optJSONArray.optInt(1);
                }
            }
        }
        if (!z) {
            str = "○ сервер недоступен";
        } else if (i > 0) {
            str = "● идёт " + i + " · в бою " + i2;
        } else {
            str = "○ тихо — начните первым";
        }
        return tile(optString, str2, optString2, str, i > 0 ? FRIEND : ASH, this.playable ? "В БОЙ" : "В «ЗОВ»", true, new View.OnClickListener() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda84
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                WarPage.this.m1848lambda$serverTile$7$rustalkeranomalyWarPage(optString, view);
            }
        });
    }

    /* renamed from: lambda$serverTile$7$ru-stalker-anomaly-WarPage, reason: not valid java name */
    /* synthetic */ void m1848lambda$serverTile$7$rustalkeranomalyWarPage(String str, View view) {
        m1845lambda$request$56$rustalkeranomalyWarPage(str, null);
    }

    private View phoneTile(final String str, String str2, String str3, boolean z) {
        if (str3 == null) {
            if ("peredel".equals(str)) {
                str3 = "три точки — держи больше";
            } else if ("shturm".equals(str)) {
                str3 = "штурм точек по очереди";
            } else {
                str3 = "lihoradka".equals(str) ? "«горячая» точка — тройные очки" : "выброс каждые 3 мин — на точки";
            }
        }
        String str4 = str3;
        JSONObject jSONObject = this.cb;
        if (jSONObject == null) {
            return tile(str, str2, str4, "○ нет связи со штабом битв", ASH, "ОБНОВИТЬ", false, new View.OnClickListener() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda71
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    WarPage.this.m1834lambda$phoneTile$8$rustalkeranomalyWarPage(view);
                }
            });
        }
        if (!z) {
            return tile(str, str2, str4, "○ сервер боёв недоступен", ASH, "ВЫЗВАТЬ", false, new View.OnClickListener() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda72
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    WarPage.this.m1835lambda$phoneTile$9$rustalkeranomalyWarPage(str, view);
                }
            });
        }
        JSONObject optJSONObject = jSONObject.optJSONObject("mine");
        final JSONObject jSONObject2 = null;
        JSONArray optJSONArray = optJSONObject != null ? optJSONObject.optJSONArray("battles") : null;
        for (int i = 0; optJSONArray != null && i < optJSONArray.length(); i++) {
            JSONObject optJSONObject2 = optJSONArray.optJSONObject(i);
            String optString = optJSONObject2.optString("status");
            if (str.equals(optJSONObject2.optString("variant")) && ("ready".equals(optString) || "live".equals(optString))) {
                jSONObject2 = optJSONObject2;
                break;
            }
        }
        if (jSONObject2 != null) {
            return tile(str, str2, str4, "live".equals(jSONObject2.optString("status")) ? "● ваша битва идёт" : "● ваша битва готова", FRIEND, "В БОЙ", true, new View.OnClickListener() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda73
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    WarPage.this.m1832lambda$phoneTile$10$rustalkeranomalyWarPage(jSONObject2, view);
                }
            });
        }
        JSONArray optJSONArray2 = this.cb.optJSONArray("live");
        int i2 = 0;
        for (int i3 = 0; optJSONArray2 != null && i3 < optJSONArray2.length(); i3++) {
            if (str.equals(optJSONArray2.optJSONObject(i3).optString("variant"))) {
                i2++;
            }
        }
        return tile(str, str2, str4, i2 > 0 ? "● идёт " + i2 : "○ вызовите клан", i2 > 0 ? FRIEND : ASH, "ВЫЗВАТЬ", false, new View.OnClickListener() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda74
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                WarPage.this.m1833lambda$phoneTile$11$rustalkeranomalyWarPage(str, view);
            }
        });
    }

    /* renamed from: lambda$phoneTile$8$ru-stalker-anomaly-WarPage, reason: not valid java name */
    /* synthetic */ void m1834lambda$phoneTile$8$rustalkeranomalyWarPage(View view) {
        open();
    }

    /* renamed from: lambda$phoneTile$9$ru-stalker-anomaly-WarPage, reason: not valid java name */
    /* synthetic */ void m1835lambda$phoneTile$9$rustalkeranomalyWarPage(String str, View view) {
        callClan(str);
    }

    /* renamed from: lambda$phoneTile$10$ru-stalker-anomaly-WarPage, reason: not valid java name */
    /* synthetic */ void m1832lambda$phoneTile$10$rustalkeranomalyWarPage(JSONObject jSONObject, View view) {
        cbGo(jSONObject);
    }

    /* renamed from: lambda$phoneTile$11$ru-stalker-anomaly-WarPage, reason: not valid java name */
    /* synthetic */ void m1833lambda$phoneTile$11$rustalkeranomalyWarPage(String str, View view) {
        callClan(str);
    }

    private View stat(String str, String str2, int i) {
        LinearLayout col = col();
        col.setGravity(1);
        TextView text = text(str, 16.0f, i, true);
        text.setGravity(17);
        col.addView(text);
        TextView text2 = text(str2, 9.5f, ASH, false);
        text2.setGravity(17);
        text2.setPadding(0, px(2.0f), 0, 0);
        col.addView(text2);
        return col;
    }

    private View clanLine() {
        String str;
        String str2;
        JSONObject myClan = this.b.myClan();
        JSONObject jSONObject = this.cb;
        final String str3 = null;
        JSONObject optJSONObject = jSONObject != null ? jSONObject.optJSONObject("mine") : null;
        LinearLayout row = row();
        row.setPadding(0, px(7.0f), 0, 0);
        if (myClan == null && optJSONObject == null) {
            row.addView(text("Без клана — вызовы и Кубок для кланов", 10.5f, ASH, false));
            return row;
        }
        if (myClan != null) {
            row.addView(new SocialViews.Hex(this.ctx, myClan.optInt("emblem"), myClan.optInt("color")), new LinearLayout.LayoutParams(px(16.0f), px(18.0f)));
        }
        LinearLayout col = col();
        col.setPadding(px(myClan != null ? 6.0f : 0.0f), 0, 0, 0);
        if (myClan != null) {
            str = "[" + myClan.optString("tag") + "] " + myClan.optString("name");
        } else {
            str = "Ваш клан";
        }
        TextView text = text(str, 11.5f, myClan != null ? SocialArt.clanColor(myClan.optInt("color")) : BONE, true);
        text.setSingleLine(true);
        text.setEllipsize(TextUtils.TruncateAt.END);
        col.addView(text);
        JSONObject optJSONObject2 = optJSONObject != null ? optJSONObject.optJSONObject("rating") : null;
        if (optJSONObject2 != null) {
            int optInt = optJSONObject2.optInt("rating");
            if (optJSONObject.isNull("place")) {
                str2 = " · без боёв";
            } else {
                str2 = " · " + optJSONObject.optInt("place") + "-е место";
            }
            TextView text2 = text("битвы кланов " + optInt + str2, 9.5f, ASH, false);
            text2.setSingleLine(true);
            text2.setEllipsize(TextUtils.TruncateAt.END);
            col.addView(text2);
        }
        row.addView(col, new LinearLayout.LayoutParams(0, WRAP, 1.0f));
        if (myClan != null) {
            str3 = myClan.optString("id");
        } else if (optJSONObject != null) {
            str3 = optJSONObject.optString("clan");
        }
        if (str3 != null && !str3.isEmpty()) {
            row.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda20
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    WarPage.this.m1805lambda$clanLine$12$rustalkeranomalyWarPage(str3, view);
                }
            });
        }
        return row;
    }

    /* renamed from: lambda$clanLine$12$ru-stalker-anomaly-WarPage, reason: not valid java name */
    /* synthetic */ void m1805lambda$clanLine$12$rustalkeranomalyWarPage(String str, View view) {
        this.b.openClan(str);
    }

    private View fighterCard(JSONObject jSONObject) {
        Bitmap bitmap;
        LinearLayout linearLayout;
        String str;
        String str2;
        int i;
        String str3;
        FrameLayout frameLayout = new FrameLayout(this.ctx);
        frameLayout.setBackground(heroBg());
        LinearLayout col = col();
        col.setPadding(px(11.0f), px(9.0f), px(11.0f), px(9.0f));
        JSONObject optJSONObject = jSONObject.optJSONObject("season");
        LinearLayout row = row();
        TextView text = text("ВОЙНА КЛАНОВ", 10.5f, -20368, true);
        text.setLetterSpacing(0.16f);
        text.setSingleLine(true);
        row.addView(text);
        if (optJSONObject != null) {
            TextView text2 = text(optJSONObject.optString("name") + " · " + optJSONObject.optInt("daysLeft") + " д.", 9.5f, ASH, false);
            text2.setSingleLine(true);
            text2.setEllipsize(TextUtils.TruncateAt.END);
            text2.setGravity(8388613);
            row.addView(text2, new LinearLayout.LayoutParams(0, WRAP, 1.0f));
        }
        col.addView(row);
        JSONObject optJSONObject2 = jSONObject.optJSONObject("me");
        if (optJSONObject2 == null) {
            TextView text3 = text(jSONObject.optBoolean("server", true) ? "Войдите в профиль Сообщества, чтобы воевать и попасть в таблицы." : "Сервер онлайн-боёв сейчас не отвечает — битвы кланов с телефона работают.", 12.0f, BONE, false);
            text3.setPadding(0, px(12.0f), 0, 0);
            col.addView(text3);
            col.addView(new View(this.ctx), new LinearLayout.LayoutParams(1, 0, 1.0f));
            col.addView(clanLine());
            frameLayout.addView(col, new FrameLayout.LayoutParams(MATCH, MATCH));
            return frameLayout;
        }
        JSONObject optJSONObject3 = optJSONObject2.optJSONObject("league");
        int parseColor = parseColor(optJSONObject3 != null ? optJSONObject3.optString("color") : null, -6641746);
        int optInt = optJSONObject2.optInt("seasonRating", optJSONObject2.optInt("rating"));
        LinearLayout row2 = row();
        row2.setPadding(0, px(8.0f), 0, 0);
        if (optJSONObject3 != null) {
            bitmap = SocialArt.res(this.ctx, "wb_league_" + optJSONObject3.optString("key"));
        } else {
            bitmap = null;
        }
        if (bitmap != null) {
            ImageView imageView = new ImageView(this.ctx);
            imageView.setImageBitmap(bitmap);
            row2.addView(imageView, new LinearLayout.LayoutParams(px(40.0f), px(40.0f)));
        } else {
            row2.addView(medal(parseColor, String.valueOf(optInt), 40));
        }
        LinearLayout col2 = col();
        col2.setPadding(px(8.0f), 0, 0, 0);
        TextView text4 = text(optJSONObject3 != null ? optJSONObject3.optString("name") : "Без лиги", 15.0f, parseColor, true);
        text4.setSingleLine(true);
        col2.addView(text4);
        if (optJSONObject2.optInt("calibration") > 0) {
            linearLayout = row2;
            str2 = "калибровка · " + optJSONObject2.optInt("calibration") + " " + SocialViews.plural(optJSONObject2.optInt("calibration"), "бой", "боя", "боёв");
        } else {
            linearLayout = row2;
            if (optJSONObject2.isNull("place")) {
                str = "";
            } else {
                str = " · " + optJSONObject2.optInt("place") + "-е место";
            }
            str2 = optInt + " очков" + str;
        }
        TextView text5 = text(str2, 10.5f, BONE, false);
        text5.setSingleLine(true);
        text5.setEllipsize(TextUtils.TruncateAt.END);
        col2.addView(text5);
        LinearLayout linearLayout2 = linearLayout;
        linearLayout2.addView(col2, new LinearLayout.LayoutParams(0, WRAP, 1.0f));
        col.addView(linearLayout2);
        JSONObject optJSONObject4 = optJSONObject2.optJSONObject("nextLeague");
        if (optJSONObject4 != null) {
            View bar = bar(optInt / Math.max(1, optJSONObject4.optInt("from")), parseColor, 3);
            ((LinearLayout.LayoutParams) bar.getLayoutParams()).topMargin = px(6.0f);
            col.addView(bar);
            String optString = optJSONObject4.optString("name");
            if (optJSONObject2.optInt("calibration") > 0) {
                str3 = "";
            } else {
                str3 = " ещё " + Math.max(0, optJSONObject4.optInt("from") - optInt);
            }
            i = 0;
            TextView text6 = text("до «" + optString + "»" + str3, 9.5f, ASH, false);
            text6.setSingleLine(true);
            text6.setPadding(0, px(3.0f), 0, 0);
            col.addView(text6);
        } else {
            i = 0;
        }
        LinearLayout row3 = row();
        row3.setPadding(i, px(7.0f), i, i);
        String valueOf = String.valueOf(optJSONObject2.optInt("battles"));
        int i2 = BONE;
        row3.addView(stat(valueOf, "боёв", BONE), new LinearLayout.LayoutParams(i, WRAP, 1.0f));
        row3.addView(stat(String.valueOf(optJSONObject2.optInt("wins")), "побед", FRIEND), new LinearLayout.LayoutParams(i, WRAP, 1.0f));
        row3.addView(stat(kd(optJSONObject2.optInt("kills"), optJSONObject2.optInt("deaths")), "У/С", AMBER), new LinearLayout.LayoutParams(i, WRAP, 1.0f));
        row3.addView(stat("×" + optJSONObject2.optInt("mvp"), "лучший", -23462), new LinearLayout.LayoutParams(0, WRAP, 1.0f));
        col.addView(row3);
        JSONObject optJSONObject5 = optJSONObject2.optJSONObject("pass");
        if (optJSONObject5 != null) {
            int max = Math.max(1, optJSONObject5.optInt("perLevel", 300));
            LinearLayout row4 = row();
            row4.setPadding(0, px(6.0f), 0, 0);
            String str4 = "Пропуск · ур. " + optJSONObject5.optInt("level");
            if (optJSONObject5.optBoolean("premium")) {
                i2 = -23462;
            }
            row4.addView(text(str4, 10.5f, i2, true));
            View bar2 = bar((optJSONObject5.optInt("points") % max) / max, -23462, 3);
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, px(3.0f), 1.0f);
            layoutParams.leftMargin = px(8.0f);
            row4.addView(bar2, layoutParams);
            col.addView(row4);
        }
        if (optJSONObject2.optInt("bountyOnMe") > 0) {
            TextView text7 = text("За вашу голову — " + optJSONObject2.optInt("bountyOnMe") + " жетонов", 10.5f, FOE, true);
            text7.setSingleLine(true);
            text7.setPadding(0, px(5.0f), 0, 0);
            col.addView(text7);
        }
        col.addView(clanLine());
        final JSONObject optJSONObject6 = optJSONObject2.optJSONObject("battle");
        col.addView(new View(this.ctx), new LinearLayout.LayoutParams(1, 0, 1.0f));
        if (optJSONObject6 != null) {
            final String optString2 = optJSONObject6.optString("mode");
            TextView text8 = text("ВЫ В БОЮ · " + WarHud.modeName(optString2) + " · " + optJSONObject6.optString("mapName", mapName(optJSONObject6.optString("map"))), 10.5f, accent(optString2), true);
            text8.setSingleLine(true);
            text8.setEllipsize(TextUtils.TruncateAt.END);
            text8.setPadding(0, 0, 0, px(4.0f));
            col.addView(text8);
            final String optString3 = optJSONObject6.optString("clanBattle", null);
            col.addView(compact(button("ВЕРНУТЬСЯ В БОЙ", accent(optString2), true, new View.OnClickListener() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda23
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    WarPage.this.m1810lambda$fighterCard$13$rustalkeranomalyWarPage(optString2, optJSONObject6, optString3, view);
                }
            })), full(0));
            frameLayout.addView(col, new FrameLayout.LayoutParams(MATCH, MATCH));
            return frameLayout;
        }
        LinearLayout row5 = row();
        row5.addView(compact(button("ОБЛИК", AMBER, false, new View.OnClickListener() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda24
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                WarPage.this.m1811lambda$fighterCard$14$rustalkeranomalyWarPage(view);
            }
        })), new LinearLayout.LayoutParams(0, WRAP, 1.0f));
        row5.addView(new View(this.ctx), new LinearLayout.LayoutParams(px(6.0f), 1));
        row5.addView(compact(button("НАЁМНИКИ", EMBER, false, new View.OnClickListener() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda25
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                WarPage.this.m1812lambda$fighterCard$15$rustalkeranomalyWarPage(view);
            }
        })), new LinearLayout.LayoutParams(0, WRAP, 1.0f));
        col.addView(row5);
        frameLayout.addView(col, new FrameLayout.LayoutParams(MATCH, MATCH));
        return frameLayout;
    }

    /* renamed from: lambda$fighterCard$13$ru-stalker-anomaly-WarPage, reason: not valid java name */
    /* synthetic */ void m1810lambda$fighterCard$13$rustalkeranomalyWarPage(String str, JSONObject jSONObject, String str2, View view) {
        if (jSONObject.isNull("clanBattle")) {
            str2 = null;
        }
        m1845lambda$request$56$rustalkeranomalyWarPage(str, str2);
    }

    /* renamed from: lambda$fighterCard$14$ru-stalker-anomaly-WarPage, reason: not valid java name */
    /* synthetic */ void m1811lambda$fighterCard$14$rustalkeranomalyWarPage(View view) {
        this.b.go(new WarPage$$ExternalSyntheticLambda44(this));
    }

    /* renamed from: lambda$fighterCard$15$ru-stalker-anomaly-WarPage, reason: not valid java name */
    /* synthetic */ void m1812lambda$fighterCard$15$rustalkeranomalyWarPage(View view) {
        this.b.go(new WarPage$$ExternalSyntheticLambda22(this));
    }

    private int incoming() {
        JSONObject jSONObject = this.cb;
        JSONObject optJSONObject = jSONObject != null ? jSONObject.optJSONObject("mine") : null;
        JSONArray optJSONArray = optJSONObject != null ? optJSONObject.optJSONArray("battles") : null;
        int i = 0;
        for (int i2 = 0; optJSONArray != null && i2 < optJSONArray.length(); i2++) {
            JSONObject optJSONObject2 = optJSONArray.optJSONObject(i2);
            JSONObject optJSONObject3 = optJSONObject2.optJSONObject("b");
            if ("pending".equals(optJSONObject2.optString("status")) && optJSONObject3 != null && optJSONObject3.optString("id").equals(optJSONObject.optString("clan"))) {
                i++;
            }
        }
        return i;
    }

    private View sidePanel(final JSONObject jSONObject) {
        LinearLayout col = col();
        int i = BONE;
        col.setBackground(new Glass(this, BONE));
        col.setPadding(px(7.0f), px(6.0f), px(7.0f), px(6.0f));
        LinearLayout row = row();
        final int incoming = incoming();
        if (this.sideTab < 0) {
            this.sideTab = incoming > 0 ? 1 : 0;
        }
        String[] strArr = {"КЛАН", incoming > 0 ? "ВЫЗОВЫ " + incoming : "ВЫЗОВЫ", "ТОП", "БОИ"};
        final TextView[] textViewArr = new TextView[4];
        final ScrollView scrollView = new ScrollView(this.ctx);
        scrollView.setVerticalScrollBarEnabled(false);
        final int i2 = 0;
        for (int i3 = 4; i2 < i3; i3 = 4) {
            TextView text = text(strArr[i2], 11.0f, i2 == this.sideTab ? i : (i2 != 1 || incoming <= 0) ? ASH : FOE, true);
            text.setGravity(17);
            text.setLetterSpacing(0.05f);
            text.setSingleLine(true);
            text.setPadding(px(2.0f), px(7.0f), px(2.0f), px(7.0f));
            text.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda78
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    WarPage.this.m1851lambda$sidePanel$16$rustalkeranomalyWarPage(i2, textViewArr, incoming, scrollView, jSONObject, view);
                }
            });
            if (i2 == this.sideTab) {
                text.setBackground(new Glass(this, AMBER));
            }
            textViewArr[i2] = text;
            row.addView(text, new LinearLayout.LayoutParams(0, WRAP, i2 == 1 ? 1.35f : 1.0f));
            i2++;
            i = BONE;
        }
        col.addView(row);
        col.addView(scrollView, new LinearLayout.LayoutParams(MATCH, 0, 1.0f));
        fillSide(scrollView, jSONObject);
        return col;
    }

    /* renamed from: lambda$sidePanel$16$ru-stalker-anomaly-WarPage, reason: not valid java name */
    /* synthetic */ void m1851lambda$sidePanel$16$rustalkeranomalyWarPage(int i, TextView[] textViewArr, int i2, ScrollView scrollView, JSONObject jSONObject, View view) {
        this.sideTab = i;
        int i3 = 0;
        while (i3 < textViewArr.length) {
            textViewArr[i3].setTextColor(i3 == i ? BONE : (i3 != 1 || i2 <= 0) ? ASH : FOE);
            textViewArr[i3].setBackground(i3 == i ? new Glass(this, AMBER) : null);
            i3++;
        }
        fillSide(scrollView, jSONObject);
    }

    private void fillSide(ScrollView scrollView, JSONObject jSONObject) {
        scrollView.removeAllViews();
        LinearLayout col = col();
        col.setPadding(0, 0, 0, px(8.0f));
        int i = this.sideTab;
        if (i == 0) {
            clanTab(col, jSONObject);
        } else if (i == 1) {
            callsTab(col, jSONObject);
        } else if (i == 2) {
            col.addView(tops(), full(4));
        } else {
            fightsTab(col, jSONObject);
        }
        scrollView.addView(col);
    }

    private void clanTab(LinearLayout linearLayout, JSONObject jSONObject) {
        String str;
        JSONObject jSONObject2 = this.cb;
        JSONObject optJSONObject = jSONObject2 != null ? jSONObject2.optJSONObject("mine") : null;
        JSONObject optJSONObject2 = optJSONObject != null ? optJSONObject.optJSONObject("rating") : null;
        if (optJSONObject == null) {
            linearLayout.addView(hint("Вы не в клане. Вступите в клан или соберите свой во вкладке «Кланы»: земли, войны, вызовы, Кубок и контракты — для кланов."));
        } else if (optJSONObject2 != null) {
            if (optJSONObject.isNull("place")) {
                str = "ещё без боёв";
            } else {
                str = optJSONObject.optInt("place") + "-е место";
            }
            linearLayout.addView(head("Битвы кланов", str, AMBER));
            LinearLayout col = col();
            col.setBackground(new Glass(this, 0));
            col.setPadding(px(10.0f), px(8.0f), px(10.0f), px(9.0f));
            LinearLayout row = row();
            row.addView(text("Рейтинг " + optJSONObject2.optInt("rating"), 14.0f, BONE, true), new LinearLayout.LayoutParams(0, WRAP, 1.0f));
            row.addView(text("серия " + optJSONObject2.optInt("streak"), 11.5f, AMBER, true));
            col.addView(row);
            TextView text = text(optJSONObject2.optInt("wins") + " " + SocialViews.plural(optJSONObject2.optInt("wins"), "победа", "победы", "побед") + " · " + optJSONObject2.optInt("losses") + " " + SocialViews.plural(optJSONObject2.optInt("losses"), "поражение", "поражения", "поражений") + " · " + optJSONObject2.optInt("draws") + " " + SocialViews.plural(optJSONObject2.optInt("draws"), "ничья", "ничьи", "ничьих") + " · лучшая серия " + optJSONObject2.optInt("bestStreak"), 10.5f, ASH, false);
            text.setPadding(0, px(3.0f), 0, 0);
            col.addView(text);
            final String optString = optJSONObject.optString("clan");
            col.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda26
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    WarPage.this.m1806lambda$clanTab$17$rustalkeranomalyWarPage(optString, view);
                }
            });
            linearLayout.addView(col, full(0));
        }
        linearLayout.addView(clanBlock(jSONObject));
    }

    /* renamed from: lambda$clanTab$17$ru-stalker-anomaly-WarPage, reason: not valid java name */
    /* synthetic */ void m1806lambda$clanTab$17$rustalkeranomalyWarPage(String str, View view) {
        this.b.openClan(str);
    }

    private void callsTab(LinearLayout linearLayout, JSONObject jSONObject) {
        linearLayout.addView(compact(button("ВЫЗВАТЬ КЛАН", AMBER, true, new View.OnClickListener() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda9
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                WarPage.this.m1784lambda$callsTab$18$rustalkeranomalyWarPage(view);
            }
        })), full(6));
        linearLayout.addView(hint("Любой режим: онлайн-бой или битва кланов, со ставкой из казны или без."));
        JSONObject jSONObject2 = this.cb;
        JSONObject optJSONObject = jSONObject2 != null ? jSONObject2.optJSONObject("mine") : null;
        if (this.cb == null) {
            linearLayout.addView(hint("Нет связи со штабом битв кланов."));
        } else if (optJSONObject == null) {
            linearLayout.addView(hint("Вызовы — для кланов: вступите в клан или соберите свой."));
        } else {
            String optString = optJSONObject.optString("clan");
            String optString2 = optJSONObject.optString("role");
            ArrayList arrayList = new ArrayList();
            ArrayList arrayList2 = new ArrayList();
            JSONArray optJSONArray = optJSONObject.optJSONArray("battles");
            for (int i = 0; optJSONArray != null && i < optJSONArray.length(); i++) {
                JSONObject optJSONObject2 = optJSONArray.optJSONObject(i);
                JSONObject optJSONObject3 = optJSONObject2.optJSONObject("b");
                String optString3 = optJSONObject2.optString("status");
                if ("pending".equals(optString3) && optJSONObject3 != null && optString.equals(optJSONObject3.optString("id"))) {
                    arrayList.add(optJSONObject2);
                } else if ("pending".equals(optString3) || "ready".equals(optString3) || "live".equals(optString3)) {
                    arrayList2.add(optJSONObject2);
                }
            }
            if (!arrayList.isEmpty()) {
                linearLayout.addView(head("Входящие", String.valueOf(arrayList.size()), FOE));
                Iterator it = arrayList.iterator();
                while (it.hasNext()) {
                    linearLayout.addView(cbCard((JSONObject) it.next(), optString, optString2), full(4));
                }
            }
            linearLayout.addView(head("Назначенные", arrayList2.isEmpty() ? "нет" : String.valueOf(arrayList2.size()), FRIEND));
            if (arrayList2.isEmpty()) {
                linearLayout.addView(hint("Ни одной битвы не назначено. Вызовите клан — лидер или офицер."));
            }
            Iterator it2 = arrayList2.iterator();
            while (it2.hasNext()) {
                linearLayout.addView(cbCard((JSONObject) it2.next(), optString, optString2), full(4));
            }
        }
        JSONObject jSONObject3 = this.cb;
        JSONArray optJSONArray2 = jSONObject3 != null ? jSONObject3.optJSONArray("events") : null;
        if (optJSONArray2 == null || optJSONArray2.length() == 0) {
            JSONObject optJSONObject4 = jSONObject.optJSONObject("events");
            optJSONArray2 = optJSONObject4 != null ? optJSONObject4.optJSONArray("week") : null;
        }
        if (optJSONArray2 == null || optJSONArray2.length() <= 0) {
            return;
        }
        linearLayout.addView(head("Расписание недели", null, -27588));
        for (int i2 = 0; i2 < optJSONArray2.length(); i2++) {
            JSONObject optJSONObject5 = optJSONArray2.optJSONObject(i2);
            LinearLayout col = col();
            col.setBackground(new Glass(this, 0));
            col.setPadding(px(10.0f), px(6.0f), px(10.0f), px(7.0f));
            LinearLayout row = row();
            TextView text = text(optJSONObject5.optString("name"), 12.5f, -20368, true);
            text.setSingleLine(true);
            row.addView(text, new LinearLayout.LayoutParams(0, WRAP, 1.0f));
            row.addView(text(dayName(optJSONObject5.optString("date")) + " " + optJSONObject5.optString("from") + "–" + optJSONObject5.optString("to"), 10.0f, BONE, false));
            col.addView(row);
            if (!optJSONObject5.optString("about").isEmpty()) {
                TextView text2 = text(optJSONObject5.optString("about"), 10.0f, ASH, false);
                text2.setPadding(0, px(2.0f), 0, 0);
                col.addView(text2);
            }
            linearLayout.addView(col, full(4));
        }
    }

    /* renamed from: lambda$callsTab$18$ru-stalker-anomaly-WarPage, reason: not valid java name */
    /* synthetic */ void m1784lambda$callsTab$18$rustalkeranomalyWarPage(View view) {
        callClan(null);
    }

    private static String dayName(String str) {
        try {
            LocalDate parse = LocalDate.parse(str);
            return new String[]{"пн", "вт", "ср", "чт", "пт", "сб", "вс"}[parse.getDayOfWeek().getValue() + MATCH] + " " + parse.getDayOfMonth() + "." + String.format(Locale.ROOT, "%02d", Integer.valueOf(parse.getMonthValue()));
        } catch (Exception unused) {
            return str;
        }
    }

    private void fightsTab(LinearLayout linearLayout, JSONObject jSONObject) {
        JSONArray optJSONArray = jSONObject.optJSONArray("live");
        JSONObject jSONObject2 = this.cb;
        JSONArray optJSONArray2 = jSONObject2 != null ? jSONObject2.optJSONArray("live") : null;
        int length = (optJSONArray == null ? 0 : optJSONArray.length()) + (optJSONArray2 == null ? 0 : optJSONArray2.length());
        if (length > 0) {
            linearLayout.addView(head("Идут сейчас", String.valueOf(length), FRIEND));
            for (int i = 0; optJSONArray != null && i < optJSONArray.length(); i++) {
                linearLayout.addView(recentRow(optJSONArray.optJSONObject(i)), full(4));
            }
            for (int i2 = 0; optJSONArray2 != null && i2 < optJSONArray2.length(); i2++) {
                linearLayout.addView(cbCard(optJSONArray2.optJSONObject(i2), null, null), full(4));
            }
        }
        ArrayList arrayList = new ArrayList();
        JSONArray optJSONArray3 = jSONObject.optJSONArray("recent");
        JSONObject jSONObject3 = this.cb;
        JSONArray optJSONArray4 = jSONObject3 != null ? jSONObject3.optJSONArray("recent") : null;
        for (int i3 = 0; optJSONArray3 != null && i3 < optJSONArray3.length(); i3++) {
            arrayList.add(optJSONArray3.optJSONObject(i3));
        }
        for (int i4 = 0; optJSONArray4 != null && i4 < optJSONArray4.length(); i4++) {
            arrayList.add(optJSONArray4.optJSONObject(i4));
        }
        Collections.sort(arrayList, new Comparator() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda46
            @Override // java.util.Comparator
            public final int compare(Object obj, Object obj2) {
                int compare;
                compare = Long.compare(WarPage.ended((JSONObject) obj2), WarPage.ended((JSONObject) obj));
                return compare;
            }
        });
        linearLayout.addView(head("Последние бои", null, BONE));
        if (arrayList.isEmpty()) {
            linearLayout.addView(hint("Боёв ещё не было — начните первым."));
        }
        for (int i5 = 0; i5 < Math.min(16, arrayList.size()); i5++) {
            JSONObject jSONObject4 = (JSONObject) arrayList.get(i5);
            linearLayout.addView(jSONObject4.has("mode") ? recentRow(jSONObject4) : cbCard(jSONObject4, null, null), full(4));
        }
    }

    private static long ended(JSONObject jSONObject) {
        return jSONObject.optLong("endedAt", jSONObject.optLong("ended", 0L));
    }

    private static String clanTag(JSONObject jSONObject) {
        if (jSONObject == null) {
            return "?";
        }
        String optString = jSONObject.optString("tag");
        if (optString.isEmpty()) {
            return jSONObject.optString("name");
        }
        return "[" + optString + "]";
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Removed duplicated region for block: B:62:0x04ce  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private android.view.View cbCard(final org.json.JSONObject r28, java.lang.String r29, java.lang.String r30) {
        /*
            Method dump skipped, instructions count: 1358
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.anomaly.WarPage.cbCard(org.json.JSONObject, java.lang.String, java.lang.String):android.view.View");
    }

    /* renamed from: lambda$cbCard$20$ru-stalker-anomaly-WarPage, reason: not valid java name */
    /* synthetic */ void m1786lambda$cbCard$20$rustalkeranomalyWarPage(String str, JSONObject jSONObject, View view) {
        cbAction(SocialApi.body("action", "accept", "battle", str), jSONObject.optInt("stake") > 0 ? "Битва назначена, ставка из казны удержана" : "Битва назначена");
    }

    /* renamed from: lambda$cbCard$22$ru-stalker-anomaly-WarPage, reason: not valid java name */
    /* synthetic */ void m1788lambda$cbCard$22$rustalkeranomalyWarPage(final String str, View view) {
        pickTime(new LongConsumer() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda82
            @Override // java.util.function.LongConsumer
            public final void accept(long j) {
                WarPage.this.m1787lambda$cbCard$21$rustalkeranomalyWarPage(str, j);
            }
        });
    }

    /* renamed from: lambda$cbCard$21$ru-stalker-anomaly-WarPage, reason: not valid java name */
    /* synthetic */ void m1787lambda$cbCard$21$rustalkeranomalyWarPage(String str, long j) {
        JSONObject body = SocialApi.body("action", "propose", "battle", str);
        if (j > 0) {
            try {
                body.put("at", j);
            } catch (Exception unused) {
            }
        }
        cbAction(body, "Время предложено — ждём ответа соперника");
    }

    /* renamed from: lambda$cbCard$24$ru-stalker-anomaly-WarPage, reason: not valid java name */
    /* synthetic */ void m1790lambda$cbCard$24$rustalkeranomalyWarPage(String str, final String str2, View view) {
        forfeitAsk("Отказаться от битвы?", str, new Runnable() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda18
            @Override // java.lang.Runnable
            public final void run() {
                WarPage.this.m1789lambda$cbCard$23$rustalkeranomalyWarPage(str2);
            }
        });
    }

    /* renamed from: lambda$cbCard$23$ru-stalker-anomaly-WarPage, reason: not valid java name */
    /* synthetic */ void m1789lambda$cbCard$23$rustalkeranomalyWarPage(String str) {
        cbAction(SocialApi.body("action", "decline", "battle", str), null);
    }

    /* renamed from: lambda$cbCard$25$ru-stalker-anomaly-WarPage, reason: not valid java name */
    /* synthetic */ void m1791lambda$cbCard$25$rustalkeranomalyWarPage(JSONObject jSONObject, View view) {
        cbGo(jSONObject);
    }

    /* renamed from: lambda$cbCard$27$ru-stalker-anomaly-WarPage, reason: not valid java name */
    /* synthetic */ void m1793lambda$cbCard$27$rustalkeranomalyWarPage(final String str, View view) {
        new AlertDialog.Builder(this.ctx).setMessage("Забрать вызов? Соперник ещё не ответил — без штрафа.").setPositiveButton("Забрать", new DialogInterface.OnClickListener() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda55
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                WarPage.this.m1792lambda$cbCard$26$rustalkeranomalyWarPage(str, dialogInterface, i);
            }
        }).setNegativeButton("Нет", (DialogInterface.OnClickListener) null).show();
    }

    /* renamed from: lambda$cbCard$26$ru-stalker-anomaly-WarPage, reason: not valid java name */
    /* synthetic */ void m1792lambda$cbCard$26$rustalkeranomalyWarPage(String str, DialogInterface dialogInterface, int i) {
        cbAction(SocialApi.body("action", "cancel", "battle", str), null);
    }

    /* renamed from: lambda$cbCard$29$ru-stalker-anomaly-WarPage, reason: not valid java name */
    /* synthetic */ void m1795lambda$cbCard$29$rustalkeranomalyWarPage(String str, final String str2, View view) {
        forfeitAsk("Отменить битву?", str, new Runnable() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda21
            @Override // java.lang.Runnable
            public final void run() {
                WarPage.this.m1794lambda$cbCard$28$rustalkeranomalyWarPage(str2);
            }
        });
    }

    /* renamed from: lambda$cbCard$28$ru-stalker-anomaly-WarPage, reason: not valid java name */
    /* synthetic */ void m1794lambda$cbCard$28$rustalkeranomalyWarPage(String str) {
        cbAction(SocialApi.body("action", "cancel", "battle", str), null);
    }

    static String hm(long j) {
        return new SimpleDateFormat("HH:mm", Locale.ROOT).format(new Date(j));
    }

    static String dm(long j) {
        return new SimpleDateFormat("d.MM HH:mm", Locale.ROOT).format(new Date(j));
    }

    private void forfeitAsk(String str, String str2, final Runnable runnable) {
        new AlertDialog.Builder(this.ctx).setTitle(str).setMessage("Отказ от вызова — мягкое техническое поражение (02.12): сопернику — победа и половина рейтинга, у вашего клана минус 400 влияния на землю «" + str2 + "», ставка из казны не берётся. Отмена согласованной битвы или неявка к назначенному времени — строже: минус 2500 влияния и ставка.").setPositiveButton("Да, отказаться", new DialogInterface.OnClickListener() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda38
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                runnable.run();
            }
        }).setNegativeButton("Нет", (DialogInterface.OnClickListener) null).show();
    }

    private void pickTime(final LongConsumer longConsumer) {
        new AlertDialog.Builder(this.ctx).setTitle("Своё время битвы").setItems(new String[]{"Сразу по согласию", "Через час", "Сегодня в 20:00", "Завтра в 20:00", "Завтра в 21:00"}, new DialogInterface.OnClickListener() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda100
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                WarPage.lambda$pickTime$31(longConsumer, dialogInterface, i);
            }
        }).setNegativeButton("Отмена", (DialogInterface.OnClickListener) null).show();
    }

    static /* synthetic */ void lambda$pickTime$31(LongConsumer longConsumer, DialogInterface dialogInterface, int i) {
        long j;
        Calendar calendar = Calendar.getInstance(TimeZone.getTimeZone("Europe/Moscow"));
        if (i == 1) {
            j = System.currentTimeMillis() + 3600000;
        } else if (i >= 2) {
            if (i >= 3) {
                calendar.add(5, 1);
            }
            calendar.set(11, i == 4 ? 21 : 20);
            calendar.set(12, 0);
            calendar.set(13, 0);
            j = Math.max(System.currentTimeMillis() + 60000, calendar.getTimeInMillis());
        } else {
            j = 0;
        }
        longConsumer.accept(j);
    }

    private void cbAction(JSONObject jSONObject, final String str) {
        this.b.post("clan-battles", jSONObject, new Callback() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda56
            @Override // ru.stalker.anomaly.WarPage.Callback
            public final void done(ShopApi.Reply reply) {
                WarPage.this.m1785lambda$cbAction$32$rustalkeranomalyWarPage(str, reply);
            }
        });
    }

    /* renamed from: lambda$cbAction$32$ru-stalker-anomaly-WarPage, reason: not valid java name */
    /* synthetic */ void m1785lambda$cbAction$32$rustalkeranomalyWarPage(String str, ShopApi.Reply reply) {
        if (reply == null || !reply.ok()) {
            this.b.toast(reply == null ? "Нет связи с сервером" : SocialApi.error(reply));
            return;
        }
        if (str != null) {
            this.b.toast(str);
        }
        JSONObject optJSONObject = reply.body.optJSONObject("home");
        if (optJSONObject == null) {
            reloadBattles();
            return;
        }
        this.cb = optJSONObject;
        JSONObject jSONObject = this.home;
        if (jSONObject != null) {
            render(jSONObject);
        }
    }

    private void cbGo(JSONObject jSONObject) {
        JSONObject body;
        String optString = jSONObject.optString("variant");
        if (jSONObject.optBoolean("online", online(optString))) {
            m1845lambda$request$56$rustalkeranomalyWarPage(optString, jSONObject.optString("id"));
            return;
        }
        String optString2 = jSONObject.isNull("room") ? null : jSONObject.optString("room", null);
        if ("live".equals(jSONObject.optString("status")) && optString2 != null) {
            body = SocialApi.body("action", "join", "room", optString2);
        } else {
            body = SocialApi.body("action", "create", "battle", jSONObject.optString("id"));
        }
        this.b.post("coop", body, new Callback() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda36
            @Override // ru.stalker.anomaly.WarPage.Callback
            public final void done(ShopApi.Reply reply) {
                WarPage.this.m1796lambda$cbGo$33$rustalkeranomalyWarPage(reply);
            }
        });
    }

    /* renamed from: lambda$cbGo$33$ru-stalker-anomaly-WarPage, reason: not valid java name */
    /* synthetic */ void m1796lambda$cbGo$33$rustalkeranomalyWarPage(ShopApi.Reply reply) {
        if (reply == null || !reply.ok()) {
            this.b.toast(reply == null ? "Нет связи с сервером" : SocialApi.error(reply));
            return;
        }
        JSONObject optJSONObject = reply.body.optJSONObject("room");
        if (optJSONObject != null) {
            this.b.startRoom(optJSONObject);
        }
    }

    private void callClan(String str) {
        JSONObject jSONObject = this.cb;
        if (jSONObject == null) {
            this.b.toast("Нет связи со штабом битв кланов");
            return;
        }
        JSONObject optJSONObject = jSONObject.optJSONObject("mine");
        if (optJSONObject == null) {
            this.b.toast("Вызывать может клан — вступите в клан или соберите свой во вкладке «Кланы»");
            return;
        }
        String optString = optJSONObject.optString("role");
        if ("leader".equals(optString) || "officer".equals(optString)) {
            pickClan(str);
        } else {
            this.b.toast("Вызывать на битву могут лидер и офицеры клана");
        }
    }

    private Dialog dialog() {
        Dialog dialog = new Dialog(this.ctx);
        dialog.requestWindowFeature(1);
        return dialog;
    }

    private void showDialog(Dialog dialog, View view, boolean z) {
        dialog.setContentView(view);
        dialog.show();
        Window window = dialog.getWindow();
        if (window != null) {
            window.setBackgroundDrawable(new ColorDrawable(0));
            DisplayMetrics displayMetrics = this.ctx.getResources().getDisplayMetrics();
            window.setLayout(Math.min((int) (displayMetrics.widthPixels * 0.88f), px(720.0f)), z ? (int) (displayMetrics.heightPixels * 0.9f) : WRAP);
        }
    }

    private void pickClan(final String str) {
        final Dialog dialog = dialog();
        LinearLayout col = col();
        col.setBackground(new Glass(AMBER, true));
        col.setPadding(px(12.0f), 0, px(12.0f), px(10.0f));
        col.addView(head("Кого вызвать на битву", "любой клан Зоны", AMBER));
        LinearLayout row = row();
        final EditText editText = new EditText(this.ctx);
        editText.setHint("название или тег клана");
        editText.setSingleLine(true);
        editText.setTextColor(BONE);
        editText.setHintTextColor(DIM);
        editText.setTextSize(2, 13.0f);
        editText.setTypeface(SocialArt.COND_REG);
        editText.setBackground(new Glass(this, 0));
        editText.setPadding(px(10.0f), px(7.0f), px(10.0f), px(7.0f));
        editText.setImeOptions(268435459);
        row.addView(editText, new LinearLayout.LayoutParams(0, WRAP, 1.0f));
        final LinearLayout col2 = col();
        JSONObject jSONObject = this.cb;
        final String optString = (jSONObject == null || jSONObject.optJSONObject("mine") == null) ? "" : this.cb.optJSONObject("mine").optString("clan");
        final Runnable[] runnableArr = {new Runnable() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda10
            @Override // java.lang.Runnable
            public final void run() {
                WarPage.this.m1838lambda$pickClan$36$rustalkeranomalyWarPage(editText, col2, optString, dialog, str);
            }
        }};
        row.addView(new View(this.ctx), new LinearLayout.LayoutParams(px(6.0f), 1));
        row.addView(compact(button("НАЙТИ", AMBER, false, new View.OnClickListener() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda11
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                runnableArr[0].run();
            }
        })), new LinearLayout.LayoutParams(px(96.0f), WRAP));
        editText.setOnEditorActionListener(new TextView.OnEditorActionListener() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda12
            @Override // android.widget.TextView.OnEditorActionListener
            public final boolean onEditorAction(TextView textView, int i, KeyEvent keyEvent) {
                return WarPage.lambda$pickClan$38(runnableArr, textView, i, keyEvent);
            }
        });
        col.addView(row, full(0));
        ScrollView scrollView = new ScrollView(this.ctx);
        scrollView.setVerticalScrollBarEnabled(false);
        scrollView.addView(col2);
        col.addView(scrollView, new LinearLayout.LayoutParams(MATCH, 0, 1.0f));
        LinearLayout row2 = row();
        row2.setPadding(0, px(8.0f), 0, 0);
        row2.addView(text("Касание клана — выбрать режим, карту, время и ставку.", 10.5f, ASH, false), new LinearLayout.LayoutParams(0, WRAP, 1.0f));
        row2.addView(compact(button("ЗАКРЫТЬ", ASH, false, new View.OnClickListener() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda13
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                dialog.dismiss();
            }
        })), new LinearLayout.LayoutParams(px(110.0f), WRAP));
        col.addView(row2);
        showDialog(dialog, col, true);
        runnableArr[0].run();
    }

    /* renamed from: lambda$pickClan$36$ru-stalker-anomaly-WarPage, reason: not valid java name */
    /* synthetic */ void m1838lambda$pickClan$36$rustalkeranomalyWarPage(EditText editText, final LinearLayout linearLayout, final String str, final Dialog dialog, final String str2) {
        String str3;
        String trim = editText.getText().toString().trim();
        linearLayout.removeAllViews();
        linearLayout.addView(hint("Загрузка…"));
        Bridge bridge = this.b;
        if (trim.length() >= 2) {
            str3 = "clans?q=" + SocialApi.q(trim);
        } else {
            str3 = "clans";
        }
        bridge.get(str3, new Callback() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda48
            @Override // ru.stalker.anomaly.WarPage.Callback
            public final void done(ShopApi.Reply reply) {
                WarPage.this.m1837lambda$pickClan$35$rustalkeranomalyWarPage(linearLayout, str, dialog, str2, reply);
            }
        });
    }

    /* renamed from: lambda$pickClan$35$ru-stalker-anomaly-WarPage, reason: not valid java name */
    /* synthetic */ void m1837lambda$pickClan$35$rustalkeranomalyWarPage(LinearLayout linearLayout, String str, final Dialog dialog, final String str2, ShopApi.Reply reply) {
        linearLayout.removeAllViews();
        if (reply == null || !reply.ok()) {
            linearLayout.addView(hint(reply == null ? "Нет связи с сервером" : SocialApi.error(reply)));
            return;
        }
        JSONArray optJSONArray = reply.body.optJSONArray("list");
        ArrayList arrayList = new ArrayList();
        for (int i = 0; optJSONArray != null && i < optJSONArray.length(); i++) {
            final JSONObject optJSONObject = optJSONArray.optJSONObject(i);
            if (optJSONObject != null && !str.equals(optJSONObject.optString("id"))) {
                arrayList.add(clanCell(optJSONObject, new Runnable() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda27
                    @Override // java.lang.Runnable
                    public final void run() {
                        WarPage.this.m1836lambda$pickClan$34$rustalkeranomalyWarPage(dialog, optJSONObject, str2);
                    }
                }));
            }
        }
        if (arrayList.isEmpty()) {
            linearLayout.addView(hint("Кланы не найдены."));
        } else {
            grid(linearLayout, arrayList, 3);
        }
    }

    /* renamed from: lambda$pickClan$34$ru-stalker-anomaly-WarPage, reason: not valid java name */
    /* synthetic */ void m1836lambda$pickClan$34$rustalkeranomalyWarPage(Dialog dialog, JSONObject jSONObject, String str) {
        dialog.dismiss();
        challenge(jSONObject.optString("id"), jSONObject.optString("name"), str, true);
    }

    static /* synthetic */ boolean lambda$pickClan$38(Runnable[] runnableArr, TextView textView, int i, KeyEvent keyEvent) {
        runnableArr[0].run();
        return true;
    }

    private View clanCell(JSONObject jSONObject, final Runnable runnable) {
        String str;
        LinearLayout row = row();
        row.setBackground(new Glass(this, 0));
        row.setPadding(px(8.0f), px(7.0f), px(8.0f), px(7.0f));
        row.addView(new SocialViews.Hex(this.ctx, jSONObject.optInt("emblem"), jSONObject.optInt("color")), new LinearLayout.LayoutParams(px(26.0f), px(30.0f)));
        LinearLayout col = col();
        col.setPadding(px(7.0f), 0, 0, 0);
        TextView text = text("[" + jSONObject.optString("tag") + "]", 10.5f, SocialArt.clanColor(jSONObject.optInt("color")), true);
        text.setSingleLine(true);
        col.addView(text);
        TextView text2 = text(jSONObject.optString("name"), 12.5f, BONE, true);
        text2.setSingleLine(true);
        text2.setEllipsize(TextUtils.TruncateAt.END);
        col.addView(text2);
        int optInt = jSONObject.optInt("online");
        if (optInt > 0) {
            str = "в сети " + optInt;
        } else {
            str = "никого в сети";
        }
        col.addView(text(str, 9.5f, optInt > 0 ? FRIEND : DIM, false));
        row.addView(col, new LinearLayout.LayoutParams(0, WRAP, 1.0f));
        row.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda35
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                runnable.run();
            }
        });
        return row;
    }

    private View chipRow(String str, String[] strArr, String[] strArr2, String str2, final boolean z, final PickS pickS) {
        LinearLayout row = row();
        row.setPadding(0, px(3.0f), 0, px(3.0f));
        TextView text = text(str.toUpperCase(Locale.ROOT), 10.0f, ASH, true);
        text.setLetterSpacing(0.08f);
        text.setSingleLine(true);
        row.addView(text, new LinearLayout.LayoutParams(px(104.0f), WRAP));
        for (int i = 0; i < 5; i++) {
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, px(30.0f), 1.0f);
            if (i > 0) {
                layoutParams.leftMargin = px(5.0f);
            }
            if (i >= strArr.length) {
                row.addView(new View(this.ctx), layoutParams);
            } else {
                final String str3 = strArr[i];
                final boolean equals = str3.equals(str2);
                final int accent = z ? accent(str3) : AMBER;
                TextView text2 = text(strArr2[i], 12.0f, equals ? BONE : ASH, equals);
                text2.setGravity(17);
                text2.setSingleLine(true);
                text2.setEllipsize(TextUtils.TruncateAt.END);
                text2.setPadding(px(4.0f), 0, px(4.0f), 0);
                text2.setBackground(new Drawable() { // from class: ru.stalker.anomaly.WarPage.5
                    private final Paint p = new Paint(1);
                    private final RectF rr = new RectF();

                    @Override // android.graphics.drawable.Drawable
                    public int getOpacity() {
                        return -3;
                    }

                    @Override // android.graphics.drawable.Drawable
                    public void setAlpha(int i2) {
                    }

                    @Override // android.graphics.drawable.Drawable
                    public void setColorFilter(ColorFilter colorFilter) {
                    }

                    @Override // android.graphics.drawable.Drawable
                    public void draw(Canvas canvas) {
                        this.rr.set(getBounds());
                        this.rr.inset(WarPage.this.px(1.0f), WarPage.this.px(1.0f));
                        float px = WarPage.this.px(4.0f);
                        this.p.setStyle(Paint.Style.FILL);
                        this.p.setColor(equals ? (accent & 16777215) | 1073741824 : -1073083119);
                        canvas.drawRoundRect(this.rr, px, px, this.p);
                        this.p.setStyle(Paint.Style.STROKE);
                        this.p.setStrokeWidth(WarPage.this.px(equals ? 1.5f : 1.0f));
                        this.p.setColor(equals ? accent : z ? (accent & 16777215) | 1610612736 : WarPage.LINE);
                        canvas.drawRoundRect(this.rr, px, px, this.p);
                    }
                });
                text2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda49
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        WarPage.PickS.this.on(str3);
                    }
                });
                row.addView(text2, layoutParams);
            }
        }
        return row;
    }

    void challenge(final String str, final String str2, final String str3, final boolean z) {
        String str4;
        String str5;
        JSONObject jSONObject = this.cb;
        if (jSONObject == null) {
            String me = this.b.me();
            Bridge bridge = this.b;
            if (me != null) {
                str5 = "?me=" + me;
            } else {
                str5 = "";
            }
            bridge.get("clan-battles" + str5, new Callback() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda57
                @Override // ru.stalker.anomaly.WarPage.Callback
                public final void done(ShopApi.Reply reply) {
                    WarPage.this.m1798lambda$challenge$42$rustalkeranomalyWarPage(str, str2, str3, z, reply);
                }
            });
            return;
        }
        final JSONObject optJSONObject = jSONObject.optJSONObject("arenas");
        if (str3 != null) {
            str4 = str3;
        } else {
            str4 = this.playable ? "koltso" : "peredel";
        }
        final String[] strArr = {str4, null, "0", "0"};
        final Dialog dialog = dialog();
        final LinearLayout col = col();
        col.setPadding(px(14.0f), 0, px(14.0f), px(10.0f));
        final Runnable[] runnableArr = new Runnable[1];
        runnableArr[0] = new Runnable() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda58
            @Override // java.lang.Runnable
            public final void run() {
                WarPage.this.m1801lambda$challenge$51$rustalkeranomalyWarPage(col, strArr, str2, runnableArr, optJSONObject, dialog, str, z);
            }
        };
        runnableArr[0].run();
        showDialog(dialog, col, false);
    }

    /* renamed from: lambda$challenge$42$ru-stalker-anomaly-WarPage, reason: not valid java name */
    /* synthetic */ void m1798lambda$challenge$42$rustalkeranomalyWarPage(String str, String str2, String str3, boolean z, ShopApi.Reply reply) {
        if (reply == null || !reply.ok()) {
            this.b.toast(reply == null ? "Нет связи с сервером" : SocialApi.error(reply));
        } else {
            this.cb = reply.body;
            challenge(str, str2, str3, z);
        }
    }

    /* renamed from: lambda$challenge$51$ru-stalker-anomaly-WarPage, reason: not valid java name */
    /* synthetic */ void m1801lambda$challenge$51$rustalkeranomalyWarPage(LinearLayout linearLayout, final String[] strArr, String str, final Runnable[] runnableArr, JSONObject jSONObject, final Dialog dialog, final String str2, final boolean z) {
        String[] strArr2;
        JSONArray jSONArray;
        WarPage warPage;
        linearLayout.removeAllViews();
        final String str3 = strArr[0];
        final boolean online = online(str3);
        int accent = accent(str3);
        int i = 1;
        linearLayout.setBackground(new Glass(accent, true));
        linearLayout.addView(head("Вызов: «" + str + "»", online ? "онлайн-бой" : "битва кланов", accent));
        String[] strArr3 = new String[SERVER.length];
        String[] strArr4 = new String[PHONE.length];
        int i2 = 0;
        while (true) {
            String[] strArr5 = SERVER;
            if (i2 >= strArr5.length) {
                break;
            }
            strArr3[i2] = variantName(strArr5[i2]);
            i2++;
        }
        int i3 = 0;
        while (true) {
            strArr2 = PHONE;
            if (i3 >= strArr2.length) {
                break;
            }
            strArr4[i3] = variantName(strArr2[i3]);
            i3++;
        }
        linearLayout.addView(chipRow("Онлайн-бои", SERVER, strArr3, str3, true, new PickS() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda93
            @Override // ru.stalker.anomaly.WarPage.PickS
            public final void on(String str4) {
                WarPage.lambda$challenge$43(strArr, runnableArr, str4);
            }
        }));
        linearLayout.addView(chipRow("Битва кланов", strArr2, strArr4, str3, true, new PickS() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda94
            @Override // ru.stalker.anomaly.WarPage.PickS
            public final void on(String str4) {
                WarPage.lambda$challenge$44(strArr, runnableArr, str4);
            }
        }));
        if (jSONObject != null) {
            jSONArray = jSONObject.optJSONArray(online ? "cop" : "anomaly");
        } else {
            jSONArray = null;
        }
        int min = jSONArray == null ? 0 : Math.min(5, jSONArray.length());
        String[] strArr6 = new String[min];
        String[] strArr7 = new String[min];
        int i4 = 0;
        int i5 = 0;
        while (i4 < min) {
            strArr6[i4] = jSONArray.optJSONObject(i4).optString("map");
            int i6 = i;
            strArr7[i4] = jSONArray.optJSONObject(i4).optString("name", mapName(strArr6[i4]));
            if (strArr6[i4].equals(strArr[i6])) {
                i5 = i6;
            }
            i4++;
            i = i6;
        }
        int i7 = i;
        if (i5 == 0) {
            strArr[i7] = min > 0 ? strArr6[0] : null;
        }
        if (min > 0) {
            WarPage warPage2 = this;
            linearLayout.addView(warPage2.chipRow("Карта", strArr6, strArr7, strArr[i7], false, new PickS() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda95
                @Override // ru.stalker.anomaly.WarPage.PickS
                public final void on(String str4) {
                    WarPage.lambda$challenge$45(strArr, runnableArr, str4);
                }
            }));
            warPage = warPage2;
        } else {
            WarPage warPage3 = this;
            linearLayout.addView(warPage3.hint("В этой игре арены для битв ещё готовятся — выберите режим сервера Зоны."));
            warPage = warPage3;
        }
        linearLayout.addView(warPage.chipRow("Когда", new String[]{"0", "60", "e20", "t20"}, new String[]{"Сразу", "Через час", "Сегодня 20:00", "Завтра 20:00"}, strArr[2], false, new PickS() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda96
            @Override // ru.stalker.anomaly.WarPage.PickS
            public final void on(String str4) {
                WarPage.lambda$challenge$46(strArr, runnableArr, str4);
            }
        }));
        linearLayout.addView(chipRow("Ставка казны", new String[]{"0", "500", "1000", "2000", "5000"}, new String[]{"Без ставки", "500", "1 000", "2 000", "5 000"}, strArr[3], false, new PickS() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda97
            @Override // ru.stalker.anomaly.WarPage.PickS
            public final void on(String str4) {
                WarPage.lambda$challenge$47(strArr, runnableArr, str4);
            }
        }));
        linearLayout.addView(hint("Ставка сразу откладывается из казны и вернётся с победой. Откажутся или промолчат 24 часа — вам техническая победа: +1 500 в казну, +2 500 влияния на эту землю, им −400 влияния. Не откроет бой никто за 30 минут от назначенного — минус влияние обоим."));
        LinearLayout row = row();
        row.setPadding(0, px(8.0f), 0, 0);
        TextView text = text(rules(str3) + " " + (online ? "Бой на сервере Зоны в «Зове Припяти»: оба клана входят гостями." : "Бой ведёт телефон одного из бойцов: кто первым нажмёт «В бой», тот и открывает арену; пустые места займут боты.") + ("0".equals(strArr[3]) ? "" : " Ставка — из казны клана, победитель забирает обе."), 10.5f, ASH, false);
        text.setMaxLines(3);
        row.addView(text, new LinearLayout.LayoutParams(0, WRAP, 1.0f));
        row.addView(new View(this.ctx), new LinearLayout.LayoutParams(px(8.0f), i7));
        row.addView(compact(button("ОТМЕНА", ASH, false, new View.OnClickListener() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda98
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                dialog.dismiss();
            }
        })), new LinearLayout.LayoutParams(px(100.0f), WRAP));
        row.addView(new View(this.ctx), new LinearLayout.LayoutParams(px(6.0f), 1));
        row.addView(compact(button("ВЫЗВАТЬ", accent, true, new View.OnClickListener() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda99
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                WarPage.this.m1800lambda$challenge$50$rustalkeranomalyWarPage(strArr, str2, online, str3, dialog, z, view);
            }
        })), new LinearLayout.LayoutParams(px(120.0f), WRAP));
        linearLayout.addView(row);
    }

    static /* synthetic */ void lambda$challenge$43(String[] strArr, Runnable[] runnableArr, String str) {
        strArr[0] = str;
        runnableArr[0].run();
    }

    static /* synthetic */ void lambda$challenge$44(String[] strArr, Runnable[] runnableArr, String str) {
        strArr[0] = str;
        runnableArr[0].run();
    }

    static /* synthetic */ void lambda$challenge$45(String[] strArr, Runnable[] runnableArr, String str) {
        strArr[1] = str;
        runnableArr[0].run();
    }

    static /* synthetic */ void lambda$challenge$46(String[] strArr, Runnable[] runnableArr, String str) {
        strArr[2] = str;
        runnableArr[0].run();
    }

    static /* synthetic */ void lambda$challenge$47(String[] strArr, Runnable[] runnableArr, String str) {
        strArr[3] = str;
        runnableArr[0].run();
    }

    /* renamed from: lambda$challenge$50$ru-stalker-anomaly-WarPage, reason: not valid java name */
    /* synthetic */ void m1800lambda$challenge$50$rustalkeranomalyWarPage(String[] strArr, String str, boolean z, String str2, final Dialog dialog, final boolean z2, View view) {
        long j;
        if (strArr[1] == null) {
            this.b.toast("Выберите карту");
            return;
        }
        Calendar calendar = Calendar.getInstance(TimeZone.getTimeZone("Europe/Moscow"));
        if ("60".equals(strArr[2])) {
            j = System.currentTimeMillis() + 3600000;
        } else if (strArr[2].endsWith("20")) {
            if (strArr[2].startsWith("t")) {
                calendar.add(5, 1);
            }
            calendar.set(11, 20);
            calendar.set(12, 0);
            calendar.set(13, 0);
            j = Math.max(System.currentTimeMillis() + 60000, calendar.getTimeInMillis());
        } else {
            j = 0;
        }
        JSONObject body = SocialApi.body("action", "challenge", "clan", str, "game", z ? "cop" : "anomaly", "map", strArr[1], "variant", str2);
        if (j > 0) {
            try {
                body.put("at", j);
            } catch (Exception unused) {
            }
        }
        int parseInt = Integer.parseInt(strArr[3]);
        if (parseInt > 0) {
            body.put("stake", parseInt);
        }
        final TextView textView = (TextView) view;
        if (textView.isEnabled()) {
            textView.setEnabled(false);
            textView.setAlpha(0.5f);
            textView.setText("ОТПРАВКА…");
            this.b.post("clan-battles", body, new Callback() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda37
                @Override // ru.stalker.anomaly.WarPage.Callback
                public final void done(ShopApi.Reply reply) {
                    WarPage.this.m1799lambda$challenge$49$rustalkeranomalyWarPage(textView, dialog, z2, reply);
                }
            });
        }
    }

    /* renamed from: lambda$challenge$49$ru-stalker-anomaly-WarPage, reason: not valid java name */
    /* synthetic */ void m1799lambda$challenge$49$rustalkeranomalyWarPage(TextView textView, Dialog dialog, boolean z, ShopApi.Reply reply) {
        JSONObject jSONObject;
        if (reply == null || !reply.ok()) {
            textView.setEnabled(true);
            textView.setAlpha(1.0f);
            textView.setText("ВЫЗВАТЬ");
            this.b.toast(reply == null ? "Нет связи с сервером" : SocialApi.error(reply));
            return;
        }
        dialog.dismiss();
        this.b.toast("Вызов отправлен — ждём ответа клана");
        JSONObject optJSONObject = reply.body.optJSONObject("home");
        if (optJSONObject != null) {
            this.cb = optJSONObject;
        }
        if (!z || (jSONObject = this.home) == null) {
            return;
        }
        this.sideTab = 1;
        if (optJSONObject != null) {
            render(jSONObject);
        } else {
            reloadBattles();
        }
    }

    private View cbTopRow(String str, JSONObject jSONObject, int i) {
        String valueOf;
        LinearLayout row = row();
        row.setBackground(new Glass(this, 0));
        row.setPadding(px(10.0f), px(8.0f), px(10.0f), px(8.0f));
        String valueOf2 = String.valueOf(i);
        int i2 = BONE;
        TextView text = text(valueOf2, 16.0f, i == 1 ? -23462 : i <= 3 ? BONE : ASH, true);
        text.setMinWidth(px(26.0f));
        row.addView(text);
        LinearLayout col = col();
        String str2 = "";
        if ("cb_clans".equals(str)) {
            final JSONObject optJSONObject = jSONObject.optJSONObject("clan");
            if (optJSONObject != null) {
                str2 = "[" + optJSONObject.optString("tag") + "] " + optJSONObject.optString("name");
            }
            if (optJSONObject != null) {
                i2 = SocialArt.clanColor(optJSONObject.optInt("color"));
            }
            TextView text2 = text(str2, 14.0f, i2, true);
            text2.setSingleLine(true);
            text2.setEllipsize(TextUtils.TruncateAt.END);
            col.addView(text2);
            col.addView(text(jSONObject.optInt("wins") + "–" + jSONObject.optInt("losses") + " · серия " + jSONObject.optInt("streak"), 11.0f, ASH, false));
            valueOf = String.valueOf(jSONObject.optInt("rating"));
            if (optJSONObject != null) {
                row.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda68
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        WarPage.this.m1797lambda$cbTopRow$52$rustalkeranomalyWarPage(optJSONObject, view);
                    }
                });
            }
        } else {
            TextView text3 = text(jSONObject.optString("nick"), 14.0f, BONE, true);
            text3.setSingleLine(true);
            col.addView(text3);
            int optInt = jSONObject.optInt("kills");
            if (jSONObject.optInt("mvp") > 0) {
                str2 = " · лучший ×" + jSONObject.optInt("mvp");
            }
            col.addView(text("убийств " + optInt + str2, 11.0f, ASH, false));
            valueOf = String.valueOf(jSONObject.optInt("wins"));
        }
        row.addView(col, new LinearLayout.LayoutParams(0, WRAP, 1.0f));
        row.addView(text(valueOf, 16.0f, AMBER, true));
        return row;
    }

    /* renamed from: lambda$cbTopRow$52$ru-stalker-anomaly-WarPage, reason: not valid java name */
    /* synthetic */ void m1797lambda$cbTopRow$52$rustalkeranomalyWarPage(JSONObject jSONObject, View view) {
        this.b.openClan(jSONObject.optString("id"));
    }

    private Drawable heroBg() {
        final Bitmap res = SocialArt.res(this.ctx, "wb_war_bg");
        return new Drawable() { // from class: ru.stalker.anomaly.WarPage.6
            private final Paint p = new Paint(3);
            private final RectF r = new RectF();

            @Override // android.graphics.drawable.Drawable
            public int getOpacity() {
                return -3;
            }

            @Override // android.graphics.drawable.Drawable
            public void setAlpha(int i) {
            }

            @Override // android.graphics.drawable.Drawable
            public void setColorFilter(ColorFilter colorFilter) {
            }

            @Override // android.graphics.drawable.Drawable
            public void draw(Canvas canvas) {
                Rect bounds = getBounds();
                float px = WarPage.this.px(6.0f);
                this.r.set(bounds);
                canvas.save();
                Path path = new Path();
                path.addRoundRect(this.r, px, px, Path.Direction.CW);
                canvas.clipPath(path);
                if (res != null) {
                    float max = Math.max(bounds.width() / res.getWidth(), bounds.height() / res.getHeight());
                    float width = (res.getWidth() * max) / 2.0f;
                    canvas.drawBitmap(res, (Rect) null, new RectF(bounds.centerX() - width, bounds.top, bounds.centerX() + width, bounds.top + (res.getHeight() * max)), this.p);
                } else {
                    this.p.setShader(new RadialGradient(bounds.width() * 0.8f, bounds.top, bounds.width(), -12969460, -16316148, Shader.TileMode.CLAMP));
                    canvas.drawRect(bounds, this.p);
                    this.p.setShader(null);
                }
                this.p.setShader(new LinearGradient(0.0f, bounds.top, 0.0f, bounds.bottom, -1878521331, -200799731, Shader.TileMode.CLAMP));
                canvas.drawRect(bounds, this.p);
                this.p.setShader(new LinearGradient(bounds.left, 0.0f, bounds.right, 0.0f, new int[]{0, WarPage.EMBER, WarPage.HEART, WarPage.AMBER, 0}, (float[]) null, Shader.TileMode.CLAMP));
                canvas.drawRect(bounds.left, bounds.top, bounds.right, bounds.top + WarPage.this.px(2.0f), this.p);
                this.p.setShader(null);
                canvas.restore();
                this.p.setStyle(Paint.Style.STROKE);
                this.p.setStrokeWidth(WarPage.this.px(1.0f));
                this.p.setColor(WarPage.LINE);
                this.r.inset(WarPage.this.px(0.5f), WarPage.this.px(0.5f));
                canvas.drawRoundRect(this.r, px, px, this.p);
                this.p.setStyle(Paint.Style.FILL);
            }
        };
    }

    private View hero(JSONObject jSONObject) {
        FrameLayout frameLayout;
        String str;
        FrameLayout frameLayout2;
        FrameLayout frameLayout3 = new FrameLayout(this.ctx);
        final Bitmap res = SocialArt.res(this.ctx, "wb_war_bg");
        frameLayout3.setBackground(new Drawable() { // from class: ru.stalker.anomaly.WarPage.7
            private final Paint p = new Paint(3);

            @Override // android.graphics.drawable.Drawable
            public int getOpacity() {
                return -3;
            }

            @Override // android.graphics.drawable.Drawable
            public void setAlpha(int i) {
            }

            @Override // android.graphics.drawable.Drawable
            public void setColorFilter(ColorFilter colorFilter) {
            }

            @Override // android.graphics.drawable.Drawable
            public void draw(Canvas canvas) {
                Rect bounds = getBounds();
                if (res != null) {
                    float max = Math.max(bounds.width() / res.getWidth(), bounds.height() / res.getHeight());
                    canvas.save();
                    canvas.clipRect(bounds);
                    float width = (res.getWidth() * max) / 2.0f;
                    canvas.drawBitmap(res, (Rect) null, new RectF(bounds.centerX() - width, bounds.top, bounds.centerX() + width, bounds.top + (res.getHeight() * max)), this.p);
                    canvas.restore();
                } else {
                    this.p.setShader(new RadialGradient(bounds.width() * 0.8f, bounds.top, bounds.width(), -12969460, -16316148, Shader.TileMode.CLAMP));
                    canvas.drawRect(bounds, this.p);
                    this.p.setShader(null);
                }
                this.p.setShader(new LinearGradient(0.0f, bounds.top, 0.0f, bounds.bottom, 1073741824, -267908595, Shader.TileMode.CLAMP));
                canvas.drawRect(bounds, this.p);
                this.p.setShader(null);
                this.p.setShader(new LinearGradient(bounds.left, 0.0f, bounds.right, 0.0f, new int[]{0, WarPage.EMBER, WarPage.HEART, WarPage.AMBER, 0}, (float[]) null, Shader.TileMode.CLAMP));
                canvas.drawRect(bounds.left, bounds.bottom - WarPage.this.px(2.0f), bounds.right, bounds.bottom, this.p);
                this.p.setShader(null);
            }
        });
        LinearLayout col = col();
        col.setPadding(px(14.0f), px(16.0f), px(14.0f), px(14.0f));
        TextView text = text("ВОЙНА КЛАНОВ 2.0", 11.0f, -20368, true);
        text.setLetterSpacing(0.25f);
        col.addView(text);
        TextView text2 = text("ОНЛАЙН-БОИ", 30.0f, BONE, true);
        text2.setLetterSpacing(0.04f);
        text2.setPadding(0, px(4.0f), 0, px(2.0f));
        col.addView(text2);
        JSONObject optJSONObject = jSONObject.optJSONObject("season");
        if (optJSONObject != null) {
            col.addView(text(optJSONObject.optString("name") + " · до конца " + optJSONObject.optInt("daysLeft") + " " + SocialViews.plural(optJSONObject.optInt("daysLeft"), "день", "дня", "дней"), 12.0f, ASH, false));
        }
        JSONObject optJSONObject2 = jSONObject.optJSONObject("me");
        if (optJSONObject2 != null) {
            LinearLayout row = row();
            row.setPadding(0, px(12.0f), 0, 0);
            JSONObject optJSONObject3 = optJSONObject2.optJSONObject("league");
            Bitmap bitmap = null;
            int parseColor = parseColor(optJSONObject3 != null ? optJSONObject3.optString("color") : null, -6641746);
            if (optJSONObject3 != null) {
                bitmap = SocialArt.res(this.ctx, "wb_league_" + optJSONObject3.optString("key"));
            }
            if (bitmap != null) {
                ImageView imageView = new ImageView(this.ctx);
                imageView.setImageBitmap(bitmap);
                row.addView(imageView, new LinearLayout.LayoutParams(px(64.0f), px(64.0f)));
            } else {
                row.addView(medal(parseColor, String.valueOf(optJSONObject2.optInt("seasonRating", optJSONObject2.optInt("rating"))), 64));
            }
            LinearLayout col2 = col();
            col2.setPadding(px(10.0f), 0, 0, 0);
            String optString = optJSONObject3 != null ? optJSONObject3.optString("name") : "Без лиги";
            if (optJSONObject2.isNull("place")) {
                str = "";
            } else {
                str = " · " + optJSONObject2.optInt("place") + "-е место";
            }
            col2.addView(text(optString + str, 17.0f, parseColor, true));
            JSONObject optJSONObject4 = optJSONObject2.optJSONObject("nextLeague");
            int optInt = optJSONObject2.optInt("seasonRating", optJSONObject2.optInt("rating"));
            if (optJSONObject4 != null) {
                TextView text3 = text("до лиги «" + optJSONObject4.optString("name") + "» — " + Math.max(0, optJSONObject4.optInt("from") - optInt) + " очков", 11.5f, ASH, false);
                frameLayout2 = frameLayout3;
                text3.setPadding(0, px(3.0f), 0, px(4.0f));
                col2.addView(text3);
                col2.addView(bar(((float) optInt) / ((float) Math.max(1, optJSONObject4.optInt("from"))), parseColor, 5));
            } else {
                frameLayout2 = frameLayout3;
            }
            if (optJSONObject2.optInt("calibration") > 0) {
                col2.addView(text("Калибровка: ещё " + optJSONObject2.optInt("calibration") + " " + SocialViews.plural(optJSONObject2.optInt("calibration"), "бой", "боя", "боёв"), 11.0f, ASH, false));
            }
            TextView text4 = text(optJSONObject2.optInt("battles") + " " + SocialViews.plural(optJSONObject2.optInt("battles"), "бой", "боя", "боёв") + " · " + optJSONObject2.optInt("wins") + " " + SocialViews.plural(optJSONObject2.optInt("wins"), "победа", "победы", "побед") + " · У/С " + kd(optJSONObject2.optInt("kills"), optJSONObject2.optInt("deaths")) + " · лучший боец ×" + optJSONObject2.optInt("mvp"), 11.5f, BONE, false);
            text4.setPadding(0, px(5.0f), 0, 0);
            col2.addView(text4);
            row.addView(col2, new LinearLayout.LayoutParams(0, WRAP, 1.0f));
            col.addView(row);
            JSONObject optJSONObject5 = optJSONObject2.optJSONObject("pass");
            if (optJSONObject5 != null) {
                LinearLayout col3 = col();
                col3.setPadding(0, px(10.0f), 0, 0);
                int max = Math.max(1, optJSONObject5.optInt("perLevel", 300));
                col3.addView(text("Боевой пропуск · уровень " + optJSONObject5.optInt("level") + (optJSONObject5.optBoolean("premium") ? " · платная ветка открыта" : ""), 12.0f, optJSONObject5.optBoolean("premium") ? -23462 : BONE, true));
                View bar = bar((optJSONObject5.optInt("points") % max) / max, -23462, 4);
                ((LinearLayout.LayoutParams) bar.getLayoutParams()).topMargin = px(4.0f);
                col3.addView(bar);
                col.addView(col3);
            }
            if (optJSONObject2.optInt("bountyOnMe") > 0) {
                TextView text5 = text("За вашу голову назначено " + optJSONObject2.optInt("bountyOnMe") + " жетонов", 12.0f, FOE, true);
                text5.setPadding(0, px(8.0f), 0, 0);
                col.addView(text5);
            }
            frameLayout = frameLayout2;
        } else {
            frameLayout = frameLayout3;
        }
        frameLayout.addView(col);
        return frameLayout;
    }

    private static String kd(int i, int i2) {
        return String.format(Locale.ROOT, "%.2f", Float.valueOf(i / Math.max(1, i2))).replace('.', ',');
    }

    private View current(final JSONObject jSONObject) {
        final String optString = jSONObject.optString("mode");
        LinearLayout row = row();
        row.setBackground(new Glass(this, accent(optString)));
        row.setPadding(px(12.0f), px(10.0f), px(10.0f), px(10.0f));
        LinearLayout col = col();
        col.addView(text("ВЫ В БОЮ", 11.0f, accent(optString), true));
        col.addView(text(WarHud.modeName(optString) + " · " + jSONObject.optString("mapName", mapName(jSONObject.optString("map"))), 15.0f, BONE, true));
        row.addView(col, new LinearLayout.LayoutParams(0, WRAP, 1.0f));
        row.addView(button("ВЕРНУТЬСЯ", accent(optString), true, new View.OnClickListener() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda101
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                WarPage.this.m1808lambda$current$53$rustalkeranomalyWarPage(optString, jSONObject, view);
            }
        }));
        return row;
    }

    /* renamed from: lambda$current$53$ru-stalker-anomaly-WarPage, reason: not valid java name */
    /* synthetic */ void m1808lambda$current$53$rustalkeranomalyWarPage(String str, JSONObject jSONObject, View view) {
        m1845lambda$request$56$rustalkeranomalyWarPage(str, jSONObject.isNull("clanBattle") ? null : jSONObject.optString("clanBattle", null));
    }

    static String mapName(String str) {
        String str2 = str == null ? "" : str;
        str2.hashCode();
        switch (str2) {
            case "jupiter":
                return "Юпитер";
            case "pripyat":
                return "Припять";
            case "zaton":
                return "Затон";
            default:
                return str == null ? "" : str;
        }
    }

    private View modeCard(JSONObject jSONObject, JSONArray jSONArray) {
        final String optString = jSONObject.optString("key");
        int accent = accent(optString);
        LinearLayout col = col();
        col.setBackground(modeArt(optString, accent));
        col.setPadding(px(14.0f), px(14.0f), px(14.0f), px(12.0f));
        col.setMinimumHeight(px(150.0f));
        TextView text = text(jSONObject.optString("name").toUpperCase(Locale.ROOT), 21.0f, BONE, true);
        text.setLetterSpacing(0.05f);
        col.addView(text);
        TextView text2 = text(jSONObject.optString("goal") + " · до " + jSONObject.optInt("timeLimitMin") + " мин", 12.0f, accent, true);
        text2.setPadding(0, px(3.0f), 0, px(6.0f));
        col.addView(text2);
        col.addView(text(jSONObject.optString("about"), 12.5f, -3093568, false));
        int i = 0;
        int i2 = 0;
        for (int i3 = 0; jSONArray != null && i3 < jSONArray.length(); i3++) {
            JSONObject optJSONObject = jSONArray.optJSONObject(i3);
            if ("live".equals(optJSONObject.optString("status"))) {
                i++;
                JSONArray optJSONArray = optJSONObject.optJSONArray("humans");
                if (optJSONArray != null) {
                    i2 += optJSONArray.optInt(0) + optJSONArray.optInt(1);
                }
            }
        }
        TextView text3 = text(i > 0 ? "Идёт " + i + " " + SocialViews.plural(i, "бой", "боя", "боёв") + " · в бою " + i2 + " " + SocialViews.plural(i2, "сталкер", "сталкера", "сталкеров") : "Сейчас тихо — начните первым", 11.5f, i > 0 ? FRIEND : ASH, false);
        text3.setPadding(0, px(8.0f), 0, px(10.0f));
        col.addView(text3);
        LinearLayout row = row();
        row.addView(button(this.playable ? "В БОЙ" : "В «ЗОВ»", accent, true, new View.OnClickListener() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda52
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                WarPage.this.m1828lambda$modeCard$54$rustalkeranomalyWarPage(optString, view);
            }
        }), new LinearLayout.LayoutParams(0, WRAP, 1.0f));
        row.addView(new View(this.ctx), new LinearLayout.LayoutParams(px(8.0f), 1));
        row.addView(button("НАЁМНИКИ", accent, false, new View.OnClickListener() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda53
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                WarPage.this.m1829lambda$modeCard$55$rustalkeranomalyWarPage(view);
            }
        }), new LinearLayout.LayoutParams(0, WRAP, 1.0f));
        col.addView(row);
        return col;
    }

    /* renamed from: lambda$modeCard$54$ru-stalker-anomaly-WarPage, reason: not valid java name */
    /* synthetic */ void m1828lambda$modeCard$54$rustalkeranomalyWarPage(String str, View view) {
        m1845lambda$request$56$rustalkeranomalyWarPage(str, null);
    }

    /* renamed from: lambda$modeCard$55$ru-stalker-anomaly-WarPage, reason: not valid java name */
    /* synthetic */ void m1829lambda$modeCard$55$rustalkeranomalyWarPage(View view) {
        this.b.go(new WarPage$$ExternalSyntheticLambda22(this));
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* renamed from: enter, reason: merged with bridge method [inline-methods] */
    public void m1845lambda$request$56$rustalkeranomalyWarPage(String str, String str2) {
        if (!this.playable) {
            this.b.toast("Онлайн-битвы кланов идут в «Зове Припяти» — откройте его и войдите в бой в разделе «Война кланов»");
            return;
        }
        this.waitTries = 0;
        this.b.loading("Сервер Зоны ищет вам бой…");
        request(str, str2);
    }

    private void request(final String str, final String str2) {
        JSONObject body = SocialApi.body("action", str2 != null ? "battle_start" : "quick", "mode", str);
        if (str2 != null) {
            try {
                body.put("battle", str2);
            } catch (Exception unused) {
            }
        }
        this.b.post("war", body, new Callback() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda54
            @Override // ru.stalker.anomaly.WarPage.Callback
            public final void done(ShopApi.Reply reply) {
                WarPage.this.m1847lambda$request$58$rustalkeranomalyWarPage(str, str2, reply);
            }
        });
    }

    /* renamed from: lambda$request$58$ru-stalker-anomaly-WarPage, reason: not valid java name */
    /* synthetic */ void m1847lambda$request$58$rustalkeranomalyWarPage(final String str, final String str2, ShopApi.Reply reply) {
        if (reply == null) {
            this.b.error("Нет связи с сервером", new Runnable() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda31
                @Override // java.lang.Runnable
                public final void run() {
                    WarPage.this.m1845lambda$request$56$rustalkeranomalyWarPage(str, str2);
                }
            });
            return;
        }
        if (!reply.ok()) {
            this.b.error(SocialApi.error(reply), new WarPage$$ExternalSyntheticLambda14(this));
            return;
        }
        JSONObject optJSONObject = reply.body.optJSONObject("room");
        JSONObject optJSONObject2 = reply.body.optJSONObject("battle");
        if (optJSONObject == null) {
            this.b.error("Сервер не выдал комнату боя", new WarPage$$ExternalSyntheticLambda14(this));
            return;
        }
        if (!optJSONObject.optBoolean("ready", true)) {
            if ("starting".equals(optJSONObject2 != null ? optJSONObject2.optString("status") : "")) {
                int i = this.waitTries + 1;
                this.waitTries = i;
                if (i > 60) {
                    this.b.error("Сервер боёв не успел подготовить бой — попробуйте ещё раз", new WarPage$$ExternalSyntheticLambda14(this));
                    return;
                }
            }
            gathering(str, str2, optJSONObject2);
            final View view = this.gatherRoot;
            this.ui.postDelayed(new Runnable() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda32
                @Override // java.lang.Runnable
                public final void run() {
                    WarPage.this.m1846lambda$request$57$rustalkeranomalyWarPage(view, str, str2);
                }
            }, 3000L);
            return;
        }
        try {
            if (optJSONObject.optJSONObject("battle") == null && optJSONObject2 != null) {
                JSONObject jSONObject = new JSONObject();
                jSONObject.put("variant", optJSONObject2.optString("mode", str));
                jSONObject.put("side", optJSONObject2.optInt("side"));
                JSONArray optJSONArray = optJSONObject2.optJSONArray("teamNames");
                JSONArray optJSONArray2 = optJSONObject2.optJSONArray("clans");
                int i2 = 0;
                while (i2 < 2) {
                    JSONObject jSONObject2 = new JSONObject();
                    jSONObject2.put("name", optJSONArray != null ? optJSONArray.optString(i2) : "");
                    JSONObject optJSONObject3 = optJSONArray2 != null ? optJSONArray2.optJSONObject(i2) : null;
                    if (optJSONObject3 != null && optJSONObject3.has("emblem")) {
                        jSONObject2.put("emblem", optJSONObject3.optInt("emblem"));
                        jSONObject2.put("color", optJSONObject3.optInt("color"));
                    }
                    jSONObject.put(i2 == 0 ? "a" : "b", jSONObject2);
                    i2++;
                }
                optJSONObject.put("battle", jSONObject);
            }
        } catch (Exception unused) {
        }
        this.b.startRoom(optJSONObject);
    }

    /* renamed from: lambda$request$57$ru-stalker-anomaly-WarPage, reason: not valid java name */
    /* synthetic */ void m1846lambda$request$57$rustalkeranomalyWarPage(View view, String str, String str2) {
        if (view == null || !view.isShown()) {
            return;
        }
        request(str, str2);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Removed duplicated region for block: B:103:0x035d  */
    /* JADX WARN: Removed duplicated region for block: B:97:0x035a  */
    /* JADX WARN: Type inference failed for: r13v22 */
    /* JADX WARN: Type inference failed for: r13v4 */
    /* JADX WARN: Type inference failed for: r13v5, types: [int] */
    /* JADX WARN: Type inference failed for: r1v3, types: [ru.stalker.anomaly.WarPage$Bridge] */
    /* JADX WARN: Type inference failed for: r5v1, types: [android.view.View, android.widget.LinearLayout] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private void gathering(final java.lang.String r26, final java.lang.String r27, org.json.JSONObject r28) {
        /*
            Method dump skipped, instructions count: 1006
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.anomaly.WarPage.gathering(java.lang.String, java.lang.String, org.json.JSONObject):void");
    }

    /* renamed from: lambda$gathering$59$ru-stalker-anomaly-WarPage, reason: not valid java name */
    /* synthetic */ void m1814lambda$gathering$59$rustalkeranomalyWarPage(String str, String str2, String str3, View view) {
        begin(str, str2, str3);
    }

    /* renamed from: lambda$gathering$60$ru-stalker-anomaly-WarPage, reason: not valid java name */
    /* synthetic */ void m1815lambda$gathering$60$rustalkeranomalyWarPage(String str, View view) {
        pickMercs(str);
    }

    /* renamed from: lambda$gathering$61$ru-stalker-anomaly-WarPage, reason: not valid java name */
    /* synthetic */ void m1816lambda$gathering$61$rustalkeranomalyWarPage(View view) {
        leave();
    }

    private void begin(final String str, final String str2, String str3) {
        this.b.post("war", SocialApi.body("action", "begin", "battle", str3), new Callback() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda63
            @Override // ru.stalker.anomaly.WarPage.Callback
            public final void done(ShopApi.Reply reply) {
                WarPage.this.m1779lambda$begin$62$rustalkeranomalyWarPage(str, str2, reply);
            }
        });
    }

    /* renamed from: lambda$begin$62$ru-stalker-anomaly-WarPage, reason: not valid java name */
    /* synthetic */ void m1779lambda$begin$62$rustalkeranomalyWarPage(String str, String str2, ShopApi.Reply reply) {
        if (reply == null) {
            this.b.toast("Нет связи с сервером");
        } else if (!reply.ok()) {
            this.b.toast(SocialApi.error(reply));
        } else {
            this.waitTries = 0;
            request(str, str2);
        }
    }

    private void leave() {
        this.b.post("war", SocialApi.body("action", "leave"), new Callback() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda40
            @Override // ru.stalker.anomaly.WarPage.Callback
            public final void done(ShopApi.Reply reply) {
                WarPage.this.m1819lambda$leave$63$rustalkeranomalyWarPage(reply);
            }
        });
    }

    /* renamed from: lambda$leave$63$ru-stalker-anomaly-WarPage, reason: not valid java name */
    /* synthetic */ void m1819lambda$leave$63$rustalkeranomalyWarPage(ShopApi.Reply reply) {
        open();
    }

    private void pickMercs(final String str) {
        String str2;
        Bridge bridge = this.b;
        if (bridge.me() != null) {
            str2 = "&me=" + this.b.me();
        } else {
            str2 = "";
        }
        bridge.get("war?v=mercs" + str2, new Callback() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda92
            @Override // ru.stalker.anomaly.WarPage.Callback
            public final void done(ShopApi.Reply reply) {
                WarPage.this.m1841lambda$pickMercs$68$rustalkeranomalyWarPage(str, reply);
            }
        });
    }

    /* renamed from: lambda$pickMercs$68$ru-stalker-anomaly-WarPage, reason: not valid java name */
    /* synthetic */ void m1841lambda$pickMercs$68$rustalkeranomalyWarPage(final String str, ShopApi.Reply reply) {
        if (reply == null || !reply.ok()) {
            this.b.toast(reply == null ? "Нет связи с сервером" : SocialApi.error(reply));
            return;
        }
        final ArrayList arrayList = new ArrayList();
        String[] strArr = {"mine", "clan"};
        for (int i = 0; i < 2; i++) {
            JSONArray optJSONArray = reply.body.optJSONArray(strArr[i]);
            for (int i2 = 0; optJSONArray != null && i2 < optJSONArray.length(); i2++) {
                arrayList.add(optJSONArray.optJSONObject(i2));
            }
        }
        if (arrayList.isEmpty()) {
            this.b.toast("Наёмников нет — наймите бойца, затем вернитесь в бой");
            this.b.go(new WarPage$$ExternalSyntheticLambda22(this));
            return;
        }
        final boolean[] zArr = new boolean[arrayList.size()];
        final int optInt = reply.body.optJSONObject("rules") != null ? reply.body.optJSONObject("rules").optInt("deploy", 5) : 5;
        final Dialog dialog = new Dialog(this.ctx);
        dialog.requestWindowFeature(1);
        LinearLayout col = col();
        col.setBackground(new Glass(this, FRIEND));
        col.setPadding(px(10.0f), 0, px(10.0f), px(10.0f));
        col.addView(head("Наёмники на вашу сторону", optInt + " Ж за выход каждого", FRIEND));
        final TextView text = text("", 12.0f, BONE, true);
        Runnable runnable = new Runnable() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda75
            @Override // java.lang.Runnable
            public final void run() {
                WarPage.lambda$pickMercs$64(zArr, text, optInt);
            }
        };
        ArrayList arrayList2 = new ArrayList();
        for (int i3 = 0; i3 < arrayList.size(); i3++) {
            arrayList2.add(mercPick((JSONObject) arrayList.get(i3), zArr, i3, runnable));
        }
        ScrollView scrollView = new ScrollView(this.ctx);
        scrollView.setVerticalScrollBarEnabled(false);
        LinearLayout col2 = col();
        grid(col2, arrayList2, 4);
        scrollView.addView(col2);
        col.addView(scrollView, new LinearLayout.LayoutParams(MATCH, 0, 1.0f));
        LinearLayout row = row();
        row.setPadding(0, px(8.0f), 0, 0);
        row.addView(text, new LinearLayout.LayoutParams(0, WRAP, 1.0f));
        row.addView(button("ОТМЕНА", ASH, false, new View.OnClickListener() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda76
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                dialog.dismiss();
            }
        }), new LinearLayout.LayoutParams(px(110.0f), WRAP));
        row.addView(new View(this.ctx), new LinearLayout.LayoutParams(px(6.0f), 1));
        row.addView(button("ВЫВЕСТИ", FRIEND, true, new View.OnClickListener() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda77
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                WarPage.this.m1840lambda$pickMercs$67$rustalkeranomalyWarPage(dialog, arrayList, zArr, str, view);
            }
        }), new LinearLayout.LayoutParams(px(130.0f), WRAP));
        col.addView(row);
        runnable.run();
        dialog.setContentView(col);
        dialog.show();
        Window window = dialog.getWindow();
        if (window != null) {
            window.setBackgroundDrawable(new ColorDrawable(0));
            DisplayMetrics displayMetrics = this.ctx.getResources().getDisplayMetrics();
            window.setLayout(Math.min((int) (displayMetrics.widthPixels * 0.88f), px(720.0f)), (int) (displayMetrics.heightPixels * 0.9f));
        }
    }

    static /* synthetic */ void lambda$pickMercs$64(boolean[] zArr, TextView textView, int i) {
        int i2 = 0;
        for (boolean z : zArr) {
            if (z) {
                i2++;
            }
        }
        textView.setText(i2 == 0 ? "Отметьте бойцов" : "Выбрано " + i2 + " · за выход " + (i * i2) + " Ж");
    }

    /* renamed from: lambda$pickMercs$67$ru-stalker-anomaly-WarPage, reason: not valid java name */
    /* synthetic */ void m1840lambda$pickMercs$67$rustalkeranomalyWarPage(Dialog dialog, List list, boolean[] zArr, String str, View view) {
        dialog.dismiss();
        final JSONArray jSONArray = new JSONArray();
        for (int i = 0; i < list.size(); i++) {
            if (zArr[i]) {
                jSONArray.put(((JSONObject) list.get(i)).optString("id"));
            }
        }
        JSONObject body = SocialApi.body("action", "bots", "battle", str);
        try {
            body.put("mercs", jSONArray);
        } catch (Exception unused) {
        }
        this.b.post("war", body, new Callback() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda34
            @Override // ru.stalker.anomaly.WarPage.Callback
            public final void done(ShopApi.Reply reply) {
                WarPage.this.m1839lambda$pickMercs$66$rustalkeranomalyWarPage(jSONArray, reply);
            }
        });
    }

    /* renamed from: lambda$pickMercs$66$ru-stalker-anomaly-WarPage, reason: not valid java name */
    /* synthetic */ void m1839lambda$pickMercs$66$rustalkeranomalyWarPage(JSONArray jSONArray, ShopApi.Reply reply) {
        String error;
        if (reply == null) {
            this.b.toast("Нет связи с сервером");
            return;
        }
        Bridge bridge = this.b;
        if (reply.ok()) {
            error = "Наёмники на вашей стороне: " + jSONArray.length();
        } else {
            error = SocialApi.error(reply);
        }
        bridge.toast(error);
    }

    private View mercPick(JSONObject jSONObject, final boolean[] zArr, final int i, final Runnable runnable) {
        final LinearLayout col = col();
        col.setPadding(px(8.0f), px(8.0f), px(8.0f), px(8.0f));
        LinearLayout row = row();
        row.addView(medal(-9455656, String.valueOf(jSONObject.optInt("level", 1)), 28));
        LinearLayout col2 = col();
        col2.setPadding(px(6.0f), 0, px(4.0f), 0);
        TextView text = text(jSONObject.optString("name"), 12.5f, BONE, true);
        text.setSingleLine(true);
        text.setEllipsize(TextUtils.TruncateAt.END);
        col2.addView(text);
        boolean optBoolean = jSONObject.optBoolean("busy");
        col2.addView(text(("clan".equals(jSONObject.optString("owner")) ? "клан" : "свой").concat(optBoolean ? " · занят" : ""), 10.0f, optBoolean ? AMBER : ASH, false));
        row.addView(col2, new LinearLayout.LayoutParams(0, WRAP, 1.0f));
        final View view = new View(this.ctx) { // from class: ru.stalker.anomaly.WarPage.8
            private final Paint p = new Paint(1);
            private final Path pa = new Path();

            @Override // android.view.View
            protected void onDraw(Canvas canvas) {
                float width = getWidth();
                float height = getHeight();
                float min = (Math.min(width, height) / 2.0f) - WarPage.this.px(1.0f);
                this.p.setStrokeWidth(WarPage.this.px(1.5f));
                if (zArr[i]) {
                    this.p.setStyle(Paint.Style.FILL);
                    this.p.setColor(WarPage.FRIEND);
                    canvas.drawCircle(width / 2.0f, height / 2.0f, min, this.p);
                    this.p.setStyle(Paint.Style.STROKE);
                    this.p.setStrokeWidth(WarPage.this.px(2.0f));
                    this.p.setColor(-16118512);
                    this.pa.reset();
                    this.pa.moveTo(0.28f * width, 0.52f * height);
                    this.pa.lineTo(0.44f * width, 0.68f * height);
                    this.pa.lineTo(width * 0.74f, height * 0.34f);
                    canvas.drawPath(this.pa, this.p);
                    return;
                }
                this.p.setStyle(Paint.Style.STROKE);
                this.p.setColor(WarPage.ASH);
                canvas.drawCircle(width / 2.0f, height / 2.0f, min, this.p);
            }
        };
        row.addView(view, new LinearLayout.LayoutParams(px(18.0f), px(18.0f)));
        col.addView(row);
        TextView text2 = text(jSONObject.optString("kitName", WarHud.KIT_NAME[Math.max(0, Math.min(4, jSONObject.optInt("kit")))]) + " · броня " + jSONObject.optString("armorName", armorName(jSONObject.optInt("armor"))), 10.5f, ASH, false);
        text2.setSingleLine(true);
        text2.setEllipsize(TextUtils.TruncateAt.END);
        text2.setPadding(0, px(6.0f), 0, 0);
        col.addView(text2);
        final Runnable runnable2 = new Runnable() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda29
            @Override // java.lang.Runnable
            public final void run() {
                WarPage.this.m1826lambda$mercPick$69$rustalkeranomalyWarPage(col, zArr, i, view);
            }
        };
        col.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda30
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                WarPage.lambda$mercPick$70(zArr, i, runnable2, runnable, view2);
            }
        });
        runnable2.run();
        return col;
    }

    /* renamed from: lambda$mercPick$69$ru-stalker-anomaly-WarPage, reason: not valid java name */
    /* synthetic */ void m1826lambda$mercPick$69$rustalkeranomalyWarPage(LinearLayout linearLayout, boolean[] zArr, int i, View view) {
        linearLayout.setBackground(new Glass(this, zArr[i] ? FRIEND : 0));
        view.invalidate();
    }

    static /* synthetic */ void lambda$mercPick$70(boolean[] zArr, int i, Runnable runnable, Runnable runnable2, View view) {
        zArr[i] = !zArr[i];
        runnable.run();
        runnable2.run();
    }

    private View landRow(JSONObject jSONObject, boolean z) {
        String str;
        String str2;
        LinearLayout row = row();
        row.setBackground(new Glass(this, 0));
        row.setPadding(px(12.0f), px(8.0f), px(12.0f), px(8.0f));
        row.addView(text(jSONObject.optString("name"), 13.5f, BONE, true), new LinearLayout.LayoutParams(0, WRAP, 1.0f));
        JSONObject optJSONObject = jSONObject.optJSONObject("owner");
        JSONObject optJSONObject2 = jSONObject.optJSONObject("leader");
        String str3 = "";
        if (z) {
            int optInt = jSONObject.optInt("mine");
            if (optJSONObject2 != null) {
                str3 = " · ведёт [" + optJSONObject2.optString("tag") + "]";
            }
            str2 = "ваших " + optInt + str3;
        } else {
            if (optJSONObject != null) {
                str = "[" + optJSONObject.optString("tag") + "]";
            } else {
                str = "ничья";
            }
            if (optJSONObject2 != null) {
                str3 = " ← [" + optJSONObject2.optString("tag") + "] " + jSONObject.optInt("leaderPoints");
            }
            str2 = str + str3;
        }
        TextView text = text(str2, 11.5f, z ? FRIEND : ASH, false);
        text.setSingleLine(true);
        row.addView(text);
        return row;
    }

    private View clanBlock(JSONObject jSONObject) {
        String str;
        int i;
        JSONArray jSONArray;
        JSONArray jSONArray2;
        int i2;
        String str2;
        LinearLayout col = col();
        JSONObject optJSONObject = jSONObject.optJSONObject("lands");
        String str3 = "mine";
        if (optJSONObject != null) {
            col.addView(head("Земли Зоны", "держат " + optJSONObject.optInt("held") + " из " + optJSONObject.optInt("total") + " · до итогов недели " + ((int) Math.ceil(optJSONObject.optLong("weekLeft") / 86400.0d)) + " д.", FOE));
            JSONObject optJSONObject2 = optJSONObject.optJSONObject("mine");
            if (this.b.myClan() != null && optJSONObject2 != null) {
                TextView text = text("Ваш клан держит " + optJSONObject2.optInt("held") + " " + SocialViews.plural(optJSONObject2.optInt("held"), "землю", "земли", "земель"), 12.5f, FRIEND, true);
                text.setPadding(px(2.0f), 0, 0, px(4.0f));
                col.addView(text);
                JSONArray optJSONArray = optJSONObject2.optJSONArray("week");
                for (int i3 = 0; optJSONArray != null && i3 < optJSONArray.length(); i3++) {
                    col.addView(landRow(optJSONArray.optJSONObject(i3), true), full(4));
                }
            }
            JSONArray optJSONArray2 = optJSONObject.optJSONArray("clans");
            int i4 = 0;
            while (optJSONArray2 != null && i4 < optJSONArray2.length()) {
                JSONObject optJSONObject3 = optJSONArray2.optJSONObject(i4);
                JSONObject optJSONObject4 = optJSONObject3.optJSONObject("clan");
                if (optJSONObject4 == null) {
                    str2 = str3;
                    jSONArray2 = optJSONArray2;
                    i2 = i4;
                } else {
                    LinearLayout row = row();
                    row.setBackground(new Glass(this, 0));
                    jSONArray2 = optJSONArray2;
                    i2 = i4;
                    str2 = str3;
                    row.setPadding(px(12.0f), px(8.0f), px(12.0f), px(8.0f));
                    row.addView(text((i2 + 1) + ".  [" + optJSONObject4.optString("tag") + "] " + optJSONObject4.optString("name"), 13.0f, SocialArt.clanColor(optJSONObject4.optInt("color")), true), new LinearLayout.LayoutParams(0, WRAP, 1.0f));
                    row.addView(text(optJSONObject3.optInt("lands") + " " + SocialViews.plural((long) optJSONObject3.optInt("lands"), "земля", "земли", "земель"), 12.5f, BONE, false));
                    final String optString = optJSONObject4.optString("id");
                    row.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda65
                        @Override // android.view.View.OnClickListener
                        public final void onClick(View view) {
                            WarPage.this.m1802lambda$clanBlock$71$rustalkeranomalyWarPage(optString, view);
                        }
                    });
                    col.addView(row, full(4));
                }
                i4 = i2 + 1;
                optJSONArray2 = jSONArray2;
                str3 = str2;
            }
            str = str3;
            JSONArray jSONArray3 = optJSONArray2;
            if (jSONArray3 == null || jSONArray3.length() == 0) {
                col.addView(hint("Пока ничья земля: клан, набравший за неделю больше всех влияния на локации, поставит там флаг."));
            }
            JSONArray optJSONArray3 = optJSONObject.optJSONArray("contested");
            if (optJSONArray3 != null && optJSONArray3.length() > 0) {
                col.addView(head("Идёт борьба", "хозяина обгоняют на этой неделе", -27588));
                for (int i5 = 0; i5 < optJSONArray3.length(); i5++) {
                    col.addView(landRow(optJSONArray3.optJSONObject(i5), false), full(4));
                }
            }
            JSONArray optJSONArray4 = optJSONObject.optJSONArray("wars");
            if (optJSONArray4 != null && optJSONArray4.length() > 0) {
                col.addView(head("Идут войны", "неделя: счёт — опыт бойцов и битвы", FOE));
                int i6 = 0;
                while (i6 < optJSONArray4.length()) {
                    JSONObject optJSONObject5 = optJSONArray4.optJSONObject(i6);
                    JSONObject optJSONObject6 = optJSONObject5.optJSONObject("a");
                    JSONObject optJSONObject7 = optJSONObject5.optJSONObject("b");
                    if (optJSONObject6 == null || optJSONObject7 == null) {
                        jSONArray = optJSONArray4;
                    } else {
                        LinearLayout row2 = row();
                        row2.setBackground(new Glass(this, 0));
                        jSONArray = optJSONArray4;
                        row2.setPadding(px(12.0f), px(8.0f), px(12.0f), px(8.0f));
                        TextView text2 = text("[" + optJSONObject6.optString("tag") + "]  " + optJSONObject5.optLong("scoreA") + " : " + optJSONObject5.optLong("scoreB") + "  [" + optJSONObject7.optString("tag") + "]", 13.0f, BONE, true);
                        text2.setSingleLine(true);
                        text2.setEllipsize(TextUtils.TruncateAt.END);
                        row2.addView(text2, new LinearLayout.LayoutParams(0, WRAP, 1.0f));
                        col.addView(row2, full(4));
                    }
                    i6++;
                    optJSONArray4 = jSONArray;
                }
            }
            JSONObject optJSONObject8 = optJSONObject.optJSONObject("influence");
            if (optJSONObject8 != null) {
                col.addView(hint("Битва кланов даёт влияние на землю локации боя: победа +" + optJSONObject8.optInt("battleWin") + ", поражение +" + optJSONObject8.optInt("battleLose") + " — и онлайн, и на локациях. Бойцы клана копят влияние и своими делами в игре."));
            }
        } else {
            str = "mine";
        }
        JSONObject optJSONObject9 = jSONObject.optJSONObject("cup");
        float f = 10.0f;
        if (optJSONObject9 != null) {
            col.addView(head("Кубок недели", "фонд " + optJSONObject9.optInt("pool") + " жетонов", -23462));
            LinearLayout col2 = col();
            col2.setBackground(new Glass(this, -23462));
            col2.setPadding(px(12.0f), px(10.0f), px(12.0f), px(10.0f));
            col2.addView(text("Взнос клана " + optJSONObject9.optInt("fee") + " · призы " + split(optJSONObject9.optJSONArray("split")) + " · кланов " + optJSONObject9.optInt("clans"), 12.5f, BONE, false));
            JSONArray optJSONArray5 = optJSONObject9.optJSONArray("top");
            for (int i7 = 0; optJSONArray5 != null && i7 < Math.min(3, optJSONArray5.length()); i7++) {
                JSONObject optJSONObject10 = optJSONArray5.optJSONObject(i7);
                JSONObject optJSONObject11 = optJSONObject10.optJSONObject("clan");
                if (optJSONObject11 != null) {
                    TextView text3 = text(optJSONObject10.optInt("place") + ". [" + optJSONObject11.optString("tag") + "] " + optJSONObject11.optString("name") + " — " + optJSONObject10.optInt("points") + " очков", 13.0f, SocialArt.clanColor(optJSONObject11.optInt("color")), true);
                    text3.setPadding(0, px(4.0f), 0, 0);
                    col2.addView(text3);
                }
            }
            JSONObject optJSONObject12 = optJSONObject9.optJSONObject(str);
            if (optJSONObject12 != null && optJSONObject12.optBoolean("joined")) {
                TextView text4 = text("Ваш клан в Кубке: " + optJSONObject12.optInt("points") + " очков" + (optJSONObject12.isNull("place") ? "" : ", " + optJSONObject12.optInt("place") + "-е место"), 12.5f, FRIEND, true);
                i = 0;
                text4.setPadding(0, px(6.0f), 0, 0);
                col2.addView(text4);
            } else {
                LinearLayout row3 = row();
                row3.setPadding(0, px(8.0f), 0, 0);
                row3.addView(button("ВНЕСТИ ИЗ КАЗНЫ", -23462, true, new View.OnClickListener() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda66
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        WarPage.this.m1803lambda$clanBlock$72$rustalkeranomalyWarPage(view);
                    }
                }));
                row3.addView(new View(this.ctx), new LinearLayout.LayoutParams(px(8.0f), 1));
                i = 0;
                row3.addView(button("СО СВОЕГО СЧЁТА", -23462, false, new View.OnClickListener() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda67
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        WarPage.this.m1804lambda$clanBlock$73$rustalkeranomalyWarPage(view);
                    }
                }));
                col2.addView(row3);
            }
            col.addView(col2, full(i));
        }
        JSONArray optJSONArray6 = jSONObject.optJSONArray("contracts");
        if (optJSONArray6 != null && optJSONArray6.length() > 0) {
            int i8 = FRIEND;
            col.addView(head("Контракты клана", "награда — в казну", FRIEND));
            int i9 = 0;
            while (i9 < optJSONArray6.length()) {
                JSONObject optJSONObject13 = optJSONArray6.optJSONObject(i9);
                LinearLayout col3 = col();
                col3.setBackground(new Glass(this, 0));
                col3.setPadding(px(12.0f), px(9.0f), px(12.0f), px(f));
                LinearLayout row4 = row();
                row4.addView(text(optJSONObject13.optString("title"), 13.0f, optJSONObject13.optBoolean("done") ? i8 : BONE, true), new LinearLayout.LayoutParams(0, WRAP, 1.0f));
                row4.addView(text(optJSONObject13.optBoolean("done") ? "выполнен" : "+" + optJSONObject13.optInt("reward"), 12.0f, optJSONObject13.optBoolean("done") ? i8 : AMBER, true));
                col3.addView(row4);
                View bar = bar(optJSONObject13.optInt("value") / Math.max(1, optJSONObject13.optInt("goal")), optJSONObject13.optBoolean("done") ? FRIEND : AMBER, 4);
                ((LinearLayout.LayoutParams) bar.getLayoutParams()).topMargin = px(6.0f);
                col3.addView(bar);
                col.addView(col3, full(4));
                i9++;
                f = 10.0f;
                i8 = FRIEND;
            }
        }
        return col;
    }

    /* renamed from: lambda$clanBlock$71$ru-stalker-anomaly-WarPage, reason: not valid java name */
    /* synthetic */ void m1802lambda$clanBlock$71$rustalkeranomalyWarPage(String str, View view) {
        this.b.openClan(str);
    }

    /* renamed from: lambda$clanBlock$72$ru-stalker-anomaly-WarPage, reason: not valid java name */
    /* synthetic */ void m1803lambda$clanBlock$72$rustalkeranomalyWarPage(View view) {
        cupJoin("clan");
    }

    /* renamed from: lambda$clanBlock$73$ru-stalker-anomaly-WarPage, reason: not valid java name */
    /* synthetic */ void m1804lambda$clanBlock$73$rustalkeranomalyWarPage(View view) {
        cupJoin("wallet");
    }

    private static String split(JSONArray jSONArray) {
        if (jSONArray == null) {
            return "";
        }
        StringBuilder sb = new StringBuilder();
        int i = 0;
        while (i < jSONArray.length()) {
            sb.append(i > 0 ? "/" : "");
            sb.append(jSONArray.optInt(i));
            sb.append('%');
            i++;
        }
        return sb.toString();
    }

    private void cupJoin(String str) {
        this.b.post("war", SocialApi.body("action", "cup_join", "source", str), new Callback() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda45
            @Override // ru.stalker.anomaly.WarPage.Callback
            public final void done(ShopApi.Reply reply) {
                WarPage.this.m1807lambda$cupJoin$74$rustalkeranomalyWarPage(reply);
            }
        });
    }

    /* renamed from: lambda$cupJoin$74$ru-stalker-anomaly-WarPage, reason: not valid java name */
    /* synthetic */ void m1807lambda$cupJoin$74$rustalkeranomalyWarPage(ShopApi.Reply reply) {
        if (reply == null) {
            this.b.toast("Нет связи с сервером");
            return;
        }
        this.b.toast(reply.ok() ? "Клан в Кубке недели" : SocialApi.error(reply));
        if (reply.ok()) {
            open();
        }
    }

    private View tops() {
        LinearLayout col = col();
        HorizontalScrollView horizontalScrollView = new HorizontalScrollView(this.ctx);
        horizontalScrollView.setHorizontalScrollBarEnabled(false);
        LinearLayout row = row();
        final LinearLayout col2 = col();
        final TextView[] textViewArr = new TextView[BOARDS.length];
        final int i = 0;
        while (true) {
            String[][] strArr = BOARDS;
            if (i < strArr.length) {
                final TextView text = text(strArr[i][1], 13.0f, ASH, true);
                text.setPadding(px(12.0f), px(8.0f), px(12.0f), px(8.0f));
                text.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda42
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        WarPage.this.m1855lambda$tops$75$rustalkeranomalyWarPage(textViewArr, text, i, col2, view);
                    }
                });
                textViewArr[i] = text;
                row.addView(text);
                i++;
            } else {
                horizontalScrollView.addView(row);
                col.addView(horizontalScrollView);
                col.addView(col2, full(4));
                textViewArr[0].setTextColor(BONE);
                loadBoard(strArr[0][0], col2);
                return col;
            }
        }
    }

    /* renamed from: lambda$tops$75$ru-stalker-anomaly-WarPage, reason: not valid java name */
    /* synthetic */ void m1855lambda$tops$75$rustalkeranomalyWarPage(TextView[] textViewArr, TextView textView, int i, LinearLayout linearLayout, View view) {
        for (TextView textView2 : textViewArr) {
            textView2.setTextColor(ASH);
        }
        textView.setTextColor(BONE);
        loadBoard(BOARDS[i][0], linearLayout);
    }

    private void loadBoard(final String str, final LinearLayout linearLayout) {
        String str2;
        JSONArray optJSONArray;
        linearLayout.removeAllViews();
        int i = 0;
        if (str.startsWith("cb_")) {
            JSONObject jSONObject = this.cb;
            if (jSONObject == null) {
                optJSONArray = null;
            } else {
                optJSONArray = jSONObject.optJSONArray("cb_clans".equals(str) ? "rating" : "fighters");
            }
            if (optJSONArray == null || optJSONArray.length() == 0) {
                linearLayout.addView(text(this.cb == null ? "Нет связи со штабом битв" : "Первая битва откроет таблицу.", 12.0f, ASH, false));
                return;
            }
            while (i < Math.min(10, optJSONArray.length())) {
                JSONObject optJSONObject = optJSONArray.optJSONObject(i);
                i++;
                linearLayout.addView(cbTopRow(str, optJSONObject, i), full(3));
            }
            return;
        }
        linearLayout.addView(text("Загрузка…", 12.0f, ASH, false));
        Bridge bridge = this.b;
        if (bridge.me() != null) {
            str2 = "&me=" + this.b.me();
        } else {
            str2 = "";
        }
        bridge.get("war?v=top&board=" + str + "&period=season" + str2, new Callback() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda64
            @Override // ru.stalker.anomaly.WarPage.Callback
            public final void done(ShopApi.Reply reply) {
                WarPage.this.m1820lambda$loadBoard$76$rustalkeranomalyWarPage(linearLayout, str, reply);
            }
        });
    }

    /* renamed from: lambda$loadBoard$76$ru-stalker-anomaly-WarPage, reason: not valid java name */
    /* synthetic */ void m1820lambda$loadBoard$76$rustalkeranomalyWarPage(LinearLayout linearLayout, String str, ShopApi.Reply reply) {
        linearLayout.removeAllViews();
        if (reply == null || !reply.ok()) {
            linearLayout.addView(text("Нет связи с сервером", 12.0f, ASH, false));
            return;
        }
        JSONArray optJSONArray = reply.body.optJSONArray("list");
        if (optJSONArray == null || optJSONArray.length() == 0) {
            linearLayout.addView(text("Пока пусто — сезон только начался.", 12.0f, ASH, false));
            return;
        }
        for (int i = 0; i < Math.min(10, optJSONArray.length()); i++) {
            linearLayout.addView(topRow(str, optJSONArray.optJSONObject(i)), full(3));
        }
        JSONObject optJSONObject = reply.body.optJSONObject("mine");
        if (optJSONObject == null || optJSONObject.isNull("place") || optJSONObject.optInt("place") <= 10) {
            return;
        }
        TextView text = text("Вы: " + optJSONObject.optInt("place") + "-е место · " + optJSONObject.optString("v"), 12.5f, FRIEND, true);
        text.setPadding(px(6.0f), px(6.0f), 0, 0);
        linearLayout.addView(text);
    }

    private View topRow(String str, JSONObject jSONObject) {
        String str2;
        String str3;
        String str4;
        String str5;
        int i;
        LinearLayout row = row();
        row.setBackground(new Glass(this, 0));
        row.setPadding(px(10.0f), px(8.0f), px(10.0f), px(8.0f));
        int optInt = jSONObject.optInt("place");
        TextView text = text(String.valueOf(optInt), 16.0f, optInt == 1 ? -23462 : optInt <= 3 ? BONE : ASH, true);
        text.setMinWidth(px(26.0f));
        row.addView(text);
        final JSONObject optJSONObject = jSONObject.optJSONObject("profile");
        str2 = "";
        if ("clans".equals(str)) {
            JSONObject optJSONObject2 = jSONObject.optJSONObject("clan");
            if (optJSONObject2 != null) {
                str2 = "[" + optJSONObject2.optString("tag") + "] " + optJSONObject2.optString("name");
            }
            i = optJSONObject2 != null ? SocialArt.clanColor(optJSONObject2.optInt("color")) : BONE;
            str5 = jSONObject.optInt("wins") + "–" + jSONObject.optInt("losses") + " · серия " + jSONObject.optInt("streak");
            str4 = str2;
        } else {
            String optString = optJSONObject != null ? optJSONObject.optString("nick") : "";
            JSONObject optJSONObject3 = optJSONObject != null ? optJSONObject.optJSONObject("clan") : null;
            JSONObject optJSONObject4 = optJSONObject != null ? optJSONObject.optJSONObject("league") : null;
            if (optJSONObject3 != null) {
                str3 = "[" + optJSONObject3.optString("tag") + "] ";
            } else {
                str3 = "";
            }
            str2 = optJSONObject4 != null ? optJSONObject4.optString("name") : "";
            str4 = optString;
            str5 = str3 + str2;
            i = BONE;
        }
        LinearLayout col = col();
        col.addView(text(str4, 14.0f, i, true));
        if (str5 != null && !str5.isEmpty()) {
            col.addView(text(str5, 11.0f, ASH, false));
        }
        row.addView(col, new LinearLayout.LayoutParams(0, WRAP, 1.0f));
        row.addView(text("clans".equals(str) ? String.valueOf(jSONObject.optInt("rating")) : jSONObject.optString("v"), 16.0f, AMBER, true));
        if (optJSONObject != null && !optJSONObject.optString("id").equals(this.b.me())) {
            row.setOnLongClickListener(new View.OnLongClickListener() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda28
                @Override // android.view.View.OnLongClickListener
                public final boolean onLongClick(View view) {
                    return WarPage.this.m1854lambda$topRow$77$rustalkeranomalyWarPage(optJSONObject, view);
                }
            });
        }
        return row;
    }

    /* renamed from: lambda$topRow$77$ru-stalker-anomaly-WarPage, reason: not valid java name */
    /* synthetic */ boolean m1854lambda$topRow$77$rustalkeranomalyWarPage(JSONObject jSONObject, View view) {
        bounty(jSONObject);
        return true;
    }

    private void bounty(final JSONObject jSONObject) {
        final int[] iArr = {100, 300, 1000, 3000};
        String[] strArr = new String[4];
        for (int i = 0; i < 4; i++) {
            strArr[i] = iArr[i] + " жетонов (+10% сбор Зоны)";
        }
        new AlertDialog.Builder(this.ctx).setTitle("Награда за голову: " + jSONObject.optString("nick")).setItems(strArr, new DialogInterface.OnClickListener() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda47
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i2) {
                WarPage.this.m1781lambda$bounty$79$rustalkeranomalyWarPage(jSONObject, iArr, dialogInterface, i2);
            }
        }).setNegativeButton("Отмена", (DialogInterface.OnClickListener) null).show();
    }

    /* renamed from: lambda$bounty$79$ru-stalker-anomaly-WarPage, reason: not valid java name */
    /* synthetic */ void m1781lambda$bounty$79$rustalkeranomalyWarPage(final JSONObject jSONObject, final int[] iArr, DialogInterface dialogInterface, final int i) {
        this.b.post("war", SocialApi.body("action", "bounty", "target", jSONObject.optString("id"), "amount", Integer.valueOf(iArr[i])), new Callback() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda39
            @Override // ru.stalker.anomaly.WarPage.Callback
            public final void done(ShopApi.Reply reply) {
                WarPage.this.m1780lambda$bounty$78$rustalkeranomalyWarPage(jSONObject, iArr, i, reply);
            }
        });
    }

    /* renamed from: lambda$bounty$78$ru-stalker-anomaly-WarPage, reason: not valid java name */
    /* synthetic */ void m1780lambda$bounty$78$rustalkeranomalyWarPage(JSONObject jSONObject, int[] iArr, int i, ShopApi.Reply reply) {
        String error;
        if (reply == null) {
            this.b.toast("Нет связи с сервером");
            return;
        }
        Bridge bridge = this.b;
        if (reply.ok()) {
            error = "Награда объявлена: кто убьёт " + jSONObject.optString("nick") + " в онлайн-бою, получит " + iArr[i];
        } else {
            error = SocialApi.error(reply);
        }
        bridge.toast(error);
    }

    private View shopEntry(JSONObject jSONObject) {
        LinearLayout row = row();
        row.setBackground(new Glass(this, AMBER));
        row.setPadding(px(12.0f), px(12.0f), px(12.0f), px(12.0f));
        LinearLayout col = col();
        col.addView(text("Карточки бойца, знамёна клана, победные кличи", 14.0f, BONE, true));
        col.addView(text("Боевой пропуск сезона: награды на каждом уровне и жетоны назад", 12.0f, ASH, false));
        row.addView(col, new LinearLayout.LayoutParams(0, WRAP, 1.0f));
        row.addView(button("ОТКРЫТЬ", AMBER, true, new View.OnClickListener() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda91
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                WarPage.this.m1850lambda$shopEntry$80$rustalkeranomalyWarPage(view);
            }
        }));
        return row;
    }

    /* renamed from: lambda$shopEntry$80$ru-stalker-anomaly-WarPage, reason: not valid java name */
    /* synthetic */ void m1850lambda$shopEntry$80$rustalkeranomalyWarPage(View view) {
        this.b.go(new WarPage$$ExternalSyntheticLambda44(this));
    }

    void shop() {
        String str;
        this.b.loading("Открываю лавку облика…");
        Bridge bridge = this.b;
        if (bridge.me() != null) {
            str = "&me=" + this.b.me();
        } else {
            str = "";
        }
        bridge.get("war?v=shop" + str, new Callback() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda41
            @Override // ru.stalker.anomaly.WarPage.Callback
            public final void done(ShopApi.Reply reply) {
                WarPage.this.m1849lambda$shop$81$rustalkeranomalyWarPage(reply);
            }
        });
    }

    /* renamed from: lambda$shop$81$ru-stalker-anomaly-WarPage, reason: not valid java name */
    /* synthetic */ void m1849lambda$shop$81$rustalkeranomalyWarPage(ShopApi.Reply reply) {
        if (reply == null || !reply.ok()) {
            this.b.error(reply == null ? "Нет связи с сервером" : SocialApi.error(reply), new WarPage$$ExternalSyntheticLambda44(this));
        } else {
            renderShop(reply.body);
        }
    }

    private LinearLayout tabsRow(String[] strArr, int i, final Pick pick) {
        LinearLayout row = row();
        final TextView[] textViewArr = new TextView[strArr.length];
        final int i2 = 0;
        while (i2 < strArr.length) {
            TextView text = text(strArr[i2], 12.0f, i2 == i ? BONE : ASH, true);
            text.setGravity(17);
            text.setLetterSpacing(0.1f);
            text.setSingleLine(true);
            text.setEllipsize(TextUtils.TruncateAt.END);
            text.setPadding(px(4.0f), px(7.0f), px(4.0f), px(7.0f));
            if (i2 == i) {
                text.setBackground(new Glass(this, AMBER));
            }
            text.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda19
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    WarPage.this.m1852lambda$tabsRow$82$rustalkeranomalyWarPage(textViewArr, i2, pick, view);
                }
            });
            textViewArr[i2] = text;
            row.addView(text, new LinearLayout.LayoutParams(0, WRAP, 1.0f));
            i2++;
        }
        return row;
    }

    /* renamed from: lambda$tabsRow$82$ru-stalker-anomaly-WarPage, reason: not valid java name */
    /* synthetic */ void m1852lambda$tabsRow$82$rustalkeranomalyWarPage(TextView[] textViewArr, int i, Pick pick, View view) {
        int i2 = 0;
        while (i2 < textViewArr.length) {
            textViewArr[i2].setTextColor(i2 == i ? BONE : ASH);
            textViewArr[i2].setBackground(i2 == i ? new Glass(this, AMBER) : null);
            i2++;
        }
        pick.on(i);
    }

    private void grid(LinearLayout linearLayout, List<View> list, int i) {
        int i2 = 0;
        while (i2 < list.size()) {
            LinearLayout row = row();
            row.setBaselineAligned(false);
            row.setGravity(48);
            for (int i3 = 0; i3 < i; i3++) {
                int i4 = i2 + i3;
                View view = i4 < list.size() ? list.get(i4) : new View(this.ctx);
                LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, MATCH, 1.0f);
                if (i3 > 0) {
                    layoutParams.leftMargin = px(6.0f);
                }
                row.addView(view, layoutParams);
            }
            linearLayout.addView(row, full(i2 == 0 ? 4 : 6));
            i2 += i;
        }
    }

    private TextView compact(TextView textView) {
        textView.setTextSize(2, 12.0f);
        textView.setPadding(px(6.0f), px(6.0f), px(6.0f), px(6.0f));
        return textView;
    }

    private TextView hint(String str) {
        TextView text = text(str, 11.0f, ASH, false);
        text.setPadding(px(2.0f), px(6.0f), px(2.0f), px(2.0f));
        return text;
    }

    private void renderShop(final JSONObject jSONObject) {
        LinearLayout row = row();
        row.setGravity(112);
        row.setBaselineAligned(false);
        row.setPadding(0, px(2.0f), 0, px(2.0f));
        JSONObject optJSONObject = jSONObject.optJSONObject("pass");
        row.addView(passPlate(optJSONObject), new LinearLayout.LayoutParams(0, MATCH, 0.29f));
        final ArrayList arrayList = new ArrayList();
        ArrayList arrayList2 = new ArrayList();
        if (optJSONObject != null) {
            arrayList.add("pass");
            arrayList2.add("ПРОПУСК");
        }
        arrayList.add("card");
        arrayList2.add("КАРТОЧКИ");
        arrayList.add("banner");
        arrayList2.add("ЗНАМЁНА");
        arrayList.add("cry");
        arrayList2.add("КЛИЧИ");
        if (jSONObject.optJSONObject("bounty") != null) {
            arrayList.add("bounty");
            arrayList2.add("ЗА ГОЛОВУ");
        }
        String str = this.shopTab;
        if (str == null || !arrayList.contains(str)) {
            this.shopTab = (String) arrayList.get(0);
        }
        LinearLayout col = col();
        col.setBackground(new Glass(this, BONE));
        col.setPadding(px(8.0f), px(6.0f), px(8.0f), px(6.0f));
        final ScrollView scrollView = new ScrollView(this.ctx);
        scrollView.setVerticalScrollBarEnabled(false);
        col.addView(tabsRow((String[]) arrayList2.toArray(new String[0]), arrayList.indexOf(this.shopTab), new Pick() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda90
            @Override // ru.stalker.anomaly.WarPage.Pick
            public final void on(int i) {
                WarPage.this.m1844lambda$renderShop$83$rustalkeranomalyWarPage(arrayList, scrollView, jSONObject, i);
            }
        }));
        col.addView(scrollView, new LinearLayout.LayoutParams(MATCH, 0, 1.0f));
        fillShop(scrollView, jSONObject);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, MATCH, 0.71f);
        layoutParams.leftMargin = px(8.0f);
        row.addView(col, layoutParams);
        this.b.show(row);
    }

    /* renamed from: lambda$renderShop$83$ru-stalker-anomaly-WarPage, reason: not valid java name */
    /* synthetic */ void m1844lambda$renderShop$83$rustalkeranomalyWarPage(List list, ScrollView scrollView, JSONObject jSONObject, int i) {
        this.shopTab = (String) list.get(i);
        fillShop(scrollView, jSONObject);
    }

    private void fillShop(ScrollView scrollView, JSONObject jSONObject) {
        String str;
        scrollView.removeAllViews();
        scrollView.scrollTo(0, 0);
        LinearLayout col = col();
        col.setPadding(0, 0, 0, px(8.0f));
        List<View> arrayList = new ArrayList<>();
        if ("pass".equals(this.shopTab)) {
            JSONObject optJSONObject = jSONObject.optJSONObject("pass");
            boolean optBoolean = optJSONObject.optBoolean("premium");
            col.addView(hint("Сверху — награда для всех, снизу — платной ветки" + (optBoolean ? " (открыта)" : "") + ". Золотые уровни пройдены."));
            JSONArray optJSONArray = optJSONObject.optJSONArray("track");
            for (int i = 0; optJSONArray != null && i < optJSONArray.length(); i++) {
                arrayList.add(passCell(optJSONArray.optJSONObject(i), optJSONObject.optInt("level"), optBoolean));
            }
            grid(col, arrayList, 5);
        } else if ("bounty".equals(this.shopTab)) {
            JSONObject optJSONObject2 = jSONObject.optJSONObject("bounty");
            LinearLayout col2 = col();
            col2.setBackground(new Glass(this, FOE));
            col2.setPadding(px(12.0f), px(10.0f), px(12.0f), px(12.0f));
            col2.addView(text("НАГРАДА ЗА ГОЛОВУ", 15.0f, BONE, true));
            TextView text = text("от " + optJSONObject2.optInt("min") + " до " + optJSONObject2.optInt("max") + " жетонов · срок " + optJSONObject2.optInt("days") + " " + SocialViews.plural(optJSONObject2.optInt("days"), "день", "дня", "дней"), 11.5f, FOE, true);
            text.setPadding(0, px(3.0f), 0, 0);
            col2.addView(text);
            TextView text2 = text("Удержите палец на бойце в таблицах сезона — и назначьте награду за его голову. Кто убьёт его в онлайн-бою за " + optJSONObject2.optInt("days") + " дней, получит жетоны; никто — жетоны вернутся вам (сбор Зоны " + optJSONObject2.optInt("fee") + "% не возвращается).", 12.0f, -3093568, false);
            text2.setPadding(0, px(8.0f), 0, 0);
            col2.addView(text2);
            col.addView(col2, full(6));
        } else {
            JSONArray optJSONArray2 = jSONObject.optJSONArray("owned");
            JSONArray optJSONArray3 = jSONObject.optJSONArray("clanOwned");
            JSONObject optJSONObject3 = jSONObject.optJSONObject("active");
            if ("card".equals(this.shopTab)) {
                str = "Карточку видит убитый вами и все на табло";
            } else {
                str = "banner".equals(this.shopTab) ? "Знамя — над вашим кланом в бою и на табло" : "Клич — заставка, когда ваша сторона побеждает";
            }
            col.addView(hint(str));
            JSONArray optJSONArray4 = jSONObject.optJSONArray("items");
            for (int i2 = 0; optJSONArray4 != null && i2 < optJSONArray4.length(); i2++) {
                JSONObject optJSONObject4 = optJSONArray4.optJSONObject(i2);
                if (this.shopTab.equals(optJSONObject4.optString("kind"))) {
                    arrayList.add(itemCard(optJSONObject4, contains(optJSONArray2, optJSONObject4.optString("id")) || contains(optJSONArray3, optJSONObject4.optString("id")), optJSONObject3 != null && optJSONObject4.optString("id").equals(optJSONObject3.optString(this.shopTab))));
                }
            }
            if (arrayList.isEmpty()) {
                col.addView(hint("Пока пусто — новые появятся с сезоном."));
            }
            grid(col, arrayList, "banner".equals(this.shopTab) ? 4 : 3);
        }
        scrollView.addView(col);
    }

    private View passPlate(final JSONObject jSONObject) {
        float f;
        String str;
        JSONObject jSONObject2;
        int i;
        FrameLayout frameLayout = new FrameLayout(this.ctx);
        frameLayout.setBackground(heroBg());
        LinearLayout col = col();
        col.setPadding(px(12.0f), px(10.0f), px(12.0f), px(10.0f));
        TextView text = text("БОЕВОЙ ПРОПУСК" + (jSONObject != null ? " · СЕЗОН " + jSONObject.optInt("season") : ""), 10.5f, -20368, true);
        text.setLetterSpacing(0.18f);
        text.setSingleLine(true);
        col.addView(text);
        if (jSONObject == null) {
            TextView text2 = text("Пропуск откроется вместе с сезоном. Карточки, знамёна и кличи — во вкладках справа.", 12.0f, BONE, false);
            text2.setPadding(0, px(12.0f), 0, 0);
            col.addView(text2);
            frameLayout.addView(col, new FrameLayout.LayoutParams(MATCH, MATCH));
            return frameLayout;
        }
        int optInt = jSONObject.optInt("level");
        int max = Math.max(1, jSONObject.optInt("levels"));
        boolean optBoolean = jSONObject.optBoolean("premium");
        LinearLayout row = row();
        row.setPadding(0, px(9.0f), 0, 0);
        row.addView(medal(GOLD, String.valueOf(optInt), 46));
        LinearLayout col2 = col();
        col2.setPadding(px(9.0f), 0, 0, 0);
        col2.addView(text("Уровень " + optInt, 17.0f, GOLD, true));
        col2.addView(text("из " + max + (optBoolean ? " · платная ветка" : " · бесплатная ветка"), 11.0f, BONE, false));
        row.addView(col2, new LinearLayout.LayoutParams(0, WRAP, 1.0f));
        col.addView(row);
        int optInt2 = jSONObject.optInt("perLevel", 0);
        if (optInt2 > 0 && jSONObject.has("points") && optInt < max) {
            int optInt3 = jSONObject.optInt("points") % optInt2;
            f = optInt3 / optInt2;
            str = "до уровня " + (optInt + 1) + " — ещё " + (optInt2 - optInt3) + " очков";
        } else {
            f = optInt / max;
            str = "пройдено " + optInt + " из " + max + " уровней";
        }
        View bar = bar(f, GOLD, 4);
        ((LinearLayout.LayoutParams) bar.getLayoutParams()).topMargin = px(8.0f);
        col.addView(bar);
        TextView text3 = text(str, 10.5f, ASH, false);
        text3.setPadding(0, px(3.0f), 0, 0);
        col.addView(text3);
        JSONArray optJSONArray = jSONObject.optJSONArray("track");
        for (int i2 = 0; optJSONArray != null && i2 < optJSONArray.length(); i2++) {
            if (optJSONArray.optJSONObject(i2).optInt("level") > optInt) {
                jSONObject2 = optJSONArray.optJSONObject(i2);
                break;
            }
        }
        jSONObject2 = null;
        LinearLayout col3 = col();
        col3.setBackground(new Glass(this, 0));
        col3.setPadding(px(9.0f), px(7.0f), px(9.0f), px(7.0f));
        if (jSONObject2 != null) {
            TextView text4 = text("СЛЕДУЮЩАЯ НАГРАДА · УР. " + jSONObject2.optInt("level"), 10.0f, ASH, true);
            text4.setLetterSpacing(0.1f);
            col3.addView(text4);
            TextView text5 = text("для всех: " + reward(jSONObject2.optJSONObject("free")), 12.0f, BONE, true);
            text5.setSingleLine(true);
            text5.setEllipsize(TextUtils.TruncateAt.END);
            text5.setPadding(0, px(4.0f), 0, 0);
            col3.addView(text5);
            i = 1;
            TextView text6 = text("платная: " + reward(jSONObject2.optJSONObject("paid")), 12.0f, optBoolean ? GOLD : -4615308, true);
            text6.setSingleLine(true);
            text6.setEllipsize(TextUtils.TruncateAt.END);
            text6.setPadding(0, px(2.0f), 0, 0);
            col3.addView(text6);
        } else {
            i = 1;
            col3.addView(text("Все уровни пройдены", 12.0f, GOLD, true));
        }
        col.addView(col3, full(9));
        col.addView(new View(this.ctx), new LinearLayout.LayoutParams(i, 0, 1.0f));
        if (optBoolean) {
            col.addView(text("Платная ветка открыта — " + jSONObject.optInt("tokensBack") + " жетонов вернётся по уровням", 11.0f, GOLD, true));
        } else {
            TextView text7 = text(jSONObject.optInt("tokensBack") + " жетонов вернётся на платной ветке", 10.5f, ASH, false);
            text7.setPadding(0, 0, 0, px(5.0f));
            col.addView(text7);
            col.addView(button("ПЛАТНАЯ ВЕТКА · " + jSONObject.optInt("price") + " Ж", GOLD, true, new View.OnClickListener() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda83
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    WarPage.this.m1831lambda$passPlate$84$rustalkeranomalyWarPage(jSONObject, view);
                }
            }), full(0));
        }
        frameLayout.addView(col, new FrameLayout.LayoutParams(MATCH, MATCH));
        return frameLayout;
    }

    /* renamed from: lambda$passPlate$84$ru-stalker-anomaly-WarPage, reason: not valid java name */
    /* synthetic */ void m1831lambda$passPlate$84$rustalkeranomalyWarPage(JSONObject jSONObject, View view) {
        buy("pass", jSONObject.optInt("price"));
    }

    private static boolean contains(JSONArray jSONArray, String str) {
        for (int i = 0; jSONArray != null && i < jSONArray.length(); i++) {
            if (str.equals(jSONArray.optString(i))) {
                return true;
            }
        }
        return false;
    }

    private View passCell(JSONObject jSONObject, int i, boolean z) {
        LinearLayout col = col();
        col.setGravity(1);
        col.setPadding(px(4.0f), px(7.0f), px(4.0f), px(7.0f));
        int optInt = jSONObject.optInt("level");
        int i2 = 0;
        boolean z2 = optInt <= i;
        boolean z3 = optInt == i + 1;
        TextView text = text("УР. " + optInt, 12.0f, z2 ? GOLD : z3 ? BONE : ASH, true);
        String reward = reward(jSONObject.optJSONObject("free"));
        int i3 = DIM;
        TextView text2 = text(reward, 10.5f, z2 ? BONE : z3 ? -3093568 : DIM, false);
        String reward2 = reward(jSONObject.optJSONObject("paid"));
        if (z && z2) {
            i3 = GOLD;
        } else if (z3) {
            i3 = -4615308;
        }
        TextView[] textViewArr = {text, text2, text(reward2, 10.5f, i3, true)};
        int i4 = 0;
        while (i4 < 3) {
            textViewArr[i4].setGravity(17);
            textViewArr[i4].setSingleLine(true);
            textViewArr[i4].setEllipsize(TextUtils.TruncateAt.END);
            if (i4 > 0) {
                textViewArr[i4].setPadding(0, px(i4 == 1 ? 5.0f : 3.0f), 0, 0);
            }
            col.addView(textViewArr[i4]);
            i4++;
        }
        if (z2) {
            i2 = GOLD;
        } else if (z3) {
            i2 = BONE;
        }
        col.setBackground(new Glass(this, i2));
        return col;
    }

    private static String reward(JSONObject jSONObject) {
        if (jSONObject == null) {
            return "—";
        }
        String optString = jSONObject.optString("kind");
        if (!"tokens".equals(optString)) {
            return "card".equals(optString) ? "карточка" : "banner".equals(optString) ? "знамя" : "cry".equals(optString) ? "клич" : jSONObject.optString("name", optString);
        }
        return jSONObject.optInt("tokens") + " ж.";
    }

    private View itemCard(final JSONObject jSONObject, boolean z, final boolean z2) {
        String str;
        TextView text;
        final String optString = jSONObject.optString("id");
        final String optString2 = jSONObject.optString("kind");
        final boolean equals = "banner".equals(optString2);
        LinearLayout col = col();
        col.setBackground(new Glass(this, z2 ? FRIEND : z ? AMBER : 0));
        col.setPadding(px(6.0f), px(6.0f), px(6.0f), px(6.0f));
        final Bitmap res = SocialArt.res(this.ctx, "wb_" + optString);
        col.addView(new View(this.ctx) { // from class: ru.stalker.anomaly.WarPage.9
            private final Paint p = new Paint(3);

            @Override // android.view.View
            protected void onDraw(Canvas canvas) {
                RectF rectF = new RectF(0.0f, 0.0f, getWidth(), getHeight());
                if (res == null || equals) {
                    this.p.setShader(new LinearGradient(0.0f, 0.0f, getWidth(), getHeight(), -14274502, -16118512, Shader.TileMode.CLAMP));
                    canvas.drawRect(rectF, this.p);
                    this.p.setShader(null);
                }
                if (res != null) {
                    float min = equals ? Math.min(rectF.width() / res.getWidth(), rectF.height() / res.getHeight()) : Math.max(rectF.width() / res.getWidth(), rectF.height() / res.getHeight());
                    canvas.save();
                    canvas.clipRect(rectF);
                    float width = (res.getWidth() * min) / 2.0f;
                    float height = (res.getHeight() * min) / 2.0f;
                    canvas.drawBitmap(res, (Rect) null, new RectF(rectF.centerX() - width, rectF.centerY() - height, rectF.centerX() + width, rectF.centerY() + height), this.p);
                    canvas.restore();
                }
            }
        }, new LinearLayout.LayoutParams(MATCH, px(equals ? 92.0f : 56.0f)));
        TextView text2 = text(jSONObject.optString("name"), 12.5f, BONE, true);
        text2.setPadding(0, px(5.0f), 0, px(5.0f));
        text2.setEllipsize(TextUtils.TruncateAt.END);
        text2.setSingleLine(true);
        col.addView(text2);
        col.addView(new View(this.ctx), new LinearLayout.LayoutParams(1, 0, 1.0f));
        String optString3 = jSONObject.optString("source");
        if (z) {
            text = compact(button(z2 ? "НАДЕТО" : "НАДЕТЬ", FRIEND, !z2, new View.OnClickListener() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda69
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    WarPage.this.m1817lambda$itemCard$85$rustalkeranomalyWarPage(optString2, z2, optString, view);
                }
            }));
        } else if ("shop".equals(optString3)) {
            text = compact(button(jSONObject.optInt("price") + " Ж", AMBER, true, new View.OnClickListener() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda70
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    WarPage.this.m1818lambda$itemCard$86$rustalkeranomalyWarPage(optString, jSONObject, view);
                }
            }));
        } else {
            if ("pass".equals(optString3)) {
                str = "пропуск, ур. " + jSONObject.optInt("level");
            } else {
                str = "league".equals(optString3) ? "награда лиги" : "cup".equals(optString3) ? "Кубок недели" : "front".equals(optString3) ? "земли Зоны" : "";
            }
            text = text(str, 11.0f, ASH, false);
            text.setGravity(17);
            text.setPadding(0, px(6.0f), 0, px(6.0f));
        }
        col.addView(text, new LinearLayout.LayoutParams(MATCH, WRAP));
        return col;
    }

    /* renamed from: lambda$itemCard$85$ru-stalker-anomaly-WarPage, reason: not valid java name */
    /* synthetic */ void m1817lambda$itemCard$85$rustalkeranomalyWarPage(String str, boolean z, String str2, View view) {
        if (z) {
            str2 = null;
        }
        equip(str, str2);
    }

    /* renamed from: lambda$itemCard$86$ru-stalker-anomaly-WarPage, reason: not valid java name */
    /* synthetic */ void m1818lambda$itemCard$86$rustalkeranomalyWarPage(String str, JSONObject jSONObject, View view) {
        buy(str, jSONObject.optInt("price"));
    }

    private void buy(final String str, int i) {
        new AlertDialog.Builder(this.ctx).setTitle("Покупка").setMessage("Списать " + i + " жетонов?").setPositiveButton("Купить", new DialogInterface.OnClickListener() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda89
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i2) {
                WarPage.this.m1783lambda$buy$88$rustalkeranomalyWarPage(str, dialogInterface, i2);
            }
        }).setNegativeButton("Отмена", (DialogInterface.OnClickListener) null).show();
    }

    /* renamed from: lambda$buy$88$ru-stalker-anomaly-WarPage, reason: not valid java name */
    /* synthetic */ void m1783lambda$buy$88$rustalkeranomalyWarPage(String str, DialogInterface dialogInterface, int i) {
        this.b.post("war", SocialApi.body("action", "buy", "item", str), new Callback() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda51
            @Override // ru.stalker.anomaly.WarPage.Callback
            public final void done(ShopApi.Reply reply) {
                WarPage.this.m1782lambda$buy$87$rustalkeranomalyWarPage(reply);
            }
        });
    }

    /* renamed from: lambda$buy$87$ru-stalker-anomaly-WarPage, reason: not valid java name */
    /* synthetic */ void m1782lambda$buy$87$rustalkeranomalyWarPage(ShopApi.Reply reply) {
        if (reply == null) {
            this.b.toast("Нет связи с сервером");
            return;
        }
        this.b.toast(reply.ok() ? "Куплено" : SocialApi.error(reply));
        if (reply.ok()) {
            shop();
        }
    }

    private void equip(String str, String str2) {
        JSONObject body = SocialApi.body("action", "equip");
        Object obj = str2;
        if (str2 == null) {
            try {
                obj = JSONObject.NULL;
            } catch (Exception unused) {
            }
        }
        body.put(str, obj);
        this.b.post("war", body, new Callback() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda85
            @Override // ru.stalker.anomaly.WarPage.Callback
            public final void done(ShopApi.Reply reply) {
                WarPage.this.m1809lambda$equip$89$rustalkeranomalyWarPage(reply);
            }
        });
    }

    /* renamed from: lambda$equip$89$ru-stalker-anomaly-WarPage, reason: not valid java name */
    /* synthetic */ void m1809lambda$equip$89$rustalkeranomalyWarPage(ShopApi.Reply reply) {
        if (reply == null) {
            this.b.toast("Нет связи с сервером");
        } else if (reply.ok()) {
            shop();
        } else {
            this.b.toast(SocialApi.error(reply));
        }
    }

    private View recentRow(JSONObject jSONObject) {
        String str;
        String str2;
        String str3;
        String str4;
        LinearLayout row = row();
        row.setBackground(new Glass(this, 0));
        row.setPadding(px(10.0f), px(8.0f), px(10.0f), px(8.0f));
        String optString = jSONObject.optString("mode");
        row.setBaselineAligned(false);
        row.setPadding(px(8.0f), px(7.0f), px(8.0f), px(7.0f));
        View view = new View(this.ctx);
        view.setBackgroundColor(accent(optString));
        row.addView(view, new LinearLayout.LayoutParams(px(3.0f), MATCH));
        LinearLayout col = col();
        col.setPadding(px(8.0f), 0, 0, 0);
        JSONArray optJSONArray = jSONObject.optJSONArray("score");
        JSONArray optJSONArray2 = jSONObject.optJSONArray("teamNames");
        boolean equals = "live".equals(jSONObject.optString("status"));
        if (optJSONArray2 == null || optJSONArray2.length() != 2) {
            String modeName = WarHud.modeName(optString);
            if (optJSONArray != null) {
                str = " · " + optJSONArray.optInt(0) + " : " + optJSONArray.optInt(1);
            } else {
                str = "";
            }
            str2 = modeName + str;
        } else {
            String optString2 = optJSONArray2.optString(0);
            if (optJSONArray == null || equals) {
                str4 = "  против  ";
            } else {
                str4 = "  " + optJSONArray.optInt(0) + " : " + optJSONArray.optInt(1) + "  ";
            }
            str2 = optString2 + str4 + optJSONArray2.optString(1);
        }
        TextView text = text(str2, 12.5f, BONE, true);
        text.setSingleLine(true);
        text.setEllipsize(TextUtils.TruncateAt.END);
        col.addView(text);
        TextView text2 = text(WarHud.modeName(optString) + " · " + jSONObject.optString("mapName", mapName(jSONObject.optString("map"))) + " · сервер Зоны", 10.0f, accent(optString), true);
        text2.setSingleLine(true);
        text2.setEllipsize(TextUtils.TruncateAt.END);
        text2.setPadding(0, px(2.0f), 0, 0);
        col.addView(text2);
        JSONObject optJSONObject = jSONObject.optJSONObject("mvp");
        String optString3 = optJSONObject != null ? optJSONObject.optString("nick") : jSONObject.optString("mvpName");
        if (equals) {
            str3 = "ИДЁТ";
        } else if (optString3.isEmpty()) {
            str3 = null;
        } else {
            str3 = "лучший — " + optString3;
        }
        if (str3 != null) {
            TextView text3 = text(str3, 10.0f, equals ? -27588 : ASH, equals);
            text3.setPadding(0, px(2.0f), 0, 0);
            col.addView(text3);
        }
        row.addView(col, new LinearLayout.LayoutParams(0, WRAP, 1.0f));
        return row;
    }

    void mercs() {
        String str;
        this.b.loading("Собираю отряд наёмников…");
        Bridge bridge = this.b;
        if (bridge.me() != null) {
            str = "&me=" + this.b.me();
        } else {
            str = "";
        }
        bridge.get("war?v=mercs" + str, new Callback() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda43
            @Override // ru.stalker.anomaly.WarPage.Callback
            public final void done(ShopApi.Reply reply) {
                WarPage.this.m1827lambda$mercs$90$rustalkeranomalyWarPage(reply);
            }
        });
    }

    /* renamed from: lambda$mercs$90$ru-stalker-anomaly-WarPage, reason: not valid java name */
    /* synthetic */ void m1827lambda$mercs$90$rustalkeranomalyWarPage(ShopApi.Reply reply) {
        if (reply == null || !reply.ok()) {
            this.b.error(reply == null ? "Нет связи с сервером" : SocialApi.error(reply), new WarPage$$ExternalSyntheticLambda22(this));
        } else {
            renderMercs(reply.body);
        }
    }

    private void renderMercs(final JSONObject jSONObject) {
        int i;
        String[] strArr;
        JSONObject optJSONObject = jSONObject.optJSONObject("rules");
        boolean z = jSONObject.optJSONArray("clan") != null || jSONObject.optBoolean("canManageClan");
        if (!z) {
            this.mercTab = 0;
        }
        LinearLayout row = row();
        row.setGravity(112);
        row.setBaselineAligned(false);
        row.setPadding(0, px(2.0f), 0, px(2.0f));
        FrameLayout frameLayout = new FrameLayout(this.ctx);
        frameLayout.setBackground(heroBg());
        LinearLayout col = col();
        col.setPadding(px(12.0f), px(10.0f), px(12.0f), px(10.0f));
        TextView text = text("ОНЛАЙН-БОИ · НАЁМНИКИ", 10.5f, -20368, true);
        text.setLetterSpacing(0.18f);
        text.setSingleLine(true);
        col.addView(text);
        TextView text2 = text("В онлайн-боях сражаются живые. Не набрались свои — тот, кто собрал бой (в бою кланов — лидер или офицер), выводит на свою сторону наёмников: нанятых бойцов с уровнем и снаряжением. Они растут с опытом боёв, рейтинга не дают.", 10.5f, -3093568, false);
        text2.setPadding(0, px(6.0f), 0, 0);
        text2.setMaxLines(8);
        text2.setEllipsize(TextUtils.TruncateAt.END);
        col.addView(text2);
        LinearLayout row2 = row();
        row2.setPadding(0, px(9.0f), 0, 0);
        JSONArray optJSONArray = jSONObject.optJSONArray("mine");
        JSONArray optJSONArray2 = jSONObject.optJSONArray("clan");
        int optInt = optJSONObject != null ? optJSONObject.optInt("maxMine", 8) : 8;
        int optInt2 = optJSONObject != null ? optJSONObject.optInt("maxClan", 16) : 16;
        if (optJSONObject != null) {
            row2.addView(stat(optJSONObject.optInt("deploy", 5) + " Ж", "выход в бой", AMBER), new LinearLayout.LayoutParams(0, WRAP, 1.0f));
        }
        row2.addView(stat((optJSONArray != null ? optJSONArray.length() : 0) + "/" + optInt, "мой отряд", BONE), new LinearLayout.LayoutParams(0, WRAP, 1.0f));
        if (z) {
            i = 0;
            row2.addView(stat((optJSONArray2 != null ? optJSONArray2.length() : 0) + "/" + optInt2, "клана", FRIEND), new LinearLayout.LayoutParams(0, WRAP, 1.0f));
        } else {
            i = 0;
        }
        col.addView(row2);
        col.addView(new View(this.ctx), new LinearLayout.LayoutParams(1, i, 1.0f));
        final LinearLayout col2 = col();
        col.addView(col2);
        fillHire(col2, jSONObject);
        frameLayout.addView(col, new FrameLayout.LayoutParams(MATCH, MATCH));
        row.addView(frameLayout, new LinearLayout.LayoutParams(i, MATCH, 0.29f));
        LinearLayout col3 = col();
        col3.setBackground(new Glass(this, BONE));
        col3.setPadding(px(8.0f), px(6.0f), px(8.0f), px(6.0f));
        final ScrollView scrollView = new ScrollView(this.ctx);
        scrollView.setVerticalScrollBarEnabled(false);
        if (z) {
            strArr = new String[]{"МОЙ ОТРЯД · " + (optJSONArray != null ? optJSONArray.length() : 0), "ОТРЯД КЛАНА · " + (optJSONArray2 != null ? optJSONArray2.length() : 0)};
        } else {
            strArr = new String[]{"МОЙ ОТРЯД · " + (optJSONArray != null ? optJSONArray.length() : 0)};
        }
        col3.addView(tabsRow(strArr, this.mercTab, new Pick() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda33
            @Override // ru.stalker.anomaly.WarPage.Pick
            public final void on(int i2) {
                WarPage.this.m1843lambda$renderMercs$91$rustalkeranomalyWarPage(scrollView, jSONObject, col2, i2);
            }
        }));
        col3.addView(scrollView, new LinearLayout.LayoutParams(MATCH, 0, 1.0f));
        fillMercs(scrollView, jSONObject);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, MATCH, 0.71f);
        layoutParams.leftMargin = px(8.0f);
        row.addView(col3, layoutParams);
        this.b.show(row);
    }

    /* renamed from: lambda$renderMercs$91$ru-stalker-anomaly-WarPage, reason: not valid java name */
    /* synthetic */ void m1843lambda$renderMercs$91$rustalkeranomalyWarPage(ScrollView scrollView, JSONObject jSONObject, LinearLayout linearLayout, int i) {
        this.mercTab = i;
        fillMercs(scrollView, jSONObject);
        fillHire(linearLayout, jSONObject);
    }

    private void fillHire(LinearLayout linearLayout, JSONObject jSONObject) {
        linearLayout.removeAllViews();
        JSONObject optJSONObject = jSONObject.optJSONObject("rules");
        final int optInt = optJSONObject != null ? optJSONObject.optInt("hire", 99) : 99;
        final boolean z = this.mercTab == 1;
        JSONArray optJSONArray = jSONObject.optJSONArray(z ? "clan" : "mine");
        if (optJSONObject != null) {
            r6 = optJSONObject.optInt(z ? "maxClan" : "maxMine", z ? 16 : 8);
        } else if (!z) {
            r6 = 8;
        }
        TextView text = text((z ? "Отряд клана" : "Мой отряд") + ": " + (optJSONArray != null ? optJSONArray.length() : 0) + " из " + r6, 11.0f, BONE, true);
        text.setPadding(0, 0, 0, px(5.0f));
        linearLayout.addView(text);
        if (!z || jSONObject.optBoolean("canManageClan")) {
            linearLayout.addView(button("НАНЯТЬ БОЙЦА · " + optInt + " Ж", FRIEND, true, new View.OnClickListener() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda6
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    WarPage.this.m1813lambda$fillHire$92$rustalkeranomalyWarPage(z, optInt, view);
                }
            }), full(0));
            return;
        }
        linearLayout.addView(text("В отряд клана нанимают лидер и офицеры.", 10.5f, ASH, false));
    }

    /* renamed from: lambda$fillHire$92$ru-stalker-anomaly-WarPage, reason: not valid java name */
    /* synthetic */ void m1813lambda$fillHire$92$rustalkeranomalyWarPage(boolean z, int i, View view) {
        merc(SocialApi.body("action", "merc", "op", "hire", "owner", z ? "clan" : "me"), i);
    }

    private void fillMercs(ScrollView scrollView, JSONObject jSONObject) {
        scrollView.removeAllViews();
        scrollView.scrollTo(0, 0);
        LinearLayout col = col();
        col.setPadding(0, 0, 0, px(8.0f));
        JSONArray optJSONArray = jSONObject.optJSONArray(this.mercTab == 1 ? "clan" : "mine");
        ArrayList arrayList = new ArrayList();
        for (int i = 0; optJSONArray != null && i < optJSONArray.length(); i++) {
            arrayList.add(mercCard(optJSONArray.optJSONObject(i)));
        }
        if (arrayList.isEmpty()) {
            col.addView(hint(this.mercTab == 1 ? "В отряде клана пока никого." : "Отряд пуст — наймите первого бойца кнопкой слева."));
        }
        grid(col, arrayList, 3);
        scrollView.addView(col);
    }

    private View mercCard(final JSONObject jSONObject) {
        String str;
        LinearLayout col = col();
        boolean optBoolean = jSONObject.optBoolean("busy");
        col.setBackground(new Glass(this, optBoolean ? AMBER : 0));
        col.setPadding(px(8.0f), px(8.0f), px(8.0f), px(8.0f));
        LinearLayout row = row();
        int optInt = jSONObject.optInt("level", 1);
        row.addView(medal(-9455656, String.valueOf(optInt), 32));
        LinearLayout col2 = col();
        col2.setPadding(px(7.0f), 0, 0, 0);
        TextView text = text(jSONObject.optString("name"), 13.5f, BONE, true);
        text.setSingleLine(true);
        text.setEllipsize(TextUtils.TruncateAt.END);
        col2.addView(text);
        if (optBoolean) {
            str = "в бою";
        } else {
            str = "уровень " + optInt;
        }
        col2.addView(text(str, 10.0f, optBoolean ? AMBER : ASH, optBoolean));
        row.addView(col2, new LinearLayout.LayoutParams(0, WRAP, 1.0f));
        col.addView(row);
        String[] strArr = {jSONObject.optString("kitName", WarHud.KIT_NAME[Math.max(0, Math.min(4, jSONObject.optInt("kit")))]), "броня " + jSONObject.optString("armorName", armorName(jSONObject.optInt("armor"))), "боёв " + jSONObject.optInt("battles") + " · убийств " + jSONObject.optInt("kills")};
        int i = 0;
        while (i < 3) {
            TextView text2 = text(strArr[i], i == 0 ? 11.5f : 10.5f, i == 0 ? BONE : ASH, i == 0);
            text2.setSingleLine(true);
            text2.setEllipsize(TextUtils.TruncateAt.END);
            text2.setPadding(0, px(i == 0 ? 7.0f : 2.0f), 0, 0);
            col.addView(text2);
            i++;
        }
        final JSONObject optJSONObject = jSONObject.optJSONObject("next");
        if (optJSONObject != null) {
            int optInt2 = jSONObject.optInt("xp");
            int max = Math.max(1, optJSONObject.optInt("xp"));
            TextView text3 = text("опыт " + optInt2 + "/" + max + " → ур. " + optJSONObject.optInt("level"), 10.0f, ASH, false);
            text3.setSingleLine(true);
            text3.setPadding(0, px(6.0f), 0, px(3.0f));
            col.addView(text3);
            col.addView(bar(((float) optInt2) / ((float) max), -9455656, 3));
        }
        col.addView(new View(this.ctx), new LinearLayout.LayoutParams(1, 0, 1.0f));
        final String optString = jSONObject.optString("id");
        int i2 = 8;
        if (optJSONObject != null && optJSONObject.optBoolean("ready")) {
            col.addView(compact(button("УРОВЕНЬ " + optJSONObject.optInt("level") + " · " + optJSONObject.optInt("price") + " Ж", AMBER, true, new View.OnClickListener() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda15
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    WarPage.this.m1823lambda$mercCard$93$rustalkeranomalyWarPage(optString, optJSONObject, view);
                }
            })), full(8));
        }
        View compact = compact(button("СНАРЯЖЕНИЕ", HEART, false, new View.OnClickListener() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda16
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                WarPage.this.m1824lambda$mercCard$94$rustalkeranomalyWarPage(jSONObject, view);
            }
        }));
        if (optJSONObject != null && optJSONObject.optBoolean("ready")) {
            i2 = 5;
        }
        col.addView(compact, full(i2));
        return col;
    }

    /* renamed from: lambda$mercCard$93$ru-stalker-anomaly-WarPage, reason: not valid java name */
    /* synthetic */ void m1823lambda$mercCard$93$rustalkeranomalyWarPage(String str, JSONObject jSONObject, View view) {
        merc(SocialApi.body("action", "merc", "op", "level", "merc", str), jSONObject.optInt("price"));
    }

    /* renamed from: lambda$mercCard$94$ru-stalker-anomaly-WarPage, reason: not valid java name */
    /* synthetic */ void m1824lambda$mercCard$94$rustalkeranomalyWarPage(JSONObject jSONObject, View view) {
        mercGear(jSONObject);
    }

    static String armorName(int i) {
        if (i == 1) {
            return "лёгкая";
        }
        if (i == 2) {
            return "средняя";
        }
        if (i == 3) {
            return "тяжёлая";
        }
        return "нет";
    }

    /* JADX WARN: Removed duplicated region for block: B:20:0x00a2  */
    /* JADX WARN: Removed duplicated region for block: B:23:0x00d3  */
    /* JADX WARN: Removed duplicated region for block: B:26:0x00d5  */
    /* JADX WARN: Removed duplicated region for block: B:28:0x00a8  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private void mercGear(org.json.JSONObject r21) {
        /*
            Method dump skipped, instructions count: 410
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.anomaly.WarPage.mercGear(org.json.JSONObject):void");
    }

    /* renamed from: lambda$mercGear$95$ru-stalker-anomaly-WarPage, reason: not valid java name */
    /* synthetic */ void m1825lambda$mercGear$95$rustalkeranomalyWarPage(List list, List list2, DialogInterface dialogInterface, int i) {
        JSONObject jSONObject = (JSONObject) list.get(i);
        if (jSONObject == null) {
            return;
        }
        merc(jSONObject, ((Integer) list2.get(i)).intValue());
    }

    private void merc(final JSONObject jSONObject, int i) {
        String str;
        final Runnable runnable = new Runnable() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda61
            @Override // java.lang.Runnable
            public final void run() {
                WarPage.this.m1822lambda$merc$97$rustalkeranomalyWarPage(jSONObject);
            }
        };
        if (i == 0) {
            runnable.run();
            return;
        }
        AlertDialog.Builder title = new AlertDialog.Builder(this.ctx).setTitle("Наёмники");
        if (i < 0) {
            str = "Уволить наёмника? Вернуть его нельзя.";
        } else {
            str = "Списать " + i + " жетонов?";
        }
        title.setMessage(str).setPositiveButton("Да", new DialogInterface.OnClickListener() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda62
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i2) {
                runnable.run();
            }
        }).setNegativeButton("Отмена", (DialogInterface.OnClickListener) null).show();
    }

    /* renamed from: lambda$merc$97$ru-stalker-anomaly-WarPage, reason: not valid java name */
    /* synthetic */ void m1822lambda$merc$97$rustalkeranomalyWarPage(JSONObject jSONObject) {
        this.b.post("war", jSONObject, new Callback() { // from class: ru.stalker.anomaly.WarPage$$ExternalSyntheticLambda50
            @Override // ru.stalker.anomaly.WarPage.Callback
            public final void done(ShopApi.Reply reply) {
                WarPage.this.m1821lambda$merc$96$rustalkeranomalyWarPage(reply);
            }
        });
    }

    /* renamed from: lambda$merc$96$ru-stalker-anomaly-WarPage, reason: not valid java name */
    /* synthetic */ void m1821lambda$merc$96$rustalkeranomalyWarPage(ShopApi.Reply reply) {
        if (reply == null) {
            this.b.toast("Нет связи с сервером");
            return;
        }
        this.b.toast(reply.ok() ? "Готово" : SocialApi.error(reply));
        if (reply.ok()) {
            mercs();
        }
    }

    private static long now() {
        return SystemClock.uptimeMillis();
    }
}
