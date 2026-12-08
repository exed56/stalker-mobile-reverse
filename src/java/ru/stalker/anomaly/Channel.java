package ru.stalker.anomaly;

import android.content.Context;
import android.content.SharedPreferences;
import android.os.Handler;
import android.os.Looper;
import android.util.Base64;
import android.widget.Toast;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.ConnectException;
import java.net.HttpURLConnection;
import java.net.NoRouteToHostException;
import java.net.SocketTimeoutException;
import java.net.URL;
import java.net.UnknownHostException;
import java.security.SecureRandom;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import javax.net.ssl.SSLException;

/* loaded from: classes.dex */
public final class Channel {
    static final String BASE = "https://cdn.stalker-mobile.ru";
    static final String BLOCK_TEXT = "Связь с сервером идёт через Яндекс, а моды, сборки и игры через него не качаются — загрузка идёт напрямую. Если она не идёт, выберите «Связь с сервером → Напрямую» на главном экране.";
    static final int BODY_MAX = 163840;
    static final int INLINE_MAX = 12288;
    static final int PART = 12288;
    static final String PREF = "sm_channel";
    private static final SecureRandom RND = new SecureRandom();
    static final String SITE_HOST = "stalker-mobile.ru";
    private static volatile Context app;
    private static volatile boolean auto;
    private static volatile boolean autoChecked;
    private static volatile long noticeAt;

    private Channel() {
    }

    public static void init(Context context) {
        if (context != null) {
            app = context.getApplicationContext();
        }
        if (app == null || autoChecked) {
            return;
        }
        autoChecked = true;
        Thread thread = new Thread(new Runnable() { // from class: ru.stalker.anomaly.Channel$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                Channel.autoProbe();
            }
        }, "sm-channel-probe");
        thread.setDaemon(true);
        thread.start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void autoProbe() {
        try {
            SharedPreferences prefs = prefs();
            if ((prefs == null || !prefs.getBoolean(PREF, false)) && !direct() && ping() >= 0) {
                auto = true;
            }
        } catch (Throwable unused) {
        }
    }

    private static boolean direct() {
        HttpURLConnection httpURLConnection = null;
        try {
            HttpURLConnection httpURLConnection2 = (HttpURLConnection) new URL("https://stalker-mobile.ru/api/version?g=soc").openConnection();
            try {
                httpURLConnection2.setConnectTimeout(6000);
                httpURLConnection2.setReadTimeout(8000);
                httpURLConnection2.setUseCaches(false);
                boolean z = httpURLConnection2.getResponseCode() < 500;
                if (httpURLConnection2 != null) {
                    httpURLConnection2.disconnect();
                }
                return z;
            } catch (Throwable unused) {
                httpURLConnection = httpURLConnection2;
                if (httpURLConnection != null) {
                    httpURLConnection.disconnect();
                }
                return false;
            }
        } catch (Throwable unused2) {
        }
    }

    private static SharedPreferences prefs() {
        Context context = app;
        if (context == null) {
            return null;
        }
        return context.getSharedPreferences("launcher", 4);
    }

    public static boolean on() {
        try {
            SharedPreferences prefs = prefs();
            if (!auto) {
                if (prefs != null) {
                    if (prefs.getBoolean(PREF, false)) {
                    }
                }
                return false;
            }
            return true;
        } catch (Throwable unused) {
            return false;
        }
    }

    public static void set(boolean z) {
        SharedPreferences prefs = prefs();
        if (!z) {
            auto = false;
        }
        if (prefs != null) {
            prefs.edit().putBoolean(PREF, z).commit();
        }
    }

    static boolean routable(URL url) {
        if (url == null || !"https".equalsIgnoreCase(url.getProtocol())) {
            return false;
        }
        String lowerCase = url.getHost() == null ? "" : url.getHost().toLowerCase(Locale.ROOT);
        if (!lowerCase.equals(SITE_HOST) && !lowerCase.equals("www.stalker-mobile.ru")) {
            return false;
        }
        String path = url.getPath() != null ? url.getPath() : "";
        return path.startsWith("/api/") ? (path.startsWith("/api/upload") || path.startsWith("/api/admin") || path.startsWith("/api/auth")) ? false : true : path.matches("/files/update/[A-Za-z0-9_.-]+\\.json") || path.equals("/files/mods/manifest.json");
    }

    static HttpURLConnection open(String str) throws IOException {
        return open(new URL(str));
    }

    static HttpURLConnection open(URL url) throws IOException {
        if (on()) {
            if (routable(url)) {
                return new Conn(url);
            }
            if (ours(url)) {
                downloadNotice();
            }
        }
        return (HttpURLConnection) url.openConnection();
    }

    private static boolean ours(URL url) {
        String lowerCase = url.getHost() == null ? "" : url.getHost().toLowerCase(Locale.ROOT);
        return lowerCase.equals(SITE_HOST) || lowerCase.endsWith(".stalker-mobile.ru");
    }

    private static void downloadNotice() {
        long currentTimeMillis = System.currentTimeMillis();
        final Context context = app;
        if (context == null || currentTimeMillis - noticeAt < 120000) {
            return;
        }
        noticeAt = currentTimeMillis;
        new Handler(Looper.getMainLooper()).post(new Runnable() { // from class: ru.stalker.anomaly.Channel$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                Toast.makeText(context, Channel.BLOCK_TEXT, 1).show();
            }
        });
    }

    public static long ping() {
        long nanoTime = System.nanoTime();
        long j = -1;
        HttpURLConnection httpURLConnection = null;
        try {
            HttpURLConnection httpURLConnection2 = (HttpURLConnection) new URL("https://cdn.stalker-mobile.ru/__sm/ping").openConnection();
            try {
                httpURLConnection2.setConnectTimeout(8000);
                httpURLConnection2.setReadTimeout(10000);
                httpURLConnection2.setUseCaches(false);
                int responseCode = httpURLConnection2.getResponseCode();
                String read = read(responseCode >= 400 ? httpURLConnection2.getErrorStream() : httpURLConnection2.getInputStream());
                if (responseCode == 200 && read.contains("\"channel\"")) {
                    j = (System.nanoTime() - nanoTime) / 1000000;
                }
                if (httpURLConnection2 != null) {
                    httpURLConnection2.disconnect();
                }
                return j;
            } catch (Throwable unused) {
                httpURLConnection = httpURLConnection2;
                if (httpURLConnection != null) {
                    httpURLConnection.disconnect();
                }
                return -1L;
            }
        } catch (Throwable unused2) {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String read(InputStream inputStream) throws IOException {
        if (inputStream == null) {
            return "";
        }
        try {
            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
            byte[] bArr = new byte[4096];
            while (true) {
                int read = inputStream.read(bArr);
                if (read <= 0) {
                    break;
                }
                byteArrayOutputStream.write(bArr, 0, read);
            }
            String byteArrayOutputStream2 = byteArrayOutputStream.toString("UTF-8");
            if (inputStream != null) {
                inputStream.close();
            }
            return byteArrayOutputStream2;
        } catch (Throwable th) {
            if (inputStream != null) {
                try {
                    inputStream.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
            }
            throw th;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String b64(byte[] bArr, int i, int i2) {
        return Base64.encodeToString(bArr, i, i2, 11);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static boolean notSent(IOException iOException) {
        if ((iOException instanceof UnknownHostException) || (iOException instanceof ConnectException) || (iOException instanceof NoRouteToHostException) || (iOException instanceof SSLException)) {
            return true;
        }
        return (iOException instanceof SocketTimeoutException) && String.valueOf(iOException.getMessage()).toLowerCase(Locale.ROOT).contains("connect");
    }

    private static final class Conn extends HttpURLConnection {
        private ByteArrayOutputStream body;
        private HttpURLConnection real;
        private final Map<String, List<String>> req;

        @Override // java.net.URLConnection
        public void connect() {
        }

        @Override // java.net.HttpURLConnection
        public boolean usingProxy() {
            return false;
        }

        Conn(URL url) {
            super(url);
            this.req = new LinkedHashMap();
        }

        @Override // java.net.HttpURLConnection
        public void disconnect() {
            HttpURLConnection httpURLConnection = this.real;
            if (httpURLConnection != null) {
                httpURLConnection.disconnect();
            }
        }

        private String key(String str) {
            for (String str2 : this.req.keySet()) {
                if (str2.equalsIgnoreCase(str)) {
                    return str2;
                }
            }
            return str;
        }

        @Override // java.net.URLConnection
        public void setRequestProperty(String str, String str2) {
            if (str == null) {
                return;
            }
            this.req.remove(key(str));
            ArrayList arrayList = new ArrayList();
            arrayList.add(str2);
            this.req.put(str, arrayList);
        }

        @Override // java.net.URLConnection
        public void addRequestProperty(String str, String str2) {
            if (str == null) {
                return;
            }
            List<String> list = this.req.get(key(str));
            if (list == null) {
                setRequestProperty(str, str2);
            } else {
                list.add(str2);
            }
        }

        @Override // java.net.URLConnection
        public String getRequestProperty(String str) {
            List<String> list = this.req.get(key(str));
            if (list == null || list.isEmpty()) {
                return null;
            }
            return list.get(list.size() - 1);
        }

        @Override // java.net.URLConnection
        public Map<String, List<String>> getRequestProperties() {
            return Collections.unmodifiableMap(this.req);
        }

        @Override // java.net.URLConnection
        public OutputStream getOutputStream() {
            if (this.body == null) {
                this.body = new ByteArrayOutputStream();
            }
            return this.body;
        }

        private String method() {
            String requestMethod = getRequestMethod();
            if (requestMethod == null) {
                requestMethod = "GET";
            }
            return (this.body == null || !requestMethod.equals("GET")) ? requestMethod : "POST";
        }

        private void apply(HttpURLConnection httpURLConnection, boolean z) {
            httpURLConnection.setConnectTimeout(getConnectTimeout() > 0 ? getConnectTimeout() : 15000);
            httpURLConnection.setReadTimeout(getReadTimeout() > 0 ? getReadTimeout() : 30000);
            httpURLConnection.setInstanceFollowRedirects(getInstanceFollowRedirects());
            httpURLConnection.setUseCaches(false);
            for (Map.Entry<String, List<String>> entry : this.req.entrySet()) {
                String key = entry.getKey();
                if (!z || (!key.equalsIgnoreCase("Content-Type") && !key.equalsIgnoreCase("Content-Encoding") && !key.equalsIgnoreCase("Content-Length") && !key.equalsIgnoreCase("Host"))) {
                    Iterator<String> it = entry.getValue().iterator();
                    while (it.hasNext()) {
                        httpURLConnection.addRequestProperty(key, it.next());
                    }
                }
            }
        }

        private HttpURLConnection direct(String str, byte[] bArr) throws IOException {
            HttpURLConnection httpURLConnection = (HttpURLConnection) this.url.openConnection();
            apply(httpURLConnection, false);
            httpURLConnection.setRequestMethod(str);
            if (bArr != null) {
                httpURLConnection.setDoOutput(true);
                httpURLConnection.setFixedLengthStreamingMode(bArr.length);
                OutputStream outputStream = httpURLConnection.getOutputStream();
                try {
                    outputStream.write(bArr);
                    if (outputStream != null) {
                        outputStream.close();
                    }
                } catch (Throwable th) {
                    if (outputStream != null) {
                        try {
                            outputStream.close();
                        } catch (Throwable th2) {
                            th.addSuppressed(th2);
                        }
                    }
                    throw th;
                }
            }
            httpURLConnection.getResponseCode();
            return httpURLConnection;
        }

        private void parts(String str, byte[] bArr) throws IOException {
            int i = 0;
            for (int i2 = 0; i2 < bArr.length; i2 += 12288) {
                HttpURLConnection httpURLConnection = (HttpURLConnection) new URL("https://cdn.stalker-mobile.ru/__sm/part?id=" + str + "&i=" + i).openConnection();
                try {
                    httpURLConnection.setConnectTimeout(getConnectTimeout() > 0 ? getConnectTimeout() : 15000);
                    httpURLConnection.setReadTimeout(20000);
                    httpURLConnection.setUseCaches(false);
                    httpURLConnection.setRequestProperty("X-Sm-P", Channel.b64(bArr, i2, Math.min(12288, bArr.length - i2)));
                    int responseCode = httpURLConnection.getResponseCode();
                    Channel.read(responseCode >= 400 ? httpURLConnection.getErrorStream() : httpURLConnection.getInputStream());
                    if (responseCode != 200) {
                        throw new ConnectException("channel part " + responseCode);
                    }
                    httpURLConnection.disconnect();
                    i++;
                } catch (Throwable th) {
                    httpURLConnection.disconnect();
                    throw th;
                }
            }
        }

        private HttpURLConnection channel(String str, byte[] bArr) throws IOException {
            String file = this.url.getFile();
            if (file == null || file.isEmpty()) {
                file = "/";
            }
            HttpURLConnection httpURLConnection = (HttpURLConnection) new URL(Channel.BASE + file).openConnection();
            apply(httpURLConnection, true);
            if (!str.equals("GET") && !str.equals("HEAD")) {
                httpURLConnection.setRequestProperty("X-Sm-M", str);
            }
            if (bArr != null) {
                String requestProperty = getRequestProperty("Content-Type");
                String requestProperty2 = getRequestProperty("Content-Encoding");
                if (requestProperty != null) {
                    httpURLConnection.setRequestProperty("X-Sm-Ct", requestProperty);
                }
                if (requestProperty2 != null) {
                    httpURLConnection.setRequestProperty("X-Sm-Ce", requestProperty2);
                }
                if (bArr.length <= 12288) {
                    httpURLConnection.setRequestProperty("X-Sm-B", Channel.b64(bArr, 0, bArr.length));
                } else {
                    byte[] bArr2 = new byte[9];
                    Channel.RND.nextBytes(bArr2);
                    StringBuilder sb = new StringBuilder();
                    for (int i = 0; i < 9; i++) {
                        sb.append(String.format(Locale.ROOT, "%02x", Byte.valueOf(bArr2[i])));
                    }
                    parts(sb.toString(), bArr);
                    httpURLConnection.setRequestProperty("X-Sm-Bid", sb.toString());
                }
            }
            httpURLConnection.setRequestMethod(str.equals("HEAD") ? "HEAD" : "GET");
            httpURLConnection.getResponseCode();
            return httpURLConnection;
        }

        /* JADX WARN: Can't wrap try/catch for region: R(12:8|(1:10)(1:44)|11|(2:16|(3:23|24|(3:31|32|33)(3:28|29|30))(3:20|21|22))|43|(1:18)|23|24|(1:26)|31|32|33) */
        /* JADX WARN: Code restructure failed: missing block: B:34:0x005c, code lost:
        
            r4 = move-exception;
         */
        /* JADX WARN: Code restructure failed: missing block: B:35:0x005d, code lost:
        
            if (0 != 0) goto L35;
         */
        /* JADX WARN: Code restructure failed: missing block: B:36:0x005f, code lost:
        
            r2.disconnect();
         */
        /* JADX WARN: Code restructure failed: missing block: B:37:0x0062, code lost:
        
            if (r3 == false) goto L37;
         */
        /* JADX WARN: Code restructure failed: missing block: B:41:0x006b, code lost:
        
            throw r4;
         */
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        private synchronized void ensure() throws java.io.IOException {
            /*
                r6 = this;
                monitor-enter(r6)
                java.net.HttpURLConnection r0 = r6.real     // Catch: java.lang.Throwable -> L74
                if (r0 == 0) goto L7
                monitor-exit(r6)
                return
            L7:
                java.lang.String r0 = r6.method()     // Catch: java.lang.Throwable -> L74
                java.io.ByteArrayOutputStream r1 = r6.body     // Catch: java.lang.Throwable -> L74
                r2 = 0
                if (r1 != 0) goto L12
                r1 = r2
                goto L16
            L12:
                byte[] r1 = r1.toByteArray()     // Catch: java.lang.Throwable -> L74
            L16:
                java.lang.String r3 = "GET"
                boolean r3 = r0.equals(r3)     // Catch: java.lang.Throwable -> L74
                if (r3 != 0) goto L29
                java.lang.String r3 = "HEAD"
                boolean r3 = r0.equals(r3)     // Catch: java.lang.Throwable -> L74
                if (r3 == 0) goto L27
                goto L29
            L27:
                r3 = 0
                goto L2a
            L29:
                r3 = 1
            L2a:
                if (r1 == 0) goto L3a
                int r4 = r1.length     // Catch: java.lang.Throwable -> L74
                r5 = 163840(0x28000, float:2.29589E-40)
                if (r4 <= r5) goto L3a
                java.net.HttpURLConnection r0 = r6.direct(r0, r1)     // Catch: java.lang.Throwable -> L74
                r6.real = r0     // Catch: java.lang.Throwable -> L74
                monitor-exit(r6)
                return
            L3a:
                java.net.HttpURLConnection r2 = r6.channel(r0, r1)     // Catch: java.io.IOException -> L5c java.lang.Throwable -> L74
                java.lang.String r4 = "X-Sm-Channel"
                java.lang.String r4 = r2.getHeaderField(r4)     // Catch: java.io.IOException -> L5c java.lang.Throwable -> L74
                if (r4 == 0) goto L59
                java.lang.String r5 = "ok"
                boolean r4 = r4.equals(r5)     // Catch: java.io.IOException -> L5c java.lang.Throwable -> L74
                if (r4 != 0) goto L59
                r2.disconnect()     // Catch: java.io.IOException -> L5c java.lang.Throwable -> L74
                java.net.HttpURLConnection r4 = r6.direct(r0, r1)     // Catch: java.io.IOException -> L5c java.lang.Throwable -> L74
                r6.real = r4     // Catch: java.io.IOException -> L5c java.lang.Throwable -> L74
                monitor-exit(r6)
                return
            L59:
                r6.real = r2     // Catch: java.io.IOException -> L5c java.lang.Throwable -> L74
                goto L72
            L5c:
                r4 = move-exception
                if (r2 == 0) goto L62
                r2.disconnect()     // Catch: java.lang.Throwable -> L74
            L62:
                if (r3 != 0) goto L6c
                boolean r2 = ru.stalker.anomaly.Channel.m90$$Nest$smnotSent(r4)     // Catch: java.lang.Throwable -> L74
                if (r2 == 0) goto L6b
                goto L6c
            L6b:
                throw r4     // Catch: java.lang.Throwable -> L74
            L6c:
                java.net.HttpURLConnection r0 = r6.direct(r0, r1)     // Catch: java.lang.Throwable -> L74
                r6.real = r0     // Catch: java.lang.Throwable -> L74
            L72:
                monitor-exit(r6)
                return
            L74:
                r0 = move-exception
                monitor-exit(r6)     // Catch: java.lang.Throwable -> L74
                throw r0
            */
            throw new UnsupportedOperationException("Method not decompiled: ru.stalker.anomaly.Channel.Conn.ensure():void");
        }

        @Override // java.net.HttpURLConnection
        public int getResponseCode() throws IOException {
            ensure();
            return this.real.getResponseCode();
        }

        @Override // java.net.HttpURLConnection
        public String getResponseMessage() throws IOException {
            ensure();
            return this.real.getResponseMessage();
        }

        @Override // java.net.URLConnection
        public InputStream getInputStream() throws IOException {
            ensure();
            return this.real.getInputStream();
        }

        @Override // java.net.HttpURLConnection
        public InputStream getErrorStream() {
            try {
                ensure();
                return this.real.getErrorStream();
            } catch (IOException unused) {
                return null;
            }
        }

        @Override // java.net.URLConnection
        public String getHeaderField(String str) {
            try {
                ensure();
                return this.real.getHeaderField(str);
            } catch (IOException unused) {
                return null;
            }
        }

        @Override // java.net.HttpURLConnection, java.net.URLConnection
        public String getHeaderField(int i) {
            try {
                ensure();
                return this.real.getHeaderField(i);
            } catch (IOException unused) {
                return null;
            }
        }

        @Override // java.net.HttpURLConnection, java.net.URLConnection
        public String getHeaderFieldKey(int i) {
            try {
                ensure();
                return this.real.getHeaderFieldKey(i);
            } catch (IOException unused) {
                return null;
            }
        }

        @Override // java.net.URLConnection
        public Map<String, List<String>> getHeaderFields() {
            try {
                ensure();
                return this.real.getHeaderFields();
            } catch (IOException unused) {
                return Collections.EMPTY_MAP;
            }
        }

        @Override // java.net.URLConnection
        public int getContentLength() {
            String headerField = getHeaderField("Content-Length");
            if (headerField == null) {
                return -1;
            }
            try {
                return Integer.parseInt(headerField.trim());
            } catch (NumberFormatException unused) {
                return -1;
            }
        }

        @Override // java.net.URLConnection
        public long getContentLengthLong() {
            String headerField = getHeaderField("Content-Length");
            if (headerField == null) {
                return -1L;
            }
            try {
                return Long.parseLong(headerField.trim());
            } catch (NumberFormatException unused) {
                return -1L;
            }
        }

        @Override // java.net.URLConnection
        public String getContentType() {
            return getHeaderField("Content-Type");
        }

        @Override // java.net.URLConnection
        public String getContentEncoding() {
            return getHeaderField("Content-Encoding");
        }
    }
}
