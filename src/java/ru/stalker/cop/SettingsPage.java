package ru.stalker.cop;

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
import ru.stalker.cop.GameSettings;
import ru.stalker.cop.SettingsPage;
import ru.stalker.cop.SettingsWidgets;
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
    private SettingsWidgets.SwitchView cocSw;
    private final Context ctx;
    final TextView dirText;
    private SettingsWidgets.SegView fpsSeg;
    private SettingsWidgets.SwitchView glSw;
    private SettingsWidgets.SwitchView gsSw;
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
    private final TextView title;
    private Map<String, String> values;
    private static final String[] TABS = {"Графика", "Свет и тени", "Эффекты", "Изображение", "Управление", "Прочее"};
    private static final int[] ICONS = {0, 1, 2, 3, 4, 5};
    private static final String[] SUBTITLES = {"Набор целиком или каждая настройка отдельно", "Самое тяжёлое — солнце, его тени и затенение", "Каждый эффект — ещё один проход по кадру", "Почти без нагрузки на телефон", "Сенсорные кнопки, обзор, гироскоп и геймпад", "Папка игры и заставки"};
    private static final String[][] LAYOUT = {new String[]{"#res", "#fps", "rs_vis_distance", "r__geometry_lod", "r__detail_density", "r__detail_radius", "texture_lod", "r__tf_aniso"}, new String[]{"renderer", "r2_sun", "r2_sun_details", "r2_sun_quality", "rs_sun_shadows_auto", "r2_smap_size", "r2_ssao", "r2_sun_shafts", "r2_volumetric_lights", "ai_use_torch_dynamic_lights", "r2_slight_fade"}, new String[]{"r3_water_refl", "r2_ls_squality", "r2_dof_enable", "r2_steep_parallax", "r2_soft_particles", "r2_soft_water", "r2_ls_bloom_fast", "r__rain_drops"}, new String[]{"rs_c_brightness", "rs_c_contrast", "rs_c_gamma", "ui_text_scale", "hud_crosshair_style", "fov", "rs_fps", "mouse_invert"}};
    private static final String[] RESET_ALL_KEYS = {"render_height", "fps_idx", "nointro", "vibro", "pause_shop", "audio_safe", "keep_gfx", "gl_strict", "look_sens", "btn_scale", "btn_alpha", "joy_static", "third_person", "hold_refire", "lean_toggle", "aim_hold", "squad_hud", "help_call", "help_call_x", "help_call_y", "legend_plaques", "quiet_play", "plaque_scale", "touch_windows_on", "ctrl_scheme", "ctl_snap", "pad_hide", "pad_hide_joy", "pad_force", "ctrl_panel_tab"};

    interface Host {
        void askDir();

        void back();

        boolean busy();

        File gameDir();

        boolean gameRunning();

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

        void showLog();

        TextView slat(String str, boolean z, float f);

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
        this.p2pTick = new Runnable() { // from class: ru.stalker.cop.SettingsPage.1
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
        this.dirText = text("", 13.0f, -1514280, false);
        LinearLayout linearLayout = new LinearLayout(context);
        linearLayout.setOrientation(0);
        View view = new View(context);
        view.setBackground(new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT, new int[]{723720, -1073018104, -267711736}));
        linearLayout.addView(view, new LinearLayout.LayoutParams(px(34.0f), -1));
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
        TextView text = text("НАСТРОЙКИ", 16.0f, -1252408, true);
        text.setLetterSpacing(0.16f);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        layoutParams.leftMargin = px(8.0f);
        linearLayout4.addView(text, layoutParams);
        linearLayout3.addView(linearLayout4, new LinearLayout.LayoutParams(-1, px(40.0f)));
        View view2 = new View(context);
        view2.setBackground(new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT, new int[]{14694704, -1428145872, 14694704}));
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, px(1.0f));
        layoutParams2.setMargins(px(12.0f), px(4.0f), px(12.0f), px(6.0f));
        linearLayout3.addView(view2, layoutParams2);
        LinearLayout linearLayout5 = new LinearLayout(context);
        linearLayout5.setOrientation(1);
        final int i = 0;
        while (true) {
            String[] strArr2 = TABS;
            if (i >= strArr2.length) {
                break;
            }
            SettingsWidgets.TabView tabView = new SettingsWidgets.TabView(context, ICONS[i], strArr2[i]);
            tabView.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.SettingsPage$$ExternalSyntheticLambda3
                @Override // android.view.View.OnClickListener
                public final void onClick(View view3) {
                    SettingsPage.this.m2803lambda$new$0$rustalkercopSettingsPage(i, view3);
                }
            });
            linearLayout5.addView(tabView, new LinearLayout.LayoutParams(-1, -2));
            this.tabs[i] = tabView;
            i++;
        }
        ScrollView scrollView = new ScrollView(context);
        scrollView.setVerticalScrollBarEnabled(false);
        scrollView.addView(linearLayout5);
        linearLayout3.addView(scrollView, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        TextView slat = host.slat("Назад", false, 40.0f);
        slat.setTextSize(15.0f);
        slat.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.SettingsPage$$ExternalSyntheticLambda4
            @Override // android.view.View.OnClickListener
            public final void onClick(View view3) {
                SettingsPage.Host.this.back();
            }
        });
        LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams3.setMargins(px(12.0f), px(6.0f), px(12.0f), 0);
        linearLayout3.addView(slat, layoutParams3);
        linearLayout2.addView(linearLayout3, new LinearLayout.LayoutParams(px(172.0f), -1));
        View view3 = new View(context);
        view3.setBackgroundColor(-14409190);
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
        TextView text2 = text("", 21.0f, -1252408, true);
        this.title = text2;
        text2.setLetterSpacing(0.12f);
        text2.setAllCaps(true);
        linearLayout9.addView(text2);
        TextView text3 = text("СВОИ НАСТРОЙКИ", 11.0f, -2082512, true);
        this.badge = text3;
        text3.setLetterSpacing(0.12f);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setCornerRadius(px(10.0f));
        gradientDrawable.setStroke(px(1.0f), -1428145872);
        gradientDrawable.setColor(585120048);
        text3.setBackground(gradientDrawable);
        text3.setPadding(px(9.0f), px(2.0f), px(9.0f), px(3.0f));
        LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(-2, -2);
        layoutParams4.leftMargin = px(10.0f);
        linearLayout9.addView(text3, layoutParams4);
        linearLayout8.addView(linearLayout9);
        TextView text4 = text("", 12.0f, -6646140, false);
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

    /* renamed from: lambda$new$0$ru-stalker-cop-SettingsPage, reason: not valid java name */
    /* synthetic */ void m2803lambda$new$0$rustalkercopSettingsPage(int i, View view) {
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
        SettingsWidgets.SwitchView switchView4 = this.gsSw;
        if (switchView4 != null) {
            switchView4.setOn(GameFiles.gunslingerChosen, false);
        }
        SettingsWidgets.SwitchView switchView5 = this.cocSw;
        if (switchView5 != null) {
            switchView5.setOn(CocFiles.chosen, false);
        }
        SettingsWidgets.SwitchView switchView6 = this.reportsSw;
        if (switchView6 != null) {
            switchView6.setOn(CrashReporter.allowed(this.prefs), false);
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
        this.subtitle.setTextColor((z && this.host.gameRunning()) ? -26006 : -6646140);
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
        for (final int i = 0; i < GameSettings.PRESET_NAMES.length; i++) {
            HashMap hashMap = new HashMap(defaults());
            hashMap.putAll(GameSettings.preset(i));
            SettingsWidgets.PresetCard presetCard = new SettingsWidgets.PresetCard(this.ctx, GameSettings.PRESET_NAMES[i], GameSettings.PRESET_NOTES[i], GameSettings.gpuLoad(hashMap, 0.75f, 60));
            presetCard.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.SettingsPage$$ExternalSyntheticLambda48
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    SettingsPage.this.m2810lambda$presetRow$2$rustalkercopSettingsPage(i, view);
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

    /* renamed from: lambda$presetRow$2$ru-stalker-cop-SettingsPage, reason: not valid java name */
    /* synthetic */ void m2810lambda$presetRow$2$rustalkercopSettingsPage(int i, View view) {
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
        gradientDrawable.setColor(-892840);
        bound.dot.setBackground(gradientDrawable);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(px(6.0f), px(6.0f));
        layoutParams.rightMargin = px(6.0f);
        linearLayout.addView(bound.dot, layoutParams);
        TextView text = text(opt.label, 14.5f, -1252408, true);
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
            bound.sw.setListener(new SettingsWidgets.OnToggle() { // from class: ru.stalker.cop.SettingsPage$$ExternalSyntheticLambda25
                @Override // ru.stalker.cop.SettingsWidgets.OnToggle
                public final void toggled(boolean z) {
                    SettingsPage.this.m2804lambda$optTile$3$rustalkercopSettingsPage(opt, z);
                }
            });
            linearLayout.addView(bound.sw);
            tile.setClickable(true);
            tile.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.SettingsPage$$ExternalSyntheticLambda26
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    SettingsPage.Bound.this.sw.performClick();
                }
            });
        } else if (opt.kind == GameSettings.Kind.SLIDER) {
            bound.value = text("", 14.0f, -892840, true);
            linearLayout.addView(bound.value);
        }
        tile.addView(linearLayout);
        TextView text2 = text(opt.hint, 11.5f, -6646140, false);
        text2.setMaxLines(2);
        text2.setEllipsize(TextUtils.TruncateAt.END);
        tile.addView(text2, mlp(2));
        if (opt.kind == GameSettings.Kind.CHOICE) {
            bound.seg = new SettingsWidgets.SegView(this.ctx);
            bound.seg.setNames(opt.names);
            bound.seg.setListener(new SettingsWidgets.OnPick() { // from class: ru.stalker.cop.SettingsPage$$ExternalSyntheticLambda27
                @Override // ru.stalker.cop.SettingsWidgets.OnPick
                public final void picked(int i) {
                    SettingsPage.this.m2805lambda$optTile$5$rustalkercopSettingsPage(opt, i);
                }
            });
            tile.addView(bound.seg, mlp(7));
        } else if (opt.kind == GameSettings.Kind.SLIDER) {
            bound.sl = new SettingsWidgets.SliderView(this.ctx);
            bound.sl.setListener(new SettingsWidgets.OnSlide() { // from class: ru.stalker.cop.SettingsPage$$ExternalSyntheticLambda28
                @Override // ru.stalker.cop.SettingsWidgets.OnSlide
                public final void changed(float f, boolean z) {
                    SettingsPage.this.m2806lambda$optTile$6$rustalkercopSettingsPage(opt, bound, f, z);
                }
            });
            tile.addView(bound.sl, mlp(3));
        }
        this.bound.add(bound);
        return tile;
    }

    /* renamed from: lambda$optTile$3$ru-stalker-cop-SettingsPage, reason: not valid java name */
    /* synthetic */ void m2804lambda$optTile$3$rustalkercopSettingsPage(GameSettings.Opt opt, boolean z) {
        change(opt.key, opt.values[z ? 1 : 0]);
    }

    /* renamed from: lambda$optTile$5$ru-stalker-cop-SettingsPage, reason: not valid java name */
    /* synthetic */ void m2805lambda$optTile$5$rustalkercopSettingsPage(GameSettings.Opt opt, int i) {
        change(opt.key, opt.values[i]);
    }

    /* renamed from: lambda$optTile$6$ru-stalker-cop-SettingsPage, reason: not valid java name */
    /* synthetic */ void m2806lambda$optTile$6$rustalkercopSettingsPage(GameSettings.Opt opt, Bound bound, float f, boolean z) {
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
        this.io.execute(new Runnable() { // from class: ru.stalker.cop.SettingsPage$$ExternalSyntheticLambda5
            @Override // java.lang.Runnable
            public final void run() {
                SettingsPage.this.m2812lambda$save$7$rustalkercopSettingsPage(gameDir, unmodifiableMap);
            }
        });
    }

    /* renamed from: lambda$save$7$ru-stalker-cop-SettingsPage, reason: not valid java name */
    /* synthetic */ void m2812lambda$save$7$rustalkercopSettingsPage(File file, Map map) {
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
                linearLayout.addView(text("Разрешение кадра", 14.5f, -1252408, true), new LinearLayout.LayoutParams(0, -2, 1.0f));
                SettingsWidgets.CostView costView = new SettingsWidgets.CostView(this.ctx);
                costView.set(3, 1.0f);
                LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
                layoutParams.rightMargin = px(8.0f);
                linearLayout.addView(costView, layoutParams);
                TextView text = text("", 14.0f, -892840, true);
                this.resValue = text;
                linearLayout.addView(text);
                tile.addView(linearLayout);
                TextView text2 = text("", 11.5f, -6646140, false);
                this.resNote = text2;
                text2.setMaxLines(2);
                tile.addView(this.resNote, mlp(2));
                SettingsWidgets.SliderView sliderView = new SettingsWidgets.SliderView(this.ctx);
                this.resSlider = sliderView;
                sliderView.setSteps(this.resHeights.length);
                this.resSlider.setListener(new SettingsWidgets.OnSlide() { // from class: ru.stalker.cop.SettingsPage$$ExternalSyntheticLambda1
                    @Override // ru.stalker.cop.SettingsWidgets.OnSlide
                    public final void changed(float f, boolean z) {
                        SettingsPage.this.m2811lambda$resTile$8$rustalkercopSettingsPage(f, z);
                    }
                });
                tile.addView(this.resSlider, mlp(3));
                return tile;
            }
            iArr[i2] = ((Integer) arrayList.get(i2)).intValue();
            i2++;
        }
    }

    /* renamed from: lambda$resTile$8$ru-stalker-cop-SettingsPage, reason: not valid java name */
    /* synthetic */ void m2811lambda$resTile$8$rustalkercopSettingsPage(float f, boolean z) {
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
        linearLayout.addView(text("Частота кадров", 14.5f, -1252408, true), new LinearLayout.LayoutParams(0, -2, 1.0f));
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
        TextView text = text("«Авто» — ровные кадры: игра берёт ту частоту экрана, которую телефон держит без рывков" + str + ". «Экран» — всегда полная частота экрана. Меньше кадров — меньше нагрев", 11.5f, -6646140, false);
        text.setMaxLines(3);
        tile.addView(text, mlp(2));
        SettingsWidgets.SegView segView = new SettingsWidgets.SegView(this.ctx);
        this.fpsSeg = segView;
        segView.setNames(GameFiles.FPS_NAMES);
        this.fpsSeg.setListener(new SettingsWidgets.OnPick() { // from class: ru.stalker.cop.SettingsPage$$ExternalSyntheticLambda23
            @Override // ru.stalker.cop.SettingsWidgets.OnPick
            public final void picked(int i) {
                SettingsPage.this.m2802lambda$fpsTile$9$rustalkercopSettingsPage(i);
            }
        });
        tile.addView(this.fpsSeg, mlp(7));
        return tile;
    }

    /* renamed from: lambda$fpsTile$9$ru-stalker-cop-SettingsPage, reason: not valid java name */
    /* synthetic */ void m2802lambda$fpsTile$9$rustalkercopSettingsPage(int i) {
        this.prefs.edit().putInt("fps_idx", i).apply();
        updateDerived(true);
    }

    private void buildControls(LinearLayout linearLayout) {
        List<View> arrayList = new ArrayList<>();
        final Host host = this.host;
        Objects.requireNonNull(host);
        arrayList.add(actionTile("Схема и раскладка", "Пять схем с примеркой, раскладка кнопок, все настройки управления", new Runnable() { // from class: ru.stalker.cop.SettingsPage$$ExternalSyntheticLambda29
            @Override // java.lang.Runnable
            public final void run() {
                SettingsPage.Host.this.openControls();
            }
        }));
        final Host host2 = this.host;
        Objects.requireNonNull(host2);
        arrayList.add(actionTile("Геймпад", "Назначить кнопки геймпада", new Runnable() { // from class: ru.stalker.cop.SettingsPage$$ExternalSyntheticLambda38
            @Override // java.lang.Runnable
            public final void run() {
                SettingsPage.Host.this.openGamepad();
            }
        }));
        SettingsWidgets.SwitchView switchView = new SettingsWidgets.SwitchView(this.ctx);
        switchView.setOn(this.prefs.getBoolean("menu_trackpad", false), false);
        switchView.setListener(new SettingsWidgets.OnToggle() { // from class: ru.stalker.cop.SettingsPage$$ExternalSyntheticLambda39
            @Override // ru.stalker.cop.SettingsWidgets.OnToggle
            public final void toggled(boolean z) {
                SettingsPage.this.m2778lambda$buildControls$10$rustalkercopSettingsPage(z);
            }
        });
        arrayList.add(switchTile("Тачпад в меню игры", "Справа внизу: ведите пальцем, чтобы двигать курсор, коснитесь для щелчка. Появится после перезапуска игры.", switchView));
        LinearLayout tile = tile();
        tile.addView(text("Лента сетевого боя", 14.5f, -1252408, true));
        tile.addView(text("Короткая — три строки и значки за свои попадания и серии. Счёт и захват точек видны в любом режиме.", 11.5f, -6646140, false), mlp(2));
        SettingsWidgets.SegView segView = new SettingsWidgets.SegView(this.ctx);
        segView.setNames(new String[]{"Короткая", "Полная", "Выкл."});
        segView.setSelected(this.prefs.getInt("battle_notices", 0), false);
        segView.setListener(new SettingsWidgets.OnPick() { // from class: ru.stalker.cop.SettingsPage$$ExternalSyntheticLambda40
            @Override // ru.stalker.cop.SettingsWidgets.OnPick
            public final void picked(int i) {
                SettingsPage.this.m2779lambda$buildControls$11$rustalkercopSettingsPage(i);
            }
        });
        tile.addView(segView, mlp(7));
        arrayList.add(tile);
        arrayList.add(prefSlider("Чувствительность обзора", "Скорость поворота камеры пальцем", "look_sens", 10, 300, 100));
        arrayList.add(prefSlider("Плавность обзора", "Сглаживает поворот пальцем и гироскопом; 0% — мгновенно", "look_smooth", 0, 100, 50));
        arrayList.add(prefSlider("Размер кнопок", "Сенсорные кнопки на экране игры", "btn_scale", 60, 160, 100));
        arrayList.add(prefSlider("Непрозрачность кнопок", "Насколько кнопки закрывают картинку", "btn_alpha", 15, 100, 55));
        arrayList.add(schemeTile());
        final Host host3 = this.host;
        Objects.requireNonNull(host3);
        arrayList.add(actionTile("Кнопки на экране", "Какие кнопки видны в игре и «Действие» всегда на экране", new Runnable() { // from class: ru.stalker.cop.SettingsPage$$ExternalSyntheticLambda41
            @Override // java.lang.Runnable
            public final void run() {
                SettingsPage.Host.this.openButtons();
            }
        }));
        SettingsWidgets.SwitchView switchView2 = new SettingsWidgets.SwitchView(this.ctx);
        switchView2.setOn(this.prefs.getBoolean("joy_static", false), false);
        switchView2.setListener(new SettingsWidgets.OnToggle() { // from class: ru.stalker.cop.SettingsPage$$ExternalSyntheticLambda42
            @Override // ru.stalker.cop.SettingsWidgets.OnToggle
            public final void toggled(boolean z) {
                SettingsPage.this.m2780lambda$buildControls$12$rustalkercopSettingsPage(z);
            }
        });
        arrayList.add(switchTile("Джойстик на месте", "Не ездит за пальцем: управлять — с самого джойстика. Его место — в «Раскладке кнопок»", switchView2));
        SettingsWidgets.SwitchView switchView3 = new SettingsWidgets.SwitchView(this.ctx);
        switchView3.setOn(this.prefs.getBoolean("third_person", false), false);
        switchView3.setListener(new SettingsWidgets.OnToggle() { // from class: ru.stalker.cop.SettingsPage$$ExternalSyntheticLambda43
            @Override // ru.stalker.cop.SettingsWidgets.OnToggle
            public final void toggled(boolean z) {
                SettingsPage.this.m2781lambda$buildControls$13$rustalkercopSettingsPage(z);
            }
        });
        arrayList.add(switchTile("Вид от третьего лица", "Герой виден со спины, через плечо; в прицеле — от первого лица. В игре переключает кнопка «ВИД»", switchView3));
        SettingsWidgets.SwitchView switchView4 = new SettingsWidgets.SwitchView(this.ctx);
        switchView4.setOn(this.prefs.getBoolean("hold_refire", true), false);
        switchView4.setListener(new SettingsWidgets.OnToggle() { // from class: ru.stalker.cop.SettingsPage$$ExternalSyntheticLambda44
            @Override // ru.stalker.cop.SettingsWidgets.OnToggle
            public final void toggled(boolean z) {
                SettingsPage.this.m2782lambda$buildControls$14$rustalkercopSettingsPage(z);
            }
        });
        arrayList.add(switchTile("Стрельба удержанием", "Пистолет, дробовик и одиночный режим стреляют, пока держите «ОГОНЬ»", switchView4));
        SettingsWidgets.SwitchView switchView5 = new SettingsWidgets.SwitchView(this.ctx);
        switchView5.setOn(this.prefs.getBoolean("lean_toggle", false), false);
        switchView5.setListener(new SettingsWidgets.OnToggle() { // from class: ru.stalker.cop.SettingsPage$$ExternalSyntheticLambda45
            @Override // ru.stalker.cop.SettingsWidgets.OnToggle
            public final void toggled(boolean z) {
                SettingsPage.this.m2783lambda$buildControls$15$rustalkercopSettingsPage(z);
            }
        });
        arrayList.add(switchTile("Наклоны без удержания", "Коснулись «Q» или «E» — герой выглядывает, коснулись ещё раз — выпрямился", switchView5));
        SettingsWidgets.SwitchView switchView6 = new SettingsWidgets.SwitchView(this.ctx);
        switchView6.setOn(this.prefs.getBoolean("aim_hold", false), false);
        switchView6.setListener(new SettingsWidgets.OnToggle() { // from class: ru.stalker.cop.SettingsPage$$ExternalSyntheticLambda46
            @Override // ru.stalker.cop.SettingsWidgets.OnToggle
            public final void toggled(boolean z) {
                SettingsPage.this.m2784lambda$buildControls$16$rustalkercopSettingsPage(z);
            }
        });
        arrayList.add(switchTile("Прицел удержанием", "Держите «ПРИЦЕЛ» — смотрите в прицел, отпустили — вышли, как с правой кнопкой мыши", switchView6));
        SettingsWidgets.SwitchView switchView7 = new SettingsWidgets.SwitchView(this.ctx);
        switchView7.setOn(this.prefs.getBoolean("squad_hud", true), false);
        switchView7.setListener(new SettingsWidgets.OnToggle() { // from class: ru.stalker.cop.SettingsPage$$ExternalSyntheticLambda30
            @Override // ru.stalker.cop.SettingsWidgets.OnToggle
            public final void toggled(boolean z) {
                SettingsPage.this.m2785lambda$buildControls$17$rustalkercopSettingsPage(z);
            }
        });
        SettingsWidgets.SwitchView switchView8 = new SettingsWidgets.SwitchView(this.ctx);
        switchView8.setOn(this.prefs.getBoolean("gs_hardcore", false), false);
        switchView8.setListener(new SettingsWidgets.OnToggle() { // from class: ru.stalker.cop.SettingsPage$$ExternalSyntheticLambda31
            @Override // ru.stalker.cop.SettingsWidgets.OnToggle
            public final void toggled(boolean z) {
                SettingsPage.this.m2786lambda$buildControls$18$rustalkercopSettingsPage(z);
            }
        });
        arrayList.add(switchTile("«Ганслингер»: хардкорный интерфейс", "Как в оригинале мода: на «Ветеране» и «Мастере» нет прицела и мини-карты, на «Мастере» — индикаторов (кроме шлема с тактическим модулем)", switchView8));
        arrayList.add(switchTile("Окно отряда", "Здоровье нанятых наёмников поверх игры. Касание шапки «ОТРЯД» сворачивает, удержание — перетащить", switchView7));
        SettingsWidgets.SwitchView switchView9 = new SettingsWidgets.SwitchView(this.ctx);
        switchView9.setOn(LiveSync.on(this.ctx), false);
        switchView9.setListener(new SettingsWidgets.OnToggle() { // from class: ru.stalker.cop.SettingsPage$$ExternalSyntheticLambda32
            @Override // ru.stalker.cop.SettingsWidgets.OnToggle
            public final void toggled(boolean z) {
                SettingsPage.this.m2787lambda$buildControls$19$rustalkercopSettingsPage(z);
            }
        });
        arrayList.add(switchTile("Живые сталкеры", "Двойники игроков и охотники за головой. Рейдеры приходят сразу, остальные чужие двойники — после первого платного рейда (раздел «Живые сталкеры»). Выключено — их нет ни в одной игре", switchView9));
        SettingsWidgets.SwitchView switchView10 = new SettingsWidgets.SwitchView(this.ctx);
        switchView10.setOn(this.prefs.getBoolean("help_call", false), false);
        switchView10.setListener(new SettingsWidgets.OnToggle() { // from class: ru.stalker.cop.SettingsPage$$ExternalSyntheticLambda33
            @Override // ru.stalker.cop.SettingsWidgets.OnToggle
            public final void toggled(boolean z) {
                SettingsPage.this.m2788lambda$buildControls$20$rustalkercopSettingsPage(z);
            }
        });
        arrayList.add(switchTile("Кнопка «Подмога»", "Сигнальная ракета поверх игры: позвать на помощь живого сталкера в свой отряд. Выключено — нет кнопки и чужих сигналов в игре. Удержание — перетащить", switchView10));
        SettingsWidgets.SwitchView switchView11 = new SettingsWidgets.SwitchView(this.ctx);
        switchView11.setOn(SocialApi.plaquesOn(this.ctx), false);
        switchView11.setListener(new SettingsWidgets.OnToggle() { // from class: ru.stalker.cop.SettingsPage$$ExternalSyntheticLambda34
            @Override // ru.stalker.cop.SettingsWidgets.OnToggle
            public final void toggled(boolean z) {
                SettingsPage.this.m2789lambda$buildControls$21$rustalkercopSettingsPage(z);
            }
        });
        arrayList.add(switchTile("Плашки легенд в игре", "Чужие охоты легенд, анонсы и таблички «Здесь пал…» поверх игры. Выключено — их нет; если легенда идёт за вами, это видно всегда", switchView11));
        SettingsWidgets.SwitchView switchView12 = new SettingsWidgets.SwitchView(this.ctx);
        switchView12.setOn(SocialApi.quiet(this.ctx), false);
        switchView12.setListener(new SettingsWidgets.OnToggle() { // from class: ru.stalker.cop.SettingsPage$$ExternalSyntheticLambda35
            @Override // ru.stalker.cop.SettingsWidgets.OnToggle
            public final void toggled(boolean z) {
                SettingsPage.this.m2790lambda$buildControls$22$rustalkercopSettingsPage(z);
            }
        });
        arrayList.add(switchTile("Тихая игра", "Без плашек легенд, павших, «Живых» и чужих «Подмог» поверх игры. Об угрозе вам скажет всё равно", switchView12));
        arrayList.add(prefSlider("Размер плашек", "Плашки легенд и «Живых», «Подмога», окно отряда и медали поверх игры", "plaque_scale", 80, 130, 100));
        SettingsWidgets.SwitchView switchView13 = new SettingsWidgets.SwitchView(this.ctx);
        switchView13.setOn(this.prefs.getBoolean("touch_windows_on", false), false);
        switchView13.setListener(new SettingsWidgets.OnToggle() { // from class: ru.stalker.cop.SettingsPage$$ExternalSyntheticLambda36
            @Override // ru.stalker.cop.SettingsWidgets.OnToggle
            public final void toggled(boolean z) {
                SettingsPage.this.m2791lambda$buildControls$23$rustalkercopSettingsPage(z);
            }
        });
        arrayList.add(switchTile("Окна игры под телефон", "Рюкзак, торговля и разговор под палец. Выключено — окна как в оригинале", switchView13));
        final Host host4 = this.host;
        Objects.requireNonNull(host4);
        arrayList.add(actionTile("Гироскоп и помощь в наведении", "Наводиться поворотом телефона", new Runnable() { // from class: ru.stalker.cop.SettingsPage$$ExternalSyntheticLambda37
            @Override // java.lang.Runnable
            public final void run() {
                SettingsPage.Host.this.openAim();
            }
        }));
        grid(linearLayout, arrayList);
        linearLayout.addView(text("В игре раскладка — удержание «МЕНЮ». В меню игры: касание — щелчок, удержание — правый щелчок, два пальца — прокрутка. Снимок экрана без кнопок — в игре: круг раскладки в меню паузы → «Тонкая настройка» → «Снимок без кнопок». Для паузы прямо в одиночной игре добавьте «ПАУЗА» через «Кнопки…» в раскладке.", 12.0f, -6646140, false), mlp(10));
    }

    /* renamed from: lambda$buildControls$10$ru-stalker-cop-SettingsPage, reason: not valid java name */
    /* synthetic */ void m2778lambda$buildControls$10$rustalkercopSettingsPage(boolean z) {
        this.prefs.edit().putBoolean("menu_trackpad", z).apply();
    }

    /* renamed from: lambda$buildControls$11$ru-stalker-cop-SettingsPage, reason: not valid java name */
    /* synthetic */ void m2779lambda$buildControls$11$rustalkercopSettingsPage(int i) {
        this.prefs.edit().putInt("battle_notices", i).apply();
    }

    /* renamed from: lambda$buildControls$12$ru-stalker-cop-SettingsPage, reason: not valid java name */
    /* synthetic */ void m2780lambda$buildControls$12$rustalkercopSettingsPage(boolean z) {
        this.prefs.edit().putBoolean("joy_static", z).apply();
    }

    /* renamed from: lambda$buildControls$13$ru-stalker-cop-SettingsPage, reason: not valid java name */
    /* synthetic */ void m2781lambda$buildControls$13$rustalkercopSettingsPage(boolean z) {
        this.prefs.edit().putBoolean("third_person", z).apply();
    }

    /* renamed from: lambda$buildControls$14$ru-stalker-cop-SettingsPage, reason: not valid java name */
    /* synthetic */ void m2782lambda$buildControls$14$rustalkercopSettingsPage(boolean z) {
        this.prefs.edit().putBoolean("hold_refire", z).apply();
    }

    /* renamed from: lambda$buildControls$15$ru-stalker-cop-SettingsPage, reason: not valid java name */
    /* synthetic */ void m2783lambda$buildControls$15$rustalkercopSettingsPage(boolean z) {
        this.prefs.edit().putBoolean("lean_toggle", z).apply();
    }

    /* renamed from: lambda$buildControls$16$ru-stalker-cop-SettingsPage, reason: not valid java name */
    /* synthetic */ void m2784lambda$buildControls$16$rustalkercopSettingsPage(boolean z) {
        this.prefs.edit().putBoolean("aim_hold", z).apply();
    }

    /* renamed from: lambda$buildControls$17$ru-stalker-cop-SettingsPage, reason: not valid java name */
    /* synthetic */ void m2785lambda$buildControls$17$rustalkercopSettingsPage(boolean z) {
        this.prefs.edit().putBoolean("squad_hud", z).apply();
    }

    /* renamed from: lambda$buildControls$18$ru-stalker-cop-SettingsPage, reason: not valid java name */
    /* synthetic */ void m2786lambda$buildControls$18$rustalkercopSettingsPage(boolean z) {
        this.prefs.edit().putBoolean("gs_hardcore", z).apply();
    }

    /* renamed from: lambda$buildControls$19$ru-stalker-cop-SettingsPage, reason: not valid java name */
    /* synthetic */ void m2787lambda$buildControls$19$rustalkercopSettingsPage(boolean z) {
        LiveSync.setGlobal(this.ctx, z);
    }

    /* renamed from: lambda$buildControls$20$ru-stalker-cop-SettingsPage, reason: not valid java name */
    /* synthetic */ void m2788lambda$buildControls$20$rustalkercopSettingsPage(boolean z) {
        this.prefs.edit().putBoolean("help_call", z).apply();
    }

    /* renamed from: lambda$buildControls$21$ru-stalker-cop-SettingsPage, reason: not valid java name */
    /* synthetic */ void m2789lambda$buildControls$21$rustalkercopSettingsPage(boolean z) {
        SocialApi.setPlaques(this.ctx, z);
    }

    /* renamed from: lambda$buildControls$22$ru-stalker-cop-SettingsPage, reason: not valid java name */
    /* synthetic */ void m2790lambda$buildControls$22$rustalkercopSettingsPage(boolean z) {
        SocialApi.setQuiet(this.ctx, z);
    }

    /* renamed from: lambda$buildControls$23$ru-stalker-cop-SettingsPage, reason: not valid java name */
    /* synthetic */ void m2791lambda$buildControls$23$rustalkercopSettingsPage(boolean z) {
        this.prefs.edit().putBoolean("touch_windows_on", z).apply();
    }

    private View prefSlider(String str, String str2, final String str3, final int i, final int i2, int i3) {
        LinearLayout tile = tile();
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        linearLayout.addView(text(str, 14.5f, -1252408, true), new LinearLayout.LayoutParams(0, -2, 1.0f));
        final TextView text = text("", 14.0f, -892840, true);
        linearLayout.addView(text);
        tile.addView(linearLayout);
        tile.addView(text(str2, 11.5f, -6646140, false), mlp(2));
        SettingsWidgets.SliderView sliderView = new SettingsWidgets.SliderView(this.ctx);
        int max = Math.max(i, Math.min(i2, this.prefs.getInt(str3, i3)));
        sliderView.setValue((max - i) / (i2 - i));
        text.setText(max + "%");
        sliderView.setListener(new SettingsWidgets.OnSlide() { // from class: ru.stalker.cop.SettingsPage$$ExternalSyntheticLambda2
            @Override // ru.stalker.cop.SettingsWidgets.OnSlide
            public final void changed(float f, boolean z) {
                SettingsPage.this.m2809lambda$prefSlider$24$rustalkercopSettingsPage(i, i2, text, str3, f, z);
            }
        });
        tile.addView(sliderView, mlp(3));
        return tile;
    }

    /* renamed from: lambda$prefSlider$24$ru-stalker-cop-SettingsPage, reason: not valid java name */
    /* synthetic */ void m2809lambda$prefSlider$24$rustalkercopSettingsPage(int i, int i2, TextView textView, String str, float f, boolean z) {
        int round = Math.round(i + (f * (i2 - i)));
        textView.setText(round + "%");
        if (z) {
            this.prefs.edit().putInt(str, round).apply();
        }
    }

    private View schemeTile() {
        int scheme = TouchControls.scheme(this.ctx);
        return actionTile("Схема управления: " + TouchControls.SCHEME_NAMES[scheme], TouchControls.SCHEME_NOTES[scheme], new Runnable() { // from class: ru.stalker.cop.SettingsPage$$ExternalSyntheticLambda6
            @Override // java.lang.Runnable
            public final void run() {
                SettingsPage.this.m2813lambda$schemeTile$25$rustalkercopSettingsPage();
            }
        });
    }

    /* renamed from: lambda$schemeTile$25$ru-stalker-cop-SettingsPage, reason: not valid java name */
    /* synthetic */ void m2813lambda$schemeTile$25$rustalkercopSettingsPage() {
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
        linearLayout2.addView(text(str, 14.5f, -1252408, true));
        linearLayout2.addView(text(str2, 11.5f, -6646140, false), mlp(2));
        linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(0, -2, 1.0f));
        linearLayout.addView(text("›", 26.0f, -892840, true));
        tile.addView(linearLayout);
        tile.setGravity(16);
        tile.setClickable(true);
        tile.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.SettingsPage$$ExternalSyntheticLambda47
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SettingsPage.this.m2776lambda$actionTile$26$rustalkercopSettingsPage(runnable, view);
            }
        });
        return tile;
    }

    /* renamed from: lambda$actionTile$26$ru-stalker-cop-SettingsPage, reason: not valid java name */
    /* synthetic */ void m2776lambda$actionTile$26$rustalkercopSettingsPage(Runnable runnable, View view) {
        if (this.host.busy()) {
            return;
        }
        runnable.run();
    }

    private void buildOther(LinearLayout linearLayout) {
        String str;
        LinearLayout tile = tile();
        tile.addView(text("Папка игры", 14.5f, -1252408, true));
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
        slat.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.SettingsPage$$ExternalSyntheticLambda8
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SettingsPage.this.m2792lambda$buildOther$27$rustalkercopSettingsPage(view);
            }
        });
        linearLayout2.addView(slat, new LinearLayout.LayoutParams(0, -2, 1.0f));
        TextView slat2 = this.host.slat("Скачать игру", false, 38.0f);
        slat2.setTextSize(14.0f);
        slat2.setPadding(px(8.0f), px(4.0f), px(8.0f), px(6.0f));
        slat2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.SettingsPage$$ExternalSyntheticLambda13
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SettingsPage.this.m2793lambda$buildOther$28$rustalkercopSettingsPage(view);
            }
        });
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, -2, 1.0f);
        layoutParams.leftMargin = px(8.0f);
        linearLayout2.addView(slat2, layoutParams);
        tile.addView(linearLayout2, mlp(8));
        linearLayout.addView(tile);
        linearLayout.addView(p2pTile(), mlp(8));
        linearLayout.addView(CloudSaves.settingsTile(this.ctx, this.host), mlp(8));
        ArrayList arrayList = new ArrayList();
        final Host host = this.host;
        Objects.requireNonNull(host);
        arrayList.add(actionTile("Журнал запуска", "Последние строки журнала игры — для поиска ошибок и обращений в поддержку", new Runnable() { // from class: ru.stalker.cop.SettingsPage$$ExternalSyntheticLambda14
            @Override // java.lang.Runnable
            public final void run() {
                SettingsPage.Host.this.showLog();
            }
        }));
        arrayList.add(actionTile("Частые вопросы", "Кнопки и клавиши, раскладка на все игры, снимок без кнопок, тихая игра, облако, отряд и сетевая игра", new Runnable() { // from class: ru.stalker.cop.SettingsPage$$ExternalSyntheticLambda15
            @Override // java.lang.Runnable
            public final void run() {
                SettingsPage.this.showFaq();
            }
        }));
        arrayList.add(actionTile("Сбросить все настройки", "Графика, управление, раскладки и переключатели — как после установки. Папка игры, сохранения, моды и покупки не трогаются", new Runnable() { // from class: ru.stalker.cop.SettingsPage$$ExternalSyntheticLambda16
            @Override // java.lang.Runnable
            public final void run() {
                SettingsPage.this.askResetAll();
            }
        }));
        SettingsWidgets.SwitchView switchView = new SettingsWidgets.SwitchView(this.ctx);
        this.introSw = switchView;
        switchView.setListener(new SettingsWidgets.OnToggle() { // from class: ru.stalker.cop.SettingsPage$$ExternalSyntheticLambda17
            @Override // ru.stalker.cop.SettingsWidgets.OnToggle
            public final void toggled(boolean z) {
                SettingsPage.this.m2794lambda$buildOther$29$rustalkercopSettingsPage(z);
            }
        });
        arrayList.add(switchTile("Пропускать заставки", "Сразу в меню, без роликов при запуске", this.introSw));
        SettingsWidgets.SwitchView switchView2 = new SettingsWidgets.SwitchView(this.ctx);
        switchView2.setOn(this.prefs.getBoolean("vibro", true), false);
        switchView2.setListener(new SettingsWidgets.OnToggle() { // from class: ru.stalker.cop.SettingsPage$$ExternalSyntheticLambda18
            @Override // ru.stalker.cop.SettingsWidgets.OnToggle
            public final void toggled(boolean z) {
                SettingsPage.this.m2795lambda$buildOther$30$rustalkercopSettingsPage(z);
            }
        });
        arrayList.add(switchTile("Отдача в руку", "У каждого оружия свой выстрел, попадания, взрывы рядом, счётчик Гейгера, пси-удар и медали", switchView2));
        SettingsWidgets.SwitchView switchView3 = new SettingsWidgets.SwitchView(this.ctx);
        switchView3.setOn(this.prefs.getBoolean("pause_shop", true), false);
        switchView3.setListener(new SettingsWidgets.OnToggle() { // from class: ru.stalker.cop.SettingsPage$$ExternalSyntheticLambda19
            @Override // ru.stalker.cop.SettingsWidgets.OnToggle
            public final void toggled(boolean z) {
                SettingsPage.this.m2796lambda$buildOther$31$rustalkercopSettingsPage(z);
            }
        });
        arrayList.add(switchTile("Магазин в меню паузы", "Кнопка «Магазин» поверх меню игры. Покупки доставляются и без неё", switchView3));
        SettingsWidgets.SwitchView switchView4 = new SettingsWidgets.SwitchView(this.ctx);
        this.audioSw = switchView4;
        switchView4.setListener(new SettingsWidgets.OnToggle() { // from class: ru.stalker.cop.SettingsPage$$ExternalSyntheticLambda20
            @Override // ru.stalker.cop.SettingsWidgets.OnToggle
            public final void toggled(boolean z) {
                SettingsPage.this.m2797lambda$buildOther$32$rustalkercopSettingsPage(z);
            }
        });
        arrayList.add(switchTile("Запасной вывод звука", "Если звука нет, хрипит или пропадает — включите и перезапустите игру", this.audioSw));
        SettingsWidgets.SwitchView switchView5 = new SettingsWidgets.SwitchView(this.ctx);
        switchView5.setOn(this.prefs.getBoolean("keep_gfx", false), false);
        switchView5.setListener(new SettingsWidgets.OnToggle() { // from class: ru.stalker.cop.SettingsPage$$ExternalSyntheticLambda21
            @Override // ru.stalker.cop.SettingsWidgets.OnToggle
            public final void toggled(boolean z) {
                SettingsPage.this.m2798lambda$buildOther$33$rustalkercopSettingsPage(z);
            }
        });
        arrayList.add(switchTile("Не упрощать графику самой", "При нехватке кадров игра не выключает тени солнца и лучи. Картинка как в настройках, но кадров может стать меньше", switchView5));
        SettingsWidgets.SwitchView switchView6 = new SettingsWidgets.SwitchView(this.ctx);
        this.glSw = switchView6;
        switchView6.setListener(new SettingsWidgets.OnToggle() { // from class: ru.stalker.cop.SettingsPage$$ExternalSyntheticLambda9
            @Override // ru.stalker.cop.SettingsWidgets.OnToggle
            public final void toggled(boolean z) {
                SettingsPage.this.m2799lambda$buildOther$34$rustalkercopSettingsPage(z);
            }
        });
        arrayList.add(switchTile("Проверка графики", "Для поиска ошибок картинки по просьбе поддержки. Игра медленнее", this.glSw));
        SettingsWidgets.SwitchView switchView7 = new SettingsWidgets.SwitchView(this.ctx);
        this.reportsSw = switchView7;
        switchView7.setListener(new SettingsWidgets.OnToggle() { // from class: ru.stalker.cop.SettingsPage$$ExternalSyntheticLambda10
            @Override // ru.stalker.cop.SettingsWidgets.OnToggle
            public final void toggled(boolean z) {
                App.common().edit().putInt("reports", r2 ? 1 : 0).apply();
            }
        });
        arrayList.add(switchTile("Отчёты об ошибках", "После вылета — текст ошибки и модель телефона, без личных данных", this.reportsSw));
        int gunslingerStatus = GameFiles.gunslingerStatus(this.host.gameDir());
        if (gunslingerStatus != 0) {
            SettingsWidgets.SwitchView switchView8 = new SettingsWidgets.SwitchView(this.ctx);
            this.gsSw = switchView8;
            switchView8.setListener(new SettingsWidgets.OnToggle() { // from class: ru.stalker.cop.SettingsPage$$ExternalSyntheticLambda11
                @Override // ru.stalker.cop.SettingsWidgets.OnToggle
                public final void toggled(boolean z) {
                    SettingsPage.this.m2800lambda$buildOther$36$rustalkercopSettingsPage(z);
                }
            });
            if (gunslingerStatus == 2) {
                str = "Архивы мода ещё упакованы установщиком — скопируйте guns_*.db из папки patches установленного мода";
            } else {
                str = "Оружие и механики мода. Свои сохранения и настройки, оригинальная игра не меняется";
            }
            arrayList.add(switchTile("Мод «Ганслингер»", str, this.gsSw));
        }
        if (CocFiles.installed(this.host.gameDir()) || CocFiles.chosen) {
            SettingsWidgets.SwitchView switchView9 = new SettingsWidgets.SwitchView(this.ctx);
            this.cocSw = switchView9;
            switchView9.setListener(new SettingsWidgets.OnToggle() { // from class: ru.stalker.cop.SettingsPage$$ExternalSyntheticLambda12
                @Override // ru.stalker.cop.SettingsWidgets.OnToggle
                public final void toggled(boolean z) {
                    SettingsPage.this.m2801lambda$buildOther$37$rustalkercopSettingsPage(z);
                }
            });
            arrayList.add(switchTile("Call of Chernobyl 1.4.22", "Свободная игра по всей Зоне. Свои сохранения, настройки и магазин", this.cocSw));
        }
        LinearLayout linearLayout3 = new LinearLayout(this.ctx);
        linearLayout3.setOrientation(1);
        grid(linearLayout3, arrayList);
        linearLayout.addView(linearLayout3, mlp(8));
        linearLayout.addView(text("версия " + this.host.version(), 11.0f, -7698826, false), mlp(10));
    }

    /* renamed from: lambda$buildOther$27$ru-stalker-cop-SettingsPage, reason: not valid java name */
    /* synthetic */ void m2792lambda$buildOther$27$rustalkercopSettingsPage(View view) {
        this.host.askDir();
    }

    /* renamed from: lambda$buildOther$28$ru-stalker-cop-SettingsPage, reason: not valid java name */
    /* synthetic */ void m2793lambda$buildOther$28$rustalkercopSettingsPage(View view) {
        this.host.openDownload();
    }

    /* renamed from: lambda$buildOther$29$ru-stalker-cop-SettingsPage, reason: not valid java name */
    /* synthetic */ void m2794lambda$buildOther$29$rustalkercopSettingsPage(boolean z) {
        this.prefs.edit().putBoolean("nointro", z).apply();
    }

    /* renamed from: lambda$buildOther$30$ru-stalker-cop-SettingsPage, reason: not valid java name */
    /* synthetic */ void m2795lambda$buildOther$30$rustalkercopSettingsPage(boolean z) {
        this.prefs.edit().putBoolean("vibro", z).apply();
    }

    /* renamed from: lambda$buildOther$31$ru-stalker-cop-SettingsPage, reason: not valid java name */
    /* synthetic */ void m2796lambda$buildOther$31$rustalkercopSettingsPage(boolean z) {
        this.prefs.edit().putBoolean("pause_shop", z).apply();
    }

    /* renamed from: lambda$buildOther$32$ru-stalker-cop-SettingsPage, reason: not valid java name */
    /* synthetic */ void m2797lambda$buildOther$32$rustalkercopSettingsPage(boolean z) {
        this.prefs.edit().putBoolean("audio_safe", z).apply();
    }

    /* renamed from: lambda$buildOther$33$ru-stalker-cop-SettingsPage, reason: not valid java name */
    /* synthetic */ void m2798lambda$buildOther$33$rustalkercopSettingsPage(boolean z) {
        this.prefs.edit().putBoolean("keep_gfx", z).apply();
    }

    /* renamed from: lambda$buildOther$34$ru-stalker-cop-SettingsPage, reason: not valid java name */
    /* synthetic */ void m2799lambda$buildOther$34$rustalkercopSettingsPage(boolean z) {
        this.prefs.edit().putBoolean("gl_strict", z).apply();
    }

    /* renamed from: lambda$buildOther$36$ru-stalker-cop-SettingsPage, reason: not valid java name */
    /* synthetic */ void m2800lambda$buildOther$36$rustalkercopSettingsPage(boolean z) {
        if (z) {
            CocFiles.choose(this.prefs, false);
        }
        GameFiles.gunslingerChosen = z;
        this.prefs.edit().putBoolean("gunslinger_mode", z).apply();
        reload();
    }

    /* renamed from: lambda$buildOther$37$ru-stalker-cop-SettingsPage, reason: not valid java name */
    /* synthetic */ void m2801lambda$buildOther$37$rustalkercopSettingsPage(boolean z) {
        if (z && !CocFiles.installed(this.host.gameDir())) {
            this.cocSw.setOn(false, false);
        } else {
            CocFiles.choose(this.prefs, z);
            reload();
        }
    }

    private View switchTile(String str, String str2, final SettingsWidgets.SwitchView switchView) {
        LinearLayout tile = tile();
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(1);
        linearLayout2.addView(text(str, 14.5f, -1252408, true));
        TextView text = text(str2, 11.5f, -6646140, false);
        text.setMaxLines(2);
        linearLayout2.addView(text, mlp(2));
        linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(0, -2, 1.0f));
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        layoutParams.leftMargin = px(8.0f);
        linearLayout.addView(switchView, layoutParams);
        tile.addView(linearLayout);
        tile.setClickable(true);
        tile.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.SettingsPage$$ExternalSyntheticLambda7
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SettingsWidgets.SwitchView.this.performClick();
            }
        });
        return tile;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showFaq() {
        ScrollView scrollView = new ScrollView(this.ctx);
        TextView textView = new TextView(this.ctx);
        textView.setText("КНОПКИ НА ЭКРАНЕ\nВ игре — удержание «МЕНЮ» или круг с геймпадом в меню паузы. В лаунчере — «Настройки» → «Управление» → «Схема и раскладка». Размер и прозрачность — там же, «Тонкая настройка».\n\nСВОИ КНОПКИ «КЛАВИША 1–8»\nСвоей кнопке «Клавиша 1–8» клавиша выбирается в раскладке: выделите кнопку — «КЛАВИША» на панели.\n\nОДНА РАСКЛАДКА НА ВСЕ ИГРЫ\n«Управление» → «Тонкая настройка» → «Раскладку — в файл». В другой игре (или после переустановки) — «Раскладку — из файла».\n\nСНИМОК ЭКРАНА БЕЗ КНОПОК\nВ игре: меню паузы → круг с геймпадом → «Тонкая настройка» → «Снимок без кнопок». Режим скрывает кнопки, шкалы и прицел. Касание экрана возвращает интерфейс.\n\nМЕШАЮТ ПЛАШКИ ПОВЕРХ ИГРЫ\n«Настройки» → «Управление» → «Тихая игра» — без плашек легенд, «Живых сталкеров» и чужих «Подмог». Там же «Размер плашек». Если другой игрок подал сигнал «Подмога», коснитесь его плашки, чтобы вступить в отряд. Крест отмечает место гибели от легенды.\n\nСОХРАНЕНИЯ В ОБЛАКЕ\n«Настройки» → «Прочее», под папкой игры: вход через Гугл — и сохранения переедут на другой телефон.\n\nПЕРВЫЙ ЗАПУСК ДОЛГИЙ\nДо пары минут на чёрном экране или заставке — это нормально, не закрывайте игру.\n\nВМЕСТЕ С ДРУЗЬЯМИ\n«Сетевая игра» на главной — бои с другими игроками, в бою кнопка «ГОЛОС»: держите и говорите. Сюжет вместе (отряд) — «Тень», «Зов» и «Небо»: «Сталкеры» → «Отряд» → «Позвать» друга (сначала добавьтесь в друзья).\n\nКНОПКИ В ИГРЕ\nВ сетевом бою оружие и припасы можно выбрать через «ЗАКУПКА». «ПРИЦЕЛ+ОГОНЬ» и «ПНВ» добавляются через «Кнопки…» в раскладке. В рюкзаке удерживайте предмет, чтобы открыть действия с ним. Счётчик кадров — «Настройки» → «Изображение».\n\nКОВАЛЬСКИЙ ПОСЛЕ X-8\nПосле лаборатории завершите связанное задание «Наёмники», если оно ещё активно. Дождитесь радиовызова и войдите в кабинет Ковальского: разговор начнётся сам.\n\n«ЖИВЫЕ СТАЛКЕРЫ»\nДвойники других игроков приходят, когда вы сами 5 раз отправите своего двойника в рейд.\n\nРЕЙТИНГ И МОДЫ\nВ «Досье» коснитесь пометки «С МОДАМИ» или «ВНЕ РЕЙТИНГА» — там правила.\n\n60 КАДРОВ НА ЭКРАНЕ 120 ГЦ\n«Авто» ставит ту частоту, которую телефон держит ровно, без рывков. Если игра не успевает 120 кадров, будет 60. Нужно больше — «Настройки» → «Графика» → «Частота кадров» → «Экран», но кадры станут неровными, а телефон — горячее.\n\nОБНОВЛЕНИЯ\nЛаунчер сам предлагает обновиться. Запасная загрузка — в официальном Телеграм-канале t.me/stalker_mobile_official. За помощь с установкой и ссылки на файлы платить не нужно. Если нужна помощь, откройте чат поддержки на сайте stalker-mobile.ru. В обращение можно прикрепить снимок экрана.");
        textView.setTextSize(13.5f);
        textView.setTextColor(-1646125);
        textView.setLineSpacing(0.0f, 1.12f);
        textView.setPadding(px(20.0f), px(12.0f), px(20.0f), px(8.0f));
        scrollView.addView(textView);
        new AlertDialog.Builder(this.ctx, android.R.style.Theme.DeviceDefault.Dialog.Alert).setTitle("Частые вопросы").setView(scrollView).setPositiveButton("Понятно", (DialogInterface.OnClickListener) null).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void askResetAll() {
        new AlertDialog.Builder(this.ctx, android.R.style.Theme.DeviceDefault.Dialog.Alert).setTitle("Сбросить все настройки?").setMessage("Графика, управление, раскладки кнопок всех схем и переключатели лаунчера этой игры станут как после установки. Папка игры, сохранения, моды, профиль и покупки не трогаются. Сохранить раскладку заранее можно в «Управлении» → «Тонкая настройка» → «Раскладку — в файл».").setPositiveButton("Сбросить", new DialogInterface.OnClickListener() { // from class: ru.stalker.cop.SettingsPage$$ExternalSyntheticLambda0
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                SettingsPage.this.m2777lambda$askResetAll$39$rustalkercopSettingsPage(dialogInterface, i);
            }
        }).setNegativeButton("Отмена", (DialogInterface.OnClickListener) null).show();
    }

    /* renamed from: lambda$askResetAll$39$ru-stalker-cop-SettingsPage, reason: not valid java name */
    /* synthetic */ void m2777lambda$askResetAll$39$rustalkercopSettingsPage(DialogInterface dialogInterface, int i) {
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
        edit.remove("battle_notices");
        edit.remove("menu_trackpad");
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
        TextView text = text("ОБМЕН ФАЙЛАМИ МЕЖДУ ИГРОКАМИ", 12.0f, -2082512, true);
        text.setLetterSpacing(0.12f);
        tile.addView(text);
        TextView text2 = text("Игры и моды (Anomaly, «Народная солянка», «Ганслингер», «Фотограф») качаются сразу от других игроков и с нашего сервера — быстрее и без очередей. Соединения зашифрованы, каждый кусок сверяется с контрольной суммой. Пока идёт игра, раздачи нет. Раздаётся только то, что у вас уже скачано и установлено, — лишней памяти раздача не занимает. «Тень», «Зов» и «Небо» через обмен не идут: их файлы — ваша копия игры.", 11.5f, -6646140, false);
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
        linearLayout2.addView(text("Отдавать не быстрее, МБ/с", 13.0f, -1252408, true), new LinearLayout.LayoutParams(-2, -2));
        final SettingsWidgets.SegView segView = new SettingsWidgets.SegView(this.ctx);
        segView.setNames(P2p.UP_NAMES);
        segView.setSelected(P2p.upIndex(this.ctx), false);
        segView.setListener(new SettingsWidgets.OnPick() { // from class: ru.stalker.cop.SettingsPage$$ExternalSyntheticLambda24
            @Override // ru.stalker.cop.SettingsWidgets.OnPick
            public final void picked(int i) {
                SettingsPage.this.m2808lambda$p2pTile$40$rustalkercopSettingsPage(segView, i);
            }
        });
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, -2, 1.0f);
        layoutParams.leftMargin = px(10.0f);
        linearLayout2.addView(segView, layoutParams);
        tile.addView(linearLayout2, mlp(8));
        TextView text3 = text("", 12.5f, -1252408, false);
        this.p2pStatus = text3;
        tile.addView(text3, mlp(8));
        TextView text4 = text("", 11.5f, -2082512, false);
        this.p2pTotal = text4;
        tile.addView(text4, mlp(3));
        tile.addOnAttachStateChangeListener(new View.OnAttachStateChangeListener() { // from class: ru.stalker.cop.SettingsPage.2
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

    /* renamed from: lambda$p2pTile$40$ru-stalker-cop-SettingsPage, reason: not valid java name */
    /* synthetic */ void m2808lambda$p2pTile$40$rustalkercopSettingsPage(SettingsWidgets.SegView segView, int i) {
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
        switchView.setListener(new SettingsWidgets.OnToggle() { // from class: ru.stalker.cop.SettingsPage$$ExternalSyntheticLambda22
            @Override // ru.stalker.cop.SettingsWidgets.OnToggle
            public final void toggled(boolean z) {
                SettingsPage.this.m2807lambda$p2pSwitch$41$rustalkercopSettingsPage(str4, textView2, str2, str3, z);
            }
        });
        return switchTile;
    }

    /* renamed from: lambda$p2pSwitch$41$ru-stalker-cop-SettingsPage, reason: not valid java name */
    /* synthetic */ void m2807lambda$p2pSwitch$41$rustalkercopSettingsPage(String str, TextView textView, String str2, String str3, boolean z) {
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
