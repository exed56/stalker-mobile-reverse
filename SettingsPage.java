package ru.stalker.anomaly;

import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.SharedPreferences;
import android.graphics.drawable.GradientDrawable;
import android.os.Handler;
import android.os.Looper;
import android.text.TextUtils;
import android.view.Display;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;
import java.io.File;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import ru.stalker.anomaly.GameSettings;
import ru.stalker.anomaly.SettingsPage;
import ru.stalker.anomaly.SettingsWidgets;
import ru.stalker.hub.App;
import ru.stalker.hub.P2p;

/* loaded from: classes.dex */
final class SettingsPage {
    private static final String PREF_TAB = "settings_tab";
    private SettingsWidgets.SwitchView audioSw;
    private final TextView badge;
    private final View[] bodies;
    private final FrameLayout bodyFrame;
    private final List<Bound> bound;
    private final List<SettingsWidgets.PresetCard> cards;
    private final Context ctx;
    final TextView dirText;
    private SettingsWidgets.SegView fpsSeg;
    private SettingsWidgets.SwitchView glSw;
    private final Host host;
    private SettingsWidgets.SwitchView introSw;
    private final ExecutorService io = Executors.newSingleThreadExecutor();
    private final SettingsWidgets.LoadMeter meter;
    private TextView p2pStatus;
    private final Runnable p2pTick;
    private TextView p2pTotal;
    private final Handler p2pUi;
    private final SharedPreferences prefs;
    private SettingsWidgets.SwitchView reportsSw;
    private int[] resHeights;
    private TextView resNote;
    private SettingsWidgets.SliderView resSlider;
    private TextView resValue;
    private final View root;
    private final TextView subtitle;
    private int tab;
    private final SettingsWidgets.TabView[] tabs;
    private final int texFloor;
    private final TextView title;
    private Map<String, String> values;
    private static final String[] TABS = {"Графика", "Свет и тени", "Эффекты", "Изображение", "Управление", "Прочее"};
    private static final int[] ICONS = {0, 1, 2, 3, 4, 5};
    private static final String[] SUBTITLES = {"Набор целиком или каждая настройка отдельно", "Самое тяжёлое — солнце, его тени и затенение", "Каждый эффект — ещё один проход по кадру", "Почти без нагрузки на телефон", "Сенсорные кнопки, обзор, гироскоп и геймпад", "Папка игры, язык и заставки"};
    private static final String[][] LAYOUT = {new String[]{"#res", "#fps", "rs_vis_distance", "r__geometry_lod", "r__detail_density", "r__detail_radius", "texture_lod", "r__tf_aniso", "r__optimize_static_geom", "r__optimize_dynamic_geom", "r__optimize_shadow_geom", "r__detail_height"}, new String[]{"renderer", "r2_sun", "r2_sun_details", "r2_sun_quality", "rs_sun_shadows_auto", "r2_smap_size", "r2_ssao", "r2_sun_shafts", "r2_sunshafts_mode", "r2_volumetric_lights", "r__lens_flares", "ai_use_torch_dynamic_lights", "r2_slight_fade"}, new String[]{"r3_water_refl", "r2_ls_squality", "r2_dof_enable", "r2_steep_parallax", "r2_soft_particles", "r2_soft_water", "r2_ls_bloom_fast", "r__rain_drops", "g_3d_scopes"}, new String[]{"rs_c_brightness", "rs_c_contrast", "rs_c_gamma", "r__exposure", "r__saturation", "r__gamma", "ui_text_scale", "hud_crosshair_style", "fov", "hud_fov", "rs_fps", "mouse_invert"}};
    private static final String[] RESET_ALL_KEYS = {"render_height", "fps_idx", "nointro", "vibro", "pause_shop", "audio_safe", "keep_gfx", "gl_strict", "look_sens", "btn_scale", "btn_alpha", "joy_static", "third_person", "hold_refire", "lean_toggle", "aim_hold", "squad_hud", "help_call", "help_call_x", "help_call_y", "legend_plaques", "quiet_play", "plaque_scale", "touch_windows_on", "ctrl_scheme", "ctl_snap", "pad_hide", "pad_hide_joy", "pad_force", "ctrl_panel_tab"};

    interface Host {
        void askDir();

        void back();

        boolean busy();

        File gameDir();

        boolean gameRunning();

        void importMusic();

        void openAim();

        void openButtons();

        void openControls();

        void openDownload();

        void openGamepad();

        SharedPreferences prefs();

        int renderHeight();

        int[] renderSize(int i);

        int[] resSteps();

        int[] screenSize();

        void setLanguage(String str);

        void showLog();

        TextView slat(String str, boolean z, float f);

        void verifyArchives();

        String version();
    }

    /* JADX INFO: Access modifiers changed from: private */
    static final class Bound {
        SettingsWidgets.CostView cost;
        View dot;
        GameSettings.Opt o;
        SettingsWidgets.SegView seg;
        SettingsWidgets.SliderView sl;
        SettingsWidgets.SwitchView sw;
        TextView value;

        private Bound() {
        }
    }

    SettingsPage(Context context, final Host host) {
        String[] strArr = TABS;
        this.tabs = new SettingsWidgets.TabView[strArr.length];
        this.bodies = new View[strArr.length];
        this.bound = new ArrayList();
        this.cards = new ArrayList();
        this.values = new HashMap();
        this.tab = -1;
        this.resHeights = new int[0];
        this.p2pUi = new Handler(Looper.getMainLooper());
        this.p2pTick = new Runnable() { // from class: ru.stalker.anomaly.SettingsPage.1
            @Override // java.lang.Runnable
            public void run() {
                if (SettingsPage.this.p2pStatus == null || !SettingsPage.this.p2pStatus.isAttachedToWindow()) {
                    return;
                }
                SettingsPage.this.p2pStatus.setText(P2p.statusLine(SettingsPage.this.ctx));
                String str = P2p.totalLine(SettingsPage.this.ctx);
                SettingsPage.this.p2pTotal.setText(str);
                SettingsPage.this.p2pTotal.setVisibility(str.isEmpty() ? 8 : 0);
                SettingsPage.this.p2pUi.postDelayed(this, 2000L);
            }
        };
        this.ctx = context;
        this.host = host;
        this.prefs = host.prefs();
        this.texFloor = GameFiles.textureFloor(GameFiles.totalRam(context));
        this.dirText = text("", 13.0f, 0xFFDFDBE7, false);
        LinearLayout linearLayout = new LinearLayout(context);
        linearLayout.setOrientation(0);
        View view = new View(context);
        view.setBackground(new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT, new int[]{723720, 0xC00B0B0B, 0xF00B0B0B}));
        linearLayout.addView(view, new LinearLayout.LayoutParams(px(34.0f), -1));
        LinearLayout linearLayout2 = new LinearLayout(context);
        linearLayout2.setOrientation(0);
        linearLayout2.setBackground(new GradientDrawable(GradientDrawable.Orientation.TOP_BOTTOM, new int[]{0xD60E0E0F, 0xE6080808}));
        linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(0, -1, 1.0f));
        LinearLayout linearLayout3 = new LinearLayout(context);
        linearLayout3.setOrientation(1);
        linearLayout3.setPadding(0, px(10.0f), 0, px(10.0f));
        linearLayout3.setBackground(new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT, new int[]{0xFF090909, 0xFF0E0D0E}));
        LinearLayout linearLayout4 = new LinearLayout(context);
        linearLayout4.setOrientation(0);
        linearLayout4.setGravity(16);
        linearLayout4.setPadding(px(14.0f), 0, px(10.0f), 0);
        ImageView imageView = new ImageView(context);
        imageView.setImageResource(ru.stalker.soc.R.drawable.anomaly__emblem);
        linearLayout4.addView(imageView, new LinearLayout.LayoutParams(px(30.0f), px(30.0f)));
        TextView text = text("НАСТРОЙКИ", 16.0f, 0xFFE5E1ED, true);
        text.setLetterSpacing(0.16f);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        layoutParams.leftMargin = px(8.0f);
        linearLayout4.addView(text, layoutParams);
        linearLayout3.addView(linearLayout4, new LinearLayout.LayoutParams(-1, px(40.0f)));
        View view2 = new View(context);
        view2.setBackground(new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT, new int[]{0x00D99B3D, 0xAAD99B3D, 0x00D99B3D}));
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, px(1.0f));
        layoutParams2.setMargins(px(12.0f), px(4.0f), px(12.0f), px(6.0f));
        linearLayout3.addView(view2, layoutParams2);
        LinearLayout linearLayout5 = new LinearLayout(context);
        linearLayout5.setOrientation(1);
        int idx = 0;
        while (true) {
            String[] strArr2 = TABS;
            if (idx >= strArr2.length) {
                break;
            }
            final int i = idx;
            SettingsWidgets.TabView tabView = new SettingsWidgets.TabView(context, ICONS[i], strArr2[i]);
            tabView.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.SettingsPage$$ExternalSyntheticLambda2
                @Override // android.view.View.OnClickListener
                public final void onClick(View view3) {
                    SettingsPage.this.m891lambda$new$0$rustalkeranomalySettingsPage(i, view3);
                }
            });
            linearLayout5.addView(tabView, new LinearLayout.LayoutParams(-1, -2));
            this.tabs[i] = tabView;
            idx++;
        }
        ScrollView scrollView = new ScrollView(context);
        scrollView.setVerticalScrollBarEnabled(false);
        scrollView.addView(linearLayout5);
        linearLayout3.addView(scrollView, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        TextView slat = host.slat("Назад", false, 40.0f);
        slat.setTextSize(15.0f);
        slat.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.SettingsPage$$ExternalSyntheticLambda3
            @Override // android.view.View.OnClickListener
            public final void onClick(View view3) {
                SettingsPage.this.host.back();
            }
        });
        LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams3.setMargins(px(12.0f), px(6.0f), px(12.0f), 0);
        linearLayout3.addView(slat, layoutParams3);
        linearLayout2.addView(linearLayout3, new LinearLayout.LayoutParams(px(172.0f), -1));
        View view3 = new View(context);
        view3.setBackgroundColor(0xFF232324);
        linearLayout2.addView(view3, new LinearLayout.LayoutParams(px(1.0f), -1));
        LinearLayout linearLayout6 = new LinearLayout(context);
        linearLayout6.setOrientation(1);
        linearLayout6.setPadding(px(16.0f), px(10.0f), px(18.0f), 0);
        LinearLayout linearLayout7 = new LinearLayout(context);
        linearLayout7.setOrientation(0);
        linearLayout7.setGravity(16);
        LinearLayout linearLayout8 = new LinearLayout(context);
        linearLayout8.setOrientation(1);
        LinearLayout linearLayout9 = new LinearLayout(context);
        linearLayout9.setOrientation(0);
        linearLayout9.setGravity(16);
        TextView text2 = text("", 21.0f, 0xFFE5E1ED, true);
        this.title = text2;
        text2.setLetterSpacing(0.12f);
        text2.setAllCaps(true);
        linearLayout9.addView(text2);
        TextView text3 = text("СВОИ НАСТРОЙКИ", 11.0f, 0xFFD99B3D, true);
        this.badge = text3;
        text3.setLetterSpacing(0.12f);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setCornerRadius(px(10.0f));
        gradientDrawable.setStroke(px(1.0f), 0xAAD99B3D);
        gradientDrawable.setColor(0x22D99B3D);
        text3.setBackground(gradientDrawable);
        text3.setPadding(px(9.0f), px(2.0f), px(9.0f), px(3.0f));
        LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(-2, -2);
        layoutParams4.leftMargin = px(10.0f);
        linearLayout9.addView(text3, layoutParams4);
        linearLayout8.addView(linearLayout9);
        TextView text4 = text("", 12.0f, 0xFF9C99A1, false);
        this.subtitle = text4;
        text4.setMaxLines(1);
        text4.setEllipsize(TextUtils.TruncateAt.END);
        linearLayout8.addView(text4);
        linearLayout7.addView(linearLayout8, new LinearLayout.LayoutParams(0, -2, 1.0f));
        SettingsWidgets.LoadMeter loadMeter = new SettingsWidgets.LoadMeter(context);
        this.meter = loadMeter;
        LinearLayout.LayoutParams layoutParams5 = new LinearLayout.LayoutParams(-2, -2);
        layoutParams5.leftMargin = px(12.0f);
        linearLayout7.addView(loadMeter, layoutParams5);
        linearLayout6.addView(linearLayout7);
        FrameLayout frameLayout = new FrameLayout(context);
        this.bodyFrame = frameLayout;
        LinearLayout.LayoutParams layoutParams6 = new LinearLayout.LayoutParams(-1, 0, 1.0f);
        layoutParams6.topMargin = px(8.0f);
        linearLayout6.addView(frameLayout, layoutParams6);
        linearLayout2.addView(linearLayout6, new LinearLayout.LayoutParams(0, -1, 1.0f));
        this.root = linearLayout;
        int i2 = 0;
        while (true) {
            String[] strArr3 = TABS;
            if (i2 < strArr3.length) {
                this.bodies[i2] = scroll(buildTab(i2));
                this.bodies[i2].setVisibility(8);
                this.bodyFrame.addView(this.bodies[i2], new FrameLayout.LayoutParams(-1, -1));
                i2++;
            } else {
                reload();
                showTab(Math.max(0, Math.min(strArr3.length - 1, this.prefs.getInt(PREF_TAB, 0))), false);
                return;
            }
        }
    }

    /* renamed from: lambda$new$0$ru-stalker-anomaly-SettingsPage, reason: not valid java name */
    /* synthetic */ void m891lambda$new$0$rustalkeranomalySettingsPage(int i, View view) {
        showTab(i, true);
    }

    View view() {
        return this.root;
    }

    void reload() {
        this.values = GameSettings.load(this.ctx, this.host.gameDir());
        SettingsWidgets.SliderView sliderView = this.resSlider;
        if (sliderView != null) {
            sliderView.setValue(this.resHeights.length > 1 ? resIndex(this.host.renderHeight()) / (this.resHeights.length - 1) : 1.0f);
            updateRes();
        }
        SettingsWidgets.SegView segView = this.fpsSeg;
        if (segView != null) {
            segView.setSelected(this.prefs.getInt("fps_idx", 4), false);
        }
        SettingsWidgets.SwitchView switchView = this.introSw;
        if (switchView != null) {
            switchView.setOn(this.prefs.getBoolean("nointro", true), false);
        }
        SettingsWidgets.SwitchView switchView2 = this.audioSw;
        if (switchView2 != null) {
            switchView2.setOn(this.prefs.getBoolean("audio_safe", false), false);
        }
        SettingsWidgets.SwitchView switchView3 = this.glSw;
        if (switchView3 != null) {
            switchView3.setOn(this.prefs.getBoolean("gl_strict", false), false);
        }
        SettingsWidgets.SwitchView switchView4 = this.reportsSw;
        if (switchView4 != null) {
            switchView4.setOn(CrashReporter.allowed(this.prefs), false);
        }
        Iterator<Bound> it = this.bound.iterator();
        while (it.hasNext()) {
            bindValue(it.next(), false);
        }
        updateDerived(false);
        if (this.tab >= 0) {
            updateHeader();
        }
    }

    void openTab(int i) {
        showTab(Math.max(0, Math.min(TABS.length - 1, i)), false);
    }

    private void showTab(int i, boolean z) {
        int i2 = this.tab;
        if (i == i2) {
            return;
        }
        this.tab = i;
        this.prefs.edit().putInt(PREF_TAB, i).apply();
        int i3 = 0;
        while (true) {
            SettingsWidgets.TabView[] tabViewArr = this.tabs;
            if (i3 >= tabViewArr.length) {
                break;
            }
            tabViewArr[i3].setSel(i3 == i);
            i3++;
        }
        if (i2 >= 0) {
            this.bodies[i2].setVisibility(8);
        }
        View view = this.bodies[i];
        view.setVisibility(0);
        if (z) {
            view.setAlpha(0.0f);
            view.setTranslationY(px(10.0f));
            view.animate().alpha(1.0f).translationY(0.0f).setDuration(170L).start();
        }
        updateHeader();
    }

    private void updateHeader() {
        this.title.setText(TABS[this.tab]);
        int i = this.tab;
        boolean z = i <= 3;
        this.meter.setVisibility(i <= 2 ? 0 : 8);
        this.badge.setVisibility((!z || this.tab == 3 || GameSettings.matchPreset(this.values) >= 0) ? 8 : 0);
        String str = SUBTITLES[this.tab];
        if (z && this.host.gameRunning()) {
            str = "Игра открыта в фоне — применится после её перезапуска";
        }
        this.subtitle.setText(str);
        this.subtitle.setTextColor((z && this.host.gameRunning()) ? -26006 : 0xFF9C99A1);
    }

    private View buildTab(int i) {
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(0, 0, 0, px(14.0f));
        if (i == 0) {
            linearLayout.addView(presetRow());
        }
        if (i > 3) {
            if (i == 4) {
                buildControls(linearLayout);
                return linearLayout;
            }
            buildOther(linearLayout);
            return linearLayout;
        }
        ArrayList arrayList = new ArrayList();
        for (String str : LAYOUT[i]) {
            if (str.equals("#res")) {
                arrayList.add(resTile());
            } else if (str.equals("#fps")) {
                arrayList.add(fpsTile());
            } else {
                arrayList.add(optTile(GameSettings.opt(str)));
            }
        }
        grid(linearLayout, arrayList);
        return linearLayout;
    }

    private ScrollView scroll(View view) {
        ScrollView scrollView = new ScrollView(this.ctx);
        scrollView.setVerticalScrollBarEnabled(false);
        scrollView.setVerticalFadingEdgeEnabled(true);
        scrollView.setFadingEdgeLength(px(18.0f));
        scrollView.setOverScrollMode(2);
        scrollView.addView(view);
        return scrollView;
    }

    private void grid(LinearLayout linearLayout, List<View> list) {
        for (int i = 0; i < list.size(); i += 2) {
            LinearLayout linearLayout2 = new LinearLayout(this.ctx);
            linearLayout2.setOrientation(0);
            linearLayout2.addView(list.get(i), new LinearLayout.LayoutParams(0, -1, 1.0f));
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, -1, 1.0f);
            layoutParams.leftMargin = px(8.0f);
            int i2 = i + 1;
            if (i2 < list.size()) {
                linearLayout2.addView(list.get(i2), layoutParams);
            } else {
                linearLayout2.addView(new View(this.ctx), layoutParams);
            }
            LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, -2);
            layoutParams2.topMargin = linearLayout.getChildCount() == 0 ? 0 : px(8.0f);
            linearLayout.addView(linearLayout2, layoutParams2);
        }
    }

    private View presetRow() {
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(0);
        for (int idx = 0; idx < GameSettings.PRESET_NAMES.length; idx++) {
            final int i = idx;
            HashMap hashMap = new HashMap(defaults());
            hashMap.putAll(GameSettings.preset(i));
            SettingsWidgets.PresetCard presetCard = new SettingsWidgets.PresetCard(this.ctx, GameSettings.PRESET_NAMES[i], GameSettings.PRESET_NOTES[i], GameSettings.gpuLoad(hashMap, 0.75f, 60));
            presetCard.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.SettingsPage$$ExternalSyntheticLambda19
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    SettingsPage.this.m898lambda$presetRow$2$rustalkeranomalySettingsPage(i, view);
                }
            });
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, -2, 1.0f);
            if (i > 0) {
                layoutParams.leftMargin = px(6.0f);
            }
            linearLayout.addView(presetCard, layoutParams);
            this.cards.add(presetCard);
        }
        return linearLayout;
    }

    /* renamed from: lambda$presetRow$2$ru-stalker-anomaly-SettingsPage, reason: not valid java name */
    /* synthetic */ void m898lambda$presetRow$2$rustalkeranomalySettingsPage(int i, View view) {
        applyPreset(i);
    }

    private Map<String, String> defaults() {
        HashMap hashMap = new HashMap();
        for (GameSettings.Opt opt : GameSettings.ALL) {
            hashMap.put(opt.key, opt.def);
        }
        return hashMap;
    }

    private void applyPreset(int i) {
        if (this.host.busy()) {
            return;
        }
        Map<String, String> preset = GameSettings.preset(i);
        this.values.putAll(preset);
        save(preset);
        int i2 = GameSettings.PRESET_RES[i];
        int renderHeight = this.host.renderHeight();
        if (i2 > 0 && ((renderHeight == 0 || renderHeight > i2) && i2 < this.host.screenSize()[1])) {
            this.prefs.edit().putInt("render_height", i2).apply();
            SettingsWidgets.SliderView sliderView = this.resSlider;
            if (sliderView != null && this.resHeights.length > 1) {
                sliderView.setValue(resIndex(i2) / (this.resHeights.length - 1));
                updateRes();
            }
        }
        Iterator<Bound> it = this.bound.iterator();
        while (it.hasNext()) {
            bindValue(it.next(), true);
        }
        updateDerived(true);
        updateHeader();
    }

    private View optTile(final GameSettings.Opt opt) {
        final Bound bound = new Bound();
        bound.o = opt;
        LinearLayout tile = tile();
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        bound.dot = new View(this.ctx);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setShape(1);
        gradientDrawable.setColor(0xFFECB35E);
        bound.dot.setBackground(gradientDrawable);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(px(6.0f), px(6.0f));
        layoutParams.rightMargin = px(6.0f);
        linearLayout.addView(bound.dot, layoutParams);
        TextView text = text(opt.label, 14.5f, 0xFFE5E1ED, true);
        text.setMaxLines(1);
        text.setEllipsize(TextUtils.TruncateAt.END);
        linearLayout.addView(text, new LinearLayout.LayoutParams(0, -2, 1.0f));
        bound.cost = new SettingsWidgets.CostView(this.ctx);
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-2, -2);
        layoutParams2.leftMargin = px(6.0f);
        layoutParams2.rightMargin = px(8.0f);
        linearLayout.addView(bound.cost, layoutParams2);
        if (opt.kind == GameSettings.Kind.TOGGLE) {
            bound.sw = new SettingsWidgets.SwitchView(this.ctx);
            bound.sw.setListener(new SettingsWidgets.OnToggle() { // from class: ru.stalker.anomaly.SettingsPage$$ExternalSyntheticLambda12
                @Override // ru.stalker.anomaly.SettingsWidgets.OnToggle
                public final void toggled(boolean z) {
                    SettingsPage.this.m892lambda$optTile$3$rustalkeranomalySettingsPage(opt, z);
                }
            });
            linearLayout.addView(bound.sw);
            tile.setClickable(true);
            tile.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.SettingsPage$$ExternalSyntheticLambda13
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    bound.sw.performClick();
                }
            });
        } else if (opt.kind == GameSettings.Kind.SLIDER) {
            bound.value = text("", 14.0f, 0xFFECB35E, true);
            linearLayout.addView(bound.value);
        }
        tile.addView(linearLayout);
        TextView text2 = text(opt.hint, 11.5f, 0xFF9C99A1, false);
        text2.setMaxLines(2);
        text2.setEllipsize(TextUtils.TruncateAt.END);
        tile.addView(text2, mlp(2));
        if (opt.kind == GameSettings.Kind.CHOICE) {
            bound.seg = new SettingsWidgets.SegView(this.ctx);
            bound.seg.setNames(opt.names);
            bound.seg.setListener(new SettingsWidgets.OnPick() { // from class: ru.stalker.anomaly.SettingsPage$$ExternalSyntheticLambda14
                @Override // ru.stalker.anomaly.SettingsWidgets.OnPick
                public final void picked(int i) {
                    SettingsPage.this.m893lambda$optTile$5$rustalkeranomalySettingsPage(opt, bound, i);
                }
            });
            tile.addView(bound.seg, mlp(7));
        } else if (opt.kind == GameSettings.Kind.SLIDER) {
            bound.sl = new SettingsWidgets.SliderView(this.ctx);
            bound.sl.setListener(new SettingsWidgets.OnSlide() { // from class: ru.stalker.anomaly.SettingsPage$$ExternalSyntheticLambda15
                @Override // ru.stalker.anomaly.SettingsWidgets.OnSlide
                public final void changed(float f, boolean z) {
                    SettingsPage.this.m894lambda$optTile$6$rustalkeranomalySettingsPage(opt, bound, f, z);
                }
            });
            tile.addView(bound.sl, mlp(3));
        }
        this.bound.add(bound);
        return tile;
    }

    /* renamed from: lambda$optTile$3$ru-stalker-anomaly-SettingsPage, reason: not valid java name */
    /* synthetic */ void m892lambda$optTile$3$rustalkeranomalySettingsPage(GameSettings.Opt opt, boolean z) {
        change(opt.key, opt.values[z ? 1 : 0]);
    }

    /* renamed from: lambda$optTile$5$ru-stalker-anomaly-SettingsPage, reason: not valid java name */
    /* synthetic */ void m893lambda$optTile$5$rustalkeranomalySettingsPage(GameSettings.Opt opt, Bound bound, int i) {
        if ("texture_lod".equals(opt.key) && overCap(opt.values[i])) {
            confirmOverCap(bound, opt.values[i]);
        } else {
            change(opt.key, opt.values[i]);
        }
    }

    /* renamed from: lambda$optTile$6$ru-stalker-anomaly-SettingsPage, reason: not valid java name */
    /* synthetic */ void m894lambda$optTile$6$rustalkeranomalySettingsPage(GameSettings.Opt opt, Bound bound, float f, boolean z) {
        String fromLevel = opt.fromLevel(f);
        bound.value.setText(opt.display(fromLevel));
        if (z) {
            change(opt.key, fromLevel);
        }
    }

    private void bindValue(Bound bound, boolean z) {
        String str = this.values.get(bound.o.key);
        if (bound.sw != null) {
            bound.sw.setOn(((bound.o.level(str) > 0.5f ? 1 : (bound.o.level(str) == 0.5f ? 0 : -1)) > 0) != bound.o.cheapWhenOn, z);
        }
        if (bound.seg != null) {
            bound.seg.setSelected(bound.o.index(str), z);
        }
        if (bound.sl != null) {
            bound.sl.setValue(bound.o.level(str));
        }
        if (bound.value != null) {
            bound.value.setText(bound.o.display(str));
        }
    }

    private boolean overCap(String str) {
        return Integer.parseInt(str.trim()) < this.texFloor && !this.ctx.getSharedPreferences("launcher_anomaly", 4).getBoolean("tex_over_cap", false);
    }

    private void confirmOverCap(final Bound bound, final String str) {
        String str2;
        boolean english = Lang.english();
        AlertDialog.Builder title = new AlertDialog.Builder(this.ctx, android.R.style.Theme.DeviceDefault.Dialog.Alert).setTitle(english ? "Texture quality above the limit" : "Качество текстур выше предела");
        if (english) {
            str2 = "Anomaly textures are very large. With this much memory the system may close the game in the middle of a session (no error, back to the home screen). If that happens, lower the quality again.";
        } else {
            str2 = "Текстуры Anomaly очень крупные. При такой памяти телефона система может закрыть игру посреди сессии (без ошибки, просто выход на рабочий стол). Если это случится — верните качество ниже.";
        }
        title.setMessage(str2).setNegativeButton(english ? "Cancel" : "Отмена", new DialogInterface.OnClickListener() { // from class: ru.stalker.anomaly.SettingsPage$$ExternalSyntheticLambda16
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                SettingsPage.this.m886lambda$confirmOverCap$7$rustalkeranomalySettingsPage(bound, dialogInterface, i);
            }
        }).setOnCancelListener(new DialogInterface.OnCancelListener() { // from class: ru.stalker.anomaly.SettingsPage$$ExternalSyntheticLambda17
            @Override // android.content.DialogInterface.OnCancelListener
            public final void onCancel(DialogInterface dialogInterface) {
                SettingsPage.this.m887lambda$confirmOverCap$8$rustalkeranomalySettingsPage(bound, dialogInterface);
            }
        }).setPositiveButton(english ? "Enable anyway" : "Всё равно включить", new DialogInterface.OnClickListener() { // from class: ru.stalker.anomaly.SettingsPage$$ExternalSyntheticLambda18
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                SettingsPage.this.m888lambda$confirmOverCap$9$rustalkeranomalySettingsPage(bound, str, dialogInterface, i);
            }
        }).show();
    }

    /* renamed from: lambda$confirmOverCap$7$ru-stalker-anomaly-SettingsPage, reason: not valid java name */
    /* synthetic */ void m886lambda$confirmOverCap$7$rustalkeranomalySettingsPage(Bound bound, DialogInterface dialogInterface, int i) {
        bindValue(bound, true);
    }

    /* renamed from: lambda$confirmOverCap$8$ru-stalker-anomaly-SettingsPage, reason: not valid java name */
    /* synthetic */ void m887lambda$confirmOverCap$8$rustalkeranomalySettingsPage(Bound bound, DialogInterface dialogInterface) {
        bindValue(bound, true);
    }

    /* renamed from: lambda$confirmOverCap$9$ru-stalker-anomaly-SettingsPage, reason: not valid java name */
    /* synthetic */ void m888lambda$confirmOverCap$9$rustalkeranomalySettingsPage(Bound bound, String str, DialogInterface dialogInterface, int i) {
        this.ctx.getSharedPreferences("launcher_anomaly", 4).edit().putBoolean("tex_over_cap", true).apply();
        change(bound.o.key, str);
        bindValue(bound, true);
    }

    private void change(String str, String str2) {
        this.values.put(str, str2);
        HashMap hashMap = new HashMap();
        hashMap.put(str, str2);
        save(hashMap);
        updateDerived(true);
        updateHeader();
    }

    private void save(Map<String, String> map) {
        final Map unmodifiableMap = Collections.unmodifiableMap(new HashMap(map));
        final File gameDir = this.host.gameDir();
        this.io.execute(new Runnable() { // from class: ru.stalker.anomaly.SettingsPage$$ExternalSyntheticLambda5
            @Override // java.lang.Runnable
            public final void run() {
                SettingsPage.this.m900lambda$save$10$rustalkeranomalySettingsPage(gameDir, unmodifiableMap);
            }
        });
    }

    /* renamed from: lambda$save$10$ru-stalker-anomaly-SettingsPage, reason: not valid java name */
    /* synthetic */ void m900lambda$save$10$rustalkeranomalySettingsPage(File file, Map map) {
        GameSettings.set(this.ctx, file, map);
    }

    private void updateDerived(boolean z) {
        int matchPreset = GameSettings.matchPreset(this.values);
        int i = 0;
        while (true) {
            boolean z2 = true;
            if (i >= this.cards.size()) {
                break;
            }
            SettingsWidgets.PresetCard presetCard = this.cards.get(i);
            if (i != matchPreset) {
                z2 = false;
            }
            presetCard.setSel(z2, z);
            i++;
        }
        int nearestPreset = matchPreset >= 0 ? matchPreset : GameSettings.nearestPreset(this.values);
        for (Bound bound : this.bound) {
            String str = this.values.get(bound.o.key);
            bound.dot.setVisibility(matchPreset < 0 && GameSettings.differsFromPreset(nearestPreset, bound.o.key, str) ? 0 : 8);
            bound.cost.set(bound.o.cost, bound.o.level(str));
        }
        float gpuLoad = GameSettings.gpuLoad(this.values, pixelsFactor(), fpsCap());
        this.meter.set(gpuLoad, GameSettings.loadName(gpuLoad), z);
    }

    private float pixelsFactor() {
        Host host = this.host;
        int[] renderSize = host.renderSize(host.renderHeight());
        return (renderSize[0] * renderSize[1]) / 1658880.0f;
    }

    private int fpsCap() {
        int i = GameFiles.FPS_LIMITS[Math.max(0, Math.min(GameFiles.FPS_LIMITS.length - 1, this.prefs.getInt("fps_idx", 4)))];
        if (i == -1) {
            return 75;
        }
        return i;
    }

    private View resTile() {
        int[] screenSize = this.host.screenSize();
        ArrayList arrayList = new ArrayList();
        for (int i : this.host.resSteps()) {
            if (i < screenSize[1]) {
                arrayList.add(Integer.valueOf(i));
            }
        }
        arrayList.add(0);
        this.resHeights = new int[arrayList.size()];
        int i2 = 0;
        while (true) {
            int[] iArr = this.resHeights;
            if (i2 >= iArr.length) {
                LinearLayout tile = tile();
                LinearLayout linearLayout = new LinearLayout(this.ctx);
                linearLayout.setOrientation(0);
                linearLayout.setGravity(16);
                linearLayout.addView(text("Разрешение кадра", 14.5f, 0xFFE5E1ED, true), new LinearLayout.LayoutParams(0, -2, 1.0f));
                SettingsWidgets.CostView costView = new SettingsWidgets.CostView(this.ctx);
                costView.set(3, 1.0f);
                LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
                layoutParams.rightMargin = px(8.0f);
                linearLayout.addView(costView, layoutParams);
                TextView text = text("", 14.0f, 0xFFECB35E, true);
                this.resValue = text;
                linearLayout.addView(text);
                tile.addView(linearLayout);
                TextView text2 = text("", 11.5f, 0xFF9C99A1, false);
                this.resNote = text2;
                text2.setMaxLines(2);
                tile.addView(this.resNote, mlp(2));
                SettingsWidgets.SliderView sliderView = new SettingsWidgets.SliderView(this.ctx);
                this.resSlider = sliderView;
                sliderView.setSteps(this.resHeights.length);
                this.resSlider.setListener(new SettingsWidgets.OnSlide() { // from class: ru.stalker.anomaly.SettingsPage$$ExternalSyntheticLambda1
                    @Override // ru.stalker.anomaly.SettingsWidgets.OnSlide
                    public final void changed(float f, boolean z) {
                        SettingsPage.this.m899lambda$resTile$11$rustalkeranomalySettingsPage(f, z);
                    }
                });
                tile.addView(this.resSlider, mlp(3));
                return tile;
            }
            iArr[i2] = ((Integer) arrayList.get(i2)).intValue();
            i2++;
        }
    }

    /* renamed from: lambda$resTile$11$ru-stalker-anomaly-SettingsPage, reason: not valid java name */
    /* synthetic */ void m899lambda$resTile$11$rustalkeranomalySettingsPage(float f, boolean z) {
        int round = Math.round(f * (this.resHeights.length - 1));
        showRes(this.resHeights[round]);
        if (z) {
            this.prefs.edit().putInt("render_height", this.resHeights[round]).apply();
            updateDerived(true);
        }
    }

    private int resIndex(int i) {
        int[] screenSize = this.host.screenSize();
        if (i == 0 || i >= screenSize[1]) {
            return this.resHeights.length - 1;
        }
        int i2 = 0;
        int i3 = 0;
        while (true) {
            int[] iArr = this.resHeights;
            if (i2 >= iArr.length - 1) {
                return i3;
            }
            if (Math.abs(iArr[i2] - i) < Math.abs(this.resHeights[i3] - i)) {
                i3 = i2;
            }
            i2++;
        }
    }

    private void updateRes() {
        SettingsWidgets.SliderView sliderView = this.resSlider;
        if (sliderView != null) {
            int[] iArr = this.resHeights;
            if (iArr.length == 0) {
                return;
            }
            showRes(iArr[Math.round(sliderView.value() * (this.resHeights.length - 1))]);
        }
    }

    private void showRes(int i) {
        String str;
        int[] renderSize = this.host.renderSize(i);
        this.resValue.setText(renderSize[0] + "×" + renderSize[1]);
        TextView textView = this.resNote;
        if (i == 0) {
            str = "Родное разрешение экрана — самая чёткая и самая тяжёлая картинка";
        } else if (i <= 540) {
            str = i + "p — заметно быстрее, но картинка мягче";
        } else {
            str = i + "p — меньше пикселей, больше кадров в секунду";
        }
        textView.setText(str);
    }

    private int maxScreenHz() {
        try {
            Display defaultDisplay = ((WindowManager) this.ctx.getSystemService("window")).getDefaultDisplay();
            float refreshRate = defaultDisplay.getRefreshRate();
            for (Display.Mode mode : defaultDisplay.getSupportedModes()) {
                refreshRate = Math.max(refreshRate, mode.getRefreshRate());
            }
            return Math.round(refreshRate);
        } catch (Throwable unused) {
            return 0;
        }
    }

    private View fpsTile() {
        String str;
        LinearLayout tile = tile();
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        linearLayout.addView(text("Частота кадров", 14.5f, 0xFFE5E1ED, true), new LinearLayout.LayoutParams(0, -2, 1.0f));
        SettingsWidgets.CostView costView = new SettingsWidgets.CostView(this.ctx);
        costView.set(2, 1.0f);
        linearLayout.addView(costView);
        tile.addView(linearLayout);
        int maxScreenHz = maxScreenHz();
        if (maxScreenHz > 60) {
            str = " (экран до " + maxScreenHz + " Гц — «Авто» может выбрать и меньше)";
        } else {
            str = "";
        }
        TextView text = text("«Авто» — ровные кадры: игра берёт ту частоту экрана, которую телефон держит без рывков" + str + ". «Экран» — всегда полная частота экрана. Меньше кадров — меньше нагрев", 11.5f, 0xFF9C99A1, false);
        text.setMaxLines(3);
        tile.addView(text, mlp(2));
        SettingsWidgets.SegView segView = new SettingsWidgets.SegView(this.ctx);
        this.fpsSeg = segView;
        segView.setNames(GameFiles.FPS_NAMES);
        this.fpsSeg.setListener(new SettingsWidgets.OnPick() { // from class: ru.stalker.anomaly.SettingsPage$$ExternalSyntheticLambda4
            @Override // ru.stalker.anomaly.SettingsWidgets.OnPick
            public final void picked(int i) {
                SettingsPage.this.m889lambda$fpsTile$12$rustalkeranomalySettingsPage(i);
            }
        });
        tile.addView(this.fpsSeg, mlp(7));
        return tile;
    }

    /* renamed from: lambda$fpsTile$12$ru-stalker-anomaly-SettingsPage, reason: not valid java name */
    /* synthetic */ void m889lambda$fpsTile$12$rustalkeranomalySettingsPage(int i) {
        this.prefs.edit().putInt("fps_idx", i).apply();
        updateDerived(true);
    }

    private void buildControls(LinearLayout linearLayout) {
        ArrayList arrayList = new ArrayList();
        final Host host = this.host;
        Objects.requireNonNull(host);
        arrayList.add(actionTile("Схема и раскладка", "Пять схем с примеркой, раскладка кнопок, все настройки управления", new Runnable() { // from class: ru.stalker.anomaly.SettingsPage$$ExternalSyntheticLambda21
            @Override // java.lang.Runnable
            public final void run() {
                SettingsPage.this.host.openControls();
            }
        }));
        final Host host2 = this.host;
        Objects.requireNonNull(host2);
        arrayList.add(actionTile("Геймпад", "Назначить кнопки геймпада", new Runnable() { // from class: ru.stalker.anomaly.SettingsPage$$ExternalSyntheticLambda26
            @Override // java.lang.Runnable
            public final void run() {
                SettingsPage.this.host.openGamepad();
            }
        }));
        arrayList.add(prefSlider("Чувствительность обзора", "Скорость поворота камеры пальцем", "look_sens", 10, 300, 100));
        arrayList.add(prefSlider("Плавность обзора", "Сглаживает поворот пальцем и гироскопом; 0% — мгновенно", "look_smooth", 0, 100, 50));
        arrayList.add(prefSlider("Размер кнопок", "Сенсорные кнопки на экране игры", "btn_scale", 60, 160, 100));
        arrayList.add(prefSlider("Непрозрачность кнопок", "Насколько кнопки закрывают картинку", "btn_alpha", 15, 100, 55));
        arrayList.add(schemeTile());
        final Host host3 = this.host;
        Objects.requireNonNull(host3);
        arrayList.add(actionTile("Кнопки на экране", "Какие кнопки видны в игре и «Действие» всегда на экране", new Runnable() { // from class: ru.stalker.anomaly.SettingsPage$$ExternalSyntheticLambda27
            @Override // java.lang.Runnable
            public final void run() {
                SettingsPage.this.host.openButtons();
            }
        }));
        SettingsWidgets.SwitchView switchView = new SettingsWidgets.SwitchView(this.ctx);
        switchView.setOn(this.prefs.getBoolean("joy_static", false), false);
        switchView.setListener(new SettingsWidgets.OnToggle() { // from class: ru.stalker.anomaly.SettingsPage$$ExternalSyntheticLambda28
            @Override // ru.stalker.anomaly.SettingsWidgets.OnToggle
            public final void toggled(boolean z) {
                SettingsPage.this.m868lambda$buildControls$13$rustalkeranomalySettingsPage(z);
            }
        });
        arrayList.add(switchTile("Джойстик на месте", "Не ездит за пальцем: управлять — с самого джойстика. Его место — в «Раскладке кнопок»", switchView));
        SettingsWidgets.SwitchView switchView2 = new SettingsWidgets.SwitchView(this.ctx);
        switchView2.setOn(this.prefs.getBoolean("third_person", false), false);
        switchView2.setListener(new SettingsWidgets.OnToggle() { // from class: ru.stalker.anomaly.SettingsPage$$ExternalSyntheticLambda29
            @Override // ru.stalker.anomaly.SettingsWidgets.OnToggle
            public final void toggled(boolean z) {
                SettingsPage.this.m869lambda$buildControls$14$rustalkeranomalySettingsPage(z);
            }
        });
        arrayList.add(switchTile("Вид от третьего лица", "Герой виден со спины, через плечо; в прицеле — от первого лица. В игре переключает кнопка «ВИД»", switchView2));
        SettingsWidgets.SwitchView switchView3 = new SettingsWidgets.SwitchView(this.ctx);
        switchView3.setOn(this.prefs.getBoolean("hold_refire", true), false);
        switchView3.setListener(new SettingsWidgets.OnToggle() { // from class: ru.stalker.anomaly.SettingsPage$$ExternalSyntheticLambda30
            @Override // ru.stalker.anomaly.SettingsWidgets.OnToggle
            public final void toggled(boolean z) {
                SettingsPage.this.m870lambda$buildControls$15$rustalkeranomalySettingsPage(z);
            }
        });
        arrayList.add(switchTile("Стрельба удержанием", "Пистолет, дробовик и одиночный режим стреляют, пока держите «ОГОНЬ»", switchView3));
        SettingsWidgets.SwitchView switchView4 = new SettingsWidgets.SwitchView(this.ctx);
        switchView4.setOn(this.prefs.getBoolean("lean_toggle", false), false);
        switchView4.setListener(new SettingsWidgets.OnToggle() { // from class: ru.stalker.anomaly.SettingsPage$$ExternalSyntheticLambda31
            @Override // ru.stalker.anomaly.SettingsWidgets.OnToggle
            public final void toggled(boolean z) {
                SettingsPage.this.m871lambda$buildControls$16$rustalkeranomalySettingsPage(z);
            }
        });
        arrayList.add(switchTile("Наклоны без удержания", "Коснулись «Q» или «E» — герой выглядывает, коснулись ещё раз — выпрямился", switchView4));
        SettingsWidgets.SwitchView switchView5 = new SettingsWidgets.SwitchView(this.ctx);
        switchView5.setOn(this.prefs.getBoolean("aim_hold", false), false);
        switchView5.setListener(new SettingsWidgets.OnToggle() { // from class: ru.stalker.anomaly.SettingsPage$$ExternalSyntheticLambda32
            @Override // ru.stalker.anomaly.SettingsWidgets.OnToggle
            public final void toggled(boolean z) {
                SettingsPage.this.m872lambda$buildControls$17$rustalkeranomalySettingsPage(z);
            }
        });
        arrayList.add(switchTile("Прицел удержанием", "Держите «ПРИЦЕЛ» — смотрите в прицел, отпустили — вышли, как с правой кнопкой мыши", switchView5));
        SettingsWidgets.SwitchView switchView6 = new SettingsWidgets.SwitchView(this.ctx);
        switchView6.setOn(this.prefs.getBoolean("squad_hud", true), false);
        switchView6.setListener(new SettingsWidgets.OnToggle() { // from class: ru.stalker.anomaly.SettingsPage$$ExternalSyntheticLambda33
            @Override // ru.stalker.anomaly.SettingsWidgets.OnToggle
            public final void toggled(boolean z) {
                SettingsPage.this.m873lambda$buildControls$18$rustalkeranomalySettingsPage(z);
            }
        });
        arrayList.add(switchTile("Окно отряда", "Здоровье нанятых наёмников поверх игры. Касание шапки «ОТРЯД» сворачивает, удержание — перетащить", switchView6));
        SettingsWidgets.SwitchView switchView7 = new SettingsWidgets.SwitchView(this.ctx);
        switchView7.setOn(LiveSync.on(this.ctx), false);
        switchView7.setListener(new SettingsWidgets.OnToggle() { // from class: ru.stalker.anomaly.SettingsPage$$ExternalSyntheticLambda34
            @Override // ru.stalker.anomaly.SettingsWidgets.OnToggle
            public final void toggled(boolean z) {
                SettingsPage.this.m874lambda$buildControls$19$rustalkeranomalySettingsPage(z);
            }
        });
        arrayList.add(switchTile("Живые сталкеры", "Двойники игроков и охотники за головой. Рейдеры приходят сразу, остальные чужие двойники — после первого платного рейда (раздел «Живые сталкеры»). Выключено — их нет ни в одной игре", switchView7));
        SettingsWidgets.SwitchView switchView8 = new SettingsWidgets.SwitchView(this.ctx);
        switchView8.setOn(SocialApi.plaquesOn(this.ctx), false);
        switchView8.setListener(new SettingsWidgets.OnToggle() { // from class: ru.stalker.anomaly.SettingsPage$$ExternalSyntheticLambda22
            @Override // ru.stalker.anomaly.SettingsWidgets.OnToggle
            public final void toggled(boolean z) {
                SettingsPage.this.m875lambda$buildControls$20$rustalkeranomalySettingsPage(z);
            }
        });
        arrayList.add(switchTile("Плашки легенд в игре", "Чужие охоты легенд, анонсы и таблички «Здесь пал…» поверх игры. Выключено — их нет; если легенда идёт за вами, это видно всегда", switchView8));
        SettingsWidgets.SwitchView switchView9 = new SettingsWidgets.SwitchView(this.ctx);
        switchView9.setOn(SocialApi.quiet(this.ctx), false);
        switchView9.setListener(new SettingsWidgets.OnToggle() { // from class: ru.stalker.anomaly.SettingsPage$$ExternalSyntheticLambda23
            @Override // ru.stalker.anomaly.SettingsWidgets.OnToggle
            public final void toggled(boolean z) {
                SettingsPage.this.m876lambda$buildControls$21$rustalkeranomalySettingsPage(z);
            }
        });
        arrayList.add(switchTile("Тихая игра", "Без плашек легенд, павших и «Живых» поверх игры. Об угрозе вам скажет всё равно", switchView9));
        arrayList.add(prefSlider("Размер плашек", "Плашки легенд и «Живых» и окно отряда поверх игры", "plaque_scale", 80, 130, 100));
        SettingsWidgets.SwitchView switchView10 = new SettingsWidgets.SwitchView(this.ctx);
        switchView10.setOn(this.prefs.getBoolean("touch_windows_on", false), false);
        switchView10.setListener(new SettingsWidgets.OnToggle() { // from class: ru.stalker.anomaly.SettingsPage$$ExternalSyntheticLambda24
            @Override // ru.stalker.anomaly.SettingsWidgets.OnToggle
            public final void toggled(boolean z) {
                SettingsPage.this.m877lambda$buildControls$22$rustalkeranomalySettingsPage(z);
            }
        });
        arrayList.add(switchTile("Окна игры под телефон", "Рюкзак, торговля и разговор под палец. Выключено — окна как в оригинале", switchView10));
        final Host host4 = this.host;
        Objects.requireNonNull(host4);
        arrayList.add(actionTile("Гироскоп и помощь в наведении", "Наводиться поворотом телефона", new Runnable() { // from class: ru.stalker.anomaly.SettingsPage$$ExternalSyntheticLambda25
            @Override // java.lang.Runnable
            public final void run() {
                SettingsPage.this.host.openAim();
            }
        }));
        grid(linearLayout, arrayList);
        linearLayout.addView(text("В игре раскладка — удержание «МЕНЮ». В меню игры: касание — щелчок, удержание — правый щелчок, два пальца — прокрутка. Снимок экрана без кнопок — в игре: круг раскладки в меню паузы → «Тонкая настройка» → «Снимок без кнопок».", 12.0f, 0xFF9C99A1, false), mlp(10));
    }

    /* renamed from: lambda$buildControls$13$ru-stalker-anomaly-SettingsPage, reason: not valid java name */
    /* synthetic */ void m868lambda$buildControls$13$rustalkeranomalySettingsPage(boolean z) {
        this.prefs.edit().putBoolean("joy_static", z).apply();
    }

    /* renamed from: lambda$buildControls$14$ru-stalker-anomaly-SettingsPage, reason: not valid java name */
    /* synthetic */ void m869lambda$buildControls$14$rustalkeranomalySettingsPage(boolean z) {
        this.prefs.edit().putBoolean("third_person", z).apply();
    }

    /* renamed from: lambda$buildControls$15$ru-stalker-anomaly-SettingsPage, reason: not valid java name */
    /* synthetic */ void m870lambda$buildControls$15$rustalkeranomalySettingsPage(boolean z) {
        this.prefs.edit().putBoolean("hold_refire", z).apply();
    }

    /* renamed from: lambda$buildControls$16$ru-stalker-anomaly-SettingsPage, reason: not valid java name */
    /* synthetic */ void m871lambda$buildControls$16$rustalkeranomalySettingsPage(boolean z) {
        this.prefs.edit().putBoolean("lean_toggle", z).apply();
    }

    /* renamed from: lambda$buildControls$17$ru-stalker-anomaly-SettingsPage, reason: not valid java name */
    /* synthetic */ void m872lambda$buildControls$17$rustalkeranomalySettingsPage(boolean z) {
        this.prefs.edit().putBoolean("aim_hold", z).apply();
    }

    /* renamed from: lambda$buildControls$18$ru-stalker-anomaly-SettingsPage, reason: not valid java name */
    /* synthetic */ void m873lambda$buildControls$18$rustalkeranomalySettingsPage(boolean z) {
        this.prefs.edit().putBoolean("squad_hud", z).apply();
    }

    /* renamed from: lambda$buildControls$19$ru-stalker-anomaly-SettingsPage, reason: not valid java name */
    /* synthetic */ void m874lambda$buildControls$19$rustalkeranomalySettingsPage(boolean z) {
        LiveSync.setGlobal(this.ctx, z);
    }

    /* renamed from: lambda$buildControls$20$ru-stalker-anomaly-SettingsPage, reason: not valid java name */
    /* synthetic */ void m875lambda$buildControls$20$rustalkeranomalySettingsPage(boolean z) {
        SocialApi.setPlaques(this.ctx, z);
    }

    /* renamed from: lambda$buildControls$21$ru-stalker-anomaly-SettingsPage, reason: not valid java name */
    /* synthetic */ void m876lambda$buildControls$21$rustalkeranomalySettingsPage(boolean z) {
        SocialApi.setQuiet(this.ctx, z);
    }

    /* renamed from: lambda$buildControls$22$ru-stalker-anomaly-SettingsPage, reason: not valid java name */
    /* synthetic */ void m877lambda$buildControls$22$rustalkeranomalySettingsPage(boolean z) {
        this.prefs.edit().putBoolean("touch_windows_on", z).apply();
    }

    private View prefSlider(String str, String str2, final String str3, final int i, final int i2, int i3) {
        LinearLayout tile = tile();
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        linearLayout.addView(text(str, 14.5f, 0xFFE5E1ED, true), new LinearLayout.LayoutParams(0, -2, 1.0f));
        final TextView text = text("", 14.0f, 0xFFECB35E, true);
        linearLayout.addView(text);
        tile.addView(linearLayout);
        tile.addView(text(str2, 11.5f, 0xFF9C99A1, false), mlp(2));
        SettingsWidgets.SliderView sliderView = new SettingsWidgets.SliderView(this.ctx);
        int max = Math.max(i, Math.min(i2, this.prefs.getInt(str3, i3)));
        sliderView.setValue((max - i) / (i2 - i));
        text.setText(max + "%");
        sliderView.setListener(new SettingsWidgets.OnSlide() { // from class: ru.stalker.anomaly.SettingsPage$$ExternalSyntheticLambda7
            @Override // ru.stalker.anomaly.SettingsWidgets.OnSlide
            public final void changed(float f, boolean z) {
                SettingsPage.this.m897lambda$prefSlider$23$rustalkeranomalySettingsPage(i, i2, text, str3, f, z);
            }
        });
        tile.addView(sliderView, mlp(3));
        return tile;
    }

    /* renamed from: lambda$prefSlider$23$ru-stalker-anomaly-SettingsPage, reason: not valid java name */
    /* synthetic */ void m897lambda$prefSlider$23$rustalkeranomalySettingsPage(int i, int i2, TextView textView, String str, float f, boolean z) {
        int round = Math.round(i + (f * (i2 - i)));
        textView.setText(round + "%");
        if (z) {
            this.prefs.edit().putInt(str, round).apply();
        }
    }

    private View schemeTile() {
        int scheme = TouchControls.scheme(this.ctx);
        return actionTile("Схема управления: " + TouchControls.SCHEME_NAMES[scheme], TouchControls.SCHEME_NOTES[scheme], new Runnable() { // from class: ru.stalker.anomaly.SettingsPage$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                SettingsPage.this.m901lambda$schemeTile$24$rustalkeranomalySettingsPage();
            }
        });
    }

    /* renamed from: lambda$schemeTile$24$ru-stalker-anomaly-SettingsPage, reason: not valid java name */
    /* synthetic */ void m901lambda$schemeTile$24$rustalkeranomalySettingsPage() {
        if (this.host.busy()) {
            return;
        }
        this.host.openControls();
    }

    private View actionTile(String str, String str2, final Runnable runnable) {
        LinearLayout tile = tile();
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(1);
        linearLayout2.addView(text(str, 14.5f, 0xFFE5E1ED, true));
        linearLayout2.addView(text(str2, 11.5f, 0xFF9C99A1, false), mlp(2));
        linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(0, -2, 1.0f));
        linearLayout.addView(text("›", 26.0f, 0xFFECB35E, true));
        tile.addView(linearLayout);
        tile.setGravity(16);
        tile.setClickable(true);
        tile.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.SettingsPage$$ExternalSyntheticLambda9
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SettingsPage.this.m866lambda$actionTile$25$rustalkeranomalySettingsPage(runnable, view);
            }
        });
        return tile;
    }

    /* renamed from: lambda$actionTile$25$ru-stalker-anomaly-SettingsPage, reason: not valid java name */
    /* synthetic */ void m866lambda$actionTile$25$rustalkeranomalySettingsPage(Runnable runnable, View view) {
        if (this.host.busy()) {
            return;
        }
        runnable.run();
    }

    private void buildOther(LinearLayout linearLayout) {
        LinearLayout tile = tile();
        tile.addView(text("Папка игры", 14.5f, 0xFFE5E1ED, true));
        this.dirText.setMaxLines(2);
        this.dirText.setEllipsize(TextUtils.TruncateAt.START);
        if (this.dirText.getParent() instanceof ViewGroup) {
            ((ViewGroup) this.dirText.getParent()).removeView(this.dirText);
        }
        tile.addView(this.dirText, mlp(3));
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(0);
        TextView slat = this.host.slat("Другая папка", false, 38.0f);
        slat.setTextSize(14.0f);
        slat.setPadding(px(8.0f), px(4.0f), px(8.0f), px(6.0f));
        slat.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.SettingsPage$$ExternalSyntheticLambda35
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SettingsPage.this.m878lambda$buildOther$26$rustalkeranomalySettingsPage(view);
            }
        });
        linearLayout2.addView(slat, new LinearLayout.LayoutParams(0, -2, 1.0f));
        TextView slat2 = this.host.slat("Скачать игру", false, 38.0f);
        slat2.setTextSize(14.0f);
        slat2.setPadding(px(8.0f), px(4.0f), px(8.0f), px(6.0f));
        slat2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.SettingsPage$$ExternalSyntheticLambda40
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SettingsPage.this.m879lambda$buildOther$27$rustalkeranomalySettingsPage(view);
            }
        });
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, -2, 1.0f);
        layoutParams.leftMargin = px(8.0f);
        linearLayout2.addView(slat2, layoutParams);
        tile.addView(linearLayout2, mlp(8));
        linearLayout.addView(tile);
        linearLayout.addView(p2pTile(), mlp(8));
        ArrayList arrayList = new ArrayList();
        final Host host = this.host;
        Objects.requireNonNull(host);
        arrayList.add(actionTile("Проверить файлы игры", "Сверка размеров и контрольных сумм архивов «Аномалии» 1.5.3", new Runnable() { // from class: ru.stalker.anomaly.SettingsPage$$ExternalSyntheticLambda41
            @Override // java.lang.Runnable
            public final void run() {
                SettingsPage.this.host.verifyArchives();
            }
        }));
        final Host host2 = this.host;
        Objects.requireNonNull(host2);
        arrayList.add(actionTile("Добавить музыку в КПК", "Ogg Vorbis для первого плейлиста. Запись добавляется как ручной файл игры.", new Runnable() { // from class: ru.stalker.anomaly.SettingsPage$$ExternalSyntheticLambda42
            @Override // java.lang.Runnable
            public final void run() {
                SettingsPage.this.host.importMusic();
            }
        }));
        arrayList.add(langTile());
        final Host host3 = this.host;
        Objects.requireNonNull(host3);
        arrayList.add(actionTile("Журнал запуска", "Последние строки журнала игры — для поиска ошибок и обращений в поддержку", new Runnable() { // from class: ru.stalker.anomaly.SettingsPage$$ExternalSyntheticLambda43
            @Override // java.lang.Runnable
            public final void run() {
                SettingsPage.this.host.showLog();
            }
        }));
        arrayList.add(actionTile("Частые вопросы", "Кнопки и клавиши, раскладка на все игры, снимок без кнопок, тихая игра, облако, отряд и сетевая игра", new Runnable() { // from class: ru.stalker.anomaly.SettingsPage$$ExternalSyntheticLambda44
            @Override // java.lang.Runnable
            public final void run() {
                SettingsPage.this.showFaq();
            }
        }));
        arrayList.add(actionTile("Сбросить все настройки", "Графика, управление, раскладки и переключатели — как после установки. Папка игры, сохранения, моды и покупки не трогаются", new Runnable() { // from class: ru.stalker.anomaly.SettingsPage$$ExternalSyntheticLambda45
            @Override // java.lang.Runnable
            public final void run() {
                SettingsPage.this.askResetAll();
            }
        }));
        SettingsWidgets.SwitchView switchView = new SettingsWidgets.SwitchView(this.ctx);
        this.introSw = switchView;
        switchView.setListener(new SettingsWidgets.OnToggle() { // from class: ru.stalker.anomaly.SettingsPage$$ExternalSyntheticLambda46
            @Override // ru.stalker.anomaly.SettingsWidgets.OnToggle
            public final void toggled(boolean z) {
                SettingsPage.this.m880lambda$buildOther$28$rustalkeranomalySettingsPage(z);
            }
        });
        arrayList.add(switchTile("Пропускать заставки", "Сразу в меню, без роликов при запуске", this.introSw));
        SettingsWidgets.SwitchView switchView2 = new SettingsWidgets.SwitchView(this.ctx);
        switchView2.setOn(this.prefs.getBoolean("vibro", false), false);
        switchView2.setListener(new SettingsWidgets.OnToggle() { // from class: ru.stalker.anomaly.SettingsPage$$ExternalSyntheticLambda47
            @Override // ru.stalker.anomaly.SettingsWidgets.OnToggle
            public final void toggled(boolean z) {
                SettingsPage.this.m881lambda$buildOther$29$rustalkeranomalySettingsPage(z);
            }
        });
        arrayList.add(switchTile("Вибрация", "Отдача при выстреле, ударах по герою и нажатии кнопок", switchView2));
        SettingsWidgets.SwitchView switchView3 = new SettingsWidgets.SwitchView(this.ctx);
        switchView3.setOn(this.prefs.getBoolean("pause_shop", true), false);
        switchView3.setListener(new SettingsWidgets.OnToggle() { // from class: ru.stalker.anomaly.SettingsPage$$ExternalSyntheticLambda48
            @Override // ru.stalker.anomaly.SettingsWidgets.OnToggle
            public final void toggled(boolean z) {
                SettingsPage.this.m882lambda$buildOther$30$rustalkeranomalySettingsPage(z);
            }
        });
        arrayList.add(switchTile("Магазин в меню паузы", "Кнопка «Магазин» поверх меню игры. Покупки доставляются и без неё", switchView3));
        SettingsWidgets.SwitchView switchView4 = new SettingsWidgets.SwitchView(this.ctx);
        this.audioSw = switchView4;
        switchView4.setListener(new SettingsWidgets.OnToggle() { // from class: ru.stalker.anomaly.SettingsPage$$ExternalSyntheticLambda36
            @Override // ru.stalker.anomaly.SettingsWidgets.OnToggle
            public final void toggled(boolean z) {
                SettingsPage.this.m883lambda$buildOther$31$rustalkeranomalySettingsPage(z);
            }
        });
        arrayList.add(switchTile("Запасной вывод звука", "Если звука нет, хрипит или пропадает — включите и перезапустите игру", this.audioSw));
        SettingsWidgets.SwitchView switchView5 = new SettingsWidgets.SwitchView(this.ctx);
        switchView5.setOn(this.prefs.getBoolean("keep_gfx", false), false);
        switchView5.setListener(new SettingsWidgets.OnToggle() { // from class: ru.stalker.anomaly.SettingsPage$$ExternalSyntheticLambda37
            @Override // ru.stalker.anomaly.SettingsWidgets.OnToggle
            public final void toggled(boolean z) {
                SettingsPage.this.m884lambda$buildOther$32$rustalkeranomalySettingsPage(z);
            }
        });
        arrayList.add(switchTile("Не упрощать графику самой", "При нехватке кадров игра не выключает тени солнца и лучи. Картинка как в настройках, но кадров может стать меньше", switchView5));
        SettingsWidgets.SwitchView switchView6 = new SettingsWidgets.SwitchView(this.ctx);
        this.glSw = switchView6;
        switchView6.setListener(new SettingsWidgets.OnToggle() { // from class: ru.stalker.anomaly.SettingsPage$$ExternalSyntheticLambda38
            @Override // ru.stalker.anomaly.SettingsWidgets.OnToggle
            public final void toggled(boolean z) {
                SettingsPage.this.m885lambda$buildOther$33$rustalkeranomalySettingsPage(z);
            }
        });
        arrayList.add(switchTile("Проверка графики", "Для поиска ошибок картинки по просьбе поддержки. Игра медленнее", this.glSw));
        SettingsWidgets.SwitchView switchView7 = new SettingsWidgets.SwitchView(this.ctx);
        this.reportsSw = switchView7;
        switchView7.setListener(new SettingsWidgets.OnToggle() { // from class: ru.stalker.anomaly.SettingsPage$$ExternalSyntheticLambda39
            @Override // ru.stalker.anomaly.SettingsWidgets.OnToggle
            public final void toggled(boolean z) {
                App.common().edit().putInt("reports", r2 ? 1 : 0).apply();
            }
        });
        arrayList.add(switchTile("Отчёты об ошибках", "После вылета — текст ошибки и модель телефона, без личных данных", this.reportsSw));
        LinearLayout linearLayout3 = new LinearLayout(this.ctx);
        linearLayout3.setOrientation(1);
        grid(linearLayout3, arrayList);
        linearLayout.addView(linearLayout3, mlp(8));
        linearLayout.addView(text("версия " + this.host.version(), 11.0f, 0xFF86848A, false), mlp(10));
    }

    /* renamed from: lambda$buildOther$26$ru-stalker-anomaly-SettingsPage, reason: not valid java name */
    /* synthetic */ void m878lambda$buildOther$26$rustalkeranomalySettingsPage(View view) {
        this.host.askDir();
    }

    /* renamed from: lambda$buildOther$27$ru-stalker-anomaly-SettingsPage, reason: not valid java name */
    /* synthetic */ void m879lambda$buildOther$27$rustalkeranomalySettingsPage(View view) {
        this.host.openDownload();
    }

    /* renamed from: lambda$buildOther$28$ru-stalker-anomaly-SettingsPage, reason: not valid java name */
    /* synthetic */ void m880lambda$buildOther$28$rustalkeranomalySettingsPage(boolean z) {
        this.prefs.edit().putBoolean("nointro", z).apply();
    }

    /* renamed from: lambda$buildOther$29$ru-stalker-anomaly-SettingsPage, reason: not valid java name */
    /* synthetic */ void m881lambda$buildOther$29$rustalkeranomalySettingsPage(boolean z) {
        this.prefs.edit().putBoolean("vibro", z).apply();
    }

    /* renamed from: lambda$buildOther$30$ru-stalker-anomaly-SettingsPage, reason: not valid java name */
    /* synthetic */ void m882lambda$buildOther$30$rustalkeranomalySettingsPage(boolean z) {
        this.prefs.edit().putBoolean("pause_shop", z).apply();
    }

    /* renamed from: lambda$buildOther$31$ru-stalker-anomaly-SettingsPage, reason: not valid java name */
    /* synthetic */ void m883lambda$buildOther$31$rustalkeranomalySettingsPage(boolean z) {
        this.prefs.edit().putBoolean("audio_safe", z).apply();
    }

    /* renamed from: lambda$buildOther$32$ru-stalker-anomaly-SettingsPage, reason: not valid java name */
    /* synthetic */ void m884lambda$buildOther$32$rustalkeranomalySettingsPage(boolean z) {
        this.prefs.edit().putBoolean("keep_gfx", z).apply();
    }

    /* renamed from: lambda$buildOther$33$ru-stalker-anomaly-SettingsPage, reason: not valid java name */
    /* synthetic */ void m885lambda$buildOther$33$rustalkeranomalySettingsPage(boolean z) {
        this.prefs.edit().putBoolean("gl_strict", z).apply();
    }

    private View langTile() {
        LinearLayout tile = tile();
        tile.addView(text("Язык игры", 14.5f, 0xFFE5E1ED, true));
        TextView text = text("Лаунчер и игра — на русском или на английском", 11.5f, 0xFF9C99A1, false);
        text.setMaxLines(2);
        tile.addView(text, mlp(2));
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(0);
        final String str = "eng".equals(this.prefs.getString("game_lang", "rus")) ? "eng" : "rus";
        String[][] strArr = {new String[]{"rus", "Русский"}, new String[]{"eng", "English"}};
        for (int i = 0; i < 2; i++) {
            String[] strArr2 = strArr[i];
            final String str2 = strArr2[0];
            TextView slat = this.host.slat(strArr2[1], str2.equals(str), 36.0f);
            slat.setTextSize(14.0f);
            slat.setPadding(px(8.0f), px(4.0f), px(8.0f), px(6.0f));
            slat.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.SettingsPage$$ExternalSyntheticLambda20
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    SettingsPage.this.m890lambda$langTile$35$rustalkeranomalySettingsPage(str2, str, view);
                }
            });
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, -2, 1.0f);
            if (i > 0) {
                layoutParams.leftMargin = px(8.0f);
            }
            linearLayout.addView(slat, layoutParams);
        }
        tile.addView(linearLayout, mlp(8));
        return tile;
    }

    /* renamed from: lambda$langTile$35$ru-stalker-anomaly-SettingsPage, reason: not valid java name */
    /* synthetic */ void m890lambda$langTile$35$rustalkeranomalySettingsPage(String str, String str2, View view) {
        if (str.equals(str2) || this.host.busy()) {
            return;
        }
        this.host.setLanguage(str);
    }

    private View switchTile(String str, String str2, final SettingsWidgets.SwitchView switchView) {
        LinearLayout tile = tile();
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(1);
        linearLayout2.addView(text(str, 14.5f, 0xFFE5E1ED, true));
        TextView text = text(str2, 11.5f, 0xFF9C99A1, false);
        text.setMaxLines(2);
        linearLayout2.addView(text, mlp(2));
        linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(0, -2, 1.0f));
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        layoutParams.leftMargin = px(8.0f);
        linearLayout.addView(switchView, layoutParams);
        tile.addView(linearLayout);
        tile.setClickable(true);
        tile.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.SettingsPage$$ExternalSyntheticLambda8
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                switchView.performClick();
            }
        });
        return tile;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showFaq() {
        ScrollView scrollView = new ScrollView(this.ctx);
        TextView textView = new TextView(this.ctx);
        textView.setText("КНОПКИ НА ЭКРАНЕ\nВ игре — удержание «МЕНЮ» или круг с геймпадом в меню паузы. В лаунчере — «Настройки» → «Управление» → «Схема и раскладка». Размер и прозрачность — там же, «Тонкая настройка».\n\nСВОИ КНОПКИ «КЛАВИША 1–8»\nСвоей кнопке «Клавиша 1–8» клавиша выбирается в раскладке: выделите кнопку — «КЛАВИША» на панели.\n\nОДНА РАСКЛАДКА НА ВСЕ ИГРЫ\n«Управление» → «Тонкая настройка» → «Раскладку — в файл». В другой игре (или после переустановки) — «Раскладку — из файла».\n\nСНИМОК ЭКРАНА БЕЗ КНОПОК\nВ игре: меню паузы → круг с геймпадом → «Тонкая настройка» → «Снимок без кнопок». Режим скрывает кнопки, шкалы и прицел. Касание экрана возвращает интерфейс.\n\nМЕШАЮТ ПЛАШКИ ПОВЕРХ ИГРЫ\n«Настройки» → «Управление» → «Тихая игра» — без плашек легенд и «Живых сталкеров». Там же «Размер плашек».\n\nПЕРЕНОС СОХРАНЕНИЙ\nСкопируйте папку openxray/appdata из папки игры. Если у сборки модов свои сохранения, скопируйте и моды из db/mobile_mods. Облачных сохранений у «Аномалии» пока нет.\n\nКПК, КАРТА И ЗАДАНИЯ\nПоложите КПК в его слот и удерживайте кнопку рюкзака. В настройках игры «Видео» → «Интерфейс» можно выбрать КПК в руке и мини-карту. На геймпаде КПК открывает левый бампер, рюкзак — правый. Кнопки можно поменять в настройках геймпада.\n\nБЫСТРОЕ ПЕРЕМЕЩЕНИЕ\nЕсли оно разрешено в настройках игры, откройте карту и удерживайте зелёную метку открытого места. В бою, во время выброса или с перегрузом перемещение может быть недоступно.\n\nПРИЦЕЛ И КАДРЫ\nЕсли игра замедляется при прицеливании, откройте «Настройки» → «Эффекты» и выключите «Картинка внутри 3D-прицела». Второй прицел, если он есть у ствола, выбирается в меню оружия.\n\nСВОЯ МУЗЫКА В КПК\nЗакройте игру, откройте «Настройки» → «Прочее» → «Добавить музыку в КПК» и выберите Ogg Vorbis (.ogg). Запустите игру, откройте КПК → «Радио» и выберите первый плейлист. Файлы в папке игры будут считаться ручными изменениями.\n\nСВОЯ ГРУППИРОВКА\nЕё можно основать с модом Factions of the Zone. Найдите его в каталоге «Моды» → «Скачать», а после установки откройте настройки мода.\n\nПЕРВЫЕ ШАГИ В ЗОНЕ\nДля первого прохождения выберите лёгкую сложность и сюжетный режим. Возьмите простое поручение на стартовой базе, положите аптечку и бинт в быстрые слоты. Кровотечение снимайте бинтом. Сохраняйтесь перед вылазкой.\n\nМОДЫ ДЛЯ ИЗМЕНЁННОГО ДВИЖКА\nУ порта есть часть функций Modded Exes. Файл движка с компьютера установить нельзя. Дополнительные слоты и другие возможности могут отсутствовать, даже если мод ставится из архива. Совместимость каждого мода можно посмотреть в его карточке.\n\nПЕРВЫЙ ЗАПУСК ДОЛГИЙ\nДо пары минут на чёрном экране или заставке — это нормально, не закрывайте игру.\n\nВМЕСТЕ С ДРУЗЬЯМИ\nВ «Аномалии» игра одиночная. Сетевые бои и отряды есть в «Тени», «Зове» и «Небе» в едином лаунчере.\n\n«ЖИВЫЕ СТАЛКЕРЫ»\nДвойники других игроков приходят, когда вы сами 5 раз отправите своего двойника в рейд.\n\nРЕЙТИНГ И МОДЫ\nВ «Досье» коснитесь пометки «С МОДАМИ» или «ВНЕ РЕЙТИНГА» — там правила. «Заработано» учитывает чистый заработок за игровой сеанс с ограничением. Перекладывание своих денег из кошелька и обратно очков не приносит.\n\n60 КАДРОВ НА ЭКРАНЕ 120 ГЦ\n«Авто» ставит ту частоту, которую телефон держит ровно, без рывков. Если игра не успевает 120 кадров, будет 60. Нужно больше — «Настройки» → «Графика» → «Частота кадров» → «Экран», но кадры станут неровными, а телефон — горячее.\n\nОБНОВЛЕНИЯ\nЛаунчер сам предлагает обновиться. Запасная загрузка — в официальном Телеграм-канале t.me/stalker_mobile_official. За помощь с установкой и ссылки на файлы платить не нужно. Если нужна помощь, откройте чат поддержки на сайте stalker-mobile.ru. В обращение можно прикрепить снимок экрана.");
        textView.setTextSize(13.5f);
        textView.setTextColor(0xFFDEDAE6);
        textView.setLineSpacing(0.0f, 1.12f);
        textView.setPadding(px(20.0f), px(12.0f), px(20.0f), px(8.0f));
        scrollView.addView(textView);
        new AlertDialog.Builder(this.ctx, android.R.style.Theme.DeviceDefault.Dialog.Alert).setTitle("Частые вопросы").setView(scrollView).setPositiveButton("Понятно", (DialogInterface.OnClickListener) null).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void askResetAll() {
        new AlertDialog.Builder(this.ctx, android.R.style.Theme.DeviceDefault.Dialog.Alert).setTitle("Сбросить все настройки?").setMessage("Графика, управление, раскладки кнопок всех схем и переключатели лаунчера этой игры станут как после установки. Папка игры, сохранения, моды, профиль и покупки не трогаются. Сохранить раскладку заранее можно в «Управлении» → «Тонкая настройка» → «Раскладку — в файл».").setPositiveButton("Сбросить", new DialogInterface.OnClickListener() { // from class: ru.stalker.anomaly.SettingsPage$$ExternalSyntheticLambda11
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                SettingsPage.this.m867lambda$askResetAll$37$rustalkeranomalySettingsPage(dialogInterface, i);
            }
        }).setNegativeButton("Отмена", (DialogInterface.OnClickListener) null).show();
    }

    /* renamed from: lambda$askResetAll$37$ru-stalker-anomaly-SettingsPage, reason: not valid java name */
    /* synthetic */ void m867lambda$askResetAll$37$rustalkeranomalySettingsPage(DialogInterface dialogInterface, int i) {
        resetAll();
    }

    private void resetAll() {
        if (this.host.busy()) {
            return;
        }
        SharedPreferences.Editor edit = this.prefs.edit();
        for (String str : RESET_ALL_KEYS) {
            edit.remove(str);
        }
        for (String str2 : ControlsPanel.RESET_KEYS) {
            edit.remove(str2);
        }
        edit.commit();
        for (int i = 0; i < TouchControls.SCHEME_NAMES.length; i++) {
            TouchControls.layoutFile(this.ctx, i, false).delete();
            File baseFile = TouchControls.layoutFile(this.ctx, i, true).getBaseFile();
            if (baseFile.getName().endsWith("_gs.txt")) {
                baseFile.delete();
            }
        }
        Map<String, String> defaults = defaults();
        this.values.putAll(defaults);
        save(defaults);
        SettingsWidgets.SliderView sliderView = this.resSlider;
        if (sliderView != null && this.resHeights.length > 1) {
            sliderView.setValue(resIndex(this.host.renderHeight()) / (this.resHeights.length - 1));
            updateRes();
        }
        SettingsWidgets.SegView segView = this.fpsSeg;
        if (segView != null) {
            segView.setSelected(this.prefs.getInt("fps_idx", 4), false);
        }
        Iterator<Bound> it = this.bound.iterator();
        while (it.hasNext()) {
            bindValue(it.next(), true);
        }
        updateDerived(true);
        for (int i2 = 4; i2 <= 5; i2++) {
            View view = this.bodies[i2];
            ScrollView scroll = scroll(buildTab(i2));
            scroll.setVisibility(view.getVisibility());
            int indexOfChild = this.bodyFrame.indexOfChild(view);
            this.bodyFrame.removeView(view);
            this.bodyFrame.addView(scroll, indexOfChild, new FrameLayout.LayoutParams(-1, -1));
            this.bodies[i2] = scroll;
        }
        SettingsWidgets.SwitchView switchView = this.introSw;
        if (switchView != null) {
            switchView.setOn(this.prefs.getBoolean("nointro", true), false);
        }
        SettingsWidgets.SwitchView switchView2 = this.audioSw;
        if (switchView2 != null) {
            switchView2.setOn(this.prefs.getBoolean("audio_safe", false), false);
        }
        SettingsWidgets.SwitchView switchView3 = this.glSw;
        if (switchView3 != null) {
            switchView3.setOn(this.prefs.getBoolean("gl_strict", false), false);
        }
        SettingsWidgets.SwitchView switchView4 = this.reportsSw;
        if (switchView4 != null) {
            switchView4.setOn(CrashReporter.allowed(this.prefs), false);
        }
        updateHeader();
        Toast.makeText(this.ctx, "Настройки сброшены к начальным", 1).show();
    }

    private View p2pTile() {
        LinearLayout tile = tile();
        TextView text = text("ОБМЕН ФАЙЛАМИ МЕЖДУ ИГРОКАМИ", 12.0f, 0xFFD99B3D, true);
        text.setLetterSpacing(0.12f);
        tile.addView(text);
        TextView text2 = text("Игры и моды (Anomaly, «Народная солянка», «Ганслингер», «Фотограф») качаются сразу от других игроков и с нашего сервера — быстрее и без очередей. Соединения зашифрованы, каждый кусок сверяется с контрольной суммой. Пока идёт игра, раздачи нет. Раздаётся только то, что у вас уже скачано и установлено, — лишней памяти раздача не занимает. «Тень», «Зов» и «Небо» через обмен не идут: их файлы — ваша копия игры.", 11.5f, 0xFF9C99A1, false);
        text2.setLineSpacing(0.0f, 1.1f);
        tile.addView(text2, mlp(4));
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        ArrayList arrayList = new ArrayList();
        arrayList.add(p2pSwitch("Качать от игроков", "Включено — части файлов берутся у игроков, остальное с нашего сервера", "Выключено — игры и моды качаются только с нашего сервера", P2p.K_DOWN));
        arrayList.add(p2pSwitch("Раздавать скачанное", "Пока открыт лаунчер — помогите другим скачать быстрее", "Выключено — вы ничего не отдаёте другим игрокам", P2p.K_SEED));
        arrayList.add(p2pSwitch("Раздавать на зарядке", "В фоне, пока телефон заряжается, без значка в шторке", "Выключено — в фоне ничего не раздаётся", P2p.K_BG));
        arrayList.add(p2pSwitch("Раздавать по мобильной сети", "Включено — раздача и по мобильной сети, тратится трафик тарифа", "Выключено — раздача только по Wi-Fi, трафик тарифа не тратится", P2p.K_MOBILE));
        grid(linearLayout, arrayList);
        tile.addView(linearLayout, mlp(6));
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        linearLayout2.addView(text("Отдавать не быстрее, МБ/с", 13.0f, 0xFFE5E1ED, true), new LinearLayout.LayoutParams(-2, -2));
        final SettingsWidgets.SegView segView = new SettingsWidgets.SegView(this.ctx);
        segView.setNames(P2p.UP_NAMES);
        segView.setSelected(P2p.upIndex(this.ctx), false);
        segView.setListener(new SettingsWidgets.OnPick() { // from class: ru.stalker.anomaly.SettingsPage$$ExternalSyntheticLambda6
            @Override // ru.stalker.anomaly.SettingsWidgets.OnPick
            public final void picked(int i) {
                SettingsPage.this.m896lambda$p2pTile$38$rustalkeranomalySettingsPage(segView, i);
            }
        });
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, -2, 1.0f);
        layoutParams.leftMargin = px(10.0f);
        linearLayout2.addView(segView, layoutParams);
        tile.addView(linearLayout2, mlp(8));
        TextView text3 = text("", 12.5f, 0xFFE5E1ED, false);
        this.p2pStatus = text3;
        tile.addView(text3, mlp(8));
        TextView text4 = text("", 11.5f, 0xFFD99B3D, false);
        this.p2pTotal = text4;
        tile.addView(text4, mlp(3));
        tile.addOnAttachStateChangeListener(new View.OnAttachStateChangeListener() { // from class: ru.stalker.anomaly.SettingsPage.2
            @Override // android.view.View.OnAttachStateChangeListener
            public void onViewAttachedToWindow(View view) {
                SettingsPage.this.p2pUi.removeCallbacks(SettingsPage.this.p2pTick);
                SettingsPage.this.p2pUi.post(SettingsPage.this.p2pTick);
            }

            @Override // android.view.View.OnAttachStateChangeListener
            public void onViewDetachedFromWindow(View view) {
                SettingsPage.this.p2pUi.removeCallbacks(SettingsPage.this.p2pTick);
            }
        });
        return tile;
    }

    /* renamed from: lambda$p2pTile$38$ru-stalker-anomaly-SettingsPage, reason: not valid java name */
    /* synthetic */ void m896lambda$p2pTile$38$rustalkeranomalySettingsPage(SettingsWidgets.SegView segView, int i) {
        segView.setSelected(i, true);
        P2p.setUpIndex(this.ctx, i);
    }

    private View p2pSwitch(String str, final String str2, final String str3, final String str4) {
        SettingsWidgets.SwitchView switchView = new SettingsWidgets.SwitchView(this.ctx);
        boolean on = P2p.on(this.ctx, str4);
        switchView.setOn(on, false);
        View switchTile = switchTile(str, on ? str2 : str3, switchView);
        TextView textView = null;
        try {
            View childAt = ((ViewGroup) ((ViewGroup) ((ViewGroup) switchTile).getChildAt(0)).getChildAt(0)).getChildAt(1);
            if (childAt instanceof TextView) {
                textView = (TextView) childAt;
            }
        } catch (RuntimeException unused) {
        }
        final TextView textView2 = textView;
        switchView.setListener(new SettingsWidgets.OnToggle() { // from class: ru.stalker.anomaly.SettingsPage$$ExternalSyntheticLambda10
            @Override // ru.stalker.anomaly.SettingsWidgets.OnToggle
            public final void toggled(boolean z) {
                SettingsPage.this.m895lambda$p2pSwitch$39$rustalkeranomalySettingsPage(str4, textView2, str2, str3, z);
            }
        });
        return switchTile;
    }

    /* renamed from: lambda$p2pSwitch$39$ru-stalker-anomaly-SettingsPage, reason: not valid java name */
    /* synthetic */ void m895lambda$p2pSwitch$39$rustalkeranomalySettingsPage(String str, TextView textView, String str2, String str3, boolean z) {
        P2p.set(this.ctx, str, z);
        if (textView != null) {
            if (!z) {
                str2 = str3;
            }
            textView.setText(str2);
        }
        this.p2pUi.removeCallbacks(this.p2pTick);
        this.p2pUi.postDelayed(this.p2pTick, 300L);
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

    private LinearLayout.LayoutParams mlp(int i) {
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.topMargin = px(i);
        return layoutParams;
    }

    private int px(float f) {
        return Math.round(SettingsWidgets.dp(this.ctx, f));
    }
}
