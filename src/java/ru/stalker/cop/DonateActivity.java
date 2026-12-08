package ru.stalker.cop;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.ColorMatrix;
import android.graphics.ColorMatrixColorFilter;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.RadialGradient;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.text.Editable;
import android.text.InputFilter;
import android.text.TextPaint;
import android.text.TextWatcher;
import android.util.TypedValue;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import android.view.Window;
import android.view.WindowInsets;
import android.view.WindowInsetsController;
import android.view.WindowManager;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import java.io.File;
import java.util.Locale;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.LinkedBlockingQueue;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;
import org.json.JSONArray;
import org.json.JSONObject;
import ru.stalker.cop.ShopApi;
import ru.stalker.hub.Skin;

/* loaded from: classes.dex */
public class DonateActivity extends Activity {
    static final int AMBER = -1002168;
    static final int BONE = -1186874;
    static final int BRASS = -3562918;
    static final int DIM_BONE = -5003122;
    private static final int REQ_PAY = 7;
    private LinearLayout amounts;
    private JSONObject board;
    private EditText custom;
    private TextView error;
    private LinearLayout form;
    private ScrollView formScroll;
    private Btn go;
    private float kBoard;
    private float kForm;
    private LinearLayout list;
    private JSONObject me;
    private EditText message;
    private EditText nameField;
    private int offset;
    private boolean ownName;
    private String pendingId;
    private Podium podium;
    private int refits;
    private FrameLayout root;
    private boolean showRecent;
    private TextView signLine;
    private TextView stats;
    private Btn tabRecent;
    private Btn tabTop;
    private TextView tierHint;
    static final int[] TIER = {-6641746, -11552530, -11740828, -4883201, -871885};
    private static final int[] MEDAL = {-871885, -3550246, -3110322};
    private static final float[][] MEDALLION = {new float[]{0.4943f, 0.2388f, 0.0825f}, new float[]{0.1535f, 0.391f, 0.0652f}, new float[]{0.8242f, 0.4284f, 0.062f}};
    private static final float[][] PLAQUE = {new float[]{0.397f, 0.447f, 0.593f, 0.554f}, new float[]{0.066f, 0.558f, 0.239f, 0.646f}, new float[]{0.75f, 0.579f, 0.905f, 0.673f}};
    static float K = 1.0f;
    private final ExecutorService io = quietExecutor();
    private final Handler ui = new Handler(Looper.getMainLooper());
    private int amount = 500;

    static float fitScale(Context context, float f) {
        return Math.max(0.55f, Math.min(1.0f, ((Math.min(r2.widthPixels, r2.heightPixels) / context.getResources().getDisplayMetrics().density) - 8.0f) / f));
    }

    static Intent intent(Context context, File file) {
        return new Intent(context, (Class<?>) DonateActivity.class).putExtra("shop", file == null ? null : file.getAbsolutePath());
    }

    @Override // android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        float fitScale = fitScale(this, 500.0f);
        this.kForm = fitScale;
        this.kBoard = fitScale;
        K = fitScale;
        String stringExtra = getIntent().getStringExtra("shop");
        SocialApi.init(this, stringExtra == null ? null : new File(stringExtra));
        ShopApi.wallet(this);
        build();
        load();
        loadMe();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void build() {
        K = this.kBoard;
        FrameLayout frameLayout = new FrameLayout(this);
        this.root = frameLayout;
        frameLayout.addView(Skin.backdrop(this, "cop"), match());
        this.root.addView(new Backdrop(this), match());
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(0);
        linearLayout.setPadding(px(14.0f), px(10.0f), px(14.0f), px(10.0f));
        this.root.addView(linearLayout, match());
        LinearLayout linearLayout2 = new LinearLayout(this);
        linearLayout2.setOrientation(1);
        LinearLayout linearLayout3 = new LinearLayout(this);
        linearLayout3.setOrientation(0);
        linearLayout3.setGravity(16);
        Btn btn = new Btn(this, ru.stalker.soc.R.drawable.cop__don_back, "‹  НАЗАД", 11.0f);
        btn.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.DonateActivity$$ExternalSyntheticLambda15
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                DonateActivity.this.m2011lambda$build$0$rustalkercopDonateActivity(view);
            }
        });
        linearLayout3.addView(btn, new LinearLayout.LayoutParams(px(104.0f), px(36.0f)));
        LinearLayout linearLayout4 = new LinearLayout(this);
        linearLayout4.setOrientation(1);
        linearLayout4.setPadding(px(12.0f), 0, 0, 0);
        TextView fitLine = fitLine(lbl("ДОСКА ПОДДЕРЖКИ", 25.0f, BONE, MpLobby.COND, 0.1f));
        fitLine.setShadowLayer(px(6.0f), 0.0f, px(1.0f), -436207616);
        linearLayout4.addView(fitLine);
        TextView fitLine2 = fitLine(lbl("Загружаем…", 11.0f, AMBER, MpLobby.COND, 0.14f));
        this.stats = fitLine2;
        fitLine2.setShadowLayer(px(4.0f), 0.0f, 0.0f, -436207616);
        linearLayout4.addView(this.stats);
        linearLayout3.addView(linearLayout4, new LinearLayout.LayoutParams(0, -2, 1.0f));
        linearLayout2.addView(linearLayout3);
        this.podium = new Podium(this);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, px(196.0f));
        layoutParams.topMargin = px(4.0f);
        linearLayout2.addView(this.podium, layoutParams);
        LinearLayout linearLayout5 = new LinearLayout(this);
        linearLayout5.setOrientation(0);
        this.tabTop = new Btn(this, ru.stalker.soc.R.drawable.cop__don_tab_on, "ЛУЧШИЕ", 11.5f);
        this.tabRecent = new Btn(this, ru.stalker.soc.R.drawable.cop__don_tab, "ПОСЛЕДНИЕ", 11.5f);
        this.tabTop.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.DonateActivity$$ExternalSyntheticLambda16
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                DonateActivity.this.m2012lambda$build$1$rustalkercopDonateActivity(view);
            }
        });
        this.tabRecent.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.DonateActivity$$ExternalSyntheticLambda17
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                DonateActivity.this.m2013lambda$build$2$rustalkercopDonateActivity(view);
            }
        });
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(px(128.0f), px(32.0f));
        layoutParams2.rightMargin = px(6.0f);
        linearLayout5.addView(this.tabTop, layoutParams2);
        linearLayout5.addView(this.tabRecent, new LinearLayout.LayoutParams(px(128.0f), px(32.0f)));
        linearLayout2.addView(linearLayout5);
        ScrollView scrollView = new ScrollView(this);
        scrollView.setVerticalScrollBarEnabled(false);
        LinearLayout linearLayout6 = new LinearLayout(this);
        this.list = linearLayout6;
        linearLayout6.setOrientation(1);
        scrollView.addView(this.list);
        LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-1, 0, 1.0f);
        layoutParams3.topMargin = px(6.0f);
        linearLayout2.addView(scrollView, layoutParams3);
        linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(0, -1, 0.58f));
        K = this.kForm;
        Crate crate = new Crate(this, px(12.0f));
        ScrollView scrollView2 = new ScrollView(this);
        this.formScroll = scrollView2;
        scrollView2.setVerticalScrollBarEnabled(false);
        scrollView2.setFillViewport(true);
        LinearLayout linearLayout7 = new LinearLayout(this);
        this.form = linearLayout7;
        linearLayout7.setOrientation(1);
        this.form.setGravity(16);
        scrollView2.addView(this.form);
        crate.addView(scrollView2);
        TextView fitLine3 = fitLine(lbl("ПОДДЕРЖАТЬ ПРОЕКТ", 21.0f, BONE, MpLobby.COND, 0.08f));
        fitLine3.setShadowLayer(px(5.0f), 0.0f, px(1.0f), -436207616);
        this.form.addView(fitLine3);
        TextView lbl = lbl("Каждый донат — на обновления, новые порты и серверы для сетевой игры. Имя появится на доске поддержки.", 11.5f, DIM_BONE, MpLobby.COND_REG, 0.02f);
        lbl.setSingleLine(false);
        this.form.addView(lbl);
        this.form.addView(caption("СУММА"));
        LinearLayout linearLayout8 = new LinearLayout(this);
        this.amounts = linearLayout8;
        linearLayout8.setOrientation(1);
        this.form.addView(this.amounts);
        EditText field = field("Своя сумма, ₽", 2, 6);
        this.custom = field;
        field.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: ru.stalker.cop.DonateActivity$$ExternalSyntheticLambda18
            @Override // android.view.View.OnFocusChangeListener
            public final void onFocusChange(View view, boolean z) {
                DonateActivity.this.m2014lambda$build$3$rustalkercopDonateActivity(view, z);
            }
        });
        this.custom.addTextChangedListener(new Watcher(new Runnable() { // from class: ru.stalker.cop.DonateActivity$$ExternalSyntheticLambda19
            @Override // java.lang.Runnable
            public final void run() {
                DonateActivity.this.m2015lambda$build$4$rustalkercopDonateActivity();
            }
        }));
        LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(-1, px(38.0f));
        layoutParams4.topMargin = px(6.0f);
        this.form.addView(this.custom, layoutParams4);
        this.form.addView(caption("ПОДПИСЬ НА ДОСКЕ"));
        TextView fitLine4 = fitLine(lbl("", 13.0f, AMBER, MpLobby.COND, 0.06f));
        this.signLine = fitLine4;
        fitLine4.setVisibility(8);
        this.signLine.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.DonateActivity$$ExternalSyntheticLambda20
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                DonateActivity.this.m2016lambda$build$5$rustalkercopDonateActivity(view);
            }
        });
        this.form.addView(this.signLine);
        EditText field2 = field("Как вас подписать", 8193, 24);
        this.nameField = field2;
        this.form.addView(field2, new LinearLayout.LayoutParams(-1, px(38.0f)));
        this.form.addView(caption("ПОЖЕЛАНИЕ (ПО ЖЕЛАНИЮ)"));
        EditText field3 = field("Пара слов разработчикам", 147457, 240);
        this.message = field3;
        field3.setMaxLines(3);
        this.form.addView(this.message, new LinearLayout.LayoutParams(-1, -2));
        this.tierHint = fitLine(lbl("", 11.0f, DIM_BONE, MpLobby.COND, 0.08f));
        LinearLayout.LayoutParams layoutParams5 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams5.topMargin = px(8.0f);
        this.form.addView(this.tierHint, layoutParams5);
        Btn btn2 = new Btn(this, ru.stalker.soc.R.drawable.cop__don_go, "", 19.0f);
        this.go = btn2;
        btn2.sub = "ОПЛАТА КАРТОЙ ИЛИ ЧЕРЕЗ СБП";
        this.go.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.DonateActivity$$ExternalSyntheticLambda21
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                DonateActivity.this.m2017lambda$build$6$rustalkercopDonateActivity(view);
            }
        });
        LinearLayout.LayoutParams layoutParams6 = new LinearLayout.LayoutParams(-1, px(62.0f));
        layoutParams6.topMargin = px(6.0f);
        this.form.addView(this.go, layoutParams6);
        TextView lbl2 = lbl("", 11.5f, -34212, MpLobby.COND_REG, 0.02f);
        this.error = lbl2;
        lbl2.setSingleLine(false);
        this.error.setVisibility(8);
        this.form.addView(this.error);
        buildAmounts(new int[]{100, 200, 500, 1000, 2000, 5000});
        K = this.kBoard;
        LinearLayout.LayoutParams layoutParams7 = new LinearLayout.LayoutParams(0, -1, 0.42f);
        layoutParams7.leftMargin = px(12.0f);
        linearLayout.addView(crate, layoutParams7);
        setContentView(this.root);
        hideBars();
        if (Build.VERSION.SDK_INT >= 30) {
            this.root.setOnApplyWindowInsetsListener(new View.OnApplyWindowInsetsListener() { // from class: ru.stalker.cop.DonateActivity$$ExternalSyntheticLambda22
                @Override // android.view.View.OnApplyWindowInsetsListener
                public final WindowInsets onApplyWindowInsets(View view, WindowInsets windowInsets) {
                    return DonateActivity.lambda$build$7(view, windowInsets);
                }
            });
        }
        if (this.board != null) {
            bindBoard();
        }
        refreshGo();
        bindSign();
        fitForm();
    }

    /* renamed from: lambda$build$0$ru-stalker-cop-DonateActivity, reason: not valid java name */
    /* synthetic */ void m2011lambda$build$0$rustalkercopDonateActivity(View view) {
        finish();
    }

    /* renamed from: lambda$build$1$ru-stalker-cop-DonateActivity, reason: not valid java name */
    /* synthetic */ void m2012lambda$build$1$rustalkercopDonateActivity(View view) {
        this.showRecent = false;
        bindList();
    }

    /* renamed from: lambda$build$2$ru-stalker-cop-DonateActivity, reason: not valid java name */
    /* synthetic */ void m2013lambda$build$2$rustalkercopDonateActivity(View view) {
        this.showRecent = true;
        bindList();
    }

    /* renamed from: lambda$build$3$ru-stalker-cop-DonateActivity, reason: not valid java name */
    /* synthetic */ void m2014lambda$build$3$rustalkercopDonateActivity(View view, boolean z) {
        if (z) {
            selectAmount(-1);
        }
    }

    /* renamed from: lambda$build$4$ru-stalker-cop-DonateActivity, reason: not valid java name */
    /* synthetic */ void m2015lambda$build$4$rustalkercopDonateActivity() {
        String trim = this.custom.getText().toString().trim();
        if (trim.isEmpty()) {
            return;
        }
        try {
            this.amount = Integer.parseInt(trim);
        } catch (NumberFormatException unused) {
            this.amount = 0;
        }
        refreshGo();
    }

    /* renamed from: lambda$build$5$ru-stalker-cop-DonateActivity, reason: not valid java name */
    /* synthetic */ void m2016lambda$build$5$rustalkercopDonateActivity(View view) {
        this.ownName = !this.ownName;
        bindSign();
    }

    /* renamed from: lambda$build$6$ru-stalker-cop-DonateActivity, reason: not valid java name */
    /* synthetic */ void m2017lambda$build$6$rustalkercopDonateActivity(View view) {
        donate();
    }

    static /* synthetic */ WindowInsets lambda$build$7(View view, WindowInsets windowInsets) {
        view.setPadding(0, 0, 0, windowInsets.getInsets(WindowInsets.Type.ime()).bottom);
        return windowInsets;
    }

    private void fitForm() {
        final LinearLayout linearLayout = this.form;
        linearLayout.getViewTreeObserver().addOnGlobalLayoutListener(new ViewTreeObserver.OnGlobalLayoutListener() { // from class: ru.stalker.cop.DonateActivity.1
            @Override // android.view.ViewTreeObserver.OnGlobalLayoutListener
            public void onGlobalLayout() {
                int contentHeight = DonateActivity.contentHeight((LinearLayout) linearLayout);
                int height = DonateActivity.this.formScroll.getHeight();
                if (linearLayout != DonateActivity.this.form || height <= 0 || contentHeight <= 0) {
                    return;
                }
                linearLayout.getViewTreeObserver().removeOnGlobalLayoutListener(this);
                float fitPanel = DonateActivity.fitPanel(contentHeight, height, DonateActivity.this.kForm, DonateActivity.this.kBoard);
                if (fitPanel == DonateActivity.this.kForm || DonateActivity.this.refits >= 4) {
                    return;
                }
                DonateActivity.this.refits++;
                DonateActivity.this.kForm = fitPanel;
                DonateActivity.this.build();
            }
        });
    }

    static int contentHeight(LinearLayout linearLayout) {
        int paddingTop = linearLayout.getPaddingTop() + linearLayout.getPaddingBottom();
        for (int i = 0; i < linearLayout.getChildCount(); i++) {
            View childAt = linearLayout.getChildAt(i);
            if (childAt.getVisibility() != 8) {
                LinearLayout.LayoutParams layoutParams = (LinearLayout.LayoutParams) childAt.getLayoutParams();
                paddingTop += childAt.getHeight() + layoutParams.topMargin + layoutParams.bottomMargin;
            }
        }
        return paddingTop;
    }

    static float fitPanel(int i, int i2, float f, float f2) {
        if (i > 0 && i2 > 0) {
            float f3 = (i2 * 0.97f) / i;
            if (i > i2 || f3 >= 1.04f) {
                return Math.max(0.45f, Math.min(Math.min(1.4f, f2 * 1.3f), f * f3));
            }
        }
        return f;
    }

    static TextView fitLine(final TextView textView) {
        textView.setSingleLine(true);
        textView.setMaxLines(1);
        final float textSize = textView.getTextSize();
        final Runnable runnable = new Runnable() { // from class: ru.stalker.cop.DonateActivity$$ExternalSyntheticLambda7
            @Override // java.lang.Runnable
            public final void run() {
                DonateActivity.lambda$fitLine$8(textView, textSize);
            }
        };
        textView.addOnLayoutChangeListener(new View.OnLayoutChangeListener() { // from class: ru.stalker.cop.DonateActivity$$ExternalSyntheticLambda8
            @Override // android.view.View.OnLayoutChangeListener
            public final void onLayoutChange(View view, int i, int i2, int i3, int i4, int i5, int i6, int i7, int i8) {
                DonateActivity.lambda$fitLine$9(runnable, view, i, i2, i3, i4, i5, i6, i7, i8);
            }
        });
        textView.addTextChangedListener(new Watcher(new Runnable() { // from class: ru.stalker.cop.DonateActivity$$ExternalSyntheticLambda9
            @Override // java.lang.Runnable
            public final void run() {
                textView.post(runnable);
            }
        }));
        return textView;
    }

    static /* synthetic */ void lambda$fitLine$8(TextView textView, float f) {
        float width = (textView.getWidth() - textView.getCompoundPaddingLeft()) - textView.getCompoundPaddingRight();
        if (width <= 0.0f) {
            return;
        }
        TextPaint textPaint = new TextPaint(textView.getPaint());
        textPaint.setTextSize(f);
        float measureText = textPaint.measureText(textView.getText().toString());
        if (measureText > width) {
            f = Math.max(0.45f * f, ((f * width) / measureText) * 0.97f);
        }
        if (Math.abs(f - textView.getTextSize()) > 0.5f) {
            textView.setTextSize(0, f);
        }
    }

    static /* synthetic */ void lambda$fitLine$9(Runnable runnable, View view, int i, int i2, int i3, int i4, int i5, int i6, int i7, int i8) {
        if (i3 - i != i7 - i5) {
            view.post(runnable);
        }
    }

    @Override // android.app.Activity, android.view.Window.Callback
    public void onWindowFocusChanged(boolean z) {
        super.onWindowFocusChanged(z);
        if (z) {
            hideBars();
        }
    }

    @Override // android.app.Activity
    protected void onDestroy() {
        super.onDestroy();
        this.io.shutdownNow();
    }

    private void load() {
        final int i = this.offset;
        this.io.execute(new Runnable() { // from class: ru.stalker.cop.DonateActivity$$ExternalSyntheticLambda3
            @Override // java.lang.Runnable
            public final void run() {
                DonateActivity.this.m2022lambda$load$12$rustalkercopDonateActivity(i);
            }
        });
    }

    /* renamed from: lambda$load$12$ru-stalker-cop-DonateActivity, reason: not valid java name */
    /* synthetic */ void m2022lambda$load$12$rustalkercopDonateActivity(final int i) {
        final JSONObject jSONObject = null;
        try {
            ShopApi.Reply site = SocialApi.site("donate?v=board&limit=50&offset=" + i, null);
            if (site.ok()) {
                jSONObject = site.body;
            }
        } catch (Exception unused) {
        }
        this.ui.post(new Runnable() { // from class: ru.stalker.cop.DonateActivity$$ExternalSyntheticLambda14
            @Override // java.lang.Runnable
            public final void run() {
                DonateActivity.this.m2021lambda$load$11$rustalkercopDonateActivity(jSONObject, i);
            }
        });
    }

    /* renamed from: lambda$load$11$ru-stalker-cop-DonateActivity, reason: not valid java name */
    /* synthetic */ void m2021lambda$load$11$rustalkercopDonateActivity(JSONObject jSONObject, int i) {
        JSONObject jSONObject2;
        if (isFinishing()) {
            return;
        }
        if (jSONObject == null) {
            this.stats.setText("Нет связи с сервером — доска загрузится позже");
            return;
        }
        if (i > 0 && (jSONObject2 = this.board) != null) {
            JSONArray optJSONArray = jSONObject2.optJSONArray("top");
            JSONArray optJSONArray2 = jSONObject.optJSONArray("top");
            for (int i2 = 0; optJSONArray2 != null && optJSONArray != null && i2 < optJSONArray2.length(); i2++) {
                optJSONArray.put(optJSONArray2.opt(i2));
            }
        } else {
            this.board = jSONObject;
        }
        bindBoard();
    }

    private void loadMe() {
        this.io.execute(new Runnable() { // from class: ru.stalker.cop.DonateActivity$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                DonateActivity.this.m2024lambda$loadMe$14$rustalkercopDonateActivity();
            }
        });
    }

    /* renamed from: lambda$loadMe$14$ru-stalker-cop-DonateActivity, reason: not valid java name */
    /* synthetic */ void m2024lambda$loadMe$14$rustalkercopDonateActivity() {
        final JSONObject jSONObject = null;
        try {
            ShopApi.Reply reply = SocialApi.get("me?id=" + SocialApi.id(this));
            if (reply.ok()) {
                jSONObject = reply.body.optJSONObject("profile");
            }
        } catch (Exception unused) {
        }
        this.ui.post(new Runnable() { // from class: ru.stalker.cop.DonateActivity$$ExternalSyntheticLambda2
            @Override // java.lang.Runnable
            public final void run() {
                DonateActivity.this.m2023lambda$loadMe$13$rustalkercopDonateActivity(jSONObject);
            }
        });
    }

    /* renamed from: lambda$loadMe$13$ru-stalker-cop-DonateActivity, reason: not valid java name */
    /* synthetic */ void m2023lambda$loadMe$13$rustalkercopDonateActivity(JSONObject jSONObject) {
        this.me = jSONObject;
        bindSign();
    }

    private void bindBoard() {
        JSONObject optJSONObject = this.board.optJSONObject("stats");
        countUp(optJSONObject == null ? 0 : optJSONObject.optInt("donors"));
        JSONArray optJSONArray = this.board.optJSONArray("amounts");
        if (optJSONArray != null && optJSONArray.length() > 0) {
            int length = optJSONArray.length();
            int[] iArr = new int[length];
            for (int i = 0; i < length; i++) {
                iArr[i] = optJSONArray.optInt(i);
            }
            buildAmounts(iArr);
        }
        this.podium.set(this.board.optJSONArray("top"));
        bindList();
        refreshGo();
    }

    private void countUp(final int i) {
        final long uptimeMillis = SystemClock.uptimeMillis();
        this.ui.removeCallbacksAndMessages("count");
        this.ui.postAtTime(new Runnable() { // from class: ru.stalker.cop.DonateActivity.2
            @Override // java.lang.Runnable
            public void run() {
                float min = Math.min(1.0f, (SystemClock.uptimeMillis() - uptimeMillis) / 1100.0f);
                float f = 1.0f - min;
                DonateActivity.this.stats.setText("ПОДДЕРЖАЛИ ПРОЕКТ " + Math.round(i * (1.0f - ((f * f) * f))) + " " + DonateActivity.plural(i, "СТАЛКЕР", "СТАЛКЕРА", "СТАЛКЕРОВ") + "  ·  СПАСИБО КАЖДОМУ");
                if (min < 1.0f) {
                    DonateActivity.this.ui.postAtTime(this, "count", SystemClock.uptimeMillis() + 16);
                }
            }
        }, "count", SystemClock.uptimeMillis());
    }

    private void bindList() {
        Btn btn = this.tabTop;
        boolean z = this.showRecent;
        int i = ru.stalker.soc.R.drawable.cop__don_tab_on;
        btn.setImage(z ? ru.stalker.soc.R.drawable.cop__don_tab : ru.stalker.soc.R.drawable.cop__don_tab_on);
        Btn btn2 = this.tabRecent;
        if (!this.showRecent) {
            i = ru.stalker.soc.R.drawable.cop__don_tab;
        }
        btn2.setImage(i);
        this.list.removeAllViews();
        JSONObject jSONObject = this.board;
        if (jSONObject == null) {
            return;
        }
        final JSONArray optJSONArray = jSONObject.optJSONArray(this.showRecent ? "recent" : "top");
        if (optJSONArray == null || optJSONArray.length() == 0) {
            this.list.addView(lbl("Пока пусто — станьте первым на доске!", 13.0f, DIM_BONE, MpLobby.COND, 0.04f));
            return;
        }
        int i2 = 1;
        if (!this.showRecent && optJSONArray.optJSONObject(0) != null) {
            i2 = Math.max(1, optJSONArray.optJSONObject(0).optInt("total"));
        }
        for (int i3 = 0; i3 < optJSONArray.length(); i3++) {
            JSONObject optJSONObject = optJSONArray.optJSONObject(i3);
            if (optJSONObject != null) {
                View recentRow = this.showRecent ? new RecentRow(this, optJSONObject) : new DonorRow(this, optJSONObject, i2);
                LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, px((!this.showRecent || optJSONObject.optString("message", "").isEmpty() || optJSONObject.isNull("message")) ? 46.0f : 64.0f));
                layoutParams.bottomMargin = px(4.0f);
                this.list.addView(recentRow, layoutParams);
            }
        }
        if (this.showRecent || optJSONArray.length() < 50 || optJSONArray.length() % 50 != 0) {
            return;
        }
        Btn btn3 = new Btn(this, ru.stalker.soc.R.drawable.cop__don_tab, "ПОКАЗАТЬ ЕЩЁ", 11.0f);
        btn3.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.DonateActivity$$ExternalSyntheticLambda13
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                DonateActivity.this.m2010lambda$bindList$15$rustalkercopDonateActivity(optJSONArray, view);
            }
        });
        this.list.addView(btn3, new LinearLayout.LayoutParams(-1, px(34.0f)));
    }

    /* renamed from: lambda$bindList$15$ru-stalker-cop-DonateActivity, reason: not valid java name */
    /* synthetic */ void m2010lambda$bindList$15$rustalkercopDonateActivity(JSONArray jSONArray, View view) {
        this.offset = jSONArray.length();
        load();
    }

    private void buildAmounts(int[] iArr) {
        float f = K;
        K = this.kForm;
        this.amounts.removeAllViews();
        LinearLayout linearLayout = null;
        for (int i = 0; i < iArr.length; i++) {
            int i2 = i % 3;
            if (i2 == 0) {
                linearLayout = new LinearLayout(this);
                linearLayout.setOrientation(0);
                LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, px(38.0f));
                layoutParams.topMargin = px(5.0f);
                this.amounts.addView(linearLayout, layoutParams);
            }
            final int i3 = iArr[i];
            int i4 = i3 == this.amount ? ru.stalker.soc.R.drawable.cop__don_amt_on : ru.stalker.soc.R.drawable.cop__don_amt;
            Btn btn = new Btn(this, i4, money(i3) + " ₽", 14.0f);
            btn.setTag(Integer.valueOf(i3));
            btn.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.DonateActivity$$ExternalSyntheticLambda0
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    DonateActivity.this.m2018lambda$buildAmounts$16$rustalkercopDonateActivity(i3, view);
                }
            });
            LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(0, -1, 1.0f);
            if (i2 != 2) {
                layoutParams2.rightMargin = px(5.0f);
            }
            linearLayout.addView(btn, layoutParams2);
        }
        K = f;
    }

    /* renamed from: lambda$buildAmounts$16$ru-stalker-cop-DonateActivity, reason: not valid java name */
    /* synthetic */ void m2018lambda$buildAmounts$16$rustalkercopDonateActivity(int i, View view) {
        this.custom.setText("");
        this.custom.clearFocus();
        this.amount = i;
        selectAmount(i);
    }

    private void selectAmount(int i) {
        for (int i2 = 0; i2 < this.amounts.getChildCount(); i2++) {
            ViewGroup viewGroup = (ViewGroup) this.amounts.getChildAt(i2);
            for (int i3 = 0; i3 < viewGroup.getChildCount(); i3++) {
                Btn btn = (Btn) viewGroup.getChildAt(i3);
                btn.setImage(Integer.valueOf(i).equals(btn.getTag()) ? ru.stalker.soc.R.drawable.cop__don_amt_on : ru.stalker.soc.R.drawable.cop__don_amt);
            }
        }
        refreshGo();
    }

    private void bindSign() {
        String str;
        JSONObject jSONObject = this.me;
        boolean z = (jSONObject == null || this.ownName) ? false : true;
        if (jSONObject != null) {
            this.signLine.setVisibility(0);
            TextView textView = this.signLine;
            if (z) {
                str = this.me.optString("nick").toUpperCase(SocialViews.RU) + "  ·  ИЗ «СТАЛКЕРОВ»  ·  ПОДПИСАТЬСЯ ИНАЧЕ ›";
            } else {
                str = "‹  ПОДПИСАТЬСЯ НИКОМ ИЗ «СТАЛКЕРОВ»";
            }
            textView.setText(str);
        }
        this.nameField.setVisibility(z ? 8 : 0);
        refreshGo();
    }

    private void refreshGo() {
        int i;
        JSONObject jSONObject = this.board;
        int optInt = jSONObject != null ? jSONObject.optInt("min", 50) : 50;
        JSONObject jSONObject2 = this.board;
        int optInt2 = jSONObject2 != null ? jSONObject2.optInt("max", 50000) : 50000;
        int i2 = this.amount;
        boolean z = i2 >= optInt && i2 <= optInt2;
        Btn btn = this.go;
        btn.title = z ? "ПОДДЕРЖАТЬ — " + money(i2) + " ₽" : "ОТ " + optInt + " ДО " + money(optInt2) + " ₽";
        this.go.setAlpha(z ? 1.0f : 0.6f);
        this.go.invalidate();
        JSONObject jSONObject3 = this.board;
        if (jSONObject3 == null || this.me == null || this.ownName) {
            i = 0;
        } else {
            JSONArray optJSONArray = jSONObject3.optJSONArray("top");
            i = 0;
            for (int i3 = 0; optJSONArray != null && i3 < optJSONArray.length(); i3++) {
                JSONObject optJSONObject = optJSONArray.optJSONObject(i3);
                if (optJSONObject != null && this.me.optString("id").equals(optJSONObject.optString("key"))) {
                    i = optJSONObject.optInt("total");
                }
            }
        }
        String[] tier = tier(i + Math.max(0, this.amount));
        this.tierHint.setText("С ЭТИМ ДОНАТОМ ВЫ — " + tier[0]);
        this.tierHint.setTextColor(TIER[Integer.parseInt(tier[1])]);
    }

    private void donate() {
        this.error.setVisibility(8);
        JSONObject jSONObject = this.me;
        boolean z = (jSONObject == null || this.ownName) ? false : true;
        String optString = z ? jSONObject.optString("nick") : this.nameField.getText().toString().trim();
        if (!z && optString.length() < 2) {
            showError("Представьтесь — так вас подпишут на доске поддержки");
            this.nameField.requestFocus();
            return;
        }
        JSONObject jSONObject2 = this.board;
        int optInt = jSONObject2 != null ? jSONObject2.optInt("min", 50) : 50;
        JSONObject jSONObject3 = this.board;
        int optInt2 = jSONObject3 != null ? jSONObject3.optInt("max", 50000) : 50000;
        int i = this.amount;
        if (i < optInt || i > optInt2) {
            showError("Сумма — от " + optInt + " до " + money(optInt2) + " ₽");
            return;
        }
        this.go.setEnabled(false);
        this.go.setAlpha(0.6f);
        final JSONObject jSONObject4 = new JSONObject();
        try {
            jSONObject4.put("rub", this.amount);
            jSONObject4.put("nick", optString);
            jSONObject4.put("pv", 2);
            jSONObject4.put("message", this.message.getText().toString().trim());
            jSONObject4.put("game", "cop");
            if (z) {
                jSONObject4.put("id", this.me.optString("id"));
            }
        } catch (Exception unused) {
        }
        this.io.execute(new Runnable() { // from class: ru.stalker.cop.DonateActivity$$ExternalSyntheticLambda11
            @Override // java.lang.Runnable
            public final void run() {
                DonateActivity.this.m2020lambda$donate$18$rustalkercopDonateActivity(jSONObject4);
            }
        });
    }

    /* renamed from: lambda$donate$18$ru-stalker-cop-DonateActivity, reason: not valid java name */
    /* synthetic */ void m2020lambda$donate$18$rustalkercopDonateActivity(JSONObject jSONObject) {
        final ShopApi.Reply reply;
        try {
            reply = SocialApi.site("donate", jSONObject);
        } catch (Exception unused) {
            reply = null;
        }
        this.ui.post(new Runnable() { // from class: ru.stalker.cop.DonateActivity$$ExternalSyntheticLambda6
            @Override // java.lang.Runnable
            public final void run() {
                DonateActivity.this.m2019lambda$donate$17$rustalkercopDonateActivity(reply);
            }
        });
    }

    /* renamed from: lambda$donate$17$ru-stalker-cop-DonateActivity, reason: not valid java name */
    /* synthetic */ void m2019lambda$donate$17$rustalkercopDonateActivity(ShopApi.Reply reply) {
        this.go.setEnabled(true);
        refreshGo();
        if (reply == null) {
            showError(PayActivity.vpnActive(this) ? "Нет связи с сервером. Выключите ВПН и попробуйте ещё раз" : "Нет связи с сервером — попробуйте ещё раз");
        } else if (!reply.ok() || reply.body.optString("url").isEmpty()) {
            showError(reply.body.optString("error", "Не удалось создать платёж — попробуйте ещё раз"));
        } else {
            this.pendingId = reply.body.optString("id");
            startActivityForResult(new Intent(this, (Class<?>) PayActivity.class).putExtra("url", reply.body.optString("url")).putExtra("title", reply.body.optString("title", "Донат на развитие проекта")), REQ_PAY);
        }
    }

    @Override // android.app.Activity
    protected void onActivityResult(int i, int i2, Intent intent) {
        String str;
        super.onActivityResult(i, i2, intent);
        if (i != REQ_PAY || (str = this.pendingId) == null) {
            return;
        }
        poll(str, 0);
    }

    private void poll(final String str, final int i) {
        this.io.execute(new Runnable() { // from class: ru.stalker.cop.DonateActivity$$ExternalSyntheticLambda4
            @Override // java.lang.Runnable
            public final void run() {
                DonateActivity.this.m2027lambda$poll$21$rustalkercopDonateActivity(str, i);
            }
        });
    }

    /* renamed from: lambda$poll$21$ru-stalker-cop-DonateActivity, reason: not valid java name */
    /* synthetic */ void m2027lambda$poll$21$rustalkercopDonateActivity(final String str, final int i) {
        final JSONObject jSONObject = null;
        try {
            ShopApi.Reply site = SocialApi.site("donate?v=status&d=" + str, null);
            if (site.ok()) {
                jSONObject = site.body;
            }
        } catch (Exception unused) {
        }
        this.ui.post(new Runnable() { // from class: ru.stalker.cop.DonateActivity$$ExternalSyntheticLambda12
            @Override // java.lang.Runnable
            public final void run() {
                DonateActivity.this.m2026lambda$poll$20$rustalkercopDonateActivity(jSONObject, i, str);
            }
        });
    }

    /* renamed from: lambda$poll$20$ru-stalker-cop-DonateActivity, reason: not valid java name */
    /* synthetic */ void m2026lambda$poll$20$rustalkercopDonateActivity(JSONObject jSONObject, final int i, final String str) {
        if (isFinishing()) {
            return;
        }
        String optString = jSONObject == null ? "" : jSONObject.optString("status");
        if ("succeeded".equals(optString)) {
            this.pendingId = null;
            this.message.setText("");
            thanks(jSONObject);
            this.offset = 0;
            load();
            return;
        }
        if ("canceled".equals(optString)) {
            this.pendingId = null;
            showError("Оплата отменена — деньги не списаны");
        } else if (i < 20) {
            this.ui.postDelayed(new Runnable() { // from class: ru.stalker.cop.DonateActivity$$ExternalSyntheticLambda5
                @Override // java.lang.Runnable
                public final void run() {
                    DonateActivity.this.m2025lambda$poll$19$rustalkercopDonateActivity(str, i);
                }
            }, 2000L);
        } else {
            showError("Платёж ещё проверяется — донат появится на доске, когда оплата подтвердится");
        }
    }

    /* renamed from: lambda$poll$19$ru-stalker-cop-DonateActivity, reason: not valid java name */
    /* synthetic */ void m2025lambda$poll$19$rustalkercopDonateActivity(String str, int i) {
        poll(str, i + 1);
    }

    private void thanks(JSONObject jSONObject) {
        String str;
        final FrameLayout frameLayout = new FrameLayout(this);
        frameLayout.setBackgroundColor(-671088640);
        frameLayout.setClickable(true);
        Crate crate = new Crate(this, px(10.0f));
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(1);
        linearLayout.setGravity(1);
        linearLayout.setPadding(px(8.0f), px(4.0f), px(8.0f), px(4.0f));
        crate.addView(linearLayout);
        TextView lbl = lbl("СПАСИБО, " + jSONObject.optString("nick").toUpperCase(SocialViews.RU) + "!", 26.0f, AMBER, MpLobby.COND, 0.06f);
        lbl.setShadowLayer((float) px(8.0f), 0.0f, 0.0f, -856640184);
        lbl.setGravity(17);
        linearLayout.addView(fitLine(lbl));
        JSONObject optJSONObject = jSONObject.optJSONObject("tier");
        String str2 = "";
        if (jSONObject.isNull("place")) {
            str = "";
        } else {
            str = "Вы на " + jSONObject.optInt("place") + " месте доски поддержки. ";
        }
        String money = money(jSONObject.optInt("rub"));
        if (optJSONObject != null) {
            str2 = "Ваша ступень — «" + optJSONObject.optString("title") + "».";
        }
        TextView lbl2 = lbl("Донат " + money + " ₽ получен. " + str + str2, 14.0f, BONE, MpLobby.COND_REG, 0.02f);
        lbl2.setGravity(17);
        lbl2.setSingleLine(false);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, 0, 1.0f);
        layoutParams.topMargin = px(10.0f);
        linearLayout.addView(lbl2, layoutParams);
        Btn btn = new Btn(this, ru.stalker.soc.R.drawable.cop__don_go, "К ДОСКЕ", 16.0f);
        btn.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.DonateActivity$$ExternalSyntheticLambda10
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                DonateActivity.this.m2028lambda$thanks$22$rustalkercopDonateActivity(frameLayout, view);
            }
        });
        linearLayout.addView(btn, new LinearLayout.LayoutParams(px(220.0f), px(50.0f)));
        frameLayout.addView(crate, new FrameLayout.LayoutParams(px(470.0f), px(260.0f), 17));
        frameLayout.setAlpha(0.0f);
        this.root.addView(frameLayout, match());
        frameLayout.animate().alpha(1.0f).setDuration(260L);
    }

    /* renamed from: lambda$thanks$22$ru-stalker-cop-DonateActivity, reason: not valid java name */
    /* synthetic */ void m2028lambda$thanks$22$rustalkercopDonateActivity(FrameLayout frameLayout, View view) {
        this.root.removeView(frameLayout);
    }

    private void showError(String str) {
        this.error.setText(str);
        this.error.setVisibility(0);
    }

    static final class Crate extends FrameLayout {
        private static final float IN_B = 81.0f;
        private static final float IN_L = 88.0f;
        private static final float IN_R = 72.0f;
        private static final float IN_T = 100.0f;
        private final Bitmap bmp;
        private final RectF dst;
        private final Paint p;
        private final int pad;
        private final Rect src;
        private static final float W0 = 1100.0f;
        private static final float[] XS = {0.0f, 150.0f, 320.0f, 805.0f, 950.0f, W0};
        private static final float H0 = 1135.0f;
        private static final float[] YS = {0.0f, 230.0f, 860.0f, H0};

        Crate(Context context, int i) {
            super(context);
            this.p = new Paint(2);
            this.src = new Rect();
            this.dst = new RectF();
            this.pad = i;
            this.bmp = MpLobby.bitmap(context, ru.stalker.soc.R.drawable.cop__don_panel);
            setWillNotDraw(false);
        }

        private static float scale(int i, int i2) {
            return Math.min(i / W0, i2 / H0);
        }

        @Override // android.widget.FrameLayout, android.view.View
        protected void onMeasure(int i, int i2) {
            int size = View.MeasureSpec.getSize(i);
            int size2 = View.MeasureSpec.getSize(i2);
            setMeasuredDimension(size, size2);
            float scale = scale(size, size2);
            int max = Math.max(0, (size - Math.round(160.0f * scale)) - (this.pad * 2));
            int max2 = Math.max(0, (size2 - Math.round(scale * 181.0f)) - (this.pad * 2));
            for (int i3 = 0; i3 < getChildCount(); i3++) {
                getChildAt(i3).measure(View.MeasureSpec.makeMeasureSpec(max, 1073741824), View.MeasureSpec.makeMeasureSpec(max2, 1073741824));
            }
        }

        @Override // android.widget.FrameLayout, android.view.ViewGroup, android.view.View
        protected void onLayout(boolean z, int i, int i2, int i3, int i4) {
            float scale = scale(i3 - i, i4 - i2);
            int round = Math.round(IN_L * scale) + this.pad;
            int round2 = Math.round(scale * IN_T) + this.pad;
            for (int i5 = 0; i5 < getChildCount(); i5++) {
                View childAt = getChildAt(i5);
                childAt.layout(round, round2, childAt.getMeasuredWidth() + round, childAt.getMeasuredHeight() + round2);
            }
        }

        private static float[] cuts(float[] fArr, float f, float f2) {
            int i = 0;
            float f3 = 0.0f;
            float f4 = 0.0f;
            int i2 = 0;
            while (true) {
                int i3 = i2 + 1;
                if (i3 >= fArr.length) {
                    break;
                }
                if (i2 % 2 == 0) {
                    f3 += fArr[i3] - fArr[i2];
                } else {
                    f4 += fArr[i3] - fArr[i2];
                }
                i2 = i3;
            }
            float max = Math.max(0.0f, f - (f3 * f2));
            float[] fArr2 = new float[fArr.length];
            while (true) {
                int i4 = i + 1;
                if (i4 >= fArr.length) {
                    return fArr2;
                }
                float f5 = fArr[i4] - fArr[i];
                fArr2[i4] = fArr2[i] + (i % 2 == 0 ? f5 * f2 : (f5 * max) / f4);
                i = i4;
            }
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            if (this.bmp == null) {
                return;
            }
            int width = getWidth();
            int height = getHeight();
            float scale = scale(width, height);
            float width2 = this.bmp.getWidth() / W0;
            float height2 = this.bmp.getHeight() / H0;
            float[] cuts = cuts(XS, width, scale);
            float[] cuts2 = cuts(YS, height, scale);
            int i = 0;
            while (true) {
                int i2 = i + 1;
                if (i2 >= YS.length) {
                    return;
                }
                int i3 = 0;
                while (true) {
                    int i4 = i3 + 1;
                    float[] fArr = XS;
                    if (i4 < fArr.length) {
                        Rect rect = this.src;
                        int round = Math.round(fArr[i3] * width2);
                        float[] fArr2 = YS;
                        rect.set(round, Math.round(fArr2[i] * height2), Math.round(fArr[i4] * width2), Math.round(fArr2[i2] * height2));
                        this.dst.set(Math.round(cuts[i3]), Math.round(cuts2[i]), Math.round(cuts[i4]), Math.round(cuts2[i2]));
                        canvas.drawBitmap(this.bmp, this.src, this.dst, this.p);
                        i3 = i4;
                    }
                }
                i = i2;
            }
        }
    }

    static void slice3(Canvas canvas, Bitmap bitmap, float f, float f2, float f3, float f4, Paint paint) {
        if (bitmap == null) {
            return;
        }
        int min = Math.min(bitmap.getWidth() / 3, Math.round(bitmap.getHeight() * 0.9f));
        float min2 = Math.min(min * (f4 / bitmap.getHeight()), f3 / 3.0f);
        Rect rect = new Rect();
        RectF rectF = new RectF();
        rect.set(0, 0, min, bitmap.getHeight());
        float f5 = f + min2;
        float f6 = f4 + f2;
        rectF.set(f, f2, f5, f6);
        canvas.drawBitmap(bitmap, rect, rectF, paint);
        rect.set(min, 0, bitmap.getWidth() - min, bitmap.getHeight());
        float f7 = f + f3;
        float f8 = f7 - min2;
        rectF.set(f5, f2, f8, f6);
        canvas.drawBitmap(bitmap, rect, rectF, paint);
        rect.set(bitmap.getWidth() - min, 0, bitmap.getWidth(), bitmap.getHeight());
        rectF.set(f8, f2, f7, f6);
        canvas.drawBitmap(bitmap, rect, rectF, paint);
    }

    static final class Btn extends View {
        private Bitmap bmp;
        private boolean down;
        private final float k;
        private final Paint p;
        private boolean primary;
        private final float sp;
        String sub;
        String title;

        Btn(Context context, int i, String str, float f) {
            super(context);
            this.k = DonateActivity.K;
            this.p = new Paint(3);
            this.title = str;
            this.sp = f;
            setImage(i);
            setClickable(true);
        }

        void setImage(int i) {
            this.bmp = MpLobby.bitmap(getContext(), i);
            this.primary = i == ru.stalker.soc.R.drawable.cop__don_go || i == ru.stalker.soc.R.drawable.cop__don_tab_on || i == ru.stalker.soc.R.drawable.cop__don_amt_on;
            invalidate();
        }

        @Override // android.view.View
        public boolean onTouchEvent(MotionEvent motionEvent) {
            int actionMasked = motionEvent.getActionMasked();
            if (actionMasked == 0) {
                this.down = true;
            } else if (actionMasked == 1 || actionMasked == 3) {
                this.down = false;
            }
            invalidate();
            return super.onTouchEvent(motionEvent);
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float width = getWidth();
            float height = getHeight();
            this.p.setAlpha(255);
            float min = Math.min(width, height) * 0.1f;
            Skin.drawPlate(canvas, this.p, new RectF(min, min, width - min, height - min), height * 0.2f, this.primary, true, this.down ? 1.0f : 0.0f, "cop", getResources().getDisplayMetrics().density);
            float applyDimension = TypedValue.applyDimension(1, this.sp * this.k, getResources().getDisplayMetrics());
            this.p.setTypeface(MpLobby.COND);
            this.p.setTextSize(applyDimension);
            this.p.setLetterSpacing(0.06f);
            this.p.setTextAlign(Paint.Align.CENTER);
            String str = this.title;
            if (str == null) {
                str = "";
            }
            MpLobby.shrink(this.p, str, 0.82f * width);
            float f = this.sub == null ? height / 2.0f : 0.42f * height;
            this.p.setShadowLayer(0.3f * applyDimension, 0.0f, 0.08f * applyDimension, -436207616);
            this.p.setColor(this.primary ? Skin.buttonText("cop", true, true) : DonateActivity.BONE);
            float f2 = width / 2.0f;
            canvas.drawText(str, f2, f - ((this.p.descent() + this.p.ascent()) / 2.0f), this.p);
            if (this.sub != null) {
                this.p.setTextSize(applyDimension * 0.36f);
                this.p.setLetterSpacing(0.16f);
                this.p.setColor(-1455734);
                MpLobby.shrink(this.p, this.sub, width * 0.8f);
                canvas.drawText(this.sub, f2, height * 0.78f, this.p);
            }
            this.p.clearShadowLayer();
            this.p.setLetterSpacing(0.0f);
        }
    }

    final class Podium extends View {
        private final Bitmap art;
        private final Paint p;
        private final RectF r;
        private JSONArray top;

        Podium(Context context) {
            super(context);
            this.art = MpLobby.bitmap(DonateActivity.this, ru.stalker.soc.R.drawable.cop__don_podium);
            this.p = new Paint(3);
            this.r = new RectF();
        }

        void set(JSONArray jSONArray) {
            this.top = jSONArray;
            invalidate();
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            if (this.art == null) {
                return;
            }
            float width = getWidth();
            float height = getHeight();
            float min = Math.min(width / this.art.getWidth(), height / this.art.getHeight());
            float width2 = this.art.getWidth() * min;
            float height2 = this.art.getHeight() * min;
            float f = 2.0f;
            float f2 = (width - width2) / 2.0f;
            float f3 = height - height2;
            float sin = (((float) Math.sin(SystemClock.uptimeMillis() / 700.0d)) * 0.25f) + 0.75f;
            char c = 0;
            float f4 = f2 + (DonateActivity.MEDALLION[0][0] * width2);
            float f5 = f3 + (DonateActivity.MEDALLION[0][1] * height2);
            float f6 = DonateActivity.MEDALLION[0][2] * width2 * 2.4f;
            this.p.setShader(new RadialGradient(f4, f5, f6, MpLobby.tint(-15008, Math.round(sin * 102.0f)), 16762208, Shader.TileMode.CLAMP));
            canvas.drawCircle(f4, f5, f6, this.p);
            JSONObject jSONObject = null;
            this.p.setShader(null);
            this.r.set(f2, f3, f2 + width2, f3 + height2);
            canvas.drawBitmap(this.art, (Rect) null, this.r, this.p);
            int i = 0;
            while (i < 3) {
                JSONArray jSONArray = this.top;
                JSONObject optJSONObject = jSONArray == null ? jSONObject : jSONArray.optJSONObject(i);
                float f7 = (DonateActivity.MEDALLION[i][c] * width2) + f2;
                float f8 = (DonateActivity.MEDALLION[i][1] * height2) + f3;
                float f9 = DonateActivity.MEDALLION[i][2] * width2 * 0.97f;
                float f10 = (DonateActivity.PLAQUE[i][c] * width2) + f2;
                float f11 = f3 + (DonateActivity.PLAQUE[i][1] * height2);
                float f12 = f2 + (DonateActivity.PLAQUE[i][2] * width2);
                float f13 = f12 - f10;
                float f14 = ((DonateActivity.PLAQUE[i][3] * height2) + f3) - f11;
                float f15 = f;
                this.p.setTypeface(MpLobby.COND);
                this.p.setTextAlign(Paint.Align.CENTER);
                if (optJSONObject == null) {
                    this.p.setTextSize(0.32f * f9);
                    MpLobby.shrink(this.p, "СВОБОДНО", 1.6f * f9);
                    this.p.setColor(-1712462906);
                    canvas.drawText("СВОБОДНО", f7, f8 + (f9 * 0.1f), this.p);
                } else {
                    JSONObject jSONObject2 = optJSONObject;
                    medallionPortrait(canvas, jSONObject2, f7, f8, f9, this.p);
                    float f16 = 0.5f * f14;
                    this.p.setTextSize(f16);
                    this.p.setLetterSpacing(0.04f);
                    String upperCase = jSONObject2.optString("nick").toUpperCase(SocialViews.RU);
                    float f17 = 0.88f * f13;
                    MpLobby.shrink(this.p, upperCase, f17);
                    this.p.setShadowLayer(0.15f * f14, 0.0f, 0.0f, -16777216);
                    this.p.setColor(DonateActivity.BONE);
                    float f18 = (f10 + f12) / f15;
                    canvas.drawText(upperCase, f18, f11 + f16, this.p);
                    this.p.setTextSize(0.4f * f14);
                    String str = DonateActivity.money(jSONObject2.optInt("total")) + " ₽";
                    MpLobby.shrink(this.p, str, f17);
                    this.p.setColor(DonateActivity.MEDAL[i]);
                    canvas.drawText(str, f18, f11 + (f14 * 0.9f), this.p);
                    this.p.clearShadowLayer();
                    this.p.setLetterSpacing(0.0f);
                }
                i++;
                f = f15;
                c = 0;
                jSONObject = null;
            }
            postInvalidateDelayed(50L);
        }

        private void medallionPortrait(Canvas canvas, JSONObject jSONObject, float f, float f2, float f3, Paint paint) {
            JSONObject optJSONObject = jSONObject.optJSONObject("profile");
            if (optJSONObject != null) {
                MpHq.drawAvatar(canvas, DonateActivity.this, optJSONObject, f, f2, f3, 0, paint);
                paint.setShader(new RadialGradient(f, f2, f3, new int[]{0, 0, -1728053248}, new float[]{0.0f, 0.72f, 1.0f}, Shader.TileMode.CLAMP));
                canvas.drawCircle(f, f2, f3, paint);
                paint.setShader(null);
                return;
            }
            int max = Math.max(1, Math.min(3, jSONObject.optInt("place", 1)));
            String optString = jSONObject.optString("nick", "?");
            paint.setTextAlign(Paint.Align.CENTER);
            paint.setTextSize(1.15f * f3);
            paint.setShadowLayer(0.08f * f3, 0.0f, 0.04f * f3, -16777216);
            paint.setColor(DonateActivity.MEDAL[max - 1]);
            canvas.drawText(optString.isEmpty() ? "?" : optString.substring(0, 1).toUpperCase(SocialViews.RU), f, (0.4f * f3) + f2, paint);
            paint.clearShadowLayer();
        }
    }

    final class DonorRow extends View {
        private final int best;
        private final JSONObject o;
        private final Paint p;
        private final Bitmap plate;

        DonorRow(Context context, JSONObject jSONObject, int i) {
            super(context);
            this.p = new Paint(3);
            this.o = jSONObject;
            this.best = i;
            int optInt = jSONObject.optInt("place");
            this.plate = MpLobby.bitmap(context, optInt == 1 ? ru.stalker.soc.R.drawable.cop__don_row_gold : optInt == 2 ? ru.stalker.soc.R.drawable.cop__don_row_silver : optInt == 3 ? ru.stalker.soc.R.drawable.cop__don_row_bronze : ru.stalker.soc.R.drawable.cop__don_row);
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            String str;
            float width = getWidth();
            float height = getHeight();
            int optInt = this.o.optInt("place");
            int i = DonateActivity.TIER[Math.max(0, Math.min(4, this.o.optInt("tier")))];
            int i2 = optInt <= 3 ? DonateActivity.MEDAL[optInt - 1] : DonateActivity.BONE;
            DonateActivity.slice3(canvas, this.plate, 0.0f, 0.0f, width, height, this.p);
            float max = Math.max(0.04f, Math.min(1.0f, this.o.optInt("total") / this.best));
            this.p.setColor(MpLobby.tint(optInt <= 3 ? i2 : DonateActivity.AMBER, 112));
            float f = 0.5f * height;
            canvas.drawRect(f, 0.84f * height, f + ((width - height) * max), height * 0.88f, this.p);
            this.p.setTypeface(MpLobby.COND);
            this.p.setTextAlign(Paint.Align.CENTER);
            this.p.setTextSize(height * 0.44f);
            this.p.setShadowLayer(height * 0.08f, 0.0f, 0.0f, -16777216);
            this.p.setColor(optInt <= 3 ? i2 : DonateActivity.DIM_BONE);
            float f2 = 0.78f * height;
            canvas.drawText(String.valueOf(optInt), f2, height * 0.66f, this.p);
            DonateActivity.this.avatar(canvas, this.o, height * 1.6f, height / 2.0f, 0.33f * height, optInt <= 3 ? i2 : DonateActivity.BRASS, this.p);
            String str2 = DonateActivity.money(this.o.optInt("total")) + " ₽";
            float f3 = height * 0.42f;
            this.p.setTextSize(f3);
            float f4 = width - (0.7f * height);
            float f5 = 2.1f * height;
            float measureText = ((f4 - this.p.measureText(str2)) - (0.35f * height)) - f5;
            this.p.setTextAlign(Paint.Align.LEFT);
            this.p.setTextSize(0.36f * height);
            this.p.setColor(DonateActivity.BONE);
            String upperCase = this.o.optString("nick").toUpperCase(SocialViews.RU);
            MpLobby.shrink(this.p, upperCase, measureText);
            canvas.drawText(upperCase, f5, f, this.p);
            this.p.setTextSize(0.23f * height);
            this.p.setColor(i);
            int optInt2 = this.o.optInt("count");
            String upperCase2 = this.o.optString("tierTitle").toUpperCase(SocialViews.RU);
            if (optInt2 > 1) {
                str = "  ·  ДОНАТОВ: " + optInt2;
            } else {
                str = "";
            }
            String str3 = upperCase2 + str;
            MpLobby.shrink(this.p, str3, measureText);
            canvas.drawText(str3, f5, f2, this.p);
            this.p.setTextAlign(Paint.Align.RIGHT);
            this.p.setTextSize(f3);
            Paint paint = this.p;
            if (optInt > 3) {
                i2 = DonateActivity.AMBER;
            }
            paint.setColor(i2);
            canvas.drawText(str2, f4, height * 0.65f, this.p);
            this.p.clearShadowLayer();
        }
    }

    final class RecentRow extends View {
        private final JSONObject o;
        private final Paint p;
        private final Bitmap plate;

        RecentRow(Context context, JSONObject jSONObject) {
            super(context);
            this.p = new Paint(3);
            this.plate = MpLobby.bitmap(DonateActivity.this, ru.stalker.soc.R.drawable.cop__don_row);
            this.o = jSONObject;
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float width = getWidth();
            float height = getHeight();
            float px = DonateActivity.this.px(46.0f);
            DonateActivity.slice3(canvas, this.plate, 0.0f, 0.0f, width, height, this.p);
            DonateActivity.this.avatar(canvas, this.o, px * 0.95f, px / 2.0f, px * 0.32f, DonateActivity.BRASS, this.p);
            this.p.setTypeface(MpLobby.COND);
            this.p.setTextAlign(Paint.Align.LEFT);
            this.p.setShadowLayer(0.08f * px, 0.0f, 0.0f, -16777216);
            String str = "+" + DonateActivity.money(this.o.optInt("rub")) + " ₽";
            float f = 0.4f * px;
            this.p.setTextSize(f);
            float f2 = width - (0.6f * px);
            float f3 = 1.45f * px;
            float measureText = ((f2 - this.p.measureText(str)) - (0.3f * px)) - f3;
            this.p.setTextSize(0.34f * px);
            this.p.setColor(DonateActivity.BONE);
            String upperCase = this.o.optString("nick").toUpperCase(SocialViews.RU);
            MpLobby.shrink(this.p, upperCase, measureText);
            canvas.drawText(upperCase, f3, 0.47f * px, this.p);
            this.p.setTextSize(0.23f * px);
            this.p.setColor(DonateActivity.DIM_BONE);
            String ago = DonateActivity.ago(this.o.optLong("at"));
            MpLobby.shrink(this.p, ago, measureText);
            canvas.drawText(ago, f3, 0.78f * px, this.p);
            this.p.setTextAlign(Paint.Align.RIGHT);
            this.p.setTextSize(f);
            this.p.setColor(DonateActivity.AMBER);
            canvas.drawText(str, f2, 0.62f * px, this.p);
            String optString = this.o.isNull("message") ? "" : this.o.optString("message", "");
            if (!optString.isEmpty()) {
                this.p.setTextAlign(Paint.Align.LEFT);
                this.p.setTypeface(MpLobby.COND_REG);
                this.p.setTextSize(DonateActivity.this.px(11.5f));
                this.p.setColor(-2503248);
                String str2 = "«" + optString + "»";
                float f4 = width - (px * 2.1f);
                if (this.p.measureText(str2) > f4) {
                    while (str2.length() > 4) {
                        if (this.p.measureText(str2 + "…»") <= f4) {
                            break;
                        } else {
                            str2 = str2.substring(0, str2.length() - 1);
                        }
                    }
                    str2 = str2 + "…»";
                }
                canvas.drawText(str2, f3, height - DonateActivity.this.px(11.0f), this.p);
            }
            this.p.clearShadowLayer();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void avatar(Canvas canvas, JSONObject jSONObject, float f, float f2, float f3, int i, Paint paint) {
        JSONObject optJSONObject = jSONObject.optJSONObject("profile");
        if (optJSONObject != null) {
            MpHq.drawAvatar(canvas, this, optJSONObject, f, f2, f3, i, paint);
            return;
        }
        paint.setStyle(Paint.Style.FILL);
        paint.setShader(new LinearGradient(f, f2 - f3, f, f2 + f3, -13949150, -15461873, Shader.TileMode.CLAMP));
        canvas.drawCircle(f, f2, f3, paint);
        paint.setShader(null);
        paint.setStyle(Paint.Style.STROKE);
        paint.setStrokeWidth(Math.max(1.5f, 0.1f * f3));
        paint.setColor(i);
        canvas.drawCircle(f, f2, f3, paint);
        paint.setStyle(Paint.Style.FILL);
        String optString = jSONObject.optString("nick", "?");
        String upperCase = optString.isEmpty() ? "?" : optString.substring(0, 1).toUpperCase(SocialViews.RU);
        Paint.Align textAlign = paint.getTextAlign();
        paint.setTextAlign(Paint.Align.CENTER);
        paint.setTypeface(MpLobby.COND);
        paint.setTextSize(1.1f * f3);
        paint.setColor(i);
        canvas.drawText(upperCase, f, (0.38f * f3) + f2, paint);
        paint.setTextAlign(textAlign);
    }

    static final class Backdrop extends View {
        private final ColorMatrixColorFilter dim;
        private final Bitmap left;
        private final Paint p;
        private final Bitmap right;

        Backdrop(Context context) {
            super(context);
            this.p = new Paint(3);
            this.left = MpLobby.bitmap(context, ru.stalker.soc.R.drawable.cop__don_poster1);
            this.right = MpLobby.bitmap(context, ru.stalker.soc.R.drawable.cop__don_poster2);
            this.dim = new ColorMatrixColorFilter(new ColorMatrix(new float[]{0.5f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.44f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.36f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 1.0f, 0.0f}));
        }

        private void poster(Canvas canvas, Bitmap bitmap, float f, float f2, float f3, float f4) {
            if (bitmap == null) {
                return;
            }
            canvas.save();
            canvas.rotate(f4, f, (f3 / 2.0f) + f2);
            float width = ((bitmap.getWidth() * f3) / bitmap.getHeight()) / 2.0f;
            RectF rectF = new RectF(f - width, f2, f + width, f3 + f2);
            this.p.setColorFilter(this.dim);
            canvas.drawBitmap(bitmap, (Rect) null, rectF, this.p);
            this.p.setColorFilter(null);
            this.p.setShader(new LinearGradient(0.0f, rectF.top, 0.0f, rectF.bottom, new int[]{721404016, 0, Integer.MIN_VALUE}, new float[]{0.0f, 0.45f, 1.0f}, Shader.TileMode.CLAMP));
            canvas.drawRect(rectF, this.p);
            this.p.setShader(null);
            canvas.restore();
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float width = getWidth();
            float height = getHeight();
            float f = height * 0.33f;
            poster(canvas, this.left, width * 0.062f, height * 0.13f, f, -3.0f);
            poster(canvas, this.right, width * 0.552f, height * 0.12f, f, 2.5f);
            this.p.setShader(new LinearGradient(0.0f, 0.0f, width, 0.0f, new int[]{-2013265920, 1140850688, 436207616, 1426063360}, new float[]{0.0f, 0.45f, 0.62f, 1.0f}, Shader.TileMode.CLAMP));
            canvas.drawRect(0.0f, 0.0f, width, height, this.p);
            this.p.setShader(new RadialGradient(width * 0.5f, height * 0.45f, Math.max(width, height) * 0.75f, 0, -1442840576, Shader.TileMode.CLAMP));
            canvas.drawRect(0.0f, 0.0f, width, height, this.p);
            this.p.setShader(null);
        }
    }

    private EditText field(String str, int i, int i2) {
        EditText editText = new EditText(this);
        editText.setHint(str);
        editText.setHintTextColor(-1716279154);
        editText.setTextColor(BONE);
        editText.setTypeface(MpLobby.COND_REG);
        editText.setTextSize(1, K * 14.0f);
        editText.setInputType(i);
        editText.setImeOptions(301989888);
        editText.setFilters(new InputFilter[]{new InputFilter.LengthFilter(i2)});
        editText.setPadding(px(10.0f), px(6.0f), px(10.0f), px(6.0f));
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(-1945499642);
        gradientDrawable.setStroke(px(1.0f), MpLobby.tint(BRASS, 153));
        gradientDrawable.setCornerRadius(px(3.0f));
        editText.setBackground(gradientDrawable);
        return editText;
    }

    private TextView caption(String str) {
        TextView lbl = lbl(str, 10.0f, BRASS, MpLobby.COND, 0.2f);
        lbl.setPadding(0, px(10.0f), 0, px(2.0f));
        return lbl;
    }

    static String[] tier(int i) {
        if (i >= 5000) {
            return new String[]{"ЛЕГЕНДА ЗОНЫ", "4"};
        }
        if (i >= 2000) {
            return new String[]{"МЕЦЕНАТ", "3"};
        }
        if (i >= 1000) {
            return new String[]{"ПОКРОВИТЕЛЬ", "2"};
        }
        if (i >= 300) {
            return new String[]{"СОРАТНИК", "1"};
        }
        return new String[]{"ПОДДЕРЖАЛ", "0"};
    }

    static String money(long j) {
        return String.format(Locale.ROOT, "%,d", Long.valueOf(j)).replace(',', ' ');
    }

    static String plural(int i, String str, String str2, String str3) {
        int i2 = i % 100;
        int i3 = i % 10;
        if (i2 < 11 || i2 > 14) {
            if (i3 == 1) {
                return str;
            }
            if (i3 >= 2 && i3 <= 4) {
                return str2;
            }
        }
        return str3;
    }

    static String ago(long j) {
        long max = Math.max(0L, (System.currentTimeMillis() - j) / 1000);
        if (max < 60) {
            return "ТОЛЬКО ЧТО";
        }
        if (max < 3600) {
            return (max / 60) + " МИН НАЗАД";
        }
        if (max < 86400) {
            return (max / 3600) + " Ч НАЗАД";
        }
        long j2 = max / 86400;
        return j2 + " " + plural((int) j2, "ДЕНЬ", "ДНЯ", "ДНЕЙ") + " НАЗАД";
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int px(float f) {
        return Math.round(CopHome.dp(this, f) * K);
    }

    private TextView lbl(String str, float f, int i, Typeface typeface, float f2) {
        TextView label = CopHome.label(this, str, f, i, typeface, f2);
        label.setTextSize(1, f * K);
        return label;
    }

    private static FrameLayout.LayoutParams match() {
        return new FrameLayout.LayoutParams(-1, -1);
    }

    private void hideBars() {
        immersive(this);
    }

    static void immersive(Activity activity) {
        Window window = activity.getWindow();
        window.addFlags(1024);
        if (Build.VERSION.SDK_INT >= 28) {
            int i = Build.VERSION.SDK_INT >= 30 ? 3 : 1;
            WindowManager.LayoutParams attributes = window.getAttributes();
            if (attributes.layoutInDisplayCutoutMode != i) {
                attributes.layoutInDisplayCutoutMode = i;
                window.setAttributes(attributes);
            }
        }
        if (Build.VERSION.SDK_INT >= 30) {
            window.setDecorFitsSystemWindows(false);
            WindowInsetsController insetsController = window.getInsetsController();
            if (insetsController != null) {
                insetsController.hide(WindowInsets.Type.statusBars() | WindowInsets.Type.navigationBars());
                insetsController.setSystemBarsBehavior(2);
                return;
            }
            return;
        }
        window.getDecorView().setSystemUiVisibility(5894);
    }

    static final class Watcher implements TextWatcher {
        private final Runnable r;

        @Override // android.text.TextWatcher
        public void beforeTextChanged(CharSequence charSequence, int i, int i2, int i3) {
        }

        @Override // android.text.TextWatcher
        public void onTextChanged(CharSequence charSequence, int i, int i2, int i3) {
        }

        Watcher(Runnable runnable) {
            this.r = runnable;
        }

        @Override // android.text.TextWatcher
        public void afterTextChanged(Editable editable) {
            this.r.run();
        }
    }

    private static ExecutorService quietExecutor() {
        return new ThreadPoolExecutor(1, 1, 0L, TimeUnit.MILLISECONDS, new LinkedBlockingQueue(), new ThreadPoolExecutor.DiscardPolicy());
    }
}
