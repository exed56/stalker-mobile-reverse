package ru.stalker.anomaly;

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.net.Uri;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Set;
import org.json.JSONArray;
import org.json.JSONObject;
import ru.stalker.anomaly.Broadcasts;

/* loaded from: classes.dex */
final class Broadcasts {
    private static final String CHANNEL = "news";
    private static final int NOTIFICATION_BASE = 5100;
    static final String URL_API = "https://stalker-mobile.ru/api/broadcast";
    private static final Set<Integer> shownThisLaunch = new HashSet();

    interface Result {
        void done(List<Item> list);
    }

    static final class Button {
        String text;
        String url;

        Button() {
        }
    }

    static final class Item {
        String body;
        final List<Button> buttons = new ArrayList();
        int id;
        Bitmap image;
        String imageUrl;
        String kind;
        String show;
        String title;

        Item() {
        }
    }

    private Broadcasts() {
    }

    static List<Item> fetch(Context context) {
        ArrayList arrayList = new ArrayList();
        HttpURLConnection httpURLConnection = null;
        try {
            String string = context.getSharedPreferences("launcher_anomaly", 4).getString("gpu_renderer", "");
            httpURLConnection = Channel.open(URL_API + ("?v=" + enc(UpdateChecker.installedVersion(context)) + "&dev=" + enc(Build.MANUFACTURER + " " + Build.MODEL) + "&gpu=" + enc(string) + "&sdk=" + Build.VERSION.SDK_INT + "&g=anomaly"));
            httpURLConnection.setConnectTimeout(10000);
            httpURLConnection.setReadTimeout(15000);
            if (httpURLConnection.getResponseCode() == 200) {
                JSONArray optJSONArray = new JSONObject(readAll(httpURLConnection.getInputStream(), 1048576)).optJSONArray("items");
                if (optJSONArray != null) {
                    for (int i = 0; i < optJSONArray.length(); i++) {
                        JSONObject jSONObject = optJSONArray.getJSONObject(i);
                        Item item = new Item();
                        item.id = jSONObject.optInt("id");
                        item.kind = jSONObject.optString("kind", "dialog");
                        item.show = jSONObject.optString("show", "once");
                        item.title = jSONObject.optString("title", "");
                        item.body = jSONObject.optString("body", "");
                        item.imageUrl = jSONObject.optString("image_url", "");
                        JSONArray optJSONArray2 = jSONObject.optJSONArray("buttons");
                        if (optJSONArray2 != null) {
                            for (int i2 = 0; i2 < optJSONArray2.length() && i2 < 3; i2++) {
                                JSONObject jSONObject2 = optJSONArray2.getJSONObject(i2);
                                Button button = new Button();
                                button.text = jSONObject2.optString("text", "");
                                button.url = jSONObject2.optString("url", "");
                                if (!button.text.isEmpty()) {
                                    item.buttons.add(button);
                                }
                            }
                        }
                        if (item.id > 0) {
                            arrayList.add(item);
                        }
                    }
                    if (httpURLConnection != null) {
                        httpURLConnection.disconnect();
                        return arrayList;
                    }
                } else if (httpURLConnection != null) {
                    httpURLConnection.disconnect();
                    return arrayList;
                }
            } else if (httpURLConnection != null) {
                httpURLConnection.disconnect();
                return arrayList;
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
        return arrayList;
    }

    static void fetchAsync(Context context, final Result result) {
        final Context applicationContext = context.getApplicationContext();
        final Handler handler = new Handler(Looper.getMainLooper());
        new Thread(new Runnable() { // from class: ru.stalker.anomaly.Broadcasts$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                Broadcasts.lambda$fetchAsync$1(applicationContext, handler, result);
            }
        }, "broadcasts").start();
    }

    static /* synthetic */ void lambda$fetchAsync$1(Context context, Handler handler, final Result result) {
        final List<Item> fetch = fetch(context);
        for (Item item : fetch) {
            if (!item.imageUrl.isEmpty() && (item.kind.equals("dialog") || item.kind.equals("important"))) {
                if (isDue(context, item)) {
                    item.image = loadImage(item.imageUrl);
                }
            }
        }
        handler.post(new Runnable() { // from class: ru.stalker.anomaly.Broadcasts$$ExternalSyntheticLambda2
            @Override // java.lang.Runnable
            public final void run() {
                Broadcasts.Result.this.done(fetch);
            }
        });
    }

    static SharedPreferences prefs(Context context) {
        return context.getSharedPreferences("launcher_anomaly", 4);
    }

    static boolean isDue(Context context, Item item) {
        SharedPreferences prefs = prefs(context);
        String str = item.show;
        str.hashCode();
        if (str.equals("every_launch")) {
            return !shownThisLaunch.contains(Integer.valueOf(item.id));
        }
        if (str.equals("until_clicked")) {
            int i = item.id;
            StringBuilder sb = new StringBuilder("bc_clicked_");
            sb.append(i);
            return (prefs.getBoolean(sb.toString(), false) || shownThisLaunch.contains(Integer.valueOf(item.id))) ? false : true;
        }
        int i2 = item.id;
        return !prefs.getBoolean("bc_seen_" + i2, false);
    }

    static void markShown(Context context, Item item) {
        shownThisLaunch.add(Integer.valueOf(item.id));
        prefs(context).edit().putBoolean("bc_seen_" + item.id, true).apply();
        report(item.id, "shown");
    }

    static void markClicked(Context context, Item item, boolean z) {
        prefs(context).edit().putBoolean("bc_clicked_" + item.id, true).apply();
        if (z) {
            report(item.id, "clicked");
        }
    }

    static String resolveUrl(Context context, String str) {
        if (str == null || str.isEmpty()) {
            return null;
        }
        if (str.equals("download")) {
            return RemoteConfig.text(context, "link.download", "https://stalker-mobile.ru/anomaly-na-android");
        }
        String trim = str.trim();
        if (trim.startsWith("https://") || trim.startsWith("http://")) {
            return trim;
        }
        return null;
    }

    static void notifyPending(Context context) {
        notifyItems(context, fetch(context));
    }

    static List<Item> notifyItems(Context context, List<Item> list) {
        Intent intent;
        ArrayList arrayList = new ArrayList();
        NotificationManager notificationManager = (NotificationManager) context.getSystemService("notification");
        for (Item item : list) {
            if (item.kind.equals("notification")) {
                if (!prefs(context).getBoolean("bc_notified_" + item.id, false)) {
                    if (notificationManager == null || !notificationManager.areNotificationsEnabled()) {
                        arrayList.add(item);
                    } else {
                        NotificationChannel notificationChannel = new NotificationChannel(CHANNEL, "Новости", 3);
                        notificationChannel.setDescription("Сообщения от разработчика Stalker Mobile");
                        notificationManager.createNotificationChannel(notificationChannel);
                        String resolveUrl = item.buttons.isEmpty() ? null : resolveUrl(context, item.buttons.get(0).url);
                        if (resolveUrl != null) {
                            intent = new Intent("android.intent.action.VIEW", Uri.parse(resolveUrl));
                        } else {
                            intent = new Intent(context, (Class<?>) LauncherActivity.class);
                        }
                        intent.addFlags(268435456);
                        PendingIntent activity = PendingIntent.getActivity(context, item.id + NOTIFICATION_BASE, intent, 201326592);
                        Notification.Builder builder = new Notification.Builder(context, CHANNEL);
                        builder.setSmallIcon(android.R.drawable.ic_dialog_info).setContentTitle(item.title.isEmpty() ? "Stalker Mobile" : item.title).setContentText(UpdateChecker.firstLines(item.body, 1)).setStyle(new Notification.BigTextStyle().bigText(item.body)).setContentIntent(activity).setAutoCancel(true);
                        try {
                            notificationManager.notify(item.id + NOTIFICATION_BASE, builder.build());
                            prefs(context).edit().putBoolean("bc_notified_" + item.id, true).apply();
                            report(item.id, "shown");
                        } catch (SecurityException unused) {
                            arrayList.add(item);
                        }
                    }
                }
            }
        }
        return arrayList;
    }

    static void markNotified(Context context, Item item) {
        prefs(context).edit().putBoolean("bc_notified_" + item.id, true).apply();
    }

    static void report(final int i, final String str) {
        new Thread(new Runnable() { // from class: ru.stalker.anomaly.Broadcasts$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                Broadcasts.lambda$report$2(i, str);
            }
        }, "broadcast-report").start();
    }

    static /* synthetic */ void lambda$report$2(int i, String str) {
        HttpURLConnection httpURLConnection = null;
        try {
            httpURLConnection = Channel.open(URL_API);
            httpURLConnection.setConnectTimeout(8000);
            httpURLConnection.setReadTimeout(8000);
            httpURLConnection.setRequestMethod("POST");
            httpURLConnection.setDoOutput(true);
            httpURLConnection.setRequestProperty("Content-Type", "application/json");
            byte[] bytes = ("{\"id\":" + i + ",\"event\":\"" + str + "\"}").getBytes(StandardCharsets.UTF_8);
            OutputStream outputStream = httpURLConnection.getOutputStream();
            try {
                outputStream.write(bytes);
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

    private static Bitmap loadImage(String str) {
        HttpURLConnection httpURLConnection;
        if (str != null && (str.startsWith("https://") || str.startsWith("http://"))) {
            try {
                httpURLConnection = Channel.open(str);
            } catch (Throwable unused) {
                httpURLConnection = null;
            }
            try {
                httpURLConnection.setConnectTimeout(8000);
                httpURLConnection.setReadTimeout(12000);
                if (httpURLConnection.getResponseCode() != 200) {
                    if (httpURLConnection != null) {
                        httpURLConnection.disconnect();
                    }
                    return null;
                }
                byte[] readBytes = readBytes(httpURLConnection.getInputStream(), 4194304);
                if (readBytes == null) {
                    if (httpURLConnection != null) {
                        httpURLConnection.disconnect();
                    }
                    return null;
                }
                BitmapFactory.Options options = new BitmapFactory.Options();
                int i = 1;
                options.inJustDecodeBounds = true;
                BitmapFactory.decodeByteArray(readBytes, 0, readBytes.length, options);
                while (true) {
                    if (options.outWidth / i <= 1600 && options.outHeight / i <= 1600) {
                        break;
                    }
                    i *= 2;
                }
                BitmapFactory.Options options2 = new BitmapFactory.Options();
                options2.inSampleSize = i;
                Bitmap decodeByteArray = BitmapFactory.decodeByteArray(readBytes, 0, readBytes.length, options2);
                if (httpURLConnection != null) {
                    httpURLConnection.disconnect();
                }
                return decodeByteArray;
            } catch (Throwable unused2) {
                if (httpURLConnection != null) {
                    httpURLConnection.disconnect();
                }
                return null;
            }
        }
        return null;
    }

    private static String enc(String str) {
        if (str == null) {
            str = "";
        }
        try {
            return URLEncoder.encode(str, "UTF-8");
        } catch (Exception unused) {
            return "";
        }
    }

    private static String readAll(InputStream inputStream, int i) throws IOException {
        byte[] readBytes = readBytes(inputStream, i);
        return readBytes == null ? "" : new String(readBytes, StandardCharsets.UTF_8);
    }

    /* JADX WARN: Code restructure failed: missing block: B:19:0x0022, code lost:
    
        r6 = r0.toByteArray();
     */
    /* JADX WARN: Code restructure failed: missing block: B:20:0x0026, code lost:
    
        r0.close();
     */
    /* JADX WARN: Code restructure failed: missing block: B:21:0x0029, code lost:
    
        if (r5 == null) goto L19;
     */
    /* JADX WARN: Code restructure failed: missing block: B:22:0x002b, code lost:
    
        r5.close();
     */
    /* JADX WARN: Code restructure failed: missing block: B:23:0x002e, code lost:
    
        return r6;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private static byte[] readBytes(java.io.InputStream r5, int r6) throws java.io.IOException {
        /*
            java.io.ByteArrayOutputStream r0 = new java.io.ByteArrayOutputStream     // Catch: java.lang.Throwable -> L39
            r0.<init>()     // Catch: java.lang.Throwable -> L39
            r1 = 16384(0x4000, float:2.2959E-41)
            byte[] r1 = new byte[r1]     // Catch: java.lang.Throwable -> L2f
            r2 = 0
            r3 = r2
        Lb:
            int r4 = r5.read(r1)     // Catch: java.lang.Throwable -> L2f
            if (r4 <= 0) goto L22
            int r3 = r3 + r4
            if (r3 <= r6) goto L1e
            r0.close()     // Catch: java.lang.Throwable -> L39
            r6 = 0
            if (r5 == 0) goto L1d
            r5.close()
        L1d:
            return r6
        L1e:
            r0.write(r1, r2, r4)     // Catch: java.lang.Throwable -> L2f
            goto Lb
        L22:
            byte[] r6 = r0.toByteArray()     // Catch: java.lang.Throwable -> L2f
            r0.close()     // Catch: java.lang.Throwable -> L39
            if (r5 == 0) goto L2e
            r5.close()
        L2e:
            return r6
        L2f:
            r6 = move-exception
            r0.close()     // Catch: java.lang.Throwable -> L34
            goto L38
        L34:
            r0 = move-exception
            r6.addSuppressed(r0)     // Catch: java.lang.Throwable -> L39
        L38:
            throw r6     // Catch: java.lang.Throwable -> L39
        L39:
            r6 = move-exception
            if (r5 == 0) goto L44
            r5.close()     // Catch: java.lang.Throwable -> L40
            goto L44
        L40:
            r5 = move-exception
            r6.addSuppressed(r5)
        L44:
            throw r6
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.anomaly.Broadcasts.readBytes(java.io.InputStream, int):byte[]");
    }
}
