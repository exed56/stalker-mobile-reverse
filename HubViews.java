package ru.stalker.hub;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.PixelFormat;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.text.SpannableString;
import android.text.style.ForegroundColorSpan;
import android.graphics.Color;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.SweepGradient;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.text.TextUtils;
import android.view.MotionEvent;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import org.json.JSONObject;

/**
 * Визуальные классы хаба в новом стиле. Раньше это были вложенные классы HubActivity
 * (Tile, Pill, PlayButton, Shade, Radar, SignalBars, Icon, Brand). Логику самого HubActivity
 * мы не трогаем, поэтому доступ к его закрытым членам идёт через HubBridge.
 */
final class HubBridge {
    private static Field DENSITY;
    private static Field K;
    private static Method GAMMA;
    private static Method BADGE;

    static {
        try {
            DENSITY = HubActivity.class.getDeclaredField("density");
            DENSITY.setAccessible(true);
            K = HubActivity.class.getDeclaredField("k");
            K.setAccessible(true);
        } catch (Throwable ignored) {
        }
        try {
            GAMMA = HubActivity.class.getDeclaredMethod("gammaText", String.class);
            GAMMA.setAccessible(true);
        } catch (Throwable ignored) {
        }
        try {
            BADGE = HubActivity.class.getDeclaredMethod("showBadge", PromoBadge.class, JSONObject.class, Integer.TYPE);
            BADGE.setAccessible(true);
        } catch (Throwable ignored) {
        }
    }

    private HubBridge() {}

    static float scale(HubActivity hub) {
        try {
            return DENSITY.getFloat(hub) * K.getFloat(hub);
        } catch (Throwable t) {
            return hub.getResources().getDisplayMetrics().density;
        }
    }

    static int u(HubActivity hub, float f) {
        return Math.round(f * scale(hub));
    }

    static TextView text(HubActivity hub, float f, int color, Typeface typeface) {
        TextView textView = new TextView(hub);
        textView.setTextSize(0, f * scale(hub));
        textView.setTextColor(color);
        textView.setTypeface(typeface);
        textView.setIncludeFontPadding(false);
        return textView;
    }

    static String gamma(HubActivity hub, String s) {
        try {
            return (String) GAMMA.invoke(hub, s);
        } catch (Throwable t) {
            return s;
        }
    }

    static void showBadge(PromoBadge badge, JSONObject json, int accent) {
        try {
            BADGE.invoke(null, badge, json, Integer.valueOf(accent));
        } catch (Throwable ignored) {
        }
    }

    static FrameLayout.LayoutParams match() {
        return new FrameLayout.LayoutParams(-1, -1);
    }

    static String group(int i) {
        String num = Integer.toString(i);
        if (i >= 10000) {
            return num.substring(0, num.length() - 3) + " " + num.substring(num.length() - 3);
        }
        if (i < 1000) {
            return num;
        }
        return num.charAt(0) + " " + num.substring(1);
    }
}

final class HubSignalBars extends View {
    private final HubActivity hub;
        private int color;
        private final Paint p;

        HubSignalBars(HubActivity hub, Context context) {
            super(context);
            this.hub = hub;
            this.p = new Paint(1);
            this.color = HubTheme.ON_SURFACE;
        }

        void setColor(int i) {
            this.color = i;
            invalidate();
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float width = getWidth();
            float height = getHeight();
            float f = 0.08f * width;
            float f2 = (width - (f * 3.0f)) / 4.0f;
            float f3 = 0.3f * f2;
            this.p.setColor(this.color);
            for (int i = 0; i < 4; i++) {
                float f4 = i;
                float f5 = (f2 + f) * f4;
                canvas.drawRoundRect(new RectF(f5, height - ((((f4 * 0.68f) / 3.0f) + 0.32f) * height), f5 + f2, height), f3, f3, this.p);
            }
        }
    }

final class HubShade extends View {
        private final Paint p;
        private boolean strong;

        HubShade(Context context) {
            super(context);
            this.p = new Paint();
        }

        void setStrong(boolean z) {
            if (this.strong == z) {
                return;
            }
            this.strong = z;
            invalidate();
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float width = getWidth();
            float height = getHeight();
            // слева, под названием и описанием
            float side = width * 0.5f;
            this.p.setShader(new LinearGradient(0.0f, 0.0f, side, 0.0f, HubTheme.SCRIM_STRONG, 0, Shader.TileMode.CLAMP));
            canvas.drawRect(0.0f, 0.0f, side, height, this.p);
            // снизу, под панелью меню
            float low = height * 0.68f;
            this.p.setShader(new LinearGradient(0.0f, height, 0.0f, low, HubTheme.SCRIM_MID, 0, Shader.TileMode.CLAMP));
            canvas.drawRect(0.0f, low, width, height, this.p);
        }
    }

final class HubPlayButton extends View {
    private final HubActivity hub;
        private int accent;
        private boolean down;
        private final Paint fill;
        private final Paint line;
        private final Paint txt;

        HubPlayButton(HubActivity hub, Context context) {
            super(context);
            this.hub = hub;
            this.fill = new Paint(1);
            Paint paint = new Paint(1);
            this.line = paint;
            Paint paint2 = new Paint(1);
            this.txt = paint2;
            this.accent = HubTheme.PRIMARY;
            paint.setStyle(Paint.Style.STROKE);
            paint2.setTypeface(HubTheme.MEDIUM);
            paint2.setTextAlign(Paint.Align.CENTER);
            setClickable(true);
            setOnTouchListener(new View.OnTouchListener() { // from class: ru.stalker.hub.HubActivity$PlayButton$$ExternalSyntheticLambda0
                @Override // android.view.View.OnTouchListener
                public final boolean onTouch(View view, MotionEvent motionEvent) {
                    return HubPlayButton.this.m5715lambda$new$0$rustalkerhubHubActivity$PlayButton(view, motionEvent);
                }
            });
        }

        /* renamed: lambda$new$0$ru-stalker-hub-HubActivity$PlayButton, reason: not valid java name */
        /* synthetic */ boolean m5715lambda$new$0$rustalkerhubHubActivity$PlayButton(View view, MotionEvent motionEvent) {
            int actionMasked = motionEvent.getActionMasked();
            if (actionMasked == 0) {
                this.down = true;
                animate().cancel();
                animate().scaleX(0.96f).scaleY(0.96f).setDuration(110L).start();
            } else if (actionMasked == 1 || actionMasked == 3) {
                this.down = false;
                animate().cancel();
                animate().scaleX(1.0f).scaleY(1.0f).setDuration(140L).start();
            }
            invalidate();
            return false;
        }

        void setAccent(int i) {
            this.accent = i;
            invalidate();
        }

        /** Контур скруглённого прямоугольника с мелкой неровностью (детерминированной), как обгоревший край. */
        private Path roughOutline(RectF r, float rad, float amp) {
            Path base = new Path();
            base.addRoundRect(r, rad, rad, Path.Direction.CW);
            android.graphics.PathMeasure pm = new android.graphics.PathMeasure(base, true);
            float length = pm.getLength();
            float step = Math.max(2.0f, amp * 1.6f);
            int count = Math.max(8, (int) (length / step));
            float[] pos = new float[2];
            float[] tan = new float[2];
            float[] noise = new float[count];
            java.util.Random rnd = new java.util.Random(77);
            for (int i = 0; i < count; i++) {
                noise[i] = rnd.nextFloat() * 2.0f - 1.0f;
            }
            Path out = new Path();
            for (int i = 0; i <= count; i++) {
                int k = i % count;
                float n = (noise[k] + noise[(k + 1) % count] + noise[(k + count - 1) % count]) / 3.0f * 1.8f;
                pm.getPosTan(length * k / count, pos, tan);
                float x = pos[0] - tan[1] * n * amp;
                float y = pos[1] + tan[0] * n * amp;
                if (i == 0) {
                    out.moveTo(x, y);
                } else {
                    out.lineTo(x, y);
                }
            }
            out.close();
            return out;
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float width = getWidth();
            float height = getHeight();
            float spread = HubBridge.u(hub, 7.0f);
            float rad = HubBridge.u(hub, 14.0f);
            RectF r = new RectF(spread, spread, width - spread, height - spread);
            HubFx.glow(canvas, r, rad, this.accent, spread, 7, this.down ? 60 : 95);
            // тело кнопки: горячий центр, тёмные края, потёртое зерно
            int top = HubTheme.blend(this.accent, 0xFFFFFFFF, 0.10f);
            int bottom = HubTheme.blend(this.accent, 0xFF000000, this.down ? 0.58f : 0.45f);
            this.fill.setStyle(Paint.Style.FILL);
            this.fill.setShader(new LinearGradient(0.0f, r.top, 0.0f, r.bottom, top, bottom, Shader.TileMode.CLAMP));
            canvas.drawRoundRect(r, rad, rad, this.fill);
            this.fill.setShader(new android.graphics.RadialGradient(width / 2.0f, height / 2.0f, width * 0.55f,
                    new int[]{HubTheme.blend(this.accent, 0xFFFFFFFF, 0.28f) & 0x00FFFFFF | 0x66000000, 0x00000000},
                    new float[]{0.0f, 1.0f}, Shader.TileMode.CLAMP));
            canvas.drawRoundRect(r, rad, rad, this.fill);
            this.fill.setShader(null);
            HubSkin.drawGrain(canvas, r, rad, 255);
            HubSkin.drawGrain(canvas, r, rad, 150);
            // неровная «обожжённая» кромка: контур с шумом по периметру
            Path rough = roughOutline(r, rad, HubBridge.u(hub, 1.4f));
            this.line.setStyle(Paint.Style.STROKE);
            this.line.setStrokeJoin(Paint.Join.ROUND);
            this.line.setStrokeWidth(HubBridge.u(hub, 4.2f));
            this.line.setColor((HubTheme.blend(this.accent, 0xFFFFFFFF, 0.1f) & 0x00FFFFFF) | 0x55000000);
            canvas.drawPath(rough, this.line);
            this.line.setStrokeWidth(HubBridge.u(hub, 1.8f));
            this.line.setColor(HubTheme.blend(this.accent, 0xFFFFFFFF, 0.38f));
            canvas.drawPath(rough, this.line);
            String label = "Играть";
            this.txt.setTextSize(HubBridge.u(hub, 20.0f));
            this.txt.setColor(HubTheme.blend(this.accent, 0xFFFFFFFF, 0.88f));
            this.txt.setTextAlign(Paint.Align.LEFT);
            float tri = HubBridge.u(hub, 15.0f);
            float gap = HubBridge.u(hub, 12.0f);
            float textW = this.txt.measureText(label);
            float x = (width - (tri + gap + textW)) / 2.0f;
            float cy = height / 2.0f;
            Path play = new Path();
            play.moveTo(x, cy - tri * 0.62f);
            play.lineTo(x + tri, cy);
            play.lineTo(x, cy + tri * 0.62f);
            play.close();
            this.fill.setColor(this.txt.getColor());
            canvas.drawPath(play, this.fill);
            canvas.drawText(label, x + tri + gap, cy - ((this.txt.descent() + this.txt.ascent()) / 2.0f), this.txt);
        }
    }

/** Строка списка игр слева: обложка, название, «Установлена / Не установлена», у выбранной свечение и стрелка. */
final class HubTile extends FrameLayout {
    private static final int GREEN = 0xFF9BD45A;
    private static final int GREY = 0xFF8A918D;
    private final HubActivity hub;
    private final HubActivity.Game game;
    private final PromoBadge badge;
    private final TextView live;
    private final TextView name;
    private final TextView state;
    private final TextView chevron;
    private final View divider;

    HubTile(HubActivity hub, Context context, HubActivity.Game game) {
        super(context);
        this.hub = hub;
        this.game = game;
        setClickable(true);

        LinearLayout row = new LinearLayout(context);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(16);
        row.setPadding(HubBridge.u(hub, 10.0f), HubBridge.u(hub, 6.0f), HubBridge.u(hub, 8.0f), HubBridge.u(hub, 6.0f));

        ImageView art = new ImageView(context);
        art.setImageResource(game.tile);
        art.setScaleType(ImageView.ScaleType.CENTER_CROP);
        GradientDrawable round = new GradientDrawable();
        round.setCornerRadius(HubBridge.u(hub, 6.0f));
        art.setBackground(round);
        art.setClipToOutline(true);
        row.addView(art, new LinearLayout.LayoutParams(HubBridge.u(hub, 56.0f), -1));

        LinearLayout texts = new LinearLayout(context);
        texts.setOrientation(LinearLayout.VERTICAL);
        texts.setGravity(16);
        this.name = HubBridge.text(hub, 14.0f, HubTheme.ON_SURFACE, HubTheme.MEDIUM);
        this.name.setText(HubTheme.title(game.localOnly() ? HubBridge.gamma(hub, game.title) : game.title));
        this.name.setMaxLines(2);
        this.name.setEllipsize(TextUtils.TruncateAt.END);
        texts.addView(this.name);
        this.state = HubBridge.text(hub, 10.5f, GREY, HubTheme.REGULAR);
        this.state.setSingleLine(true);
        LinearLayout.LayoutParams stateLp = new LinearLayout.LayoutParams(-2, -2);
        stateLp.topMargin = HubBridge.u(hub, 2.0f);
        texts.addView(this.state, stateLp);
        // счётчик «в игре» оставлен для HubActivity, на экран не выводится: онлайна в лаунчере нет
        this.live = HubBridge.text(hub, 10.5f, HubTheme.ONLINE, HubTheme.REGULAR);
        this.live.setVisibility(8);
        LinearLayout.LayoutParams textLp = new LinearLayout.LayoutParams(0, -2, 1.0f);
        textLp.leftMargin = HubBridge.u(hub, 10.0f);
        row.addView(texts, textLp);

        this.chevron = HubBridge.text(hub, 24.0f, HubTheme.PRIMARY, HubTheme.MEDIUM);
        this.chevron.setText("›");
        this.chevron.setVisibility(8);
        row.addView(this.chevron, new LinearLayout.LayoutParams(-2, -2));
        addView(row, HubBridge.match());

        this.divider = new View(context);
        this.divider.setBackgroundColor(0x1AFFFFFF);
        FrameLayout.LayoutParams dividerLp = new FrameLayout.LayoutParams(-1, 1, 80);
        dividerLp.leftMargin = HubBridge.u(hub, 12.0f);
        dividerLp.rightMargin = HubBridge.u(hub, 12.0f);
        addView(this.divider, dividerLp);

        this.badge = new PromoBadge(context, HubBridge.scale(hub));
        addView(this.badge, new FrameLayout.LayoutParams(-2, -2, 8388661));
        refreshState();
    }

    /** Игра считается установленной, если лаунчер знает папку и она есть на телефоне. */
    boolean installed() {
        try {
            String dir = this.hub.getSharedPreferences(this.game.prefs, 4).getString("game_dir", null);
            return dir != null && new java.io.File(dir).isDirectory();
        } catch (Throwable e) {
            return false;
        }
    }

    private void refreshState() {
        boolean ok = installed();
        SpannableString text = new SpannableString("● " + (ok ? "Установлена" : "Не установлена"));
        text.setSpan(new ForegroundColorSpan(ok ? GREEN : GREY), 0, 1, 0);
        this.state.setTextColor(ok ? GREEN : GREY);
        this.state.setText(text);
    }

    void setBadge(JSONObject json, int accent) {
        HubBridge.showBadge(this.badge, json, accent);
    }

    void setPlaying(int count) {
        // онлайна нет: ничего не показываем
        this.live.setVisibility(8);
    }

    void setSelected(boolean selected, int accent) {
        setBackground(selected ? new HubSelected(this.hub, accent) : null);
        this.chevron.setTextColor(accent);
        this.chevron.setVisibility(selected ? 0 : 8);
        this.divider.setVisibility(selected ? 4 : 0);
        refreshState();
    }
}

/** Рамка выбранной игры: полупрозрачная заливка, яркий контур и мягкое свечение. */
final class HubSelected extends Drawable {
    private final Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final int accent;
    private final float radius;
    private final float spread;
    private final float stroke;

    HubSelected(HubActivity hub, int accent) {
        this.accent = accent;
        this.radius = HubBridge.u(hub, 12.0f);
        this.spread = HubBridge.u(hub, 5.0f);
        this.stroke = Math.max(1.5f, HubBridge.u(hub, 1.3f));
    }

    @Override
    public void draw(Canvas canvas) {
        Rect b = getBounds();
        RectF r = new RectF(b.left + this.spread, b.top + this.spread, b.right - this.spread, b.bottom - this.spread);
        HubFx.glow(canvas, r, this.radius, this.accent, this.spread, 5, 80);
        this.p.setStyle(Paint.Style.FILL);
        int hi = (this.accent & 0x00FFFFFF) | 0x40000000;
        int lo = (this.accent & 0x00FFFFFF) | 0x12000000;
        this.p.setShader(new LinearGradient(r.left, 0.0f, r.right, 0.0f, hi, lo, Shader.TileMode.CLAMP));
        canvas.drawRoundRect(r, this.radius, this.radius, this.p);
        this.p.setShader(null);
        this.p.setStyle(Paint.Style.STROKE);
        this.p.setStrokeWidth(this.stroke);
        this.p.setColor(this.accent);
        canvas.drawRoundRect(r, this.radius, this.radius, this.p);
    }

    @Override public void setAlpha(int alpha) { }
    @Override public void setColorFilter(ColorFilter filter) { }
    @Override public int getOpacity() { return PixelFormat.TRANSLUCENT; }
}

/** Общие эффекты рисования. */
final class HubFx {
    private HubFx() {}

    /** Свечение вокруг скруглённого прямоугольника: несколько обводок с затуханием наружу. */
    static void glow(Canvas canvas, RectF r, float radius, int color, float spread, int steps, int maxAlpha) {
        Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
        p.setStyle(Paint.Style.STROKE);
        float w = spread / steps;
        p.setStrokeWidth(w + 0.6f);
        for (int i = 0; i < steps; i++) {
            float grow = i * w + w / 2.0f;
            float t = 1.0f - (float) i / steps;
            int alpha = (int) (maxAlpha * t * t);
            p.setColor((color & 0x00FFFFFF) | (alpha << 24));
            RectF q = new RectF(r.left - grow, r.top - grow, r.right + grow, r.bottom + grow);
            canvas.drawRoundRect(q, radius + grow, radius + grow, p);
        }
    }
}

/** Линейные значки в стиле макета: шестерёнка, календарь, диск, ползунки, меню, динамик. */
final class HubGlyph extends Drawable {
    static final int GEAR = 0;
    static final int CALENDAR = 1;
    static final int DISK = 2;
    static final int SLIDERS = 3;
    static final int MENU = 4;
    static final int SPEAKER = 5;
    private final int kind;
    private final Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);

    HubGlyph(int kind, int color, float stroke) {
        this.kind = kind;
        this.p.setStyle(Paint.Style.STROKE);
        this.p.setStrokeWidth(stroke);
        this.p.setStrokeCap(Paint.Cap.ROUND);
        this.p.setStrokeJoin(Paint.Join.ROUND);
        this.p.setColor(color);
    }

    @Override
    public void draw(Canvas c) {
        Rect b = getBounds();
        float cx = b.exactCenterX();
        float cy = b.exactCenterY();
        float r = Math.min(b.width(), b.height()) / 2.0f - this.p.getStrokeWidth();
        switch (this.kind) {
            case GEAR:
                c.drawCircle(cx, cy, r * 0.42f, this.p);
                for (int i = 0; i < 8; i++) {
                    double a = i * Math.PI / 4.0;
                    float cos = (float) Math.cos(a);
                    float sin = (float) Math.sin(a);
                    c.drawLine(cx + cos * r * 0.68f, cy + sin * r * 0.68f, cx + cos * r, cy + sin * r, this.p);
                }
                c.drawCircle(cx, cy, r * 0.68f, this.p);
                break;
            case CALENDAR:
                c.drawRoundRect(new RectF(cx - r, cy - r * 0.78f, cx + r, cy + r), r * 0.22f, r * 0.22f, this.p);
                c.drawLine(cx - r, cy - r * 0.25f, cx + r, cy - r * 0.25f, this.p);
                c.drawLine(cx - r * 0.5f, cy - r, cx - r * 0.5f, cy - r * 0.55f, this.p);
                c.drawLine(cx + r * 0.5f, cy - r, cx + r * 0.5f, cy - r * 0.55f, this.p);
                break;
            case DISK: {
                float w = r * 0.85f;
                c.drawOval(new RectF(cx - w, cy - r, cx + w, cy - r * 0.35f), this.p);
                c.drawLine(cx - w, cy - r * 0.68f, cx - w, cy + r * 0.68f, this.p);
                c.drawLine(cx + w, cy - r * 0.68f, cx + w, cy + r * 0.68f, this.p);
                c.drawArc(new RectF(cx - w, cy - r * 0.35f, cx + w, cy + r * 0.3f), 0.0f, 180.0f, false, this.p);
                c.drawArc(new RectF(cx - w, cy + r * 0.03f, cx + w, cy + r), 0.0f, 180.0f, false, this.p);
                break;
            }
            case SLIDERS: {
                float k = r * 0.2f;
                c.drawLine(cx - r, cy - r * 0.6f, cx + r, cy - r * 0.6f, this.p);
                c.drawLine(cx - r, cy, cx + r, cy, this.p);
                c.drawLine(cx - r, cy + r * 0.6f, cx + r, cy + r * 0.6f, this.p);
                this.p.setStyle(Paint.Style.FILL);
                c.drawCircle(cx + r * 0.35f, cy - r * 0.6f, k * 1.4f, this.p);
                c.drawCircle(cx - r * 0.4f, cy, k * 1.4f, this.p);
                c.drawCircle(cx + r * 0.2f, cy + r * 0.6f, k * 1.4f, this.p);
                this.p.setStyle(Paint.Style.STROKE);
                break;
            }
            case MENU:
                c.drawLine(cx - r, cy - r * 0.6f, cx + r, cy - r * 0.6f, this.p);
                c.drawLine(cx - r, cy, cx + r, cy, this.p);
                c.drawLine(cx - r, cy + r * 0.6f, cx + r, cy + r * 0.6f, this.p);
                break;
            default: {
                Path path = new Path();
                path.moveTo(cx - r, cy - r * 0.3f);
                path.lineTo(cx - r * 0.5f, cy - r * 0.3f);
                path.lineTo(cx, cy - r * 0.75f);
                path.lineTo(cx, cy + r * 0.75f);
                path.lineTo(cx - r * 0.5f, cy + r * 0.3f);
                path.lineTo(cx - r, cy + r * 0.3f);
                path.close();
                c.drawPath(path, this.p);
                c.drawArc(new RectF(cx - r * 0.2f, cy - r * 0.45f, cx + r * 0.5f, cy + r * 0.45f), -50.0f, 100.0f, false, this.p);
                c.drawArc(new RectF(cx - r * 0.2f, cy - r * 0.85f, cx + r * 0.9f, cy + r * 0.85f), -50.0f, 100.0f, false, this.p);
                break;
            }
        }
    }

    @Override public void setAlpha(int alpha) { this.p.setAlpha(alpha); }
    @Override public void setColorFilter(ColorFilter filter) { this.p.setColorFilter(filter); }
    @Override public int getOpacity() { return PixelFormat.TRANSLUCENT; }
}

final class HubPill extends LinearLayout {
    private final HubActivity hub;
        static final int GOOGLE = 2;
        static final int SITE = 3;
        static final int TG = 1;
        static final int VK = 0;
        private final TextView label;

        HubPill(HubActivity hub, Context context, int i, String str) {
            super(context);
            this.hub = hub;
            setOrientation(0);
            setGravity(16);
            setPadding(HubBridge.u(hub, 6.0f), 0, HubBridge.u(hub, 12.0f), 0);
            GradientDrawable gradientDrawable = new GradientDrawable();
            gradientDrawable.setColor(HubTheme.CHIP);
            gradientDrawable.setCornerRadius(HubBridge.u(hub, 16.0f));
            gradientDrawable.setStroke(Math.max(1, HubBridge.u(hub, 1.0f)), HubTheme.OUTLINE);
            setBackground(gradientDrawable);
            addView(new HubBrand(context, i), new LinearLayout.LayoutParams(HubBridge.u(hub, 21.0f), HubBridge.u(hub, 21.0f)));
            TextView text = HubBridge.text(hub, 12.0f, HubTheme.ON_SURFACE, HubTheme.MEDIUM);
            this.label = text;
            text.setText(str);
            text.setLetterSpacing(0.0f);
            text.setSingleLine(true);
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
            layoutParams.leftMargin = HubBridge.u(hub, 6.0f);
            addView(text, layoutParams);
        }

        void setText(String str) {
            this.label.setText(str);
        }
    }

final class HubBrand extends View {
        private final int kind;
        private final Paint p;

        HubBrand(Context context, int i) {
            super(context);
            this.p = new Paint(1);
            this.kind = i;
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float width = getWidth();
            float height = getHeight();
            float f = width / 2.0f;
            float f2 = height / 2.0f;
            float min = Math.min(width, height) / 2.0f;
            this.p.setShader(null);
            this.p.setStyle(Paint.Style.FILL);
            int i = this.kind;
            if (i == 0) {
                this.p.setColor(-16746497);
                float f3 = min * 0.6f;
                canvas.drawRoundRect(new RectF(0.0f, 0.0f, width, height), f3, f3, this.p);
                this.p.setColor(-1);
                this.p.setTypeface(HubTheme.MEDIUM);
                this.p.setTextAlign(Paint.Align.CENTER);
                this.p.setTextSize(height * 0.5f);
                canvas.drawText("ВК", f, f2 - ((this.p.descent() + this.p.ascent()) / 2.0f), this.p);
                return;
            }
            if (i == 1) {
                this.p.setColor(-13980690);
                canvas.drawCircle(f, f2, min, this.p);
                this.p.setColor(-1);
                Path path = new Path();
                path.moveTo(f - (0.55f * min), f2 - (0.02f * min));
                path.lineTo(f + (0.5f * min), f2 - (0.45f * min));
                path.lineTo(f + (0.3f * min), (0.48f * min) + f2);
                float f4 = 0.2f * min;
                path.lineTo(f - (0.05f * min), f2 + f4);
                float f5 = f - f4;
                path.lineTo(f5, (0.42f * min) + f2);
                path.lineTo(f5, f2 + (min * 0.12f));
                path.close();
                canvas.drawPath(path, this.p);
                return;
            }
            if (i == 2) {
                this.p.setColor(-1);
                canvas.drawCircle(f, f2, min, this.p);
                float f6 = 0.58f * min;
                float f7 = min * 0.26f;
                float f8 = f + f6;
                RectF rectF = new RectF(f - f6, f2 - f6, f8, f6 + f2);
                this.p.setStyle(Paint.Style.STROKE);
                this.p.setStrokeWidth(f7);
                this.p.setColor(-1424587);
                canvas.drawArc(rectF, -150.0f, 105.0f, false, this.p);
                this.p.setColor(-279547);
                canvas.drawArc(rectF, 150.0f, 60.0f, false, this.p);
                this.p.setColor(-13326253);
                canvas.drawArc(rectF, 45.0f, 105.0f, false, this.p);
                this.p.setColor(-12417548);
                canvas.drawArc(rectF, -10.0f, 55.0f, false, this.p);
                this.p.setStyle(Paint.Style.FILL);
                float f9 = f7 / 2.0f;
                canvas.drawRect(f, f2 - f9, f8 + f9, f2 + f9, this.p);
                return;
            }
            this.p.setColor(-13747666);
            canvas.drawCircle(f, f2, min, this.p);
            this.p.setStyle(Paint.Style.STROKE);
            this.p.setStrokeWidth(Math.max(1.2f, 0.12f * min));
            this.p.setColor(-3151680);
            float f10 = min * 0.62f;
            canvas.drawCircle(f, f2, f10, this.p);
            float f11 = 0.45f * f10;
            canvas.drawOval(new RectF(f - f11, f2 - f10, f11 + f, f2 + f10), this.p);
            canvas.drawLine(f - f10, f2, f + f10, f2, this.p);
        }
    }

final class HubRadar extends View {
    private final HubActivity hub;
        private int accent;
        private final Paint p;
        private float sweep;

        HubRadar(HubActivity hub, Context context) {
            super(context);
            this.hub = hub;
            Paint paint = new Paint(1);
            this.p = paint;
            this.sweep = 300.0f;
            this.accent = HubTheme.PRIMARY;
            paint.setStyle(Paint.Style.STROKE);
        }

        void setAccent(int i) {
            this.accent = i;
            invalidate();
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float width = getWidth() / 2.0f;
            float height = getHeight() / 2.0f;
            float min = Math.min(width, height) - HubBridge.u(hub, 2.0f);
            this.p.setStyle(Paint.Style.FILL);
            this.p.setShader(null);
            this.p.setColor(HubTheme.SURFACE);
            canvas.drawCircle(width, height, min, this.p);
            this.p.setStyle(Paint.Style.STROKE);
            this.p.setStrokeWidth(Math.max(1, HubBridge.u(hub, 1.0f)));
            this.p.setColor((this.accent & 16777215) | 1711276032);
            for (int i = 1; i <= 3; i++) {
                canvas.drawCircle(width, height, (i * min) / 3.0f, this.p);
            }
            canvas.drawLine(width - min, height, width + min, height, this.p);
            canvas.drawLine(width, height - min, width, height + min, this.p);
            this.p.setStyle(Paint.Style.FILL);
            this.p.setShader(new SweepGradient(width, height, new int[]{0, (this.accent & 16777215) | (-2013265920)}, new float[]{0.75f, 1.0f}));
            canvas.save();
            canvas.rotate(this.sweep, width, height);
            canvas.drawCircle(width, height, min, this.p);
            canvas.restore();
            this.p.setShader(null);
            this.p.setColor(this.accent);
            canvas.drawCircle((0.35f * min) + width, height - (0.42f * min), HubBridge.u(hub, 2.5f), this.p);
            canvas.drawCircle(width - (0.18f * min), height - (0.2f * min), HubBridge.u(hub, 2.0f), this.p);
            canvas.drawCircle((0.1f * min) + width, height + (0.05f * min), HubBridge.u(hub, 2.0f), this.p);
            canvas.drawCircle(width - (0.45f * min), height + (min * 0.38f), HubBridge.u(hub, 2.0f), this.p);
        }
    }

final class HubIcon extends View {
    private final HubActivity hub;
        private final int kind;
        private final Paint p;

        HubIcon(HubActivity hub, Context context, int i) {
            super(context);
            this.hub = hub;
            Paint paint = new Paint(1);
            this.p = paint;
            this.kind = i;
            paint.setStyle(Paint.Style.STROKE);
            paint.setStrokeWidth(Math.max(1.5f, HubBridge.u(hub, 1.6f)));
            paint.setStrokeCap(Paint.Cap.ROUND);
            paint.setStrokeJoin(Paint.Join.ROUND);
            paint.setColor(0xFFEBE3B4);
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float width = getWidth();
            float height = getHeight();
            float u = HubBridge.u(hub, 2.0f);
            float f = width / 2.0f;
            float f2 = height / 2.0f;
            float min = (Math.min(width, height) / 2.0f) - u;
            Path path = new Path();
            int i = this.kind;
            if (i == 0) {
                canvas.drawCircle(f, f2, min, this.p);
                float f3 = min * 0.45f;
                canvas.drawOval(new RectF(f - f3, f2 - min, f + f3, f2 + min), this.p);
                canvas.drawLine(f - min, f2, f + min, f2, this.p);
                return;
            }
            if (i == 1) {
                float f4 = u + (min * 0.2f);
                path.moveTo(u, f4);
                float f5 = min * 0.45f;
                path.lineTo(u + f5, f4);
                float f6 = f2 + f5;
                path.lineTo((0.75f * min) + u, f6);
                float f7 = width - u;
                float f8 = min * 0.1f;
                path.lineTo(f7 - f8, f6);
                float f9 = (min * 0.6f) + u;
                path.lineTo(f7, f9);
                path.lineTo((min * 0.55f) + u, f9);
                canvas.drawPath(path, this.p);
                float f10 = (height - u) - f8;
                canvas.drawCircle((0.9f * min) + u, f10, HubBridge.u(hub, 1.4f), this.p);
                canvas.drawCircle(f7 - (min * 0.3f), f10, HubBridge.u(hub, 1.4f), this.p);
                return;
            }
            if (i == 2) {
                float f11 = min * 0.35f;
                float f12 = width - u;
                path.addRoundRect(new RectF(u, u + f11, f12 - f11, height - u), HubBridge.u(hub, 1.5f), HubBridge.u(hub, 1.5f), Path.Direction.CW);
                canvas.drawPath(path, this.p);
                float f13 = min * 0.18f;
                float f14 = 0.26f * min;
                canvas.drawCircle(f - f13, u + (0.28f * min), f14, this.p);
                canvas.drawCircle(f12 - (min * 0.2f), f2 + f13, f14, this.p);
                return;
            }
            if (i == 3) {
                float f15 = height - u;
                canvas.drawRoundRect(new RectF(u, u, width - u, f15), HubBridge.u(hub, 2.0f), HubBridge.u(hub, 2.0f), this.p);
                canvas.drawRect(f - (min * 0.5f), u, (0.4f * min) + f, (min * 0.6f) + u, this.p);
                float f16 = min * 0.55f;
                canvas.drawRect(f - f16, (min * 0.15f) + f2, f + f16, f15, this.p);
                return;
            }
            if (i == 4) {
                float f17 = min * 0.55f;
                RectF rectF = new RectF(u, f2 - f17, width - u, (min * 0.6f) + f2);
                float f18 = min * 0.5f;
                canvas.drawRoundRect(rectF, f18, f18, this.p);
                canvas.drawLine(f - (min * 0.62f), f2, f - (0.22f * min), f2, this.p);
                float f19 = f - (0.42f * min);
                float f20 = min * 0.2f;
                canvas.drawLine(f19, f2 - f20, f19, f2 + f20, this.p);
                canvas.drawCircle((min * 0.35f) + f, f2 - (0.08f * min), HubBridge.u(hub, 1.1f), this.p);
                canvas.drawCircle(f + f17, f2 + (min * 0.14f), HubBridge.u(hub, 1.1f), this.p);
                return;
            }
            if (i == 5) {
                for (int i2 = 0; i2 < 8; i2++) {
                    double d = (i2 * 3.141592653589793d) / 4.0d;
                    canvas.drawLine((((float) Math.cos(d)) * min * 0.7f) + f, f2 + (((float) Math.sin(d)) * min * 0.7f), (((float) Math.cos(d)) * min) + f, f2 + (((float) Math.sin(d)) * min), this.p);
                }
                canvas.drawCircle(f, f2, min * 0.62f, this.p);
                canvas.drawCircle(f, f2, min * 0.25f, this.p);
                return;
            }
            this.p.setStyle(Paint.Style.FILL);
            this.p.setColor(-1754827);
            float f21 = (height - u) - (0.15f * min);
            path.moveTo(f, f21);
            float f22 = 0.2f * min;
            float f23 = u - (min * 0.1f);
            path.cubicTo(u - f22, f2, u + f22, f23, f, u + (0.45f * min));
            float f24 = width - u;
            path.cubicTo(f24 - f22, f23, f24 + f22, f2, f, f21);
            canvas.drawPath(path, this.p);
        }
    }

/** Круглая кнопка музыки: kind 0 - пауза/продолжить, kind 1 - следующий трек. */
final class HubMusicButton extends View {
    private final Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final int kind;

    HubMusicButton(Context context, int kind) {
        super(context);
        this.kind = kind;
        setClickable(true);
        setOnClickListener(v -> {
            if (this.kind == 0) {
                HubSound.toggle();
            } else {
                HubSound.skip();
            }
            invalidate();
        });
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        float w = getWidth();
        float h = getHeight();
        float d = getResources().getDisplayMetrics().density;
        float cx = w / 2.0f;
        float cy = h / 2.0f;
        float r = Math.min(w, h) / 2.0f - 1.0f * d;
        this.p.setShader(null);
        this.p.setStyle(Paint.Style.FILL);
        this.p.setColor(isPressed() ? HubTheme.PRIMARY_CONTAINER : 0x33FFFFFF & HubTheme.ON_SURFACE | 0x22000000);
        canvas.drawCircle(cx, cy, r, this.p);
        this.p.setStyle(Paint.Style.STROKE);
        this.p.setStrokeWidth(1.2f * d);
        this.p.setColor(HubTheme.PRIMARY);
        canvas.drawCircle(cx, cy, r, this.p);
        this.p.setStyle(Paint.Style.FILL);
        float s = r * 0.42f;
        Path path = new Path();
        if (this.kind == 0 && !HubSound.paused()) {
            // пауза: две планки
            canvas.drawRect(cx - s * 0.85f, cy - s, cx - s * 0.2f, cy + s, this.p);
            canvas.drawRect(cx + s * 0.2f, cy - s, cx + s * 0.85f, cy + s, this.p);
            return;
        }
        if (this.kind == 0) {
            // играть: треугольник
            path.moveTo(cx - s * 0.7f, cy - s);
            path.lineTo(cx + s * 0.95f, cy);
            path.lineTo(cx - s * 0.7f, cy + s);
        } else {
            // следующий: треугольник и планка
            path.moveTo(cx - s * 0.9f, cy - s);
            path.lineTo(cx + s * 0.5f, cy);
            path.lineTo(cx - s * 0.9f, cy + s);
            canvas.drawRect(cx + s * 0.6f, cy - s, cx + s * 0.95f, cy + s, this.p);
        }
        path.close();
        canvas.drawPath(path, this.p);
    }
}
