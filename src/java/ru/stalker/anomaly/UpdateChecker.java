package ru.stalker.anomaly;

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.os.Build;
import android.os.Handler;
import android.util.Base64;
import android.util.Log;
import java.io.BufferedReader;
import java.io.File;
import java.io.IOException;
import java.io.InputStreamReader;
import java.net.HttpURLConnection;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.security.KeyFactory;
import java.security.PublicKey;
import java.security.Signature;
import java.security.spec.X509EncodedKeySpec;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.LinkedHashSet;
import java.util.List;
import org.json.JSONArray;
import org.json.JSONObject;
import ru.stalker.anomaly.UpdateChecker;

/* loaded from: classes.dex */
final class UpdateChecker {
    private static final String CHANNEL = "updates";
    static final String EXTRA_SHOW = "show_update";
    private static final int JOB_ID = 4201;
    private static final long JOB_PERIOD_MS = 21600000;
    static final String[] MIRRORS = {"https://stalker-mobile.ru/files/update/", "http://64.188.91.228/files/update/", "https://storage.yandexcloud.net/stalker-mobile-update/update/"};
    private static final int NOTIFICATION_ID = 4202;
    private static final String PUBLIC_KEY = "MFkwEwYHKoZIzj0CAQYIKoZIzj0DAQcDQgAE0ZXaWGMIxctg7Xt2RrDlMA9dd1Ctu9fQ6zOlByksv9gNlgbpZxSr/HHGv8QKIH9kp21LsFshnAF8r3hez2zrHw==";
    static final String SITE = "https://stalker-mobile.ru/";
    static final String URL_APK = "https://stalker-mobile.ru/obnovlenie/anomaly";
    static final String URL_VERSION = "https://stalker-mobile.ru/api/version";

    interface Result {
        void done(Info info);
    }

    static void checkAsync(Context context, Result result) {
    }

    static void schedule(Context context) {
    }

    static final class Info {
        String changelog;
        final ArrayList<String> download = new ArrayList<>();
        long size;
        String version;

        Info() {
        }

        String downloadUrl() {
            return this.download.isEmpty() ? UpdateChecker.URL_APK : this.download.get(0);
        }
    }

    private UpdateChecker() {
    }

    static SharedPreferences prefs(Context context) {
        return context.getSharedPreferences("launcher_anomaly", 4);
    }

    static String installedVersion(Context context) {
        try {
            return context.getPackageManager().getPackageInfo(context.getPackageName(), 0).versionName;
        } catch (Exception unused) {
            return "0";
        }
    }

    static int compare(String str, String str2) {
        String[] split = str.trim().split("[^0-9]+");
        String[] split2 = str2.trim().split("[^0-9]+");
        int max = Math.max(split.length, split2.length);
        int i = 0;
        while (i < max) {
            int parse = (i >= split.length || split[i].isEmpty()) ? 0 : parse(split[i]);
            int parse2 = (i >= split2.length || split2[i].isEmpty()) ? 0 : parse(split2[i]);
            if (parse != parse2) {
                return parse < parse2 ? -1 : 1;
            }
            i++;
        }
        return 0;
    }

    private static int parse(String str) {
        try {
            return Integer.parseInt(str);
        } catch (NumberFormatException unused) {
            return 0;
        }
    }

    static Info fetch(Context context) {
        Info fetchSigned = fetchSigned(context);
        return fetchSigned != null ? fetchSigned : fetchLegacy();
    }

    static boolean verify(String str, String str2) {
        try {
            PublicKey generatePublic = KeyFactory.getInstance("EC").generatePublic(new X509EncodedKeySpec(Base64.decode(PUBLIC_KEY, 0)));
            Signature signature = Signature.getInstance("SHA256withECDSA");
            signature.initVerify(generatePublic);
            signature.update(str.getBytes(StandardCharsets.UTF_8));
            return signature.verify(Base64.decode(str2, 0));
        } catch (Exception unused) {
            return false;
        }
    }

    static List<String> bases(Context context) {
        LinkedHashSet linkedHashSet = new LinkedHashSet();
        File devBasesFile = ShopApi.devDevice() ? devBasesFile(context) : null;
        if (devBasesFile != null && devBasesFile.isFile()) {
            try {
                for (String str : new String(Files.readAllBytes(devBasesFile.toPath()), StandardCharsets.UTF_8).split("\n")) {
                    if (str.trim().startsWith("http")) {
                        linkedHashSet.add(str.trim());
                    }
                }
            } catch (Exception unused) {
            }
            if (!linkedHashSet.isEmpty()) {
                return new ArrayList(linkedHashSet);
            }
        }
        linkedHashSet.addAll(Arrays.asList(MIRRORS));
        for (String str2 : prefs(context).getString("upd_mirrors", "").split("\n")) {
            if (str2.startsWith("http")) {
                linkedHashSet.add(str2);
            }
        }
        return new ArrayList(linkedHashSet);
    }

    private static File devBasesFile(Context context) {
        return new File(context.getDir("files_anomaly", 0), "update_bases");
    }

    static Info fetchSigned(Context context) {
        for (String str : bases(context)) {
            try {
                JSONObject jSONObject = new JSONObject(get(str + "anomaly.json"));
                String string = jSONObject.getString("payload");
                if (verify(string, jSONObject.getString("sig"))) {
                    JSONObject jSONObject2 = new JSONObject(string);
                    if ("anomaly".equals(jSONObject2.optString("game"))) {
                        Info info = new Info();
                        info.version = jSONObject2.optString("version", "");
                        info.size = jSONObject2.optLong("size", 0L);
                        info.changelog = jSONObject2.optString("changelog", "");
                        if (!info.version.isEmpty()) {
                            String optString = jSONObject2.optString("page");
                            ArrayList<String> arrayList = info.download;
                            if (!optString.startsWith(SITE)) {
                                optString = URL_APK;
                            }
                            arrayList.add(optString);
                            JSONArray optJSONArray = jSONObject2.optJSONArray("apk");
                            ArrayList arrayList2 = new ArrayList();
                            for (int i = 0; optJSONArray != null && i < optJSONArray.length(); i++) {
                                String optString2 = optJSONArray.optString(i);
                                if (optString2.startsWith("http")) {
                                    if (optString2.startsWith(SITE)) {
                                        arrayList2.add(optString2);
                                    } else {
                                        info.download.add(optString2);
                                    }
                                }
                            }
                            info.download.addAll(arrayList2);
                            JSONArray optJSONArray2 = jSONObject2.optJSONArray("mirrors");
                            if (optJSONArray2 != null && optJSONArray2.length() > 0) {
                                StringBuilder sb = new StringBuilder();
                                for (int i2 = 0; i2 < optJSONArray2.length(); i2++) {
                                    if (optJSONArray2.optString(i2).startsWith("http")) {
                                        sb.append(optJSONArray2.optString(i2));
                                        sb.append('\n');
                                    }
                                }
                                prefs(context).edit().putString("upd_mirrors", sb.toString()).apply();
                            }
                            Log.i("StalkerUpdate", "версия " + info.version + " из " + str);
                            return info;
                        }
                    }
                } else {
                    Log.w("StalkerUpdate", "файл версии с неверной подписью: " + str);
                }
            } catch (Exception unused) {
            }
        }
        return null;
    }

    private static String get(String str) throws IOException {
        HttpURLConnection open = Channel.open(str);
        try {
            open.setConnectTimeout(8000);
            open.setReadTimeout(12000);
            open.setRequestProperty("User-Agent", "StalkerMobileLauncher (Android " + Build.VERSION.RELEASE + ")");
            if (open.getResponseCode() != 200) {
                throw new IOException("HTTP " + open.getResponseCode());
            }
            StringBuilder sb = new StringBuilder();
            BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(open.getInputStream(), StandardCharsets.UTF_8));
            while (true) {
                try {
                    String readLine = bufferedReader.readLine();
                    if (readLine == null) {
                        bufferedReader.close();
                        return sb.toString();
                    }
                    sb.append(readLine);
                    sb.append('\n');
                } finally {
                }
            }
        } finally {
            open.disconnect();
        }
    }

    static Info fetchLegacy() {
        HttpURLConnection httpURLConnection;
        HttpURLConnection httpURLConnection2 = null;
        try {
            httpURLConnection = Channel.open("https://stalker-mobile.ru/api/version?g=anomaly");
        } catch (Exception unused) {
            httpURLConnection = null;
        } catch (Throwable th) {
            th = th;
        }
        try {
            httpURLConnection.setConnectTimeout(10000);
            httpURLConnection.setReadTimeout(15000);
            httpURLConnection.setRequestProperty("User-Agent", "StalkerMobileLauncher (Android " + Build.VERSION.RELEASE + ")");
            if (httpURLConnection.getResponseCode() != 200) {
                if (httpURLConnection != null) {
                    httpURLConnection.disconnect();
                }
                return null;
            }
            StringBuilder sb = new StringBuilder();
            BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(httpURLConnection.getInputStream(), StandardCharsets.UTF_8));
            while (true) {
                try {
                    String readLine = bufferedReader.readLine();
                    if (readLine == null) {
                        break;
                    }
                    sb.append(readLine);
                    sb.append('\n');
                } catch (Throwable th2) {
                    try {
                        bufferedReader.close();
                    } catch (Throwable th3) {
                        th2.addSuppressed(th3);
                    }
                    throw th2;
                }
            }
            bufferedReader.close();
            JSONObject jSONObject = new JSONObject(sb.toString());
            if (!"anomaly".equals(jSONObject.optString("game"))) {
                if (httpURLConnection != null) {
                    httpURLConnection.disconnect();
                }
                return null;
            }
            Info info = new Info();
            info.version = jSONObject.optString("version", "");
            info.size = jSONObject.optLong("size", 0L);
            info.changelog = jSONObject.optString("changelog", "");
            if (!jSONObject.optString("page").isEmpty()) {
                info.download.add(jSONObject.optString("page"));
            }
            Info info2 = info.version.isEmpty() ? null : info;
            if (httpURLConnection != null) {
                httpURLConnection.disconnect();
            }
            return info2;
        } catch (Exception unused2) {
            if (httpURLConnection != null) {
                httpURLConnection.disconnect();
            }
            return null;
        } catch (Throwable th4) {
            th = th4;
            httpURLConnection2 = httpURLConnection;
            if (httpURLConnection2 != null) {
                httpURLConnection2.disconnect();
            }
            throw th;
        }
    }

    static boolean isNewer(Context context, Info info) {
        return info != null && compare(info.version, installedVersion(context)) > 0;
    }

    static Info cached(Context context) {
        SharedPreferences prefs = prefs(context);
        Info info = new Info();
        info.version = prefs.getString("upd_version", null);
        if (info.version == null) {
            return null;
        }
        info.size = prefs.getLong("upd_size", 0L);
        info.changelog = prefs.getString("upd_changelog", "");
        for (String str : prefs.getString("upd_download", "").split("\n")) {
            if (str.startsWith("http")) {
                info.download.add(str);
            }
        }
        if (isNewer(context, info)) {
            return info;
        }
        return null;
    }

    private static void remember(Context context, Info info) {
        prefs(context).edit().putString("upd_version", info.version).putLong("upd_size", info.size).putString("upd_changelog", info.changelog).putString("upd_download", String.join("\n", info.download)).apply();
    }

    private static /* synthetic */ void lambda$checkAsync$1(Context context, Handler handler, final Result result) {
        final Info fetch = fetch(context);
        if (fetch != null) {
            prefs(context).edit().putLong("upd_checked_at", System.currentTimeMillis()).apply();
            remember(context, fetch);
        }
        if (fetch == null) {
            fetch = cached(context);
        } else if (!isNewer(context, fetch)) {
            fetch = null;
        }
        handler.post(new Runnable() { // from class: ru.stalker.anomaly.UpdateChecker$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                UpdateChecker.Result.this.done(fetch);
            }
        });
    }

    static void notifyIfNew(Context context, Info info) {
        NotificationManager notificationManager;
        if (isNewer(context, info)) {
            remember(context, info);
            SharedPreferences prefs = prefs(context);
            if (info.version.equals(prefs.getString("upd_notified", null)) || (notificationManager = (NotificationManager) context.getSystemService("notification")) == null) {
                return;
            }
            NotificationChannel notificationChannel = new NotificationChannel(CHANNEL, "Новые версии", 3);
            notificationChannel.setDescription("Сообщает, когда выходит новая версия порта «Аномалии»");
            notificationManager.createNotificationChannel(notificationChannel);
            PendingIntent activity = PendingIntent.getActivity(context, 0, new Intent(context, (Class<?>) LauncherActivity.class).putExtra("show_update", true).addFlags(335544320), 201326592);
            Notification.Builder builder = new Notification.Builder(context, CHANNEL);
            builder.setSmallIcon(android.R.drawable.stat_sys_download_done).setContentTitle("Вышла версия " + info.version).setContentText("«Аномалия»: нажмите, чтобы посмотреть изменения и скачать").setStyle(new Notification.BigTextStyle().bigText(firstLines(info.changelog, 6))).setContentIntent(activity).setAutoCancel(true);
            try {
                notificationManager.notify(NOTIFICATION_ID, builder.build());
                prefs.edit().putString("upd_notified", info.version).apply();
            } catch (SecurityException unused) {
            }
        }
    }

    static void cancelNotification(Context context) {
        NotificationManager notificationManager = (NotificationManager) context.getSystemService("notification");
        if (notificationManager != null) {
            notificationManager.cancel(NOTIFICATION_ID);
        }
    }

    static String releaseNotes(String str) {
        if (str == null) {
            return "";
        }
        return str.replace("\r\n", "\n").replace("**", "").replace("__", "").replace("`", "").replaceAll("(?m)^[ \t]*#{1,6}[ \t]+", "").replaceAll("(?m)^[ \t]*[-*][ \t]+", "• ").replaceAll("\\[([^\\]\\r\\n]+)\\]\\((https?://[^)\\s]+)\\)", "$1 ($2)").trim();
    }

    static String firstLines(String str, int i) {
        StringBuilder sb = new StringBuilder();
        int i2 = 0;
        for (String str2 : releaseNotes(str).split("\n")) {
            String trim = str2.trim();
            if (!trim.isEmpty()) {
                if (i2 >= i) {
                    break;
                }
                int i3 = i2 + 1;
                if (i2 > 0) {
                    sb.append('\n');
                }
                sb.append(trim);
                i2 = i3;
            }
        }
        return sb.toString();
    }
}
