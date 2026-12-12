package ru.stalker.hub;

import android.content.Context;
import android.graphics.Canvas;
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

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float width = getWidth();
            float height = getHeight();
            float r = height / 2.0f;
            this.fill.setShader(null);
            this.fill.setColor(this.down ? HubTheme.blend(this.accent, -16777216, 0.18f) : this.accent);
            canvas.drawRoundRect(new RectF(0.0f, 0.0f, width, height), r, r, this.fill);
            this.txt.setTextSize(HubBridge.u(hub, 19.0f));
            this.txt.setColor(HubTheme.blend(this.accent, -16777216, 0.88f));
            canvas.drawText("Играть  ›", width / 2.0f, (height / 2.0f) - ((this.txt.descent() + this.txt.ascent()) / 2.0f), this.txt);
        }
    }

/** Строка списка игр слева: обложка, название, сколько человек играет. */
final class HubTile extends FrameLayout {
    private final HubActivity hub;
    private final PromoBadge badge;
    private final TextView live;
    private final TextView name;
    private final View marker;

    HubTile(HubActivity hub, Context context, HubActivity.Game game) {
        super(context);
        this.hub = hub;
        setClickable(true);

        LinearLayout row = new LinearLayout(context);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(16);
        row.setPadding(HubBridge.u(hub, 8.0f), HubBridge.u(hub, 5.0f), HubBridge.u(hub, 6.0f), HubBridge.u(hub, 5.0f));

        ImageView art = new ImageView(context);
        art.setImageResource(game.tile);
        art.setScaleType(ImageView.ScaleType.CENTER_CROP);
        GradientDrawable round = new GradientDrawable();
        round.setCornerRadius(HubBridge.u(hub, 10.0f));
        art.setBackground(round);
        art.setClipToOutline(true);
        row.addView(art, new LinearLayout.LayoutParams(HubBridge.u(hub, 58.0f), -1));

        LinearLayout texts = new LinearLayout(context);
        texts.setOrientation(LinearLayout.VERTICAL);
        this.name = HubBridge.text(hub, 13.5f, HubTheme.ON_SURFACE_VAR, HubTheme.MEDIUM);
        this.name.setText(HubTheme.title(game.localOnly() ? HubBridge.gamma(hub, game.title) : game.title));
        this.name.setMaxLines(2);
        this.name.setEllipsize(TextUtils.TruncateAt.END);
        texts.addView(this.name);
        this.live = HubBridge.text(hub, 10.5f, HubTheme.ONLINE, HubTheme.REGULAR);
        this.live.setSingleLine(true);
        this.live.setVisibility(8);
        LinearLayout.LayoutParams liveLp = new LinearLayout.LayoutParams(-2, -2);
        liveLp.topMargin = HubBridge.u(hub, 3.0f);
        texts.addView(this.live, liveLp);
        LinearLayout.LayoutParams textLp = new LinearLayout.LayoutParams(0, -2, 1.0f);
        textLp.leftMargin = HubBridge.u(hub, 10.0f);
        row.addView(texts, textLp);
        addView(row, HubBridge.match());

        this.marker = new View(context);
        addView(this.marker, new FrameLayout.LayoutParams(HubBridge.u(hub, 3.0f), HubBridge.u(hub, 28.0f), 8388627));

        this.badge = new PromoBadge(context, HubBridge.scale(hub));
        addView(this.badge, new FrameLayout.LayoutParams(-2, -2, 8388661));
    }

    void setBadge(JSONObject json, int accent) {
        HubBridge.showBadge(this.badge, json, accent);
    }

    void setPlaying(int count) {
        if (count < 0) {
            this.live.setVisibility(8);
            return;
        }
        this.live.setText("● " + HubBridge.group(count) + " в игре");
        this.live.setVisibility(0);
    }

    void setSelected(boolean selected, int accent) {
        GradientDrawable bg = new GradientDrawable();
        bg.setCornerRadius(HubBridge.u(hub, 14.0f));
        bg.setColor(selected ? (accent & 0x00FFFFFF) | 0x33000000 : 0);
        setBackground(bg);
        GradientDrawable line = new GradientDrawable();
        line.setCornerRadius(HubBridge.u(hub, 2.0f));
        line.setColor(accent);
        this.marker.setBackground(line);
        this.marker.setVisibility(selected ? 0 : 4);
        this.name.setTextColor(selected ? HubTheme.ON_SURFACE : HubTheme.ON_SURFACE_VAR);
    }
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
            paint.setColor(HubTheme.ON_SURFACE);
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

/** Угловые скобки в стиле прицела/КПК по краям сцены. Мягко «дышат», на касания не реагируют. */
final class HubCorners extends View {
    private final Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final float stroke;
    private final float len;
    private final float inset;
    private android.animation.ValueAnimator pulse;
    private float level = 0.6f;

    HubCorners(Context context) {
        super(context);
        float d = context.getResources().getDisplayMetrics().density;
        this.stroke = 1.6f * d;
        this.len = 26.0f * d;
        this.inset = 4.0f * d;
        this.p.setStyle(Paint.Style.STROKE);
        this.p.setStrokeWidth(this.stroke);
        this.p.setStrokeCap(Paint.Cap.SQUARE);
        setClickable(false);
        setFocusable(false);
    }

    @Override // android.view.View
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        this.pulse = android.animation.ValueAnimator.ofFloat(0.35f, 0.85f);
        this.pulse.setDuration(2800L);
        this.pulse.setRepeatMode(android.animation.ValueAnimator.REVERSE);
        this.pulse.setRepeatCount(android.animation.ValueAnimator.INFINITE);
        this.pulse.addUpdateListener(a -> {
            this.level = ((Float) a.getAnimatedValue()).floatValue();
            invalidate();
        });
        this.pulse.start();
    }

    @Override // android.view.View
    protected void onDetachedFromWindow() {
        if (this.pulse != null) {
            this.pulse.cancel();
            this.pulse = null;
        }
        super.onDetachedFromWindow();
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        float w = getWidth();
        float h = getHeight();
        int c = HubTheme.PRIMARY;
        this.p.setColor(Color.argb((int) (255.0f * this.level), Color.red(c), Color.green(c), Color.blue(c)));
        float l = this.inset;
        float t = this.inset;
        float r = w - this.inset;
        float b = h - this.inset;
        Path path = new Path();
        path.moveTo(l, t + this.len); path.lineTo(l, t); path.lineTo(l + this.len, t);
        path.moveTo(r - this.len, t); path.lineTo(r, t); path.lineTo(r, t + this.len);
        path.moveTo(l, b - this.len); path.lineTo(l, b); path.lineTo(l + this.len, b);
        path.moveTo(r - this.len, b); path.lineTo(r, b); path.lineTo(r, b - this.len);
        canvas.drawPath(path, this.p);
    }
}

/** Тонкая линия-разделитель с затуханием к краям и ромбом посередине. */
final class HubHairline extends View {
    private final Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);

    HubHairline(Context context) {
        super(context);
        setClickable(false);
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        float w = getWidth();
        float h = getHeight();
        float d = getResources().getDisplayMetrics().density;
        float y = h / 2.0f;
        int c = HubTheme.PRIMARY;
        int solid = Color.argb(200, Color.red(c), Color.green(c), Color.blue(c));
        int clear = Color.argb(0, Color.red(c), Color.green(c), Color.blue(c));
        this.p.setStrokeWidth(Math.max(1.0f, d));
        this.p.setShader(new LinearGradient(0.0f, 0.0f, w / 2.0f - 8.0f * d, 0.0f, clear, solid, Shader.TileMode.CLAMP));
        canvas.drawLine(0.0f, y, w / 2.0f - 8.0f * d, y, this.p);
        this.p.setShader(new LinearGradient(w / 2.0f + 8.0f * d, 0.0f, w, 0.0f, solid, clear, Shader.TileMode.CLAMP));
        canvas.drawLine(w / 2.0f + 8.0f * d, y, w, y, this.p);
        this.p.setShader(null);
        this.p.setColor(solid);
        this.p.setStyle(Paint.Style.FILL);
        Path diamond = new Path();
        float s = 3.5f * d;
        diamond.moveTo(w / 2.0f, y - s); diamond.lineTo(w / 2.0f + s, y);
        diamond.lineTo(w / 2.0f, y + s); diamond.lineTo(w / 2.0f - s, y);
        diamond.close();
        canvas.drawPath(diamond, this.p);
    }
}
