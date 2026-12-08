package ru.stalker.anomaly;

import android.content.Context;
import android.os.Debug;
import android.os.SystemClock;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileReader;
import java.io.FileWriter;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.ThreadFactory;

/* loaded from: classes.dex */
final class Telemetry {
    private static Context app;
    private static File file;
    private static volatile boolean stop;
    private static Thread thread;
    private static int ticks;
    private static final long t0 = SystemClock.uptimeMillis();
    private static final ExecutorService NOW = Executors.newSingleThreadExecutor(new ThreadFactory() { // from class: ru.stalker.anomaly.Telemetry$$ExternalSyntheticLambda0
        @Override // java.util.concurrent.ThreadFactory
        public final Thread newThread(Runnable runnable) {
            return Telemetry.lambda$static$2(runnable);
        }
    });

    private Telemetry() {
    }

    static void start(Context context, File file2) {
        app = context.getApplicationContext();
        File file3 = new File(file2, "telemetry.txt");
        file = file3;
        file3.delete();
        write("# t  | pss native gfx code java other swap MB | avail threshold low | therm bat°C % chg save | why");
        stop = false;
        Thread thread2 = new Thread(new Runnable() { // from class: ru.stalker.anomaly.Telemetry$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                Telemetry.lambda$start$0();
            }
        }, "telemetry");
        thread = thread2;
        thread2.setPriority(1);
        thread.setDaemon(true);
        thread.start();
    }

    static /* synthetic */ void lambda$start$0() {
        while (!stop) {
            sample("tick");
            try {
                Thread.sleep(30000L);
            } catch (InterruptedException unused) {
                return;
            }
        }
    }

    static void stop() {
        stop = true;
        Thread thread2 = thread;
        if (thread2 != null) {
            thread2.interrupt();
        }
    }

    static void sampleAsync(final String str) {
        if (file == null) {
            return;
        }
        try {
            NOW.execute(new Runnable() { // from class: ru.stalker.anomaly.Telemetry$$ExternalSyntheticLambda2
                @Override // java.lang.Runnable
                public final void run() {
                    Telemetry.sample(str);
                }
            });
        } catch (Throwable unused) {
        }
    }

    static /* synthetic */ Thread lambda$static$2(Runnable runnable) {
        Thread thread2 = new Thread(runnable, "telemetry-now");
        thread2.setDaemon(true);
        return thread2;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Can't wrap try/catch for region: R(22:9|(2:11|(1:13)(19:14|15|16|17|18|(1:20)(1:51)|21|22|23|24|(1:26)(1:48)|27|(5:29|(1:31)|32|(1:34)(1:36)|35)|37|(1:39)(1:47)|40|41|42|43))|53|54|15|16|17|18|(0)(0)|21|22|23|24|(0)(0)|27|(0)|37|(0)(0)|40|41|42|43) */
    /* JADX WARN: Code restructure failed: missing block: B:49:0x016c, code lost:
    
        r1.append('-');
     */
    /* JADX WARN: Code restructure failed: missing block: B:52:0x00eb, code lost:
    
        r1.append('-');
     */
    /* JADX WARN: Code restructure failed: missing block: B:56:0x00ac, code lost:
    
        r1.append("meminfo-error");
     */
    /* JADX WARN: Removed duplicated region for block: B:20:0x00e2  */
    /* JADX WARN: Removed duplicated region for block: B:26:0x0104 A[Catch: all -> 0x016c, TryCatch #3 {all -> 0x016c, blocks: (B:24:0x00f3, B:26:0x0104, B:27:0x010a, B:29:0x011d, B:31:0x0141, B:32:0x0144, B:35:0x0157, B:37:0x015a, B:40:0x0168), top: B:23:0x00f3, outer: #0 }] */
    /* JADX WARN: Removed duplicated region for block: B:29:0x011d A[Catch: all -> 0x016c, TryCatch #3 {all -> 0x016c, blocks: (B:24:0x00f3, B:26:0x0104, B:27:0x010a, B:29:0x011d, B:31:0x0141, B:32:0x0144, B:35:0x0157, B:37:0x015a, B:40:0x0168), top: B:23:0x00f3, outer: #0 }] */
    /* JADX WARN: Removed duplicated region for block: B:39:0x0163  */
    /* JADX WARN: Removed duplicated region for block: B:47:0x0166  */
    /* JADX WARN: Removed duplicated region for block: B:48:0x0109  */
    /* JADX WARN: Removed duplicated region for block: B:51:0x00e5  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static synchronized void sample(java.lang.String r14) {
        /*
            Method dump skipped, instructions count: 389
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.anomaly.Telemetry.sample(java.lang.String):void");
    }

    private static String statusLine() {
        long j;
        long j2 = -1;
        try {
            BufferedReader bufferedReader = new BufferedReader(new FileReader("/proc/self/status"));
            j = -1;
            while (true) {
                try {
                    try {
                        String readLine = bufferedReader.readLine();
                        if (readLine == null) {
                            break;
                        }
                        if (readLine.startsWith("VmRSS:")) {
                            j2 = kb(readLine);
                        } else if (readLine.startsWith("VmSwap:")) {
                            j = kb(readLine);
                        }
                    } finally {
                    }
                } catch (Throwable unused) {
                }
            }
            bufferedReader.close();
        } catch (Throwable unused2) {
            j = -1;
        }
        return (j2 < 0 ? "-" : Long.toString(j2 >> 10)) + " - - - - - " + (j >= 0 ? Long.toString(j >> 10) : "-");
    }

    private static long kb(String str) {
        try {
            return Long.parseLong(str.replaceAll("[^0-9]", ""));
        } catch (NumberFormatException unused) {
            return -1L;
        }
    }

    private static String mb(Debug.MemoryInfo memoryInfo, String str) {
        String memoryStat = memoryInfo.getMemoryStat(str);
        if (memoryStat == null) {
            return "-";
        }
        try {
            return Long.toString(Long.parseLong(memoryStat.trim()) / 1024);
        } catch (NumberFormatException unused) {
            return "-";
        }
    }

    private static void write(String str) {
        try {
            FileWriter fileWriter = new FileWriter(file, true);
            try {
                fileWriter.write(str);
                fileWriter.write(10);
                fileWriter.close();
            } finally {
            }
        } catch (Exception unused) {
        }
    }
}
