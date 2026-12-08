package ru.stalker.soc;

import android.app.DownloadManager;
import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.app.job.JobInfo;
import android.app.job.JobScheduler;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.database.Cursor;
import android.net.Uri;
import android.os.Build;
import android.os.Environment;
import android.os.Handler;
import android.os.Looper;
import android.util.Base64;
import android.util.Log;
import android.widget.Toast;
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
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Locale;
import org.json.JSONArray;
import org.json.JSONObject;
import ru.stalker.hub.HubActivity;
import ru.stalker.soc.UpdateChecker;

/* loaded from: classes2.dex */
final class UpdateChecker {
    private static final String CHANNEL = "updates";
    static final String EXTRA_SHOW = "show_update";
    private static final int JOB_ID = 4201;
    private static final long JOB_PERIOD_MS = 21600000;
    static final String[] MIRRORS = {"https://stalker-mobile.ru/files/update/", "http://64.188.91.228/files/update/", "https://storage.yandexcloud.net/stalker-mobile-update/update/"};
    private static final int NOTIFICATION_ID = 4202;
    private static final String PUBLIC_KEY = "MFkwEwYHKoZIzj0CAQYIKoZIzj0DAQcDQgAE0ZXaWGMIxctg7Xt2RrDlMA9dd1Ctu9fQ6zOlByksv9gNlgbpZxSr/HHGv8QKIH9kp21LsFshnAF8r3hez2zrHw==";
    static final String SITE = "https://stalker-mobile.ru/";
    static final String URL_APK = "https://stalker-mobile.ru/obnovlenie";
    static final String URL_VERSION = "https://stalker-mobile.ru/api/version";

    interface Result {
        void done(Info info);
    }

    static final class Info {
        String changelog;
        long size;
        String version;
        String sha256 = "";
        final ArrayList<String> download = new ArrayList<>();

        Info() {
        }

        String downloadUrl() {
            return this.download.isEmpty() ? UpdateChecker.URL_APK : this.download.get(0);
        }
    }

    private UpdateChecker() {
    }

    static SharedPreferences prefs(Context context) {
        return context.getSharedPreferences("launcher", 4);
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
        return new File(context.getFilesDir(), "update_bases");
    }

    static Info fetchSigned(Context context) {
        for (String str : bases(context)) {
            try {
                JSONObject jSONObject = new JSONObject(get(str + "soc.json"));
                String string = jSONObject.getString("payload");
                if (verify(string, jSONObject.getString("sig"))) {
                    JSONObject jSONObject2 = new JSONObject(string);
                    if ("soc".equals(jSONObject2.optString("game"))) {
                        Info info = new Info();
                        info.version = jSONObject2.optString("version", "");
                        info.size = jSONObject2.optLong("size", 0L);
                        info.sha256 = jSONObject2.optString("sha256", "").toLowerCase(Locale.ROOT);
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
            httpURLConnection = Channel.open(URL_VERSION);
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
                    } finally {
                    }
                }
                bufferedReader.close();
                JSONObject jSONObject = new JSONObject(sb.toString());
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
            } catch (Exception unused) {
                if (httpURLConnection != null) {
                    httpURLConnection.disconnect();
                }
                return null;
            } catch (Throwable th) {
                th = th;
                httpURLConnection2 = httpURLConnection;
                if (httpURLConnection2 != null) {
                    httpURLConnection2.disconnect();
                }
                throw th;
            }
        } catch (Exception unused2) {
            httpURLConnection = null;
        } catch (Throwable th2) {
            th = th2;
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
        info.sha256 = prefs.getString("upd_sha256", "");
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
        prefs(context).edit().putString("upd_version", info.version).putLong("upd_size", info.size).putString("upd_sha256", info.sha256).putString("upd_changelog", info.changelog).putString("upd_download", String.join("\n", info.download)).apply();
    }

    static List<String> apkUrls(Info info) {
        ArrayList arrayList = new ArrayList();
        ArrayList arrayList2 = new ArrayList();
        for (int i = 1; info != null && i < info.download.size(); i++) {
            String str = info.download.get(i);
            if (str.split("[?#]", 2)[0].toLowerCase(Locale.ROOT).endsWith(".apk")) {
                (str.startsWith(SITE) ? arrayList : arrayList2).add(str);
            }
        }
        arrayList.addAll(arrayList2);
        return arrayList;
    }

    static boolean downloadApk(Context context, Info info) {
        List<String> apkUrls = apkUrls(info);
        if (apkUrls.isEmpty()) {
            return false;
        }
        Context applicationContext = context.getApplicationContext();
        DownloadManager downloadManager = (DownloadManager) applicationContext.getSystemService("download");
        if (downloadManager == null) {
            return false;
        }
        long j = prefs(applicationContext).getLong("upd_dm_id", -1L);
        if (j >= 0 && info.version.equals(prefs(applicationContext).getString("upd_dm_version", "")) && dmStatus(downloadManager, j) > 0 && dmStatus(downloadManager, j) != 16) {
            Toast.makeText(applicationContext, "Пакет " + info.version + " уже качается — смотрите уведомление загрузки", 1).show();
            if (dmStatus(downloadManager, j) == 8) {
                watchApk(applicationContext, info, apkUrls, 0, j, 0);
            }
            return true;
        }
        try {
            long enqueueApk = enqueueApk(downloadManager, info, apkUrls.get(0));
            Toast.makeText(applicationContext, "Качаю пакет " + info.version + " — ход загрузки в шторке уведомлений. После проверки нажмите «Загрузка завершена», чтобы установить.", 1).show();
            watchApk(applicationContext, info, apkUrls, 0, enqueueApk, 0);
            return true;
        } catch (RuntimeException e) {
            Log.w("StalkerUpdate", "загрузка пакета: " + String.valueOf(e));
            return false;
        }
    }

    private static long enqueueApk(DownloadManager downloadManager, Info info, String str) {
        DownloadManager.Request destinationInExternalPublicDir = new DownloadManager.Request(Uri.parse(str)).setTitle("S.T.A.L.K.E.R. " + info.version).setDescription("Обновление приложения").setMimeType("application/vnd.android.package-archive").setNotificationVisibility(1).setDestinationInExternalPublicDir(Environment.DIRECTORY_DOWNLOADS, "stalker-" + info.version.replaceAll("[^0-9A-Za-z.\\-]", "_") + ".apk");
        destinationInExternalPublicDir.addRequestHeader("User-Agent", "StalkerMobileLauncher (Android " + Build.VERSION.RELEASE + ")");
        return downloadManager.enqueue(destinationInExternalPublicDir);
    }

    private static int dmStatus(DownloadManager downloadManager, long j) {
        try {
            Cursor query = downloadManager.query(new DownloadManager.Query().setFilterById(j));
            if (query != null) {
                try {
                    if (query.moveToFirst()) {
                        int i = query.getInt(query.getColumnIndexOrThrow("status"));
                        if (query != null) {
                            query.close();
                        }
                        return i;
                    }
                } finally {
                }
            }
            if (query != null) {
                query.close();
            }
        } catch (RuntimeException unused) {
        }
        return -1;
    }

    private static void watchApk(final Context context, final Info info, final List<String> list, final int i, final long j, final int i2) {
        prefs(context).edit().putLong("upd_dm_id", j).putString("upd_dm_version", info.version).apply();
        final Handler handler = new Handler(Looper.getMainLooper());
        new Thread(new Runnable() { // from class: ru.stalker.soc.UpdateChecker$$ExternalSyntheticLambda3
            @Override // java.lang.Runnable
            public final void run() {
                UpdateChecker.lambda$watchApk$1(context, j, info, handler, i, list, i2);
            }
        }, "update-apk").start();
    }

    /* JADX WARN: Code restructure failed: missing block: B:20:0x0037, code lost:
    
        return;
     */
    /* JADX WARN: Removed duplicated region for block: B:47:0x00a5  */
    /* JADX WARN: Removed duplicated region for block: B:53:0x00cd A[ADDED_TO_REGION] */
    /* JADX WARN: Removed duplicated region for block: B:58:0x00e4 A[LOOP:2: B:57:0x00e2->B:58:0x00e4, LOOP_END] */
    /* JADX WARN: Removed duplicated region for block: B:62:0x0108  */
    /* JADX WARN: Removed duplicated region for block: B:74:0x0095 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:82:? A[Catch: Exception -> 0x009f, SYNTHETIC, TRY_LEAVE, TryCatch #1 {Exception -> 0x009f, blocks: (B:80:0x009d, B:79:0x009a, B:75:0x0095), top: B:72:0x0093, inners: #6 }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    static /* synthetic */ void lambda$watchApk$1(final android.content.Context r16, final long r17, final ru.stalker.soc.UpdateChecker.Info r19, android.os.Handler r20, final int r21, final java.util.List r22, final int r23) {
        /*
            Method dump skipped, instructions count: 287
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.soc.UpdateChecker.lambda$watchApk$1(android.content.Context, long, ru.stalker.soc.UpdateChecker$Info, android.os.Handler, int, java.util.List, int):void");
    }

    static /* synthetic */ void lambda$watchApk$0(String str, Context context, Info info, DownloadManager downloadManager, long j, int i, List list, int i2) {
        if (str == null) {
            Toast.makeText(context, "Пакет " + info.version + " скачан и проверен. Нажмите «Загрузка завершена» в шторке или откройте его в «Загрузках», чтобы установить поверх.", 1).show();
            try {
                context.startActivity(new Intent("android.intent.action.VIEW_DOWNLOADS").addFlags(268435456));
                return;
            } catch (RuntimeException unused) {
                return;
            }
        }
        try {
            downloadManager.remove(j);
        } catch (RuntimeException unused2) {
        }
        int i3 = i + 1;
        int i4 = i3 < list.size() ? i3 : 0;
        if (i2 >= 2) {
            prefs(context).edit().remove("upd_dm_id").apply();
            Toast.makeText(context, "Пакет " + info.version + " не скачался целым (" + str + "). Попробуйте позже или скачайте со страницы сайта.", 1).show();
            return;
        }
        Toast.makeText(context, "Пакет скачался с ошибкой (" + str + ") — качаю заново.", 1).show();
        try {
            watchApk(context, info, list, i4, enqueueApk(downloadManager, info, (String) list.get(i4)), 1 + i2);
        } catch (RuntimeException e) {
            Log.w("StalkerUpdate", "повтор загрузки пакета: " + String.valueOf(e));
        }
    }

    static void checkAsync(Context context, final Result result) {
        final Context applicationContext = context.getApplicationContext();
        final Handler handler = new Handler(Looper.getMainLooper());
        new Thread(new Runnable() { // from class: ru.stalker.soc.UpdateChecker$$ExternalSyntheticLambda2
            @Override // java.lang.Runnable
            public final void run() {
                UpdateChecker.lambda$checkAsync$3(applicationContext, handler, result);
            }
        }, "update-check").start();
    }

    static /* synthetic */ void lambda$checkAsync$3(Context context, Handler handler, final Result result) {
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
        handler.post(new Runnable() { // from class: ru.stalker.soc.UpdateChecker$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                UpdateChecker.Result.this.done(fetch);
            }
        });
    }

    static void schedule(Context context) {
        try {
            JobScheduler jobScheduler = (JobScheduler) context.getSystemService("jobscheduler");
            if (jobScheduler == null) {
                return;
            }
            Iterator<JobInfo> it = jobScheduler.getAllPendingJobs().iterator();
            while (it.hasNext()) {
                if (it.next().getId() == JOB_ID) {
                    return;
                }
            }
            int schedule = jobScheduler.schedule(new JobInfo.Builder(JOB_ID, new ComponentName(context, (Class<?>) UpdateJobService.class)).setRequiredNetworkType(1).setPeriodic(JOB_PERIOD_MS).setPersisted(true).build());
            if (schedule != 1) {
                Log.w("StalkerUpdate", "фоновая проверка не поставлена: " + schedule);
            }
        } catch (Exception e) {
            Log.w("StalkerUpdate", "фоновая проверка не поставлена", e);
        }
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
            notificationChannel.setDescription("Сообщает, когда выходит новая версия Stalker Mobile");
            notificationManager.createNotificationChannel(notificationChannel);
            PendingIntent activity = PendingIntent.getActivity(context, 0, new Intent(context, (Class<?>) HubActivity.class).putExtra("show_update", true).addFlags(335544320), 201326592);
            Notification.Builder builder = new Notification.Builder(context, CHANNEL);
            builder.setSmallIcon(android.R.drawable.stat_sys_download_done).setContentTitle("Вышла версия " + info.version).setContentText("Stalker Mobile: нажмите, чтобы посмотреть изменения и скачать").setStyle(new Notification.BigTextStyle().bigText(firstLines(info.changelog, 6))).setContentIntent(activity).setAutoCancel(true);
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
