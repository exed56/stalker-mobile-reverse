package ru.stalker.anomaly;

import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Outline;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.RenderEffect;
import android.graphics.Shader;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.os.Build;
import android.text.TextUtils;
import android.util.DisplayMetrics;
import android.util.TypedValue;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewOutlineProvider;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;
import java.io.File;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import ru.stalker.anomaly.ControlsPanel;

/* loaded from: classes.dex */
final class ControlsPanel extends FrameLayout {
    private static final int ACC = -2523081;
    private static final int CAP = -4607590;
    private static final int CARD = -703590386;
    private static final int DIM = -5659759;
    static final String FRAME_FILE = "ctrl_frame.jpg";
    private static final int INK = -15396085;
    private static final int LINE = 619505626;
    private static final int MUTE = -7370118;
    static final String PREVIEW_ART = "ctrl_frame";
    private static final int TEXT = -1251366;
    private final float aspect;
    private final FrameLayout body;
    private final List<LinearLayout> cards;
    private final Bitmap frame;
    private final float hdp;
    private final Host host;
    private final boolean inGame;
    private final SharedPreferences prefs;
    private FrameLayout previewBox;
    private View schemeView;
    private int tab;
    private final TextView tabScheme;
    private final TextView tabTune;
    private FrameLayout tunePreview;
    private View tuneView;
    private final float wdp;
    private static final Typeface COND = Typeface.create("sans-serif-condensed", 1);
    private static final Typeface MONO = Typeface.MONOSPACE;
    static final String[] RESET_KEYS = {"look_sens", "look_smooth", "fire_look", "gyro_on", "gyro_mode", "gyro_sens", "gyro_inv_y", "assist_on", "assist_str", "btn_scale", "btn_alpha", "joy_static", "action_always", "vibro", "hold_refire", "edge_sprint", "run_lock_icon", "edge_sprint_len", "lean_toggle", "aim_hold", "third_person", "f_shturm_target", "f_shturm_return", "f_shturm_card", "f_prizrak_tilt", "f_prizrak_fade", "f_prizrak_curtain", "f_strelok_release", "f_strelok_range", "f_strelok_walk", "f_strelok_gyro"};

    interface BoolCb {
        void on(boolean z);
    }

    interface Host {
        void close(boolean z);

        void editLayout(boolean z);

        void gamepad();

        default void hideUi() {
        }

        void schemeChanged();

        void settingsChanged();
    }

    interface IntCb {
        void on(int i);
    }

    interface SlideCb {
        void on(int i, boolean z);
    }

    static File frameFile(Context context) {
        File externalFilesDir = context.getExternalFilesDir(null);
        if (externalFilesDir == null) {
            externalFilesDir = context.getDir("files_anomaly", 0);
        }
        return new File(externalFilesDir, FRAME_FILE);
    }

    static Bitmap gameFrame(Context context) {
        File frameFile = frameFile(context);
        if (frameFile.isFile()) {
            try {
                Bitmap decodeFile = BitmapFactory.decodeFile(frameFile.getPath());
                if (decodeFile != null) {
                    return decodeFile;
                }
            } catch (Throwable unused) {
            }
        }
        int identifier = context.getResources().getIdentifier("anomaly__ctrl_frame", "drawable", "ru.stalker.soc");
        if (identifier == 0) {
            return null;
        }
        try {
            return BitmapFactory.decodeResource(context.getResources(), identifier);
        } catch (Throwable unused2) {
            return null;
        }
    }

    ControlsPanel(Context context, final Host host, Bitmap bitmap, String str, boolean z) {
        super(context);
        this.cards = new ArrayList();
        this.host = host;
        this.inGame = z;
        this.frame = bitmap != null ? bitmap : gameFrame(context);
        SharedPreferences sharedPreferences = context.getSharedPreferences("launcher_anomaly", 4);
        this.prefs = sharedPreferences;
        DisplayMetrics displayMetrics = getResources().getDisplayMetrics();
        float max = Math.max(displayMetrics.widthPixels, displayMetrics.heightPixels);
        float min = Math.min(displayMetrics.widthPixels, displayMetrics.heightPixels);
        this.aspect = max / min;
        this.wdp = max / displayMetrics.density;
        this.hdp = min / displayMetrics.density;
        setClickable(true);
        setBackgroundColor(-16053494);
        View backdrop = backdrop(true);
        if (backdrop != null) {
            addView(backdrop, new FrameLayout.LayoutParams(-1, -1));
        }
        View view = new View(context);
        view.setBackgroundColor(-1207959552);
        addView(view, new FrameLayout.LayoutParams(-1, -1));
        LinearLayout linearLayout = new LinearLayout(context);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(dp(18.0f), dp(8.0f), dp(18.0f), dp(12.0f));
        addView(linearLayout, new FrameLayout.LayoutParams(-1, -1));
        LinearLayout linearLayout2 = new LinearLayout(context);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        LinearLayout linearLayout3 = new LinearLayout(context);
        linearLayout3.setOrientation(0);
        linearLayout3.setBaselineAligned(true);
        linearLayout3.addView(text("УПРАВЛЕНИЕ", COND, 20.0f, TEXT, 0.2f));
        TextView text = text(str, MONO, 9.5f, MUTE, 0.16f);
        text.setPadding(dp(10.0f), 0, 0, 0);
        linearLayout3.addView(text);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        layoutParams.rightMargin = dp(30.0f);
        linearLayout2.addView(linearLayout3, layoutParams);
        TextView tab = tab("СХЕМА");
        this.tabScheme = tab;
        TextView tab2 = tab("ТОНКАЯ НАСТРОЙКА");
        this.tabTune = tab2;
        tab.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ControlsPanel$$ExternalSyntheticLambda7
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                ControlsPanel.this.m113lambda$new$0$rustalkeranomalyControlsPanel(view2);
            }
        });
        tab2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ControlsPanel$$ExternalSyntheticLambda8
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                ControlsPanel.this.m114lambda$new$1$rustalkeranomalyControlsPanel(view2);
            }
        });
        linearLayout2.addView(tab);
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-2, -2);
        layoutParams2.leftMargin = dp(22.0f);
        linearLayout2.addView(tab2, layoutParams2);
        linearLayout2.addView(new View(context), new LinearLayout.LayoutParams(0, 1, 1.0f));
        if (z) {
            TextView button = button("В МЕНЮ", false);
            button.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ControlsPanel$$ExternalSyntheticLambda9
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    ControlsPanel.Host.this.close(false);
                }
            });
            linearLayout2.addView(button);
            TextView button2 = button("ИГРАТЬ", true);
            button2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ControlsPanel$$ExternalSyntheticLambda10
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    ControlsPanel.Host.this.close(true);
                }
            });
            LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-2, dp(36.0f));
            layoutParams3.leftMargin = dp(10.0f);
            linearLayout2.addView(button2, layoutParams3);
        } else {
            TextView button3 = button("ГОТОВО", true);
            button3.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ControlsPanel$$ExternalSyntheticLambda11
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    ControlsPanel.Host.this.close(false);
                }
            });
            linearLayout2.addView(button3);
        }
        linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(-1, dp(46.0f)));
        FrameLayout frameLayout = new FrameLayout(context);
        this.body = frameLayout;
        LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(-1, 0, 1.0f);
        layoutParams4.topMargin = dp(8.0f);
        linearLayout.addView(frameLayout, layoutParams4);
        showTab(sharedPreferences.getInt("ctrl_panel_tab", 0));
    }

    /* renamed from: lambda$new$0$ru-stalker-anomaly-ControlsPanel, reason: not valid java name */
    /* synthetic */ void m113lambda$new$0$rustalkeranomalyControlsPanel(View view) {
        showTab(0);
    }

    /* renamed from: lambda$new$1$ru-stalker-anomaly-ControlsPanel, reason: not valid java name */
    /* synthetic */ void m114lambda$new$1$rustalkeranomalyControlsPanel(View view) {
        showTab(1);
    }

    private View backdrop(boolean z) {
        ImageView imageView = new ImageView(getContext());
        imageView.setScaleType(ImageView.ScaleType.CENTER_CROP);
        Bitmap bitmap = this.frame;
        if (bitmap == null || bitmap.isRecycled()) {
            return null;
        }
        imageView.setImageBitmap(this.frame);
        if (z && Build.VERSION.SDK_INT >= 31) {
            imageView.setRenderEffect(RenderEffect.createBlurEffect(dp(9.0f), dp(9.0f), Shader.TileMode.CLAMP));
        }
        return imageView;
    }

    private void showTab(int i) {
        this.tab = i == 1 ? 1 : 0;
        this.prefs.edit().putInt("ctrl_panel_tab", this.tab).apply();
        styleTab(this.tabScheme, this.tab == 0);
        styleTab(this.tabTune, this.tab == 1);
        this.body.removeAllViews();
        if (this.tab == 0) {
            if (this.schemeView == null) {
                this.schemeView = buildSchemeTab();
            }
            this.body.addView(this.schemeView);
        } else {
            if (this.tuneView == null) {
                this.tuneView = buildTuneTab();
            }
            this.body.addView(this.tuneView);
        }
    }

    private float cardWidth() {
        return Math.max(dp(240.0f), Math.min(dp(330.0f), dp(this.wdp * 0.3f)));
    }

    private View buildSchemeTab() {
        Context context = getContext();
        LinearLayout linearLayout = new LinearLayout(context);
        linearLayout.setOrientation(0);
        ScrollView scrollView = new ScrollView(context);
        scrollView.setVerticalScrollBarEnabled(false);
        LinearLayout linearLayout2 = new LinearLayout(context);
        linearLayout2.setOrientation(1);
        this.cards.clear();
        int round = Math.round(Math.max(50.0f, Math.min(76.0f, ((((this.hdp - 46.0f) - 8.0f) - 20.0f) - 24.0f) / 5.0f)));
        int scheme = TouchControls.scheme(context);
        int i = 0;
        while (i < TouchControls.SCHEME_NAMES.length) {
            LinearLayout card = card(i, round);
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, dp(round));
            if (i > 0) {
                layoutParams.topMargin = dp(6.0f);
            }
            linearLayout2.addView(card, layoutParams);
            this.cards.add(card);
            styleCard(i, i == scheme);
            i++;
        }
        scrollView.addView(linearLayout2);
        linearLayout.addView(scrollView, new LinearLayout.LayoutParams(Math.round(cardWidth()), -1));
        LinearLayout linearLayout3 = new LinearLayout(context);
        linearLayout3.setOrientation(1);
        AspectFrame aspectFrame = new AspectFrame(context, this.aspect);
        this.previewBox = aspectFrame;
        rounded(aspectFrame, dp(8.0f), 955049946);
        linearLayout3.addView(this.previewBox, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        LinearLayout linearLayout4 = new LinearLayout(context);
        linearLayout4.setOrientation(0);
        linearLayout4.setGravity(16);
        LinearLayout linearLayout5 = new LinearLayout(context);
        linearLayout5.setOrientation(1);
        String str = this.inGame ? "ПРИМЕРКА НА ВАШЕЙ КАРТИНКЕ · ИГРА НА ПАУЗЕ" : "ПРИМЕРКА СХЕМЫ";
        Typeface typeface = MONO;
        linearLayout5.addView(text(str, typeface, 9.0f, CAP, 0.12f));
        TextView text = text("СВОЯ РАСКЛАДКА У КАЖДОЙ СХЕМЫ — НЕ ПОТЕРЯЕТСЯ", typeface, 9.0f, MUTE, 0.12f);
        text.setPadding(0, dp(4.0f), 0, 0);
        linearLayout5.addView(text);
        linearLayout4.addView(linearLayout5, new LinearLayout.LayoutParams(0, -2, 1.0f));
        final TextView button = button("СБРОСИТЬ", false);
        button.setTextColor(CAP);
        button.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ControlsPanel$$ExternalSyntheticLambda4
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ControlsPanel.this.m101lambda$buildSchemeTab$6$rustalkeranomalyControlsPanel(button, view);
            }
        });
        linearLayout4.addView(button);
        TextView button2 = button("НАСТРОИТЬ РАСКЛАДКУ", false);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setCornerRadius(dp(6.0f));
        gradientDrawable.setColor(-1290792946);
        gradientDrawable.setStroke(dp(1.5f), ACC);
        button2.setBackground(gradientDrawable);
        button2.setCompoundDrawablesWithIntrinsicBounds(new MoveIcon(dp(16.0f)), (Drawable) null, (Drawable) null, (Drawable) null);
        button2.setCompoundDrawablePadding(dp(9.0f));
        button2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ControlsPanel$$ExternalSyntheticLambda5
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ControlsPanel.this.m102lambda$buildSchemeTab$7$rustalkeranomalyControlsPanel(view);
            }
        });
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-2, dp(40.0f));
        layoutParams2.leftMargin = dp(10.0f);
        linearLayout4.addView(button2, layoutParams2);
        LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams3.topMargin = dp(10.0f);
        linearLayout3.addView(linearLayout4, layoutParams3);
        LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(0, -1, 1.0f);
        layoutParams4.leftMargin = dp(16.0f);
        linearLayout.addView(linearLayout3, layoutParams4);
        fillPreview(this.previewBox, TouchControls.scheme(context));
        return linearLayout;
    }

    /* renamed from: lambda$buildSchemeTab$6$ru-stalker-anomaly-ControlsPanel, reason: not valid java name */
    /* synthetic */ void m101lambda$buildSchemeTab$6$rustalkeranomalyControlsPanel(TextView textView, View view) {
        confirm(textView, "СБРОСИТЬ", new Runnable() { // from class: ru.stalker.anomaly.ControlsPanel$$ExternalSyntheticLambda23
            @Override // java.lang.Runnable
            public final void run() {
                ControlsPanel.this.m100lambda$buildSchemeTab$5$rustalkeranomalyControlsPanel();
            }
        });
    }

    /* renamed from: lambda$buildSchemeTab$5$ru-stalker-anomaly-ControlsPanel, reason: not valid java name */
    /* synthetic */ void m100lambda$buildSchemeTab$5$rustalkeranomalyControlsPanel() {
        int i = 0;
        while (i < 2) {
            File baseFile = TouchControls.layoutFile(getContext(), TouchControls.scheme(getContext()), i == 1).getBaseFile();
            if (i == 0 || baseFile.getName().endsWith("_gs.txt")) {
                baseFile.delete();
            }
            i++;
        }
        refreshPreviews();
        this.host.schemeChanged();
    }

    /* renamed from: lambda$buildSchemeTab$7$ru-stalker-anomaly-ControlsPanel, reason: not valid java name */
    /* synthetic */ void m102lambda$buildSchemeTab$7$rustalkeranomalyControlsPanel(View view) {
        this.host.editLayout(false);
    }

    private LinearLayout card(final int i, int i2) {
        final ControlsPanel controlsPanel;
        Context context = getContext();
        LinearLayout linearLayout = new LinearLayout(context);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        linearLayout.setPadding(dp(9.0f), 0, dp(10.0f), 0);
        linearLayout.setClickable(true);
        float max = Math.max(34, i2 - 18);
        int round = Math.round(this.aspect * max);
        FrameLayout frameLayout = new FrameLayout(context);
        rounded(frameLayout, dp(4.0f), 1206708186);
        frameLayout.setBackgroundColor(150994943);
        frameLayout.addView(new TouchControls(context, 1.0f, 1.0f, 0.95f, false, i, true), new FrameLayout.LayoutParams(-1, -1));
        linearLayout.addView(frameLayout, new LinearLayout.LayoutParams(dp(round), dp(max)));
        LinearLayout linearLayout2 = new LinearLayout(context);
        linearLayout2.setOrientation(1);
        linearLayout2.setPadding(dp(12.0f), 0, 0, 0);
        TextView text = text(TouchControls.SCHEME_NAMES[i].toUpperCase(new Locale("ru")), COND, 15.5f, TEXT, 0.14f);
        LinearLayout linearLayout3 = new LinearLayout(context);
        linearLayout3.setOrientation(0);
        linearLayout3.setGravity(16);
        linearLayout3.addView(text);
        if (i == 1) {
            controlsPanel = this;
            TextView text2 = controlsPanel.text("ПО УМОЛЧ.", MONO, 8.0f, ACC, 0.1f);
            text2.setPadding(controlsPanel.dp(8.0f), 0, 0, 0);
            linearLayout3.addView(text2);
        } else {
            controlsPanel = this;
        }
        linearLayout2.addView(linearLayout3);
        TextView text3 = controlsPanel.text(TouchControls.SCHEME_NOTES[i], Typeface.DEFAULT, 11.5f, DIM, 0.0f);
        text3.setMaxLines(2);
        text3.setEllipsize(TextUtils.TruncateAt.END);
        text3.setPadding(0, controlsPanel.dp(3.0f), 0, 0);
        linearLayout2.addView(text3);
        linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(0, -2, 1.0f));
        linearLayout.setTag(text);
        linearLayout.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ControlsPanel$$ExternalSyntheticLambda3
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ControlsPanel.this.m110lambda$card$8$rustalkeranomalyControlsPanel(i, view);
            }
        });
        return linearLayout;
    }

    /* renamed from: lambda$card$8$ru-stalker-anomaly-ControlsPanel, reason: not valid java name */
    /* synthetic */ void m110lambda$card$8$rustalkeranomalyControlsPanel(int i, View view) {
        selectScheme(i);
    }

    private void styleCard(int i, boolean z) {
        LinearLayout linearLayout = this.cards.get(i);
        int i2 = TouchControls.SCHEME_COLORS[i];
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setCornerRadius(dp(8.0f));
        gradientDrawable.setColor(z ? tint(i2) : CARD);
        gradientDrawable.setStroke(dp(z ? 1.5f : 1.0f), z ? i2 : LINE);
        linearLayout.setBackground(gradientDrawable);
        ((TextView) linearLayout.getTag()).setTextColor(z ? lighten(i2) : TEXT);
    }

    private void selectScheme(int i) {
        if (i == TouchControls.scheme(getContext())) {
            return;
        }
        TouchControls.setScheme(getContext(), i);
        int i2 = 0;
        while (i2 < this.cards.size()) {
            styleCard(i2, i2 == i);
            i2++;
        }
        this.tuneView = null;
        refreshPreviews();
        this.host.schemeChanged();
    }

    private void refreshPreviews() {
        int scheme = TouchControls.scheme(getContext());
        FrameLayout frameLayout = this.previewBox;
        if (frameLayout != null) {
            fillPreview(frameLayout, scheme);
        }
        FrameLayout frameLayout2 = this.tunePreview;
        if (frameLayout2 != null) {
            fillPreview(frameLayout2, scheme);
        }
    }

    private void fillPreview(FrameLayout frameLayout, int i) {
        frameLayout.removeAllViews();
        View backdrop = backdrop(false);
        if (backdrop != null) {
            frameLayout.addView(backdrop, new FrameLayout.LayoutParams(-1, -1));
        }
        frameLayout.addView(new TouchControls(getContext(), 1.0f, this.prefs.getInt("btn_scale", 100) / 100.0f, Math.max(0.35f, this.prefs.getInt("btn_alpha", 55) / 100.0f), false, i, true), new FrameLayout.LayoutParams(-1, -1));
    }

    private View buildTuneTab() {
        int i;
        Context context = getContext();
        LinearLayout linearLayout = new LinearLayout(context);
        linearLayout.setOrientation(0);
        ScrollView scrollView = new ScrollView(context);
        scrollView.setVerticalScrollBarEnabled(false);
        LinearLayout linearLayout2 = new LinearLayout(context);
        linearLayout2.setOrientation(0);
        int i2 = this.wdp >= 980.0f ? 3 : 2;
        ArrayList arrayList = new ArrayList();
        arrayList.add(groupLook());
        arrayList.add(groupGyro());
        arrayList.add(groupAssist());
        arrayList.add(groupButtons());
        arrayList.add(groupMove());
        View groupFeatures = groupFeatures();
        if (groupFeatures != null) {
            arrayList.add(groupFeatures);
        }
        LinearLayout[] linearLayoutArr = new LinearLayout[i2];
        int i3 = 0;
        while (true) {
            i = -2;
            if (i3 >= i2) {
                break;
            }
            LinearLayout linearLayout3 = new LinearLayout(context);
            linearLayoutArr[i3] = linearLayout3;
            linearLayout3.setOrientation(1);
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, -2, 1.0f);
            if (i3 > 0) {
                layoutParams.leftMargin = dp(10.0f);
            }
            linearLayout2.addView(linearLayoutArr[i3], layoutParams);
            i3++;
        }
        int[] iArr = i2 == 3 ? new int[]{0, 0, 1, 1, 2, 2} : new int[]{0, 0, 0, 1, 1, 1};
        int i4 = 0;
        while (i4 < arrayList.size()) {
            LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, i);
            LinearLayout linearLayout4 = linearLayoutArr[iArr[Math.min(i4, iArr.length - 1)]];
            if (linearLayout4.getChildCount() > 0) {
                layoutParams2.topMargin = dp(10.0f);
            }
            linearLayout4.addView((View) arrayList.get(i4), layoutParams2);
            i4++;
            i = -2;
        }
        scrollView.addView(linearLayout2);
        linearLayout.addView(scrollView, new LinearLayout.LayoutParams(0, -1, 1.0f));
        LinearLayout linearLayout5 = new LinearLayout(context);
        linearLayout5.setOrientation(1);
        AspectFrame aspectFrame = new AspectFrame(context, this.aspect);
        this.tunePreview = aspectFrame;
        rounded(aspectFrame, dp(8.0f), 955049946);
        linearLayout5.addView(this.tunePreview, new LinearLayout.LayoutParams(-1, -2));
        String concat = "МЕНЯЕТСЯ СРАЗУ — ВИДНО НА ПРИМЕРКЕ".concat(this.inGame ? " И В ИГРЕ" : "");
        Typeface typeface = MONO;
        TextView text = text(concat, typeface, 9.0f, CAP, 0.12f);
        text.setPadding(0, dp(7.0f), 0, dp(8.0f));
        linearLayout5.addView(text);
        LinearLayout group = group("ЕЩЁ", null);
        if (this.inGame) {
            TextView button = button("СНИМОК БЕЗ КНОПОК", false);
            button.setGravity(16);
            button.setTextColor(ACC);
            button.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ControlsPanel$$ExternalSyntheticLambda17
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    ControlsPanel.this.m109lambda$buildTuneTab$9$rustalkeranomalyControlsPanel(view);
                }
            });
            group.addView(button, rowLp(36));
        }
        TextView button2 = button("ГЕЙМПАД И КЛАВИШИ", false);
        button2.setGravity(16);
        button2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ControlsPanel$$ExternalSyntheticLambda18
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ControlsPanel.this.m103lambda$buildTuneTab$10$rustalkeranomalyControlsPanel(view);
            }
        });
        group.addView(button2, rowLp(36));
        TextView button3 = button("КНОПКИ НА ЭКРАНЕ", false);
        button3.setGravity(16);
        button3.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ControlsPanel$$ExternalSyntheticLambda19
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ControlsPanel.this.m104lambda$buildTuneTab$11$rustalkeranomalyControlsPanel(view);
            }
        });
        group.addView(button3, rowLp(36));
        final TextView button4 = button("СБРОСИТЬ НАСТРОЙКИ", false);
        button4.setGravity(16);
        button4.setTextColor(DIM);
        button4.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ControlsPanel$$ExternalSyntheticLambda20
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ControlsPanel.this.m105lambda$buildTuneTab$12$rustalkeranomalyControlsPanel(button4, view);
            }
        });
        group.addView(button4, rowLp(36));
        TextView button5 = button("РАСКЛАДКУ — В ФАЙЛ", false);
        button5.setGravity(16);
        button5.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ControlsPanel$$ExternalSyntheticLambda21
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ControlsPanel.this.m106lambda$buildTuneTab$13$rustalkeranomalyControlsPanel(view);
            }
        });
        group.addView(button5, rowLp(36));
        final TextView button6 = button("РАСКЛАДКУ — ИЗ ФАЙЛА", false);
        button6.setGravity(16);
        button6.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ControlsPanel$$ExternalSyntheticLambda22
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ControlsPanel.this.m108lambda$buildTuneTab$15$rustalkeranomalyControlsPanel(button6, view);
            }
        });
        group.addView(button6, rowLp(36));
        TextView text2 = text("ОДИН ФАЙЛ НА ВСЕ ИГРЫ: СОХРАНИТЕ В ОДНОЙ — ЗАГРУЗИТЕ В ДРУГОЙ", typeface, 8.5f, MUTE, 0.1f);
        text2.setPadding(0, dp(6.0f), 0, 0);
        group.addView(text2);
        linearLayout5.addView(group);
        ScrollView scrollView2 = new ScrollView(context);
        scrollView2.setVerticalScrollBarEnabled(false);
        scrollView2.addView(linearLayout5);
        LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(dp(Math.min(300.0f, Math.max(230.0f, this.wdp * 0.3f))), -1);
        layoutParams3.leftMargin = dp(14.0f);
        linearLayout.addView(scrollView2, layoutParams3);
        fillPreview(this.tunePreview, TouchControls.scheme(context));
        return linearLayout;
    }

    /* renamed from: lambda$buildTuneTab$9$ru-stalker-anomaly-ControlsPanel, reason: not valid java name */
    /* synthetic */ void m109lambda$buildTuneTab$9$rustalkeranomalyControlsPanel(View view) {
        this.host.hideUi();
    }

    /* renamed from: lambda$buildTuneTab$10$ru-stalker-anomaly-ControlsPanel, reason: not valid java name */
    /* synthetic */ void m103lambda$buildTuneTab$10$rustalkeranomalyControlsPanel(View view) {
        this.host.gamepad();
    }

    /* renamed from: lambda$buildTuneTab$11$ru-stalker-anomaly-ControlsPanel, reason: not valid java name */
    /* synthetic */ void m104lambda$buildTuneTab$11$rustalkeranomalyControlsPanel(View view) {
        this.host.editLayout(true);
    }

    /* renamed from: lambda$buildTuneTab$12$ru-stalker-anomaly-ControlsPanel, reason: not valid java name */
    /* synthetic */ void m105lambda$buildTuneTab$12$rustalkeranomalyControlsPanel(TextView textView, View view) {
        confirm(textView, "СБРОСИТЬ НАСТРОЙКИ", new Runnable() { // from class: ru.stalker.anomaly.ControlsPanel$$ExternalSyntheticLambda14
            @Override // java.lang.Runnable
            public final void run() {
                ControlsPanel.this.resetSettings();
            }
        });
    }

    /* renamed from: lambda$buildTuneTab$13$ru-stalker-anomaly-ControlsPanel, reason: not valid java name */
    /* synthetic */ void m106lambda$buildTuneTab$13$rustalkeranomalyControlsPanel(View view) {
        say(LayoutFile.save(getContext()));
    }

    /* renamed from: lambda$buildTuneTab$15$ru-stalker-anomaly-ControlsPanel, reason: not valid java name */
    /* synthetic */ void m108lambda$buildTuneTab$15$rustalkeranomalyControlsPanel(TextView textView, View view) {
        if (LayoutFile.exists(getContext())) {
            confirm(textView, "РАСКЛАДКУ — ИЗ ФАЙЛА", new Runnable() { // from class: ru.stalker.anomaly.ControlsPanel$$ExternalSyntheticLambda6
                @Override // java.lang.Runnable
                public final void run() {
                    ControlsPanel.this.m107lambda$buildTuneTab$14$rustalkeranomalyControlsPanel();
                }
            });
        } else {
            say(LayoutFile.load(getContext()));
        }
    }

    /* renamed from: lambda$buildTuneTab$14$ru-stalker-anomaly-ControlsPanel, reason: not valid java name */
    /* synthetic */ void m107lambda$buildTuneTab$14$rustalkeranomalyControlsPanel() {
        say(LayoutFile.load(getContext()));
        this.schemeView = null;
        this.tuneView = null;
        showTab(1);
        this.host.settingsChanged();
        this.host.schemeChanged();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void resetSettings() {
        SharedPreferences.Editor edit = this.prefs.edit();
        for (String str : RESET_KEYS) {
            edit.remove(str);
        }
        edit.commit();
        this.tuneView = null;
        showTab(1);
        changed(true);
    }

    private void changed(boolean z) {
        this.host.settingsChanged();
        if (z) {
            refreshPreviews();
        }
    }

    private View groupLook() {
        LinearLayout group = group("ОБЗОР", null);
        group.addView(slider("Чувствительность", "look_sens", 10, 300, 100, "%", false));
        group.addView(slider("Плавность", "look_smooth", 0, 100, 50, "%", false));
        group.addView(switchRow("Огонь поворачивает камеру", "fire_look", true));
        return group;
    }

    private View groupGyro() {
        ControlsPanel controlsPanel;
        LinearLayout group = group("ГИРОСКОП", "gyro_on");
        if (AimSettings.hasGyro(getContext())) {
            controlsPanel = this;
        } else {
            controlsPanel = this;
            group.addView(controlsPanel.text("В ЭТОМ ТЕЛЕФОНЕ НЕТ ДАТЧИКА ГИРОСКОПА — ПОВОРОТ ТЕЛЕФОНОМ НЕ СРАБОТАЕТ", MONO, 8.5f, MUTE, 0.1f));
        }
        group.addView(segment(new String[]{"В ПРИЦЕЛЕ", "ВСЕГДА"}, controlsPanel.prefs.getInt("gyro_mode", 1) != 2 ? 0 : 1, new IntCb() { // from class: ru.stalker.anomaly.ControlsPanel$$ExternalSyntheticLambda0
            @Override // ru.stalker.anomaly.ControlsPanel.IntCb
            public final void on(int i) {
                ControlsPanel.this.m112lambda$groupGyro$16$rustalkeranomalyControlsPanel(i);
            }
        }));
        group.addView(controlsPanel.slider("Чувствительность", "gyro_sens", 10, 300, 100, "%", false));
        group.addView(switchRow("Инверсия по вертикали", "gyro_inv_y", false));
        return group;
    }

    /* renamed from: lambda$groupGyro$16$ru-stalker-anomaly-ControlsPanel, reason: not valid java name */
    /* synthetic */ void m112lambda$groupGyro$16$rustalkeranomalyControlsPanel(int i) {
        this.prefs.edit().putInt("gyro_mode", i == 1 ? 2 : 1).commit();
        changed(false);
    }

    private View groupAssist() {
        LinearLayout group = group("ПОМОЩЬ В НАВЕДЕНИИ", "assist_on");
        group.addView(slider("Сила", "assist_str", 10, 100, 60, "%", false));
        return group;
    }

    private View groupButtons() {
        LinearLayout group = group("КНОПКИ", null);
        group.addView(slider("Размер", "btn_scale", 60, 160, 100, "%", true));
        group.addView(slider("Непрозрачность", "btn_alpha", 15, 100, 55, "%", true));
        group.addView(switchRow("Джойстик на месте", "joy_static", false));
        group.addView(switchRow("«Действие» всегда видно", "action_always", false));
        group.addView(switchRow("Отклик вибрацией", "vibro", false));
        return group;
    }

    private View groupMove() {
        LinearLayout group = group("СТРЕЛЬБА И ДВИЖЕНИЕ", null);
        group.addView(switchRow("Стрельба удержанием", "hold_refire", true));
        group.addView(switchRow("Бег от края джойстика", "edge_sprint", true));
        group.addView(switchRow("Значок бега над джойстиком", "run_lock_icon", true));
        group.addView(slider("Длина оттяжки для бега", "edge_sprint_len", 110, 220, 145, "%", false));
        group.addView(switchRow("Наклоны без удержания", "lean_toggle", false));
        group.addView(switchRow("Прицел удержанием", "aim_hold", false));
        group.addView(switchRow("Вид от третьего лица", "third_person", false));
        return group;
    }

    private View groupFeatures() {
        String[][] strArr;
        int scheme = TouchControls.scheme(getContext());
        if (scheme == 2) {
            strArr = new String[][]{new String[]{"Огонь знает цель", "f_shturm_target"}, new String[]{"Ствол назад после гранаты", "f_shturm_return"}, new String[]{"Перезарядка по карточке", "f_shturm_card"}};
        } else if (scheme == 3) {
            strArr = new String[][]{new String[]{"Тает в покое", "f_prizrak_fade"}, new String[]{"Наклон телефоном", "f_prizrak_tilt"}, new String[]{"Шторка снаряжения", "f_prizrak_curtain"}};
        } else {
            if (scheme != 4) {
                return null;
            }
            strArr = new String[][]{new String[]{"Выстрел на отпускание", "f_strelok_release"}, new String[]{"Дальномер", "f_strelok_range"}, new String[]{"Тихий шаг в прицеле", "f_strelok_walk"}, new String[]{"Гироскоп в прицеле", "f_strelok_gyro"}};
        }
        int i = TouchControls.SCHEME_COLORS[scheme];
        LinearLayout group = group("ФИШКИ «" + TouchControls.SCHEME_NAMES[scheme].toUpperCase(new Locale("ru")) + "»", null);
        ((GradientDrawable) group.getBackground()).setStroke(dp(1.0f), (16777215 & i) | (-1946157056));
        ((TextView) group.getChildAt(0)).setTextColor(lighten(i));
        for (String[] strArr2 : strArr) {
            group.addView(switchRow(strArr2[0], strArr2[1], true));
        }
        return group;
    }

    private LinearLayout group(String str, final String str2) {
        LinearLayout linearLayout = new LinearLayout(getContext());
        linearLayout.setOrientation(1);
        linearLayout.setPadding(dp(13.0f), dp(10.0f), dp(13.0f), dp(10.0f));
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setCornerRadius(dp(8.0f));
        gradientDrawable.setColor(CARD);
        gradientDrawable.setStroke(dp(1.0f), 535619546);
        linearLayout.setBackground(gradientDrawable);
        View text = text(str, MONO, 9.5f, CAP, 0.2f);
        if (str2 == null) {
            linearLayout.addView(text);
            return linearLayout;
        }
        LinearLayout linearLayout2 = new LinearLayout(getContext());
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        linearLayout2.addView(text, new LinearLayout.LayoutParams(0, -2, 1.0f));
        SwitchV switchV = new SwitchV(getContext(), this.prefs.getBoolean(str2, false));
        switchV.listener = new BoolCb() { // from class: ru.stalker.anomaly.ControlsPanel$$ExternalSyntheticLambda2
            @Override // ru.stalker.anomaly.ControlsPanel.BoolCb
            public final void on(boolean z) {
                ControlsPanel.this.m111lambda$group$17$rustalkeranomalyControlsPanel(str2, z);
            }
        };
        linearLayout2.addView(switchV, new LinearLayout.LayoutParams(dp(38.0f), dp(22.0f)));
        linearLayout.addView(linearLayout2);
        return linearLayout;
    }

    /* renamed from: lambda$group$17$ru-stalker-anomaly-ControlsPanel, reason: not valid java name */
    /* synthetic */ void m111lambda$group$17$rustalkeranomalyControlsPanel(String str, boolean z) {
        this.prefs.edit().putBoolean(str, z).commit();
        changed(false);
    }

    private View switchRow(String str, final String str2, boolean z) {
        LinearLayout linearLayout = new LinearLayout(getContext());
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        linearLayout.setPadding(0, dp(7.0f), 0, 0);
        linearLayout.addView(text(str, Typeface.DEFAULT, 13.5f, TEXT, 0.0f), new LinearLayout.LayoutParams(0, -2, 1.0f));
        final SwitchV switchV = new SwitchV(getContext(), this.prefs.getBoolean(str2, z));
        switchV.listener = new BoolCb() { // from class: ru.stalker.anomaly.ControlsPanel$$ExternalSyntheticLambda12
            @Override // ru.stalker.anomaly.ControlsPanel.BoolCb
            public final void on(boolean z2) {
                ControlsPanel.this.m117lambda$switchRow$18$rustalkeranomalyControlsPanel(str2, z2);
            }
        };
        linearLayout.addView(switchV, new LinearLayout.LayoutParams(dp(38.0f), dp(22.0f)));
        linearLayout.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ControlsPanel$$ExternalSyntheticLambda13
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ControlsPanel.SwitchV.this.toggle();
            }
        });
        return linearLayout;
    }

    /* renamed from: lambda$switchRow$18$ru-stalker-anomaly-ControlsPanel, reason: not valid java name */
    /* synthetic */ void m117lambda$switchRow$18$rustalkeranomalyControlsPanel(String str, boolean z) {
        this.prefs.edit().putBoolean(str, z).commit();
        changed(false);
    }

    private View slider(String str, final String str2, int i, int i2, int i3, final String str3, final boolean z) {
        LinearLayout linearLayout = new LinearLayout(getContext());
        linearLayout.setOrientation(1);
        linearLayout.setPadding(0, dp(7.0f), 0, 0);
        LinearLayout linearLayout2 = new LinearLayout(getContext());
        linearLayout2.setOrientation(0);
        linearLayout2.addView(text(str, Typeface.DEFAULT, 13.5f, TEXT, 0.0f), new LinearLayout.LayoutParams(0, -2, 1.0f));
        int max = Math.max(i, Math.min(i2, this.prefs.getInt(str2, i3)));
        final TextView text = text(max + str3, MONO, 11.5f, ACC, 0.0f);
        linearLayout2.addView(text);
        linearLayout.addView(linearLayout2);
        SliderV sliderV = new SliderV(getContext(), i, i2, max);
        sliderV.listener = new SlideCb() { // from class: ru.stalker.anomaly.ControlsPanel$$ExternalSyntheticLambda15
            @Override // ru.stalker.anomaly.ControlsPanel.SlideCb
            public final void on(int i4, boolean z2) {
                ControlsPanel.this.m116lambda$slider$20$rustalkeranomalyControlsPanel(text, str3, str2, z, i4, z2);
            }
        };
        linearLayout.addView(sliderV, new LinearLayout.LayoutParams(-1, dp(24.0f)));
        return linearLayout;
    }

    /* renamed from: lambda$slider$20$ru-stalker-anomaly-ControlsPanel, reason: not valid java name */
    /* synthetic */ void m116lambda$slider$20$rustalkeranomalyControlsPanel(TextView textView, String str, String str2, boolean z, int i, boolean z2) {
        textView.setText(i + str);
        if (z2) {
            this.prefs.edit().putInt(str2, i).commit();
            changed(z);
        }
    }

    private View segment(String[] strArr, int i, final IntCb intCb) {
        LinearLayout linearLayout = new LinearLayout(getContext());
        linearLayout.setOrientation(0);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setCornerRadius(dp(6.0f));
        gradientDrawable.setStroke(dp(1.0f), 1038936026);
        linearLayout.setBackground(gradientDrawable);
        linearLayout.setPadding(dp(1.0f), dp(1.0f), dp(1.0f), dp(1.0f));
        final TextView[] textViewArr = new TextView[strArr.length];
        final int i2 = 0;
        while (i2 < strArr.length) {
            TextView text = text(strArr[i2], COND, 11.5f, DIM, 0.12f);
            text.setGravity(17);
            textViewArr[i2] = text;
            text.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ControlsPanel$$ExternalSyntheticLambda1
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    ControlsPanel.this.m115lambda$segment$21$rustalkeranomalyControlsPanel(textViewArr, i2, intCb, view);
                }
            });
            linearLayout.addView(text, new LinearLayout.LayoutParams(0, dp(28.0f), 1.0f));
            styleSeg(text, i2 == i);
            i2++;
        }
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.topMargin = dp(8.0f);
        linearLayout.setLayoutParams(layoutParams);
        return linearLayout;
    }

    /* renamed from: lambda$segment$21$ru-stalker-anomaly-ControlsPanel, reason: not valid java name */
    /* synthetic */ void m115lambda$segment$21$rustalkeranomalyControlsPanel(TextView[] textViewArr, int i, IntCb intCb, View view) {
        int i2 = 0;
        while (i2 < textViewArr.length) {
            styleSeg(textViewArr[i2], i2 == i);
            i2++;
        }
        intCb.on(i);
    }

    private void styleSeg(TextView textView, boolean z) {
        textView.setTextColor(z ? TEXT : DIM);
        textView.setBackground(z ? new UnderlineDrawable(786006071, ACC, dp(2.0f)) : null);
    }

    private TextView text(String str, Typeface typeface, float f, int i, float f2) {
        TextView textView = new TextView(getContext());
        textView.setText(str);
        textView.setTypeface(typeface);
        textView.setTextSize(f);
        textView.setTextColor(i);
        textView.setLetterSpacing(f2);
        textView.setIncludeFontPadding(false);
        return textView;
    }

    private TextView tab(String str) {
        TextView text = text(str, COND, 13.5f, MUTE, 0.18f);
        text.setPadding(dp(2.0f), dp(10.0f), dp(2.0f), dp(10.0f));
        text.setClickable(true);
        return text;
    }

    private void styleTab(TextView textView, boolean z) {
        textView.setTextColor(z ? TEXT : MUTE);
        textView.setBackground(z ? new UnderlineDrawable(0, ACC, dp(2.0f)) : null);
    }

    private TextView button(String str, boolean z) {
        TextView text = text(str, COND, 12.5f, z ? INK : TEXT, 0.16f);
        text.setGravity(17);
        text.setPadding(dp(z ? 20.0f : 16.0f), 0, dp(z ? 20.0f : 16.0f), 0);
        text.setMinHeight(dp(36.0f));
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setCornerRadius(dp(6.0f));
        gradientDrawable.setColor(z ? ACC : -1727000562);
        if (!z) {
            gradientDrawable.setStroke(dp(1.0f), 1307371482);
        }
        text.setBackground(gradientDrawable);
        text.setClickable(true);
        return text;
    }

    private LinearLayout.LayoutParams rowLp(int i) {
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, dp(i));
        layoutParams.topMargin = dp(8.0f);
        return layoutParams;
    }

    private void say(String str) {
        Toast.makeText(getContext(), str, 1).show();
    }

    private void confirm(final TextView textView, final String str, Runnable runnable) {
        if (Boolean.TRUE.equals(textView.getTag())) {
            textView.setTag(null);
            textView.setText(str);
            runnable.run();
        } else {
            textView.setTag(Boolean.TRUE);
            textView.setText("ТОЧНО? ЕЩЁ РАЗ");
            textView.postDelayed(new Runnable() { // from class: ru.stalker.anomaly.ControlsPanel$$ExternalSyntheticLambda16
                @Override // java.lang.Runnable
                public final void run() {
                    ControlsPanel.lambda$confirm$22(textView, str);
                }
            }, 3000L);
        }
    }

    static /* synthetic */ void lambda$confirm$22(TextView textView, String str) {
        textView.setTag(null);
        textView.setText(str);
    }

    private void rounded(View view, final int i, int i2) {
        view.setOutlineProvider(new ViewOutlineProvider() { // from class: ru.stalker.anomaly.ControlsPanel.1
            @Override // android.view.ViewOutlineProvider
            public void getOutline(View view2, Outline outline) {
                outline.setRoundRect(0, 0, view2.getWidth(), view2.getHeight(), i);
            }
        });
        view.setClipToOutline(true);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setCornerRadius(i);
        gradientDrawable.setStroke(dp(1.0f), i2);
        view.setForeground(gradientDrawable);
    }

    private static int tint(int i) {
        return Math.round((((i & 255) - 12) * 0.16f) + 12.0f) | (Math.round(((((i >> 16) & 255) - 14) * 0.16f) + 14.0f) << 16) | (-671088640) | (Math.round(((((i >> 8) & 255) - 14) * 0.16f) + 14.0f) << 8);
    }

    private static int lighten(int i) {
        int i2 = (i >> 16) & 255;
        int i3 = (i >> 8) & 255;
        int i4 = i & 255;
        return Math.min(255, i4 + ((255 - i4) / 5)) | (Math.min(255, i2 + ((255 - i2) / 5)) << 16) | (-16777216) | (Math.min(255, i3 + ((255 - i3) / 5)) << 8);
    }

    private int dp(float f) {
        return Math.round(TypedValue.applyDimension(1, f, getResources().getDisplayMetrics()));
    }

    private static final class AspectFrame extends FrameLayout {
        private final float aspect;

        AspectFrame(Context context, float f) {
            super(context);
            this.aspect = f;
        }

        @Override // android.widget.FrameLayout, android.view.View
        protected void onMeasure(int i, int i2) {
            int size = View.MeasureSpec.getSize(i);
            int round = Math.round(size / this.aspect);
            if (View.MeasureSpec.getMode(i2) != 0 && round > View.MeasureSpec.getSize(i2)) {
                round = View.MeasureSpec.getSize(i2);
                size = Math.round(round * this.aspect);
            }
            super.onMeasure(View.MeasureSpec.makeMeasureSpec(size, 1073741824), View.MeasureSpec.makeMeasureSpec(round, 1073741824));
        }
    }

    private static final class UnderlineDrawable extends Drawable {
        private final int fill;
        private final int h;
        private final int line;
        private final Paint p = new Paint(1);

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

        UnderlineDrawable(int i, int i2, int i3) {
            this.fill = i;
            this.line = i2;
            this.h = i3;
        }

        @Override // android.graphics.drawable.Drawable
        public void draw(Canvas canvas) {
            Rect bounds = getBounds();
            int i = this.fill;
            if ((i >>> 24) != 0) {
                this.p.setColor(i);
                canvas.drawRect(bounds, this.p);
            }
            this.p.setColor(this.line);
            canvas.drawRect(bounds.left, bounds.bottom - this.h, bounds.right, bounds.bottom, this.p);
        }
    }

    private static final class MoveIcon extends Drawable {
        private final Paint p;
        private final int s;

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

        MoveIcon(int i) {
            Paint paint = new Paint(1);
            this.p = paint;
            this.s = i;
            setBounds(0, 0, i, i);
            paint.setStyle(Paint.Style.STROKE);
            paint.setStrokeWidth(i * 0.09f);
            paint.setColor(ControlsPanel.ACC);
        }

        @Override // android.graphics.drawable.Drawable
        public int getIntrinsicWidth() {
            return this.s;
        }

        @Override // android.graphics.drawable.Drawable
        public int getIntrinsicHeight() {
            return this.s;
        }

        @Override // android.graphics.drawable.Drawable
        public void draw(Canvas canvas) {
            int i = this.s;
            float f = i / 2.0f;
            float f2 = i * 0.06f;
            float f3 = i * 0.18f;
            canvas.drawLine(f, f2, f, i - f2, this.p);
            canvas.drawLine(f2, f, this.s - f2, f, this.p);
            float f4 = f - f3;
            float f5 = f2 + f3;
            canvas.drawLine(f, f2, f4, f5, this.p);
            float f6 = f + f3;
            canvas.drawLine(f, f2, f6, f5, this.p);
            int i2 = this.s;
            canvas.drawLine(f, i2 - f2, f4, (i2 - f2) - f3, this.p);
            int i3 = this.s;
            canvas.drawLine(f, i3 - f2, f6, (i3 - f2) - f3, this.p);
            canvas.drawLine(f2, f, f5, f4, this.p);
            canvas.drawLine(f2, f, f5, f6, this.p);
            int i4 = this.s;
            canvas.drawLine(i4 - f2, f, (i4 - f2) - f3, f4, this.p);
            int i5 = this.s;
            canvas.drawLine(i5 - f2, f, (i5 - f2) - f3, f6, this.p);
        }
    }

    static final class SwitchV extends View {
        BoolCb listener;
        private boolean on;
        private final Paint p;
        private final RectF r;

        SwitchV(Context context, boolean z) {
            super(context);
            this.p = new Paint(1);
            this.r = new RectF();
            this.on = z;
            setClickable(true);
            setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ControlsPanel$SwitchV$$ExternalSyntheticLambda0
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    ControlsPanel.SwitchV.this.m118lambda$new$0$rustalkeranomalyControlsPanel$SwitchV(view);
                }
            });
        }

        /* renamed from: lambda$new$0$ru-stalker-anomaly-ControlsPanel$SwitchV, reason: not valid java name */
        /* synthetic */ void m118lambda$new$0$rustalkeranomalyControlsPanel$SwitchV(View view) {
            toggle();
        }

        /* JADX INFO: Access modifiers changed from: package-private */
        public void toggle() {
            this.on = !this.on;
            invalidate();
            BoolCb boolCb = this.listener;
            if (boolCb != null) {
                boolCb.on(this.on);
            }
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float width = getWidth();
            float height = getHeight();
            float f = getResources().getDisplayMetrics().density;
            float f2 = 0.5f * f;
            this.r.set(f2, f2, width - f2, height - f2);
            this.p.setStyle(Paint.Style.FILL);
            Paint paint = this.p;
            boolean z = this.on;
            int i = ControlsPanel.ACC;
            paint.setColor(z ? ControlsPanel.ACC : 0);
            float f3 = height / 2.0f;
            canvas.drawRoundRect(this.r, f3, f3, this.p);
            this.p.setStyle(Paint.Style.STROKE);
            this.p.setStrokeWidth(f);
            Paint paint2 = this.p;
            if (!this.on) {
                i = 1391257562;
            }
            paint2.setColor(i);
            canvas.drawRoundRect(this.r, f3, f3, this.p);
            this.p.setStyle(Paint.Style.FILL);
            this.p.setColor(this.on ? ControlsPanel.INK : ControlsPanel.MUTE);
            canvas.drawCircle(this.on ? width - f3 : f3, f3, f3 - (f * 4.0f), this.p);
        }
    }

    static final class SliderV extends View {
        SlideCb listener;
        private final int max;
        private final int min;
        private final Paint p;
        private int value;

        SliderV(Context context, int i, int i2, int i3) {
            super(context);
            this.p = new Paint(1);
            this.min = i;
            this.max = i2;
            this.value = i3;
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float f = getResources().getDisplayMetrics().density;
            float f2 = f * 9.0f;
            float width = getWidth() - (f2 * 2.0f);
            float height = getHeight() / 2.0f;
            int i = this.value;
            int i2 = this.min;
            float f3 = f2 + (((i - i2) / (this.max - i2)) * width);
            this.p.setStyle(Paint.Style.FILL);
            this.p.setColor(703391706);
            float f4 = f * 2.0f;
            float f5 = height - f4;
            float f6 = height + f4;
            canvas.drawRoundRect(f2, f5, f2 + width, f6, f4, f4, this.p);
            this.p.setColor(ControlsPanel.ACC);
            canvas.drawRoundRect(f2, f5, f3, f6, f4, f4, this.p);
            this.p.setColor(ControlsPanel.TEXT);
            canvas.drawCircle(f3, height, 8.0f * f, this.p);
            this.p.setStyle(Paint.Style.STROKE);
            this.p.setStrokeWidth(3.0f * f);
            this.p.setColor(ControlsPanel.ACC);
            canvas.drawCircle(f3, height, f * 6.5f, this.p);
        }

        @Override // android.view.View
        public boolean onTouchEvent(MotionEvent motionEvent) {
            float f = getResources().getDisplayMetrics().density * 9.0f;
            float width = getWidth() - (2.0f * f);
            int actionMasked = motionEvent.getActionMasked();
            if (actionMasked == 0) {
                getParent().requestDisallowInterceptTouchEvent(true);
            }
            float max = Math.max(0.0f, Math.min(1.0f, (motionEvent.getX() - f) / width));
            int round = Math.round(this.min + (max * (this.max - r0)));
            boolean z = actionMasked == 1 || actionMasked == 3;
            if (round != this.value || z) {
                this.value = round;
                invalidate();
                SlideCb slideCb = this.listener;
                if (slideCb != null) {
                    slideCb.on(round, z);
                }
            }
            return true;
        }
    }
}
