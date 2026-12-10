package ru.stalker.anomaly;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.LinearGradient;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.drawable.Drawable;
import android.util.LruCache;
import android.view.View;
import android.view.ViewGroup;
import java.io.InputStream;

/**
 * Оформление менеджера модов в стиле главного хаба.
 * Заменяет прежний ModArt (металл, фиолетовое свечение): те же имена и методы,
 * поэтому ModsPage и ModManager работают с ним без изменений в логике.
 */
final class ModArt {
    static final int BG = 0xFF0C0E0D;
    static final int SURFACE = 0xFF141816;
    static final int SURFACE_HIGH = 0xFF1C211F;
    static final int OUTLINE = 0xFF2A312E;
    static final int PRIMARY = 0xFFAFCB86;
    static final int PRIMARY_CONTAINER = 0xFF27341E;
    static final int ON_SURFACE = 0xFFE9ECE7;
    static final int ON_SURFACE_VAR = 0xFF98A198;
    static final int ERROR = 0xFFE57368;
    static final int ONLINE = 0xFF5ED08A;
    static final int AMBER = 0xFFD9B263;
    static final int ORANGE = 0xFFDB9258;

    private static final LruCache<String, Bitmap> CACHE = new LruCache<String, Bitmap>(25165824) {
        @Override
        protected int sizeOf(String key, Bitmap value) {
            return value.getByteCount();
        }
    };

    ModArt() {
    }

    static Bitmap get(Context context, String name) {
        Bitmap cached = CACHE.get(name);
        if (cached != null) {
            return cached;
        }
        Bitmap result;
        if ("rail_art".equals(name)) {
            return null;
        } else if ("rail_head".equals(name)) {
            result = railHead(context);
        } else if (name.startsWith("st_")) {
            result = status(name);
        } else {
            result = load(context, name);
            if (result != null) {
                if (name.startsWith("nav_") && !name.startsWith("nav_plate")) {
                    result = flatIcon(result);
                } else if (name.startsWith("cat_")) {
                    result = chipIcon(result);
                } else if (name.startsWith("banner_") || name.startsWith("cover_")
                        || name.startsWith("build_") || name.startsWith("empty_")
                        || name.startsWith("mc_")) {
                    result = calm(result);
                }
            }
        }
        if (result != null) {
            CACHE.put(name, result);
        }
        return result;
    }

    private static Bitmap load(Context context, String name) {
        try {
            InputStream in = context.getAssets().open("anomaly/mods/" + name + ".webp");
            try {
                return BitmapFactory.decodeStream(in);
            } finally {
                in.close();
            }
        } catch (Exception e) {
            return null;
        }
    }

    private static int[] pixels(Bitmap src) {
        int w = src.getWidth();
        int h = src.getHeight();
        int[] px = new int[w * h];
        src.getPixels(px, 0, w, 0, 0, w, h);
        return px;
    }

    private static int clamp(int v) {
        return v < 0 ? 0 : v > 255 ? 255 : v;
    }

    /** Гасит фиолетовые тона на картинках, тёплый свет и прочие цвета остаются. */
    private static Bitmap calm(Bitmap src) {
        int w = src.getWidth();
        int h = src.getHeight();
        int[] px = pixels(src);
        for (int i = 0; i < px.length; i++) {
            int c = px[i];
            int r = (c >> 16) & 255;
            int g = (c >> 8) & 255;
            int b = c & 255;
            int excess = Math.min(r, b) - g;
            if (excess <= 0) {
                continue;
            }
            int k = Math.min(256, excess * 256 / 22);
            int l = (r * 77 + g * 150 + b * 29) >> 8;
            int tr = l * 248 / 256 + (r - l) / 10;
            int tg = l * 264 / 256 + (g - l) / 10;
            int tb = l * 238 / 256 + (b - l) / 10;
            r = clamp(r + (tr - r) * k / 256);
            g = clamp(g + (tg - g) * k / 256);
            b = clamp(b + (tb - b) * k / 256);
            px[i] = (c & 0xFF000000) | (r << 16) | (g << 8) | b;
        }
        return Bitmap.createBitmap(px, w, h, Bitmap.Config.ARGB_8888);
    }

    /** Из неонового значка оставляет только контур и красит его в акцентный цвет. */
    private static Bitmap flatIcon(Bitmap src) {
        int w = src.getWidth();
        int h = src.getHeight();
        int[] px = pixels(src);
        for (int i = 0; i < px.length; i++) {
            int c = px[i];
            int g = (c >> 8) & 255;
            int k = clamp((g - 110) * 255 / 90);
            px[i] = (((c >>> 24) * k / 255) << 24) | (PRIMARY & 0xFFFFFF);
        }
        return Bitmap.createBitmap(px, w, h, Bitmap.Config.ARGB_8888);
    }

    /** Значок категории: рисунок из середины шестигранника на ровной плашке. */
    private static Bitmap chipIcon(Bitmap src) {
        int w = src.getWidth();
        int h = src.getHeight();
        int[] px = pixels(src);
        float limit = w * 0.30f;
        for (int y = 0; y < h; y++) {
            for (int x = 0; x < w; x++) {
                int i = y * w + x;
                int c = px[i];
                int r = (c >> 16) & 255;
                int g = (c >> 8) & 255;
                int b = c & 255;
                float dx = x - w / 2.0f;
                float dy = y - h / 2.0f;
                int k = 0;
                if (dx * dx + dy * dy <= limit * limit) {
                    k = clamp(Math.min((Math.min(r, b) - g - 45) * 255 / 55, (b - 130) * 255 / 60));
                }
                px[i] = (k << 24) | (PRIMARY & 0xFFFFFF);
            }
        }
        Bitmap glyph = Bitmap.createBitmap(px, w, h, Bitmap.Config.ARGB_8888);
        Bitmap out = Bitmap.createBitmap(w, h, Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(out);
        Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
        paint.setColor(PRIMARY_CONTAINER);
        canvas.drawRoundRect(new RectF(8, 8, w - 8, h - 8), w * 0.24f, w * 0.24f, paint);
        canvas.drawBitmap(glyph, 0, 0, null);
        return out;
    }

    /** Шапка боковой панели: плашка с кубом слева, название пишется поверх справа. */
    private static Bitmap railHead(Context context) {
        Bitmap out = Bitmap.createBitmap(672, 200, Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(out);
        Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG);
        paint.setColor(PRIMARY_CONTAINER);
        canvas.drawRoundRect(new RectF(24, 20, 184, 180), 44, 44, paint);
        Bitmap cube = get(context, "nav_mine");
        if (cube != null) {
            canvas.drawBitmap(cube, null, new RectF(52, 48, 156, 152), paint);
        }
        return out;
    }

    /** Значки состояния мода: галочка, восклицательный знак, шкала, крест. */
    private static Bitmap status(String name) {
        int color = "st_ok".equals(name) ? ONLINE : "st_notes".equals(name) ? AMBER
                : "st_partial".equals(name) ? ORANGE : ERROR;
        Bitmap out = Bitmap.createBitmap(160, 160, Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(out);
        Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
        paint.setColor((color & 0xFFFFFF) | 0x33000000);
        canvas.drawCircle(80, 80, 76, paint);
        paint.setColor(color);
        paint.setStyle(Paint.Style.STROKE);
        paint.setStrokeWidth(15);
        paint.setStrokeCap(Paint.Cap.ROUND);
        paint.setStrokeJoin(Paint.Join.ROUND);
        Path path = new Path();
        if ("st_ok".equals(name)) {
            path.moveTo(46, 83);
            path.lineTo(70, 106);
            path.lineTo(115, 57);
        } else if ("st_notes".equals(name)) {
            path.moveTo(80, 44);
            path.lineTo(80, 90);
            path.moveTo(80, 116);
            path.lineTo(80, 117);
        } else if ("st_partial".equals(name)) {
            path.addArc(new RectF(42, 48, 118, 124), 180, 180);
            path.moveTo(80, 86);
            path.lineTo(98, 64);
        } else {
            path.moveTo(54, 54);
            path.lineTo(106, 106);
            path.moveTo(106, 54);
            path.lineTo(54, 106);
        }
        canvas.drawPath(path, paint);
        return out;
    }

    static String tagIcon(String tag) {
        switch (tag) {
            case "Анимации":
                return "cat_anims";
            case "Интерфейс":
                return "cat_ui";
            case "MCM":
                return "cat_mcm";
            case "DLTX":
                return "cat_dltx";
            case "DXML":
                return "cat_dxml";
            case "Звук":
                return "cat_sounds";
            case "Модели":
                return "cat_models";
            case "Оружие":
                return "cat_weapons";
            case "Тексты":
                return "cat_texts";
            case "Текстуры":
                return "cat_textures";
            case "Сценарии":
                return "cat_scripts";
            case "Шейдеры ПК":
                return "cat_shaders";
            default:
                return null;
        }
    }

    static String coverFor(ModCheck.Report report) {
        if (report == null) {
            return "cover_generic";
        }
        if (report.tags.contains("Оружие")) {
            return "cover_weapons";
        }
        if (report.tags.contains("Интерфейс") && report.scripts < 5) {
            return "cover_ui";
        }
        if (report.sounds > report.textures && report.sounds > report.scripts) {
            return "cover_sound";
        }
        if (report.scripts > 0 && report.scripts >= report.textures / 20) {
            return "cover_gameplay";
        }
        return report.textures > 0 || report.shaders > 0 ? "cover_graphics" : "cover_generic";
    }

    static final class CoverView extends View {
        int bg = BG;
        private Bitmap bmp;
        float dim;
        int fade;
        float focusX = 0.5f;
        float radius;
        private final RectF clip = new RectF();
        private final Matrix m = new Matrix();
        private final Paint p = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG);
        private final Path path = new Path();
        private final Paint shade = new Paint();

        CoverView(Context context, Bitmap bitmap) {
            super(context);
            this.bmp = bitmap;
        }

        void set(Bitmap bitmap) {
            this.bmp = bitmap;
            invalidate();
        }

        private static int alpha(int color, float a) {
            return (color & 0xFFFFFF) | (((int) (a * 255)) << 24);
        }

        @Override
        protected void onDraw(Canvas canvas) {
            int w = getWidth();
            int h = getHeight();
            if (w == 0 || h == 0) {
                return;
            }
            if (radius > 0) {
                path.reset();
                clip.set(0, 0, w, h);
                path.addRoundRect(clip, radius, radius, Path.Direction.CW);
                canvas.save();
                canvas.clipPath(path);
            }
            canvas.drawColor(bg);
            if (bmp != null) {
                float scale = Math.max(w / (float) bmp.getWidth(), h / (float) bmp.getHeight());
                m.setScale(scale, scale);
                m.postTranslate((w - bmp.getWidth() * scale) * focusX, (h - bmp.getHeight() * scale) / 2.0f);
                canvas.drawBitmap(bmp, m, p);
            }
            if (dim > 0) {
                canvas.drawColor(((int) (dim * 255)) << 24);
            }
            if (fade == 1) {
                shade.setShader(new LinearGradient(0, 0, w, 0,
                        new int[]{bg, alpha(bg, 0.85f), alpha(bg, 0.2f), alpha(bg, 0)},
                        new float[]{0, 0.3f, 0.62f, 1}, Shader.TileMode.CLAMP));
                canvas.drawRect(0, 0, w, h, shade);
                shade.setShader(new LinearGradient(0, h * 0.6f, 0, h, alpha(bg, 0), bg, Shader.TileMode.CLAMP));
                canvas.drawRect(0, 0, w, h, shade);
            } else if (fade == 2) {
                shade.setShader(new LinearGradient(0, h * 0.35f, 0, h, alpha(bg, 0), alpha(bg, 0.96f), Shader.TileMode.CLAMP));
                canvas.drawRect(0, 0, w, h, shade);
            } else if (fade == 3) {
                shade.setShader(new LinearGradient(w * 0.5f, 0, w, 0, alpha(bg, 0), alpha(bg, 0.7f), Shader.TileMode.CLAMP));
                canvas.drawRect(0, 0, w, h, shade);
            }
            if (radius > 0) {
                canvas.restore();
            }
        }
    }

    static final class Ring extends View {
        String big = "";
        int color = ONLINE;
        String small = "";
        float value;
        private final Paint arc = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint track = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint t1 = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint t2 = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final RectF r = new RectF();
        private final float d;

        Ring(Context context) {
            super(context);
            d = context.getResources().getDisplayMetrics().density;
            track.setStyle(Paint.Style.STROKE);
            track.setStrokeWidth(6 * d);
            track.setColor(OUTLINE);
            arc.setStyle(Paint.Style.STROKE);
            arc.setStrokeWidth(6 * d);
            arc.setStrokeCap(Paint.Cap.ROUND);
            t1.setTypeface(SettingsWidgets.COND);
            t1.setTextAlign(Paint.Align.CENTER);
            t1.setColor(ON_SURFACE);
            t1.setTextSize(19 * d);
            t2.setTypeface(SettingsWidgets.COND_REG);
            t2.setTextAlign(Paint.Align.CENTER);
            t2.setColor(ON_SURFACE_VAR);
        }

        @Override
        protected void onDraw(Canvas canvas) {
            float w = getWidth();
            float h = getHeight();
            float side = Math.min(w, h);
            float inset = 5 * d;
            r.set((w - side) / 2 + inset, (h - side) / 2 + inset, (w + side) / 2 - inset, (h + side) / 2 - inset);
            canvas.drawArc(r, 0, 360, false, track);
            arc.setColor(color);
            canvas.drawArc(r, -90, Math.max(0.001f, Math.min(1, value)) * 360, false, arc);
            canvas.drawText(big, w / 2, h / 2 + 3 * d, t1);
            String label = small.toLowerCase(java.util.Locale.ROOT);
            t2.setTextSize(9 * d);
            float room = r.width() - 14 * d;
            float width = t2.measureText(label);
            if (width > room && width > 0) {
                t2.setTextSize(9 * d * room / width);
            }
            canvas.drawText(label, w / 2, h / 2 + 16 * d, t2);
        }
    }

    /** Раньше тут были косые «опасные» полосы, теперь тонкий разделитель. */
    static final class Hazard extends View {
        private final Paint p = new Paint();

        Hazard(Context context) {
            super(context);
            p.setColor(OUTLINE);
        }

        @Override
        protected void onDraw(Canvas canvas) {
            float line = Math.max(1, getResources().getDisplayMetrics().density);
            float top = (getHeight() - line) / 2;
            canvas.drawRect(0, top, getWidth(), top + line, p);
        }
    }

    /** Плоская подложка: заливка, тонкая рамка, при выборе метка слева. */
    static final class Frame extends Drawable {
        private final Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final RectF box = new RectF();
        private final float d;
        private final float radius;
        private int fill;
        private int stroke;
        private boolean marker;
        private boolean mask;
        private int alpha = 255;

        private Frame(float density, float radiusDp) {
            d = density;
            radius = radiusDp * density;
        }

        static Drawable of(Context context, String name, float slice, float corner, int fallback) {
            float density = context.getResources().getDisplayMetrics().density;
            float radiusDp = corner;
            if ("rail_bg".equals(name)) {
                radiusDp = 22;
            } else if (name.startsWith("pill_")) {
                radiusDp = 100;
            } else if (name.startsWith("nav_plate")) {
                radiusDp = 14;
            }
            Frame f = new Frame(density, radiusDp);
            switch (name) {
                case "rail_bg":
                    f.fill = SURFACE;
                    f.stroke = OUTLINE;
                    break;
                case "frame_panel":
                case "frame_bar":
                    f.fill = 0xF01C211F;
                    f.stroke = OUTLINE;
                    break;
                case "frame_card":
                    f.fill = SURFACE_HIGH;
                    f.stroke = 0xFF3A4536;
                    break;
                case "frame_card_off":
                    f.fill = SURFACE;
                    f.stroke = 0xFF222826;
                    break;
                case "frame_card_o":
                case "frame_bar_o":
                    f.stroke = OUTLINE;
                    break;
                case "frame_panel_o":
                    if (corner >= 16) {
                        f.mask = true;
                        f.stroke = OUTLINE;
                    }
                    break;
                case "nav_plate_on":
                    f.fill = 0x2EAFCB86;
                    f.marker = true;
                    break;
                case "nav_plate":
                    break;
                case "pill_ok":
                    f.tint(ONLINE);
                    break;
                case "pill_notes":
                    f.tint(AMBER);
                    break;
                case "pill_partial":
                    f.tint(ORANGE);
                    break;
                case "pill_broken":
                    f.tint(ERROR);
                    break;
                default:
                    f.fill = fallback;
                    break;
            }
            return f;
        }

        private void tint(int color) {
            fill = (color & 0xFFFFFF) | 0x26000000;
            stroke = (color & 0xFFFFFF) | 0x59000000;
        }

        private void color(int color) {
            p.setColor(color);
            p.setAlpha((color >>> 24) * alpha / 255);
        }

        @Override
        public void draw(Canvas canvas) {
            box.set(getBounds());
            float r = Math.min(radius, Math.min(box.width(), box.height()) / 2);
            if (mask) {
                Path outside = new Path();
                outside.setFillType(Path.FillType.EVEN_ODD);
                outside.addRect(box, Path.Direction.CW);
                outside.addRoundRect(box, r, r, Path.Direction.CW);
                p.setStyle(Paint.Style.FILL);
                color(BG);
                canvas.drawPath(outside, p);
            }
            if (fill != 0) {
                p.setStyle(Paint.Style.FILL);
                color(fill);
                canvas.drawRoundRect(box, r, r, p);
            }
            if (stroke != 0) {
                p.setStyle(Paint.Style.STROKE);
                p.setStrokeWidth(d);
                color(stroke);
                box.inset(d / 2, d / 2);
                canvas.drawRoundRect(box, r, r, p);
                box.inset(-d / 2, -d / 2);
            }
            if (marker) {
                p.setStyle(Paint.Style.FILL);
                color(PRIMARY);
                float half = Math.min(11 * d, box.height() / 3);
                canvas.drawRoundRect(new RectF(box.left, box.centerY() - half, box.left + 3 * d,
                        box.centerY() + half), 2 * d, 2 * d, p);
            }
        }

        @Override
        public void setAlpha(int value) {
            alpha = value;
            invalidateSelf();
        }

        @Override
        public void setColorFilter(ColorFilter filter) {
            p.setColorFilter(filter);
        }

        @Override
        public int getOpacity() {
            return -3;
        }
    }

    static final class Flow extends ViewGroup {
        int hGap;
        int vGap;

        Flow(Context context, int h, int v) {
            super(context);
            this.hGap = h;
            this.vGap = v;
        }

        @Override
        protected void onMeasure(int widthSpec, int heightSpec) {
            int room = MeasureSpec.getSize(widthSpec) - getPaddingLeft() - getPaddingRight();
            int widest = 0;
            int x = 0;
            int y = 0;
            int row = 0;
            for (int i = 0; i < getChildCount(); i++) {
                View child = getChildAt(i);
                if (child.getVisibility() == GONE) {
                    continue;
                }
                child.measure(MeasureSpec.makeMeasureSpec(room, MeasureSpec.AT_MOST),
                        MeasureSpec.makeMeasureSpec(0, MeasureSpec.UNSPECIFIED));
                int cw = child.getMeasuredWidth();
                if (x > 0 && x + cw > room) {
                    y += row + vGap;
                    x = 0;
                    row = 0;
                }
                x += cw + hGap;
                widest = Math.max(widest, x - hGap);
                row = Math.max(row, child.getMeasuredHeight());
            }
            int width = MeasureSpec.getMode(widthSpec) == MeasureSpec.EXACTLY
                    ? MeasureSpec.getSize(widthSpec) : widest + getPaddingLeft() + getPaddingRight();
            setMeasuredDimension(width, y + row + getPaddingTop() + getPaddingBottom());
        }

        @Override
        protected void onLayout(boolean changed, int l, int t, int r, int b) {
            int room = r - l - getPaddingLeft() - getPaddingRight();
            int x = 0;
            int y = 0;
            int row = 0;
            for (int i = 0; i < getChildCount(); i++) {
                View child = getChildAt(i);
                if (child.getVisibility() == GONE) {
                    continue;
                }
                int cw = child.getMeasuredWidth();
                int ch = child.getMeasuredHeight();
                if (x > 0 && x + cw > room) {
                    y += row + vGap;
                    x = 0;
                    row = 0;
                }
                child.layout(getPaddingLeft() + x, getPaddingTop() + y,
                        getPaddingLeft() + x + cw, getPaddingTop() + y + ch);
                x += cw + hGap;
                row = Math.max(row, ch);
            }
        }
    }
}
