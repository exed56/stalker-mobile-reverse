package ru.stalker.cop;

import android.app.AlertDialog;
import android.app.Dialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.SharedPreferences;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.os.Handler;
import android.os.Looper;
import android.text.TextUtils;
import android.view.GestureDetector;
import android.view.MotionEvent;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.HorizontalScrollView;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import java.io.File;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import ru.stalker.cop.DownloadService;
import ru.stalker.cop.ModApi;
import ru.stalker.cop.ModDownload;
import ru.stalker.cop.SettingsWidgets;

/* loaded from: classes.dex */
final class ModsPage {
    private static final int FREE = -7353510;
    private static final String PREF_PARTS = "mod_parts_";
    private static final Locale RU = new Locale("ru");
    private static final int STAR = -871110;
    private static final int STAR_OFF = -12962263;
    private final TextView backBtn;
    private final Context ctx;
    private ModDownload.Mod current;
    private String error;
    private final Host host;
    private boolean installedOnly;
    private boolean loading;
    private List<ModDownload.Mod> mods;
    private final TextView navInstalled;
    private final TextView navShop;
    private final SharedPreferences prefs;
    private boolean rating;
    private final View root;
    private final FrameLayout screen;
    private int shot;
    private boolean shown;
    private boolean wasRunning;
    private final ExecutorService io = Executors.newSingleThreadExecutor();
    private final Handler ui = new Handler(Looper.getMainLooper());
    private Map<String, ModApi.Stat> stats = new HashMap();
    private final List<Runnable> refreshers = new ArrayList();
    private final Runnable tick = new Runnable() { // from class: ru.stalker.cop.ModsPage.1
        @Override // java.lang.Runnable
        public void run() {
            if (ModsPage.this.shown) {
                boolean z = DownloadService.state.running && DownloadService.state.mod != null;
                if (z || ModsPage.this.wasRunning) {
                    Iterator it = ModsPage.this.refreshers.iterator();
                    while (it.hasNext()) {
                        ((Runnable) it.next()).run();
                    }
                }
                if (ModsPage.this.wasRunning && !z) {
                    if (DownloadService.state.finished) {
                        ModsPage.this.host.modeChanged();
                    }
                    ModsPage.this.render();
                    ModsPage.this.loadStats();
                }
                ModsPage.this.wasRunning = z;
                ModsPage.this.ui.postDelayed(this, z ? 500L : 1500L);
            }
        }
    };

    interface Host {
        void back();

        File downloadDir();

        File gameDir();

        void modeChanged();

        void openUrl(String str);

        void pickZip();

        SharedPreferences prefs();

        File shopDir();

        TextView slat(String str, boolean z, float f);

        void startModDownload(String str, String str2);

        void stopDownload();

        void toast(String str);
    }

    ModsPage(Context context, final Host host) {
        this.ctx = context;
        this.host = host;
        this.prefs = host.prefs();
        LinearLayout linearLayout = new LinearLayout(context);
        linearLayout.setOrientation(0);
        View view = new View(context);
        view.setBackground(new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT, new int[]{723720, -1073018104, -267711736}));
        linearLayout.addView(view, new LinearLayout.LayoutParams(px(26.0f), -1));
        LinearLayout linearLayout2 = new LinearLayout(context);
        linearLayout2.setOrientation(0);
        linearLayout2.setBackground(new GradientDrawable(GradientDrawable.Orientation.TOP_BOTTOM, new int[]{-703788023, -435681274}));
        linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(0, -1, 1.0f));
        LinearLayout linearLayout3 = new LinearLayout(context);
        linearLayout3.setOrientation(1);
        linearLayout3.setPadding(0, px(10.0f), 0, px(10.0f));
        linearLayout3.setBackground(new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT, new int[]{-16185081, -15856374}));
        LinearLayout linearLayout4 = new LinearLayout(context);
        linearLayout4.setOrientation(0);
        linearLayout4.setGravity(16);
        linearLayout4.setPadding(px(14.0f), 0, px(10.0f), 0);
        ImageView imageView = new ImageView(context);
        imageView.setImageResource(ru.stalker.soc.R.drawable.cop__emblem);
        linearLayout4.addView(imageView, new LinearLayout.LayoutParams(px(30.0f), px(30.0f)));
        LinearLayout linearLayout5 = new LinearLayout(context);
        linearLayout5.setOrientation(1);
        TextView text = text("МОДЫ", 16.0f, -1252408, true);
        text.setLetterSpacing(0.16f);
        linearLayout5.addView(text);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        layoutParams.leftMargin = px(8.0f);
        linearLayout4.addView(linearLayout5, layoutParams);
        linearLayout3.addView(linearLayout4, new LinearLayout.LayoutParams(-1, px(42.0f)));
        View view2 = new View(context);
        view2.setBackground(new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT, new int[]{14694704, -1428145872, 14694704}));
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, px(1.0f));
        layoutParams2.setMargins(px(12.0f), px(4.0f), px(12.0f), px(8.0f));
        linearLayout3.addView(view2, layoutParams2);
        TextView navItem = navItem("Витрина");
        this.navShop = navItem;
        navItem.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.ModsPage$$ExternalSyntheticLambda22
            @Override // android.view.View.OnClickListener
            public final void onClick(View view3) {
                ModsPage.this.m2603lambda$new$0$rustalkercopModsPage(view3);
            }
        });
        linearLayout3.addView(navItem, new LinearLayout.LayoutParams(-1, px(38.0f)));
        TextView navItem2 = navItem("Установленные");
        this.navInstalled = navItem2;
        navItem2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.ModsPage$$ExternalSyntheticLambda23
            @Override // android.view.View.OnClickListener
            public final void onClick(View view3) {
                ModsPage.this.m2604lambda$new$1$rustalkercopModsPage(view3);
            }
        });
        linearLayout3.addView(navItem2, new LinearLayout.LayoutParams(-1, px(38.0f)));
        TextView text2 = text("В карточке мода — загрузка или инструкция по установке. С модом — свои сохранения и настройки: обычная игра не меняется, переключиться можно в любой момент.", 11.0f, -6646140, false);
        text2.setLineSpacing(0.0f, 1.12f);
        text2.setGravity(80);
        LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-1, 0, 1.0f);
        layoutParams3.setMargins(px(14.0f), px(8.0f), px(12.0f), px(4.0f));
        linearLayout3.addView(text2, layoutParams3);
        TextView slat = host.slat("Назад", false, 40.0f);
        this.backBtn = slat;
        slat.setTextSize(15.0f);
        slat.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.ModsPage$$ExternalSyntheticLambda24
            @Override // android.view.View.OnClickListener
            public final void onClick(View view3) {
                ModsPage.this.m2605lambda$new$2$rustalkercopModsPage(host, view3);
            }
        });
        LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams4.setMargins(px(12.0f), px(6.0f), px(12.0f), 0);
        linearLayout3.addView(slat, layoutParams4);
        linearLayout2.addView(linearLayout3, new LinearLayout.LayoutParams(px(150.0f), -1));
        View view3 = new View(context);
        view3.setBackgroundColor(-14409190);
        linearLayout2.addView(view3, new LinearLayout.LayoutParams(px(1.0f), -1));
        FrameLayout frameLayout = new FrameLayout(context);
        this.screen = frameLayout;
        linearLayout2.addView(frameLayout, new LinearLayout.LayoutParams(0, -1, 1.0f));
        this.root = linearLayout;
        markNav();
    }

    /* renamed from: lambda$new$0$ru-stalker-cop-ModsPage, reason: not valid java name */
    /* synthetic */ void m2603lambda$new$0$rustalkercopModsPage(View view) {
        openCatalog(false);
    }

    /* renamed from: lambda$new$1$ru-stalker-cop-ModsPage, reason: not valid java name */
    /* synthetic */ void m2604lambda$new$1$rustalkercopModsPage(View view) {
        openCatalog(true);
    }

    /* renamed from: lambda$new$2$ru-stalker-cop-ModsPage, reason: not valid java name */
    /* synthetic */ void m2605lambda$new$2$rustalkercopModsPage(Host host, View view) {
        if (back()) {
            return;
        }
        host.back();
    }

    View view() {
        return this.root;
    }

    void onShow() {
        this.shown = true;
        if (this.mods != null || this.loading) {
            render();
            loadStats();
        } else {
            load();
        }
        this.ui.removeCallbacks(this.tick);
        this.ui.post(this.tick);
    }

    void onHide() {
        this.shown = false;
        this.ui.removeCallbacks(this.tick);
    }

    boolean back() {
        if (this.current == null) {
            return false;
        }
        this.current = null;
        render();
        return true;
    }

    private void openCatalog(boolean z) {
        this.installedOnly = z;
        this.current = null;
        render();
    }

    private void openMod(ModDownload.Mod mod) {
        this.current = mod;
        this.shot = 0;
        render();
    }

    private void load() {
        this.loading = true;
        this.error = null;
        render();
        final File gameDirOrDefault = gameDirOrDefault();
        this.io.execute(new Runnable() { // from class: ru.stalker.cop.ModsPage$$ExternalSyntheticLambda34
            @Override // java.lang.Runnable
            public final void run() {
                ModsPage.this.m2591lambda$load$4$rustalkercopModsPage(gameDirOrDefault);
            }
        });
    }

    /* renamed from: lambda$load$4$ru-stalker-cop-ModsPage, reason: not valid java name */
    /* synthetic */ void m2591lambda$load$4$rustalkercopModsPage(File file) {
        final String str;
        final List<ModDownload.Mod> list = null;
        try {
            list = ModDownload.fetch(this.ctx, file);
            str = null;
        } catch (Exception e) {
            str = "Не удалось получить список модов: " + (e.getMessage() == null ? e.toString() : e.getMessage()) + ". Проверьте интернет.";
        }
        this.ui.post(new Runnable() { // from class: ru.stalker.cop.ModsPage$$ExternalSyntheticLambda38
            @Override // java.lang.Runnable
            public final void run() {
                ModsPage.this.m2590lambda$load$3$rustalkercopModsPage(list, str);
            }
        });
    }

    /* renamed from: lambda$load$3$ru-stalker-cop-ModsPage, reason: not valid java name */
    /* synthetic */ void m2590lambda$load$3$rustalkercopModsPage(List list, String str) {
        this.loading = false;
        this.mods = list;
        this.error = str;
        if (this.current != null && list != null) {
            Iterator it = list.iterator();
            ModDownload.Mod mod = null;
            while (it.hasNext()) {
                ModDownload.Mod mod2 = (ModDownload.Mod) it.next();
                if (mod2.id.equals(this.current.id)) {
                    mod = mod2;
                }
            }
            this.current = mod;
        }
        render();
        loadStats();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void loadStats() {
        final List<ModDownload.Mod> list = this.mods;
        if (list == null || list.isEmpty()) {
            return;
        }
        final File shopDir = this.host.shopDir();
        final File gameDir = this.host.gameDir();
        this.io.execute(new Runnable() { // from class: ru.stalker.cop.ModsPage$$ExternalSyntheticLambda35
            @Override // java.lang.Runnable
            public final void run() {
                ModsPage.this.m2593lambda$loadStats$6$rustalkercopModsPage(shopDir, list, gameDir);
            }
        });
    }

    /* renamed from: lambda$loadStats$6$ru-stalker-cop-ModsPage, reason: not valid java name */
    /* synthetic */ void m2593lambda$loadStats$6$rustalkercopModsPage(File file, List list, File file2) {
        try {
            final Map<String, ModApi.Stat> stats = ModApi.stats(this.ctx, file);
            Iterator it = list.iterator();
            while (it.hasNext()) {
                ModDownload.Mod mod = (ModDownload.Mod) it.next();
                ModApi.Stat stat = stats.get(mod.id);
                ModDownload.Installed installed = file2 == null ? null : ModDownload.installed(file2, mod.dir);
                if (stat != null && !stat.installed && installed != null) {
                    try {
                        ModApi.Stat installed2 = ModApi.installed(this.ctx, file, mod.id, installed.version == null ? "" : installed.version);
                        if (installed2 != null) {
                            stats.put(mod.id, installed2);
                        }
                    } catch (Exception unused) {
                    }
                }
            }
            this.ui.post(new Runnable() { // from class: ru.stalker.cop.ModsPage$$ExternalSyntheticLambda29
                @Override // java.lang.Runnable
                public final void run() {
                    ModsPage.this.m2592lambda$loadStats$5$rustalkercopModsPage(stats);
                }
            });
        } catch (Exception unused2) {
        }
    }

    /* renamed from: lambda$loadStats$5$ru-stalker-cop-ModsPage, reason: not valid java name */
    /* synthetic */ void m2592lambda$loadStats$5$rustalkercopModsPage(Map map) {
        this.stats = map;
        if (this.shown) {
            render();
        }
    }

    private File gameDirOrDefault() {
        File gameDir = this.host.gameDir();
        return gameDir != null ? gameDir : this.host.downloadDir();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void render() {
        String str;
        ModDownload.Mod mod = this.current;
        if (mod != null) {
            str = "mod:" + mod.id;
        } else {
            str = this.installedOnly ? "installed" : "shop";
        }
        final int i = 0;
        View childAt = this.screen.getChildCount() > 0 ? this.screen.getChildAt(0) : null;
        if ((childAt instanceof ScrollView) && str.equals(childAt.getTag())) {
            i = childAt.getScrollY();
        }
        this.refreshers.clear();
        this.screen.removeAllViews();
        markNav();
        ModDownload.Mod mod2 = this.current;
        final View detail = mod2 != null ? detail(mod2) : catalog();
        detail.setTag(str);
        this.screen.addView(detail);
        if (i > 0) {
            detail.post(new Runnable() { // from class: ru.stalker.cop.ModsPage$$ExternalSyntheticLambda21
                @Override // java.lang.Runnable
                public final void run() {
                    detail.scrollTo(0, i);
                }
            });
        }
    }

    private void markNav() {
        boolean z = false;
        styleNav(this.navShop, (this.current == null && this.installedOnly) ? false : true);
        TextView textView = this.navInstalled;
        if (this.current == null && this.installedOnly) {
            z = true;
        }
        styleNav(textView, z);
    }

    private View catalog() {
        ScrollView scrollView = new ScrollView(this.ctx);
        scrollView.setFillViewport(true);
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(px(16.0f), px(10.0f), px(18.0f), px(16.0f));
        scrollView.addView(linearLayout);
        TextView text = text(this.installedOnly ? "Установленные моды" : "Моды для «Зова Припяти»", 21.0f, -1252408, true);
        text.setLetterSpacing(0.04f);
        linearLayout.addView(text);
        TextView text2 = text("", 12.0f, -6646140, false);
        linearLayout.addView(text2, mlp(2));
        LinearLayout linearLayout2 = null;
        if (this.host.gameDir() == null) {
            text2.setText("Сначала укажите папку игры");
            linearLayout.addView(message("Моды ставятся рядом с файлами игры. Укажите папку «Зова Припяти» в настройках или скачайте игру — и возвращайтесь сюда.", null), mlp(10));
            return scrollView;
        }
        TextView slat = this.host.slat("Добавить мод из ZIP", false, 42.0f);
        slat.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.ModsPage$$ExternalSyntheticLambda9
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ModsPage.this.m2572lambda$catalog$8$rustalkercopModsPage(view);
            }
        });
        linearLayout.addView(slat, mlp(10));
        if (this.loading) {
            text2.setText("Загружаю витрину…");
            linearLayout.addView(message("Получаю список модов с сайта…", null), mlp(10));
            return scrollView;
        }
        if (this.error != null || this.mods == null) {
            text2.setText("Нет связи с сайтом");
            String str = this.error;
            if (str == null) {
                str = "Список модов пуст.";
            }
            linearLayout.addView(message(str, "Повторить"), mlp(10));
            return scrollView;
        }
        String str2 = ModDownload.fallbackNote;
        if (str2 != null && !this.installedOnly) {
            linearLayout.addView(message(str2, "Повторить"), mlp(10));
        }
        ArrayList arrayList = new ArrayList();
        for (ModDownload.Mod mod : this.mods) {
            if (!this.installedOnly || ModDownload.installed(this.host.gameDir(), mod.dir) != null) {
                arrayList.add(mod);
            }
        }
        int size = this.mods.size();
        text2.setText(size + " " + ShopPage.plural(size, "мод", "мода", "модов") + " · загрузка и установка");
        if (arrayList.isEmpty()) {
            boolean z = this.installedOnly;
            linearLayout.addView(message(z ? "Пока ничего не установлено. Загляните на витрину." : "На сайте пока нет модов для «Зова Припяти».", z ? null : "Обновить список"), mlp(10));
            if (this.installedOnly) {
                linearLayout.addView(ownModsNote(), mlp(16));
            }
            return scrollView;
        }
        if (!this.installedOnly) {
            linearLayout.addView(hero((ModDownload.Mod) arrayList.get(0)), mlp(10));
        }
        linearLayout.addView(section(this.installedOnly ? "НА ЭТОМ ТЕЛЕФОНЕ" : "ВСЕ МОДЫ"), mlp(this.installedOnly ? 12 : 16));
        ArrayList<View> arrayList2 = new ArrayList();
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            arrayList2.add(card((ModDownload.Mod) it.next()));
        }
        if (!this.installedOnly) {
            arrayList2.add(soonCard());
        }
        int i = 0;
        for (View view : arrayList2) {
            if (i == 0) {
                linearLayout2 = new LinearLayout(this.ctx);
                linearLayout2.setOrientation(0);
                linearLayout.addView(linearLayout2, mlp(8));
            }
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, -1, 1.0f);
            if (i > 0) {
                layoutParams.leftMargin = px(10.0f);
            }
            linearLayout2.addView(view, layoutParams);
            i = (i + 1) % 3;
        }
        while (i != 0 && i < 3) {
            linearLayout2.addView(new View(this.ctx), withLeft(new LinearLayout.LayoutParams(0, -1, 1.0f), 10));
            i++;
        }
        linearLayout.addView(ownModsNote(), mlp(16));
        return scrollView;
    }

    /* renamed from: lambda$catalog$8$ru-stalker-cop-ModsPage, reason: not valid java name */
    /* synthetic */ void m2572lambda$catalog$8$rustalkercopModsPage(View view) {
        this.host.pickZip();
    }

    private TextView ownModsNote() {
        TextView text = text("Свои моды можно класть вручную в папку openxray/gamedata внутри папки игры: обновление приложения их больше не стирает. Сохранять папку перед обновлением и заливать её обратно не нужно — так вернутся старые файлы движка.", 12.0f, -6646140, false);
        text.setLineSpacing(0.0f, 1.15f);
        return text;
    }

    private View hero(final ModDownload.Mod mod) {
        Aspect aspect = new Aspect(this.ctx, 0.4f);
        rounded(aspect, 10.0f, -15395825);
        aspect.addView(cover(mod, 1400), new FrameLayout.LayoutParams(-1, -1));
        View view = new View(this.ctx);
        view.setBackground(new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT, new int[]{-234354682, -1073215482, 268961798}));
        aspect.addView(view, new FrameLayout.LayoutParams(-1, -1));
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        linearLayout.setGravity(16);
        linearLayout.setPadding(px(18.0f), px(12.0f), px(12.0f), px(12.0f));
        TextView text = text("coc".equals(mod.id) ? "ГЛАВНОЕ НА ВИТРИНЕ · СВОБОДНАЯ ИГРА" : "ГЛАВНОЕ НА ВИТРИНЕ · ОРУЖЕЙНЫЙ МОД", 10.5f, -892840, true);
        text.setLetterSpacing(0.14f);
        linearLayout.addView(text);
        TextView text2 = text(mod.title.toUpperCase(RU), 28.0f, -1252408, true);
        text2.setLetterSpacing(0.1f);
        linearLayout.addView(text2, mlp(2));
        TextView text3 = text(mod.tagline.isEmpty() ? mod.about : mod.tagline, 13.0f, -1514280, false);
        text3.setMaxLines(2);
        text3.setEllipsize(TextUtils.TruncateAt.END);
        text3.setLineSpacing(0.0f, 1.1f);
        linearLayout.addView(text3, mlp(5));
        linearLayout.addView(statsLine(mod, 13.0f), mlp(8));
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(0);
        TextView slat = this.host.slat("Подробнее", true, 40.0f);
        slat.setTextSize(14.0f);
        slat.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.ModsPage$$ExternalSyntheticLambda39
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                ModsPage.this.m2582lambda$hero$9$rustalkercopModsPage(mod, view2);
            }
        });
        linearLayout2.addView(slat, new LinearLayout.LayoutParams(px(160.0f), -2));
        if (!stateLabel(mod).isEmpty()) {
            TextView chip = chip(stateLabel(mod), stateColor(mod));
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
            layoutParams.leftMargin = px(12.0f);
            layoutParams.gravity = 16;
            linearLayout2.addView(chip, layoutParams);
        }
        linearLayout.addView(linearLayout2, mlp(10));
        FrameLayout.LayoutParams layoutParams2 = new FrameLayout.LayoutParams(-1, -1);
        layoutParams2.rightMargin = px(220.0f);
        aspect.addView(linearLayout, layoutParams2);
        aspect.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.ModsPage$$ExternalSyntheticLambda40
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                ModsPage.this.m2581lambda$hero$10$rustalkercopModsPage(mod, view2);
            }
        });
        return aspect;
    }

    /* renamed from: lambda$hero$9$ru-stalker-cop-ModsPage, reason: not valid java name */
    /* synthetic */ void m2582lambda$hero$9$rustalkercopModsPage(ModDownload.Mod mod, View view) {
        openMod(mod);
    }

    /* renamed from: lambda$hero$10$ru-stalker-cop-ModsPage, reason: not valid java name */
    /* synthetic */ void m2581lambda$hero$10$rustalkercopModsPage(ModDownload.Mod mod, View view) {
        openMod(mod);
    }

    private View card(final ModDownload.Mod mod) {
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        linearLayout.setBackground(new SettingsWidgets.TileBg(this.ctx));
        linearLayout.setPadding(px(6.0f), px(6.0f), px(6.0f), px(9.0f));
        Aspect aspect = new Aspect(this.ctx, 0.5625f);
        rounded(aspect, 6.0f, -15395825);
        aspect.addView(cover(mod, 600), new FrameLayout.LayoutParams(-1, -1));
        if (!stateLabel(mod).isEmpty()) {
            TextView chip = chip(stateLabel(mod), stateColor(mod));
            FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-2, -2, 8388661);
            layoutParams.setMargins(0, px(6.0f), px(6.0f), 0);
            aspect.addView(chip, layoutParams);
        }
        linearLayout.addView(aspect);
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(1);
        linearLayout2.setPadding(px(6.0f), 0, px(6.0f), 0);
        TextView text = text(mod.title, 16.0f, -1252408, true);
        text.setMaxLines(1);
        linearLayout2.addView(text, mlp(7));
        TextView text2 = text(mod.tagline.isEmpty() ? mod.about : mod.tagline, 11.5f, -6646140, false);
        text2.setMaxLines(2);
        text2.setEllipsize(TextUtils.TruncateAt.END);
        linearLayout2.addView(text2, mlp(3));
        linearLayout2.addView(statsLine(mod, 11.5f), mlp(7));
        linearLayout.addView(linearLayout2);
        linearLayout.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.ModsPage$$ExternalSyntheticLambda14
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ModsPage.this.m2571lambda$card$11$rustalkercopModsPage(mod, view);
            }
        });
        return linearLayout;
    }

    /* renamed from: lambda$card$11$ru-stalker-cop-ModsPage, reason: not valid java name */
    /* synthetic */ void m2571lambda$card$11$rustalkercopModsPage(ModDownload.Mod mod, View view) {
        openMod(mod);
    }

    private View soonCard() {
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        linearLayout.setGravity(17);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setCornerRadius(px(8.0f));
        gradientDrawable.setColor(350239024);
        gradientDrawable.setStroke(px(1.0f), 1088436528, px(6.0f), px(5.0f));
        linearLayout.setBackground(gradientDrawable);
        linearLayout.setPadding(px(14.0f), px(14.0f), px(14.0f), px(14.0f));
        ImageView imageView = new ImageView(this.ctx);
        imageView.setImageResource(ru.stalker.soc.R.drawable.cop__emblem);
        imageView.setAlpha(0.55f);
        linearLayout.addView(imageView, new LinearLayout.LayoutParams(px(40.0f), px(40.0f)));
        TextView text = text("Скоро новые моды", 15.0f, -1252408, true);
        text.setGravity(17);
        linearLayout.addView(text, mlp(8));
        TextView text2 = text("Они появятся здесь — с установкой в одно касание", 11.5f, -6646140, false);
        text2.setGravity(17);
        linearLayout.addView(text2, mlp(3));
        return linearLayout;
    }

    private View detail(final ModDownload.Mod mod) {
        boolean z;
        File gameDir = this.host.gameDir();
        ScrollView scrollView = new ScrollView(this.ctx);
        scrollView.setFillViewport(true);
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(px(16.0f), px(8.0f), px(18.0f), px(18.0f));
        scrollView.addView(linearLayout);
        TextView text = text("‹  Витрина  /  " + mod.title, 12.0f, -6646140, true);
        text.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.ModsPage$$ExternalSyntheticLambda12
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ModsPage.this.m2573lambda$detail$12$rustalkercopModsPage(view);
            }
        });
        text.setPadding(0, px(2.0f), 0, px(4.0f));
        linearLayout.addView(text);
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setGravity(16);
        TextView text2 = text(mod.title.toUpperCase(RU), 24.0f, -1252408, true);
        text2.setLetterSpacing(0.1f);
        linearLayout2.addView(text2);
        linearLayout2.addView(chip("ВЕРСИЯ " + mod.version, -2082512), withLeft(wrap(), 10));
        linearLayout.addView(linearLayout2);
        LinearLayout linearLayout3 = new LinearLayout(this.ctx);
        linearLayout3.setOrientation(0);
        linearLayout.addView(linearLayout3, mlp(8));
        linearLayout3.addView(gallery(mod), new LinearLayout.LayoutParams(0, -2, 1.6f));
        LinearLayout linearLayout4 = new LinearLayout(this.ctx);
        linearLayout4.setOrientation(1);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, -2, 1.0f);
        layoutParams.leftMargin = px(12.0f);
        linearLayout3.addView(linearLayout4, layoutParams);
        Aspect aspect = new Aspect(this.ctx, 0.47f);
        rounded(aspect, 6.0f, -15395825);
        aspect.addView(cover(mod, 700), new FrameLayout.LayoutParams(-1, -1));
        linearLayout4.addView(aspect);
        TextView text3 = text(mod.about, 12.0f, -1514280, false);
        text3.setLineSpacing(0.0f, 1.12f);
        linearLayout4.addView(text3, mlp(7));
        ModApi.Stat stat = this.stats.get(mod.id);
        linearLayout4.addView(fact("ОЦЕНКИ", reviewWord(stat), reviewColor(stat)), mlp(8));
        linearLayout4.addView(fact("СКАЧИВАНИЙ", stat == null ? "—" : count(stat.downloads), -1514280), mlp(3));
        linearLayout4.addView(fact("РАЗМЕР", mod.size > 0 ? mb(mod.size) : "—", -1514280), mlp(3));
        if (!mod.authors.isEmpty()) {
            linearLayout4.addView(fact("АВТОРЫ", mod.authors, -1514280), mlp(3));
        }
        if (!mod.tags.isEmpty()) {
            linearLayout4.addView(tags(mod.tags), mlp(8));
        }
        linearLayout.addView(installBox(mod, gameDir), mlp(12));
        LinearLayout linearLayout5 = new LinearLayout(this.ctx);
        linearLayout5.setOrientation(0);
        linearLayout.addView(linearLayout5, mlp(14));
        LinearLayout linearLayout6 = new LinearLayout(this.ctx);
        linearLayout6.setOrientation(1);
        linearLayout5.addView(linearLayout6, new LinearLayout.LayoutParams(0, -2, 1.6f));
        LinearLayout linearLayout7 = new LinearLayout(this.ctx);
        linearLayout7.setOrientation(1);
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(0, -2, 1.0f);
        layoutParams2.leftMargin = px(12.0f);
        linearLayout5.addView(linearLayout7, layoutParams2);
        if (!mod.description.isEmpty()) {
            linearLayout6.addView(section("ОБ ЭТОМ МОДЕ"));
            Iterator<String> it = mod.description.iterator();
            while (it.hasNext()) {
                TextView text4 = text(it.next(), 13.0f, -1514280, false);
                text4.setLineSpacing(0.0f, 1.18f);
                linearLayout6.addView(text4, mlp(7));
            }
        }
        if (!mod.features.isEmpty()) {
            linearLayout6.addView(section("ОСОБЕННОСТИ"), mlp(16));
            LinearLayout linearLayout8 = null;
            int i = 0;
            for (String[] strArr : mod.features) {
                if (i == 0) {
                    LinearLayout linearLayout9 = new LinearLayout(this.ctx);
                    linearLayout9.setOrientation(0);
                    linearLayout6.addView(linearLayout9, mlp(7));
                    linearLayout8 = linearLayout9;
                }
                LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(0, -1, 1.0f);
                if (i == 1) {
                    layoutParams3.leftMargin = px(8.0f);
                }
                linearLayout8.addView(feature(strArr[0], strArr[1]), layoutParams3);
                i = (i + 1) % 2;
            }
            if (i == 1) {
                linearLayout8.addView(new View(this.ctx), withLeft(new LinearLayout.LayoutParams(0, -1, 1.0f), 8));
            }
        }
        View partsList = partsList(mod, gameDir);
        if (partsList != null) {
            linearLayout6.addView(section("ДОПОЛНЕНИЯ"), mlp(16));
            linearLayout6.addView(text("Ставятся вместе с модом; выбор можно поменять и нажать «Применить».", 11.5f, -6646140, false), mlp(3));
            linearLayout6.addView(partsList, mlp(6));
        }
        linearLayout7.addView(reviewsBox(mod));
        linearLayout7.addView(myRatingBox(mod, gameDir), mlp(10));
        if (!mod.requirements.isEmpty()) {
            LinearLayout box = box("ТРЕБОВАНИЯ");
            Iterator<String> it2 = mod.requirements.iterator();
            while (it2.hasNext()) {
                box.addView(bullet(it2.next()), mlp(5));
            }
            linearLayout7.addView(box, mlp(10));
        }
        LinearLayout box2 = box("АВТОРЫ");
        if (mod.authors.isEmpty()) {
            z = false;
        } else {
            z = false;
            box2.addView(text(mod.authors, 12.0f, -1514280, false), mlp(5));
        }
        if (!mod.port.isEmpty()) {
            box2.addView(text(mod.port, 11.5f, -6646140, z), mlp(4));
        }
        if (!mod.sourceUrl.isEmpty()) {
            TextView text5 = text(mod.sourceTitle + "  ›", 12.0f, -892840, true);
            text5.setPadding(0, px(6.0f), 0, px(2.0f));
            text5.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.ModsPage$$ExternalSyntheticLambda13
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    ModsPage.this.m2574lambda$detail$13$rustalkercopModsPage(mod, view);
                }
            });
            box2.addView(text5, mlp(2));
        }
        linearLayout7.addView(box2, mlp(10));
        return scrollView;
    }

    /* renamed from: lambda$detail$12$ru-stalker-cop-ModsPage, reason: not valid java name */
    /* synthetic */ void m2573lambda$detail$12$rustalkercopModsPage(View view) {
        back();
    }

    /* renamed from: lambda$detail$13$ru-stalker-cop-ModsPage, reason: not valid java name */
    /* synthetic */ void m2574lambda$detail$13$rustalkercopModsPage(ModDownload.Mod mod, View view) {
        this.host.openUrl(mod.sourceUrl);
    }

    private View gallery(ModDownload.Mod mod) {
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        final ArrayList arrayList = new ArrayList(mod.gallery);
        if (arrayList.isEmpty() && mod.cover != null) {
            ModDownload.Shot shot = new ModDownload.Shot();
            shot.url = mod.cover;
            shot.caption = mod.title;
            arrayList.add(shot);
        }
        Aspect aspect = new Aspect(this.ctx, 0.5625f);
        rounded(aspect, 8.0f, -15395825);
        final ImageView imageView = new ImageView(this.ctx);
        imageView.setScaleType(ImageView.ScaleType.CENTER_CROP);
        aspect.addView(imageView, new FrameLayout.LayoutParams(-1, -1));
        View view = new View(this.ctx);
        view.setBackground(new GradientDrawable(GradientDrawable.Orientation.BOTTOM_TOP, new int[]{-536344570, 526342}));
        aspect.addView(view, new FrameLayout.LayoutParams(-1, px(54.0f), 80));
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setGravity(16);
        linearLayout2.setPadding(px(12.0f), 0, px(12.0f), px(9.0f));
        final TextView text = text("", 12.5f, -1252408, true);
        text.setMaxLines(1);
        text.setEllipsize(TextUtils.TruncateAt.END);
        linearLayout2.addView(text, new LinearLayout.LayoutParams(0, -2, 1.0f));
        final TextView chip = chip("ИЛЛЮСТРАЦИЯ", -6646140);
        chip.setVisibility(8);
        linearLayout2.addView(chip, withLeft(wrap(), 8));
        final TextView text2 = text("", 11.0f, -6646140, true);
        linearLayout2.addView(text2, withLeft(wrap(), 8));
        aspect.addView(linearLayout2, new FrameLayout.LayoutParams(-1, -2, 80));
        final TextView arrow = arrow("‹");
        final TextView arrow2 = arrow("›");
        arrow.setVisibility(8);
        arrow2.setVisibility(8);
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(px(30.0f), px(30.0f), 8388627);
        layoutParams.leftMargin = px(8.0f);
        aspect.addView(arrow, layoutParams);
        FrameLayout.LayoutParams layoutParams2 = new FrameLayout.LayoutParams(px(30.0f), px(30.0f), 8388629);
        layoutParams2.rightMargin = px(8.0f);
        aspect.addView(arrow2, layoutParams2);
        linearLayout.addView(aspect);
        HorizontalScrollView horizontalScrollView = new HorizontalScrollView(this.ctx);
        horizontalScrollView.setHorizontalScrollBarEnabled(false);
        final LinearLayout linearLayout3 = new LinearLayout(this.ctx);
        linearLayout3.setOrientation(0);
        horizontalScrollView.addView(linearLayout3);
        linearLayout.addView(horizontalScrollView, mlp(7));
        final Runnable[] runnableArr = {new Runnable() { // from class: ru.stalker.cop.ModsPage$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                ModsPage.this.m2577lambda$gallery$14$rustalkercopModsPage(arrayList, imageView, text, chip, text2, linearLayout3, arrow, arrow2);
            }
        }};
        for (final int i = 0; i < arrayList.size(); i++) {
            Aspect aspect2 = new Aspect(this.ctx, 0.5625f);
            rounded(aspect2, 4.0f, -15395825);
            GradientDrawable gradientDrawable = new GradientDrawable();
            gradientDrawable.setCornerRadius(px(4.0f));
            gradientDrawable.setColor(0);
            aspect2.setForeground(gradientDrawable);
            ImageView imageView2 = new ImageView(this.ctx);
            imageView2.setScaleType(ImageView.ScaleType.CENTER_CROP);
            ModImages.load(this.ctx, ((ModDownload.Shot) arrayList.get(i)).url, imageView2, 240);
            aspect2.addView(imageView2, new FrameLayout.LayoutParams(-1, -1));
            aspect2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.ModsPage$$ExternalSyntheticLambda1
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    ModsPage.this.m2578lambda$gallery$15$rustalkercopModsPage(i, runnableArr, view2);
                }
            });
            LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(px(88.0f), -2);
            if (i > 0) {
                layoutParams3.leftMargin = px(6.0f);
            }
            linearLayout3.addView(aspect2, layoutParams3);
        }
        arrow.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.ModsPage$$ExternalSyntheticLambda2
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                ModsPage.this.m2579lambda$gallery$16$rustalkercopModsPage(runnableArr, view2);
            }
        });
        arrow2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.ModsPage$$ExternalSyntheticLambda3
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                ModsPage.this.m2580lambda$gallery$17$rustalkercopModsPage(runnableArr, view2);
            }
        });
        final GestureDetector gestureDetector = new GestureDetector(this.ctx, new GestureDetector.SimpleOnGestureListener() { // from class: ru.stalker.cop.ModsPage.2
            @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnGestureListener
            public boolean onDown(MotionEvent motionEvent) {
                return true;
            }

            @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnGestureListener
            public boolean onSingleTapUp(MotionEvent motionEvent) {
                ModsPage.this.fullscreen(arrayList);
                return true;
            }

            @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnGestureListener
            public boolean onFling(MotionEvent motionEvent, MotionEvent motionEvent2, float f, float f2) {
                if (Math.abs(f) < Math.abs(f2) || arrayList.size() < 2) {
                    return false;
                }
                ModsPage.this.shot += f < 0.0f ? 1 : -1;
                runnableArr[0].run();
                return true;
            }
        });
        imageView.setOnTouchListener(new View.OnTouchListener() { // from class: ru.stalker.cop.ModsPage$$ExternalSyntheticLambda4
            @Override // android.view.View.OnTouchListener
            public final boolean onTouch(View view2, MotionEvent motionEvent) {
                boolean onTouchEvent;
                onTouchEvent = gestureDetector.onTouchEvent(motionEvent);
                return onTouchEvent;
            }
        });
        runnableArr[0].run();
        return linearLayout;
    }

    /* renamed from: lambda$gallery$14$ru-stalker-cop-ModsPage, reason: not valid java name */
    /* synthetic */ void m2577lambda$gallery$14$rustalkercopModsPage(List list, ImageView imageView, TextView textView, TextView textView2, TextView textView3, LinearLayout linearLayout, TextView textView4, TextView textView5) {
        if (list.isEmpty()) {
            return;
        }
        int size = ((this.shot % list.size()) + list.size()) % list.size();
        this.shot = size;
        ModDownload.Shot shot = (ModDownload.Shot) list.get(size);
        imageView.setImageDrawable(null);
        ModImages.load(this.ctx, shot.url, imageView, 1200);
        textView.setText(shot.caption == null ? "" : shot.caption);
        textView2.setVisibility(shot.art ? 0 : 8);
        textView3.setText((this.shot + 1) + " / " + list.size());
        int i = 0;
        while (i < linearLayout.getChildCount()) {
            View childAt = linearLayout.getChildAt(i);
            ((GradientDrawable) childAt.getForeground()).setStroke(px(2.0f), i == this.shot ? -2082512 : 0);
            childAt.setAlpha(i == this.shot ? 1.0f : 0.62f);
            i++;
        }
        textView4.setVisibility(list.size() > 1 ? 0 : 8);
        textView5.setVisibility(list.size() > 1 ? 0 : 8);
    }

    /* renamed from: lambda$gallery$15$ru-stalker-cop-ModsPage, reason: not valid java name */
    /* synthetic */ void m2578lambda$gallery$15$rustalkercopModsPage(int i, Runnable[] runnableArr, View view) {
        this.shot = i;
        runnableArr[0].run();
    }

    /* renamed from: lambda$gallery$16$ru-stalker-cop-ModsPage, reason: not valid java name */
    /* synthetic */ void m2579lambda$gallery$16$rustalkercopModsPage(Runnable[] runnableArr, View view) {
        this.shot--;
        runnableArr[0].run();
    }

    /* renamed from: lambda$gallery$17$ru-stalker-cop-ModsPage, reason: not valid java name */
    /* synthetic */ void m2580lambda$gallery$17$rustalkercopModsPage(Runnable[] runnableArr, View view) {
        this.shot++;
        runnableArr[0].run();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void fullscreen(final List<ModDownload.Shot> list) {
        if (list.isEmpty()) {
            return;
        }
        final Dialog dialog = new Dialog(this.ctx, android.R.style.Theme.Black.NoTitleBar.Fullscreen);
        FrameLayout frameLayout = new FrameLayout(this.ctx);
        frameLayout.setBackgroundColor(-16777216);
        final ImageView imageView = new ImageView(this.ctx);
        imageView.setScaleType(ImageView.ScaleType.FIT_CENTER);
        frameLayout.addView(imageView, new FrameLayout.LayoutParams(-1, -1));
        final TextView text = text("", 14.0f, -1252408, true);
        text.setGravity(17);
        text.setPadding(px(20.0f), px(8.0f), px(20.0f), px(14.0f));
        text.setBackground(new GradientDrawable(GradientDrawable.Orientation.BOTTOM_TOP, new int[]{-805306368, 0}));
        frameLayout.addView(text, new FrameLayout.LayoutParams(-1, -2, 80));
        TextView text2 = text("✕", 20.0f, -1252408, true);
        text2.setGravity(17);
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(px(44.0f), px(44.0f), 8388661);
        layoutParams.setMargins(0, px(8.0f), px(8.0f), 0);
        frameLayout.addView(text2, layoutParams);
        text2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.ModsPage$$ExternalSyntheticLambda17
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                dialog.dismiss();
            }
        });
        final int[] iArr = {this.shot};
        final Runnable runnable = new Runnable() { // from class: ru.stalker.cop.ModsPage$$ExternalSyntheticLambda18
            @Override // java.lang.Runnable
            public final void run() {
                ModsPage.this.m2575lambda$fullscreen$20$rustalkercopModsPage(iArr, list, imageView, text);
            }
        };
        final GestureDetector gestureDetector = new GestureDetector(this.ctx, new GestureDetector.SimpleOnGestureListener() { // from class: ru.stalker.cop.ModsPage.3
            @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnGestureListener
            public boolean onDown(MotionEvent motionEvent) {
                return true;
            }

            @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnGestureListener
            public boolean onSingleTapUp(MotionEvent motionEvent) {
                float x = motionEvent.getX() / Math.max(1, imageView.getWidth());
                if (x < 0.25f) {
                    int[] iArr2 = iArr;
                    iArr2[0] = iArr2[0] - 1;
                } else if (x > 0.75f) {
                    int[] iArr3 = iArr;
                    iArr3[0] = iArr3[0] + 1;
                } else {
                    dialog.dismiss();
                    return true;
                }
                runnable.run();
                return true;
            }

            @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnGestureListener
            public boolean onFling(MotionEvent motionEvent, MotionEvent motionEvent2, float f, float f2) {
                if (Math.abs(f) < Math.abs(f2)) {
                    return false;
                }
                int[] iArr2 = iArr;
                iArr2[0] = iArr2[0] + (f < 0.0f ? 1 : -1);
                runnable.run();
                return true;
            }
        });
        imageView.setOnTouchListener(new View.OnTouchListener() { // from class: ru.stalker.cop.ModsPage$$ExternalSyntheticLambda19
            @Override // android.view.View.OnTouchListener
            public final boolean onTouch(View view, MotionEvent motionEvent) {
                boolean onTouchEvent;
                onTouchEvent = gestureDetector.onTouchEvent(motionEvent);
                return onTouchEvent;
            }
        });
        dialog.setContentView(frameLayout);
        dialog.setOnDismissListener(new DialogInterface.OnDismissListener() { // from class: ru.stalker.cop.ModsPage$$ExternalSyntheticLambda20
            @Override // android.content.DialogInterface.OnDismissListener
            public final void onDismiss(DialogInterface dialogInterface) {
                ModsPage.this.m2576lambda$fullscreen$22$rustalkercopModsPage(iArr, dialogInterface);
            }
        });
        runnable.run();
        dialog.show();
    }

    /* renamed from: lambda$fullscreen$20$ru-stalker-cop-ModsPage, reason: not valid java name */
    /* synthetic */ void m2575lambda$fullscreen$20$rustalkercopModsPage(int[] iArr, List list, ImageView imageView, TextView textView) {
        int size = ((iArr[0] % list.size()) + list.size()) % list.size();
        iArr[0] = size;
        ModDownload.Shot shot = (ModDownload.Shot) list.get(size);
        ModImages.load(this.ctx, shot.url, imageView, 1600);
        textView.setText((shot.caption == null ? "" : shot.caption) + "   ·   " + (iArr[0] + 1) + " / " + list.size() + (shot.art ? "   ·   иллюстрация" : ""));
    }

    /* renamed from: lambda$fullscreen$22$ru-stalker-cop-ModsPage, reason: not valid java name */
    /* synthetic */ void m2576lambda$fullscreen$22$rustalkercopModsPage(int[] iArr, DialogInterface dialogInterface) {
        this.shot = iArr[0];
        if (this.current != null) {
            render();
        }
    }

    private View manualInstallBox(ModDownload.Mod mod, final File file) {
        LinearLayout box = box("РУЧНАЯ УСТАНОВКА · MODDB");
        box.addView(text("Скачайте оригинал и финальный патч с сайта авторов. На нашем сервере архивов CoC нет.", 12.5f, -1252408, false), mlp(7));
        for (final ModDownload.DownloadLink downloadLink : mod.downloads) {
            TextView slat = this.host.slat(downloadLink.title, false, 42.0f);
            slat.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.ModsPage$$ExternalSyntheticLambda30
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    ModsPage.this.m2594lambda$manualInstallBox$23$rustalkercopModsPage(downloadLink, view);
                }
            });
            box.addView(slat, mlp(6));
        }
        int i = 0;
        while (i < mod.installation.size()) {
            int i2 = i + 1;
            box.addView(text(i2 + ". " + mod.installation.get(i), 12.5f, -1252408, false), mlp(7));
            i = i2;
        }
        box.addView(text("Папка: " + new File(file, "coc/database").getAbsolutePath(), 11.5f, -6646140, false), mlp(7));
        final TextView text = text("", 12.5f, -892840, true);
        box.addView(text, mlp(10));
        final TextView slat2 = this.host.slat("Проверить файлы", true, 42.0f);
        box.addView(slat2, mlp(7));
        final boolean[] zArr = {false};
        final boolean[] zArr2 = {false};
        final String[] strArr = {null};
        final SettingsWidgets.SwitchView switchView = new SettingsWidgets.SwitchView(this.ctx);
        View switchRow = switchRow("Играть с модом", "", switchView);
        final TextView textView = (TextView) ((LinearLayout) ((LinearLayout) switchRow).getChildAt(0)).getChildAt(1);
        box.addView(switchRow, mlp(9));
        final Runnable runnable = new Runnable() { // from class: ru.stalker.cop.ModsPage$$ExternalSyntheticLambda31
            @Override // java.lang.Runnable
            public final void run() {
                ModsPage.lambda$manualInstallBox$24(file, text, zArr, strArr, slat2, switchView, zArr2, textView);
            }
        };
        this.refreshers.add(runnable);
        runnable.run();
        slat2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.ModsPage$$ExternalSyntheticLambda32
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ModsPage.this.m2597lambda$manualInstallBox$27$rustalkercopModsPage(zArr, runnable, file, zArr2, strArr, view);
            }
        });
        switchView.setListener(new SettingsWidgets.OnToggle() { // from class: ru.stalker.cop.ModsPage$$ExternalSyntheticLambda33
            @Override // ru.stalker.cop.SettingsWidgets.OnToggle
            public final void toggled(boolean z) {
                ModsPage.this.m2598lambda$manualInstallBox$28$rustalkercopModsPage(zArr, zArr2, file, switchView, runnable, z);
            }
        });
        if (!mod.verification.isEmpty()) {
            box.addView(text(mod.verification, 11.5f, -6646140, false), mlp(10));
        }
        return box;
    }

    /* renamed from: lambda$manualInstallBox$23$ru-stalker-cop-ModsPage, reason: not valid java name */
    /* synthetic */ void m2594lambda$manualInstallBox$23$rustalkercopModsPage(ModDownload.DownloadLink downloadLink, View view) {
        this.host.openUrl(downloadLink.url);
    }

    static /* synthetic */ void lambda$manualInstallBox$24(File file, TextView textView, boolean[] zArr, String[] strArr, TextView textView2, SettingsWidgets.SwitchView switchView, boolean[] zArr2, TextView textView3) {
        String str;
        String str2;
        boolean installed = CocFiles.installed(file);
        if (zArr[0]) {
            str = "Проверяю все 50 архивов и CRC32. Это может занять несколько минут…";
        } else {
            str = strArr[0];
            if (str == null) {
                str = installed ? "Все 50 архивов найдены. Для проверки содержимого нажмите «Проверить файлы»." : "Файлы отсутствуют или не соответствуют CoC 1.4.22. Выполните установку по инструкции.";
            }
        }
        textView.setText(str);
        textView2.setEnabled(!zArr[0]);
        switchView.setEnabled((!installed || zArr[0] || zArr2[0]) ? false : true);
        switchView.setOn(installed && CocFiles.chosen, false);
        if (!installed) {
            str2 = "Доступно после копирования файлов мода";
        } else {
            str2 = CocFiles.chosen ? "Включено — CoC, свои сохранения, настройки и магазин" : "Выключено — обычный «Зов Припяти»";
        }
        textView3.setText(str2);
    }

    /* renamed from: lambda$manualInstallBox$27$ru-stalker-cop-ModsPage, reason: not valid java name */
    /* synthetic */ void m2597lambda$manualInstallBox$27$rustalkercopModsPage(final boolean[] zArr, final Runnable runnable, final File file, final boolean[] zArr2, final String[] strArr, View view) {
        if (zArr[0]) {
            return;
        }
        zArr[0] = true;
        runnable.run();
        this.io.execute(new Runnable() { // from class: ru.stalker.cop.ModsPage$$ExternalSyntheticLambda42
            @Override // java.lang.Runnable
            public final void run() {
                ModsPage.this.m2596lambda$manualInstallBox$26$rustalkercopModsPage(file, zArr, zArr2, strArr, runnable);
            }
        });
    }

    /* renamed from: lambda$manualInstallBox$26$ru-stalker-cop-ModsPage, reason: not valid java name */
    /* synthetic */ void m2596lambda$manualInstallBox$26$rustalkercopModsPage(File file, final boolean[] zArr, final boolean[] zArr2, final String[] strArr, final Runnable runnable) {
        final String verify = CocFiles.verify(file);
        this.ui.post(new Runnable() { // from class: ru.stalker.cop.ModsPage$$ExternalSyntheticLambda36
            @Override // java.lang.Runnable
            public final void run() {
                ModsPage.this.m2595lambda$manualInstallBox$25$rustalkercopModsPage(zArr, zArr2, verify, strArr, runnable);
            }
        });
    }

    /* renamed from: lambda$manualInstallBox$25$ru-stalker-cop-ModsPage, reason: not valid java name */
    /* synthetic */ void m2595lambda$manualInstallBox$25$rustalkercopModsPage(boolean[] zArr, boolean[] zArr2, String str, String[] strArr, Runnable runnable) {
        zArr[0] = false;
        zArr2[0] = str != null;
        strArr[0] = str == null ? "Проверка пройдена: 50 архивов, размеры и CRC32 совпадают с оригиналом CoC 1.4.22." : str;
        if (str != null) {
            CocFiles.choose(this.prefs, false);
            this.host.modeChanged();
        }
        runnable.run();
    }

    /* renamed from: lambda$manualInstallBox$28$ru-stalker-cop-ModsPage, reason: not valid java name */
    /* synthetic */ void m2598lambda$manualInstallBox$28$rustalkercopModsPage(boolean[] zArr, boolean[] zArr2, File file, SettingsWidgets.SwitchView switchView, Runnable runnable, boolean z) {
        if (z && (zArr[0] || zArr2[0] || !CocFiles.installed(file))) {
            switchView.setOn(false, false);
            return;
        }
        CocFiles.choose(this.prefs, z);
        this.host.modeChanged();
        runnable.run();
    }

    private View installBox(final ModDownload.Mod mod, final File file) {
        if (mod.manual) {
            return manualInstallBox(mod, file);
        }
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        GradientDrawable gradientDrawable = new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT, new int[]{-14740461, -15395825});
        gradientDrawable.setCornerRadius(px(8.0f));
        gradientDrawable.setStroke(px(1.0f), 1440758064);
        linearLayout.setBackground(gradientDrawable);
        linearLayout.setPadding(px(14.0f), px(11.0f), px(14.0f), px(12.0f));
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        LinearLayout linearLayout3 = new LinearLayout(this.ctx);
        linearLayout3.setOrientation(1);
        final TextView text = text("Установить «" + mod.title + "»", 16.0f, -1252408, true);
        linearLayout3.addView(text);
        final TextView text2 = text("", 12.5f, -892840, true);
        linearLayout3.addView(text2, mlp(3));
        linearLayout2.addView(linearLayout3, new LinearLayout.LayoutParams(0, -2, 1.0f));
        final TextView slat = this.host.slat("Установить", true, 42.0f);
        slat.setTextSize(15.0f);
        linearLayout2.addView(slat, withLeft(new LinearLayout.LayoutParams(px(176.0f), -2), 10));
        final TextView slat2 = this.host.slat("Удалить", false, 42.0f);
        slat2.setTextSize(13.5f);
        linearLayout2.addView(slat2, withLeft(new LinearLayout.LayoutParams(px(132.0f), -2), 8));
        linearLayout.addView(linearLayout2);
        final ProgressLine progressLine = new ProgressLine(this.ctx);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, px(7.0f));
        layoutParams.topMargin = px(9.0f);
        linearLayout.addView(progressLine, layoutParams);
        final TextView text3 = text("", 11.5f, -6646140, false);
        text3.setMaxLines(2);
        linearLayout.addView(text3, mlp(5));
        final SettingsWidgets.SwitchView switchView = new SettingsWidgets.SwitchView(this.ctx);
        final View switchRow = switchRow("Играть с модом", "", switchView);
        final TextView textView = (TextView) ((LinearLayout) ((LinearLayout) switchRow).getChildAt(0)).getChildAt(1);
        linearLayout.addView(switchRow, mlp(9));
        final Runnable runnable = new Runnable() { // from class: ru.stalker.cop.ModsPage$$ExternalSyntheticLambda25
            @Override // java.lang.Runnable
            public final void run() {
                ModsPage.this.m2583lambda$installBox$29$rustalkercopModsPage(file, mod, text, text2, progressLine, text3, slat, slat2, switchView, textView, switchRow);
            }
        };
        this.refreshers.add(runnable);
        runnable.run();
        switchView.setListener(new SettingsWidgets.OnToggle() { // from class: ru.stalker.cop.ModsPage$$ExternalSyntheticLambda26
            @Override // ru.stalker.cop.SettingsWidgets.OnToggle
            public final void toggled(boolean z) {
                ModsPage.this.m2584lambda$installBox$30$rustalkercopModsPage(mod, file, switchView, z);
            }
        });
        slat.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.ModsPage$$ExternalSyntheticLambda27
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ModsPage.this.m2585lambda$installBox$31$rustalkercopModsPage(mod, file, runnable, view);
            }
        });
        slat2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.ModsPage$$ExternalSyntheticLambda28
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ModsPage.this.m2589lambda$installBox$35$rustalkercopModsPage(mod, file, view);
            }
        });
        return linearLayout;
    }

    /* JADX WARN: Removed duplicated region for block: B:100:0x01d3  */
    /* JADX WARN: Removed duplicated region for block: B:84:0x01d0  */
    /* JADX WARN: Removed duplicated region for block: B:94:0x020e  */
    /* JADX WARN: Removed duplicated region for block: B:97:0x0234  */
    /* renamed from: lambda$installBox$29$ru-stalker-cop-ModsPage, reason: not valid java name */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    /* synthetic */ void m2583lambda$installBox$29$rustalkercopModsPage(java.io.File r26, ru.stalker.cop.ModDownload.Mod r27, android.widget.TextView r28, android.widget.TextView r29, ru.stalker.cop.ModsPage.ProgressLine r30, android.widget.TextView r31, android.widget.TextView r32, android.widget.TextView r33, ru.stalker.cop.SettingsWidgets.SwitchView r34, android.widget.TextView r35, android.view.View r36) {
        /*
            Method dump skipped, instructions count: 676
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.cop.ModsPage.m2583lambda$installBox$29$rustalkercopModsPage(java.io.File, ru.stalker.cop.ModDownload$Mod, android.widget.TextView, android.widget.TextView, ru.stalker.cop.ModsPage$ProgressLine, android.widget.TextView, android.widget.TextView, android.widget.TextView, ru.stalker.cop.SettingsWidgets$SwitchView, android.widget.TextView, android.view.View):void");
    }

    /* renamed from: lambda$installBox$30$ru-stalker-cop-ModsPage, reason: not valid java name */
    /* synthetic */ void m2584lambda$installBox$30$rustalkercopModsPage(ModDownload.Mod mod, File file, SettingsWidgets.SwitchView switchView, boolean z) {
        if (!"coc".equals(mod.id) ? GameFiles.gunslingerStatus(file) != 1 : !CocFiles.installed(file)) {
            switchView.setOn(false, true);
            this.host.toast("Сначала установите мод");
            return;
        }
        if ("coc".equals(mod.id)) {
            CocFiles.choose(this.prefs, z);
        } else {
            if (z) {
                CocFiles.choose(this.prefs, false);
            }
            GameFiles.gunslingerChosen = z;
            this.prefs.edit().putBoolean("gunslinger_mode", z).apply();
        }
        this.host.modeChanged();
    }

    /* renamed from: lambda$installBox$31$ru-stalker-cop-ModsPage, reason: not valid java name */
    /* synthetic */ void m2585lambda$installBox$31$rustalkercopModsPage(ModDownload.Mod mod, File file, Runnable runnable, View view) {
        DownloadService.State state = DownloadService.state;
        if (state.running && mod.id.equals(state.mod)) {
            this.host.stopDownload();
        } else {
            if (state.running) {
                return;
            }
            this.host.startModDownload(mod.id, TextUtils.join(",", chosenParts(mod, ModDownload.installed(file, mod.dir))));
            this.ui.postDelayed(runnable, 300L);
        }
    }

    /* renamed from: lambda$installBox$35$ru-stalker-cop-ModsPage, reason: not valid java name */
    /* synthetic */ void m2589lambda$installBox$35$rustalkercopModsPage(final ModDownload.Mod mod, final File file, View view) {
        new AlertDialog.Builder(this.ctx, android.R.style.Theme.DeviceDefault.Dialog.Alert).setTitle("Удалить мод «" + mod.title + "»?").setMessage("Файлы мода удалятся из папки игры. Сохранения и настройки игры с модом останутся — если поставите мод снова, продолжите с того же места.").setPositiveButton("Удалить", new DialogInterface.OnClickListener() { // from class: ru.stalker.cop.ModsPage$$ExternalSyntheticLambda7
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                ModsPage.this.m2588lambda$installBox$34$rustalkercopModsPage(file, mod, dialogInterface, i);
            }
        }).setNegativeButton("Отмена", (DialogInterface.OnClickListener) null).show();
    }

    /* renamed from: lambda$installBox$34$ru-stalker-cop-ModsPage, reason: not valid java name */
    /* synthetic */ void m2588lambda$installBox$34$rustalkercopModsPage(final File file, final ModDownload.Mod mod, DialogInterface dialogInterface, int i) {
        this.io.execute(new Runnable() { // from class: ru.stalker.cop.ModsPage$$ExternalSyntheticLambda41
            @Override // java.lang.Runnable
            public final void run() {
                ModsPage.this.m2587lambda$installBox$33$rustalkercopModsPage(file, mod);
            }
        });
    }

    /* renamed from: lambda$installBox$33$ru-stalker-cop-ModsPage, reason: not valid java name */
    /* synthetic */ void m2587lambda$installBox$33$rustalkercopModsPage(final File file, final ModDownload.Mod mod) {
        final boolean remove = ModDownload.remove(file, mod.dir);
        this.ui.post(new Runnable() { // from class: ru.stalker.cop.ModsPage$$ExternalSyntheticLambda16
            @Override // java.lang.Runnable
            public final void run() {
                ModsPage.this.m2586lambda$installBox$32$rustalkercopModsPage(remove, mod, file);
            }
        });
    }

    /* renamed from: lambda$installBox$32$ru-stalker-cop-ModsPage, reason: not valid java name */
    /* synthetic */ void m2586lambda$installBox$32$rustalkercopModsPage(boolean z, ModDownload.Mod mod, File file) {
        if (!z) {
            this.host.toast("Не все файлы удалось удалить");
        }
        if ("coc".equals(mod.id) && !CocFiles.installed(file)) {
            CocFiles.choose(this.prefs, false);
        }
        if (GameFiles.gunslingerStatus(file) != 1 && GameFiles.gunslingerChosen) {
            GameFiles.gunslingerChosen = false;
            this.prefs.edit().putBoolean("gunslinger_mode", false).apply();
        }
        this.host.modeChanged();
        render();
    }

    private View partsList(final ModDownload.Mod mod, final File file) {
        Iterator<ModDownload.Part> it = mod.parts.iterator();
        boolean z = false;
        while (it.hasNext()) {
            if (!it.next().required) {
                z = true;
            }
        }
        if (!z) {
            return null;
        }
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        Set<String> chosenParts = chosenParts(mod, ModDownload.installed(file, mod.dir));
        final ArrayList arrayList = new ArrayList();
        boolean z2 = true;
        for (ModDownload.Part part : mod.parts) {
            if (!part.required) {
                Iterator<ModDownload.FileEntry> it2 = part.files.iterator();
                long j = 0;
                while (it2.hasNext()) {
                    j += it2.next().gz;
                }
                SettingsWidgets.SwitchView switchView = new SettingsWidgets.SwitchView(this.ctx);
                switchView.setOn(chosenParts.contains(part.id), false);
                final String str = part.id;
                switchView.setListener(new SettingsWidgets.OnToggle() { // from class: ru.stalker.cop.ModsPage$$ExternalSyntheticLambda10
                    @Override // ru.stalker.cop.SettingsWidgets.OnToggle
                    public final void toggled(boolean z3) {
                        ModsPage.this.m2606lambda$partsList$36$rustalkercopModsPage(mod, file, str, z3);
                    }
                });
                arrayList.add(switchView);
                View switchRow = switchRow(part.title, part.about, switchView);
                ((LinearLayout) switchRow).addView(text(j > 0 ? mb(j) : "", 11.0f, -6646140, true), 1, withLeft(wrap(), 6));
                linearLayout.addView(switchRow, mlp(z2 ? 0 : 5));
                z2 = false;
            }
        }
        this.refreshers.add(new Runnable() { // from class: ru.stalker.cop.ModsPage$$ExternalSyntheticLambda11
            @Override // java.lang.Runnable
            public final void run() {
                ModsPage.lambda$partsList$37(ModDownload.Mod.this, arrayList);
            }
        });
        return linearLayout;
    }

    /* renamed from: lambda$partsList$36$ru-stalker-cop-ModsPage, reason: not valid java name */
    /* synthetic */ void m2606lambda$partsList$36$rustalkercopModsPage(ModDownload.Mod mod, File file, String str, boolean z) {
        Set<String> chosenParts = chosenParts(mod, ModDownload.installed(file, mod.dir));
        if (z) {
            chosenParts.add(str);
        } else {
            chosenParts.remove(str);
        }
        this.prefs.edit().putString(PREF_PARTS + mod.id, TextUtils.join(",", chosenParts)).apply();
        Iterator<Runnable> it = this.refreshers.iterator();
        while (it.hasNext()) {
            it.next().run();
        }
    }

    static /* synthetic */ void lambda$partsList$37(ModDownload.Mod mod, List list) {
        DownloadService.State state = DownloadService.state;
        boolean z = state.running && mod.id.equals(state.mod);
        Iterator it = list.iterator();
        while (it.hasNext()) {
            ((SettingsWidgets.SwitchView) it.next()).setEnabled(!z);
        }
    }

    private View reviewsBox(ModDownload.Mod mod) {
        String str;
        LinearLayout box = box("ОЦЕНКИ ИГРОКОВ");
        ModApi.Stat stat = this.stats.get(mod.id);
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        int i = 16;
        linearLayout.setGravity(16);
        boolean z = true;
        linearLayout.addView(text((stat == null || stat.votes == 0) ? "—" : String.format(RU, "%.1f", Double.valueOf(stat.rating)), 30.0f, -1252408, true));
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(1);
        Stars stars = new Stars(this.ctx, false);
        stars.set(stat == null ? 0.0f : (float) stat.rating);
        linearLayout2.addView(stars, new LinearLayout.LayoutParams(px(90.0f), px(16.0f)));
        if (stat == null) {
            str = "нет связи с сайтом";
        } else if (stat.votes == 0) {
            str = "оценок пока нет — будьте первым";
        } else {
            str = count(stat.votes) + " " + ShopPage.plural(stat.votes, "оценка", "оценки", "оценок");
        }
        linearLayout2.addView(text(str, 11.0f, -6646140, false), mlp(2));
        linearLayout.addView(linearLayout2, withLeft(wrap(), 10));
        box.addView(linearLayout, mlp(5));
        if (stat != null) {
            int i2 = 1;
            for (int i3 : stat.dist) {
                i2 = Math.max(i2, i3);
            }
            int i4 = 4;
            while (i4 >= 0) {
                LinearLayout linearLayout3 = new LinearLayout(this.ctx);
                linearLayout3.setGravity(i);
                TextView text = text((i4 + 1) + " ★", 11.0f, -6646140, z);
                text.setMinWidth(px(26.0f));
                linearLayout3.addView(text);
                ProgressLine progressLine = new ProgressLine(this.ctx);
                progressLine.color = STAR;
                progressLine.set(stat.dist[i4] == 0 ? 0.0f : Math.max(0.02f, stat.dist[i4] / i2));
                linearLayout3.addView(progressLine, withLeft(new LinearLayout.LayoutParams(0, px(6.0f), 1.0f), 6));
                TextView text2 = text(count(stat.dist[i4]), 11.0f, -6646140, false);
                text2.setMinWidth(px(30.0f));
                text2.setGravity(8388613);
                linearLayout3.addView(text2, withLeft(wrap(), 6));
                box.addView(linearLayout3, mlp(4));
                i4--;
                i = 16;
                z = true;
            }
        }
        return box;
    }

    private View myRatingBox(final ModDownload.Mod mod, File file) {
        String str;
        LinearLayout box = box("ВАША ОЦЕНКА");
        ModApi.Stat stat = this.stats.get(mod.id);
        final ModDownload.Installed installed = file == null ? null : ModDownload.installed(file, mod.dir);
        Stars stars = new Stars(this.ctx, (installed == null || this.rating) ? false : true);
        stars.set(stat == null ? 0.0f : stat.mine);
        box.addView(stars, withTop(new LinearLayout.LayoutParams(px(190.0f), px(34.0f)), 6));
        if (installed == null) {
            str = "Оценить можно после установки мода";
        } else if (this.rating) {
            str = "Отправляю…";
        } else {
            str = (stat == null || stat.mine <= 0) ? "Коснитесь звезды — оценка уйдёт на сайт" : "Спасибо! Можно поменять — коснитесь другой звезды";
        }
        final TextView text = text(str, 11.5f, -6646140, false);
        box.addView(text, mlp(5));
        stars.listener = new Stars.OnRate() { // from class: ru.stalker.cop.ModsPage$$ExternalSyntheticLambda5
            @Override // ru.stalker.cop.ModsPage.Stars.OnRate
            public final void rated(int i) {
                ModsPage.this.m2602lambda$myRatingBox$40$rustalkercopModsPage(text, installed, mod, i);
            }
        };
        return box;
    }

    /* renamed from: lambda$myRatingBox$40$ru-stalker-cop-ModsPage, reason: not valid java name */
    /* synthetic */ void m2602lambda$myRatingBox$40$rustalkercopModsPage(TextView textView, ModDownload.Installed installed, final ModDownload.Mod mod, final int i) {
        if (this.rating) {
            return;
        }
        this.rating = true;
        textView.setText("Отправляю…");
        final File shopDir = this.host.shopDir();
        final String str = (installed == null || installed.version == null) ? mod.version : installed.version;
        this.io.execute(new Runnable() { // from class: ru.stalker.cop.ModsPage$$ExternalSyntheticLambda8
            @Override // java.lang.Runnable
            public final void run() {
                ModsPage.this.m2601lambda$myRatingBox$39$rustalkercopModsPage(shopDir, mod, str, i);
            }
        });
    }

    /* renamed from: lambda$myRatingBox$39$ru-stalker-cop-ModsPage, reason: not valid java name */
    /* synthetic */ void m2601lambda$myRatingBox$39$rustalkercopModsPage(File file, final ModDownload.Mod mod, String str, final int i) {
        final String exc;
        final ModApi.Stat stat;
        try {
            stat = ModApi.rate(this.ctx, file, mod.id, str, i);
            exc = null;
        } catch (Exception e) {
            exc = e.getMessage() == null ? e.toString() : e.getMessage();
            stat = null;
        }
        this.ui.post(new Runnable() { // from class: ru.stalker.cop.ModsPage$$ExternalSyntheticLambda15
            @Override // java.lang.Runnable
            public final void run() {
                ModsPage.this.m2600lambda$myRatingBox$38$rustalkercopModsPage(stat, mod, exc, i);
            }
        });
    }

    /* renamed from: lambda$myRatingBox$38$ru-stalker-cop-ModsPage, reason: not valid java name */
    /* synthetic */ void m2600lambda$myRatingBox$38$rustalkercopModsPage(ModApi.Stat stat, ModDownload.Mod mod, String str, int i) {
        StringBuilder sb;
        this.rating = false;
        if (stat != null) {
            this.stats.put(mod.id, stat);
        }
        Host host = this.host;
        if (str != null) {
            sb = new StringBuilder("Оценка не отправлена: ");
        } else {
            sb = new StringBuilder("Спасибо! Ваша оценка: ");
            sb.append(i);
            str = " из 5";
        }
        sb.append(str);
        host.toast(sb.toString());
        if (!this.shown || this.current == null) {
            return;
        }
        render();
    }

    private Set<String> chosenParts(ModDownload.Mod mod, ModDownload.Installed installed) {
        HashSet hashSet = new HashSet();
        String string = this.prefs.getString(PREF_PARTS + mod.id, null);
        if (string != null) {
            for (String str : string.split(",")) {
                if (!str.isEmpty()) {
                    hashSet.add(str);
                }
            }
        } else if (installed != null && !installed.manual) {
            hashSet.addAll(installed.parts);
        } else {
            for (ModDownload.Part part : mod.parts) {
                if (part.def) {
                    hashSet.add(part.id);
                }
            }
        }
        for (ModDownload.Part part2 : mod.parts) {
            if (part2.required) {
                hashSet.add(part2.id);
            }
        }
        return hashSet;
    }

    private String stateLabel(ModDownload.Mod mod) {
        DownloadService.State state = DownloadService.state;
        if (state.running && mod.id.equals(state.mod)) {
            return "КАЧАЕТСЯ";
        }
        ModDownload.Installed installed = this.host.gameDir() == null ? null : ModDownload.installed(this.host.gameDir(), mod.dir);
        if (installed == null) {
            return "";
        }
        return (installed.manual || mod.version.equals(installed.version)) ? "УСТАНОВЛЕН" : "ОБНОВЛЕНИЕ";
    }

    private int stateColor(ModDownload.Mod mod) {
        return stateLabel(mod).equals("УСТАНОВЛЕН") ? -2082512 : -892840;
    }

    private View statsLine(ModDownload.Mod mod, float f) {
        String str;
        String str2;
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setGravity(16);
        ModApi.Stat stat = this.stats.get(mod.id);
        Stars stars = new Stars(this.ctx, false);
        stars.set(stat == null ? 0.0f : (float) stat.rating);
        linearLayout.addView(stars, new LinearLayout.LayoutParams(px(5.6f * f), px(1.1f * f)));
        if (stat == null) {
            str2 = "оценки загружаются";
        } else {
            if (stat.votes > 0) {
                str = String.format(RU, "%.1f", Double.valueOf(stat.rating)) + " · " + count(stat.votes) + " " + ShopPage.plural(stat.votes, "оценка", "оценки", "оценок");
            } else {
                str = "нет оценок";
            }
            str2 = str + " · " + count(stat.downloads) + " " + ShopPage.plural(stat.downloads, "скачивание", "скачивания", "скачиваний");
        }
        TextView text = text(str2, f - 1.0f, -6646140, true);
        text.setMaxLines(1);
        text.setEllipsize(TextUtils.TruncateAt.END);
        linearLayout.addView(text, withLeft(new LinearLayout.LayoutParams(0, -2, 1.0f), 6));
        return linearLayout;
    }

    private static String reviewWord(ModApi.Stat stat) {
        if (stat == null) {
            return "—";
        }
        if (stat.votes == 0) {
            return "пока нет оценок";
        }
        return (stat.rating >= 4.5d ? "Очень положительные" : stat.rating >= 3.8d ? "Положительные" : stat.rating >= 3.0d ? "Смешанные" : stat.rating >= 2.0d ? "Отрицательные" : "Очень отрицательные") + " · " + String.format(RU, "%.1f", Double.valueOf(stat.rating)) + " (" + count(stat.votes) + ")";
    }

    private static int reviewColor(ModApi.Stat stat) {
        if (stat == null || stat.votes == 0) {
            return -6646140;
        }
        return stat.rating >= 3.8d ? FREE : stat.rating >= 3.0d ? -892840 : -2594998;
    }

    private ImageView cover(ModDownload.Mod mod, int i) {
        ImageView imageView = new ImageView(this.ctx);
        imageView.setScaleType(ImageView.ScaleType.CENTER_CROP);
        ModImages.load(this.ctx, mod.cover, imageView, i);
        return imageView;
    }

    private View fact(String str, String str2, int i) {
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(0);
        TextView text = text(str, 10.0f, -6646140, true);
        text.setLetterSpacing(0.1f);
        text.setMinWidth(px(92.0f));
        linearLayout.addView(text);
        TextView text2 = text(str2, 11.5f, i, true);
        text2.setMaxLines(2);
        text2.setEllipsize(TextUtils.TruncateAt.END);
        linearLayout.addView(text2, new LinearLayout.LayoutParams(0, -2, 1.0f));
        return linearLayout;
    }

    private View tags(List<String> list) {
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout.addView(linearLayout2);
        int i = 0;
        for (String str : list) {
            if (i == 3) {
                linearLayout2 = new LinearLayout(this.ctx);
                linearLayout.addView(linearLayout2, mlp(4));
                i = 0;
            }
            TextView text = text(str, 10.5f, -1514280, true);
            GradientDrawable gradientDrawable = new GradientDrawable();
            gradientDrawable.setCornerRadius(px(4.0f));
            gradientDrawable.setColor(654311423);
            text.setBackground(gradientDrawable);
            text.setPadding(px(7.0f), px(3.0f), px(7.0f), px(3.0f));
            LinearLayout.LayoutParams wrap = wrap();
            if (i != 0) {
                wrap = withLeft(wrap, 4);
            }
            linearLayout2.addView(text, wrap);
            i++;
        }
        return linearLayout;
    }

    private View feature(String str, String str2) {
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(0);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setCornerRadius(px(6.0f));
        gradientDrawable.setColor(570425344);
        gradientDrawable.setStroke(px(1.0f), 652228912);
        linearLayout.setBackground(gradientDrawable);
        linearLayout.setPadding(px(10.0f), px(8.0f), px(10.0f), px(9.0f));
        View view = new View(this.ctx);
        GradientDrawable gradientDrawable2 = new GradientDrawable();
        gradientDrawable2.setCornerRadius(px(2.0f));
        gradientDrawable2.setColor(-2082512);
        view.setBackground(gradientDrawable2);
        linearLayout.addView(view, new LinearLayout.LayoutParams(px(3.0f), -1));
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(1);
        linearLayout2.addView(text(str, 13.5f, -1252408, true));
        TextView text = text(str2, 11.5f, -6646140, false);
        text.setLineSpacing(0.0f, 1.1f);
        linearLayout2.addView(text, mlp(3));
        linearLayout.addView(linearLayout2, withLeft(new LinearLayout.LayoutParams(0, -2, 1.0f), 9));
        return linearLayout;
    }

    private View bullet(String str) {
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.addView(text("•", 12.0f, -2082512, true));
        TextView text = text(str, 12.0f, -1514280, false);
        text.setLineSpacing(0.0f, 1.08f);
        linearLayout.addView(text, withLeft(new LinearLayout.LayoutParams(0, -2, 1.0f), 6));
        return linearLayout;
    }

    private LinearLayout box(String str) {
        LinearLayout tile = tile();
        tile.setPadding(px(12.0f), px(10.0f), px(12.0f), px(11.0f));
        tile.addView(section(str));
        return tile;
    }

    private TextView section(String str) {
        TextView text = text(str, 11.0f, -2082512, true);
        text.setLetterSpacing(0.2f);
        return text;
    }

    private TextView navItem(String str) {
        TextView text = text(str, 14.5f, -1514280, true);
        text.setGravity(16);
        text.setPadding(px(16.0f), 0, px(10.0f), 0);
        return text;
    }

    private void styleNav(TextView textView, boolean z) {
        GradientDrawable.Orientation orientation = GradientDrawable.Orientation.LEFT_RIGHT;
        int[] iArr = new int[2];
        if (z) {
            iArr[0] = 1088436528;
            iArr[1] = 14694704;
        } else {
            iArr[0] = 0;
            iArr[1] = 0;
        }
        textView.setBackground(new GradientDrawable(orientation, iArr));
        textView.setTextColor(z ? -892840 : -1514280);
        textView.setCompoundDrawablesWithIntrinsicBounds(z ? barDrawable() : null, (Drawable) null, (Drawable) null, (Drawable) null);
        textView.setCompoundDrawablePadding(px(10.0f));
    }

    private GradientDrawable barDrawable() {
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(-2082512);
        gradientDrawable.setSize(px(3.0f), px(22.0f));
        return gradientDrawable;
    }

    private TextView arrow(String str) {
        TextView text = text(str, 20.0f, -1252408, true);
        text.setGravity(17);
        text.setPadding(0, 0, 0, px(3.0f));
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setShape(1);
        gradientDrawable.setColor(-1879048192);
        gradientDrawable.setStroke(px(1.0f), 1625307440);
        text.setBackground(gradientDrawable);
        return text;
    }

    private View message(String str, String str2) {
        LinearLayout tile = tile();
        TextView text = text(str, 13.5f, -1514280, false);
        text.setLineSpacing(0.0f, 1.15f);
        tile.addView(text);
        if (str2 != null) {
            TextView slat = this.host.slat(str2, true, 40.0f);
            slat.setTextSize(14.0f);
            slat.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.ModsPage$$ExternalSyntheticLambda6
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    ModsPage.this.m2599lambda$message$41$rustalkercopModsPage(view);
                }
            });
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(px(220.0f), -2);
            layoutParams.topMargin = px(10.0f);
            tile.addView(slat, layoutParams);
        }
        return tile;
    }

    /* renamed from: lambda$message$41$ru-stalker-cop-ModsPage, reason: not valid java name */
    /* synthetic */ void m2599lambda$message$41$rustalkercopModsPage(View view) {
        load();
    }

    private View switchRow(String str, String str2, final SettingsWidgets.SwitchView switchView) {
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setCornerRadius(px(6.0f));
        gradientDrawable.setColor(855638016);
        gradientDrawable.setStroke(px(1.0f), 870332720);
        linearLayout.setBackground(gradientDrawable);
        linearLayout.setPadding(px(10.0f), px(7.0f), px(10.0f), px(7.0f));
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(1);
        linearLayout2.addView(text(str, 14.0f, -1252408, true));
        TextView text = text(str2, 11.0f, -6646140, false);
        text.setMaxLines(2);
        linearLayout2.addView(text, mlp(2));
        linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(0, -2, 1.0f));
        linearLayout.addView(switchView, withLeft(wrap(), 8));
        linearLayout.setClickable(true);
        linearLayout.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.ModsPage$$ExternalSyntheticLambda37
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ModsPage.lambda$switchRow$42(SettingsWidgets.SwitchView.this, view);
            }
        });
        return linearLayout;
    }

    static /* synthetic */ void lambda$switchRow$42(SettingsWidgets.SwitchView switchView, View view) {
        if (switchView.isEnabled()) {
            switchView.performClick();
        }
    }

    private TextView chip(String str, int i) {
        TextView text = text(str, 10.5f, i, true);
        text.setLetterSpacing(0.12f);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setCornerRadius(px(10.0f));
        gradientDrawable.setStroke(px(1.0f), SettingsWidgets.alpha(i, 0.7f));
        gradientDrawable.setColor(-1341124853);
        text.setBackground(gradientDrawable);
        text.setPadding(px(9.0f), px(3.0f), px(9.0f), px(3.0f));
        return text;
    }

    private void rounded(View view, float f, int i) {
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setCornerRadius(px(f));
        gradientDrawable.setColor(i);
        view.setBackground(gradientDrawable);
        view.setClipToOutline(true);
    }

    static final class Aspect extends FrameLayout {
        private final float ratio;

        Aspect(Context context, float f) {
            super(context);
            this.ratio = f;
        }

        @Override // android.widget.FrameLayout, android.view.View
        protected void onMeasure(int i, int i2) {
            int size = View.MeasureSpec.getSize(i);
            super.onMeasure(View.MeasureSpec.makeMeasureSpec(size, 1073741824), View.MeasureSpec.makeMeasureSpec(Math.round(size * this.ratio), 1073741824));
        }
    }

    static final class Stars extends View {
        private final boolean input;
        OnRate listener;
        private final Paint p;
        private final Path path;
        private float preview;
        private float value;

        interface OnRate {
            void rated(int i);
        }

        Stars(Context context, boolean z) {
            super(context);
            this.preview = -1.0f;
            this.p = new Paint(1);
            this.path = new Path();
            this.input = z;
            setAlpha(1.0f);
        }

        void set(float f) {
            this.value = f;
            invalidate();
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float width = getWidth() / 5.0f;
            float min = Math.min(width, getHeight()) * 0.5f * 0.92f;
            float height = getHeight() / 2.0f;
            float f = this.preview;
            if (f < 0.0f) {
                f = this.value;
            }
            for (int i = 0; i < 5; i++) {
                float f2 = i;
                float f3 = (width * f2) + (width / 2.0f);
                star(f3, height, min);
                this.p.setColor(ModsPage.STAR_OFF);
                canvas.drawPath(this.path, this.p);
                float max = Math.max(0.0f, Math.min(1.0f, f - f2));
                if (max > 0.0f) {
                    canvas.save();
                    float f4 = f3 - min;
                    canvas.clipRect(f4, 0.0f, (min * 2.0f * max) + f4, getHeight());
                    this.p.setColor(ModsPage.STAR);
                    canvas.drawPath(this.path, this.p);
                    canvas.restore();
                }
            }
        }

        private void star(float f, float f2, float f3) {
            this.path.reset();
            for (int i = 0; i < 10; i++) {
                double d = ((i * 3.141592653589793d) / 5.0d) + 1.5707963267948966d;
                double d2 = i % 2 == 0 ? f3 : 0.45f * f3;
                float cos = ((float) (Math.cos(d) * d2)) + f;
                float sin = f2 - ((float) (Math.sin(d) * d2));
                Path path = this.path;
                if (i == 0) {
                    path.moveTo(cos, sin);
                } else {
                    path.lineTo(cos, sin);
                }
            }
            this.path.close();
        }

        @Override // android.view.View
        public boolean onTouchEvent(MotionEvent motionEvent) {
            if (!this.input) {
                return false;
            }
            int max = Math.max(1, Math.min(5, ((int) (motionEvent.getX() / (getWidth() / 5.0f))) + 1));
            int actionMasked = motionEvent.getActionMasked();
            if (actionMasked != 0) {
                if (actionMasked == 1) {
                    this.preview = -1.0f;
                    this.value = max;
                    invalidate();
                    OnRate onRate = this.listener;
                    if (onRate != null) {
                        onRate.rated(max);
                    }
                    return true;
                }
                if (actionMasked != 2) {
                    if (actionMasked != 3) {
                        return true;
                    }
                    this.preview = -1.0f;
                    invalidate();
                    return true;
                }
            }
            getParent().requestDisallowInterceptTouchEvent(true);
            this.preview = max;
            invalidate();
            return true;
        }
    }

    static final class ProgressLine extends View {
        int color;
        private final Paint p;
        private final RectF r;
        private float value;

        ProgressLine(Context context) {
            super(context);
            this.color = -2082512;
            this.p = new Paint(1);
            this.r = new RectF();
        }

        void set(float f) {
            if (f == this.value) {
                return;
            }
            this.value = f;
            invalidate();
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float height = getHeight();
            float width = getWidth();
            float f = height / 2.0f;
            this.r.set(0.0f, 0.0f, width, height);
            this.p.setColor(-15395825);
            canvas.drawRoundRect(this.r, f, f, this.p);
            float f2 = this.value;
            if (f2 >= 0.0f) {
                if (f2 > 0.0f) {
                    this.r.set(0.0f, 0.0f, Math.max(height, width * Math.min(1.0f, f2)), height);
                    this.p.setColor(this.color);
                    canvas.drawRoundRect(this.r, f, f, this.p);
                    return;
                }
                return;
            }
            float currentTimeMillis = ((System.currentTimeMillis() % 1400) / 1400.0f) * width;
            this.r.set(currentTimeMillis - (width * 0.2f), 0.0f, currentTimeMillis, height);
            this.p.setColor(this.color);
            canvas.drawRoundRect(this.r, f, f, this.p);
            postInvalidateDelayed(30L);
        }
    }

    private static String count(int i) {
        return String.format(RU, "%,d", Integer.valueOf(i)).replace(',', (char) 160);
    }

    private static String mb(long j) {
        if (j >= 1000000000) {
            return ModDownload.gb(j) + " ГБ";
        }
        if (j >= 1000000) {
            return Math.round(j / 1000000.0d) + " МБ";
        }
        return Math.max(1L, Math.round(j / 1000.0d)) + " КБ";
    }

    private LinearLayout tile() {
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        linearLayout.setBackground(new SettingsWidgets.TileBg(this.ctx));
        linearLayout.setPadding(px(12.0f), px(9.0f), px(12.0f), px(9.0f));
        return linearLayout;
    }

    private TextView text(String str, float f, int i, boolean z) {
        TextView textView = new TextView(this.ctx);
        textView.setText(str);
        textView.setTextSize(f);
        textView.setTextColor(i);
        textView.setTypeface(z ? SettingsWidgets.COND : SettingsWidgets.COND_REG);
        textView.setIncludeFontPadding(false);
        return textView;
    }

    private LinearLayout.LayoutParams wrap() {
        return new LinearLayout.LayoutParams(-2, -2);
    }

    private LinearLayout.LayoutParams withLeft(LinearLayout.LayoutParams layoutParams, int i) {
        layoutParams.leftMargin = px(i);
        return layoutParams;
    }

    private LinearLayout.LayoutParams withTop(LinearLayout.LayoutParams layoutParams, int i) {
        layoutParams.topMargin = px(i);
        return layoutParams;
    }

    private LinearLayout.LayoutParams mlp(int i) {
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.topMargin = px(i);
        return layoutParams;
    }

    private int px(float f) {
        return Math.round(SettingsWidgets.dp(this.ctx, f));
    }
}
