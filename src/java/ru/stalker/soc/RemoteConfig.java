package ru.stalker.soc;

import android.content.Context;
import android.content.SharedPreferences;
import android.os.Handler;
import android.os.Looper;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.nio.charset.StandardCharsets;
import org.json.JSONObject;

/* loaded from: classes2.dex */
final class RemoteConfig {
    private static final String PREF = "rc_texts";
    static final String URL_API = "https://stalker-mobile.ru/api/launcher-config?g=soc";
    private static Context app;
    private static JSONObject texts;

    private RemoteConfig() {
    }

    private static synchronized JSONObject texts(Context context) {
        synchronized (RemoteConfig.class) {
            if (app == null && context != null) {
                app = context.getApplicationContext();
            }
            if (texts == null) {
                if (context == null) {
                    return new JSONObject();
                }
                try {
                    texts = new JSONObject(prefs(context).getString(PREF, "{}"));
                } catch (Exception unused) {
                    texts = new JSONObject();
                }
            }
            return texts;
        }
    }

    static String text(Context context, String str, String str2) {
        String optString = texts(context).optString(str, "");
        return optString.isEmpty() ? str2 : optString;
    }

    static String text(String str, String str2) {
        return text(app, str, str2);
    }

    static boolean hidden(String str) {
        return str == null || str.trim().equals("-");
    }

    static void refreshAsync(Context context, final Runnable runnable) {
        final Context applicationContext = context.getApplicationContext();
        final Handler handler = new Handler(Looper.getMainLooper());
        new Thread(new Runnable() { // from class: ru.stalker.soc.RemoteConfig$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                RemoteConfig.lambda$refreshAsync$0(applicationContext, runnable, handler);
            }
        }, "remote-config").start();
    }

    static /* synthetic */ void lambda$refreshAsync$0(Context context, Runnable runnable, Handler handler) {
        HttpURLConnection httpURLConnection = null;
        try {
            HttpURLConnection open = Channel.open(URL_API);
            open.setConnectTimeout(8000);
            open.setReadTimeout(12000);
            if (open.getResponseCode() != 200) {
                if (open != null) {
                    open.disconnect();
                    return;
                }
                return;
            }
            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
            InputStream inputStream = open.getInputStream();
            try {
                byte[] bArr = new byte[8192];
                while (true) {
                    int read = inputStream.read(bArr);
                    if (read <= 0 || byteArrayOutputStream.size() >= 262144) {
                        break;
                    } else {
                        byteArrayOutputStream.write(bArr, 0, read);
                    }
                }
                if (inputStream != null) {
                    inputStream.close();
                }
                JSONObject jSONObject = new JSONObject(byteArrayOutputStream.toString(StandardCharsets.UTF_8.name()));
                if (!"soc".equals(jSONObject.optString("game"))) {
                    if (open != null) {
                        open.disconnect();
                        return;
                    }
                    return;
                }
                JSONObject optJSONObject = jSONObject.optJSONObject("texts");
                if (optJSONObject == null) {
                    optJSONObject = new JSONObject();
                }
                String jSONObject2 = optJSONObject.toString();
                synchronized (RemoteConfig.class) {
                    JSONObject jSONObject3 = texts;
                    if (jSONObject3 == null || !jSONObject2.equals(jSONObject3.toString())) {
                        texts = optJSONObject;
                        prefs(context).edit().putString(PREF, jSONObject2).apply();
                        if (runnable != null) {
                            handler.post(runnable);
                        }
                        if (open != null) {
                            open.disconnect();
                        }
                    } else if (open != null) {
                        open.disconnect();
                    }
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
        } catch (Exception unused) {
            if (0 != 0) {
                httpURLConnection.disconnect();
            }
        } catch (Throwable th3) {
            if (0 != 0) {
                httpURLConnection.disconnect();
            }
            throw th3;
        }
    }

    private static SharedPreferences prefs(Context context) {
        return context.getSharedPreferences("launcher", 4);
    }
}
