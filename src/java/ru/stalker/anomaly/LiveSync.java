package ru.stalker.anomaly;

import android.content.Context;
import android.util.Log;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.HashMap;
import java.util.Locale;
import java.util.Map;
import org.json.JSONException;
import org.json.JSONObject;
import ru.stalker.anomaly.ShopApi;

/* loaded from: classes.dex */
final class LiveSync {
    static final String PREF_ON = "live_on";
    static final boolean RELEASED = true;
    private static volatile long fetchedAt;
    static final Map<Integer, JSONObject> meets = new HashMap();

    private LiveSync() {
    }

    static boolean on(Context context) {
        return context.getSharedPreferences("launcher_anomaly", 4).getBoolean(PREF_ON, RELEASED);
    }

    static void setOn(Context context, boolean z) {
        context.getSharedPreferences("launcher_anomaly", 4).edit().putBoolean(PREF_ON, z).apply();
    }

    static void setGlobal(final Context context, final boolean z) {
        setOn(context, z);
        new Thread(new Runnable() { // from class: ru.stalker.anomaly.LiveSync$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                LiveSync.lambda$setGlobal$0(context, z);
            }
        }, "live-mode").start();
    }

    static /* synthetic */ void lambda$setGlobal$0(Context context, boolean z) {
        try {
            if (SocialApi.id(context) != null) {
                SocialApi.post("live", body("action", "mode", "mode", z ? "open" : "off"));
            }
        } catch (Exception unused) {
        }
    }

    private static String clean(String str) {
        return (str == null || "null".equals(str)) ? "" : str.replaceAll("[|\\r\\n]", " ").trim();
    }

    static JSONObject body(Object... objArr) {
        JSONObject body = SocialApi.body(objArr);
        try {
            body.put("g", "anomaly");
        } catch (JSONException unused) {
        }
        return body;
    }

    /* JADX WARN: Code restructure failed: missing block: B:79:0x025d, code lost:
    
        r10 = "нет связи";
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    static void fetch(android.content.Context r10, java.io.File r11) {
        /*
            Method dump skipped, instructions count: 699
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.anomaly.LiveSync.fetch(android.content.Context, java.io.File):void");
    }

    static synchronized void log(File file, String str) {
        String str2;
        FileOutputStream fileOutputStream;
        synchronized (LiveSync.class) {
            Log.i("StalkerLive", str);
            if (file == null) {
                return;
            }
            File file2 = new File(file.getParentFile(), "logs");
            File file3 = new File(file2, "live_sync.txt");
            try {
                if (!file2.isDirectory()) {
                    file2.mkdirs();
                }
                if (file3.length() > 131072) {
                    byte[] readAllBytes = Files.readAllBytes(file3.toPath());
                    FileOutputStream fileOutputStream2 = new FileOutputStream(file3);
                    try {
                        fileOutputStream2.write(readAllBytes, readAllBytes.length / 2, readAllBytes.length - (readAllBytes.length / 2));
                        fileOutputStream2.close();
                    } catch (Throwable th) {
                        try {
                            fileOutputStream2.close();
                        } catch (Throwable th2) {
                            th.addSuppressed(th2);
                        }
                        throw th;
                    }
                }
                str2 = new SimpleDateFormat("MM-dd HH:mm:ss", Locale.US).format(new Date()) + " " + str + "\n";
                fileOutputStream = new FileOutputStream(file3, RELEASED);
            } catch (Exception unused) {
            }
            try {
                fileOutputStream.write(str2.getBytes(StandardCharsets.UTF_8));
                fileOutputStream.close();
            } catch (Throwable th3) {
                try {
                    fileOutputStream.close();
                } catch (Throwable th4) {
                    th3.addSuppressed(th4);
                }
                throw th3;
            }
        }
    }

    private static void write(File file, String str) throws IOException {
        File file2 = new File(file.getPath() + ".tmp");
        FileOutputStream fileOutputStream = new FileOutputStream(file2);
        try {
            fileOutputStream.write(str.getBytes(StandardCharsets.UTF_8));
            fileOutputStream.close();
            if (file2.renameTo(file)) {
                return;
            }
            file.delete();
            file2.renameTo(file);
        } catch (Throwable th) {
            try {
                fileOutputStream.close();
            } catch (Throwable th2) {
                th.addSuppressed(th2);
            }
            throw th;
        }
    }

    static void snap(Context context, String str) {
        int i;
        String str2;
        if (str == null || str.isEmpty() || !on(context)) {
            return;
        }
        String[] split = str.split("\\|", -1);
        if (split.length >= 5) {
            if (split[0].isEmpty() && split[1].isEmpty()) {
                return;
            }
            try {
                try {
                    i = Integer.parseInt(split[3]);
                } catch (Exception e) {
                    log(SocialApi.shopDir, "snap: ошибка " + String.valueOf(e));
                    return;
                }
            } catch (NumberFormatException unused) {
                i = 0;
            }
            ShopApi.Reply post = SocialApi.post("live", body("action", "snap", "outfit", split[0], "weapon", split[1], "weapon2", split[2], "rank", Integer.valueOf(i), "level", split[4]));
            if (post == null || !post.ok()) {
                File file = SocialApi.shopDir;
                if (post == null) {
                    str2 = "нет связи";
                } else {
                    str2 = "код " + post.code;
                }
                log(file, "snap: облик не отправлен (" + str2 + ")");
            }
        }
    }

    static JSONObject meet(int i) {
        JSONObject jSONObject;
        Map<Integer, JSONObject> map = meets;
        synchronized (map) {
            jSONObject = map.get(Integer.valueOf(i));
        }
        return jSONObject;
    }
}
