package ru.stalker.anomaly;

import android.content.Context;
import android.graphics.Outline;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.text.TextUtils;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewOutlineProvider;
import android.widget.FrameLayout;
import android.widget.HorizontalScrollView;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;

/**
 * Новая витрина модов: полоса категорий со счётчиками и крупные карточки в две колонки.
 * Вызывается из ModsPage.fillCatalog() (см. patch_shop_smali.py); старый вывод списка не используется.
 * Закрытые методы ModsPage вызываются через рефлексию.
 */
final class ModShop {
    private static final String ALL = "Все";
    private static final String INSTALLED = "Установленные";
    private static final String OURS = "Перенесены нами";

    private static final int SURFACE = 0xFF141816;
    private static final int SURFACE_HIGH = 0xFF1C211F;
    private static final int OUTLINE = 0xFF2A312E;
    private static final int PRIMARY = 0xFFAFCB86;
    private static final int ON_PRIMARY = 0xFF121C0A;
    private static final int ON_SURFACE = 0xFFE9ECE7;
    private static final int ON_VAR = 0xFF98A198;

    private static String category = ALL;
    private static int chipScroll;

    private ModShop() {
    }

    // ------------------------------------------------------------ вход

    static void render(final Object page, final LinearLayout box, final List<?> all) {
        final Context ctx = box.getContext();
        final float d = ctx.getResources().getDisplayMetrics().density;
        final List<ModDownload.Mod> mods = new ArrayList<>();
        for (Object o : all) {
            mods.add((ModDownload.Mod) o);
        }
        String query = "";
        try {
            Field f = page.getClass().getDeclaredField("searchQuery");
            f.setAccessible(true);
            query = ((String) f.get(page)).trim();
        } catch (Throwable ignored) {
        }

        // категории и число модов в каждой
        Map<String, Integer> counts = new LinkedHashMap<>();
        int installed = 0;
        for (ModDownload.Mod mod : mods) {
            String key = keyOf(mod);
            Integer n = counts.get(key);
            counts.put(key, n == null ? 1 : n + 1);
            if (isInstalled(page, mod)) {
                installed++;
            }
        }
        List<String> names = new ArrayList<>();
        for (String s : new String[]{OURS, "Графика", "Оружие", "Геймплей", "Интерфейс", "Звук", "Сюжет",
                "Исправления", "Библиотеки", "Разное"}) {
            if (counts.containsKey(s)) {
                names.add(s);
            }
        }
        for (String s : counts.keySet()) {
            if (!names.contains(s)) {
                names.add(s);
            }
        }
        if (!ALL.equals(category) && !INSTALLED.equals(category) && !counts.containsKey(category)) {
            category = ALL;
        }

        box.addView(chips(page, box, all, names, counts, mods.size(), installed, d), lp(-1, -2, 12, d));

        // отбор по категории и поиску
        List<ModDownload.Mod> shown = new ArrayList<>();
        for (ModDownload.Mod mod : mods) {
            boolean ok = ALL.equals(category)
                    || (INSTALLED.equals(category) ? isInstalled(page, mod) : category.equals(keyOf(mod)));
            if (ok && (query.isEmpty() || matches(mod, query))) {
                shown.add(mod);
            }
        }

        if (shown.isEmpty()) {
            box.addView(note(ctx, query.isEmpty() ? "В этой категории пока ничего нет."
                    : "По запросу «" + query + "» модов нет.", d), lp(-1, -2, 18, d));
            return;
        }

        if (ALL.equals(category) && query.isEmpty()) {
            try {
                View hero = (View) call(page, "hero", new Class<?>[]{ModDownload.Mod.class}, shown.get(0));
                box.addView(hero, lp(-1, -2, 14, d));
            } catch (Throwable ignored) {
            }
        }

        TextView head = text(ctx, (ALL.equals(category) ? "Все моды" : category) + " · " + shown.size(),
                16, ON_SURFACE, true);
        box.addView(head, lp(-2, -2, 18, d));

        LinearLayout row = null;
        for (int i = 0; i < shown.size(); i++) {
            if (i % 2 == 0) {
                row = new LinearLayout(ctx);
                box.addView(row, lp(-1, -2, 10, d));
            }
            LinearLayout.LayoutParams cell = new LinearLayout.LayoutParams(0, -1, 1.0f);
            if (i % 2 == 1) {
                cell.leftMargin = (int) (10 * d);
            }
            row.addView(card(page, ctx, shown.get(i), d), cell);
        }
        if (shown.size() % 2 == 1) {
            View gap = new View(ctx);
            LinearLayout.LayoutParams cell = new LinearLayout.LayoutParams(0, 1, 1.0f);
            cell.leftMargin = (int) (10 * d);
            row.addView(gap, cell);
        }
    }

    // ------------------------------------------------------------ полоса категорий

    private static View chips(final Object page, final LinearLayout box, final List<?> all, List<String> names,
                              Map<String, Integer> counts, int total, int installed, float d) {
        Context ctx = box.getContext();
        final HorizontalScrollView scroll = new HorizontalScrollView(ctx);
        scroll.setHorizontalScrollBarEnabled(false);
        scroll.setOverScrollMode(View.OVER_SCROLL_NEVER);
        LinearLayout line = new LinearLayout(ctx);
        scroll.addView(line);
        line.addView(chip(page, box, all, ALL, total, d, scroll), chipLp(0, d));
        if (installed > 0) {
            line.addView(chip(page, box, all, INSTALLED, installed, d, scroll), chipLp(8, d));
        }
        for (String name : names) {
            line.addView(chip(page, box, all, name, counts.get(name), d, scroll), chipLp(8, d));
        }
        scroll.post(() -> scroll.scrollTo(chipScroll, 0));
        return scroll;
    }

    private static View chip(final Object page, final LinearLayout box, final List<?> all, final String name,
                             int count, float d, final HorizontalScrollView scroll) {
        boolean on = name.equals(category);
        TextView chip = text(box.getContext(), name + "  " + count, 13.5f, on ? ON_PRIMARY : ON_SURFACE, true);
        chip.setPadding((int) (15 * d), (int) (8 * d), (int) (15 * d), (int) (8 * d));
        chip.setBackground(on ? shape(PRIMARY, 0, 100, d) : skin(SURFACE_HIGH, OUTLINE, 100, d));
        chip.setOnClickListener(v -> {
            category = name;
            chipScroll = scroll.getScrollX();
            box.removeAllViews();
            render(page, box, all);
        });
        return chip;
    }

    private static LinearLayout.LayoutParams chipLp(int left, float d) {
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(-2, -2);
        lp.leftMargin = (int) (left * d);
        return lp;
    }

    // ------------------------------------------------------------ карточка

    private static View card(final Object page, Context ctx, final ModDownload.Mod mod, float d) {
        LinearLayout card = new LinearLayout(ctx);
        card.setOrientation(LinearLayout.VERTICAL);
        card.setBackground(skin(SURFACE, OUTLINE, 18, d));
        card.setClickable(true);
        card.setOnClickListener(v -> {
            try {
                call(page, "openMod", new Class<?>[]{ModDownload.Mod.class}, mod);
            } catch (Throwable ignored) {
            }
        });

        // обложка 16:9 со скруглением сверху
        final float radius = 18 * d;
        FrameLayout cover = new FrameLayout(ctx) {
            @Override
            protected void onMeasure(int w, int h) {
                int width = MeasureSpec.getSize(w);
                super.onMeasure(MeasureSpec.makeMeasureSpec(width, MeasureSpec.EXACTLY),
                        MeasureSpec.makeMeasureSpec(width * 9 / 16, MeasureSpec.EXACTLY));
            }
        };
        cover.setOutlineProvider(new ViewOutlineProvider() {
            @Override
            public void getOutline(View view, Outline outline) {
                outline.setRoundRect(0, 0, view.getWidth(), (int) (view.getHeight() + radius), radius);
            }
        });
        cover.setClipToOutline(true);
        try {
            ImageView image = (ImageView) call(page, "cover", new Class<?>[]{ModDownload.Mod.class, int.class},
                    mod, 600);
            cover.addView(image, new FrameLayout.LayoutParams(-1, -1));
        } catch (Throwable ignored) {
        }
        String state = stateOf(page, mod);
        if (!state.isEmpty()) {
            TextView badge = text(ctx, state, 11.5f, ON_PRIMARY, true);
            badge.setPadding((int) (9 * d), (int) (4 * d), (int) (9 * d), (int) (4 * d));
            badge.setBackground(shape("Установлен".equals(state) ? PRIMARY : 0xFFD9B263, 0, 100, d));
            FrameLayout.LayoutParams at = new FrameLayout.LayoutParams(-2, -2, 8388661);
            at.setMargins(0, (int) (8 * d), (int) (8 * d), 0);
            cover.addView(badge, at);
        }
        card.addView(cover, new LinearLayout.LayoutParams(-1, -2));

        LinearLayout body = new LinearLayout(ctx);
        body.setOrientation(LinearLayout.VERTICAL);
        body.setPadding((int) (14 * d), (int) (11 * d), (int) (14 * d), (int) (13 * d));
        TextView title = text(ctx, mod.title, 16, ON_SURFACE, true);
        title.setMaxLines(2);
        title.setEllipsize(TextUtils.TruncateAt.END);
        body.addView(title);
        String about = mod.tagline == null || mod.tagline.isEmpty() ? mod.about : mod.tagline;
        if (about != null && !about.isEmpty()) {
            TextView sub = text(ctx, about, 12.5f, ON_VAR, false);
            sub.setMaxLines(2);
            sub.setEllipsize(TextUtils.TruncateAt.END);
            body.addView(sub, lp(-2, -2, 4, d));
        }
        LinearLayout foot = new LinearLayout(ctx);
        foot.setGravity(16);
        TextView tag = text(ctx, keyOf(mod), 11.5f, PRIMARY, true);
        tag.setPadding((int) (9 * d), (int) (3 * d), (int) (9 * d), (int) (3 * d));
        tag.setBackground(shape(0xFF27341E, 0, 100, d));
        foot.addView(tag);
        if (mod.size > 0) {
            foot.addView(text(ctx, Math.max(1, Math.round(mod.size / 1048576f)) + " МБ", 12, ON_VAR, false),
                    chipLp(10, d));
        }
        body.addView(foot, lp(-2, -2, 9, d));
        card.addView(body, new LinearLayout.LayoutParams(-1, -2));
        return card;
    }

    // ------------------------------------------------------------ оболочка менеджера: вкладки сверху вместо левой панели

    private static Object field(Object page, String name) throws Exception {
        Field f = page.getClass().getDeclaredField(name);
        f.setAccessible(true);
        return f.get(page);
    }

    private static void detach(View v) {
        if (v != null && v.getParent() instanceof ViewGroup) {
            ((ViewGroup) v.getParent()).removeView(v);
        }
    }

    /** Вызывается из конструктора ModsPage. Если что-то пошло не так, остаётся прежняя разметка. */
    static void shell(Object page) {
        try {
            LinearLayout root = (LinearLayout) field(page, "root");
            Context ctx = root.getContext();
            float d = ctx.getResources().getDisplayMetrics().density;
            View screen = (View) field(page, "screen");
            TextView back = (TextView) field(page, "backBtn");
            TextView count = (TextView) field(page, "railCount");
            TextView state = (TextView) field(page, "railState");
            TextView note = (TextView) field(page, "railNote");
            TextView[] tabs = {(TextView) field(page, "navShop"), (TextView) field(page, "navInstalled"),
                    (TextView) field(page, "navBuilds"), (TextView) field(page, "navAdd")};
            detach(back);
            detach(count);
            detach(state);
            detach(note);
            for (TextView tab : tabs) {
                detach(tab);
            }
            detach(screen);
            root.removeAllViews();
            root.setOrientation(LinearLayout.VERTICAL);
            GradientDrawable bg = new GradientDrawable(GradientDrawable.Orientation.TOP_BOTTOM,
                    new int[]{0xFF141B16, 0xFF0C0E0D});
            root.setBackground(bg);

            LinearLayout bar = new LinearLayout(ctx);
            bar.setGravity(16);
            bar.setPadding((int) (18 * d), (int) (10 * d), (int) (18 * d), (int) (10 * d));

            back.setText("‹  Назад");
            bar.addView(back, new LinearLayout.LayoutParams(-2, (int) (42 * d)));

            LinearLayout titles = new LinearLayout(ctx);
            titles.setOrientation(LinearLayout.VERTICAL);
            TextView title = text(ctx, "Моды", 22, ON_SURFACE, true);
            titles.addView(title);
            count.setVisibility(View.GONE);
            LinearLayout.LayoutParams tl = new LinearLayout.LayoutParams(-2, -2);
            tl.leftMargin = (int) (16 * d);
            bar.addView(titles, tl);

            View spring = new View(ctx);
            bar.addView(spring, new LinearLayout.LayoutParams(0, 1, 1.0f));

            LinearLayout segment = new LinearLayout(ctx);
            segment.setGravity(16);
            segment.setPadding((int) (4 * d), (int) (4 * d), (int) (4 * d), (int) (4 * d));
            segment.setBackground(skin(SURFACE, OUTLINE, 100, d));
            for (TextView tab : tabs) {
                segment.addView(tab, new LinearLayout.LayoutParams(-2, (int) (40 * d)));
            }
            bar.addView(segment, new LinearLayout.LayoutParams(-2, -2));

            View spring2 = new View(ctx);
            bar.addView(spring2, new LinearLayout.LayoutParams(0, 1, 1.0f));

            LinearLayout info = new LinearLayout(ctx);
            info.setOrientation(LinearLayout.VERTICAL);
            info.setGravity(8388613);
            state.setTextSize(13);
            state.setLetterSpacing(0);
            note.setTextSize(11.5f);
            note.setTextColor(ON_VAR);
            info.addView(state);
            info.addView(note);
            bar.addView(info, new LinearLayout.LayoutParams(-2, -2));

            root.addView(bar, new LinearLayout.LayoutParams(-1, -2));
            View line = new View(ctx);
            line.setBackgroundColor(OUTLINE);
            root.addView(line, new LinearLayout.LayoutParams(-1, Math.max(1, (int) d)));
            root.addView(screen, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        } catch (Throwable e) {
            android.util.Log.w("ModShop", "оболочка не применена", e);
        }
    }

    /** Вид вкладки сверху; вызывается вместо ModsPage.styleNav(). */
    static void tab(TextView tab, boolean on) {
        float d = tab.getResources().getDisplayMetrics().density;
        String s = tab.getText().toString();
        if (!s.isEmpty()) {
            tab.setText(s.substring(0, 1).toUpperCase(Locale.ROOT) + s.substring(1).toLowerCase(Locale.ROOT));
        }
        tab.setAllCaps(false);
        tab.setLetterSpacing(0);
        tab.setTextSize(14);
        tab.setGravity(17);
        tab.setPadding((int) (18 * d), 0, (int) (18 * d), 0);
        tab.setCompoundDrawables(null, null, null, null);
        tab.setTypeface(android.graphics.Typeface.create("sans-serif-medium", 0));
        tab.setTextColor(on ? ON_PRIMARY : ON_VAR);
        tab.setBackground(on ? shape(PRIMARY, 0, 100, d) : null);
        ViewGroup.LayoutParams lp = tab.getLayoutParams();
        if (lp != null) {
            lp.width = ViewGroup.LayoutParams.WRAP_CONTENT;
            lp.height = (int) (40 * d);
            if (lp instanceof ViewGroup.MarginLayoutParams) {
                ((ViewGroup.MarginLayoutParams) lp).setMargins(0, 0, 0, 0);
            }
        }
    }

    // ------------------------------------------------------------ мелочи

    private static String keyOf(ModDownload.Mod mod) {
        if (!mod.external) {
            return OURS;
        }
        return mod.category == null || mod.category.isEmpty() ? "Разное" : mod.category;
    }

    private static boolean matches(ModDownload.Mod mod, String query) {
        String hay = (mod.title + " " + mod.authors + " " + mod.category + " " + mod.tagline + " "
                + String.join(" ", mod.tags)).toLowerCase(Locale.getDefault());
        for (String part : query.toLowerCase(Locale.getDefault()).split("\\s+")) {
            if (!part.isEmpty() && !hay.contains(part)) {
                return false;
            }
        }
        return true;
    }

    /** «УСТАНОВЛЕН» -> «Установлен». */
    private static String stateOf(Object page, ModDownload.Mod mod) {
        try {
            String s = (String) call(page, "stateLabel", new Class<?>[]{ModDownload.Mod.class}, mod);
            if (s == null || s.isEmpty()) {
                return "";
            }
            return s.substring(0, 1) + s.substring(1).toLowerCase(Locale.getDefault());
        } catch (Throwable e) {
            return "";
        }
    }

    private static boolean isInstalled(Object page, ModDownload.Mod mod) {
        return "Установлен".equals(stateOf(page, mod));
    }

    private static Object call(Object page, String name, Class<?>[] types, Object... args) throws Exception {
        Method m = page.getClass().getDeclaredMethod(name, types);
        m.setAccessible(true);
        return m.invoke(page, args);
    }

    private static TextView text(Context ctx, String s, float sp, int color, boolean medium) {
        TextView t = new TextView(ctx);
        t.setText(s);
        t.setTextSize(sp);
        t.setTextColor(color);
        t.setTypeface(android.graphics.Typeface.create(medium ? "sans-serif-medium" : "sans-serif", 0));
        t.setIncludeFontPadding(false);
        return t;
    }

    private static View note(Context ctx, String s, float d) {
        TextView t = text(ctx, s, 14, ON_VAR, false);
        t.setPadding((int) (16 * d), (int) (14 * d), (int) (16 * d), (int) (14 * d));
        t.setBackground(skin(SURFACE, OUTLINE, 14, d));
        return t;
    }

    private static GradientDrawable shape(int fill, int stroke, float radius, float d) {
        GradientDrawable g = new GradientDrawable();
        g.setColor(fill);
        g.setCornerRadius(radius * d);
        if (stroke != 0) {
            g.setStroke(Math.max(1, (int) d), stroke);
        }
        return g;
    }

    /** Карточка с зерном и бликом поверх обычной заливки. */
    private static Drawable skin(int fill, int stroke, float radius, float d) {
        return ru.stalker.hub.HubSkin.textured(shape(fill, stroke, radius, d), radius * d);
    }

    private static LinearLayout.LayoutParams lp(int w, int h, int top, float d) {
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(w, h);
        lp.topMargin = (int) (top * d);
        return lp;
    }
}
