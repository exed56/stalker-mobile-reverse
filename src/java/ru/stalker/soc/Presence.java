package ru.stalker.soc;

import android.os.Handler;
import android.os.Looper;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.nio.charset.StandardCharsets;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.ThreadFactory;
import org.json.JSONObject;
import ru.stalker.soc.Presence;

/* loaded from: classes2.dex */
final class Presence {
    private static final long PERIOD_MS = 60000;
    static final String URL_API = "https://stalker-mobile.ru/api/presence";
    private static String id;
    private static boolean running;
    private static String version;
    private static final Handler main = new Handler(Looper.getMainLooper());
    private static final ExecutorService IO = Executors.newSingleThreadExecutor(new ThreadFactory() { // from class: ru.stalker.soc.Presence$$ExternalSyntheticLambda0
        @Override // java.util.concurrent.ThreadFactory
        public final Thread newThread(Runnable runnable) {
            return Presence.lambda$static$0(runnable);
        }
    });
    private static final Runnable tick = new AnonymousClass1();

    interface Result {
        void done(int i, int i2);
    }

    static /* synthetic */ Thread lambda$static$0(Runnable runnable) {
        Thread thread = new Thread(runnable, "presence");
        thread.setDaemon(true);
        return thread;
    }

    /* renamed from: ru.stalker.soc.Presence$1, reason: invalid class name */
    class AnonymousClass1 implements Runnable {
        AnonymousClass1() {
        }

        @Override // java.lang.Runnable
        public void run() {
            if (Presence.running) {
                final String str = Presence.id;
                final String str2 = Presence.version;
                try {
                    Presence.IO.execute(new Runnable() { // from class: ru.stalker.soc.Presence$1$$ExternalSyntheticLambda0
                        @Override // java.lang.Runnable
                        public final void run() {
                            Presence.post(str, str2);
                        }
                    });
                } catch (Throwable unused) {
                }
                Presence.main.postDelayed(this, Presence.PERIOD_MS);
            }
        }
    }

    private Presence() {
    }

    static void start(String str, String str2) {
        if (str == null || str.isEmpty()) {
            return;
        }
        id = str;
        version = str2;
        if (running) {
            return;
        }
        running = true;
        main.post(tick);
    }

    static void stop() {
        running = false;
        main.removeCallbacks(tick);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void post(String str, String str2) {
        HttpURLConnection httpURLConnection = null;
        try {
            JSONObject jSONObject = new JSONObject();
            jSONObject.put("id", str);
            jSONObject.put("state", "game");
            if (str2 == null) {
                str2 = "";
            }
            jSONObject.put("v", str2);
            httpURLConnection = Channel.open(URL_API);
            httpURLConnection.setConnectTimeout(8000);
            httpURLConnection.setReadTimeout(8000);
            httpURLConnection.setRequestMethod("POST");
            httpURLConnection.setDoOutput(true);
            httpURLConnection.setRequestProperty("Content-Type", "application/json");
            OutputStream outputStream = httpURLConnection.getOutputStream();
            try {
                outputStream.write(jSONObject.toString().getBytes(StandardCharsets.UTF_8));
                if (outputStream != null) {
                    outputStream.close();
                }
                httpURLConnection.getResponseCode();
                if (httpURLConnection != null) {
                    httpURLConnection.disconnect();
                }
            } finally {
            }
        } catch (Exception unused) {
            if (httpURLConnection != null) {
                httpURLConnection.disconnect();
            }
        } catch (Throwable th) {
            if (httpURLConnection != null) {
                httpURLConnection.disconnect();
            }
            throw th;
        }
    }

    static void fetch(final Result result) {
        new Thread(new Runnable() { // from class: ru.stalker.soc.Presence$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                Presence.lambda$fetch$2(Presence.Result.this);
            }
        }, "presence-fetch").start();
    }

    static /* synthetic */ void lambda$fetch$2(final Result result) {
        int i;
        final int i2;
        final int i3 = -1;
        HttpURLConnection httpURLConnection = null;
        try {
            try {
                httpURLConnection = Channel.open(URL_API);
                httpURLConnection.setConnectTimeout(8000);
                httpURLConnection.setReadTimeout(8000);
                if (httpURLConnection.getResponseCode() == 200) {
                    JSONObject jSONObject = new JSONObject(read(httpURLConnection.getInputStream()));
                    i = jSONObject.optInt("playing", -1);
                    try {
                        i2 = jSONObject.optInt("today", -1);
                        i3 = i;
                    } catch (Exception unused) {
                        if (httpURLConnection != null) {
                            httpURLConnection.disconnect();
                        }
                        i2 = -1;
                        i3 = i;
                        main.post(new Runnable() { // from class: ru.stalker.soc.Presence$$ExternalSyntheticLambda2
                            @Override // java.lang.Runnable
                            public final void run() {
                                Presence.Result.this.done(i3, i2);
                            }
                        });
                    }
                } else {
                    i2 = -1;
                }
            } finally {
                if (httpURLConnection != null) {
                    httpURLConnection.disconnect();
                }
            }
        } catch (Exception unused2) {
            i = -1;
        }
        main.post(new Runnable() { // from class: ru.stalker.soc.Presence$$ExternalSyntheticLambda2
            @Override // java.lang.Runnable
            public final void run() {
                Presence.Result.this.done(i3, i2);
            }
        });
    }

    private static String read(InputStream inputStream) throws IOException {
        try {
            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
            try {
                byte[] bArr = new byte[4096];
                int i = 0;
                while (true) {
                    int read = inputStream.read(bArr);
                    if (read <= 0 || (i = i + read) >= 65536) {
                        break;
                    }
                    byteArrayOutputStream.write(bArr, 0, read);
                }
                String str = new String(byteArrayOutputStream.toByteArray(), StandardCharsets.UTF_8);
                byteArrayOutputStream.close();
                if (inputStream != null) {
                    inputStream.close();
                }
                return str;
            } finally {
            }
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
}
