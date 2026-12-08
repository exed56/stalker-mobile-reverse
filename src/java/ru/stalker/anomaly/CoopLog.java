package ru.stalker.anomaly;

import android.app.ActivityManager;
import android.app.ApplicationExitInfo;
import android.content.Context;
import android.net.ConnectivityManager;
import android.net.Network;
import android.net.NetworkCapabilities;
import android.os.Build;
import android.os.SystemClock;
import android.util.Log;
import java.io.File;
import java.io.FileOutputStream;
import java.io.FilenameFilter;
import java.io.RandomAccessFile;
import java.net.InetSocketAddress;
import java.net.Socket;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.security.SecureRandom;
import java.text.SimpleDateFormat;
import java.util.Arrays;
import java.util.Comparator;
import java.util.Date;
import java.util.Locale;
import java.util.function.Supplier;
import org.json.JSONObject;
import ru.stalker.anomaly.ShopApi;

/* loaded from: classes.dex */
final class CoopLog {
    private static final int ENGINE_CHUNK = 180000;
    private static final int SIDE_CHUNK = 40000;
    private static final int TUNNEL_MAX = 400000;
    private static long activityOff;
    private static Context app;
    private static String crashPath;
    private static String engineName;
    private static long engineOff;
    private static File logsDir;
    private static long perfOff;
    private static String relay;
    private static String role;
    private static String room;
    private static Thread sender;
    private static int seq;
    private static String session;
    private static File stateDir;
    static volatile Supplier<String> status;
    private static volatile boolean stop;
    private static final StringBuilder tunnel = new StringBuilder();
    private static final long t0 = SystemClock.elapsedRealtime();
    private static final SimpleDateFormat CLOCK = new SimpleDateFormat("HH:mm:ss.SSS", Locale.ROOT);

    private CoopLog() {
    }

    static void ev(String str) {
        String format;
        Log.i("StalkerCoop", str);
        SimpleDateFormat simpleDateFormat = CLOCK;
        synchronized (simpleDateFormat) {
            format = String.format(Locale.ROOT, "%s %7.2f %s\n", simpleDateFormat.format(new Date()), Float.valueOf((SystemClock.elapsedRealtime() - t0) / 1000.0f), str);
        }
        StringBuilder sb = tunnel;
        synchronized (sb) {
            sb.append(format);
            if (sb.length() > TUNNEL_MAX) {
                sb.delete(0, sb.length() - 300000);
            }
        }
    }

    static synchronized void start(Context context, File file, File file2, String str, String str2, String str3, String str4) {
        synchronized (CoopLog.class) {
            if (sender != null) {
                return;
            }
            app = context.getApplicationContext();
            File file3 = new File(app.getDir("files_anomaly", 0), "coop-logs");
            stateDir = file3;
            file3.mkdirs();
            logsDir = file2;
            crashPath = str;
            room = str2;
            role = str3;
            relay = str4;
            byte[] bArr = new byte[8];
            new SecureRandom().nextBytes(bArr);
            StringBuilder sb = new StringBuilder();
            for (int i = 0; i < 8; i++) {
                sb.append(String.format("%02x", Integer.valueOf(bArr[i] & 255)));
            }
            session = sb.toString();
            SocialApi.init(context, file);
            ev("отряд " + str2 + ", роль " + str3 + ", пересылка " + str4 + ", сеанс " + session);
            saveState();
            stop = false;
            Thread thread = new Thread(new Runnable() { // from class: ru.stalker.anomaly.CoopLog$$ExternalSyntheticLambda6
                @Override // java.lang.Runnable
                public final void run() {
                    CoopLog.lambda$start$0();
                }
            }, "coop-log");
            sender = thread;
            thread.setDaemon(true);
            sender.start();
        }
    }

    static /* synthetic */ void lambda$start$0() {
        int i = 20;
        while (!stop) {
            for (int i2 = 0; i2 < i * 10 && !stop; i2++) {
                try {
                    Thread.sleep(100L);
                } catch (InterruptedException unused) {
                    return;
                }
            }
            if (stop) {
                return;
            }
            JSONObject chunk = chunk(false, "");
            if (chunk != null && !post(chunk)) {
                keep(chunk);
            }
            i = 60;
        }
    }

    static void finish(String str) {
        synchronized (CoopLog.class) {
            if (sender != null && !stop) {
                stop = true;
                sender.interrupt();
                ev("выход: " + str);
                final JSONObject chunk = chunk(true, str);
                if (chunk == null) {
                    return;
                }
                final File keep = keep(chunk);
                new File(stateDir, "active.json").delete();
                Thread thread = new Thread(new Runnable() { // from class: ru.stalker.anomaly.CoopLog$$ExternalSyntheticLambda3
                    @Override // java.lang.Runnable
                    public final void run() {
                        CoopLog.lambda$finish$1(chunk, keep);
                    }
                }, "coop-log-final");
                thread.start();
                try {
                    thread.join(2500L);
                } catch (InterruptedException unused) {
                }
            }
        }
    }

    static /* synthetic */ void lambda$finish$1(JSONObject jSONObject, File file) {
        if (!post(jSONObject) || file == null) {
            return;
        }
        file.delete();
    }

    private static JSONObject chunk(boolean z, String str) {
        String sb;
        try {
            JSONObject body = SocialApi.body(new Object[0]);
            synchronized (CoopLog.class) {
                body.put("room", room);
                body.put("session", session);
                body.put("role", role);
                body.put("seq", seq);
                body.put("final", z);
                body.put("reason", str);
                body.put("launcher", version());
                if (seq == 0) {
                    body.put("device", device());
                }
                seq++;
            }
            StringBuilder sb2 = tunnel;
            synchronized (sb2) {
                sb = sb2.toString();
                sb2.setLength(0);
            }
            body.put("tunnel", sb);
            body.put("engine", engineTail());
            synchronized (CoopLog.class) {
                long[] jArr = {activityOff};
                body.put("activity", readFrom(logsDir == null ? null : new File(logsDir, "activity.txt"), jArr, SIDE_CHUNK));
                activityOff = jArr[0];
                jArr[0] = perfOff;
                body.put("perf", readFrom(logsDir == null ? null : new File(logsDir, "perf.txt"), jArr, SIDE_CHUNK));
                perfOff = jArr[0];
            }
            StringBuilder sb3 = new StringBuilder();
            Supplier<String> supplier = status;
            if (supplier != null) {
                try {
                    sb3.append(supplier.get());
                    sb3.append('\n');
                } catch (Throwable th) {
                    sb3.append("состояние: ");
                    sb3.append(th);
                    sb3.append('\n');
                }
            }
            sb3.append("сеть: ");
            sb3.append(network());
            sb3.append("\nдо пересылки: ");
            sb3.append(relayPing());
            sb3.append('\n');
            body.put("status", sb3.toString());
            saveState();
            return body;
        } catch (Exception unused) {
            return null;
        }
    }

    private static String engineTail() {
        String readFrom;
        File file = logsDir;
        File newestLog = file == null ? null : newestLog(file);
        if (newestLog == null) {
            return "";
        }
        synchronized (CoopLog.class) {
            if (!newestLog.getName().equals(engineName) || newestLog.length() < engineOff) {
                engineName = newestLog.getName();
                engineOff = 0L;
            }
            long[] jArr = {engineOff};
            readFrom = readFrom(newestLog, jArr, ENGINE_CHUNK);
            engineOff = jArr[0];
        }
        return readFrom;
    }

    private static File newestLog(File file) {
        File[] listFiles = file.listFiles();
        File file2 = null;
        if (listFiles != null) {
            for (File file3 : listFiles) {
                if (file3.getName().endsWith(".log") && (file2 == null || file3.lastModified() > file2.lastModified())) {
                    file2 = file3;
                }
            }
        }
        return file2;
    }

    static String readFrom(File file, long[] jArr, int i) {
        String str;
        if (file != null && file.isFile()) {
            try {
                RandomAccessFile randomAccessFile = new RandomAccessFile(file, "r");
                try {
                    long length = randomAccessFile.length();
                    if (length < jArr[0]) {
                        jArr[0] = 0;
                    }
                    long j = jArr[0];
                    long j2 = length - j;
                    if (j2 > 0) {
                        long j3 = i;
                        if (j2 <= j3) {
                            byte[] bArr = new byte[(int) j2];
                            randomAccessFile.seek(j);
                            randomAccessFile.readFully(bArr);
                            str = new String(bArr, StandardCharsets.UTF_8);
                        } else {
                            byte[] bArr2 = new byte[i / 4];
                            int i2 = i - (i / 4);
                            byte[] bArr3 = new byte[i2];
                            randomAccessFile.seek(j);
                            randomAccessFile.readFully(bArr2);
                            randomAccessFile.seek(length - i2);
                            randomAccessFile.readFully(bArr3);
                            str = new String(bArr2, StandardCharsets.UTF_8) + "\n… пропущено " + (j2 - j3) + " байт …\n" + new String(bArr3, StandardCharsets.UTF_8);
                        }
                        jArr[0] = length;
                        randomAccessFile.close();
                        return str;
                    }
                    randomAccessFile.close();
                    return "";
                } finally {
                }
            } catch (Exception unused) {
            }
        }
        return "";
    }

    private static JSONObject device() {
        try {
            Context context = app;
            JSONObject base = CrashReporter.base(context, context.getSharedPreferences("launcher_anomaly", 4), "coop", null);
            JSONObject jSONObject = new JSONObject();
            String[] strArr = {"device", "android", "gpu", "settings", "launcher_version", "version_code"};
            for (int i = 0; i < 6; i++) {
                String str = strArr[i];
                if (base.has(str)) {
                    jSONObject.put(str, base.get(str));
                }
            }
            return jSONObject;
        } catch (Exception unused) {
            return new JSONObject();
        }
    }

    private static String version() {
        try {
            return app.getPackageManager().getPackageInfo(app.getPackageName(), 0).versionName;
        } catch (Exception unused) {
            return "";
        }
    }

    private static String network() {
        String str;
        try {
            ConnectivityManager connectivityManager = (ConnectivityManager) app.getSystemService("connectivity");
            NetworkCapabilities networkCapabilities = null;
            Network activeNetwork = connectivityManager == null ? null : connectivityManager.getActiveNetwork();
            if (activeNetwork != null) {
                networkCapabilities = connectivityManager.getNetworkCapabilities(activeNetwork);
            }
            if (networkCapabilities == null) {
                return "нет сети";
            }
            if (networkCapabilities.hasTransport(1)) {
                str = "вайфай";
            } else if (networkCapabilities.hasTransport(0)) {
                str = "мобильная";
            } else {
                str = networkCapabilities.hasTransport(4) ? "через ВПН" : "другая";
            }
            if (networkCapabilities.hasTransport(4) && !str.equals("через ВПН")) {
                str = str.concat(" через ВПН");
            }
            return str + ", вниз " + networkCapabilities.getLinkDownstreamBandwidthKbps() + " кбит/с, вверх " + networkCapabilities.getLinkUpstreamBandwidthKbps() + " кбит/с";
        } catch (Throwable unused) {
            return "?";
        }
    }

    private static String relayPing() {
        String str = relay;
        if (str == null) {
            return "?";
        }
        int lastIndexOf = str.lastIndexOf(58);
        try {
            Socket socket = new Socket();
            try {
                long elapsedRealtime = SystemClock.elapsedRealtime();
                socket.connect(new InetSocketAddress(lastIndexOf > 0 ? str.substring(0, lastIndexOf) : str, lastIndexOf > 0 ? Integer.parseInt(str.substring(lastIndexOf + 1)) : 5450), 5000);
                String str2 = (SystemClock.elapsedRealtime() - elapsedRealtime) + " мс";
                socket.close();
                return str2;
            } finally {
            }
        } catch (Exception e) {
            return "нет соединения: " + e.getClass().getSimpleName() + " " + e.getMessage();
        }
    }

    private static boolean post(JSONObject jSONObject) {
        try {
            ShopApi.Reply post = SocialApi.post("coop-log", jSONObject);
            if (post != null) {
                if (post.ok() || post.code == 403 || post.code == 400) {
                    return true;
                }
                if (post.code == 413) {
                    return true;
                }
            }
        } catch (Exception unused) {
        }
        return false;
    }

    private static File keep(JSONObject jSONObject) {
        try {
            File[] listFiles = stateDir.listFiles(new FilenameFilter() { // from class: ru.stalker.anomaly.CoopLog$$ExternalSyntheticLambda1
                @Override // java.io.FilenameFilter
                public final boolean accept(File file, String str) {
                    boolean startsWith;
                    startsWith = str.startsWith("chunk-");
                    return startsWith;
                }
            });
            if (listFiles != null && listFiles.length >= 20) {
                Arrays.sort(listFiles, new Comparator() { // from class: ru.stalker.anomaly.CoopLog$$ExternalSyntheticLambda2
                    @Override // java.util.Comparator
                    public final int compare(Object obj, Object obj2) {
                        int compare;
                        compare = Long.compare(((File) obj).lastModified(), ((File) obj2).lastModified());
                        return compare;
                    }
                });
                for (int i = 0; i <= listFiles.length - 20; i++) {
                    listFiles[i].delete();
                }
            }
            File file = new File(stateDir, "chunk-" + System.currentTimeMillis() + "-" + jSONObject.optInt("seq") + ".json");
            FileOutputStream fileOutputStream = new FileOutputStream(file);
            try {
                fileOutputStream.write(jSONObject.toString().getBytes(StandardCharsets.UTF_8));
                fileOutputStream.close();
                return file;
            } finally {
            }
        } catch (Exception unused) {
            return null;
        }
    }

    private static synchronized void saveState() {
        JSONObject jSONObject;
        FileOutputStream fileOutputStream;
        synchronized (CoopLog.class) {
            if (stateDir == null) {
                return;
            }
            try {
                jSONObject = new JSONObject();
                jSONObject.put("room", room);
                jSONObject.put("session", session);
                jSONObject.put("role", role);
                jSONObject.put("seq", seq);
                File file = logsDir;
                jSONObject.put("logs", file == null ? "" : file.getAbsolutePath());
                String str = crashPath;
                if (str == null) {
                    str = "";
                }
                jSONObject.put("crash", str);
                String str2 = engineName;
                if (str2 == null) {
                    str2 = "";
                }
                jSONObject.put("engine", str2);
                jSONObject.put("engine_off", engineOff);
                jSONObject.put("activity_off", activityOff);
                jSONObject.put("perf_off", perfOff);
                fileOutputStream = new FileOutputStream(new File(stateDir, "active.json"));
            } catch (Exception unused) {
            }
            try {
                fileOutputStream.write(jSONObject.toString().getBytes(StandardCharsets.UTF_8));
                fileOutputStream.close();
            } catch (Throwable th) {
                try {
                    fileOutputStream.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
                throw th;
            }
        }
    }

    static String systemExitReason(Context context, long j) {
        if (Build.VERSION.SDK_INT < 30) {
            return null;
        }
        try {
            for (ApplicationExitInfo applicationExitInfo : ((ActivityManager) context.getSystemService("activity")).getHistoricalProcessExitReasons(context.getPackageName(), 0, 10)) {
                if ((context.getPackageName() + ":game_anomaly").equals(applicationExitInfo.getProcessName()) && applicationExitInfo.getTimestamp() >= j) {
                    String valueOf = String.valueOf(applicationExitInfo.getDescription());
                    int reason = applicationExitInfo.getReason();
                    if (reason == 1) {
                        return "игра завершилась сама, без отчёта о вылете";
                    }
                    if (reason == 10) {
                        return "игрок закрыл игру из списка приложений";
                    }
                    if (reason == 3) {
                        return "система закрыла игру: не хватило памяти";
                    }
                    if (reason == 4 || reason == 5) {
                        return "вылет игры без отчёта движка";
                    }
                    if (reason == 6) {
                        return "игра не отвечала, система её закрыла";
                    }
                    if (!valueOf.contains("swipe") && !valueOf.contains("remove task") && !valueOf.contains("SwipeUp")) {
                        return "система закрыла игру (причина " + applicationExitInfo.getReason() + ("null".equals(valueOf) ? "" : ", " + valueOf) + ")";
                    }
                    return "игрок закрыл игру из списка приложений";
                }
            }
        } catch (Throwable unused) {
        }
        return null;
    }

    static void recover(Context context, final boolean z) {
        final Context applicationContext = context.getApplicationContext();
        final File file = new File(applicationContext.getDir("files_anomaly", 0), "coop-logs");
        if (file.isDirectory()) {
            new Thread(new Runnable() { // from class: ru.stalker.anomaly.CoopLog$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    CoopLog.lambda$recover$6(file, z, applicationContext);
                }
            }, "coop-log-recover").start();
        }
    }

    static /* synthetic */ void lambda$recover$6(File file, boolean z, Context context) {
        int i;
        JSONObject body;
        FileOutputStream fileOutputStream;
        File file2 = new File(file, "active.json");
        if (!file2.isFile() || z) {
            i = 0;
        } else {
            try {
                JSONObject jSONObject = new JSONObject(new String(Files.readAllBytes(file2.toPath()), StandardCharsets.UTF_8));
                File file3 = new File(jSONObject.optString("logs"));
                body = SocialApi.body(new Object[0]);
                body.put("room", jSONObject.optString("room"));
                body.put("session", jSONObject.optString("session"));
                body.put("role", jSONObject.optString("role"));
                body.put("seq", jSONObject.optInt("seq"));
                body.put("final", true);
                body.put("device", device());
                try {
                    body.put("launcher", context.getPackageManager().getPackageInfo(context.getPackageName(), 0).versionName);
                } catch (Exception unused) {
                }
                File file4 = new File(file3, jSONObject.optString("engine"));
                long[] jArr = {jSONObject.optLong("engine_off")};
                if (!file4.isFile() || jSONObject.optString("engine").isEmpty()) {
                    file4 = newestLog(file3);
                    jArr[0] = 0;
                }
                String readFrom = file4 == null ? "" : readFrom(file4, jArr, ENGINE_CHUNK);
                body.put("engine", readFrom);
                File file5 = jSONObject.optString("crash").isEmpty() ? null : new File(jSONObject.optString("crash"));
                i = 0;
                try {
                    String systemExitReason = systemExitReason(context, file2.lastModified() - 60000);
                    if (file5 == null || file5.length() <= 0) {
                        if (!readFrom.contains("KERNEL:QUIT") && !readFrom.contains("fast exit")) {
                            if (systemExitReason == null) {
                                systemExitReason = "процесс игры завершился без выхода (система закрыла игру или вылет без отчёта)";
                            }
                        }
                        systemExitReason = "игрок вышел из игры через меню";
                    } else {
                        systemExitReason = "вылет игры";
                    }
                    body.put("reason", systemExitReason);
                    jArr[0] = jSONObject.optLong("activity_off");
                    body.put("activity", readFrom(new File(file3, "activity.txt"), jArr, SIDE_CHUNK));
                    jArr[0] = jSONObject.optLong("perf_off");
                    body.put("perf", readFrom(new File(file3, "perf.txt"), jArr, SIDE_CHUNK));
                    StringBuilder sb = new StringBuilder();
                    String[] strArr = {jSONObject.optString("crash"), new File(file3, "signals.txt").getPath(), new File(file3, "hang.txt").getPath(), new File(file3, "status.txt").getPath()};
                    for (int i2 = 0; i2 < 4; i2++) {
                        String str = strArr[i2];
                        if (!str.isEmpty()) {
                            String readFrom2 = readFrom(new File(str), new long[]{0}, SIDE_CHUNK);
                            if (!readFrom2.isEmpty()) {
                                sb.append("=== ");
                                sb.append(new File(str).getName());
                                sb.append(" ===\n");
                                sb.append(readFrom2);
                                sb.append('\n');
                            }
                        }
                    }
                    body.put("tunnel", sb.toString());
                    body.put("status", "");
                    fileOutputStream = new FileOutputStream(new File(file, "chunk-" + System.currentTimeMillis() + "-recover.json"));
                } catch (Exception unused2) {
                }
            } catch (Exception unused3) {
                i = 0;
            }
            try {
                fileOutputStream.write(body.toString().getBytes(StandardCharsets.UTF_8));
                fileOutputStream.close();
                file2.delete();
            } finally {
            }
        }
        File[] listFiles = file.listFiles(new FilenameFilter() { // from class: ru.stalker.anomaly.CoopLog$$ExternalSyntheticLambda4
            @Override // java.io.FilenameFilter
            public final boolean accept(File file6, String str2) {
                boolean startsWith;
                startsWith = str2.startsWith("chunk-");
                return startsWith;
            }
        });
        if (listFiles == null) {
            return;
        }
        Arrays.sort(listFiles, new Comparator() { // from class: ru.stalker.anomaly.CoopLog$$ExternalSyntheticLambda5
            @Override // java.util.Comparator
            public final int compare(Object obj, Object obj2) {
                int compareTo;
                compareTo = ((File) obj).getName().compareTo(((File) obj2).getName());
                return compareTo;
            }
        });
        int length = listFiles.length;
        for (int i3 = i; i3 < length; i3++) {
            File file6 = listFiles[i3];
            try {
                if (System.currentTimeMillis() - file6.lastModified() > 259200000) {
                    file6.delete();
                } else if (!post(new JSONObject(new String(Files.readAllBytes(file6.toPath()), StandardCharsets.UTF_8)))) {
                    return;
                } else {
                    file6.delete();
                }
            } catch (Exception unused4) {
                file6.delete();
            }
        }
    }
}
