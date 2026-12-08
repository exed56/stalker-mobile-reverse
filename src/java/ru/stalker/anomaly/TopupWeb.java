package ru.stalker.anomaly;

import android.app.Application;
import android.content.Context;
import android.net.Uri;
import android.net.http.SslError;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;
import android.webkit.JavascriptInterface;
import android.webkit.RenderProcessGoneDetail;
import android.webkit.SslErrorHandler;
import android.webkit.WebResourceError;
import android.webkit.WebResourceRequest;
import android.webkit.WebResourceResponse;
import android.webkit.WebSettings;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import android.widget.FrameLayout;
import java.util.regex.Pattern;
import org.json.JSONObject;
import ru.stalker.anomaly.TopupWeb;

/* loaded from: classes.dex */
final class TopupWeb extends FrameLayout {
    private static final long READY_MS = 7000;
    private static boolean webDirSet;
    private volatile String ctxJson;
    private boolean dead;
    private final Host host;
    private final String origin;
    private boolean ready;
    private final Runnable timeout;
    private final Handler ui;
    private final WebView web;
    private static final Pattern PATH = Pattern.compile("^(topup-view|prices|dogon|wallet)(\\?[A-Za-z0-9_.=&%-]{0,300})?$");
    private static final Pattern CALLBACK = Pattern.compile("^[A-Za-z_$][A-Za-z0-9_$]{0,40}$");

    interface Host {
        void close();

        String context();

        void custom();

        void failed();

        void get(String str, Reply reply);

        void pay(String str, int i);
    }

    interface Reply {
        void reply(int i, String str);
    }

    /* renamed from: lambda$new$0$ru-stalker-anomaly-TopupWeb, reason: not valid java name */
    /* synthetic */ void m1648lambda$new$0$rustalkeranomalyTopupWeb() {
        fail("timeout");
    }

    static void separateWebDir() {
        if (webDirSet || Build.VERSION.SDK_INT < 28) {
            return;
        }
        webDirSet = true;
        try {
            String processName = Application.getProcessName();
            int indexOf = processName == null ? -1 : processName.indexOf(58);
            if (indexOf > 0) {
                WebView.setDataDirectorySuffix(processName.substring(indexOf + 1));
            }
        } catch (Throwable unused) {
        }
    }

    TopupWeb(Context context, String str, Host host) {
        super(context);
        Handler handler = new Handler(Looper.getMainLooper());
        this.ui = handler;
        Runnable runnable = new Runnable() { // from class: ru.stalker.anomaly.TopupWeb$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                TopupWeb.this.m1648lambda$new$0$rustalkeranomalyTopupWeb();
            }
        };
        this.timeout = runnable;
        this.host = host;
        Uri parse = Uri.parse(str);
        if (!"https".equals(parse.getScheme()) || parse.getHost() == null) {
            throw new IllegalArgumentException("topupUi");
        }
        this.origin = "https://" + parse.getHost() + "/";
        this.ctxJson = host.context();
        separateWebDir();
        WebView webView = new WebView(context);
        this.web = webView;
        webView.setBackgroundColor(0);
        webView.setOverScrollMode(2);
        webView.setVerticalScrollBarEnabled(false);
        webView.setHorizontalScrollBarEnabled(false);
        webView.setHapticFeedbackEnabled(true);
        WebSettings settings = webView.getSettings();
        settings.setJavaScriptEnabled(true);
        settings.setDomStorageEnabled(true);
        settings.setAllowFileAccess(false);
        settings.setAllowContentAccess(false);
        settings.setTextZoom(100);
        settings.setSupportZoom(false);
        settings.setCacheMode(-1);
        settings.setMediaPlaybackRequiresUserGesture(true);
        webView.addJavascriptInterface(new Bridge(), "Shop");
        webView.setWebViewClient(new WebViewClient() { // from class: ru.stalker.anomaly.TopupWeb.1
            @Override // android.webkit.WebViewClient
            public boolean shouldOverrideUrlLoading(WebView webView2, WebResourceRequest webResourceRequest) {
                return !webResourceRequest.getUrl().toString().startsWith(TopupWeb.this.origin);
            }

            @Override // android.webkit.WebViewClient
            public void onReceivedError(WebView webView2, WebResourceRequest webResourceRequest, WebResourceError webResourceError) {
                if (webResourceRequest.isForMainFrame()) {
                    TopupWeb.this.fail("error " + webResourceError.getErrorCode());
                }
            }

            @Override // android.webkit.WebViewClient
            public void onReceivedHttpError(WebView webView2, WebResourceRequest webResourceRequest, WebResourceResponse webResourceResponse) {
                if (webResourceRequest.isForMainFrame()) {
                    TopupWeb.this.fail("http " + webResourceResponse.getStatusCode());
                }
            }

            @Override // android.webkit.WebViewClient
            public void onReceivedSslError(WebView webView2, SslErrorHandler sslErrorHandler, SslError sslError) {
                sslErrorHandler.cancel();
                TopupWeb.this.fail("ssl");
            }

            @Override // android.webkit.WebViewClient
            public boolean onRenderProcessGone(WebView webView2, RenderProcessGoneDetail renderProcessGoneDetail) {
                TopupWeb.this.fail("render");
                return true;
            }
        });
        addView(webView, new FrameLayout.LayoutParams(-1, -1));
        handler.postDelayed(runnable, READY_MS);
        webView.loadUrl(str);
    }

    void balance(long j) {
        if (this.dead) {
            return;
        }
        this.ctxJson = this.host.context();
        if (this.ready) {
            this.web.evaluateJavascript("window.shopEvent&&window.shopEvent('balance'," + j + ")", null);
        }
    }

    void destroy() {
        if (this.dead) {
            return;
        }
        this.dead = true;
        this.ui.removeCallbacksAndMessages(null);
        try {
            this.web.stopLoading();
            this.web.removeJavascriptInterface("Shop");
            removeView(this.web);
            this.web.destroy();
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void fail(String str) {
        if (this.dead) {
            return;
        }
        Log.w("TopupWeb", "страница пополнения не открылась: " + str);
        destroy();
        this.host.failed();
    }

    /* JADX INFO: Access modifiers changed from: private */
    final class Bridge {
        private Bridge() {
        }

        @JavascriptInterface
        public String ctx() {
            return TopupWeb.this.ctxJson;
        }

        @JavascriptInterface
        public void ready() {
            TopupWeb.this.ui.post(new Runnable() { // from class: ru.stalker.anomaly.TopupWeb$Bridge$$ExternalSyntheticLambda6
                @Override // java.lang.Runnable
                public final void run() {
                    TopupWeb.Bridge.this.m1655lambda$ready$0$rustalkeranomalyTopupWeb$Bridge();
                }
            });
        }

        /* renamed from: lambda$ready$0$ru-stalker-anomaly-TopupWeb$Bridge, reason: not valid java name */
        /* synthetic */ void m1655lambda$ready$0$rustalkeranomalyTopupWeb$Bridge() {
            if (TopupWeb.this.dead) {
                return;
            }
            TopupWeb.this.ready = true;
            TopupWeb.this.ui.removeCallbacks(TopupWeb.this.timeout);
        }

        @JavascriptInterface
        public void fallback() {
            TopupWeb.this.ui.post(new Runnable() { // from class: ru.stalker.anomaly.TopupWeb$Bridge$$ExternalSyntheticLambda4
                @Override // java.lang.Runnable
                public final void run() {
                    TopupWeb.Bridge.this.m1651lambda$fallback$1$rustalkeranomalyTopupWeb$Bridge();
                }
            });
        }

        /* renamed from: lambda$fallback$1$ru-stalker-anomaly-TopupWeb$Bridge, reason: not valid java name */
        /* synthetic */ void m1651lambda$fallback$1$rustalkeranomalyTopupWeb$Bridge() {
            TopupWeb.this.fail("page");
        }

        @JavascriptInterface
        public void get(final String str, final String str2) {
            if (str == null || str2 == null || !TopupWeb.PATH.matcher(str).matches() || !TopupWeb.CALLBACK.matcher(str2).matches()) {
                return;
            }
            TopupWeb.this.ui.post(new Runnable() { // from class: ru.stalker.anomaly.TopupWeb$Bridge$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    TopupWeb.Bridge.this.m1653lambda$get$3$rustalkeranomalyTopupWeb$Bridge(str, str2);
                }
            });
        }

        /* renamed from: lambda$get$3$ru-stalker-anomaly-TopupWeb$Bridge, reason: not valid java name */
        /* synthetic */ void m1653lambda$get$3$rustalkeranomalyTopupWeb$Bridge(String str, final String str2) {
            if (TopupWeb.this.dead) {
                return;
            }
            TopupWeb.this.host.get(str, new Reply() { // from class: ru.stalker.anomaly.TopupWeb$Bridge$$ExternalSyntheticLambda5
                @Override // ru.stalker.anomaly.TopupWeb.Reply
                public final void reply(int i, String str3) {
                    TopupWeb.Bridge.this.m1652lambda$get$2$rustalkeranomalyTopupWeb$Bridge(str2, i, str3);
                }
            });
        }

        /* renamed from: lambda$get$2$ru-stalker-anomaly-TopupWeb$Bridge, reason: not valid java name */
        /* synthetic */ void m1652lambda$get$2$rustalkeranomalyTopupWeb$Bridge(String str, int i, String str2) {
            if (TopupWeb.this.dead) {
                return;
            }
            WebView webView = TopupWeb.this.web;
            if (str2 == null) {
                str2 = "null";
            }
            webView.evaluateJavascript(str + "(" + i + "," + JSONObject.quote(str2) + ")", null);
        }

        @JavascriptInterface
        public void pay(final String str, final int i) {
            if ("pack".equals(str) || "rub".equals(str)) {
                TopupWeb.this.ui.post(new Runnable() { // from class: ru.stalker.anomaly.TopupWeb$Bridge$$ExternalSyntheticLambda2
                    @Override // java.lang.Runnable
                    public final void run() {
                        TopupWeb.Bridge.this.m1654lambda$pay$4$rustalkeranomalyTopupWeb$Bridge(str, i);
                    }
                });
            }
        }

        /* renamed from: lambda$pay$4$ru-stalker-anomaly-TopupWeb$Bridge, reason: not valid java name */
        /* synthetic */ void m1654lambda$pay$4$rustalkeranomalyTopupWeb$Bridge(String str, int i) {
            if (TopupWeb.this.dead) {
                return;
            }
            TopupWeb.this.host.pay(str, i);
        }

        @JavascriptInterface
        public void custom() {
            TopupWeb.this.ui.post(new Runnable() { // from class: ru.stalker.anomaly.TopupWeb$Bridge$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    TopupWeb.Bridge.this.m1650lambda$custom$5$rustalkeranomalyTopupWeb$Bridge();
                }
            });
        }

        /* renamed from: lambda$custom$5$ru-stalker-anomaly-TopupWeb$Bridge, reason: not valid java name */
        /* synthetic */ void m1650lambda$custom$5$rustalkeranomalyTopupWeb$Bridge() {
            if (TopupWeb.this.dead) {
                return;
            }
            TopupWeb.this.host.custom();
        }

        @JavascriptInterface
        public void close() {
            TopupWeb.this.ui.post(new Runnable() { // from class: ru.stalker.anomaly.TopupWeb$Bridge$$ExternalSyntheticLambda3
                @Override // java.lang.Runnable
                public final void run() {
                    TopupWeb.Bridge.this.m1649lambda$close$6$rustalkeranomalyTopupWeb$Bridge();
                }
            });
        }

        /* renamed from: lambda$close$6$ru-stalker-anomaly-TopupWeb$Bridge, reason: not valid java name */
        /* synthetic */ void m1649lambda$close$6$rustalkeranomalyTopupWeb$Bridge() {
            if (TopupWeb.this.dead) {
                return;
            }
            TopupWeb.this.host.close();
        }
    }
}
