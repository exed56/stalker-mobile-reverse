package ru.stalker.anomaly;

import android.app.AlertDialog;
import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.Context;
import android.content.DialogInterface;
import android.content.SharedPreferences;
import android.graphics.Bitmap;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import android.text.Editable;
import android.text.TextUtils;
import android.text.TextWatcher;
import android.util.Base64;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.CheckBox;
import android.widget.CompoundButton;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import java.io.File;
import java.io.IOException;
import java.io.RandomAccessFile;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Objects;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.function.Consumer;
import org.json.JSONArray;
import org.json.JSONObject;
import ru.stalker.anomaly.Lang;
import ru.stalker.anomaly.ModArt;
import ru.stalker.anomaly.ModCatalog;
import ru.stalker.anomaly.ModCheck;
import ru.stalker.anomaly.ModDownload;
import ru.stalker.anomaly.ModImport;
import ru.stalker.anomaly.ModLibrary;
import ru.stalker.anomaly.ModsPage;
import ru.stalker.anomaly.SettingsWidgets;

/* loaded from: classes.dex */
final class ModManager {
    static final int AMBER = -2064592;
    static final int BLUE = -8408352;
    static final int GREEN = -7353510;
    static final int ORANGE = -2063046;
    static final int RED = -2074038;
    private ModImport.Archive archive;
    private ModCheck.BuildReport build;
    private boolean checking;
    private final Context ctx;
    private String detail;
    private final ModsPage.Host host;
    private boolean importBusy;
    private boolean importCancel;
    private long importDone;
    private String importError;
    private ModImport.Result importResult;
    private String importTitle;
    private long importTotal;
    private ModLibrary lib;
    private final Host mh;
    private final SharedPreferences prefs;
    private final ModsPage ui;
    private final ExecutorService io = Executors.newSingleThreadExecutor();
    private final Handler main = new Handler(Looper.getMainLooper());
    private final Map<String, ModCheck.Report> reports = new HashMap();
    private final Map<String, Long> reportStamp = new HashMap();
    private String checkingName = "";
    private final List<ModImport.Option> chosen = new ArrayList();
    private String importStage = "";

    interface Host {
        void openMode(String str);

        void openShop();

        void pickArchive(Consumer<Uri> consumer);

        void rerender();
    }

    private static int levelColor(int i) {
        return i == 3 ? RED : i == 2 ? AMBER : i == 1 ? GREEN : BLUE;
    }

    private static int verdictColor(int i) {
        if (i == 0) {
            return GREEN;
        }
        if (i == 1) {
            return AMBER;
        }
        if (i == 2) {
            return ORANGE;
        }
        if (i != 3) {
            return -7497055;
        }
        return RED;
    }

    ModManager(Context context, ModsPage modsPage, ModsPage.Host host, Host host2) {
        this.ctx = context;
        this.ui = modsPage;
        this.host = host;
        this.mh = host2;
        this.prefs = host.prefs();
    }

    private ModLibrary lib() {
        File gameDir = this.host.gameDir();
        if (gameDir == null) {
            return null;
        }
        ModLibrary modLibrary = this.lib;
        if (modLibrary == null || !gameDir.equals(modLibrary.gameDir)) {
            this.lib = new ModLibrary(gameDir);
            this.reports.clear();
            this.build = null;
        }
        Iterator it = new ArrayList(this.lib.mods).iterator();
        while (it.hasNext()) {
            ModLibrary.Mod mod = (ModLibrary.Mod) it.next();
            if (mod.title == null || mod.title.isEmpty()) {
                String shopTitle = this.ui.shopTitle(mod.id);
                if (shopTitle != null) {
                    mod.title = shopTitle;
                }
            }
        }
        return this.lib;
    }

    boolean back() {
        if (this.detail == null) {
            return false;
        }
        this.detail = null;
        this.mh.rerender();
        return true;
    }

    boolean busy() {
        return this.importBusy;
    }

    String[] railSummary() {
        ModLibrary lib = lib();
        if (lib == null) {
            return new String[]{"ПАПКА ИГРЫ НЕ ВЫБРАНА", "Укажите её в настройках"};
        }
        Iterator<ModLibrary.Mod> it = lib.mods.iterator();
        int i = 0;
        while (it.hasNext()) {
            if (it.next().enabled) {
                i++;
            }
        }
        if (lib.mods.isEmpty()) {
            return new String[]{"МОДОВ ПОКА НЕТ", "Возьмите на витрине или добавьте свой"};
        }
        if (lib.allOff()) {
            return new String[]{"МОДЫ ВЫКЛЮЧЕНЫ", "Игра запустится без модов"};
        }
        return new String[]{"ВКЛЮЧЕНО: " + i + " ИЗ " + lib.mods.size(), "Сборка «" + activeProfile().name + "»"};
    }

    private static long stamp(ModLibrary.Mod mod) {
        long j = 0;
        for (File file : mod.archives) {
            j = (j * 31) + file.length() + file.lastModified();
        }
        return j;
    }

    void recheck(boolean z) {
        final ModLibrary lib = lib();
        if (lib == null || this.checking) {
            return;
        }
        lib.reload();
        if (z) {
            this.reports.clear();
            this.reportStamp.clear();
        }
        final ArrayList arrayList = new ArrayList();
        for (ModLibrary.Mod mod : lib.mods) {
            Long l = this.reportStamp.get(mod.id);
            if (l == null || l.longValue() != stamp(mod)) {
                arrayList.add(mod);
            }
        }
        this.checking = true;
        this.io.execute(new Runnable() { // from class: ru.stalker.anomaly.ModManager$$ExternalSyntheticLambda27
            @Override // java.lang.Runnable
            public final void run() {
                ModManager.this.m701lambda$recheck$2$rustalkeranomalyModManager(arrayList, lib);
            }
        });
    }

    /* renamed from: lambda$recheck$2$ru-stalker-anomaly-ModManager, reason: not valid java name */
    /* synthetic */ void m701lambda$recheck$2$rustalkeranomalyModManager(List list, ModLibrary modLibrary) {
        final ModCheck.Report report;
        Iterator it = list.iterator();
        while (it.hasNext()) {
            final ModLibrary.Mod mod = (ModLibrary.Mod) it.next();
            this.checkingName = mod.name();
            Handler handler = this.main;
            Host host = this.mh;
            Objects.requireNonNull(host);
            handler.post(new ModManager$$ExternalSyntheticLambda31(host));
            try {
                report = ModCheck.check(this.ctx, ModImport.files(modLibrary, mod));
            } catch (Throwable th) {
                ModCheck.Report report2 = new ModCheck.Report();
                report2.add(2, "Мод не удалось проверить", String.valueOf(th.getMessage()));
                report = report2;
            }
            report.verified = (mod.marker == null || mod.local) ? false : true;
            final long stamp = stamp(mod);
            this.main.post(new Runnable() { // from class: ru.stalker.anomaly.ModManager$$ExternalSyntheticLambda32
                @Override // java.lang.Runnable
                public final void run() {
                    ModManager.this.m699lambda$recheck$0$rustalkeranomalyModManager(mod, report, stamp);
                }
            });
        }
        this.main.post(new Runnable() { // from class: ru.stalker.anomaly.ModManager$$ExternalSyntheticLambda33
            @Override // java.lang.Runnable
            public final void run() {
                ModManager.this.m700lambda$recheck$1$rustalkeranomalyModManager();
            }
        });
    }

    /* renamed from: lambda$recheck$0$ru-stalker-anomaly-ModManager, reason: not valid java name */
    /* synthetic */ void m699lambda$recheck$0$rustalkeranomalyModManager(ModLibrary.Mod mod, ModCheck.Report report, long j) {
        this.reports.put(mod.id, report);
        this.reportStamp.put(mod.id, Long.valueOf(j));
    }

    /* renamed from: lambda$recheck$1$ru-stalker-anomaly-ModManager, reason: not valid java name */
    /* synthetic */ void m700lambda$recheck$1$rustalkeranomalyModManager() {
        this.checking = false;
        rebuild();
        this.mh.rerender();
    }

    private void rebuild() {
        ModLibrary lib = lib();
        if (lib == null) {
            return;
        }
        this.build = ModCheck.build(this.ctx, lib, lib.enabled(), this.reports);
    }

    private int verdict(ModLibrary.Mod mod) {
        ModCheck.Report report = this.reports.get(mod.id);
        if (report == null) {
            return -1;
        }
        int i = report.verdict;
        if (i == 0) {
            Iterator<ModCheck.Finding> it = report.findings.iterator();
            while (it.hasNext()) {
                if (it.next().level >= 2) {
                    i = 1;
                }
            }
        }
        ModCheck.BuildReport buildReport = this.build;
        List<ModCheck.Finding> list = buildReport == null ? null : buildReport.perMod.get(mod.id);
        if (list != null && mod.enabled) {
            for (ModCheck.Finding finding : list) {
                if (finding.level >= 2 && i < 1) {
                    i = 1;
                }
                if (finding.title.startsWith("Ждёт") && i < 2) {
                    i = 2;
                }
            }
        }
        return i;
    }

    private static String verdictText(int i, boolean z) {
        if (i == 0) {
            return z ? "Проверен нами" : "Совместим";
        }
        if (i == 1) {
            return "Есть подсказки по совместимости";
        }
        if (i == 2) {
            return "Работает частично";
        }
        if (i == 3) {
            return "Не работает";
        }
        return "Проверяю…";
    }

    private static String levelMark(int i) {
        if (i == 3) {
            return "✕";
        }
        return i == 2 ? "!" : i == 1 ? "✓" : "i";
    }

    View mine() {
        ModLibrary lib = lib();
        if (lib == null) {
            return simplePage("МОИ МОДЫ", "Сначала укажите папку «Аномалии» в настройках или скачайте игру.");
        }
        String str = this.detail;
        if (str != null) {
            ModLibrary.Mod find = lib.find(str);
            if (find != null) {
                return modPage(find);
            }
            this.detail = null;
        }
        if (!this.checking) {
            int size = lib.mods.size();
            lib.reload();
            if (lib.mods.size() != size) {
                rebuild();
            }
            lib();
        }
        if (!this.checking && needsCheck(lib)) {
            this.main.post(new Runnable() { // from class: ru.stalker.anomaly.ModManager$$ExternalSyntheticLambda23
                @Override // java.lang.Runnable
                public final void run() {
                    ModManager.this.m684lambda$mine$3$rustalkeranomalyModManager();
                }
            });
        }
        ScrollView scrollView = new ScrollView(this.ctx);
        scrollView.setFillViewport(true);
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        scrollView.addView(linearLayout);
        FrameLayout frameLayout = new FrameLayout(this.ctx);
        Context context = this.ctx;
        ModArt.CoverView coverView = new ModArt.CoverView(context, ModArt.get(context, "banner_mine"));
        coverView.fade = 1;
        coverView.focusX = 1.0f;
        frameLayout.addView(coverView, new FrameLayout.LayoutParams(-1, -1));
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setGravity(16);
        linearLayout2.setPadding(this.ui.px(16.0f), this.ui.px(10.0f), this.ui.px(12.0f), this.ui.px(10.0f));
        LinearLayout linearLayout3 = new LinearLayout(this.ctx);
        linearLayout3.setOrientation(1);
        Iterator<ModLibrary.Mod> it = lib.mods.iterator();
        int i = 0;
        while (it.hasNext()) {
            if (it.next().enabled) {
                i++;
            }
        }
        linearLayout3.addView(title("МОИ МОДЫ"));
        linearLayout3.addView(kicker(lib.mods.size() + " " + ShopPage.plural(lib.mods.size(), "мод", "мода", "модов") + " · включено " + i + " · сборка «" + activeProfile().name + "»"), this.ui.mlp(2));
        linearLayout3.addView(gameToggle(lib), this.ui.withTop(new LinearLayout.LayoutParams(this.ui.px(232.0f), this.ui.px(40.0f)), 10));
        linearLayout2.addView(linearLayout3, new LinearLayout.LayoutParams(0, -2, 1.0f));
        if (!lib.mods.isEmpty()) {
            linearLayout2.addView(compatCard(lib), new LinearLayout.LayoutParams(this.ui.px(246.0f), this.ui.px(100.0f)));
        }
        frameLayout.addView(linearLayout2, new FrameLayout.LayoutParams(-1, -2));
        linearLayout.addView(frameLayout, new LinearLayout.LayoutParams(-1, this.ui.px(122.0f)));
        linearLayout.addView(new ModArt.Hazard(this.ctx), new LinearLayout.LayoutParams(-1, this.ui.px(5.0f)));
        LinearLayout linearLayout4 = new LinearLayout(this.ctx);
        linearLayout4.setOrientation(1);
        linearLayout4.setPadding(this.ui.px(14.0f), this.ui.px(10.0f), this.ui.px(16.0f), this.ui.px(18.0f));
        linearLayout.addView(linearLayout4);
        if (lib.mods.isEmpty()) {
            linearLayout4.addView(emptyState(), this.ui.mlp(4));
            return scrollView;
        }
        if (lib.allOff()) {
            linearLayout4.addView(banner(AMBER, "Все моды выключены", "Игра запустится как без модов. Порядок и выбор сохранены — включите «Моды в игре», чтобы вернуть их."), this.ui.mlp(4));
        } else if (!ModTrust.onlyCatalog(this.ctx, lib.root)) {
            LinearLayout banner = banner(AMBER, "С этими модами игра не идёт в рейтинг  ⓘ", "Опыт, рейтинг, медали и сезон засчитываются с модами из каталога «Скачать», которые поставил сам лаунчер. Свои архивы, моды, скачанные в браузере, и моды каталога, поставленные до 20.11, — переустановите из каталога или выключите. Касание — все правила.");
            banner.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ModManager$$ExternalSyntheticLambda24
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    ModManager.this.m685lambda$mine$4$rustalkeranomalyModManager(view);
                }
            });
            linearLayout4.addView(banner, this.ui.mlp(4));
        }
        View crashBanner = crashBanner(lib);
        if (crashBanner != null) {
            linearLayout4.addView(crashBanner, this.ui.mlp(6));
        }
        View notesStrip = notesStrip(lib);
        if (notesStrip != null) {
            linearLayout4.addView(notesStrip, this.ui.mlp(6));
        }
        linearLayout4.addView(orderBar(), this.ui.mlp(8));
        LinearLayout linearLayout5 = new LinearLayout(this.ctx);
        linearLayout5.setOrientation(1);
        int i2 = 0;
        while (i2 < lib.mods.size()) {
            linearLayout5.addView(card(lib, lib.mods.get(i2), i2, linearLayout5, scrollView), this.ui.mlp(i2 == 0 ? 6 : 8));
            i2++;
        }
        linearLayout4.addView(linearLayout5);
        TextView text = this.ui.text("Ниже в списке — главнее: если два мода меняют одни и те же файлы, работает версия нижнего, как в Mod Organizer. Сборки оружия и большие переработки обычно ставят выше, мелкие правки — ниже.", 11.0f, -7497055, false);
        text.setLineSpacing(0.0f, 1.1f);
        linearLayout4.addView(text, this.ui.mlp(10));
        return scrollView;
    }

    /* renamed from: lambda$mine$3$ru-stalker-anomaly-ModManager, reason: not valid java name */
    /* synthetic */ void m684lambda$mine$3$rustalkeranomalyModManager() {
        recheck(false);
    }

    /* renamed from: lambda$mine$4$ru-stalker-anomaly-ModManager, reason: not valid java name */
    /* synthetic */ void m685lambda$mine$4$rustalkeranomalyModManager(View view) {
        ratingRules(null);
    }

    private TextView title(String str) {
        TextView text = this.ui.text(str, 24.0f, -1449235, true);
        text.setLetterSpacing(0.09f);
        text.setShadowLayer(this.ui.px(10.0f), 0.0f, 0.0f, -872415232);
        return text;
    }

    private TextView kicker(String str) {
        TextView text = this.ui.text(str.toUpperCase(new Locale("ru")), 10.5f, -3555373, true);
        text.setLetterSpacing(0.14f);
        text.setShadowLayer(this.ui.px(6.0f), 0.0f, 0.0f, -872415232);
        return text;
    }

    private View gameToggle(final ModLibrary modLibrary) {
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setGravity(16);
        linearLayout.setPadding(this.ui.px(12.0f), 0, this.ui.px(10.0f), 0);
        boolean allOff = modLibrary.allOff();
        boolean z = !allOff;
        linearLayout.setBackground(ModArt.Frame.of(this.ctx, !allOff ? "frame_card" : "frame_card_off", 0.11f, 16.0f, -870049777));
        linearLayout.setPadding(this.ui.px(14.0f), 0, this.ui.px(12.0f), 0);
        linearLayout.addView(icon("nav_mine", 26.0f));
        TextView text = this.ui.text("МОДЫ В ИГРЕ", 13.0f, !allOff ? -1449235 : -7497055, true);
        text.setLetterSpacing(0.06f);
        text.setSingleLine(true);
        linearLayout.addView(text, this.ui.withLeft(new LinearLayout.LayoutParams(0, -2, 1.0f), 10));
        final SettingsWidgets.SwitchView switchView = new SettingsWidgets.SwitchView(this.ctx);
        switchView.setOn(z, false);
        switchView.setListener(new SettingsWidgets.OnToggle() { // from class: ru.stalker.anomaly.ModManager$$ExternalSyntheticLambda14
            @Override // ru.stalker.anomaly.SettingsWidgets.OnToggle
            public final void toggled(boolean z2) {
                ModManager.this.m679lambda$gameToggle$5$rustalkeranomalyModManager(modLibrary, z2);
            }
        });
        linearLayout.addView(switchView);
        linearLayout.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ModManager$$ExternalSyntheticLambda15
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SettingsWidgets.SwitchView.this.performClick();
            }
        });
        return linearLayout;
    }

    /* renamed from: lambda$gameToggle$5$ru-stalker-anomaly-ModManager, reason: not valid java name */
    /* synthetic */ void m679lambda$gameToggle$5$rustalkeranomalyModManager(ModLibrary modLibrary, boolean z) {
        try {
            modLibrary.setAllOff(!z);
            rebuild();
        } catch (IOException e) {
            this.host.toast(e.getMessage());
        }
        this.mh.rerender();
    }

    private ImageView icon(String str, float f) {
        ImageView imageView = new ImageView(this.ctx);
        imageView.setImageBitmap(ModArt.get(this.ctx, str));
        imageView.setScaleType(ImageView.ScaleType.FIT_CENTER);
        imageView.setLayoutParams(new LinearLayout.LayoutParams(this.ui.px(f), this.ui.px(f)));
        return imageView;
    }

    private Drawable panel(int i) {
        return ModArt.Frame.of(this.ctx, "frame_panel", 0.13f, 18.0f, -434104045);
    }

    private View compatCard(ModLibrary modLibrary) {
        String str;
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        linearLayout.setBackground(panel(1726783070));
        linearLayout.setPadding(this.ui.px(13.0f), this.ui.px(9.0f), this.ui.px(12.0f), this.ui.px(8.0f));
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setGravity(16);
        TextView text = this.ui.text("СОВМЕСТИМОСТЬ", 11.5f, -1449235, true);
        text.setLetterSpacing(0.16f);
        linearLayout2.addView(text, new LinearLayout.LayoutParams(0, -2, 1.0f));
        TextView text2 = this.ui.text(this.checking ? "ПРОВЕРЯЮ…" : "ПРОВЕРИТЬ", 9.5f, -1270178, true);
        text2.setLetterSpacing(0.14f);
        text2.setPadding(this.ui.px(6.0f), this.ui.px(2.0f), 0, this.ui.px(2.0f));
        text2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ModManager$$ExternalSyntheticLambda9
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ModManager.this.m670lambda$compatCard$7$rustalkeranomalyModManager(view);
            }
        });
        linearLayout2.addView(text2);
        linearLayout.addView(linearLayout2);
        LinearLayout linearLayout3 = new LinearLayout(this.ctx);
        linearLayout3.setGravity(16);
        Iterator<ModLibrary.Mod> it = modLibrary.enabled().iterator();
        int i = 0;
        int i2 = 0;
        int i3 = 0;
        int i4 = 0;
        int i5 = 0;
        while (it.hasNext()) {
            i5++;
            int verdict = verdict(it.next());
            if (verdict == 0) {
                i++;
            } else if (verdict == 1) {
                i2++;
            } else if (verdict == 2) {
                i3++;
            } else if (verdict == 3) {
                i4++;
            }
        }
        ModArt.Ring ring = new ModArt.Ring(this.ctx);
        int i6 = i + i2 + i3 + i4;
        ring.value = i5 == 0 ? 0.0f : ((i + (i2 * 0.75f)) + (i3 * 0.5f)) / i5;
        ring.color = (this.checking || i6 < i5) ? -7497055 : i4 > 0 ? RED : i3 > 0 ? ORANGE : i2 > 0 ? AMBER : GREEN;
        if (i5 == 0) {
            str = "—";
        } else if (this.checking || i6 < i5) {
            str = "…";
        } else {
            str = Math.round(ring.value * 100.0f) + "%";
        }
        ring.big = str;
        ring.small = i5 == 0 ? "НЕТ МОДОВ" : "РАБОТАЕТ";
        linearLayout3.addView(ring, new LinearLayout.LayoutParams(this.ui.px(76.0f), this.ui.px(76.0f)));
        LinearLayout linearLayout4 = new LinearLayout(this.ctx);
        linearLayout4.setOrientation(1);
        linearLayout4.addView(counter("nav_mine", i5 + " " + ShopPage.plural(i5, "мод включён", "мода включено", "модов включено")));
        if (i3 > 0 && i2 > 0 && i > 0) {
            i = 0;
        }
        if (i > 0) {
            linearLayout4.addView(counter("st_ok", i + " " + ShopPage.plural(i, "совместим", "совместимы", "совместимы")), this.ui.mlp(4));
        }
        if (i2 > 0) {
            linearLayout4.addView(counter("st_notes", i2 + " с подсказками"), this.ui.mlp(4));
        }
        if (i3 > 0) {
            linearLayout4.addView(counter("st_partial", i3 + " частично"), this.ui.mlp(4));
        }
        if (i4 > 0) {
            linearLayout4.addView(counter("st_broken", i4 + " не работает"), this.ui.mlp(4));
        }
        linearLayout3.addView(linearLayout4, this.ui.withLeft(new LinearLayout.LayoutParams(0, -2, 1.0f), 8));
        linearLayout.addView(linearLayout3, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        return linearLayout;
    }

    /* renamed from: lambda$compatCard$7$ru-stalker-anomaly-ModManager, reason: not valid java name */
    /* synthetic */ void m670lambda$compatCard$7$rustalkeranomalyModManager(View view) {
        recheck(true);
        this.mh.rerender();
    }

    private View counter(String str, String str2) {
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setGravity(16);
        linearLayout.addView(icon(str, 17.0f));
        TextView text = this.ui.text(str2.toUpperCase(new Locale("ru")), 10.5f, -2305053, true);
        text.setLetterSpacing(0.06f);
        text.setSingleLine(true);
        ModsPage modsPage = this.ui;
        linearLayout.addView(text, modsPage.withLeft(modsPage.wrap(), 7));
        return linearLayout;
    }

    private View orderBar() {
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setGravity(16);
        linearLayout.setBackground(ModArt.Frame.of(this.ctx, "frame_bar", 0.2f, 18.0f, -434104045));
        linearLayout.setPadding(this.ui.px(16.0f), this.ui.px(12.0f), this.ui.px(16.0f), this.ui.px(12.0f));
        linearLayout.addView(this.ui.text("⇅", 16.0f, -1270178, true));
        TextView text = this.ui.text("ПОРЯДОК ЗАГРУЗКИ", 14.0f, -1449235, true);
        text.setLetterSpacing(0.16f);
        ModsPage modsPage = this.ui;
        linearLayout.addView(text, modsPage.withLeft(modsPage.wrap(), 10));
        TextView text2 = this.ui.text("ТЯНИТЕ ЗА ⠿ — ПОРЯДОК", 9.5f, -7497055, true);
        text2.setLetterSpacing(0.1f);
        text2.setGravity(8388613);
        linearLayout.addView(text2, new LinearLayout.LayoutParams(0, -2, 1.0f));
        return linearLayout;
    }

    private View notesStrip(ModLibrary modLibrary) {
        if (this.build == null || this.checking) {
            return null;
        }
        ArrayList arrayList = new ArrayList();
        for (ModLibrary.Mod mod : modLibrary.enabled()) {
            List<ModCheck.Finding> list = this.build.perMod.get(mod.id);
            if (list != null) {
                for (ModCheck.Finding finding : list) {
                    if (finding.level >= 2 && !finding.title.startsWith("Перекрыт ")) {
                        arrayList.add(new String[]{mod.name(), finding.title});
                    }
                }
            }
        }
        if (arrayList.isEmpty()) {
            return null;
        }
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        GradientDrawable gradientDrawable = new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT, new int[]{1088454448, 283148080});
        gradientDrawable.setCornerRadius(this.ui.px(10.0f));
        gradientDrawable.setStroke(this.ui.px(1.0f), 1893760816);
        linearLayout.setBackground(gradientDrawable);
        linearLayout.setPadding(this.ui.px(12.0f), this.ui.px(8.0f), this.ui.px(12.0f), this.ui.px(9.0f));
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setGravity(16);
        linearLayout2.addView(icon("st_notes", 22.0f));
        TextView text = this.ui.text("НА ЧТО ОБРАТИТЬ ВНИМАНИЕ", 12.0f, -1449235, true);
        text.setLetterSpacing(0.14f);
        ModsPage modsPage = this.ui;
        linearLayout2.addView(text, modsPage.withLeft(modsPage.wrap(), 8));
        linearLayout.addView(linearLayout2);
        for (int i = 0; i < arrayList.size() && i < 3; i++) {
            TextView text2 = this.ui.text("«" + ((String[]) arrayList.get(i))[0] + "» — " + ((String[]) arrayList.get(i))[1], 12.0f, -2300697, false);
            text2.setSingleLine(true);
            text2.setEllipsize(TextUtils.TruncateAt.END);
            linearLayout.addView(text2, this.ui.mlp(4));
        }
        if (arrayList.size() > 3) {
            linearLayout.addView(this.ui.text("и ещё " + (arrayList.size() - 3) + " — на страницах модов", 11.0f, -7497055, false), this.ui.mlp(3));
        }
        return linearLayout;
    }

    private View emptyState() {
        FrameLayout frameLayout = new FrameLayout(this.ctx);
        Context context = this.ctx;
        ModArt.CoverView coverView = new ModArt.CoverView(context, ModArt.get(context, "empty_mods"));
        coverView.fade = 1;
        coverView.radius = this.ui.px(12.0f);
        coverView.focusX = 1.0f;
        frameLayout.addView(coverView, new FrameLayout.LayoutParams(-1, -1));
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(this.ui.px(22.0f), this.ui.px(22.0f), this.ui.px(22.0f), this.ui.px(22.0f));
        TextView text = this.ui.text("ВЕРСТАК ПУСТ", 22.0f, -1449235, true);
        text.setLetterSpacing(0.1f);
        linearLayout.addView(text);
        TextView text2 = this.ui.text("Возьмите проверенные моды на витрине или добавьте свой из архива zip, 7z или rar — лаунчер сам разложит файлы, проверит совместимость и покажет, что будет работать.", 13.0f, -2300697, false);
        text2.setLineSpacing(0.0f, 1.12f);
        linearLayout.addView(text2, new LinearLayout.LayoutParams(this.ui.px(380.0f), -2));
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        TextView slat = this.host.slat("На витрину", true, 40.0f);
        slat.setTextSize(14.0f);
        slat.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ModManager$$ExternalSyntheticLambda25
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ModManager.this.m677lambda$emptyState$8$rustalkeranomalyModManager(view);
            }
        });
        linearLayout2.addView(slat, new LinearLayout.LayoutParams(this.ui.px(190.0f), -2));
        TextView slat2 = this.host.slat("Добавить свой", false, 40.0f);
        slat2.setTextSize(14.0f);
        slat2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ModManager$$ExternalSyntheticLambda26
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ModManager.this.m678lambda$emptyState$9$rustalkeranomalyModManager(view);
            }
        });
        linearLayout2.addView(slat2, this.ui.withLeft(new LinearLayout.LayoutParams(this.ui.px(190.0f), -2), 10));
        linearLayout.addView(linearLayout2, this.ui.mlp(14));
        frameLayout.addView(linearLayout);
        frameLayout.setMinimumHeight(this.ui.px(240.0f));
        return frameLayout;
    }

    /* renamed from: lambda$emptyState$8$ru-stalker-anomaly-ModManager, reason: not valid java name */
    /* synthetic */ void m677lambda$emptyState$8$rustalkeranomalyModManager(View view) {
        this.mh.openMode("shop");
    }

    /* renamed from: lambda$emptyState$9$ru-stalker-anomaly-ModManager, reason: not valid java name */
    /* synthetic */ void m678lambda$emptyState$9$rustalkeranomalyModManager(View view) {
        this.mh.openMode("add");
    }

    private boolean needsCheck(ModLibrary modLibrary) {
        for (ModLibrary.Mod mod : modLibrary.mods) {
            Long l = this.reportStamp.get(mod.id);
            if (l == null || l.longValue() != stamp(mod)) {
                return true;
            }
        }
        return this.build == null && !modLibrary.mods.isEmpty();
    }

    private View coverOf(ModLibrary.Mod mod, float f, int i) {
        FrameLayout frameLayout = new FrameLayout(this.ctx);
        Context context = this.ctx;
        final ModArt.CoverView coverView = new ModArt.CoverView(context, ModArt.get(context, ModArt.coverFor(this.reports.get(mod.id))));
        coverView.radius = this.ui.px(f);
        coverView.fade = i;
        frameLayout.addView(coverView, new FrameLayout.LayoutParams(-1, -1));
        String shopCover = mod.local ? null : this.ui.shopCover(mod.id);
        if (shopCover != null) {
            ImageView imageView = new ImageView(this.ctx) { // from class: ru.stalker.anomaly.ModManager.1
                @Override // android.widget.ImageView
                public void setImageBitmap(Bitmap bitmap) {
                    coverView.set(bitmap);
                }
            };
            imageView.setVisibility(8);
            frameLayout.addView(imageView, new FrameLayout.LayoutParams(1, 1));
            ModImages.load(this.ctx, shopCover, imageView, 900);
        }
        return frameLayout;
    }

    private View card(final ModLibrary modLibrary, final ModLibrary.Mod mod, int i, LinearLayout linearLayout, ScrollView scrollView) {
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setGravity(16);
        boolean z = mod.enabled && !modLibrary.allOff();
        linearLayout2.setBackground(ModArt.Frame.of(this.ctx, z ? "frame_card" : "frame_card_off", 0.11f, 14.0f, -266069228));
        linearLayout2.setPadding(this.ui.px(8.0f), this.ui.px(9.0f), this.ui.px(16.0f), this.ui.px(9.0f));
        TextView text = this.ui.text(String.format(Locale.ROOT, "%02d", Integer.valueOf(i + 1)), 20.0f, z ? -1054478 : -7497055, true);
        text.setGravity(17);
        text.setShadowLayer(this.ui.px(8.0f), 0.0f, 0.0f, z ? -1712546210 : 0);
        linearLayout2.addView(text, new LinearLayout.LayoutParams(this.ui.px(34.0f), -2));
        View coverOf = coverOf(mod, 6.0f, 0);
        if (!z) {
            coverOf.setAlpha(0.45f);
        }
        linearLayout2.addView(coverOf, new LinearLayout.LayoutParams(this.ui.px(104.0f), this.ui.px(58.0f)));
        LinearLayout linearLayout3 = new LinearLayout(this.ctx);
        linearLayout3.setOrientation(1);
        TextView text2 = this.ui.text(mod.name(), 14.5f, z ? -1449235 : -7497055, true);
        text2.setMaxLines(2);
        text2.setEllipsize(TextUtils.TruncateAt.END);
        text2.setLineSpacing(0.0f, 0.95f);
        linearLayout3.addView(text2);
        ModCheck.Report report = this.reports.get(mod.id);
        LinearLayout linearLayout4 = new LinearLayout(this.ctx);
        linearLayout4.setGravity(16);
        linearLayout4.addView(statusMini(verdict(mod), report != null && report.verified));
        if (report != null) {
            Iterator<String> it = report.tags.iterator();
            int i2 = 0;
            while (it.hasNext()) {
                String tagIcon = ModArt.tagIcon(it.next());
                if (tagIcon != null && i2 < 4) {
                    linearLayout4.addView(icon(tagIcon, 20.0f), this.ui.withLeft(new LinearLayout.LayoutParams(this.ui.px(20.0f), this.ui.px(20.0f)), i2 == 0 ? 8 : 3));
                    i2++;
                }
            }
        }
        linearLayout3.addView(linearLayout4, this.ui.mlp(5));
        ModsPage modsPage = this.ui;
        String str = mod.local ? "Свой" : (mod.marker == null || !mod.marker.has("catalog")) ? "С витрины" : "Из каталога";
        TextView text3 = modsPage.text(str + " · " + ModsPage.mb(mod.size), 10.5f, -7497055, false);
        text3.setSingleLine(true);
        linearLayout3.addView(text3, this.ui.mlp(3));
        linearLayout2.addView(linearLayout3, this.ui.withLeft(new LinearLayout.LayoutParams(0, -2, 1.0f), 10));
        LinearLayout linearLayout5 = new LinearLayout(this.ctx);
        linearLayout5.setOrientation(1);
        linearLayout5.setGravity(1);
        SettingsWidgets.SwitchView switchView = new SettingsWidgets.SwitchView(this.ctx);
        switchView.setOn(mod.enabled, false);
        switchView.setListener(new SettingsWidgets.OnToggle() { // from class: ru.stalker.anomaly.ModManager$$ExternalSyntheticLambda10
            @Override // ru.stalker.anomaly.SettingsWidgets.OnToggle
            public final void toggled(boolean z2) {
                ModManager.this.m668lambda$card$10$rustalkeranomalyModManager(modLibrary, mod, z2);
            }
        });
        linearLayout5.addView(switchView);
        ImageView icon = icon("nav_grip", 22.0f);
        linearLayout5.addView(icon, this.ui.withTop(new LinearLayout.LayoutParams(this.ui.px(34.0f), this.ui.px(24.0f)), 6));
        linearLayout2.addView(linearLayout5, this.ui.withLeft(new LinearLayout.LayoutParams(this.ui.px(58.0f), -2), 6));
        View.OnClickListener onClickListener = new View.OnClickListener() { // from class: ru.stalker.anomaly.ModManager$$ExternalSyntheticLambda11
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ModManager.this.m669lambda$card$11$rustalkeranomalyModManager(mod, view);
            }
        };
        linearLayout3.setOnClickListener(onClickListener);
        coverOf.setOnClickListener(onClickListener);
        text.setOnClickListener(onClickListener);
        icon.setOnTouchListener(new DragReorder(modLibrary, mod, linearLayout2, linearLayout, scrollView));
        return linearLayout2;
    }

    /* renamed from: lambda$card$11$ru-stalker-anomaly-ModManager, reason: not valid java name */
    /* synthetic */ void m669lambda$card$11$rustalkeranomalyModManager(ModLibrary.Mod mod, View view) {
        this.detail = mod.id;
        this.mh.rerender();
    }

    private View statusMini(int i, boolean z) {
        String str;
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setGravity(16);
        int verdictColor = verdictColor(i);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setCornerRadius(this.ui.px(6.0f));
        gradientDrawable.setColor(SettingsWidgets.alpha(verdictColor, 0.14f));
        gradientDrawable.setStroke(this.ui.px(1.0f), SettingsWidgets.alpha(verdictColor, 0.75f));
        linearLayout.setBackground(gradientDrawable);
        linearLayout.setPadding(this.ui.px(3.0f), this.ui.px(2.0f), this.ui.px(8.0f), this.ui.px(2.0f));
        String stIcon = stIcon(i);
        if (stIcon != null) {
            linearLayout.addView(icon(stIcon, 16.0f));
        }
        if (i == 0) {
            str = z ? "ПРОВЕРЕН" : "СОВМЕСТИМ";
        } else if (i == 1) {
            str = "ПОДСКАЗКИ";
        } else if (i == 2) {
            str = "ЧАСТИЧНО";
        } else {
            str = i == 3 ? "НЕ РАБОТАЕТ" : "ПРОВЕРКА…";
        }
        TextView text = this.ui.text(str, 9.5f, verdictColor, true);
        text.setLetterSpacing(0.08f);
        ModsPage modsPage = this.ui;
        linearLayout.addView(text, modsPage.withLeft(modsPage.wrap(), 4));
        return linearLayout;
    }

    private View tagChip(String str) {
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setGravity(16);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setCornerRadius(this.ui.px(5.0f));
        gradientDrawable.setColor(1713511190);
        gradientDrawable.setStroke(this.ui.px(1.0f), 1441570398);
        linearLayout.setBackground(gradientDrawable);
        linearLayout.setPadding(this.ui.px(4.0f), this.ui.px(2.0f), this.ui.px(8.0f), this.ui.px(2.0f));
        linearLayout.addView(icon(ModArt.tagIcon(str), 18.0f));
        TextView text = this.ui.text(str.toUpperCase(new Locale("ru")), 9.5f, -2305053, true);
        text.setLetterSpacing(0.08f);
        ModsPage modsPage = this.ui;
        linearLayout.addView(text, modsPage.withLeft(modsPage.wrap(), 4));
        return linearLayout;
    }

    private static String stIcon(int i) {
        if (i == 0) {
            return "st_ok";
        }
        if (i == 1) {
            return "st_notes";
        }
        if (i == 2) {
            return "st_partial";
        }
        if (i != 3) {
            return null;
        }
        return "st_broken";
    }

    private View statusPill(int i, boolean z) {
        String str;
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setGravity(16);
        int verdictColor = verdictColor(i);
        if (i == 0) {
            str = "pill_ok";
        } else {
            str = i == 1 ? "pill_notes" : i == 2 ? "pill_partial" : i == 3 ? "pill_broken" : null;
        }
        if (str == null || ModArt.get(this.ctx, str) == null) {
            GradientDrawable gradientDrawable = new GradientDrawable();
            gradientDrawable.setCornerRadius(this.ui.px(8.0f));
            gradientDrawable.setColor(SettingsWidgets.alpha(verdictColor, 0.12f));
            gradientDrawable.setStroke(this.ui.px(1.5f), SettingsWidgets.alpha(verdictColor, 0.85f));
            linearLayout.setBackground(gradientDrawable);
        } else {
            linearLayout.setBackground(ModArt.Frame.of(this.ctx, str, 0.46f, 15.0f, 0));
        }
        linearLayout.setPadding(this.ui.px(10.0f), this.ui.px(7.0f), this.ui.px(14.0f), this.ui.px(7.0f));
        String stIcon = stIcon(i);
        if (stIcon != null) {
            linearLayout.addView(icon(stIcon, 22.0f));
        }
        TextView text = this.ui.text(verdictText(i, z).toUpperCase(new Locale("ru")), 11.0f, verdictColor, true);
        text.setLetterSpacing(0.08f);
        ModsPage modsPage = this.ui;
        linearLayout.addView(text, modsPage.withLeft(modsPage.wrap(), 5));
        return linearLayout;
    }

    private final class DragReorder implements View.OnTouchListener {
        final View card;
        final LinearLayout cards;
        boolean dragging;
        final ModLibrary l;
        float lastY;
        final ModLibrary.Mod m;
        float offset;
        final ScrollView scroll;

        DragReorder(ModLibrary modLibrary, ModLibrary.Mod mod, View view, LinearLayout linearLayout, ScrollView scrollView) {
            this.l = modLibrary;
            this.m = mod;
            this.card = view;
            this.cards = linearLayout;
            this.scroll = scrollView;
        }

        @Override // android.view.View.OnTouchListener
        public boolean onTouch(View view, MotionEvent motionEvent) {
            int actionMasked = motionEvent.getActionMasked();
            if (actionMasked == 0) {
                this.dragging = true;
                this.lastY = motionEvent.getRawY();
                this.offset = 0.0f;
                this.scroll.requestDisallowInterceptTouchEvent(true);
                this.card.setElevation(ModManager.this.ui.px(14.0f));
                this.card.animate().scaleX(1.015f).scaleY(1.015f).setDuration(120L).start();
                return true;
            }
            if (actionMasked != 1) {
                if (actionMasked == 2) {
                    if (!this.dragging) {
                        return false;
                    }
                    float rawY = motionEvent.getRawY() - this.lastY;
                    this.lastY = motionEvent.getRawY();
                    float f = this.offset + rawY;
                    this.offset = f;
                    this.card.setTranslationY(f);
                    int indexOfChild = this.cards.indexOfChild(this.card);
                    if (this.offset > 0.0f && indexOfChild < this.cards.getChildCount() - 1) {
                        int i = indexOfChild + 1;
                        View childAt = this.cards.getChildAt(i);
                        if (this.offset > (childAt.getHeight() / 2.0f) + ModManager.this.ui.px(4.0f)) {
                            float height = childAt.getHeight() + ModManager.this.ui.px(8.0f);
                            this.cards.removeView(this.card);
                            this.cards.addView(this.card, i);
                            float f2 = this.offset - height;
                            this.offset = f2;
                            this.card.setTranslationY(f2);
                        }
                    } else if (this.offset < 0.0f && indexOfChild > 0) {
                        int i2 = indexOfChild - 1;
                        View childAt2 = this.cards.getChildAt(i2);
                        if ((-this.offset) > (childAt2.getHeight() / 2.0f) + ModManager.this.ui.px(4.0f)) {
                            float height2 = childAt2.getHeight() + ModManager.this.ui.px(8.0f);
                            this.cards.removeView(this.card);
                            this.cards.addView(this.card, i2);
                            float f3 = this.offset + height2;
                            this.offset = f3;
                            this.card.setTranslationY(f3);
                        }
                    }
                    return true;
                }
                if (actionMasked != 3) {
                    return false;
                }
            }
            if (!this.dragging) {
                return false;
            }
            this.dragging = false;
            this.scroll.requestDisallowInterceptTouchEvent(false);
            this.card.animate().translationY(0.0f).scaleX(1.0f).scaleY(1.0f).setDuration(140L).start();
            this.card.setElevation(0.0f);
            int indexOfChild2 = this.cards.indexOfChild(this.card);
            if (indexOfChild2 != this.l.mods.indexOf(this.m)) {
                ModManager.this.move(this.l, this.m, indexOfChild2);
            }
            return true;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void move(ModLibrary modLibrary, ModLibrary.Mod mod, int i) {
        try {
            modLibrary.move(mod, i);
            rebuild();
        } catch (IOException e) {
            this.host.toast(e.getMessage());
        }
        this.mh.rerender();
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* renamed from: toggle, reason: merged with bridge method [inline-methods] and merged with bridge method [inline-methods] */
    public void m687lambda$modPage$13$rustalkeranomalyModManager(ModLibrary modLibrary, ModLibrary.Mod mod, boolean z) {
        ModCheck.Report report;
        try {
            modLibrary.setEnabled(mod, z);
            rebuild();
        } catch (IOException e) {
            this.host.toast(e.getMessage());
        }
        if (!z && (report = this.reports.get(mod.id)) != null && (report.breaksSaves || !report.sectionsAdded.isEmpty())) {
            this.host.toast("«" + mod.name() + "» выключен. Сохранения, сделанные с ним, без него могут не загрузиться.");
        }
        this.mh.rerender();
    }

    private View modPage(final ModLibrary.Mod mod) {
        String shopAbout;
        int i;
        String str;
        String str2;
        int i2;
        final ModLibrary lib = lib();
        ScrollView scrollView = new ScrollView(this.ctx);
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        scrollView.addView(linearLayout);
        ModCheck.Report report = this.reports.get(mod.id);
        int verdict = verdict(mod);
        FrameLayout frameLayout = new FrameLayout(this.ctx);
        frameLayout.addView(coverOf(mod, 0.0f, 1), new FrameLayout.LayoutParams(-1, -1));
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(1);
        linearLayout2.setPadding(this.ui.px(18.0f), this.ui.px(10.0f), this.ui.px(18.0f), this.ui.px(12.0f));
        TextView text = this.ui.text("‹‹  МОИ МОДЫ  /  ".concat(mod.local ? "СВОЙ МОД" : "МОД С ВИТРИНЫ"), 11.5f, -1270178, true);
        text.setLetterSpacing(0.14f);
        char c = 0;
        text.setPadding(0, this.ui.px(4.0f), this.ui.px(30.0f), this.ui.px(6.0f));
        text.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ModManager$$ExternalSyntheticLambda47
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ModManager.this.m686lambda$modPage$12$rustalkeranomalyModManager(view);
            }
        });
        linearLayout2.addView(text);
        TextView text2 = this.ui.text(mod.name(), 23.0f, -1449235, true);
        text2.setShadowLayer(this.ui.px(10.0f), 0.0f, 0.0f, -587202560);
        text2.setMaxLines(2);
        text2.setEllipsize(TextUtils.TruncateAt.END);
        linearLayout2.addView(text2, new LinearLayout.LayoutParams(this.ui.px(330.0f), -2));
        int indexOf = lib.mods.indexOf(mod);
        StringBuilder sb = new StringBuilder();
        if (!mod.version.isEmpty()) {
            sb.append("ВЕРСИЯ ");
            sb.append(mod.version);
            sb.append("   |   ");
        }
        sb.append(ModsPage.mb(mod.size).toUpperCase(new Locale("ru")));
        sb.append("   |   ");
        sb.append(indexOf + 1);
        sb.append("-Й ИЗ ");
        sb.append(lib.mods.size());
        linearLayout2.addView(kicker(sb.toString()), this.ui.mlp(4));
        if (!mod.local) {
            shopAbout = this.ui.shopAbout(mod.id);
        } else if (mod.source.isEmpty()) {
            shopAbout = null;
        } else {
            shopAbout = "Из архива " + mod.source;
        }
        if (shopAbout != null && !shopAbout.isEmpty()) {
            TextView text3 = this.ui.text(shopAbout, 12.0f, -2567970, false);
            text3.setMaxLines(2);
            text3.setEllipsize(TextUtils.TruncateAt.END);
            text3.setShadowLayer(this.ui.px(6.0f), 0.0f, 0.0f, -872415232);
            linearLayout2.addView(text3, this.ui.withTop(new LinearLayout.LayoutParams(this.ui.px(330.0f), -2), 5));
        }
        frameLayout.addView(linearLayout2);
        LinearLayout linearLayout3 = new LinearLayout(this.ctx);
        linearLayout3.setGravity(16);
        linearLayout3.setBackground(panel(SettingsWidgets.alpha(verdictColor(verdict), 0.8f)));
        linearLayout3.setPadding(this.ui.px(8.0f), this.ui.px(6.0f), this.ui.px(14.0f), this.ui.px(6.0f));
        String stIcon = stIcon(verdict);
        if (stIcon != null) {
            linearLayout3.addView(icon(stIcon, 36.0f));
        }
        TextView text4 = this.ui.text(verdictText(verdict, report != null && report.verified).toUpperCase(new Locale("ru")), 12.5f, -1449235, true);
        text4.setLetterSpacing(0.06f);
        text4.setMaxWidth(this.ui.px(110.0f));
        ModsPage modsPage = this.ui;
        linearLayout3.addView(text4, modsPage.withLeft(modsPage.wrap(), 8));
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-2, -2, 8388661);
        layoutParams.setMargins(0, this.ui.px(12.0f), this.ui.px(14.0f), 0);
        frameLayout.addView(linearLayout3, layoutParams);
        linearLayout.addView(frameLayout, new LinearLayout.LayoutParams(-1, this.ui.px(150.0f)));
        LinearLayout linearLayout4 = new LinearLayout(this.ctx);
        linearLayout4.setOrientation(1);
        linearLayout4.setPadding(this.ui.px(14.0f), this.ui.px(10.0f), this.ui.px(16.0f), this.ui.px(18.0f));
        linearLayout.addView(linearLayout4);
        LinearLayout linearLayout5 = new LinearLayout(this.ctx);
        linearLayout5.setGravity(16);
        LinearLayout linearLayout6 = new LinearLayout(this.ctx);
        linearLayout6.setGravity(16);
        linearLayout6.setBackground(panel(mod.enabled ? -1270178 : 1442840575));
        linearLayout6.setPadding(this.ui.px(10.0f), 0, this.ui.px(12.0f), 0);
        final SettingsWidgets.SwitchView switchView = new SettingsWidgets.SwitchView(this.ctx);
        switchView.setOn(mod.enabled, false);
        switchView.setListener(new SettingsWidgets.OnToggle() { // from class: ru.stalker.anomaly.ModManager$$ExternalSyntheticLambda48
            @Override // ru.stalker.anomaly.SettingsWidgets.OnToggle
            public final void toggled(boolean z) {
                ModManager.this.m687lambda$modPage$13$rustalkeranomalyModManager(lib, mod, z);
            }
        });
        linearLayout6.addView(switchView);
        TextView text5 = this.ui.text(mod.enabled ? "ВКЛЮЧЁН" : "ВЫКЛЮЧЕН", 15.0f, mod.enabled ? -1449235 : -7497055, true);
        text5.setLetterSpacing(0.1f);
        ModsPage modsPage2 = this.ui;
        linearLayout6.addView(text5, modsPage2.withLeft(modsPage2.wrap(), 10));
        linearLayout6.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ModManager$$ExternalSyntheticLambda49
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SettingsWidgets.SwitchView.this.performClick();
            }
        });
        linearLayout5.addView(linearLayout6, new LinearLayout.LayoutParams(0, this.ui.px(44.0f), 1.25f));
        final int indexOf2 = lib.mods.indexOf(mod);
        TextView slat = this.host.slat("Выше", false, 42.0f);
        slat.setTextSize(12.5f);
        slat.setAlpha(indexOf2 > 0 ? 1.0f : 0.4f);
        slat.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ModManager$$ExternalSyntheticLambda50
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ModManager.this.m688lambda$modPage$15$rustalkeranomalyModManager(indexOf2, lib, mod, view);
            }
        });
        linearLayout5.addView(slat, this.ui.withLeft(new LinearLayout.LayoutParams(0, -2, 1.0f), 8));
        TextView slat2 = this.host.slat("Ниже", false, 42.0f);
        slat2.setTextSize(12.5f);
        slat2.setAlpha(indexOf2 < lib.mods.size() + (-1) ? 1.0f : 0.4f);
        slat2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ModManager$$ExternalSyntheticLambda51
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ModManager.this.m689lambda$modPage$16$rustalkeranomalyModManager(indexOf2, lib, mod, view);
            }
        });
        linearLayout5.addView(slat2, this.ui.withLeft(new LinearLayout.LayoutParams(0, -2, 1.0f), 8));
        TextView slat3 = this.host.slat("Удалить", false, 42.0f);
        slat3.setTextSize(12.5f);
        slat3.setTextColor(-1007472);
        slat3.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ModManager$$ExternalSyntheticLambda52
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ModManager.this.m690lambda$modPage$17$rustalkeranomalyModManager(mod, view);
            }
        });
        linearLayout5.addView(slat3, this.ui.withLeft(new LinearLayout.LayoutParams(0, -2, 1.0f), 8));
        linearLayout4.addView(linearLayout5);
        TextView text6 = this.ui.text("Папка мода: " + mod.dir.getAbsolutePath(), 11.5f, -7497055, false);
        text6.setTextIsSelectable(true);
        text6.setOnTouchListener(new View.OnTouchListener() { // from class: ru.stalker.anomaly.ModManager$$ExternalSyntheticLambda53
            @Override // android.view.View.OnTouchListener
            public final boolean onTouch(View view, MotionEvent motionEvent) {
                return ModManager.lambda$modPage$18(view, motionEvent);
            }
        });
        linearLayout4.addView(text6, this.ui.mlp(10));
        if (report == null) {
            linearLayout4.addView(banner(-7497055, "Проверяю совместимость…", "Это занимает несколько секунд."), this.ui.mlp(12));
            return scrollView;
        }
        ModArt.Flow flow = new ModArt.Flow(this.ctx, this.ui.px(8.0f), this.ui.px(8.0f));
        Object[][] objArr = {new Object[]{"cat_models", "МОДЕЛИ", Integer.valueOf(report.models)}, new Object[]{"cat_textures", "ТЕКСТУРЫ", Integer.valueOf(report.textures)}, new Object[]{"cat_sounds", "ЗВУКИ", Integer.valueOf(report.sounds)}, new Object[]{"cat_scripts", "СЦЕНАРИИ", Integer.valueOf(report.scripts)}, new Object[]{"cat_dltx", "НАСТРОЙКИ", Integer.valueOf(report.configs)}, new Object[]{"cat_ui", "ИНТЕРФЕЙС", Integer.valueOf(report.xmls)}, new Object[]{"cat_shaders", "ШЕЙДЕРЫ ПК", Integer.valueOf(report.shaders)}};
        int i3 = 0;
        while (i3 < 7) {
            Object[] objArr2 = objArr[i3];
            if (((Integer) objArr2[2]).intValue() != 0) {
                LinearLayout linearLayout7 = new LinearLayout(this.ctx);
                linearLayout7.setGravity(16);
                linearLayout7.setBackground(ModArt.Frame.of(this.ctx, "frame_card_off", 0.11f, 12.0f, -267251690));
                linearLayout7.setPadding(this.ui.px(8.0f), this.ui.px(7.0f), this.ui.px(12.0f), this.ui.px(7.0f));
                linearLayout7.addView(icon((String) objArr2[c], 32.0f));
                LinearLayout linearLayout8 = new LinearLayout(this.ctx);
                linearLayout8.setOrientation(1);
                TextView text7 = this.ui.text((String) objArr2[1], 9.5f, -7497055, true);
                text7.setLetterSpacing(0.12f);
                linearLayout8.addView(text7);
                linearLayout8.addView(this.ui.text(count(((Integer) objArr2[2]).intValue()), 17.0f, -1449235, true));
                ModsPage modsPage3 = this.ui;
                linearLayout7.addView(linearLayout8, modsPage3.withLeft(modsPage3.wrap(), 7));
                flow.addView(linearLayout7, new ViewGroup.LayoutParams(this.ui.px(124.0f), -2));
            }
            i3++;
            c = 0;
        }
        linearLayout4.addView(sectionHead("ЧТО ВНУТРИ"), this.ui.mlp(14));
        linearLayout4.addView(flow, this.ui.mlp(8));
        LinearLayout linearLayout9 = new LinearLayout(this.ctx);
        LinearLayout linearLayout10 = new LinearLayout(this.ctx);
        linearLayout10.setOrientation(1);
        linearLayout10.setBackground(panel(1156357726));
        linearLayout10.setPadding(this.ui.px(16.0f), this.ui.px(14.0f), this.ui.px(16.0f), this.ui.px(16.0f));
        linearLayout10.addView(sectionHead("СОВМЕСТИМОСТЬ"));
        ArrayList arrayList = new ArrayList(report.findings);
        ModCheck.BuildReport buildReport = this.build;
        List<ModCheck.Finding> list = buildReport == null ? null : buildReport.perMod.get(mod.id);
        if (list != null && mod.enabled) {
            arrayList.addAll(list);
        }
        Collections.sort(arrayList, new Comparator() { // from class: ru.stalker.anomaly.ModManager$$ExternalSyntheticLambda54
            @Override // java.util.Comparator
            public final int compare(Object obj, Object obj2) {
                return ModManager.lambda$modPage$19((ModCheck.Finding) obj, (ModCheck.Finding) obj2);
            }
        });
        if (arrayList.isEmpty()) {
            i = 1;
            arrayList.add(new ModCheck.Finding(1, "Ничего мешающего не нашлось", "Мод совместим с нашим портом и с другими включёнными модами."));
        } else {
            i = 1;
        }
        if (report.verified) {
            arrayList.add(0, new ModCheck.Finding(i, "Перенесён и проверен нами", "Мод с витрины: движковые возможности и шейдеры перенесены на телефоны, проверено на устройстве."));
        }
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            linearLayout10.addView(findingBlock((ModCheck.Finding) it.next()), this.ui.mlp(9));
        }
        if (!mod.enabled) {
            linearLayout10.addView(this.ui.text("Мод выключен: совместимость с другими модами проверяется для включённых.", 11.5f, -7497055, false), this.ui.mlp(8));
        }
        linearLayout9.setOrientation(1);
        linearLayout9.addView(linearLayout10, new LinearLayout.LayoutParams(-1, -2));
        LinearLayout linearLayout11 = new LinearLayout(this.ctx);
        linearLayout11.setOrientation(1);
        linearLayout11.setBackground(panel(1156357726));
        linearLayout11.setPadding(this.ui.px(16.0f), this.ui.px(14.0f), this.ui.px(16.0f), this.ui.px(16.0f));
        linearLayout11.addView(sectionHead("СОХРАНЕНИЯ"));
        LinearLayout linearLayout12 = new LinearLayout(this.ctx);
        linearLayout12.addView(icon("nav_saves", 46.0f));
        if (report.newGameOnly) {
            str = "НУЖНА НОВАЯ ИГРА";
            str2 = "Мод меняет карты или спавн — со старыми сохранениями он не заработает.";
        } else if (report.breaksSaves) {
            str = "ВКЛЮЧАТЬ — СМЕЛО, СНИМАТЬ — ОСТОРОЖНО";
            str2 = "Сохранения, сделанные с модом, без него могут не загрузиться. Для опытов заведите сборку со своими сохранениями.";
        } else {
            str = "МОЖНО В ЛЮБОЙ МОМЕНТ";
            str2 = "Мод не добавляет в мир ничего, что попадает в сохранения: включайте и выключайте посреди прохождения.";
        }
        LinearLayout linearLayout13 = new LinearLayout(this.ctx);
        linearLayout13.setOrientation(1);
        TextView text8 = this.ui.text(str, 13.0f, -1449235, true);
        text8.setLetterSpacing(0.06f);
        linearLayout13.addView(text8);
        TextView text9 = this.ui.text(str2, 11.5f, -7497055, false);
        text9.setLineSpacing(0.0f, 1.1f);
        linearLayout13.addView(text9, this.ui.mlp(4));
        linearLayout12.addView(linearLayout13, this.ui.withLeft(new LinearLayout.LayoutParams(0, -2, 1.0f), 10));
        linearLayout11.addView(linearLayout12, this.ui.mlp(10));
        if (report.breaksSaves || report.newGameOnly) {
            TextView slat4 = this.host.slat("Новая сборка", false, 36.0f);
            slat4.setTextSize(12.5f);
            slat4.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ModManager$$ExternalSyntheticLambda55
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    ModManager.this.m691lambda$modPage$20$rustalkeranomalyModManager(view);
                }
            });
            i2 = 10;
            linearLayout11.addView(slat4, this.ui.withTop(new LinearLayout.LayoutParams(this.ui.px(220.0f), -2), 10));
        } else {
            i2 = 10;
        }
        linearLayout9.addView(linearLayout11, this.ui.mlp(i2));
        linearLayout4.addView(linearLayout9, this.ui.mlp(14));
        return scrollView;
    }

    /* renamed from: lambda$modPage$12$ru-stalker-anomaly-ModManager, reason: not valid java name */
    /* synthetic */ void m686lambda$modPage$12$rustalkeranomalyModManager(View view) {
        back();
    }

    /* renamed from: lambda$modPage$15$ru-stalker-anomaly-ModManager, reason: not valid java name */
    /* synthetic */ void m688lambda$modPage$15$rustalkeranomalyModManager(int i, ModLibrary modLibrary, ModLibrary.Mod mod, View view) {
        if (i > 0) {
            move(modLibrary, mod, i - 1);
        }
    }

    /* renamed from: lambda$modPage$16$ru-stalker-anomaly-ModManager, reason: not valid java name */
    /* synthetic */ void m689lambda$modPage$16$rustalkeranomalyModManager(int i, ModLibrary modLibrary, ModLibrary.Mod mod, View view) {
        if (i < modLibrary.mods.size() - 1) {
            move(modLibrary, mod, i + 1);
        }
    }

    /* renamed from: lambda$modPage$17$ru-stalker-anomaly-ModManager, reason: not valid java name */
    /* synthetic */ void m690lambda$modPage$17$rustalkeranomalyModManager(ModLibrary.Mod mod, View view) {
        confirmRemove(mod);
    }

    static /* synthetic */ boolean lambda$modPage$18(View view, MotionEvent motionEvent) {
        try {
            return view.onTouchEvent(motionEvent);
        } catch (IndexOutOfBoundsException unused) {
            return true;
        }
    }

    static /* synthetic */ int lambda$modPage$19(ModCheck.Finding finding, ModCheck.Finding finding2) {
        return finding2.level - finding.level;
    }

    /* renamed from: lambda$modPage$20$ru-stalker-anomaly-ModManager, reason: not valid java name */
    /* synthetic */ void m691lambda$modPage$20$rustalkeranomalyModManager(View view) {
        this.mh.openMode("builds");
    }

    private View sectionHead(String str) {
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setGravity(16);
        linearLayout.addView(this.ui.text("⁄⁄⁄", 13.0f, -1270178, true));
        TextView text = this.ui.text(str, 13.0f, -1449235, true);
        text.setLetterSpacing(0.16f);
        ModsPage modsPage = this.ui;
        linearLayout.addView(text, modsPage.withLeft(modsPage.wrap(), 8));
        return linearLayout;
    }

    private static String count(int i) {
        return String.format(new Locale("ru"), "%,d", Integer.valueOf(i)).replace(',', ' ').replace((char) 160, ' ');
    }

    private static String composition(ModCheck.Report report) {
        String str;
        ArrayList arrayList = new ArrayList();
        if (report.models > 0) {
            arrayList.add(report.models + " " + ShopPage.plural(report.models, "модель", "модели", "моделей"));
        }
        if (report.textures > 0) {
            arrayList.add(report.textures + " " + ShopPage.plural(report.textures, "текстура", "текстуры", "текстур"));
        }
        if (report.sounds > 0) {
            arrayList.add(report.sounds + " " + ShopPage.plural(report.sounds, "звук", "звука", "звуков"));
        }
        if (report.scripts > 0) {
            arrayList.add(report.scripts + " " + ShopPage.plural(report.scripts, "сценарий", "сценария", "сценариев"));
        }
        if (report.configs > 0) {
            arrayList.add(report.configs + " " + ShopPage.plural(report.configs, "файл настроек", "файла настроек", "файлов настроек"));
        }
        if (report.xmls > 0) {
            arrayList.add(report.xmls + " xml");
        }
        if (report.shaders > 0) {
            arrayList.add(report.shaders + " шейдеров для ПК");
        }
        int i = report.total;
        String plural = ShopPage.plural(report.total, "файл", "файла", "файлов");
        if (arrayList.isEmpty()) {
            str = "";
        } else {
            str = ": " + ModCheck.join(arrayList, 10);
        }
        return i + " " + plural + str + ".";
    }

    private View findingLine(ModCheck.Finding finding, String str) {
        String str2;
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        TextView text = this.ui.text(levelMark(finding.level), 12.0f, levelColor(finding.level), true);
        text.setGravity(17);
        linearLayout.addView(text, new LinearLayout.LayoutParams(this.ui.px(16.0f), -2));
        ModsPage modsPage = this.ui;
        if (str == null) {
            str2 = "";
        } else {
            str2 = str + ": ";
        }
        TextView text2 = modsPage.text(str2 + finding.title, 12.0f, -2300697, false);
        text2.setMaxLines(2);
        linearLayout.addView(text2, this.ui.withLeft(new LinearLayout.LayoutParams(0, -2, 1.0f), 4));
        return linearLayout;
    }

    private View findingBlock(ModCheck.Finding finding) {
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        String str = finding.level == 3 ? "st_broken" : finding.level == 2 ? "st_notes" : finding.level == 1 ? "st_ok" : null;
        if (str != null) {
            linearLayout.addView(icon(str, 26.0f));
        } else {
            TextView text = this.ui.text("i", 13.0f, -15722724, true);
            text.setGravity(17);
            GradientDrawable gradientDrawable = new GradientDrawable();
            gradientDrawable.setShape(1);
            gradientDrawable.setColor(BLUE);
            gradientDrawable.setStroke(this.ui.px(2.0f), -14011328);
            text.setBackground(gradientDrawable);
            linearLayout.addView(text, new LinearLayout.LayoutParams(this.ui.px(26.0f), this.ui.px(26.0f)));
        }
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(1);
        linearLayout2.addView(this.ui.text(finding.title, 13.5f, -1449235, true));
        if (finding.detail != null && !finding.detail.isEmpty()) {
            TextView text2 = this.ui.text(finding.detail, 12.0f, -7497055, false);
            text2.setLineSpacing(0.0f, 1.1f);
            linearLayout2.addView(text2, this.ui.mlp(3));
        }
        linearLayout.addView(linearLayout2, this.ui.withLeft(new LinearLayout.LayoutParams(0, -2, 1.0f), 10));
        return linearLayout;
    }

    private void confirmRemove(final ModLibrary.Mod mod) {
        ModCheck.Report report = this.reports.get(mod.id);
        new AlertDialog.Builder(this.ctx, android.R.style.Theme.DeviceDefault.Dialog.Alert).setTitle("Удалить «" + mod.name() + "»?").setMessage("Файлы мода будут удалены с телефона (" + ModsPage.mb(mod.size) + ")." + ((report == null || (!report.breaksSaves && report.sectionsAdded.isEmpty())) ? "" : " Сохранения, сделанные с ним, могут перестать загружаться.") + (mod.local ? " Чтобы вернуть мод, понадобится его архив." : " Вернуть можно с витрины.")).setPositiveButton("Удалить", new DialogInterface.OnClickListener() { // from class: ru.stalker.anomaly.ModManager$$ExternalSyntheticLambda8
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                ModManager.this.m671lambda$confirmRemove$21$rustalkeranomalyModManager(mod, dialogInterface, i);
            }
        }).setNegativeButton("Отмена", (DialogInterface.OnClickListener) null).show();
    }

    /* renamed from: lambda$confirmRemove$21$ru-stalker-anomaly-ModManager, reason: not valid java name */
    /* synthetic */ void m671lambda$confirmRemove$21$rustalkeranomalyModManager(ModLibrary.Mod mod, DialogInterface dialogInterface, int i) {
        ModLibrary lib = lib();
        if (lib != null && lib.remove(mod)) {
            this.host.toast("«" + mod.name() + "» удалён");
        }
        this.reports.remove(mod.id);
        this.reportStamp.remove(mod.id);
        this.detail = null;
        rebuild();
        this.mh.rerender();
    }

    private View crashBanner(final ModLibrary modLibrary) {
        final ModManager modManager;
        File[] listFiles = GameFiles.logsDir(modLibrary.gameDir).listFiles();
        String str = null;
        if (listFiles == null) {
            return null;
        }
        File file = null;
        for (File file2 : listFiles) {
            if (file2.isFile() && file2.getName().endsWith(".log") && (file == null || file2.lastModified() > file.lastModified())) {
                file = file2;
            }
        }
        if (file == null || file.lastModified() <= this.prefs.getLong("mods_crash_seen", 0L)) {
            return null;
        }
        try {
            long length = file.length();
            RandomAccessFile randomAccessFile = new RandomAccessFile(file, "r");
            try {
                long max = Math.max(0L, length - 65536);
                byte[] bArr = new byte[(int) (length - max)];
                randomAccessFile.seek(max);
                randomAccessFile.readFully(bArr);
                String str2 = new String(bArr, ModLibrary.CP1251);
                randomAccessFile.close();
                if (!str2.contains("FATAL ERROR") && !str2.contains("stack trace") && !str2.contains("LUA error") && !str2.contains("[error]")) {
                    return null;
                }
                String[] split = str2.split("\r?\n");
                for (int length2 = split.length - 1; length2 >= 0 && str == null; length2--) {
                    String str3 = split[length2];
                    if (str3.contains("Expression") || str3.contains("Description") || str3.contains("Arguments") || str3.contains("LUA error") || str3.contains(".script:")) {
                        str = str3.trim();
                    }
                }
                final ModLibrary.Mod guess = guess(modLibrary, str2);
                final long lastModified = file.lastModified();
                LinearLayout banner = banner(RED, "Прошлый запуск закончился вылетом", (str != null ? str.replaceAll("^\\[error\\]\\s*", "") + "\n" : "") + (guess != null ? "Похоже, дело в моде «" + guess.name() + "»." : "По журналу не видно, какой мод виноват. Попробуйте выключать моды по одному, начиная с последних добавленных."));
                LinearLayout linearLayout = new LinearLayout(this.ctx);
                if (guess == null || !guess.enabled) {
                    modManager = this;
                } else {
                    TextView slat = this.host.slat("Выключить «" + guess.name() + "»", true, 34.0f);
                    slat.setTextSize(12.5f);
                    modManager = this;
                    slat.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ModManager$$ExternalSyntheticLambda45
                        @Override // android.view.View.OnClickListener
                        public final void onClick(View view) {
                            ModManager.this.m672lambda$crashBanner$22$rustalkeranomalyModManager(lastModified, modLibrary, guess, view);
                        }
                    });
                    linearLayout.addView(slat, new LinearLayout.LayoutParams(0, -2, 1.0f));
                }
                TextView slat2 = modManager.host.slat("Скрыть", false, 34.0f);
                slat2.setTextSize(12.5f);
                slat2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ModManager$$ExternalSyntheticLambda46
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        ModManager.this.m673lambda$crashBanner$23$rustalkeranomalyModManager(lastModified, view);
                    }
                });
                linearLayout.addView(slat2, modManager.ui.withLeft(new LinearLayout.LayoutParams(modManager.ui.px(120.0f), -2), linearLayout.getChildCount() > 0 ? 8 : 0));
                banner.addView(linearLayout, modManager.ui.mlp(8));
                return banner;
            } catch (Throwable th) {
                try {
                    try {
                        randomAccessFile.close();
                        throw th;
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                        throw th;
                    }
                } catch (IOException unused) {
                    return null;
                }
            }
        } catch (IOException unused2) {
        }
    }

    /* renamed from: lambda$crashBanner$22$ru-stalker-anomaly-ModManager, reason: not valid java name */
    /* synthetic */ void m672lambda$crashBanner$22$rustalkeranomalyModManager(long j, ModLibrary modLibrary, ModLibrary.Mod mod, View view) {
        this.prefs.edit().putLong("mods_crash_seen", j).apply();
        m687lambda$modPage$13$rustalkeranomalyModManager(modLibrary, mod, false);
    }

    /* renamed from: lambda$crashBanner$23$ru-stalker-anomaly-ModManager, reason: not valid java name */
    /* synthetic */ void m673lambda$crashBanner$23$rustalkeranomalyModManager(long j, View view) {
        this.prefs.edit().putLong("mods_crash_seen", j).apply();
        this.mh.rerender();
    }

    private ModLibrary.Mod guess(ModLibrary modLibrary, String str) {
        String lowerCase = str.substring(Math.max(0, str.length() - 6000)).toLowerCase(Locale.ROOT);
        ModLibrary.Mod mod = null;
        int i = -1;
        for (ModLibrary.Mod mod2 : modLibrary.enabled()) {
            ModCheck.Report report = this.reports.get(mod2.id);
            if (report != null) {
                Iterator<String> it = report.provides.iterator();
                while (it.hasNext()) {
                    int lastIndexOf = lowerCase.lastIndexOf(it.next() + ".script");
                    if (lastIndexOf > i) {
                        mod = mod2;
                        i = lastIndexOf;
                    }
                }
                for (ModLibrary.Entry entry : modLibrary.index(mod2)) {
                    String substring = entry.path.substring(entry.path.lastIndexOf(47) + 1);
                    if (substring.startsWith("mod_") || substring.endsWith(".script")) {
                        int lastIndexOf2 = lowerCase.lastIndexOf(substring);
                        if (lastIndexOf2 > i) {
                            mod = mod2;
                            i = lastIndexOf2;
                        }
                    }
                }
            }
        }
        return mod;
    }

    private ModLibrary.Profile activeProfile() {
        List<ModLibrary.Profile> profiles = ModLibrary.profiles(this.prefs);
        String activeKey = ModLibrary.activeKey(this.prefs);
        for (ModLibrary.Profile profile : profiles) {
            if (profile.key.equals(activeKey)) {
                return profile;
            }
        }
        return profiles.get(0);
    }

    View builds() {
        final ModLibrary lib = lib();
        if (lib == null) {
            return simplePage("СБОРКИ", "Сначала укажите папку «Аномалии» в настройках.");
        }
        ScrollView scrollView = new ScrollView(this.ctx);
        scrollView.setFillViewport(true);
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        scrollView.addView(linearLayout);
        FrameLayout frameLayout = new FrameLayout(this.ctx);
        Context context = this.ctx;
        ModArt.CoverView coverView = new ModArt.CoverView(context, ModArt.get(context, "banner_builds"));
        coverView.fade = 1;
        coverView.focusX = 1.0f;
        frameLayout.addView(coverView, new FrameLayout.LayoutParams(-1, -1));
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(1);
        float f = 12.0f;
        linearLayout2.setPadding(this.ui.px(16.0f), this.ui.px(12.0f), this.ui.px(16.0f), this.ui.px(8.0f));
        linearLayout2.addView(title("СБОРКИ"));
        boolean z = false;
        TextView text = this.ui.text("Наборы модов: что включено и в каком порядке. У каждой сборки могут быть свои сохранения — игра с модами не смешается с игрой без них.", 12.0f, -2567970, false);
        text.setShadowLayer(this.ui.px(6.0f), 0.0f, 0.0f, -872415232);
        linearLayout2.addView(text, this.ui.withTop(new LinearLayout.LayoutParams(this.ui.px(420.0f), -2), 4));
        frameLayout.addView(linearLayout2);
        linearLayout.addView(frameLayout, new LinearLayout.LayoutParams(-1, this.ui.px(96.0f)));
        linearLayout.addView(new ModArt.Hazard(this.ctx), new LinearLayout.LayoutParams(-1, this.ui.px(5.0f)));
        final List<ModLibrary.Profile> profiles = ModLibrary.profiles(this.prefs);
        String activeKey = ModLibrary.activeKey(this.prefs);
        LinearLayout linearLayout3 = new LinearLayout(this.ctx);
        linearLayout3.setOrientation(1);
        linearLayout3.setPadding(this.ui.px(14.0f), this.ui.px(10.0f), this.ui.px(16.0f), 0);
        LinearLayout linearLayout4 = new LinearLayout(this.ctx);
        String[][] strArr = {new String[]{"nav_builds", "НАБОР МОДОВ", "что включено и в каком порядке"}, new String[]{"nav_saves", "СВОИ СОХРАНЕНИЯ", "игра с модами не смешается с другой"}, new String[]{"nav_share", "КОД ДЛЯ ДРУГА", "тот же набор — одним кодом"}};
        int i = 0;
        while (true) {
            boolean z2 = z;
            if (i >= 3) {
                break;
            }
            LinearLayout linearLayout5 = new LinearLayout(this.ctx);
            linearLayout5.setGravity(16);
            String[][] strArr2 = strArr;
            linearLayout5.setBackground(ModArt.Frame.of(this.ctx, "frame_card_off", 0.11f, f, -267251690));
            linearLayout5.setPadding(this.ui.px(9.0f), this.ui.px(8.0f), this.ui.px(9.0f), this.ui.px(8.0f));
            linearLayout5.addView(icon(strArr2[i][z2 ? 1 : 0], 26.0f));
            LinearLayout linearLayout6 = new LinearLayout(this.ctx);
            linearLayout6.setOrientation(1);
            int i2 = i;
            TextView text2 = this.ui.text(strArr2[i][1], 10.5f, -1449235, true);
            text2.setLetterSpacing(0.08f);
            linearLayout6.addView(text2);
            TextView text3 = this.ui.text(strArr2[i2][2], 10.0f, -7497055, z2);
            text3.setMaxLines(2);
            linearLayout6.addView(text3, this.ui.mlp(1));
            linearLayout5.addView(linearLayout6, this.ui.withLeft(new LinearLayout.LayoutParams(z2 ? 1 : 0, -2, 1.0f), 7));
            linearLayout4.addView(linearLayout5, this.ui.withLeft(new LinearLayout.LayoutParams(z2 ? 1 : 0, -1, 1.0f), i2 == 0 ? 0 : 8));
            i = i2 + 1;
            strArr = strArr2;
            f = 12.0f;
            z = false;
        }
        linearLayout3.addView(linearLayout4);
        String[] strArr3 = {"build_main", "build_weapons", "build_hard"};
        ArrayList arrayList = new ArrayList();
        for (int i3 = 0; i3 < profiles.size(); i3++) {
            ModLibrary.Profile profile = profiles.get(i3);
            boolean z3 = profile.key.equals(activeKey) || profiles.size() == 1;
            if (z3) {
                lib.capture(profile);
            }
            arrayList.add(buildCard(lib, profiles, profile, z3, strArr3[i3 % 3]));
        }
        arrayList.add(newBuildCard(lib, profiles));
        LinearLayout linearLayout7 = null;
        int i4 = 0;
        while (i4 < arrayList.size()) {
            int i5 = i4 % 2;
            if (i5 == 0) {
                linearLayout7 = new LinearLayout(this.ctx);
                linearLayout3.addView(linearLayout7, this.ui.mlp(10));
            }
            int i6 = i4;
            linearLayout7.addView((View) arrayList.get(i4), this.ui.withLeft(new LinearLayout.LayoutParams(0, this.ui.px(132.0f), 1.0f), i5 == 0 ? 0 : 10));
            i4 = i6 + 1;
        }
        if (arrayList.size() % 2 == 1) {
            linearLayout7.addView(new View(this.ctx), this.ui.withLeft(new LinearLayout.LayoutParams(0, this.ui.px(132.0f), 1.0f), 10));
        }
        linearLayout.addView(linearLayout3);
        LinearLayout linearLayout8 = new LinearLayout(this.ctx);
        linearLayout8.setGravity(16);
        linearLayout8.setBackground(panel(1441570398));
        linearLayout8.setPadding(this.ui.px(16.0f), this.ui.px(12.0f), this.ui.px(14.0f), this.ui.px(12.0f));
        linearLayout8.addView(icon("nav_share", 28.0f));
        LinearLayout linearLayout9 = new LinearLayout(this.ctx);
        linearLayout9.setOrientation(1);
        TextView text4 = this.ui.text("КОД СБОРКИ", 14.0f, -1449235, true);
        text4.setLetterSpacing(0.14f);
        linearLayout9.addView(text4);
        TextView text5 = this.ui.text("Моды с витрины и их порядок — одним кодом", 10.5f, -7497055, false);
        text5.setMaxLines(2);
        linearLayout9.addView(text5, this.ui.mlp(2));
        linearLayout8.addView(linearLayout9, this.ui.withLeft(new LinearLayout.LayoutParams(0, -2, 1.0f), 10));
        TextView slat = this.host.slat("Копировать", true, 36.0f);
        slat.setTextSize(11.5f);
        slat.setSingleLine(true);
        slat.setAllCaps(true);
        slat.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ModManager$$ExternalSyntheticLambda37
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ModManager.this.m665lambda$builds$24$rustalkeranomalyModManager(lib, view);
            }
        });
        linearLayout8.addView(slat, new LinearLayout.LayoutParams(this.ui.px(158.0f), -2));
        TextView slat2 = this.host.slat("Вставить", false, 36.0f);
        slat2.setTextSize(11.5f);
        slat2.setSingleLine(true);
        slat2.setAllCaps(true);
        slat2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ModManager$$ExternalSyntheticLambda38
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ModManager.this.m667lambda$builds$26$rustalkeranomalyModManager(lib, profiles, view);
            }
        });
        linearLayout8.addView(slat2, this.ui.withLeft(new LinearLayout.LayoutParams(this.ui.px(136.0f), -2), 8));
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.setMargins(this.ui.px(14.0f), this.ui.px(10.0f), this.ui.px(16.0f), this.ui.px(18.0f));
        linearLayout.addView(linearLayout8, layoutParams);
        return scrollView;
    }

    /* renamed from: lambda$builds$24$ru-stalker-anomaly-ModManager, reason: not valid java name */
    /* synthetic */ void m665lambda$builds$24$rustalkeranomalyModManager(ModLibrary modLibrary, View view) {
        shareCode(modLibrary, activeProfile());
    }

    /* renamed from: lambda$builds$26$ru-stalker-anomaly-ModManager, reason: not valid java name */
    /* synthetic */ void m667lambda$builds$26$rustalkeranomalyModManager(final ModLibrary modLibrary, final List list, View view) {
        askName("Код сборки от друга", "", new Consumer() { // from class: ru.stalker.anomaly.ModManager$$ExternalSyntheticLambda22
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                ModManager.this.m666lambda$builds$25$rustalkeranomalyModManager(modLibrary, list, (String) obj);
            }
        });
    }

    private View buildCard(final ModLibrary modLibrary, final List<ModLibrary.Profile> list, final ModLibrary.Profile profile, final boolean z, String str) {
        LinkedHashSet linkedHashSet;
        String str2;
        FrameLayout frameLayout = new FrameLayout(this.ctx);
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setBackground(ModArt.Frame.of(this.ctx, z ? "frame_card" : "frame_card_off", 0.11f, 14.0f, -266069228));
        linearLayout.setPadding(this.ui.px(8.0f), this.ui.px(8.0f), this.ui.px(10.0f), this.ui.px(8.0f));
        Context context = this.ctx;
        ModArt.CoverView coverView = new ModArt.CoverView(context, ModArt.get(context, str));
        coverView.radius = this.ui.px(8.0f);
        linearLayout.addView(coverView, new LinearLayout.LayoutParams(this.ui.px(96.0f), -1));
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(1);
        TextView text = this.ui.text(profile.name, 16.5f, z ? -1449235 : -2305053, true);
        text.setSingleLine(true);
        text.setEllipsize(TextUtils.TruncateAt.END);
        linearLayout2.addView(text);
        LinkedHashSet linkedHashSet2 = new LinkedHashSet();
        int i = 0;
        for (String str3 : profile.order) {
            if (profile.enabled.contains(str3) && modLibrary.find(str3) != null) {
                i++;
                ModCheck.Report report = this.reports.get(str3);
                if (report != null) {
                    for (String str4 : report.tags) {
                        if (ModArt.tagIcon(str4) != null) {
                            linkedHashSet2.add(str4);
                        }
                    }
                }
            }
        }
        ModsPage modsPage = this.ui;
        if (i == 0) {
            str2 = "Без модов";
            linkedHashSet = linkedHashSet2;
        } else {
            linkedHashSet = linkedHashSet2;
            str2 = i + " " + ShopPage.plural(i, "мод", "мода", "модов") + (profile.ownSaves ? " · свои сохранения" : " · общие сохранения");
        }
        TextView text2 = modsPage.text(str2, 10.5f, -7497055, false);
        text2.setSingleLine(true);
        text2.setEllipsize(TextUtils.TruncateAt.END);
        char c = 2;
        linearLayout2.addView(text2, this.ui.mlp(2));
        LinearLayout linearLayout3 = new LinearLayout(this.ctx);
        Iterator it = linkedHashSet.iterator();
        int i2 = 0;
        while (it.hasNext()) {
            String str5 = (String) it.next();
            if (i2 >= 5) {
                break;
            }
            char c2 = c;
            Iterator it2 = it;
            linearLayout3.addView(icon(ModArt.tagIcon(str5), 22.0f), this.ui.withLeft(new LinearLayout.LayoutParams(this.ui.px(22.0f), this.ui.px(22.0f)), i2 == 0 ? 0 : 3));
            i2++;
            c = c2;
            it = it2;
        }
        char c3 = c;
        linearLayout2.addView(linearLayout3, this.ui.withTop(new LinearLayout.LayoutParams(-1, this.ui.px(24.0f)), 5));
        linearLayout2.addView(new View(this.ctx), new LinearLayout.LayoutParams(1, 0, 1.0f));
        TextView slat = this.host.slat(z ? "Включена" : "Включить", !z, 36.0f);
        slat.setTextSize(12.5f);
        if (!z) {
            slat.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ModManager$$ExternalSyntheticLambda19
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    ModManager.this.m659lambda$buildCard$27$rustalkeranomalyModManager(modLibrary, list, profile, view);
                }
            });
        } else {
            slat.setAlpha(0.55f);
        }
        linearLayout2.addView(slat, new LinearLayout.LayoutParams(-1, -2));
        linearLayout.addView(linearLayout2, this.ui.withLeft(new LinearLayout.LayoutParams(0, -1, 1.0f), 10));
        frameLayout.addView(linearLayout, new FrameLayout.LayoutParams(-1, -1));
        if (z) {
            TextView text3 = this.ui.text("✓ ВКЛЮЧЕНА", 9.0f, -1449235, true);
            text3.setLetterSpacing(0.1f);
            GradientDrawable gradientDrawable = new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT, new int[]{-2523081, -5612000});
            float px = this.ui.px(8.0f);
            float px2 = this.ui.px(8.0f);
            float px3 = this.ui.px(6.0f);
            float px4 = this.ui.px(6.0f);
            float[] fArr = new float[8];
            fArr[0] = px;
            fArr[1] = px2;
            fArr[c3] = 0.0f;
            fArr[3] = 0.0f;
            fArr[4] = px3;
            fArr[5] = px4;
            fArr[6] = 0.0f;
            fArr[7] = 0.0f;
            gradientDrawable.setCornerRadii(fArr);
            text3.setBackground(gradientDrawable);
            text3.setPadding(this.ui.px(7.0f), this.ui.px(3.0f), this.ui.px(8.0f), this.ui.px(3.0f));
            FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-2, -2, 8388659);
            layoutParams.setMargins(this.ui.px(8.0f), this.ui.px(8.0f), 0, 0);
            frameLayout.addView(text3, layoutParams);
        }
        linearLayout.setOnLongClickListener(new View.OnLongClickListener() { // from class: ru.stalker.anomaly.ModManager$$ExternalSyntheticLambda20
            @Override // android.view.View.OnLongClickListener
            public final boolean onLongClick(View view) {
                return ModManager.this.m660lambda$buildCard$28$rustalkeranomalyModManager(list, profile, z, view);
            }
        });
        TextView text4 = this.ui.text("⋯", 20.0f, -1449235, true);
        text4.setPadding(this.ui.px(10.0f), 0, this.ui.px(10.0f), this.ui.px(4.0f));
        text4.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ModManager$$ExternalSyntheticLambda21
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ModManager.this.m661lambda$buildCard$29$rustalkeranomalyModManager(list, profile, z, view);
            }
        });
        frameLayout.addView(text4, new FrameLayout.LayoutParams(-2, -2, 8388661));
        return frameLayout;
    }

    /* renamed from: lambda$buildCard$27$ru-stalker-anomaly-ModManager, reason: not valid java name */
    /* synthetic */ void m659lambda$buildCard$27$rustalkeranomalyModManager(ModLibrary modLibrary, List list, ModLibrary.Profile profile, View view) {
        switchTo(modLibrary, list, profile);
    }

    /* renamed from: lambda$buildCard$28$ru-stalker-anomaly-ModManager, reason: not valid java name */
    /* synthetic */ boolean m660lambda$buildCard$28$rustalkeranomalyModManager(List list, ModLibrary.Profile profile, boolean z, View view) {
        buildMenu(list, profile, z);
        return true;
    }

    /* renamed from: lambda$buildCard$29$ru-stalker-anomaly-ModManager, reason: not valid java name */
    /* synthetic */ void m661lambda$buildCard$29$rustalkeranomalyModManager(List list, ModLibrary.Profile profile, boolean z, View view) {
        buildMenu(list, profile, z);
    }

    private void buildMenu(final List<ModLibrary.Profile> list, final ModLibrary.Profile profile, final boolean z) {
        final String activeKey = ModLibrary.activeKey(this.prefs);
        final ArrayList arrayList = new ArrayList();
        arrayList.add("Переименовать");
        arrayList.add(profile.ownSaves ? "Сохранения общие с основной" : "Свои сохранения");
        if (!z && !profile.key.equals("main")) {
            arrayList.add("Удалить сборку");
        }
        new AlertDialog.Builder(this.ctx, android.R.style.Theme.DeviceDefault.Dialog.Alert).setTitle("Сборка «" + profile.name + "»").setItems((CharSequence[]) arrayList.toArray(new String[0]), new DialogInterface.OnClickListener() { // from class: ru.stalker.anomaly.ModManager$$ExternalSyntheticLambda2
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                ModManager.this.m664lambda$buildMenu$32$rustalkeranomalyModManager(arrayList, profile, list, activeKey, z, dialogInterface, i);
            }
        }).show();
    }

    /* renamed from: lambda$buildMenu$32$ru-stalker-anomaly-ModManager, reason: not valid java name */
    /* synthetic */ void m664lambda$buildMenu$32$rustalkeranomalyModManager(List list, final ModLibrary.Profile profile, final List list2, final String str, boolean z, DialogInterface dialogInterface, int i) {
        String str2;
        String str3 = (String) list.get(i);
        if (str3.equals("Переименовать")) {
            askName("Название сборки", profile.name, new Consumer() { // from class: ru.stalker.anomaly.ModManager$$ExternalSyntheticLambda35
                @Override // java.util.function.Consumer
                public final void accept(Object obj) {
                    ModManager.this.m662lambda$buildMenu$30$rustalkeranomalyModManager(profile, list2, str, (String) obj);
                }
            });
            return;
        }
        if (str3.startsWith("Сохранения общие") || str3.equals("Свои сохранения")) {
            if (z) {
                this.host.toast("Сначала включите другую сборку — у включённой сохранения сейчас в игре");
                return;
            }
            profile.ownSaves = !profile.ownSaves;
            ModLibrary.saveProfiles(this.prefs, list2, str);
            this.mh.rerender();
            return;
        }
        AlertDialog.Builder title = new AlertDialog.Builder(this.ctx, android.R.style.Theme.DeviceDefault.Dialog.Alert).setTitle("Удалить сборку «" + profile.name + "»?");
        if (profile.ownSaves) {
            str2 = "Моды останутся. Сохранения этой сборки не удаляются — они в папке игры appdata/mod_profiles/" + profile.key + ".";
        } else {
            str2 = "Моды останутся на телефоне.";
        }
        title.setMessage(str2).setPositiveButton("Удалить", new DialogInterface.OnClickListener() { // from class: ru.stalker.anomaly.ModManager$$ExternalSyntheticLambda36
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface2, int i2) {
                ModManager.this.m663lambda$buildMenu$31$rustalkeranomalyModManager(list2, profile, str, dialogInterface2, i2);
            }
        }).setNegativeButton("Отмена", (DialogInterface.OnClickListener) null).show();
    }

    /* renamed from: lambda$buildMenu$30$ru-stalker-anomaly-ModManager, reason: not valid java name */
    /* synthetic */ void m662lambda$buildMenu$30$rustalkeranomalyModManager(ModLibrary.Profile profile, List list, String str, String str2) {
        profile.name = str2;
        ModLibrary.saveProfiles(this.prefs, list, str);
        this.mh.rerender();
    }

    /* renamed from: lambda$buildMenu$31$ru-stalker-anomaly-ModManager, reason: not valid java name */
    /* synthetic */ void m663lambda$buildMenu$31$rustalkeranomalyModManager(List list, ModLibrary.Profile profile, String str, DialogInterface dialogInterface, int i) {
        list.remove(profile);
        ModLibrary.saveProfiles(this.prefs, list, str);
        this.mh.rerender();
    }

    private View newBuildCard(final ModLibrary modLibrary, final List<ModLibrary.Profile> list) {
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        linearLayout.setGravity(17);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setCornerRadius(this.ui.px(12.0f));
        gradientDrawable.setColor(1712327958);
        gradientDrawable.setStroke(this.ui.px(1.5f), -1998793757, this.ui.px(7.0f), this.ui.px(5.0f));
        linearLayout.setBackground(gradientDrawable);
        TextView text = this.ui.text("+", 34.0f, -1449235, true);
        text.setGravity(17);
        linearLayout.addView(text);
        TextView text2 = this.ui.text("Новая сборка", 16.0f, -1449235, true);
        text2.setGravity(17);
        linearLayout.addView(text2);
        TextView text3 = this.ui.text("с тем, что включено сейчас", 11.0f, -7497055, false);
        text3.setGravity(17);
        text3.setPadding(this.ui.px(10.0f), this.ui.px(6.0f), this.ui.px(10.0f), 0);
        linearLayout.addView(text3);
        linearLayout.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ModManager$$ExternalSyntheticLambda0
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ModManager.this.m693lambda$newBuildCard$34$rustalkeranomalyModManager(list, modLibrary, view);
            }
        });
        return linearLayout;
    }

    /* renamed from: lambda$newBuildCard$34$ru-stalker-anomaly-ModManager, reason: not valid java name */
    /* synthetic */ void m693lambda$newBuildCard$34$rustalkeranomalyModManager(final List list, final ModLibrary modLibrary, View view) {
        askName("Название новой сборки", "Сборка " + (list.size() + 1), new Consumer() { // from class: ru.stalker.anomaly.ModManager$$ExternalSyntheticLambda16
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                ModManager.this.m692lambda$newBuildCard$33$rustalkeranomalyModManager(list, modLibrary, (String) obj);
            }
        });
    }

    /* renamed from: lambda$newBuildCard$33$ru-stalker-anomaly-ModManager, reason: not valid java name */
    /* synthetic */ void m692lambda$newBuildCard$33$rustalkeranomalyModManager(List list, ModLibrary modLibrary, String str) {
        ModLibrary.Profile activeProfile = activeProfile();
        ModLibrary.Profile profile = new ModLibrary.Profile();
        int i = 1;
        while (true) {
            Iterator it = list.iterator();
            boolean z = false;
            while (it.hasNext()) {
                if (((ModLibrary.Profile) it.next()).key.equals("p" + i)) {
                    z = true;
                }
            }
            if (!z) {
                break;
            } else {
                i++;
            }
        }
        profile.key = "p" + i;
        profile.name = str;
        profile.ownSaves = true;
        modLibrary.capture(profile);
        Iterator it2 = list.iterator();
        while (it2.hasNext()) {
            ModLibrary.Profile profile2 = (ModLibrary.Profile) it2.next();
            if (profile2.key.equals(activeProfile.key)) {
                modLibrary.capture(profile2);
            }
        }
        list.add(profile);
        ModLibrary.saveProfiles(this.prefs, list, activeProfile.key);
        this.host.toast("Сборка «" + str + "» создана — включите её, чтобы играть со своими сохранениями");
        this.mh.rerender();
    }

    private void switchTo(ModLibrary modLibrary, List<ModLibrary.Profile> list, ModLibrary.Profile profile) {
        ModsPage.Host host;
        String str;
        String str2;
        String activeKey = ModLibrary.activeKey(this.prefs);
        ModLibrary.Profile profile2 = null;
        for (ModLibrary.Profile profile3 : list) {
            if (profile3.key.equals(activeKey)) {
                profile2 = profile3;
            }
        }
        if (profile2 == null) {
            profile2 = list.get(0);
        }
        try {
            modLibrary.switchProfile(profile2, profile);
            ModLibrary.saveProfiles(this.prefs, list, profile.key);
            rebuild();
            host = this.host;
            str = profile.name;
        } catch (IOException e) {
            this.host.toast("Не удалось переключить сборку: " + e.getMessage());
        }
        if (!profile2.ownSaves && !profile.ownSaves) {
            str2 = "";
            host.toast("Включена сборка «" + str + "»" + str2);
            this.mh.rerender();
        }
        str2 = ". У сборок свои сохранения: сохранения «" + profile2.name + "» не пропали — они вернутся, когда снова включите «" + profile2.name + "»";
        host.toast("Включена сборка «" + str + "»" + str2);
        this.mh.rerender();
    }

    private void shareCode(ModLibrary modLibrary, ModLibrary.Profile profile) {
        try {
            JSONObject jSONObject = new JSONObject();
            jSONObject.put("n", profile.name);
            JSONArray jSONArray = new JSONArray();
            int i = 0;
            for (String str : profile.order) {
                if (profile.enabled.contains(str)) {
                    ModLibrary.Mod find = modLibrary.find(str);
                    if (find == null || !find.local) {
                        jSONArray.put(str);
                    } else {
                        i++;
                    }
                }
            }
            jSONObject.put("m", jSONArray);
            String str2 = "SMB1:" + Base64.encodeToString(jSONObject.toString().getBytes(StandardCharsets.UTF_8), 10);
            ClipboardManager clipboardManager = (ClipboardManager) this.ctx.getSystemService("clipboard");
            if (clipboardManager != null) {
                clipboardManager.setPrimaryClip(ClipData.newPlainText("Код сборки", str2));
            }
            this.host.toast("Код сборки скопирован" + (i > 0 ? ". Свои моды (" + i + ") в код не входят — друг поставит их сам" : ""));
        } catch (Exception e) {
            this.host.toast("Не удалось сделать код: " + e.getMessage());
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* renamed from: importCode, reason: merged with bridge method [inline-methods] */
    public void m666lambda$builds$25$rustalkeranomalyModManager(ModLibrary modLibrary, List<ModLibrary.Profile> list, String str) {
        String trim;
        int i;
        StringBuilder sb;
        try {
            trim = str.trim();
        } catch (Exception e) {
            this.host.toast("Код не подошёл: " + e.getMessage());
        }
        if (!trim.startsWith("SMB1:")) {
            throw new IOException("это не код сборки");
        }
        JSONObject jSONObject = new JSONObject(new String(Base64.decode(trim.substring(5), 8), StandardCharsets.UTF_8));
        ModLibrary.Profile profile = new ModLibrary.Profile();
        int i2 = 1;
        while (true) {
            Iterator<ModLibrary.Profile> it = list.iterator();
            boolean z = false;
            while (it.hasNext()) {
                if (it.next().key.equals("p" + i2)) {
                    z = true;
                }
            }
            if (!z) {
                break;
            } else {
                i2++;
            }
        }
        profile.key = "p" + i2;
        profile.name = jSONObject.optString("n", "Сборка друга");
        JSONArray optJSONArray = jSONObject.optJSONArray("m");
        ArrayList arrayList = new ArrayList();
        for (i = 0; optJSONArray != null && i < optJSONArray.length(); i++) {
            String lowerCase = optJSONArray.getString(i).toLowerCase(Locale.ROOT);
            if (lowerCase.matches("[a-z0-9_]+")) {
                profile.order.add(lowerCase);
                profile.enabled.add(lowerCase);
                if (modLibrary.find(lowerCase) == null) {
                    arrayList.add(lowerCase);
                }
            }
        }
        for (ModLibrary.Mod mod : modLibrary.mods) {
            if (!profile.order.contains(mod.id)) {
                profile.order.add(mod.id);
            }
        }
        list.add(profile);
        SharedPreferences sharedPreferences = this.prefs;
        ModLibrary.saveProfiles(sharedPreferences, list, ModLibrary.activeKey(sharedPreferences));
        ModsPage.Host host = this.host;
        if (arrayList.isEmpty()) {
            String str2 = profile.name;
            sb = new StringBuilder();
            sb.append("Сборка «");
            sb.append(str2);
            sb.append("» добавлена");
        } else {
            String join = ModCheck.join(arrayList, 5);
            sb = new StringBuilder();
            sb.append("Сборка добавлена. Не хватает модов: ");
            sb.append(join);
            sb.append(" — поставьте их с витрины");
        }
        host.toast(sb.toString());
        this.mh.rerender();
    }

    private void askName(String str, String str2, final Consumer<String> consumer) {
        final EditText editText = new EditText(this.ctx);
        editText.setText(str2);
        editText.setSelectAllOnFocus(true);
        editText.setInputType(1);
        FrameLayout frameLayout = new FrameLayout(this.ctx);
        frameLayout.setPadding(this.ui.px(20.0f), this.ui.px(8.0f), this.ui.px(20.0f), 0);
        frameLayout.addView(editText);
        new AlertDialog.Builder(this.ctx, android.R.style.Theme.DeviceDefault.Dialog.Alert).setTitle(str).setView(frameLayout).setPositiveButton("Готово", new DialogInterface.OnClickListener() { // from class: ru.stalker.anomaly.ModManager$$ExternalSyntheticLambda56
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                ModManager.lambda$askName$35(editText, consumer, dialogInterface, i);
            }
        }).setNegativeButton("Отмена", (DialogInterface.OnClickListener) null).show();
    }

    static /* synthetic */ void lambda$askName$35(EditText editText, Consumer consumer, DialogInterface dialogInterface, int i) {
        String trim = editText.getText().toString().trim();
        if (trim.isEmpty()) {
            return;
        }
        if (trim.length() > 60) {
            trim = trim.substring(0, 60);
        }
        consumer.accept(trim);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r12v23, types: [android.widget.LinearLayout] */
    /* JADX WARN: Type inference failed for: r12v52 */
    /* JADX WARN: Type inference failed for: r12v53 */
    /* JADX WARN: Type inference failed for: r1v42, types: [android.view.View, android.widget.LinearLayout] */
    /* JADX WARN: Type inference failed for: r2v11, types: [android.view.View, android.widget.LinearLayout] */
    /* JADX WARN: Type inference failed for: r3v0, types: [android.view.View, android.widget.ScrollView] */
    /* JADX WARN: Type inference failed for: r5v0, types: [android.view.View, android.widget.LinearLayout] */
    /* JADX WARN: Type inference failed for: r6v1, types: [android.view.View, android.widget.FrameLayout] */
    /* JADX WARN: Type inference failed for: r6v18, types: [android.view.View, android.widget.LinearLayout] */
    View add() {
        String str;
        ModImport.Archive archive;
        ModLibrary lib = lib();
        if (lib == null) {
            return simplePage("ДОБАВИТЬ МОД", "Сначала укажите папку «Аномалии» в настройках или скачайте игру.");
        }
        ?? scrollView = new ScrollView(this.ctx);
        boolean z = true;
        scrollView.setFillViewport(true);
        ?? linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        scrollView.addView(linearLayout);
        ?? frameLayout = new FrameLayout(this.ctx);
        Context context = this.ctx;
        ModArt.CoverView coverView = new ModArt.CoverView(context, ModArt.get(context, "banner_add"));
        coverView.fade = 1;
        coverView.focusX = 1.0f;
        frameLayout.addView(coverView, new FrameLayout.LayoutParams(-1, -1));
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(1);
        linearLayout2.setPadding(this.ui.px(16.0f), this.ui.px(12.0f), this.ui.px(16.0f), this.ui.px(10.0f));
        linearLayout2.addView(title("ДОБАВИТЬ МОД"));
        TextView text = this.ui.text("Свой мод из архива zip, 7z или rar на телефоне — с ModDB, форумов, от друзей. Лаунчер разложит файлы, проверит совместимость и покажет, что заработает.", 12.5f, -2567970, false);
        text.setShadowLayer(this.ui.px(6.0f), 0.0f, 0.0f, -872415232);
        text.setLineSpacing(0.0f, 1.1f);
        linearLayout2.addView(text, this.ui.withTop(new LinearLayout.LayoutParams(this.ui.px(340.0f), -2), 4));
        boolean z2 = !this.importBusy && this.importResult == null && ((archive = this.archive) == null || archive.unsupported != null);
        if (z2) {
            TextView slat = this.host.slat("Выбрать архив мода", true, 44.0f);
            slat.setTextSize(14.5f);
            slat.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ModManager$$ExternalSyntheticLambda43
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    ModManager.this.m657lambda$add$37$rustalkeranomalyModManager(view);
                }
            });
            linearLayout2.addView(slat, this.ui.withTop(new LinearLayout.LayoutParams(this.ui.px(260.0f), -2), 10));
        }
        frameLayout.addView(linearLayout2);
        linearLayout.addView(frameLayout, new LinearLayout.LayoutParams(-1, this.ui.px(z2 ? 158.0f : 110.0f)));
        linearLayout.addView(new ModArt.Hazard(this.ctx), new LinearLayout.LayoutParams(-1, this.ui.px(5.0f)));
        ?? linearLayout3 = new LinearLayout(this.ctx);
        linearLayout3.setOrientation(1);
        linearLayout3.setPadding(this.ui.px(14.0f), this.ui.px(12.0f), this.ui.px(16.0f), this.ui.px(18.0f));
        linearLayout.addView(linearLayout3);
        if (this.importBusy) {
            ?? linearLayout4 = new LinearLayout(this.ctx);
            linearLayout4.setOrientation(1);
            linearLayout4.setBackground(panel(1726783070));
            linearLayout4.setPadding(this.ui.px(14.0f), this.ui.px(12.0f), this.ui.px(14.0f), this.ui.px(14.0f));
            ModsPage modsPage = this.ui;
            if (this.archive == null) {
                str = "ЧИТАЮ АРХИВ…";
            } else {
                str = "УСТАНАВЛИВАЮ «" + this.importTitle.toUpperCase(new Locale("ru")) + "»";
            }
            TextView text2 = modsPage.text(str, 15.0f, -1449235, true);
            text2.setLetterSpacing(0.1f);
            linearLayout4.addView(text2);
            ModsPage.ProgressLine progressLine = new ModsPage.ProgressLine(this.ctx);
            long j = this.importTotal;
            progressLine.set(j > 0 ? this.importDone / j : -1.0f);
            linearLayout4.addView(progressLine, this.ui.withTop(new LinearLayout.LayoutParams(-1, this.ui.px(8.0f)), 10));
            LinearLayout linearLayout5 = new LinearLayout(this.ctx);
            TextView text3 = this.ui.text(this.importStage, 11.5f, -7497055, false);
            text3.setSingleLine(true);
            text3.setEllipsize(TextUtils.TruncateAt.MIDDLE);
            linearLayout5.addView(text3, new LinearLayout.LayoutParams(0, -2, 1.0f));
            long j2 = this.importTotal;
            if (j2 > 0) {
                linearLayout5.addView(this.ui.text(Math.round((this.importDone * 100.0f) / j2) + "%", 12.0f, -1270178, true));
            }
            linearLayout4.addView(linearLayout5, this.ui.mlp(6));
            if (this.archive != null) {
                TextView slat2 = this.host.slat("Отмена", false, 36.0f);
                slat2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ModManager$$ExternalSyntheticLambda44
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        ModManager.this.m658lambda$add$38$rustalkeranomalyModManager(view);
                    }
                });
                linearLayout4.addView(slat2, this.ui.withTop(new LinearLayout.LayoutParams(this.ui.px(150.0f), -2), 10));
            }
            linearLayout3.addView(linearLayout4);
            Handler handler = this.main;
            Host host = this.mh;
            Objects.requireNonNull(host);
            handler.postDelayed(new ModManager$$ExternalSyntheticLambda31(host), 400L);
            return scrollView;
        }
        if (this.importResult != null) {
            linearLayout3.addView(resultView(lib));
            return scrollView;
        }
        String str2 = this.importError;
        if (str2 != null) {
            linearLayout3.addView(banner(RED, "Не получилось", str2), this.ui.mlp(0));
        }
        ModImport.Archive archive2 = this.archive;
        if (archive2 != null && archive2.unsupported == null) {
            linearLayout3.addView(optionsView(), this.ui.mlp(this.importError != null ? 10 : 0));
            return scrollView;
        }
        ModImport.Archive archive3 = this.archive;
        if (archive3 != null) {
            linearLayout3.addView(banner(RED, "Этот архив не поставить", archive3.unsupported), this.ui.mlp(this.importError != null ? 10 : 0));
        }
        linearLayout3.addView(sectionHead("КАК ЭТО РАБОТАЕТ"), this.ui.mlp((this.archive == null && this.importError == null) ? 0 : 14));
        String[][] strArr = {new String[]{"nav_add", "СКАЧАЙТЕ", "Мод для «Аномалии» 1.5.x — архив zip, 7z или rar, как он лежит на ModDB."}, new String[]{"cat_dxml", "ВЫБЕРИТЕ АРХИВ", "Лаунчер найдёт gamedata, а если вариантов несколько — спросит, что ставить."}, new String[]{"cat_textures", "УСТАНОВКА", "Файлы сразу ложатся в архив игры. Крупные текстуры уменьшаются для телефона."}, new String[]{"st_ok", "ПРОВЕРКА", "Что заработает, чего не хватает и с какими модами он пересекается."}};
        LinearLayout linearLayout6 = new LinearLayout(this.ctx);
        linearLayout6.setOrientation(1);
        boolean z3 = false;
        int i = 0;
        while (i < 4) {
            int i2 = i % 2;
            ?? r12 = z3;
            if (i2 == 0) {
                LinearLayout linearLayout7 = new LinearLayout(this.ctx);
                linearLayout6.addView(linearLayout7, this.ui.mlp(i == 0 ? 0 : 8));
                r12 = linearLayout7;
            }
            ?? linearLayout8 = new LinearLayout(this.ctx);
            linearLayout8.setGravity(16);
            linearLayout8.setBackground(ModArt.Frame.of(this.ctx, "frame_card_off", 0.11f, 12.0f, -267251690));
            linearLayout8.setPadding(this.ui.px(10.0f), this.ui.px(10.0f), this.ui.px(12.0f), this.ui.px(10.0f));
            int i3 = i + 1;
            TextView text4 = this.ui.text(String.valueOf(i3), 26.0f, -1270178, z);
            text4.setShadowLayer(this.ui.px(8.0f), 0.0f, 0.0f, -1712546210);
            linearLayout8.addView(text4, new LinearLayout.LayoutParams(this.ui.px(22.0f), -2));
            String[][] strArr2 = strArr;
            linearLayout8.addView(icon(strArr[i][0], 36.0f), this.ui.withLeft(new LinearLayout.LayoutParams(this.ui.px(36.0f), this.ui.px(36.0f)), 4));
            LinearLayout linearLayout9 = new LinearLayout(this.ctx);
            linearLayout9.setOrientation(1);
            TextView text5 = this.ui.text(strArr2[i][1], 12.0f, -1449235, true);
            text5.setLetterSpacing(0.1f);
            linearLayout9.addView(text5);
            TextView text6 = this.ui.text(strArr2[i][2], 10.5f, -7497055, false);
            text6.setLineSpacing(0.0f, 1.06f);
            linearLayout9.addView(text6, this.ui.mlp(2));
            linearLayout8.addView(linearLayout9, this.ui.withLeft(new LinearLayout.LayoutParams(0, -2, 1.0f), 10));
            r12.addView(linearLayout8, this.ui.withLeft(new LinearLayout.LayoutParams(0, -1, 1.0f), i2 == 0 ? 0 : 10));
            i = i3;
            strArr = strArr2;
            z = true;
            z3 = r12;
        }
        linearLayout3.addView(linearLayout6, this.ui.mlp(8));
        linearLayout3.addView(sectionHead("ЧТО ПОДДЕРЖИВАЕТСЯ"), this.ui.mlp(16));
        String[][] strArr3 = {new String[]{"st_ok", "Модели, текстуры, звуки, анимации"}, new String[]{"st_ok", "Сценарии, настройки, интерфейс, тексты"}, new String[]{"st_ok", "Правки DLTX и DXML"}, new String[]{"st_ok", "Установщики fomod и варианты"}, new String[]{"st_ok", "Архивы zip, 7z и rar"}, new String[]{"st_ok", "Готовые архивы игры .db"}, new String[]{"st_notes", "Шейдеры для ПК — не применятся"}, new String[]{"st_broken", "exe, dll и архивы под паролем"}};
        LinearLayout linearLayout10 = new LinearLayout(this.ctx);
        linearLayout10.setOrientation(1);
        linearLayout10.setBackground(panel(0));
        linearLayout10.setPadding(this.ui.px(14.0f), this.ui.px(10.0f), this.ui.px(14.0f), this.ui.px(12.0f));
        LinearLayout linearLayout11 = null;
        int i4 = 8;
        int i5 = 0;
        while (i5 < i4) {
            if (i5 % 2 == 0) {
                linearLayout11 = new LinearLayout(this.ctx);
                linearLayout10.addView(linearLayout11, this.ui.mlp(i5 == 0 ? 0 : 6));
            }
            LinearLayout linearLayout12 = new LinearLayout(this.ctx);
            linearLayout12.setGravity(16);
            linearLayout12.addView(icon(strArr3[i5][0], 22.0f));
            linearLayout12.addView(this.ui.text(strArr3[i5][1], 11.5f, -2300697, false), this.ui.withLeft(new LinearLayout.LayoutParams(0, -2, 1.0f), 8));
            linearLayout11.addView(linearLayout12, new LinearLayout.LayoutParams(0, -2, 1.0f));
            i5++;
            i4 = 8;
        }
        linearLayout3.addView(linearLayout10, this.ui.mlp(i4));
        return scrollView;
    }

    /* renamed from: lambda$add$36$ru-stalker-anomaly-ModManager, reason: not valid java name */
    /* synthetic */ void m656lambda$add$36$rustalkeranomalyModManager() {
        this.mh.pickArchive(new ModManager$$ExternalSyntheticLambda1(this));
    }

    /* renamed from: lambda$add$37$ru-stalker-anomaly-ModManager, reason: not valid java name */
    /* synthetic */ void m657lambda$add$37$rustalkeranomalyModManager(View view) {
        ratingRules(new Runnable() { // from class: ru.stalker.anomaly.ModManager$$ExternalSyntheticLambda34
            @Override // java.lang.Runnable
            public final void run() {
                ModManager.this.m656lambda$add$36$rustalkeranomalyModManager();
            }
        });
    }

    /* renamed from: lambda$add$38$ru-stalker-anomaly-ModManager, reason: not valid java name */
    /* synthetic */ void m658lambda$add$38$rustalkeranomalyModManager(View view) {
        this.importCancel = true;
    }

    private View simplePage(String str, String str2) {
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(this.ui.px(18.0f), this.ui.px(14.0f), this.ui.px(18.0f), this.ui.px(14.0f));
        linearLayout.addView(title(str));
        linearLayout.addView(info(str2), this.ui.mlp(12));
        return linearLayout;
    }

    void importUri(Uri uri) {
        opened(uri);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void opened(final Uri uri) {
        if (uri == null) {
            return;
        }
        closeArchive();
        this.importError = null;
        this.importResult = null;
        this.importBusy = true;
        this.importStage = "";
        this.importTotal = 0L;
        this.importDone = 0L;
        this.mh.rerender();
        this.io.execute(new Runnable() { // from class: ru.stalker.anomaly.ModManager$$ExternalSyntheticLambda7
            @Override // java.lang.Runnable
            public final void run() {
                ModManager.this.m695lambda$opened$40$rustalkeranomalyModManager(uri);
            }
        });
    }

    /* renamed from: lambda$opened$40$ru-stalker-anomaly-ModManager, reason: not valid java name */
    /* synthetic */ void m695lambda$opened$40$rustalkeranomalyModManager(Uri uri) {
        final String str;
        final ModImport.Archive archive = null;
        try {
            archive = ModImport.open(this.ctx, uri);
            str = null;
        } catch (Throwable th) {
            str = "Архив не читается: " + (th.getMessage() == null ? th.toString() : th.getMessage());
        }
        this.main.post(new Runnable() { // from class: ru.stalker.anomaly.ModManager$$ExternalSyntheticLambda18
            @Override // java.lang.Runnable
            public final void run() {
                ModManager.this.m694lambda$opened$39$rustalkeranomalyModManager(archive, str);
            }
        });
    }

    /* renamed from: lambda$opened$39$ru-stalker-anomaly-ModManager, reason: not valid java name */
    /* synthetic */ void m694lambda$opened$39$rustalkeranomalyModManager(ModImport.Archive archive, String str) {
        this.importBusy = false;
        this.archive = archive;
        this.importError = str;
        this.chosen.clear();
        if (archive != null) {
            this.importTitle = archive.title;
            for (ModImport.Option option : archive.options) {
                if (option.def || option.required) {
                    this.chosen.add(option);
                }
            }
        }
        this.mh.rerender();
    }

    private void closeArchive() {
        ModImport.Archive archive = this.archive;
        if (archive != null) {
            archive.close();
        }
        this.archive = null;
    }

    private View optionsView() {
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        linearLayout.setBackground(panel(1726783070));
        linearLayout.setPadding(this.ui.px(12.0f), this.ui.px(10.0f), this.ui.px(12.0f), this.ui.px(12.0f));
        linearLayout.addView(this.ui.section("НОВЫЙ МОД"));
        linearLayout.addView(this.ui.text(this.archive.fileName + " · " + ModsPage.mb(this.archive.fileSize) + " · в распакованном виде около " + ModsPage.mb(this.archive.unpacked()), 11.5f, -7497055, false), this.ui.mlp(4));
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setGravity(16);
        linearLayout2.addView(this.ui.text("Название", 13.0f, -2300697, true), new LinearLayout.LayoutParams(this.ui.px(90.0f), -2));
        EditText editText = new EditText(this.ctx);
        editText.setText(this.importTitle);
        editText.setTextColor(-1449235);
        editText.setTextSize(14.0f);
        editText.setSingleLine(true);
        editText.addTextChangedListener(new TextWatcher() { // from class: ru.stalker.anomaly.ModManager.2
            @Override // android.text.TextWatcher
            public void afterTextChanged(Editable editable) {
            }

            @Override // android.text.TextWatcher
            public void beforeTextChanged(CharSequence charSequence, int i, int i2, int i3) {
            }

            @Override // android.text.TextWatcher
            public void onTextChanged(CharSequence charSequence, int i, int i2, int i3) {
                ModManager.this.importTitle = charSequence.toString().trim();
            }
        });
        linearLayout2.addView(editText, new LinearLayout.LayoutParams(0, -2, 1.0f));
        linearLayout.addView(linearLayout2, this.ui.mlp(8));
        if (this.archive.options.size() > 1 || this.archive.fomod) {
            int i = 10;
            linearLayout.addView(this.ui.text(this.archive.fomod ? "В архиве установщик — выберите, что поставить:" : "В архиве несколько вариантов — выберите, что поставить. Выбранное ставится по порядку, позднее перекрывает раннее:", 12.5f, -2300697, false), this.ui.mlp(10));
            String str = null;
            for (final ModImport.Option option : this.archive.options) {
                if (!option.group.isEmpty() && !option.group.equals(str)) {
                    str = option.group;
                    linearLayout.addView(this.ui.section(str.toUpperCase(new Locale("ru"))), this.ui.mlp(i));
                }
                CheckBox checkBox = new CheckBox(this.ctx);
                checkBox.setText(option.title + (option.required ? " (обязательно)" : ""));
                checkBox.setTextColor(-1449235);
                checkBox.setTextSize(13.5f);
                checkBox.setChecked(this.chosen.contains(option));
                checkBox.setEnabled(!option.required);
                checkBox.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: ru.stalker.anomaly.ModManager$$ExternalSyntheticLambda28
                    @Override // android.widget.CompoundButton.OnCheckedChangeListener
                    public final void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                        ModManager.this.m696lambda$optionsView$41$rustalkeranomalyModManager(option, compoundButton, z);
                    }
                });
                linearLayout.addView(checkBox, this.ui.mlp(4));
                if (!option.about.isEmpty()) {
                    TextView text = this.ui.text(option.about, 11.5f, -7497055, false);
                    text.setMaxLines(3);
                    text.setPadding(this.ui.px(32.0f), 0, 0, 0);
                    linearLayout.addView(text);
                }
                i = 10;
            }
        }
        LinearLayout linearLayout3 = new LinearLayout(this.ctx);
        TextView slat = this.host.slat("Установить и проверить", true, 42.0f);
        slat.setTextSize(14.0f);
        slat.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ModManager$$ExternalSyntheticLambda29
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ModManager.this.m697lambda$optionsView$42$rustalkeranomalyModManager(view);
            }
        });
        linearLayout3.addView(slat, new LinearLayout.LayoutParams(this.ui.px(260.0f), -2));
        TextView slat2 = this.host.slat("Другой архив", false, 42.0f);
        slat2.setTextSize(13.0f);
        slat2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ModManager$$ExternalSyntheticLambda30
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ModManager.this.m698lambda$optionsView$43$rustalkeranomalyModManager(view);
            }
        });
        linearLayout3.addView(slat2, this.ui.withLeft(new LinearLayout.LayoutParams(this.ui.px(170.0f), -2), 8));
        linearLayout.addView(linearLayout3, this.ui.mlp(14));
        return linearLayout;
    }

    /* renamed from: lambda$optionsView$41$ru-stalker-anomaly-ModManager, reason: not valid java name */
    /* synthetic */ void m696lambda$optionsView$41$rustalkeranomalyModManager(ModImport.Option option, CompoundButton compoundButton, boolean z) {
        this.chosen.remove(option);
        if (z) {
            this.chosen.add(option);
        }
        if (this.archive == null) {
            return;
        }
        ArrayList arrayList = new ArrayList();
        for (ModImport.Option option2 : this.archive.options) {
            if (this.chosen.contains(option2)) {
                arrayList.add(option2);
            }
        }
        this.chosen.clear();
        this.chosen.addAll(arrayList);
    }

    /* renamed from: lambda$optionsView$42$ru-stalker-anomaly-ModManager, reason: not valid java name */
    /* synthetic */ void m697lambda$optionsView$42$rustalkeranomalyModManager(View view) {
        install();
    }

    /* renamed from: lambda$optionsView$43$ru-stalker-anomaly-ModManager, reason: not valid java name */
    /* synthetic */ void m698lambda$optionsView$43$rustalkeranomalyModManager(View view) {
        closeArchive();
        this.mh.pickArchive(new ModManager$$ExternalSyntheticLambda1(this));
    }

    private void install() {
        final ModLibrary lib = lib();
        if (lib == null || this.archive == null) {
            return;
        }
        if (this.chosen.isEmpty()) {
            this.host.toast("Выберите хотя бы один вариант");
            return;
        }
        String str = this.importTitle;
        final String str2 = (str == null || str.isEmpty()) ? this.archive.title : this.importTitle;
        this.importTitle = str2;
        this.importBusy = true;
        this.importCancel = false;
        this.importError = null;
        this.mh.rerender();
        final ModImport.Archive archive = this.archive;
        final ArrayList arrayList = new ArrayList(this.chosen);
        this.io.execute(new Runnable() { // from class: ru.stalker.anomaly.ModManager$$ExternalSyntheticLambda17
            @Override // java.lang.Runnable
            public final void run() {
                ModManager.this.m683lambda$install$45$rustalkeranomalyModManager(archive, arrayList, lib, str2);
            }
        });
    }

    /* renamed from: lambda$install$45$ru-stalker-anomaly-ModManager, reason: not valid java name */
    /* synthetic */ void m683lambda$install$45$rustalkeranomalyModManager(ModImport.Archive archive, List list, ModLibrary modLibrary, String str) {
        final ModLibrary modLibrary2;
        final String th;
        final ModImport.Result result = null;
        try {
            modLibrary2 = modLibrary;
            try {
                result = ModImport.install(this.ctx, archive, list, modLibrary2, str, new ModImport.Progress() { // from class: ru.stalker.anomaly.ModManager.3
                    @Override // ru.stalker.anomaly.ModImport.Progress
                    public void stage(String str2, long j, long j2) {
                        ModManager.this.importStage = str2;
                        ModManager.this.importDone = j;
                        ModManager.this.importTotal = j2;
                    }

                    @Override // ru.stalker.anomaly.ModImport.Progress
                    public boolean cancelled() {
                        return ModManager.this.importCancel;
                    }
                });
                th = null;
            } catch (Throwable th2) {
                th = th2;
                Throwable th3 = th;
                th = th3.getMessage() == null ? th3.toString() : th3.getMessage();
                this.main.post(new Runnable() { // from class: ru.stalker.anomaly.ModManager$$ExternalSyntheticLambda3
                    @Override // java.lang.Runnable
                    public final void run() {
                        ModManager.this.m682lambda$install$44$rustalkeranomalyModManager(result, th, modLibrary2);
                    }
                });
            }
        } catch (Throwable th4) {
            th = th4;
            modLibrary2 = modLibrary;
        }
        this.main.post(new Runnable() { // from class: ru.stalker.anomaly.ModManager$$ExternalSyntheticLambda3
            @Override // java.lang.Runnable
            public final void run() {
                ModManager.this.m682lambda$install$44$rustalkeranomalyModManager(result, th, modLibrary2);
            }
        });
    }

    /* renamed from: lambda$install$44$ru-stalker-anomaly-ModManager, reason: not valid java name */
    /* synthetic */ void m682lambda$install$44$rustalkeranomalyModManager(ModImport.Result result, String str, ModLibrary modLibrary) {
        String str2;
        this.importBusy = false;
        this.importResult = result;
        if (str == null) {
            str2 = null;
        } else {
            str2 = "Мод не установлен: " + str;
        }
        this.importError = str2;
        closeArchive();
        if (result != null) {
            this.reports.put(result.id, result.report);
            ModLibrary.Mod find = modLibrary.find(result.id);
            if (find != null) {
                this.reportStamp.put(result.id, Long.valueOf(stamp(find)));
            }
            rebuild();
        }
        this.mh.rerender();
    }

    private View resultView(ModLibrary modLibrary) {
        String str;
        LinearLayout linearLayout;
        final ModImport.Result result = this.importResult;
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(1);
        ModLibrary.Mod find = modLibrary.find(result.id);
        int verdict = find != null ? verdict(find) : result.report.verdict;
        String str2 = "«" + this.importTitle + "» установлен";
        int i = result.files;
        String plural = ShopPage.plural(result.files, "файл", "файла", "файлов");
        String mb = ModsPage.mb(result.bytes);
        String str3 = "";
        if (result.capped > 0) {
            str = " · уменьшено текстур: " + result.capped;
        } else {
            str = "";
        }
        String str4 = verdict == 3 ? ". Мод выключен: для телефона в нём ничего нет." : ". Мод включён и стоит последним в списке.";
        if (result.rawHeavy > 0) {
            linearLayout = linearLayout2;
            str3 = "\nВнимание: в моде " + result.rawHeavy + " " + ShopPage.plural(result.rawHeavy, "тяжёлая несжатая текстура", "тяжёлые несжатые текстуры", "тяжёлых несжатых текстур") + " (" + ModsPage.mb(result.rawHeavyBytes) + ", обычно значки интерфейса). На телефонах с 4–6 ГБ памяти игра с ним может вылетать или выгружаться — если так, выключите мод в «Моих модах».";
        } else {
            linearLayout = linearLayout2;
        }
        int verdictColor = verdictColor(verdict);
        View banner = banner(verdictColor, str2 + " — " + verdictText(verdict, false).toLowerCase(new Locale("ru")), i + " " + plural + " · " + mb + str + str4 + str3);
        LinearLayout linearLayout3 = linearLayout;
        linearLayout3.addView(banner);
        ArrayList arrayList = new ArrayList(result.report.findings);
        ModCheck.BuildReport buildReport = this.build;
        List<ModCheck.Finding> list = buildReport == null ? null : buildReport.perMod.get(result.id);
        if (list != null) {
            arrayList.addAll(list);
        }
        Collections.sort(arrayList, new Comparator() { // from class: ru.stalker.anomaly.ModManager$$ExternalSyntheticLambda39
            @Override // java.util.Comparator
            public final int compare(Object obj, Object obj2) {
                return ModManager.lambda$resultView$46((ModCheck.Finding) obj, (ModCheck.Finding) obj2);
            }
        });
        if (!arrayList.isEmpty()) {
            LinearLayout box = this.ui.box("СОВМЕСТИМОСТЬ");
            Iterator it = arrayList.iterator();
            while (it.hasNext()) {
                box.addView(findingBlock((ModCheck.Finding) it.next()), this.ui.mlp(8));
            }
            linearLayout3.addView(box, this.ui.mlp(12));
        }
        LinearLayout linearLayout4 = new LinearLayout(this.ctx);
        TextView slat = this.host.slat("К моим модам", true, 40.0f);
        slat.setTextSize(14.0f);
        slat.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ModManager$$ExternalSyntheticLambda40
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ModManager.this.m702lambda$resultView$47$rustalkeranomalyModManager(result, view);
            }
        });
        linearLayout4.addView(slat, new LinearLayout.LayoutParams(this.ui.px(200.0f), -2));
        TextView slat2 = this.host.slat("Добавить ещё", false, 40.0f);
        slat2.setTextSize(13.0f);
        slat2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ModManager$$ExternalSyntheticLambda41
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ModManager.this.m703lambda$resultView$48$rustalkeranomalyModManager(view);
            }
        });
        linearLayout4.addView(slat2, this.ui.withLeft(new LinearLayout.LayoutParams(this.ui.px(170.0f), -2), 8));
        linearLayout3.addView(linearLayout4, this.ui.mlp(14));
        return linearLayout3;
    }

    static /* synthetic */ int lambda$resultView$46(ModCheck.Finding finding, ModCheck.Finding finding2) {
        return finding2.level - finding.level;
    }

    /* renamed from: lambda$resultView$47$ru-stalker-anomaly-ModManager, reason: not valid java name */
    /* synthetic */ void m702lambda$resultView$47$rustalkeranomalyModManager(ModImport.Result result, View view) {
        this.importResult = null;
        this.detail = result.id;
        this.mh.openShop();
    }

    /* renamed from: lambda$resultView$48$ru-stalker-anomaly-ModManager, reason: not valid java name */
    /* synthetic */ void m703lambda$resultView$48$rustalkeranomalyModManager(View view) {
        this.importResult = null;
        this.mh.pickArchive(new ModManager$$ExternalSyntheticLambda1(this));
    }

    void downloadCatalog(ModDownload.Mod mod, List<ModDownload.Mod> list) {
        final ModLibrary lib = lib();
        if (lib == null || this.importBusy) {
            return;
        }
        final ArrayList arrayList = new ArrayList();
        for (String str : mod.requires) {
            if (lib.find(str) == null) {
                for (ModDownload.Mod mod2 : list) {
                    if (mod2.id.equals(str)) {
                        arrayList.add(mod2);
                    }
                }
            }
        }
        arrayList.add(mod);
        closeArchive();
        this.importBusy = true;
        this.importCancel = false;
        this.importError = null;
        this.importResult = null;
        this.importTitle = mod.title;
        this.importStage = "Соединяюсь с " + host(mod.download) + "…";
        this.importTotal = 0L;
        this.importDone = 0L;
        this.mh.openMode("add");
        this.io.execute(new Runnable() { // from class: ru.stalker.anomaly.ModManager$$ExternalSyntheticLambda42
            @Override // java.lang.Runnable
            public final void run() {
                ModManager.this.m676lambda$downloadCatalog$51$rustalkeranomalyModManager(arrayList, lib);
            }
        });
    }

    /* renamed from: lambda$downloadCatalog$51$ru-stalker-anomaly-ModManager, reason: not valid java name */
    /* synthetic */ void m676lambda$downloadCatalog$51$rustalkeranomalyModManager(List list, final ModLibrary modLibrary) {
        final String str;
        Iterator<ModImport.Option> it;
        Iterator it2 = list.iterator();
        final ModImport.Result result = null;
        while (it2.hasNext()) {
            final ModDownload.Mod mod = (ModDownload.Mod) it2.next();
            this.importTitle = mod.title;
            File file = new File(new File(GameFiles.ownDir(modLibrary.gameDir), "mods_download"), mod.id + ".archive");
            try {
                ModCatalog.download(mod.download, file, new ModCatalog.Progress() { // from class: ru.stalker.anomaly.ModManager.4
                    @Override // ru.stalker.anomaly.ModCatalog.Progress
                    public void at(long j, long j2) {
                        String str2;
                        ModManager modManager = ModManager.this;
                        String str3 = mod.title;
                        String host = ModManager.host(mod.download);
                        String mb = ModsPage.mb(j);
                        if (j2 > 0) {
                            str2 = " из " + ModsPage.mb(j2);
                        } else {
                            str2 = "";
                        }
                        modManager.importStage = "Скачиваю «" + str3 + "» с " + host + " · " + mb + str2;
                        ModManager.this.importDone = j;
                        ModManager modManager2 = ModManager.this;
                        if (j2 <= 0) {
                            j2 = 0;
                        }
                        modManager2.importTotal = j2;
                    }

                    @Override // ru.stalker.anomaly.ModCatalog.Progress
                    public boolean cancelled() {
                        return ModManager.this.importCancel;
                    }
                });
                this.importStage = "Открываю архив…";
                this.importTotal = 0L;
                this.importDone = 0L;
                ModImport.Archive open = ModImport.open(this.ctx, Uri.fromFile(file));
                try {
                    if (open.unsupported != null) {
                        throw new IOException(open.unsupported);
                    }
                    ArrayList arrayList = new ArrayList();
                    int i = 0;
                    if (!mod.installDirs.isEmpty()) {
                        Iterator<ModImport.Option> it3 = open.options.iterator();
                        while (it3.hasNext()) {
                            ModImport.Option next = it3.next();
                            String lowerCase = next.folders.isEmpty() ? "" : next.folders.get(i)[i].toLowerCase(Locale.ROOT);
                            for (String str2 : mod.installDirs) {
                                it = it3;
                                String replace = str2.toLowerCase(Locale.ROOT).replace('\\', '/');
                                if (!lowerCase.contains("/" + replace + "/")) {
                                    if (!lowerCase.startsWith(replace + "/") && !next.title.equalsIgnoreCase(str2)) {
                                        it3 = it;
                                    }
                                }
                                arrayList.add(next);
                            }
                            it = it3;
                            it3 = it;
                            i = 0;
                        }
                    }
                    if (arrayList.isEmpty()) {
                        for (ModImport.Option option : open.options) {
                            if (option.def || option.required) {
                                arrayList.add(option);
                            }
                        }
                    }
                    if (arrayList.isEmpty() && !open.options.isEmpty()) {
                        arrayList.add(open.options.get(0));
                    }
                    JSONObject jSONObject = new JSONObject();
                    jSONObject.put("catalog", mod.id);
                    jSONObject.put("version", mod.version);
                    jSONObject.put("author", mod.authors);
                    jSONObject.put("local", false);
                    jSONObject.put("source", mod.sourceUrl);
                    result = ModImport.install(this.ctx, open, arrayList, modLibrary, mod.title, mod.id, jSONObject, new ModImport.Progress() { // from class: ru.stalker.anomaly.ModManager.5
                        @Override // ru.stalker.anomaly.ModImport.Progress
                        public void stage(String str3, long j, long j2) {
                            ModManager.this.importStage = str3;
                            ModManager.this.importDone = j;
                            ModManager.this.importTotal = j2;
                        }

                        @Override // ru.stalker.anomaly.ModImport.Progress
                        public boolean cancelled() {
                            return ModManager.this.importCancel;
                        }
                    });
                    if (open != null) {
                        open.close();
                    }
                    ModTrust.record(this.ctx, new File(modLibrary.root, result.id));
                    this.main.post(new Runnable() { // from class: ru.stalker.anomaly.ModManager$$ExternalSyntheticLambda5
                        @Override // java.lang.Runnable
                        public final void run() {
                            ModManager.this.m674lambda$downloadCatalog$49$rustalkeranomalyModManager(result, modLibrary);
                        }
                    });
                } finally {
                }
            } catch (Throwable th) {
                try {
                    str = "«" + mod.title + "»: " + (th.getMessage() == null ? th.toString() : th.getMessage());
                } finally {
                    file.delete();
                }
            }
        }
        str = null;
        this.main.post(new Runnable() { // from class: ru.stalker.anomaly.ModManager$$ExternalSyntheticLambda6
            @Override // java.lang.Runnable
            public final void run() {
                ModManager.this.m675lambda$downloadCatalog$50$rustalkeranomalyModManager(str, result, modLibrary);
            }
        });
    }

    /* renamed from: lambda$downloadCatalog$49$ru-stalker-anomaly-ModManager, reason: not valid java name */
    /* synthetic */ void m674lambda$downloadCatalog$49$rustalkeranomalyModManager(ModImport.Result result, ModLibrary modLibrary) {
        this.reports.put(result.id, result.report);
        ModLibrary.Mod find = modLibrary.find(result.id);
        if (find != null) {
            this.reportStamp.put(result.id, Long.valueOf(stamp(find)));
            find.marker = null;
        }
    }

    /* renamed from: lambda$downloadCatalog$50$ru-stalker-anomaly-ModManager, reason: not valid java name */
    /* synthetic */ void m675lambda$downloadCatalog$50$rustalkeranomalyModManager(String str, ModImport.Result result, ModLibrary modLibrary) {
        this.importBusy = false;
        String str2 = null;
        if (str != null) {
            result = null;
        }
        this.importResult = result;
        if (str != null) {
            str2 = "Мод не установлен — " + str;
        }
        this.importError = str2;
        modLibrary.reload();
        rebuild();
        this.mh.rerender();
    }

    void importForCatalog(final ModDownload.Mod mod, final Uri uri) {
        final ModLibrary lib = lib();
        if (lib == null || this.importBusy) {
            return;
        }
        closeArchive();
        this.importBusy = true;
        this.importCancel = false;
        this.importError = null;
        this.importResult = null;
        this.importTitle = mod.title;
        this.importStage = "Открываю архив…";
        this.importTotal = 0L;
        this.importDone = 0L;
        this.mh.openMode("add");
        this.io.execute(new Runnable() { // from class: ru.stalker.anomaly.ModManager$$ExternalSyntheticLambda12
            @Override // java.lang.Runnable
            public final void run() {
                ModManager.this.m681lambda$importForCatalog$53$rustalkeranomalyModManager(uri, mod, lib);
            }
        });
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Removed duplicated region for block: B:26:0x00c8 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:36:? A[Catch: all -> 0x00d2, SYNTHETIC, TRY_LEAVE, TryCatch #1 {all -> 0x00d2, blocks: (B:34:0x00d1, B:33:0x00ce, B:27:0x00c8), top: B:24:0x00c6, inners: #5 }] */
    /* JADX WARN: Removed duplicated region for block: B:41:0x00dd  */
    /* JADX WARN: Removed duplicated region for block: B:45:0x00e2  */
    /* JADX WARN: Removed duplicated region for block: B:63:0x00ab A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* renamed from: lambda$importForCatalog$53$ru-stalker-anomaly-ModManager, reason: not valid java name */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    /* synthetic */ void m681lambda$importForCatalog$53$rustalkeranomalyModManager(android.net.Uri r12, ru.stalker.anomaly.ModDownload.Mod r13, ru.stalker.anomaly.ModLibrary r14) {
        /*
            Method dump skipped, instructions count: 244
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.anomaly.ModManager.m681lambda$importForCatalog$53$rustalkeranomalyModManager(android.net.Uri, ru.stalker.anomaly.ModDownload$Mod, ru.stalker.anomaly.ModLibrary):void");
    }

    /* renamed from: lambda$importForCatalog$52$ru-stalker-anomaly-ModManager, reason: not valid java name */
    /* synthetic */ void m680lambda$importForCatalog$52$rustalkeranomalyModManager(ModImport.Result result, String str, ModLibrary modLibrary) {
        String str2;
        this.importBusy = false;
        this.importResult = result;
        if (str == null) {
            str2 = null;
        } else {
            str2 = "Мод не установлен: " + str;
        }
        this.importError = str2;
        if (result != null) {
            this.reports.put(result.id, result.report);
            ModLibrary.Mod find = modLibrary.find(result.id);
            if (find != null) {
                this.reportStamp.put(result.id, Long.valueOf(stamp(find)));
            }
        }
        modLibrary.reload();
        rebuild();
        this.mh.rerender();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String host(String str) {
        try {
            return new URL(str).getHost().replaceFirst("^www\\.", "");
        } catch (Exception unused) {
            return "сайта";
        }
    }

    boolean catalogInstalled(ModDownload.Mod mod) {
        ModLibrary lib = lib();
        return (lib == null || lib.find(mod.id) == null) ? false : true;
    }

    boolean removeCatalog(ModDownload.Mod mod) {
        ModLibrary lib = lib();
        ModLibrary.Mod find = lib == null ? null : lib.find(mod.id);
        if (find == null) {
            return false;
        }
        boolean remove = lib.remove(find);
        this.reports.remove(mod.id);
        this.reportStamp.remove(mod.id);
        rebuild();
        return remove;
    }

    private View info(String str) {
        LinearLayout tile = this.ui.tile();
        TextView text = this.ui.text(str, 13.5f, -2300697, false);
        text.setLineSpacing(0.0f, 1.15f);
        tile.addView(text);
        return tile;
    }

    private void ratingRules(final Runnable runnable) {
        String ratingRules = SocialApi.ratingRules(true);
        if (runnable != null) {
            ratingRules = "Свой мод из архива выключает рейтинг: пока он включён, опыт, рейтинг, медали и сезон не засчитываются. Выключите его в «Моих модах» — и следующая игра снова пойдёт в рейтинг.\n\n" + ratingRules;
        }
        AlertDialog.Builder message = new Lang.Builder(this.ctx, android.R.style.Theme.DeviceDefault.Dialog.Alert).setTitle(runnable != null ? "Свой мод — без рейтинга" : "Рейтинг и моды").setMessage(ratingRules);
        if (runnable != null) {
            message.setPositiveButton("Выбрать архив", new DialogInterface.OnClickListener() { // from class: ru.stalker.anomaly.ModManager$$ExternalSyntheticLambda4
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i) {
                    runnable.run();
                }
            }).setNegativeButton("Отмена", (DialogInterface.OnClickListener) null);
        } else {
            message.setPositiveButton("Понятно", (DialogInterface.OnClickListener) null);
        }
        message.show();
    }

    private LinearLayout banner(int i, String str, String str2) {
        String str3;
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        GradientDrawable gradientDrawable = new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT, new int[]{SettingsWidgets.alpha(i, 0.24f), SettingsWidgets.alpha(i, 0.06f)});
        gradientDrawable.setCornerRadius(this.ui.px(10.0f));
        gradientDrawable.setStroke(this.ui.px(1.2f), SettingsWidgets.alpha(i, 0.6f));
        linearLayout.setBackground(gradientDrawable);
        linearLayout.setPadding(this.ui.px(12.0f), this.ui.px(10.0f), this.ui.px(12.0f), this.ui.px(11.0f));
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setGravity(16);
        if (i == RED) {
            str3 = "st_broken";
        } else {
            str3 = i == AMBER ? "st_notes" : i == ORANGE ? "st_partial" : i == GREEN ? "st_ok" : null;
        }
        if (str3 != null) {
            linearLayout2.addView(icon(str3, 26.0f));
        }
        linearLayout2.addView(this.ui.text(str, 15.0f, -1449235, true), this.ui.withLeft(new LinearLayout.LayoutParams(0, -2, 1.0f), str3 != null ? 10 : 0));
        linearLayout.addView(linearLayout2);
        if (str2 != null && !str2.isEmpty()) {
            TextView text = this.ui.text(str2, 12.5f, -2300697, false);
            text.setLineSpacing(0.0f, 1.1f);
            linearLayout.addView(text, this.ui.mlp(5));
        }
        return linearLayout;
    }
}
