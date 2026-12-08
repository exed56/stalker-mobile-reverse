package ru.stalker.anomaly;

import android.app.Dialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.SharedPreferences;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.GradientDrawable;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import android.os.StatFs;
import android.text.Editable;
import android.text.TextUtils;
import android.text.TextWatcher;
import android.view.GestureDetector;
import android.view.MotionEvent;
import android.view.View;
import android.widget.EditText;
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
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.function.Consumer;
import ru.stalker.anomaly.DownloadService;
import ru.stalker.anomaly.Lang;
import ru.stalker.anomaly.ModApi;
import ru.stalker.anomaly.ModArt;
import ru.stalker.anomaly.ModDownload;
import ru.stalker.anomaly.ModManager;
import ru.stalker.anomaly.SettingsWidgets;

/* loaded from: classes.dex */
final class ModsPage {
    private static final int FREE = -7353510;
    private static final String PREF_PARTS = "mod_parts_";
    private static final Locale RU = new Locale("ru");
    private static final int STAR = -871110;
    private static final int STAR_OFF = -12962263;
    private static final int WARN = -2065830;
    private final TextView backBtn;
    private final Context ctx;
    private ModDownload.Mod current;
    private String error;
    private final Host host;
    private boolean installedOnly;
    private boolean loading;
    private final ModManager manager;
    private List<ModDownload.Mod> mods;
    private final TextView navAdd;
    private final TextView navBuilds;
    private final Map<TextView, String> navIcon;
    private final TextView navInstalled;
    private final TextView navShop;
    private final SharedPreferences prefs;
    private TextView railCount;
    private TextView railNote;
    private TextView railState;
    private boolean rating;
    private final View root;
    private final FrameLayout screen;
    private int shot;
    private boolean shown;
    private boolean wasRunning;
    private final ExecutorService io = Executors.newSingleThreadExecutor();
    private final Handler ui = new Handler(Looper.getMainLooper());
    private String mode = "shop";
    private Map<String, ModApi.Stat> stats = new HashMap();
    private final List<Runnable> refreshers = new ArrayList();
    private final Runnable tick = new Runnable() { // from class: ru.stalker.anomaly.ModsPage.2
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
                    ModsPage.this.render();
                    ModsPage.this.loadStats();
                }
                ModsPage.this.wasRunning = z;
                ModsPage.this.ui.postDelayed(this, z ? 500L : 1500L);
            }
        }
    };
    private String searchQuery = "";

    interface Host {
        void back();

        File downloadDir();

        File gameDir();

        void openUrl(String str);

        void pickArchive(Consumer<Uri> consumer);

        SharedPreferences prefs();

        File shopDir();

        TextView slat(String str, boolean z, float f);

        void startModDownload(String str, String str2);

        void stopDownload();

        void toast(String str);
    }

    ModsPage(Context context, final Host host) {
        HashMap hashMap = new HashMap();
        this.navIcon = hashMap;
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
        linearLayout3.setPadding(px(9.0f), px(20.0f), px(13.0f), px(16.0f));
        linearLayout3.setBackground(ModArt.Frame.of(context, "rail_bg", 0.1f, 26.0f, -15987952));
        FrameLayout frameLayout = new FrameLayout(context);
        ImageView imageView = new ImageView(context);
        imageView.setImageBitmap(ModArt.get(context, "rail_head"));
        imageView.setScaleType(ImageView.ScaleType.FIT_XY);
        frameLayout.addView(imageView, new FrameLayout.LayoutParams(-1, -1));
        LinearLayout linearLayout4 = new LinearLayout(context);
        linearLayout4.setOrientation(1);
        linearLayout4.setGravity(16);
        TextView text = text("МОДЫ", 19.0f, -1449235, true);
        text.setLetterSpacing(0.2f);
        text.setShadowLayer(px(8.0f), 0.0f, 0.0f, -856908194);
        linearLayout4.addView(text);
        TextView text2 = text("", 8.5f, -3555373, true);
        this.railCount = text2;
        text2.setLetterSpacing(0.12f);
        linearLayout4.addView(this.railCount, mlp(1));
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-1, -1);
        layoutParams.leftMargin = px(58.0f);
        frameLayout.addView(linearLayout4, layoutParams);
        linearLayout3.addView(frameLayout, new LinearLayout.LayoutParams(-1, px(50.0f)));
        TextView navItem = navItem("Витрина");
        this.navShop = navItem;
        navItem.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ModsPage$$ExternalSyntheticLambda29
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                ModsPage.this.m776lambda$new$0$rustalkeranomalyModsPage(view2);
            }
        });
        TextView navItem2 = navItem("Мои моды");
        this.navInstalled = navItem2;
        navItem2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ModsPage$$ExternalSyntheticLambda30
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                ModsPage.this.m777lambda$new$1$rustalkeranomalyModsPage(view2);
            }
        });
        TextView navItem3 = navItem("Сборки");
        this.navBuilds = navItem3;
        navItem3.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ModsPage$$ExternalSyntheticLambda31
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                ModsPage.this.m778lambda$new$2$rustalkeranomalyModsPage(view2);
            }
        });
        TextView navItem4 = navItem("Добавить мод");
        this.navAdd = navItem4;
        navItem4.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ModsPage$$ExternalSyntheticLambda32
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                ModsPage.this.m779lambda$new$3$rustalkeranomalyModsPage(view2);
            }
        });
        hashMap.put(navItem, "nav_shop");
        hashMap.put(navItem2, "nav_mine");
        hashMap.put(navItem3, "nav_builds");
        hashMap.put(navItem4, "nav_add");
        LinearLayout.LayoutParams navLp = navLp();
        navLp.topMargin = px(12.0f);
        linearLayout3.addView(navItem, navLp);
        linearLayout3.addView(navItem2, navLp());
        linearLayout3.addView(navItem3, navLp());
        linearLayout3.addView(navItem4, navLp());
        FrameLayout frameLayout2 = new FrameLayout(context);
        ModArt.CoverView coverView = new ModArt.CoverView(context, ModArt.get(context, "rail_art"));
        coverView.bg = -16053744;
        coverView.radius = px(9.0f);
        coverView.fade = 2;
        frameLayout2.addView(coverView, new FrameLayout.LayoutParams(-1, -1));
        View view2 = new View(context);
        view2.setBackground(ModArt.Frame.of(context, "frame_panel_o", 0.13f, 14.0f, 0));
        frameLayout2.addView(view2, new FrameLayout.LayoutParams(-1, -1));
        LinearLayout linearLayout5 = new LinearLayout(context);
        linearLayout5.setOrientation(1);
        linearLayout5.setPadding(px(11.0f), 0, px(10.0f), px(10.0f));
        TextView text3 = text("", 11.0f, -1449235, true);
        this.railState = text3;
        text3.setLetterSpacing(0.08f);
        this.railState.setShadowLayer(px(6.0f), 0.0f, 0.0f, -301989888);
        linearLayout5.addView(this.railState);
        TextView text4 = text("", 10.0f, -3555373, false);
        this.railNote = text4;
        text4.setShadowLayer(px(6.0f), 0.0f, 0.0f, -301989888);
        this.railNote.setLineSpacing(0.0f, 1.08f);
        linearLayout5.addView(this.railNote, mlp(2));
        frameLayout2.addView(linearLayout5, new FrameLayout.LayoutParams(-1, -2, 80));
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, 0, 1.0f);
        layoutParams2.setMargins(px(2.0f), px(12.0f), px(2.0f), 0);
        linearLayout3.addView(frameLayout2, layoutParams2);
        TextView slat = host.slat("Назад", false, 40.0f);
        this.backBtn = slat;
        slat.setTextSize(15.0f);
        slat.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ModsPage$$ExternalSyntheticLambda33
            @Override // android.view.View.OnClickListener
            public final void onClick(View view3) {
                ModsPage.this.m780lambda$new$4$rustalkeranomalyModsPage(host, view3);
            }
        });
        LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams3.setMargins(px(2.0f), px(10.0f), px(2.0f), 0);
        linearLayout3.addView(slat, layoutParams3);
        linearLayout2.addView(linearLayout3, new LinearLayout.LayoutParams(px(190.0f), -1));
        View view3 = new View(context);
        view3.setBackgroundColor(-14409190);
        linearLayout2.addView(view3, new LinearLayout.LayoutParams(px(1.0f), -1));
        FrameLayout frameLayout3 = new FrameLayout(context);
        this.screen = frameLayout3;
        linearLayout2.addView(frameLayout3, new LinearLayout.LayoutParams(0, -1, 1.0f));
        this.root = linearLayout;
        this.manager = new ModManager(context, this, host, new ModManager.Host() { // from class: ru.stalker.anomaly.ModsPage.1
            @Override // ru.stalker.anomaly.ModManager.Host
            public void pickArchive(Consumer<Uri> consumer) {
                host.pickArchive(consumer);
            }

            @Override // ru.stalker.anomaly.ModManager.Host
            public void openShop() {
                openMode("mine");
            }

            @Override // ru.stalker.anomaly.ModManager.Host
            public void openMode(String str) {
                ModsPage.this.openMode(str);
            }

            @Override // ru.stalker.anomaly.ModManager.Host
            public void rerender() {
                if (ModsPage.this.shown) {
                    if (!ModsPage.this.mode.equals("shop") || (ModsPage.this.current == null && !ModsPage.this.manager.busy())) {
                        ModsPage.this.render();
                    }
                }
            }
        });
        markNav();
    }

    /* renamed from: lambda$new$0$ru-stalker-anomaly-ModsPage, reason: not valid java name */
    /* synthetic */ void m776lambda$new$0$rustalkeranomalyModsPage(View view) {
        openCatalog(false);
    }

    /* renamed from: lambda$new$1$ru-stalker-anomaly-ModsPage, reason: not valid java name */
    /* synthetic */ void m777lambda$new$1$rustalkeranomalyModsPage(View view) {
        openMode("mine");
    }

    /* renamed from: lambda$new$2$ru-stalker-anomaly-ModsPage, reason: not valid java name */
    /* synthetic */ void m778lambda$new$2$rustalkeranomalyModsPage(View view) {
        openMode("builds");
    }

    /* renamed from: lambda$new$3$ru-stalker-anomaly-ModsPage, reason: not valid java name */
    /* synthetic */ void m779lambda$new$3$rustalkeranomalyModsPage(View view) {
        openMode("add");
    }

    /* renamed from: lambda$new$4$ru-stalker-anomaly-ModsPage, reason: not valid java name */
    /* synthetic */ void m780lambda$new$4$rustalkeranomalyModsPage(Host host, View view) {
        if (back()) {
            return;
        }
        host.back();
    }

    void importArchive(Uri uri) {
        this.mode = "add";
        this.current = null;
        this.manager.importUri(uri);
        render();
    }

    String shopTitle(String str) {
        List<ModDownload.Mod> list = this.mods;
        if (list == null) {
            return null;
        }
        for (ModDownload.Mod mod : list) {
            if (mod.dir != null) {
                if (mod.dir.endsWith("/" + str)) {
                    return mod.title;
                }
            }
        }
        return null;
    }

    String shopCover(String str) {
        List<ModDownload.Mod> list = this.mods;
        if (list == null) {
            return null;
        }
        for (ModDownload.Mod mod : list) {
            if (mod.dir != null) {
                if (mod.dir.endsWith("/" + str)) {
                    return mod.cover;
                }
            }
        }
        return null;
    }

    String shopAbout(String str) {
        List<ModDownload.Mod> list = this.mods;
        if (list == null) {
            return null;
        }
        for (ModDownload.Mod mod : list) {
            if (mod.dir != null) {
                if (mod.dir.endsWith("/" + str)) {
                    return mod.about;
                }
            }
        }
        return null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void openMode(String str) {
        this.mode = str;
        this.current = null;
        this.installedOnly = false;
        render();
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
        if (!this.mode.equals("shop") && this.manager.back()) {
            return true;
        }
        if (!this.mode.equals("shop") && this.current == null) {
            this.mode = "shop";
            render();
            return true;
        }
        if (this.current == null) {
            return false;
        }
        this.current = null;
        render();
        return true;
    }

    private void openCatalog(boolean z) {
        this.mode = z ? "mine" : "shop";
        this.installedOnly = false;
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
        this.io.execute(new Runnable() { // from class: ru.stalker.anomaly.ModsPage$$ExternalSyntheticLambda4
            @Override // java.lang.Runnable
            public final void run() {
                ModsPage.this.m769lambda$load$6$rustalkeranomalyModsPage(gameDirOrDefault);
            }
        });
    }

    /* renamed from: lambda$load$6$ru-stalker-anomaly-ModsPage, reason: not valid java name */
    /* synthetic */ void m769lambda$load$6$rustalkeranomalyModsPage(File file) {
        String str;
        final List list;
        final String str2 = null;
        try {
            list = ModDownload.fetch(this.ctx, file);
            str = null;
        } catch (Exception e) {
            str = "Не удалось получить список модов: " + (e.getMessage() == null ? e.toString() : e.getMessage()) + ". Проверьте интернет.";
            list = null;
        }
        List<ModDownload.Mod> load = ModCatalog.load(this.ctx);
        if (load.isEmpty()) {
            str2 = str;
        } else {
            if (list == null) {
                list = new ArrayList();
            }
            list.addAll(load);
        }
        this.ui.post(new Runnable() { // from class: ru.stalker.anomaly.ModsPage$$ExternalSyntheticLambda12
            @Override // java.lang.Runnable
            public final void run() {
                ModsPage.this.m768lambda$load$5$rustalkeranomalyModsPage(list, str2);
            }
        });
    }

    /* renamed from: lambda$load$5$ru-stalker-anomaly-ModsPage, reason: not valid java name */
    /* synthetic */ void m768lambda$load$5$rustalkeranomalyModsPage(List list, String str) {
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
        this.io.execute(new Runnable() { // from class: ru.stalker.anomaly.ModsPage$$ExternalSyntheticLambda28
            @Override // java.lang.Runnable
            public final void run() {
                ModsPage.this.m771lambda$loadStats$8$rustalkeranomalyModsPage(shopDir, list, gameDir);
            }
        });
    }

    /* renamed from: lambda$loadStats$8$ru-stalker-anomaly-ModsPage, reason: not valid java name */
    /* synthetic */ void m771lambda$loadStats$8$rustalkeranomalyModsPage(File file, List list, File file2) {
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
            this.ui.post(new Runnable() { // from class: ru.stalker.anomaly.ModsPage$$ExternalSyntheticLambda34
                @Override // java.lang.Runnable
                public final void run() {
                    ModsPage.this.m770lambda$loadStats$7$rustalkeranomalyModsPage(stats);
                }
            });
        } catch (Exception unused2) {
        }
    }

    /* renamed from: lambda$loadStats$7$ru-stalker-anomaly-ModsPage, reason: not valid java name */
    /* synthetic */ void m770lambda$loadStats$7$rustalkeranomalyModsPage(Map map) {
        this.stats = map;
        if (this.shown && this.current == null) {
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
        final View builds;
        ModDownload.Mod mod = this.current;
        if (mod != null) {
            str = "mod:" + mod.id;
        } else {
            str = this.mode;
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
        if (mod2 != null) {
            builds = detail(mod2);
        } else if (this.mode.equals("mine")) {
            builds = this.manager.mine();
        } else {
            builds = this.mode.equals("builds") ? this.manager.builds() : this.mode.equals("add") ? this.manager.add() : catalog();
        }
        builds.setTag(str);
        this.screen.addView(builds);
        if (i > 0) {
            builds.post(new Runnable() { // from class: ru.stalker.anomaly.ModsPage$$ExternalSyntheticLambda36
                @Override // java.lang.Runnable
                public final void run() {
                    builds.scrollTo(0, i);
                }
            });
        }
    }

    private void railInfo() {
        String str;
        if (this.railCount == null) {
            return;
        }
        List<ModDownload.Mod> list = this.mods;
        int size = list == null ? 0 : list.size();
        TextView textView = this.railCount;
        if (size > 0) {
            str = size + " " + ShopPage.plural(size, "МОД", "МОДА", "МОДОВ") + " НА ВИТРИНЕ";
        } else {
            str = "АНОМАЛИЯ 1.5.3";
        }
        textView.setText(str);
        String[] railSummary = this.manager.railSummary();
        this.railState.setText(railSummary[0]);
        this.railNote.setText(railSummary[1]);
    }

    private void markNav() {
        railInfo();
        boolean z = false;
        styleNav(this.navShop, this.current != null || this.mode.equals("shop"));
        styleNav(this.navInstalled, this.current == null && this.mode.equals("mine"));
        styleNav(this.navBuilds, this.current == null && this.mode.equals("builds"));
        TextView textView = this.navAdd;
        if (this.current == null && this.mode.equals("add")) {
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
        FrameLayout frameLayout = new FrameLayout(this.ctx);
        Bitmap bitmap = ModArt.get(this.ctx, "banner_shop");
        Context context = this.ctx;
        if (bitmap == null) {
            bitmap = ModArt.get(context, "banner_add");
        }
        ModArt.CoverView coverView = new ModArt.CoverView(context, bitmap);
        coverView.fade = 1;
        coverView.focusX = 1.0f;
        coverView.radius = px(10.0f);
        frameLayout.addView(coverView, new FrameLayout.LayoutParams(-1, -1));
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(1);
        linearLayout2.setGravity(16);
        linearLayout2.setPadding(px(18.0f), px(10.0f), px(18.0f), px(10.0f));
        TextView text = text("ВИТРИНА МОДОВ", 27.0f, -1449235, true);
        text.setLetterSpacing(0.09f);
        text.setShadowLayer(px(10.0f), 0.0f, 0.0f, -872415232);
        linearLayout2.addView(text);
        TextView text2 = text("", 11.0f, -3555373, true);
        text2.setLetterSpacing(0.12f);
        text2.setShadowLayer(px(6.0f), 0.0f, 0.0f, -872415232);
        linearLayout2.addView(text2, mlp(3));
        TextView text3 = text("Перенесены на телефоны и проверены нами. Свой мод из архива — в разделе «Добавить мод».", 12.0f, -2567970, false);
        text3.setShadowLayer(px(6.0f), 0.0f, 0.0f, -872415232);
        linearLayout2.addView(text3, mlp(6));
        frameLayout.addView(linearLayout2, new FrameLayout.LayoutParams(-1, -1));
        View view = new View(this.ctx);
        view.setBackground(ModArt.Frame.of(this.ctx, "frame_panel_o", 0.13f, 16.0f, 0));
        frameLayout.addView(view, new FrameLayout.LayoutParams(-1, -1));
        linearLayout.addView(frameLayout, new LinearLayout.LayoutParams(-1, px(118.0f)));
        if (this.host.gameDir() == null) {
            text2.setText("Сначала укажите папку игры");
            linearLayout.addView(message("Моды ставятся рядом с файлами игры. Укажите папку «Аномалии» в настройках или скачайте игру — и возвращайтесь сюда.", null), mlp(10));
            return scrollView;
        }
        if (!this.installedOnly) {
            TextView slat = this.host.slat("＋ Добавить свой мод из архива (zip, 7z, rar)", false, 42.0f);
            slat.setTextSize(14.0f);
            slat.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ModsPage$$ExternalSyntheticLambda13
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    ModsPage.this.m747lambda$catalog$10$rustalkeranomalyModsPage(view2);
                }
            });
            linearLayout.addView(slat, new LinearLayout.LayoutParams(-2, -2));
            ((LinearLayout.LayoutParams) slat.getLayoutParams()).topMargin = px(8.0f);
        }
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
        final List<ModDownload.Mod> arrayList = new ArrayList<>();
        for (ModDownload.Mod mod : this.mods) {
            if (!this.installedOnly || ModDownload.installed(this.host.gameDir(), mod.dir) != null) {
                arrayList.add(mod);
            }
        }
        int size = this.mods.size();
        text2.setText((size + " " + ShopPage.plural(size, "мод", "мода", "модов") + " · установка в одно касание").toUpperCase(RU));
        if (arrayList.isEmpty()) {
            boolean z = this.installedOnly;
            linearLayout.addView(message(z ? "Пока ничего не установлено. Загляните на витрину." : "На сайте пока нет модов для «Аномалии».", z ? null : "Обновить список"), mlp(10));
            return scrollView;
        }
        final LinearLayout linearLayout3 = new LinearLayout(this.ctx);
        linearLayout3.setOrientation(1);
        if (!this.installedOnly && arrayList.size() > 6) {
            EditText editText = new EditText(this.ctx);
            editText.setSingleLine(true);
            editText.setHint("Поиск мода: название, автор, раздел…");
            editText.setHintTextColor(-7497055);
            editText.setTextColor(-1449235);
            editText.setTextSize(14.0f);
            editText.setText(this.searchQuery);
            editText.setImeOptions(3);
            editText.setPadding(px(14.0f), px(8.0f), px(14.0f), px(8.0f));
            rounded(editText, 8.0f, -15067117);
            editText.addTextChangedListener(new TextWatcher() { // from class: ru.stalker.anomaly.ModsPage.3
                @Override // android.text.TextWatcher
                public void beforeTextChanged(CharSequence charSequence, int i, int i2, int i3) {
                }

                @Override // android.text.TextWatcher
                public void onTextChanged(CharSequence charSequence, int i, int i2, int i3) {
                }

                @Override // android.text.TextWatcher
                public void afterTextChanged(Editable editable) {
                    ModsPage.this.searchQuery = editable.toString();
                    linearLayout3.removeAllViews();
                    ModsPage.this.fillCatalog(linearLayout3, arrayList);
                }
            });
            linearLayout.addView(editText, mlp(10));
        }
        linearLayout.addView(linearLayout3, new LinearLayout.LayoutParams(-1, -2));
        fillCatalog(linearLayout3, arrayList);
        return scrollView;
    }

    /* renamed from: lambda$catalog$10$ru-stalker-anomaly-ModsPage, reason: not valid java name */
    /* synthetic */ void m747lambda$catalog$10$rustalkeranomalyModsPage(View view) {
        openMode("add");
    }

    private static boolean matches(ModDownload.Mod mod, String str) {
        String str2 = mod.title + " " + mod.authors + " " + mod.category + " " + mod.tagline + " " + String.join(" ", mod.tags);
        Locale locale = RU;
        String lowerCase = str2.toLowerCase(locale);
        for (String str3 : str.toLowerCase(locale).trim().split("\\s+")) {
            if (!str3.isEmpty() && !lowerCase.contains(str3)) {
                return false;
            }
        }
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void fillCatalog(LinearLayout linearLayout, List<ModDownload.Mod> list) {
        List<ModDownload.Mod> list2;
        boolean isEmpty = this.searchQuery.trim().isEmpty();
        if (isEmpty) {
            list2 = list;
        } else {
            list2 = new ArrayList<>();
            for (ModDownload.Mod mod : list) {
                if (matches(mod, this.searchQuery)) {
                    list2.add(mod);
                }
            }
            if (list2.isEmpty()) {
                linearLayout.addView(message("По запросу «" + this.searchQuery.trim() + "» модов нет.", null), mlp(10));
                return;
            }
        }
        if (!this.installedOnly && isEmpty) {
            linearLayout.addView(hero(list2.get(0)), mlp(10));
        }
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        for (ModDownload.Mod mod2 : list2) {
            String str = mod2.external ? mod2.category.isEmpty() ? "Разное" : mod2.category : "Перенесены нами";
            List list3 = (List) linkedHashMap.get(str);
            if (list3 == null) {
                list3 = new ArrayList();
                linkedHashMap.put(str, list3);
            }
            list3.add(mod2);
        }
        String[] strArr = {"Перенесены нами", "Графика", "Оружие", "Геймплей", "Интерфейс", "Звук", "Сюжет", "Исправления", "Библиотеки", "Разное"};
        ArrayList<String> arrayList = new ArrayList();
        for (int i = 0; i < 10; i++) {
            String str2 = strArr[i];
            if (linkedHashMap.containsKey(str2)) {
                arrayList.add(str2);
            }
        }
        for (String str3 : linkedHashMap.keySet()) {
            if (!arrayList.contains(str3)) {
                arrayList.add(str3);
            }
        }
        for (String str4 : arrayList) {
            List list4 = (List) linkedHashMap.get(str4);
            LinearLayout linearLayout2 = new LinearLayout(this.ctx);
            linearLayout2.setGravity(16);
            linearLayout2.addView(text("⁄⁄⁄", 13.0f, -1270178, true));
            TextView text = text(str4.toUpperCase(RU), 14.0f, -1449235, true);
            text.setLetterSpacing(0.16f);
            linearLayout2.addView(text, withLeft(wrap(), 8));
            linearLayout2.addView(text(String.valueOf(list4.size()), 11.0f, -7497055, true), withLeft(wrap(), 8));
            linearLayout.addView(linearLayout2, mlp(18));
            ArrayList<View> arrayList2 = new ArrayList();
            Iterator it = list4.iterator();
            while (it.hasNext()) {
                arrayList2.add(card((ModDownload.Mod) it.next()));
            }
            LinearLayout linearLayout3 = null;
            int i2 = 0;
            for (View view : arrayList2) {
                if (i2 == 0) {
                    linearLayout3 = new LinearLayout(this.ctx);
                    linearLayout3.setOrientation(0);
                    linearLayout.addView(linearLayout3, mlp(8));
                }
                LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, -1, 1.0f);
                if (i2 > 0) {
                    layoutParams.leftMargin = px(10.0f);
                }
                linearLayout3.addView(view, layoutParams);
                i2 = (i2 + 1) % 3;
            }
            while (i2 != 0 && i2 < 3) {
                linearLayout3.addView(new View(this.ctx), withLeft(new LinearLayout.LayoutParams(0, -1, 1.0f), 10));
                i2++;
            }
        }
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
        TextView text = text("ГЛАВНОЕ НА ВИТРИНЕ", 10.5f, -1270178, true);
        text.setLetterSpacing(0.14f);
        linearLayout.addView(text);
        TextView text2 = text(mod.title.toUpperCase(RU), 28.0f, -1449235, true);
        text2.setLetterSpacing(0.1f);
        linearLayout.addView(text2, mlp(2));
        TextView text3 = text(mod.tagline.isEmpty() ? mod.about : mod.tagline, 13.0f, -2300697, false);
        text3.setMaxLines(2);
        text3.setEllipsize(TextUtils.TruncateAt.END);
        text3.setLineSpacing(0.0f, 1.1f);
        linearLayout.addView(text3, mlp(5));
        linearLayout.addView(statsLine(mod, 13.0f), mlp(8));
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(0);
        TextView slat = this.host.slat("Подробнее", true, 40.0f);
        slat.setTextSize(14.0f);
        slat.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ModsPage$$ExternalSyntheticLambda40
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                ModsPage.this.m760lambda$hero$11$rustalkeranomalyModsPage(mod, view2);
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
        View view2 = new View(this.ctx);
        view2.setBackground(ModArt.Frame.of(this.ctx, "frame_card_o", 0.11f, 16.0f, 0));
        aspect.addView(view2, new FrameLayout.LayoutParams(-1, -1));
        aspect.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ModsPage$$ExternalSyntheticLambda41
            @Override // android.view.View.OnClickListener
            public final void onClick(View view3) {
                ModsPage.this.m761lambda$hero$12$rustalkeranomalyModsPage(mod, view3);
            }
        });
        return aspect;
    }

    /* renamed from: lambda$hero$11$ru-stalker-anomaly-ModsPage, reason: not valid java name */
    /* synthetic */ void m760lambda$hero$11$rustalkeranomalyModsPage(ModDownload.Mod mod, View view) {
        openMod(mod);
    }

    /* renamed from: lambda$hero$12$ru-stalker-anomaly-ModsPage, reason: not valid java name */
    /* synthetic */ void m761lambda$hero$12$rustalkeranomalyModsPage(ModDownload.Mod mod, View view) {
        openMod(mod);
    }

    private View card(final ModDownload.Mod mod) {
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        linearLayout.setBackground(ModArt.Frame.of(this.ctx, "frame_panel", 0.13f, 14.0f, -15395825));
        linearLayout.setPadding(px(9.0f), px(9.0f), px(9.0f), px(12.0f));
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
        TextView text = text(mod.title, 16.0f, -1449235, true);
        text.setMaxLines(1);
        linearLayout2.addView(text, mlp(7));
        TextView text2 = text(mod.tagline.isEmpty() ? mod.about : mod.tagline, 11.5f, -7497055, false);
        text2.setMaxLines(2);
        text2.setEllipsize(TextUtils.TruncateAt.END);
        linearLayout2.addView(text2, mlp(3));
        linearLayout2.addView(statsLine(mod, 11.5f), mlp(7));
        linearLayout.addView(linearLayout2);
        linearLayout.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ModsPage$$ExternalSyntheticLambda26
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ModsPage.this.m746lambda$card$13$rustalkeranomalyModsPage(mod, view);
            }
        });
        return linearLayout;
    }

    /* renamed from: lambda$card$13$ru-stalker-anomaly-ModsPage, reason: not valid java name */
    /* synthetic */ void m746lambda$card$13$rustalkeranomalyModsPage(ModDownload.Mod mod, View view) {
        openMod(mod);
    }

    private View soonCard() {
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        linearLayout.setGravity(17);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setCornerRadius(px(8.0f));
        gradientDrawable.setColor(350256944);
        gradientDrawable.setStroke(px(1.0f), 1088454448, px(6.0f), px(5.0f));
        linearLayout.setBackground(gradientDrawable);
        linearLayout.setPadding(px(14.0f), px(14.0f), px(14.0f), px(14.0f));
        ImageView imageView = new ImageView(this.ctx);
        imageView.setImageResource(ru.stalker.soc.R.drawable.anomaly__emblem);
        imageView.setAlpha(0.55f);
        linearLayout.addView(imageView, new LinearLayout.LayoutParams(px(40.0f), px(40.0f)));
        TextView text = text("Скоро новые моды", 15.0f, -1449235, true);
        text.setGravity(17);
        linearLayout.addView(text, mlp(8));
        TextView text2 = text("Они появятся здесь — с установкой в одно касание", 11.5f, -7497055, false);
        text2.setGravity(17);
        linearLayout.addView(text2, mlp(3));
        return linearLayout;
    }

    private View detail(final ModDownload.Mod mod) {
        File gameDir = this.host.gameDir();
        ScrollView scrollView = new ScrollView(this.ctx);
        scrollView.setFillViewport(true);
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(px(16.0f), px(8.0f), px(18.0f), px(18.0f));
        scrollView.addView(linearLayout);
        TextView text = text("‹  Витрина  /  " + mod.title, 12.0f, -7497055, true);
        text.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ModsPage$$ExternalSyntheticLambda24
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ModsPage.this.m752lambda$detail$14$rustalkeranomalyModsPage(view);
            }
        });
        text.setPadding(0, px(2.0f), 0, px(4.0f));
        linearLayout.addView(text);
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setGravity(16);
        TextView text2 = text(mod.title.toUpperCase(RU), 24.0f, -1449235, true);
        text2.setLetterSpacing(0.1f);
        linearLayout2.addView(text2);
        linearLayout2.addView(chip("ВЕРСИЯ " + mod.version, -2523081), withLeft(wrap(), 10));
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
        TextView text3 = text(mod.about, 12.0f, -2300697, false);
        text3.setLineSpacing(0.0f, 1.12f);
        linearLayout4.addView(text3, mlp(7));
        ModApi.Stat stat = this.stats.get(mod.id);
        if (mod.external) {
            linearLayout4.addView(fact("ИСТОЧНИК", (mod.download == null || !mod.download.contains("moddb")) ? "Гитхаб" : "ModDB", -2300697), mlp(8));
            linearLayout4.addView(fact("ВЕРСИЯ", mod.version.isEmpty() ? "последняя" : mod.version, -2300697), mlp(3));
        } else {
            linearLayout4.addView(fact("ОЦЕНКИ", reviewWord(stat), reviewColor(stat)), mlp(8));
            linearLayout4.addView(fact("СКАЧИВАНИЙ", stat == null ? "—" : count(stat.downloads), -2300697), mlp(3));
        }
        linearLayout4.addView(fact("РАЗМЕР", mod.size > 0 ? mb(mod.size) : "—", -2300697), mlp(3));
        if (!mod.authors.isEmpty()) {
            linearLayout4.addView(fact("АВТОРЫ", mod.authors, -2300697), mlp(3));
        }
        if (!mod.tags.isEmpty()) {
            linearLayout4.addView(tags(mod.tags), mlp(8));
        }
        linearLayout.addView(installBox(mod, gameDir), mlp(12));
        linearLayout.addView(warningBox(mod), mlp(10));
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
                TextView text4 = text(it.next(), 13.0f, -2300697, false);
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
                    linearLayout8 = new LinearLayout(this.ctx);
                    linearLayout8.setOrientation(0);
                    linearLayout6.addView(linearLayout8, mlp(7));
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
            linearLayout6.addView(text("Ставятся вместе с модом; выбор можно поменять и нажать «Применить».", 11.5f, -7497055, false), mlp(3));
            linearLayout6.addView(partsList, mlp(6));
        }
        if (!mod.external) {
            linearLayout7.addView(reviewsBox(mod));
            linearLayout7.addView(myRatingBox(mod, gameDir), mlp(10));
        }
        if (!mod.requirements.isEmpty()) {
            LinearLayout box = box("ТРЕБОВАНИЯ");
            Iterator<String> it2 = mod.requirements.iterator();
            while (it2.hasNext()) {
                box.addView(bullet(it2.next()), mlp(5));
            }
            linearLayout7.addView(box, mlp(10));
        }
        LinearLayout box2 = box("АВТОРЫ");
        if (!mod.authors.isEmpty()) {
            box2.addView(text(mod.authors, 12.0f, -2300697, false), mlp(5));
        }
        if (!mod.port.isEmpty()) {
            box2.addView(text(mod.port, 11.5f, -7497055, false), mlp(4));
        }
        if (!mod.sourceUrl.isEmpty()) {
            TextView text5 = text(mod.sourceTitle + "  ›", 12.0f, -1270178, true);
            text5.setPadding(0, px(6.0f), 0, px(2.0f));
            text5.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ModsPage$$ExternalSyntheticLambda25
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    ModsPage.this.m753lambda$detail$15$rustalkeranomalyModsPage(mod, view);
                }
            });
            box2.addView(text5, mlp(2));
        }
        linearLayout7.addView(box2, mlp(10));
        return scrollView;
    }

    /* renamed from: lambda$detail$14$ru-stalker-anomaly-ModsPage, reason: not valid java name */
    /* synthetic */ void m752lambda$detail$14$rustalkeranomalyModsPage(View view) {
        back();
    }

    /* renamed from: lambda$detail$15$ru-stalker-anomaly-ModsPage, reason: not valid java name */
    /* synthetic */ void m753lambda$detail$15$rustalkeranomalyModsPage(ModDownload.Mod mod, View view) {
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
        if (arrayList.isEmpty()) {
            Bitmap bitmap = mod.coverAsset != null ? ModArt.get(this.ctx, mod.coverAsset) : null;
            if (bitmap == null) {
                bitmap = ModArt.get(this.ctx, "cover_generic");
            }
            if (bitmap != null) {
                imageView.setImageBitmap(bitmap);
            }
        }
        View view = new View(this.ctx);
        view.setBackground(new GradientDrawable(GradientDrawable.Orientation.BOTTOM_TOP, new int[]{-536344570, 526342}));
        aspect.addView(view, new FrameLayout.LayoutParams(-1, px(54.0f), 80));
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setGravity(16);
        linearLayout2.setPadding(px(12.0f), 0, px(12.0f), px(9.0f));
        final TextView text = text("", 12.5f, -1449235, true);
        text.setMaxLines(1);
        text.setEllipsize(TextUtils.TruncateAt.END);
        linearLayout2.addView(text, new LinearLayout.LayoutParams(0, -2, 1.0f));
        final TextView chip = chip("ИЛЛЮСТРАЦИЯ", -7497055);
        chip.setVisibility(8);
        linearLayout2.addView(chip, withLeft(wrap(), 8));
        final TextView text2 = text("", 11.0f, -7497055, true);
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
        final Runnable[] runnableArr = {new Runnable() { // from class: ru.stalker.anomaly.ModsPage$$ExternalSyntheticLambda5
            @Override // java.lang.Runnable
            public final void run() {
                ModsPage.this.m756lambda$gallery$16$rustalkeranomalyModsPage(arrayList, imageView, text, chip, text2, linearLayout3, arrow, arrow2);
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
            aspect2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ModsPage$$ExternalSyntheticLambda6
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    ModsPage.this.m757lambda$gallery$17$rustalkeranomalyModsPage(i, runnableArr, view2);
                }
            });
            LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(px(88.0f), -2);
            if (i > 0) {
                layoutParams3.leftMargin = px(6.0f);
            }
            linearLayout3.addView(aspect2, layoutParams3);
        }
        arrow.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ModsPage$$ExternalSyntheticLambda7
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                ModsPage.this.m758lambda$gallery$18$rustalkeranomalyModsPage(runnableArr, view2);
            }
        });
        arrow2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ModsPage$$ExternalSyntheticLambda8
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                ModsPage.this.m759lambda$gallery$19$rustalkeranomalyModsPage(runnableArr, view2);
            }
        });
        final GestureDetector gestureDetector = new GestureDetector(this.ctx, new GestureDetector.SimpleOnGestureListener() { // from class: ru.stalker.anomaly.ModsPage.4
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
        imageView.setOnTouchListener(new View.OnTouchListener() { // from class: ru.stalker.anomaly.ModsPage$$ExternalSyntheticLambda9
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

    /* renamed from: lambda$gallery$16$ru-stalker-anomaly-ModsPage, reason: not valid java name */
    /* synthetic */ void m756lambda$gallery$16$rustalkeranomalyModsPage(List list, ImageView imageView, TextView textView, TextView textView2, TextView textView3, LinearLayout linearLayout, TextView textView4, TextView textView5) {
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
            ((GradientDrawable) childAt.getForeground()).setStroke(px(2.0f), i == this.shot ? -2523081 : 0);
            childAt.setAlpha(i == this.shot ? 1.0f : 0.62f);
            i++;
        }
        textView4.setVisibility(list.size() > 1 ? 0 : 8);
        textView5.setVisibility(list.size() > 1 ? 0 : 8);
    }

    /* renamed from: lambda$gallery$17$ru-stalker-anomaly-ModsPage, reason: not valid java name */
    /* synthetic */ void m757lambda$gallery$17$rustalkeranomalyModsPage(int i, Runnable[] runnableArr, View view) {
        this.shot = i;
        runnableArr[0].run();
    }

    /* renamed from: lambda$gallery$18$ru-stalker-anomaly-ModsPage, reason: not valid java name */
    /* synthetic */ void m758lambda$gallery$18$rustalkeranomalyModsPage(Runnable[] runnableArr, View view) {
        this.shot--;
        runnableArr[0].run();
    }

    /* renamed from: lambda$gallery$19$ru-stalker-anomaly-ModsPage, reason: not valid java name */
    /* synthetic */ void m759lambda$gallery$19$rustalkeranomalyModsPage(Runnable[] runnableArr, View view) {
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
        final TextView text = text("", 14.0f, -1449235, true);
        text.setGravity(17);
        text.setPadding(px(20.0f), px(8.0f), px(20.0f), px(14.0f));
        text.setBackground(new GradientDrawable(GradientDrawable.Orientation.BOTTOM_TOP, new int[]{-805306368, 0}));
        frameLayout.addView(text, new FrameLayout.LayoutParams(-1, -2, 80));
        TextView text2 = text("✕", 20.0f, -1449235, true);
        text2.setGravity(17);
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(px(44.0f), px(44.0f), 8388661);
        layoutParams.setMargins(0, px(8.0f), px(8.0f), 0);
        frameLayout.addView(text2, layoutParams);
        text2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ModsPage$$ExternalSyntheticLambda15
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                dialog.dismiss();
            }
        });
        final int[] iArr = {this.shot};
        final Runnable runnable = new Runnable() { // from class: ru.stalker.anomaly.ModsPage$$ExternalSyntheticLambda16
            @Override // java.lang.Runnable
            public final void run() {
                ModsPage.this.m754lambda$fullscreen$22$rustalkeranomalyModsPage(iArr, list, imageView, text);
            }
        };
        final GestureDetector gestureDetector = new GestureDetector(this.ctx, new GestureDetector.SimpleOnGestureListener() { // from class: ru.stalker.anomaly.ModsPage.5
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
        imageView.setOnTouchListener(new View.OnTouchListener() { // from class: ru.stalker.anomaly.ModsPage$$ExternalSyntheticLambda17
            @Override // android.view.View.OnTouchListener
            public final boolean onTouch(View view, MotionEvent motionEvent) {
                boolean onTouchEvent;
                onTouchEvent = gestureDetector.onTouchEvent(motionEvent);
                return onTouchEvent;
            }
        });
        dialog.setContentView(frameLayout);
        Lang.watch(frameLayout);
        dialog.setOnDismissListener(new DialogInterface.OnDismissListener() { // from class: ru.stalker.anomaly.ModsPage$$ExternalSyntheticLambda18
            @Override // android.content.DialogInterface.OnDismissListener
            public final void onDismiss(DialogInterface dialogInterface) {
                ModsPage.this.m755lambda$fullscreen$24$rustalkeranomalyModsPage(iArr, dialogInterface);
            }
        });
        runnable.run();
        dialog.show();
    }

    /* renamed from: lambda$fullscreen$22$ru-stalker-anomaly-ModsPage, reason: not valid java name */
    /* synthetic */ void m754lambda$fullscreen$22$rustalkeranomalyModsPage(int[] iArr, List list, ImageView imageView, TextView textView) {
        int size = ((iArr[0] % list.size()) + list.size()) % list.size();
        iArr[0] = size;
        ModDownload.Shot shot = (ModDownload.Shot) list.get(size);
        ModImages.load(this.ctx, shot.url, imageView, 1600);
        textView.setText((shot.caption == null ? "" : shot.caption) + "   ·   " + (iArr[0] + 1) + " / " + list.size() + (shot.art ? "   ·   иллюстрация" : ""));
    }

    /* renamed from: lambda$fullscreen$24$ru-stalker-anomaly-ModsPage, reason: not valid java name */
    /* synthetic */ void m755lambda$fullscreen$24$rustalkeranomalyModsPage(int[] iArr, DialogInterface dialogInterface) {
        this.shot = iArr[0];
        if (this.current != null) {
            render();
        }
    }

    private View warningBox(ModDownload.Mod mod) {
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(0);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setCornerRadius(px(6.0f));
        gradientDrawable.setColor(651716426);
        gradientDrawable.setStroke(px(1.0f), -2133301430);
        linearLayout.setBackground(gradientDrawable);
        linearLayout.setPadding(px(12.0f), px(9.0f), px(12.0f), px(10.0f));
        linearLayout.addView(text("!", 18.0f, WARN, true));
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(1);
        TextView text = text("СОХРАНЕНИЯ", 11.0f, WARN, true);
        text.setLetterSpacing(0.2f);
        linearLayout2.addView(text);
        TextView text2 = text(mod.warningText(), 12.5f, -2300697, false);
        text2.setLineSpacing(0.0f, 1.12f);
        linearLayout2.addView(text2, mlp(3));
        linearLayout.addView(linearLayout2, withLeft(new LinearLayout.LayoutParams(0, -2, 1.0f), 10));
        return linearLayout;
    }

    private View catalogBox(final ModDownload.Mod mod) {
        StringBuilder sb;
        String str;
        String concat;
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        linearLayout.setBackground(ModArt.Frame.of(this.ctx, "frame_card", 0.11f, 16.0f, -14739437));
        linearLayout.setPadding(px(16.0f), px(13.0f), px(16.0f), px(14.0f));
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setGravity(16);
        LinearLayout linearLayout3 = new LinearLayout(this.ctx);
        linearLayout3.setOrientation(1);
        boolean catalogInstalled = this.manager.catalogInstalled(mod);
        String str2 = mod.title;
        if (catalogInstalled) {
            sb = new StringBuilder("«");
            sb.append(str2);
            str = "» установлен";
        } else {
            sb = new StringBuilder("Скачать «");
            sb.append(str2);
            str = "»";
        }
        sb.append(str);
        linearLayout3.addView(text(sb.toString(), 16.0f, -1449235, true));
        String str3 = "";
        String str4 = mod.download == null ? "" : mod.download.contains("github") ? "с Гитхаба автора" : mod.download.contains("moddb") ? "с ModDB" : "со страницы автора";
        if (ModCatalog.browserOnly(mod)) {
            concat = "ModDB отдаёт файлы только через браузер: скачайте архив, затем «Установить скачанный»";
        } else {
            concat = catalogInstalled ? "Обновить можно той же кнопкой" : "Архив качается ".concat(str4);
        }
        if (mod.size > 0) {
            str3 = " · около " + mb(mod.size);
        }
        linearLayout3.addView(text(concat + str3, 12.0f, -1270178, true), mlp(3));
        linearLayout2.addView(linearLayout3, new LinearLayout.LayoutParams(0, -2, 1.0f));
        final boolean browserOnly = ModCatalog.browserOnly(mod);
        TextView slat = this.host.slat(browserOnly ? "Скачать на ModDB" : catalogInstalled ? "Обновить" : "Скачать", true, 42.0f);
        slat.setTextSize(browserOnly ? 13.5f : 15.0f);
        slat.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ModsPage$$ExternalSyntheticLambda1
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ModsPage.this.m748lambda$catalogBox$25$rustalkeranomalyModsPage(browserOnly, mod, view);
            }
        });
        linearLayout2.addView(slat, withLeft(new LinearLayout.LayoutParams(px(browserOnly ? 210.0f : 176.0f), -2), 10));
        if (browserOnly) {
            TextView slat2 = this.host.slat(catalogInstalled ? "Переставить" : "Установить скачанный", false, 42.0f);
            slat2.setTextSize(13.0f);
            slat2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ModsPage$$ExternalSyntheticLambda2
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    ModsPage.this.m750lambda$catalogBox$27$rustalkeranomalyModsPage(mod, view);
                }
            });
            linearLayout2.addView(slat2, withLeft(new LinearLayout.LayoutParams(px(220.0f), -2), 8));
        }
        if (catalogInstalled) {
            TextView slat3 = this.host.slat("Удалить", false, 42.0f);
            slat3.setTextSize(13.5f);
            slat3.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ModsPage$$ExternalSyntheticLambda3
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    ModsPage.this.m751lambda$catalogBox$28$rustalkeranomalyModsPage(mod, view);
                }
            });
            linearLayout2.addView(slat3, withLeft(new LinearLayout.LayoutParams(px(132.0f), -2), 8));
        }
        linearLayout.addView(linearLayout2);
        linearLayout.addView(text("✓ Проверен на совместимость с нашим портом: без шейдеров и движка для ПК.", 12.0f, FREE, true), mlp(9));
        linearLayout.addView(text("После установки лаунчер проверит мод и покажет результат. Включить, выключить и поменять порядок — в «Моих модах».", 11.5f, -7497055, false), mlp(6));
        return linearLayout;
    }

    /* renamed from: lambda$catalogBox$25$ru-stalker-anomaly-ModsPage, reason: not valid java name */
    /* synthetic */ void m748lambda$catalogBox$25$rustalkeranomalyModsPage(boolean z, ModDownload.Mod mod, View view) {
        if (z) {
            this.host.openUrl(mod.download);
        } else {
            this.manager.downloadCatalog(mod, this.mods);
        }
    }

    /* renamed from: lambda$catalogBox$26$ru-stalker-anomaly-ModsPage, reason: not valid java name */
    /* synthetic */ void m749lambda$catalogBox$26$rustalkeranomalyModsPage(ModDownload.Mod mod, Uri uri) {
        if (uri != null) {
            this.manager.importForCatalog(mod, uri);
        }
    }

    /* renamed from: lambda$catalogBox$27$ru-stalker-anomaly-ModsPage, reason: not valid java name */
    /* synthetic */ void m750lambda$catalogBox$27$rustalkeranomalyModsPage(final ModDownload.Mod mod, View view) {
        this.host.pickArchive(new Consumer() { // from class: ru.stalker.anomaly.ModsPage$$ExternalSyntheticLambda20
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                ModsPage.this.m749lambda$catalogBox$26$rustalkeranomalyModsPage(mod, (Uri) obj);
            }
        });
    }

    /* renamed from: lambda$catalogBox$28$ru-stalker-anomaly-ModsPage, reason: not valid java name */
    /* synthetic */ void m751lambda$catalogBox$28$rustalkeranomalyModsPage(ModDownload.Mod mod, View view) {
        this.manager.removeCatalog(mod);
        this.host.toast("«" + mod.title + "» удалён");
        render();
    }

    private View installBox(final ModDownload.Mod mod, final File file) {
        if (mod.external) {
            return catalogBox(mod);
        }
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        GradientDrawable gradientDrawable = new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT, new int[]{-14739437, -15395825});
        gradientDrawable.setCornerRadius(px(8.0f));
        gradientDrawable.setStroke(px(1.0f), 1440775984);
        linearLayout.setBackground(gradientDrawable);
        linearLayout.setPadding(px(14.0f), px(11.0f), px(14.0f), px(12.0f));
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        LinearLayout linearLayout3 = new LinearLayout(this.ctx);
        linearLayout3.setOrientation(1);
        final TextView text = text("Установить «" + mod.title + "»", 16.0f, -1449235, true);
        linearLayout3.addView(text);
        final TextView text2 = text("", 12.5f, -1270178, true);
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
        final TextView text3 = text("", 11.5f, -7497055, false);
        text3.setMaxLines(2);
        linearLayout.addView(text3, mlp(5));
        final TextView text4 = text("", 12.0f, -7497055, false);
        text4.setLineSpacing(0.0f, 1.1f);
        linearLayout.addView(text4, mlp(8));
        final Runnable runnable = new Runnable() { // from class: ru.stalker.anomaly.ModsPage$$ExternalSyntheticLambda37
            @Override // java.lang.Runnable
            public final void run() {
                ModsPage.this.m762lambda$installBox$29$rustalkeranomalyModsPage(file, mod, text, text2, progressLine, text3, slat, slat2, text4);
            }
        };
        this.refreshers.add(runnable);
        runnable.run();
        slat.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ModsPage$$ExternalSyntheticLambda38
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ModsPage.this.m763lambda$installBox$30$rustalkeranomalyModsPage(mod, file, runnable, view);
            }
        });
        slat2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ModsPage$$ExternalSyntheticLambda39
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ModsPage.this.m767lambda$installBox$34$rustalkeranomalyModsPage(mod, file, view);
            }
        });
        return linearLayout;
    }

    /* renamed from: lambda$installBox$29$ru-stalker-anomaly-ModsPage, reason: not valid java name */
    /* synthetic */ void m762lambda$installBox$29$rustalkeranomalyModsPage(File file, ModDownload.Mod mod, TextView textView, TextView textView2, ProgressLine progressLine, TextView textView3, TextView textView4, TextView textView5, TextView textView6) {
        String str;
        String str2;
        ModDownload.Installed installed = ModDownload.installed(file, mod.dir);
        Set<String> chosenParts = chosenParts(mod, installed);
        DownloadService.State state = DownloadService.state;
        boolean z = state.running && mod.id.equals(state.mod);
        boolean z2 = state.running && !z;
        boolean z3 = installed != null;
        boolean z4 = z3 && !installed.manual && mod.version.equals(installed.version) && installed.parts.equals(chosenParts);
        long bytesToGet = ModDownload.bytesToGet(file, mod, chosenParts);
        str = "";
        if (z) {
            textView.setText("Загрузка «" + mod.title + "»");
            textView2.setText((state.status == null || state.status.isEmpty()) ? "Загрузка…" : state.status);
            progressLine.set(state.total > 0 ? state.done / state.total : -1.0f);
            textView3.setText(state.total > 0 ? DownloadService.describe(state) : "");
            textView4.setText("Остановить");
        } else {
            progressLine.set((z3 && z4) ? 1.0f : 0.0f);
            if (!z3) {
                textView.setText("Установить «" + mod.title + "»");
                textView2.setText("Не установлен");
                textView4.setText("Установить");
            } else if (installed.manual) {
                textView.setText("«" + mod.title + "» в папке игры");
                textView2.setText("Установлен вручную");
                textView4.setText("Докачать");
            } else if (!mod.version.equals(installed.version)) {
                textView.setText("Обновить «" + mod.title + "»");
                textView2.setText("Установлена версия " + installed.version + " — вышла новая");
                textView4.setText("Обновить");
            } else if (z4) {
                textView.setText("«" + mod.title + "» установлен");
                textView2.setText("Версия " + installed.version + " · всё на месте");
                textView4.setText("Проверить");
            } else {
                textView.setText("«" + mod.title + "» установлен");
                textView2.setText("Выбор дополнений изменён");
                textView4.setText("Применить");
            }
            long availableBytes = file == null ? 0L : new StatFs(file.getAbsolutePath()).getAvailableBytes();
            if (state.error == null || !mod.id.equals(state.mod) || state.running) {
                str2 = "";
            } else {
                str2 = "Ошибка: " + state.error + "  ";
            }
            if (bytesToGet > 0) {
                str = "Осталось скачать: " + mb(bytesToGet) + " (на телефоне свободно " + ModDownload.gb(availableBytes) + " ГБ)";
            } else if (z3) {
                str = "Все файлы на месте";
            }
            textView3.setText(str2 + str);
        }
        textView4.setEnabled(!z2);
        textView4.setAlpha(z2 ? 0.4f : 1.0f);
        textView5.setVisibility((!z3 || z) ? 8 : 0);
        textView6.setText(z ? "Мод включится, когда скачается целиком — до этого игра идёт без него." : z3 ? "Мод включён — игра подключит его при следующем запуске. Чтобы играть без мода, удалите его." : "После установки мод включится сам. Чтобы играть без мода, его можно удалить.");
    }

    /* renamed from: lambda$installBox$30$ru-stalker-anomaly-ModsPage, reason: not valid java name */
    /* synthetic */ void m763lambda$installBox$30$rustalkeranomalyModsPage(ModDownload.Mod mod, File file, Runnable runnable, View view) {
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

    /* renamed from: lambda$installBox$34$ru-stalker-anomaly-ModsPage, reason: not valid java name */
    /* synthetic */ void m767lambda$installBox$34$rustalkeranomalyModsPage(final ModDownload.Mod mod, final File file, View view) {
        new Lang.Builder(this.ctx, android.R.style.Theme.DeviceDefault.Dialog.Alert).setTitle("Удалить мод «" + mod.title + "»?").setMessage("Файлы мода удалятся из папки игры, и игра пойдёт без него. " + mod.warningText()).setPositiveButton("Удалить", new DialogInterface.OnClickListener() { // from class: ru.stalker.anomaly.ModsPage$$ExternalSyntheticLambda14
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                ModsPage.this.m766lambda$installBox$33$rustalkeranomalyModsPage(file, mod, dialogInterface, i);
            }
        }).setNegativeButton("Отмена", (DialogInterface.OnClickListener) null).show();
    }

    /* renamed from: lambda$installBox$33$ru-stalker-anomaly-ModsPage, reason: not valid java name */
    /* synthetic */ void m766lambda$installBox$33$rustalkeranomalyModsPage(final File file, final ModDownload.Mod mod, DialogInterface dialogInterface, int i) {
        this.io.execute(new Runnable() { // from class: ru.stalker.anomaly.ModsPage$$ExternalSyntheticLambda23
            @Override // java.lang.Runnable
            public final void run() {
                ModsPage.this.m765lambda$installBox$32$rustalkeranomalyModsPage(file, mod);
            }
        });
    }

    /* renamed from: lambda$installBox$32$ru-stalker-anomaly-ModsPage, reason: not valid java name */
    /* synthetic */ void m765lambda$installBox$32$rustalkeranomalyModsPage(File file, ModDownload.Mod mod) {
        final boolean remove = ModDownload.remove(file, mod.dir, mod.id);
        this.ui.post(new Runnable() { // from class: ru.stalker.anomaly.ModsPage$$ExternalSyntheticLambda22
            @Override // java.lang.Runnable
            public final void run() {
                ModsPage.this.m764lambda$installBox$31$rustalkeranomalyModsPage(remove);
            }
        });
    }

    /* renamed from: lambda$installBox$31$ru-stalker-anomaly-ModsPage, reason: not valid java name */
    /* synthetic */ void m764lambda$installBox$31$rustalkeranomalyModsPage(boolean z) {
        if (!z) {
            this.host.toast("Не все файлы удалось удалить");
        }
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
                switchView.setListener(new SettingsWidgets.OnToggle() { // from class: ru.stalker.anomaly.ModsPage$$ExternalSyntheticLambda10
                    @Override // ru.stalker.anomaly.SettingsWidgets.OnToggle
                    public final void toggled(boolean z3) {
                        ModsPage.this.m781lambda$partsList$35$rustalkeranomalyModsPage(mod, file, str, z3);
                    }
                });
                arrayList.add(switchView);
                View switchRow = switchRow(part.title, part.about, switchView);
                ((LinearLayout) switchRow).addView(text(j > 0 ? mb(j) : "", 11.0f, -7497055, true), 1, withLeft(wrap(), 6));
                linearLayout.addView(switchRow, mlp(z2 ? 0 : 5));
                z2 = false;
            }
        }
        this.refreshers.add(new Runnable() { // from class: ru.stalker.anomaly.ModsPage$$ExternalSyntheticLambda11
            @Override // java.lang.Runnable
            public final void run() {
                ModsPage.lambda$partsList$36(ModDownload.Mod.this, arrayList);
            }
        });
        return linearLayout;
    }

    /* renamed from: lambda$partsList$35$ru-stalker-anomaly-ModsPage, reason: not valid java name */
    /* synthetic */ void m781lambda$partsList$35$rustalkeranomalyModsPage(ModDownload.Mod mod, File file, String str, boolean z) {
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

    static /* synthetic */ void lambda$partsList$36(ModDownload.Mod mod, List list) {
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
        linearLayout.addView(text((stat == null || stat.votes == 0) ? "—" : String.format(RU, "%.1f", Double.valueOf(stat.rating)), 30.0f, -1449235, true));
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
        linearLayout2.addView(text(str, 11.0f, -7497055, false), mlp(2));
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
                TextView text = text((i4 + 1) + " ★", 11.0f, -7497055, z);
                text.setMinWidth(px(26.0f));
                linearLayout3.addView(text);
                ProgressLine progressLine = new ProgressLine(this.ctx);
                progressLine.color = STAR;
                progressLine.set(stat.dist[i4] == 0 ? 0.0f : Math.max(0.02f, stat.dist[i4] / i2));
                linearLayout3.addView(progressLine, withLeft(new LinearLayout.LayoutParams(0, px(6.0f), 1.0f), 6));
                TextView text2 = text(count(stat.dist[i4]), 11.0f, -7497055, false);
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
        final TextView text = text(str, 11.5f, -7497055, false);
        box.addView(text, mlp(5));
        stars.listener = new Stars.OnRate() { // from class: ru.stalker.anomaly.ModsPage$$ExternalSyntheticLambda19
            @Override // ru.stalker.anomaly.ModsPage.Stars.OnRate
            public final void rated(int i) {
                ModsPage.this.m775lambda$myRatingBox$39$rustalkeranomalyModsPage(text, installed, mod, i);
            }
        };
        return box;
    }

    /* renamed from: lambda$myRatingBox$39$ru-stalker-anomaly-ModsPage, reason: not valid java name */
    /* synthetic */ void m775lambda$myRatingBox$39$rustalkeranomalyModsPage(TextView textView, ModDownload.Installed installed, final ModDownload.Mod mod, final int i) {
        if (this.rating) {
            return;
        }
        this.rating = true;
        textView.setText("Отправляю…");
        final File shopDir = this.host.shopDir();
        final String str = (installed == null || installed.version == null) ? mod.version : installed.version;
        this.io.execute(new Runnable() { // from class: ru.stalker.anomaly.ModsPage$$ExternalSyntheticLambda27
            @Override // java.lang.Runnable
            public final void run() {
                ModsPage.this.m774lambda$myRatingBox$38$rustalkeranomalyModsPage(shopDir, mod, str, i);
            }
        });
    }

    /* renamed from: lambda$myRatingBox$38$ru-stalker-anomaly-ModsPage, reason: not valid java name */
    /* synthetic */ void m774lambda$myRatingBox$38$rustalkeranomalyModsPage(File file, final ModDownload.Mod mod, String str, final int i) {
        final String exc;
        final ModApi.Stat stat;
        try {
            stat = ModApi.rate(this.ctx, file, mod.id, str, i);
            exc = null;
        } catch (Exception e) {
            exc = e.getMessage() == null ? e.toString() : e.getMessage();
            stat = null;
        }
        this.ui.post(new Runnable() { // from class: ru.stalker.anomaly.ModsPage$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                ModsPage.this.m773lambda$myRatingBox$37$rustalkeranomalyModsPage(stat, mod, exc, i);
            }
        });
    }

    /* renamed from: lambda$myRatingBox$37$ru-stalker-anomaly-ModsPage, reason: not valid java name */
    /* synthetic */ void m773lambda$myRatingBox$37$rustalkeranomalyModsPage(ModApi.Stat stat, ModDownload.Mod mod, String str, int i) {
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
        if (mod.external) {
            return this.manager.catalogInstalled(mod) ? "УСТАНОВЛЕН" : "";
        }
        DownloadService.State state = DownloadService.state;
        if (state.running && mod.id.equals(state.mod)) {
            return "КАЧАЕТСЯ";
        }
        ModDownload.Installed installed = this.host.gameDir() == null ? null : ModDownload.installed(this.host.gameDir(), mod.dir);
        return installed == null ? "" : (installed.manual || mod.version.equals(installed.version)) ? "УСТАНОВЛЕН" : "ОБНОВЛЕНИЕ";
    }

    private int stateColor(ModDownload.Mod mod) {
        return stateLabel(mod).equals("УСТАНОВЛЕН") ? -2523081 : -1270178;
    }

    private View statsLine(ModDownload.Mod mod, float f) {
        String str;
        String str2;
        String str3;
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setGravity(16);
        if (mod.external) {
            String str4 = (mod.download == null || !mod.download.contains("github")) ? (mod.download == null || !mod.download.contains("moddb")) ? "страница автора" : "ModDB" : "Гитхаб";
            if (mod.authors.isEmpty()) {
                str3 = "";
            } else {
                str3 = mod.authors + " · ";
            }
            TextView text = text(str3 + str4, f * 0.95f, -7497055, true);
            text.setSingleLine(true);
            text.setEllipsize(TextUtils.TruncateAt.END);
            linearLayout.addView(text);
            return linearLayout;
        }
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
        TextView text2 = text(str2, f - 1.0f, -7497055, true);
        text2.setMaxLines(1);
        text2.setEllipsize(TextUtils.TruncateAt.END);
        linearLayout.addView(text2, withLeft(new LinearLayout.LayoutParams(0, -2, 1.0f), 6));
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
            return -7497055;
        }
        return stat.rating >= 3.8d ? FREE : stat.rating >= 3.0d ? -1270178 : -2594998;
    }

    private ImageView cover(ModDownload.Mod mod, int i) {
        String str;
        ImageView imageView = new ImageView(this.ctx);
        imageView.setScaleType(ImageView.ScaleType.CENTER_CROP);
        if (mod.tags.contains("Оружие")) {
            str = "cover_weapons";
        } else if (mod.tags.contains("Звук")) {
            str = "cover_sound";
        } else {
            str = (mod.tags.contains("Графика") || mod.tags.contains("Текстуры")) ? "cover_graphics" : "cover_generic";
        }
        Bitmap bitmap = mod.coverAsset != null ? ModArt.get(this.ctx, mod.coverAsset) : null;
        if (bitmap == null) {
            bitmap = ModArt.get(this.ctx, str);
        }
        if (bitmap != null) {
            imageView.setImageBitmap(bitmap);
        }
        if (mod.cover != null) {
            ModImages.load(this.ctx, mod.cover, imageView, i);
        }
        return imageView;
    }

    private View fact(String str, String str2, int i) {
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(0);
        TextView text = text(str, 10.0f, -7497055, true);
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
            TextView text = text(str, 10.5f, -2300697, true);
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
        gradientDrawable.setStroke(px(1.0f), 652246832);
        linearLayout.setBackground(gradientDrawable);
        linearLayout.setPadding(px(10.0f), px(8.0f), px(10.0f), px(9.0f));
        View view = new View(this.ctx);
        GradientDrawable gradientDrawable2 = new GradientDrawable();
        gradientDrawable2.setCornerRadius(px(2.0f));
        gradientDrawable2.setColor(-2523081);
        view.setBackground(gradientDrawable2);
        linearLayout.addView(view, new LinearLayout.LayoutParams(px(3.0f), -1));
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(1);
        linearLayout2.addView(text(str, 13.5f, -1449235, true));
        TextView text = text(str2, 11.5f, -7497055, false);
        text.setLineSpacing(0.0f, 1.1f);
        linearLayout2.addView(text, mlp(3));
        linearLayout.addView(linearLayout2, withLeft(new LinearLayout.LayoutParams(0, -2, 1.0f), 9));
        return linearLayout;
    }

    View bullet(String str) {
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.addView(text("•", 12.0f, -2523081, true));
        TextView text = text(str, 12.0f, -2300697, false);
        text.setLineSpacing(0.0f, 1.08f);
        linearLayout.addView(text, withLeft(new LinearLayout.LayoutParams(0, -2, 1.0f), 6));
        return linearLayout;
    }

    LinearLayout box(String str) {
        LinearLayout tile = tile();
        tile.setPadding(px(16.0f), px(14.0f), px(16.0f), px(15.0f));
        tile.addView(section(str));
        return tile;
    }

    TextView section(String str) {
        TextView text = text(str, 11.0f, -2523081, true);
        text.setLetterSpacing(0.2f);
        return text;
    }

    private LinearLayout.LayoutParams navLp() {
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, px(46.0f));
        layoutParams.setMargins(px(2.0f), px(7.0f), px(2.0f), 0);
        return layoutParams;
    }

    TextView navItem(String str) {
        TextView text = text(str.toUpperCase(new Locale("ru")), 12.5f, -2300697, true);
        text.setLetterSpacing(0.05f);
        text.setSingleLine(true);
        text.setGravity(16);
        text.setPadding(px(14.0f), 0, px(8.0f), 0);
        return text;
    }

    void styleNav(TextView textView, boolean z) {
        BitmapDrawable bitmapDrawable;
        textView.setBackground(ModArt.Frame.of(this.ctx, z ? "nav_plate_on" : "nav_plate", 0.12f, 11.0f, z ? -13097706 : -15264485));
        textView.setTextColor(z ? -1449235 : -2300697);
        String str = this.navIcon.get(textView);
        Bitmap bitmap = str == null ? null : ModArt.get(this.ctx, str);
        if (bitmap != null) {
            bitmapDrawable = new BitmapDrawable(this.ctx.getResources(), bitmap);
            bitmapDrawable.setBounds(0, 0, px(22.0f), px(22.0f));
            bitmapDrawable.setAlpha(z ? 255 : 170);
        } else {
            bitmapDrawable = null;
        }
        textView.setCompoundDrawables(bitmapDrawable, null, null, null);
        textView.setCompoundDrawablePadding(px(10.0f));
    }

    private GradientDrawable barDrawable() {
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(-2523081);
        gradientDrawable.setSize(px(3.0f), px(22.0f));
        return gradientDrawable;
    }

    private TextView arrow(String str) {
        TextView text = text(str, 20.0f, -1449235, true);
        text.setGravity(17);
        text.setPadding(0, 0, 0, px(3.0f));
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setShape(1);
        gradientDrawable.setColor(-1879048192);
        gradientDrawable.setStroke(px(1.0f), 1625325360);
        text.setBackground(gradientDrawable);
        return text;
    }

    private View message(String str, String str2) {
        LinearLayout tile = tile();
        TextView text = text(str, 13.5f, -2300697, false);
        text.setLineSpacing(0.0f, 1.15f);
        tile.addView(text);
        if (str2 != null) {
            TextView slat = this.host.slat(str2, true, 40.0f);
            slat.setTextSize(14.0f);
            slat.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ModsPage$$ExternalSyntheticLambda35
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    ModsPage.this.m772lambda$message$40$rustalkeranomalyModsPage(view);
                }
            });
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(px(220.0f), -2);
            layoutParams.topMargin = px(10.0f);
            tile.addView(slat, layoutParams);
        }
        return tile;
    }

    /* renamed from: lambda$message$40$ru-stalker-anomaly-ModsPage, reason: not valid java name */
    /* synthetic */ void m772lambda$message$40$rustalkeranomalyModsPage(View view) {
        load();
    }

    View switchRow(String str, String str2, final SettingsWidgets.SwitchView switchView) {
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setCornerRadius(px(6.0f));
        gradientDrawable.setColor(855638016);
        gradientDrawable.setStroke(px(1.0f), 870350640);
        linearLayout.setBackground(gradientDrawable);
        linearLayout.setPadding(px(10.0f), px(7.0f), px(10.0f), px(7.0f));
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(1);
        linearLayout2.addView(text(str, 14.0f, -1449235, true));
        TextView text = text(str2, 11.0f, -7497055, false);
        text.setMaxLines(2);
        linearLayout2.addView(text, mlp(2));
        linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(0, -2, 1.0f));
        linearLayout.addView(switchView, withLeft(wrap(), 8));
        linearLayout.setClickable(true);
        linearLayout.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ModsPage$$ExternalSyntheticLambda21
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ModsPage.lambda$switchRow$41(SettingsWidgets.SwitchView.this, view);
            }
        });
        return linearLayout;
    }

    static /* synthetic */ void lambda$switchRow$41(SettingsWidgets.SwitchView switchView, View view) {
        if (switchView.isEnabled()) {
            switchView.performClick();
        }
    }

    TextView chip(String str, int i) {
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

    void rounded(View view, float f, int i) {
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
            this.color = -2523081;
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

    static String mb(long j) {
        if (j >= 1000000000) {
            return ModDownload.gb(j) + " ГБ";
        }
        if (j >= 1000000) {
            return Math.round(j / 1000000.0d) + " МБ";
        }
        return Math.max(1L, Math.round(j / 1000.0d)) + " КБ";
    }

    LinearLayout tile() {
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        if (ModArt.get(this.ctx, "frame_panel") != null) {
            linearLayout.setBackground(ModArt.Frame.of(this.ctx, "frame_panel", 0.13f, 16.0f, 0));
            linearLayout.setPadding(px(16.0f), px(13.0f), px(16.0f), px(13.0f));
            return linearLayout;
        }
        linearLayout.setBackground(new SettingsWidgets.TileBg(this.ctx));
        linearLayout.setPadding(px(12.0f), px(9.0f), px(12.0f), px(9.0f));
        return linearLayout;
    }

    TextView text(String str, float f, int i, boolean z) {
        TextView textView = new TextView(this.ctx);
        textView.setText(str);
        textView.setTextSize(f);
        textView.setTextColor(i);
        textView.setTypeface(z ? SettingsWidgets.COND : SettingsWidgets.COND_REG);
        textView.setIncludeFontPadding(false);
        return textView;
    }

    LinearLayout.LayoutParams wrap() {
        return new LinearLayout.LayoutParams(-2, -2);
    }

    LinearLayout.LayoutParams withLeft(LinearLayout.LayoutParams layoutParams, int i) {
        layoutParams.leftMargin = px(i);
        return layoutParams;
    }

    LinearLayout.LayoutParams withTop(LinearLayout.LayoutParams layoutParams, int i) {
        layoutParams.topMargin = px(i);
        return layoutParams;
    }

    LinearLayout.LayoutParams mlp(int i) {
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.topMargin = px(i);
        return layoutParams;
    }

    int px(float f) {
        return Math.round(SettingsWidgets.dp(this.ctx, f));
    }
}
