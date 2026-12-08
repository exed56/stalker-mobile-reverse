package ru.stalker.anomaly;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.graphics.drawable.GradientDrawable;
import android.net.ConnectivityManager;
import android.net.Network;
import android.net.NetworkCapabilities;
import android.net.Uri;
import android.net.http.SslError;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.util.TypedValue;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowInsets;
import android.view.WindowInsetsController;
import android.webkit.CookieManager;
import android.webkit.RenderProcessGoneDetail;
import android.webkit.SslErrorHandler;
import android.webkit.WebChromeClient;
import android.webkit.WebResourceError;
import android.webkit.WebResourceRequest;
import android.webkit.WebResourceResponse;
import android.webkit.WebSettings;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.TextView;

/* loaded from: classes.dex */
public class PayActivity extends Activity {
    private static final long SLOW_MS = 15000;
    private static final long STUCK_MS = 9000;
    static final String VPN_HINT = "Включён ВПН — через него банки и СБП часто не открываются. Выключите ВПН на время оплаты и нажмите «Повторить».";
    private ProgressBar progress;
    private boolean shown;
    private LinearLayout slowBar;
    private String startUrl;
    private TextView stuckHint;
    private LinearLayout stuckPanel;
    private TextView stuckText;
    private boolean touched;
    private boolean vpn;
    private WebView web;
    private final Handler ui = new Handler(Looper.getMainLooper());
    private final Runnable stuckCheck = new Runnable() { // from class: ru.stalker.anomaly.PayActivity$$ExternalSyntheticLambda9
        @Override // java.lang.Runnable
        public final void run() {
            PayActivity.this.m845lambda$new$0$rustalkeranomalyPayActivity();
        }
    };
    private final Runnable slowCheck = new Runnable() { // from class: ru.stalker.anomaly.PayActivity$$ExternalSyntheticLambda10
        @Override // java.lang.Runnable
        public final void run() {
            PayActivity.this.m846lambda$new$1$rustalkeranomalyPayActivity();
        }
    };

    /* renamed from: lambda$new$0$ru-stalker-anomaly-PayActivity, reason: not valid java name */
    /* synthetic */ void m845lambda$new$0$rustalkeranomalyPayActivity() {
        if (this.shown) {
            return;
        }
        showStuck("Страница оплаты долго не открывается.");
    }

    /* renamed from: lambda$new$1$ru-stalker-anomaly-PayActivity, reason: not valid java name */
    /* synthetic */ void m846lambda$new$1$rustalkeranomalyPayActivity() {
        if (this.touched || isFinishing() || this.slowBar == null || this.stuckPanel.getVisibility() == 0) {
            return;
        }
        this.slowBar.setVisibility(0);
    }

    static boolean vpnActive(Context context) {
        ConnectivityManager connectivityManager;
        try {
            connectivityManager = (ConnectivityManager) context.getSystemService("connectivity");
        } catch (Exception unused) {
        }
        if (connectivityManager == null) {
            return false;
        }
        Network activeNetwork = connectivityManager.getActiveNetwork();
        NetworkCapabilities networkCapabilities = activeNetwork == null ? null : connectivityManager.getNetworkCapabilities(activeNetwork);
        if (networkCapabilities != null && networkCapabilities.hasTransport(4)) {
            return true;
        }
        for (Network network : connectivityManager.getAllNetworks()) {
            NetworkCapabilities networkCapabilities2 = connectivityManager.getNetworkCapabilities(network);
            if (networkCapabilities2 != null && networkCapabilities2.hasTransport(4)) {
                return true;
            }
        }
        return false;
    }

    @Override // android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        String stringExtra = getIntent().getStringExtra("url");
        if (stringExtra == null || !stringExtra.startsWith("https://")) {
            finish();
            return;
        }
        this.startUrl = stringExtra;
        this.vpn = vpnActive(this);
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(1);
        linearLayout.setBackgroundColor(-16053496);
        LinearLayout linearLayout2 = new LinearLayout(this);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        linearLayout2.setPadding(dp(16.0f), 0, dp(6.0f), 0);
        linearLayout2.setBackground(new GradientDrawable(GradientDrawable.Orientation.TOP_BOTTOM, new int[]{-15395825, -15922167}));
        TextView textView = new TextView(this);
        String stringExtra2 = getIntent().getStringExtra("title");
        if (stringExtra2 == null) {
            stringExtra2 = "Оплата жетонов";
        }
        textView.setText(stringExtra2);
        textView.setTextColor(-2110997);
        textView.setTextSize(16.0f);
        textView.setTypeface(SettingsWidgets.COND);
        linearLayout2.addView(textView, new LinearLayout.LayoutParams(0, -2, 1.0f));
        TextView textView2 = new TextView(this);
        textView2.setText("В браузере");
        textView2.setTextColor(-2523081);
        textView2.setTextSize(15.0f);
        textView2.setTypeface(SettingsWidgets.COND);
        textView2.setGravity(17);
        textView2.setPadding(dp(14.0f), 0, dp(14.0f), 0);
        textView2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.PayActivity$$ExternalSyntheticLambda0
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                PayActivity.this.m848lambda$onCreate$2$rustalkeranomalyPayActivity(view);
            }
        });
        linearLayout2.addView(textView2, new LinearLayout.LayoutParams(-2, -1));
        TextView textView3 = new TextView(this);
        textView3.setText("Закрыть");
        textView3.setTextColor(-2523081);
        textView3.setTextSize(15.0f);
        textView3.setTypeface(SettingsWidgets.COND);
        textView3.setGravity(17);
        textView3.setPadding(dp(14.0f), 0, dp(14.0f), 0);
        textView3.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.PayActivity$$ExternalSyntheticLambda1
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                PayActivity.this.m849lambda$onCreate$3$rustalkeranomalyPayActivity(view);
            }
        });
        linearLayout2.addView(textView3, new LinearLayout.LayoutParams(-2, -1));
        linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(-1, dp(44.0f)));
        if (this.vpn) {
            TextView textView4 = new TextView(this);
            textView4.setText(VPN_HINT);
            textView4.setTextColor(-16053496);
            textView4.setTextSize(13.0f);
            textView4.setTypeface(SettingsWidgets.COND);
            textView4.setBackgroundColor(-2523081);
            textView4.setPadding(dp(14.0f), dp(6.0f), dp(14.0f), dp(6.0f));
            textView4.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.PayActivity$$ExternalSyntheticLambda2
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    view.setVisibility(8);
                }
            });
            linearLayout.addView(textView4, new LinearLayout.LayoutParams(-1, -2));
        }
        FrameLayout frameLayout = new FrameLayout(this);
        WebView webView = new WebView(this);
        this.web = webView;
        WebSettings settings = webView.getSettings();
        settings.setJavaScriptEnabled(true);
        settings.setDomStorageEnabled(true);
        settings.setAllowFileAccess(false);
        settings.setAllowContentAccess(false);
        settings.setGeolocationEnabled(false);
        settings.setMixedContentMode(1);
        try {
            CookieManager cookieManager = CookieManager.getInstance();
            cookieManager.setAcceptCookie(true);
            cookieManager.setAcceptThirdPartyCookies(this.web, true);
        } catch (Exception unused) {
        }
        this.progress = new ProgressBar(this);
        this.web.setWebViewClient(new WebViewClient() { // from class: ru.stalker.anomaly.PayActivity.1
            @Override // android.webkit.WebViewClient
            public boolean shouldOverrideUrlLoading(WebView webView2, WebResourceRequest webResourceRequest) {
                return PayActivity.this.route(webResourceRequest.getUrl());
            }

            @Override // android.webkit.WebViewClient
            public void onPageCommitVisible(WebView webView2, String str) {
                PayActivity.this.pageShown();
            }

            @Override // android.webkit.WebViewClient
            public void onPageFinished(WebView webView2, String str) {
                PayActivity.this.progress.setVisibility(8);
            }

            @Override // android.webkit.WebViewClient
            public void onReceivedError(WebView webView2, WebResourceRequest webResourceRequest, WebResourceError webResourceError) {
                if (webResourceRequest == null || !webResourceRequest.isForMainFrame()) {
                    return;
                }
                PayActivity.this.showStuck("Страница оплаты не открылась: нет связи с сервером оплаты.");
            }

            @Override // android.webkit.WebViewClient
            public void onReceivedHttpError(WebView webView2, WebResourceRequest webResourceRequest, WebResourceResponse webResourceResponse) {
                if (webResourceRequest == null || !webResourceRequest.isForMainFrame() || webResourceResponse == null || webResourceResponse.getStatusCode() < 500) {
                    return;
                }
                PayActivity.this.showStuck("Сервер оплаты не ответил (ошибка " + webResourceResponse.getStatusCode() + ").");
            }

            @Override // android.webkit.WebViewClient
            public void onReceivedSslError(WebView webView2, SslErrorHandler sslErrorHandler, SslError sslError) {
                sslErrorHandler.cancel();
                if (PayActivity.this.shown) {
                    return;
                }
                PayActivity.this.showStuck("Не удалось проверить защищённое соединение со страницей оплаты.");
            }

            @Override // android.webkit.WebViewClient
            public boolean onRenderProcessGone(WebView webView2, RenderProcessGoneDetail renderProcessGoneDetail) {
                if (PayActivity.this.web == webView2) {
                    ViewGroup viewGroup = (ViewGroup) webView2.getParent();
                    if (viewGroup != null) {
                        viewGroup.removeView(webView2);
                    }
                    webView2.destroy();
                    PayActivity.this.web = null;
                }
                PayActivity.this.showStuck("Окно оплаты закрылось из-за сбоя встроенного браузера.");
                return true;
            }
        });
        this.web.setWebChromeClient(new WebChromeClient() { // from class: ru.stalker.anomaly.PayActivity.2
            @Override // android.webkit.WebChromeClient
            public void onProgressChanged(WebView webView2, int i) {
                if (i >= 60) {
                    PayActivity.this.progress.setVisibility(8);
                }
            }
        });
        frameLayout.addView(this.web, new FrameLayout.LayoutParams(-1, -1));
        frameLayout.addView(this.progress, new FrameLayout.LayoutParams(dp(48.0f), dp(48.0f), 17));
        this.web.setOnTouchListener(new View.OnTouchListener() { // from class: ru.stalker.anomaly.PayActivity$$ExternalSyntheticLambda3
            @Override // android.view.View.OnTouchListener
            public final boolean onTouch(View view, MotionEvent motionEvent) {
                return PayActivity.this.m850lambda$onCreate$5$rustalkeranomalyPayActivity(view, motionEvent);
            }
        });
        LinearLayout linearLayout3 = new LinearLayout(this);
        this.slowBar = linearLayout3;
        linearLayout3.setOrientation(0);
        this.slowBar.setGravity(16);
        this.slowBar.setBackgroundColor(-267054064);
        this.slowBar.setPadding(dp(16.0f), dp(8.0f), dp(8.0f), dp(8.0f));
        TextView textView5 = new TextView(this);
        textView5.setText(this.vpn ? "Страница оплаты грузится долго? Выключите ВПН или откройте её в браузере телефона." : "Страница оплаты грузится долго? Откройте её в браузере телефона.");
        textView5.setTextColor(-2110997);
        textView5.setTextSize(14.0f);
        textView5.setTypeface(SettingsWidgets.COND);
        this.slowBar.addView(textView5, new LinearLayout.LayoutParams(0, -2, 1.0f));
        this.slowBar.addView(stuckButton("Открыть в браузере", true, -2523081, new View.OnClickListener() { // from class: ru.stalker.anomaly.PayActivity$$ExternalSyntheticLambda4
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                PayActivity.this.m851lambda$onCreate$6$rustalkeranomalyPayActivity(view);
            }
        }));
        TextView textView6 = new TextView(this);
        textView6.setText("✕");
        textView6.setTextColor(-6054778);
        textView6.setTextSize(18.0f);
        textView6.setGravity(17);
        textView6.setPadding(dp(12.0f), dp(4.0f), dp(8.0f), dp(4.0f));
        textView6.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.PayActivity$$ExternalSyntheticLambda5
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                PayActivity.this.m852lambda$onCreate$7$rustalkeranomalyPayActivity(view);
            }
        });
        this.slowBar.addView(textView6);
        this.slowBar.setVisibility(8);
        frameLayout.addView(this.slowBar, new FrameLayout.LayoutParams(-1, -2, 80));
        LinearLayout linearLayout4 = new LinearLayout(this);
        this.stuckPanel = linearLayout4;
        linearLayout4.setOrientation(1);
        this.stuckPanel.setGravity(17);
        this.stuckPanel.setBackgroundColor(-234157304);
        this.stuckPanel.setPadding(dp(24.0f), dp(12.0f), dp(24.0f), dp(12.0f));
        this.stuckPanel.setClickable(true);
        TextView textView7 = new TextView(this);
        this.stuckText = textView7;
        textView7.setTextColor(-2110997);
        this.stuckText.setTextSize(16.0f);
        this.stuckText.setGravity(17);
        this.stuckText.setTypeface(SettingsWidgets.COND);
        this.stuckPanel.addView(this.stuckText, new LinearLayout.LayoutParams(-2, -2));
        TextView textView8 = new TextView(this);
        this.stuckHint = textView8;
        textView8.setTextColor(-6054778);
        this.stuckHint.setTextSize(13.0f);
        this.stuckHint.setGravity(17);
        this.stuckHint.setPadding(0, dp(6.0f), 0, dp(14.0f));
        this.stuckPanel.addView(this.stuckHint, new LinearLayout.LayoutParams(-2, -2));
        LinearLayout linearLayout5 = new LinearLayout(this);
        linearLayout5.setOrientation(0);
        linearLayout5.setGravity(17);
        linearLayout5.addView(stuckButton("Открыть в браузере", true, -2523081, new View.OnClickListener() { // from class: ru.stalker.anomaly.PayActivity$$ExternalSyntheticLambda6
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                PayActivity.this.m853lambda$onCreate$8$rustalkeranomalyPayActivity(view);
            }
        }));
        linearLayout5.addView(stuckButton("Повторить", false, -2523081, new View.OnClickListener() { // from class: ru.stalker.anomaly.PayActivity$$ExternalSyntheticLambda7
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                PayActivity.this.m854lambda$onCreate$9$rustalkeranomalyPayActivity(view);
            }
        }));
        linearLayout5.addView(stuckButton("Подождать", false, -2523081, new View.OnClickListener() { // from class: ru.stalker.anomaly.PayActivity$$ExternalSyntheticLambda8
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                PayActivity.this.m847lambda$onCreate$10$rustalkeranomalyPayActivity(view);
            }
        }));
        this.stuckPanel.addView(linearLayout5, new LinearLayout.LayoutParams(-2, -2));
        this.stuckPanel.setVisibility(8);
        frameLayout.addView(this.stuckPanel, new FrameLayout.LayoutParams(-1, -1));
        linearLayout.addView(frameLayout, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        setContentView(linearLayout);
        hideBars();
        this.web.loadUrl(stringExtra);
        this.ui.postDelayed(this.stuckCheck, STUCK_MS);
        this.ui.postDelayed(this.slowCheck, SLOW_MS);
    }

    /* renamed from: lambda$onCreate$2$ru-stalker-anomaly-PayActivity, reason: not valid java name */
    /* synthetic */ void m848lambda$onCreate$2$rustalkeranomalyPayActivity(View view) {
        openInBrowser();
    }

    /* renamed from: lambda$onCreate$3$ru-stalker-anomaly-PayActivity, reason: not valid java name */
    /* synthetic */ void m849lambda$onCreate$3$rustalkeranomalyPayActivity(View view) {
        finish();
    }

    /* renamed from: lambda$onCreate$5$ru-stalker-anomaly-PayActivity, reason: not valid java name */
    /* synthetic */ boolean m850lambda$onCreate$5$rustalkeranomalyPayActivity(View view, MotionEvent motionEvent) {
        if (this.touched) {
            return false;
        }
        this.touched = true;
        this.ui.removeCallbacks(this.slowCheck);
        return false;
    }

    /* renamed from: lambda$onCreate$6$ru-stalker-anomaly-PayActivity, reason: not valid java name */
    /* synthetic */ void m851lambda$onCreate$6$rustalkeranomalyPayActivity(View view) {
        openInBrowser();
    }

    /* renamed from: lambda$onCreate$7$ru-stalker-anomaly-PayActivity, reason: not valid java name */
    /* synthetic */ void m852lambda$onCreate$7$rustalkeranomalyPayActivity(View view) {
        this.slowBar.setVisibility(8);
    }

    /* renamed from: lambda$onCreate$8$ru-stalker-anomaly-PayActivity, reason: not valid java name */
    /* synthetic */ void m853lambda$onCreate$8$rustalkeranomalyPayActivity(View view) {
        openInBrowser();
    }

    /* renamed from: lambda$onCreate$9$ru-stalker-anomaly-PayActivity, reason: not valid java name */
    /* synthetic */ void m854lambda$onCreate$9$rustalkeranomalyPayActivity(View view) {
        retry();
    }

    /* renamed from: lambda$onCreate$10$ru-stalker-anomaly-PayActivity, reason: not valid java name */
    /* synthetic */ void m847lambda$onCreate$10$rustalkeranomalyPayActivity(View view) {
        this.stuckPanel.setVisibility(8);
    }

    private TextView stuckButton(String str, boolean z, int i, View.OnClickListener onClickListener) {
        TextView textView = new TextView(this);
        textView.setText(str);
        textView.setTextSize(15.0f);
        textView.setTypeface(SettingsWidgets.COND);
        textView.setGravity(17);
        textView.setPadding(dp(18.0f), dp(10.0f), dp(18.0f), dp(10.0f));
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setCornerRadius(dp(6.0f));
        if (z) {
            gradientDrawable.setColor(i);
            textView.setTextColor(-16053496);
        } else {
            gradientDrawable.setColor(0);
            gradientDrawable.setStroke(dp(1.0f), i);
            textView.setTextColor(i);
        }
        textView.setBackground(gradientDrawable);
        textView.setOnClickListener(onClickListener);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        layoutParams.setMargins(dp(6.0f), 0, dp(6.0f), 0);
        textView.setLayoutParams(layoutParams);
        return textView;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void pageShown() {
        this.shown = true;
        this.ui.removeCallbacks(this.stuckCheck);
        this.progress.setVisibility(8);
        this.stuckPanel.setVisibility(8);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showStuck(String str) {
        if (isFinishing()) {
            return;
        }
        this.ui.removeCallbacks(this.stuckCheck);
        this.stuckText.setText(str);
        LinearLayout linearLayout = this.slowBar;
        if (linearLayout != null) {
            linearLayout.setVisibility(8);
        }
        this.stuckHint.setText(this.vpn || vpnActive(this) ? "Включён ВПН — через него банки и СБП часто не открываются. Выключите ВПН на время оплаты и нажмите «Повторить».\nИли откройте оплату в браузере телефона — жетоны придут сами, как только платёж пройдёт." : "Откройте оплату в браузере телефона — жетоны придут сами, как только платёж пройдёт. Если включён ВПН — выключите его.");
        this.progress.setVisibility(8);
        this.stuckPanel.setVisibility(0);
    }

    private void retry() {
        if (this.web == null) {
            openInBrowser();
            return;
        }
        this.shown = false;
        this.vpn = vpnActive(this);
        this.stuckPanel.setVisibility(8);
        this.progress.setVisibility(0);
        this.ui.removeCallbacks(this.stuckCheck);
        String url = this.web.getUrl();
        if (url == null || !url.startsWith("https://")) {
            this.web.loadUrl(this.startUrl);
        } else {
            this.web.reload();
        }
        this.ui.postDelayed(this.stuckCheck, STUCK_MS);
        this.touched = false;
        this.slowBar.setVisibility(8);
        this.ui.removeCallbacks(this.slowCheck);
        this.ui.postDelayed(this.slowCheck, SLOW_MS);
    }

    private void openInBrowser() {
        WebView webView = this.web;
        String url = webView != null ? webView.getUrl() : null;
        if (url == null || !url.startsWith("https://")) {
            url = this.startUrl;
        }
        if (!openExternal(Uri.parse(url))) {
            showStuck("На телефоне не нашлось браузера. Попробуйте «Повторить» или другую сеть.");
        } else {
            setResult(-1);
            finish();
        }
    }

    private boolean openExternal(Uri uri) {
        try {
            Intent intent = new Intent("android.intent.action.VIEW", uri);
            intent.addCategory("android.intent.category.BROWSABLE");
            intent.addFlags(268435456);
            startActivity(intent);
            return true;
        } catch (Exception unused) {
            return false;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean route(Uri uri) {
        WebView webView;
        String scheme = uri.getScheme() == null ? "" : uri.getScheme();
        String host = uri.getHost() == null ? "" : uri.getHost();
        String path = uri.getPath() != null ? uri.getPath() : "";
        if (host.endsWith("stalker-mobile.ru") && (path.startsWith("/magazin/oplata") || path.startsWith("/donaty/spasibo"))) {
            setResult(-1);
            finish();
            return true;
        }
        if (scheme.equals("https")) {
            return false;
        }
        if (scheme.equals("http")) {
            if (!openExternal(uri)) {
                showStuck("Банк открыл страницу, которую окно оплаты показать не может.");
            }
            return true;
        }
        String str = null;
        try {
            try {
                Intent parseUri = scheme.equals("intent") ? Intent.parseUri(uri.toString(), 1) : new Intent("android.intent.action.VIEW", uri);
                parseUri.addCategory("android.intent.category.BROWSABLE");
                parseUri.setComponent(null);
                parseUri.setSelector(null);
                startActivity(parseUri);
            } catch (Exception unused) {
                str = Intent.parseUri(uri.toString(), 1).getStringExtra("browser_fallback_url");
                if (str == null && str.startsWith("https://") && (webView = this.web) != null) {
                    webView.loadUrl(str);
                } else {
                    showStuck("Приложение банка не найдено на телефоне. Выберите другой способ оплаты или откройте оплату в браузере.");
                }
                return true;
            }
        } catch (Exception unused2) {
            if (str == null) {
            }
            showStuck("Приложение банка не найдено на телефоне. Выберите другой способ оплаты или откройте оплату в браузере.");
            return true;
        }
        return true;
    }

    @Override // android.app.Activity
    public void onBackPressed() {
        LinearLayout linearLayout = this.stuckPanel;
        if (linearLayout != null && linearLayout.getVisibility() == 0 && this.web != null) {
            this.stuckPanel.setVisibility(8);
            return;
        }
        WebView webView = this.web;
        if (webView == null || !webView.canGoBack()) {
            super.onBackPressed();
        } else {
            this.web.goBack();
        }
    }

    @Override // android.app.Activity
    protected void onDestroy() {
        this.ui.removeCallbacks(this.stuckCheck);
        this.ui.removeCallbacks(this.slowCheck);
        WebView webView = this.web;
        if (webView != null) {
            webView.stopLoading();
            this.web.destroy();
            this.web = null;
        }
        super.onDestroy();
    }

    private void hideBars() {
        if (Build.VERSION.SDK_INT >= 30) {
            getWindow().setDecorFitsSystemWindows(false);
            WindowInsetsController insetsController = getWindow().getInsetsController();
            if (insetsController != null) {
                insetsController.hide(WindowInsets.Type.systemBars());
                insetsController.setSystemBarsBehavior(2);
            }
        }
    }

    private int dp(float f) {
        return Math.round(TypedValue.applyDimension(1, f, getResources().getDisplayMetrics()));
    }
}
