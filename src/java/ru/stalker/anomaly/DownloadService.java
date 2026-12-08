package ru.stalker.anomaly;

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.app.Service;
import android.content.Intent;
import android.content.SharedPreferences;
import android.graphics.drawable.Icon;
import android.os.Build;
import android.os.Handler;
import android.os.IBinder;
import android.os.Looper;
import android.os.PowerManager;
import android.util.Log;
import java.io.File;
import java.util.HashSet;
import java.util.List;
import java.util.Locale;
import java.util.Objects;
import java.util.concurrent.atomic.AtomicBoolean;
import ru.stalker.anomaly.GameDownload;
import ru.stalker.anomaly.ModDownload;
import ru.stalker.hub.P2p;
import ru.stalker.hub.TorrentDownload;

/* loaded from: classes.dex */
public class DownloadService extends Service {
    static final String ACTION_START = "ru.stalker.anomaly.download.START";
    static final String ACTION_STOP = "ru.stalker.anomaly.download.STOP";
    private static final String CHANNEL = "download";
    static final String EXTRA_DIR = "dir";
    static final String EXTRA_LINK = "link";
    static final String EXTRA_MOD = "mod";
    static final String EXTRA_P2P = "p2p";
    static final String EXTRA_PARTS = "parts";
    private static final int NOTIFY_ID = 7;
    static final State state = new State();
    private volatile GameDownload download;
    private volatile ModDownload modDownload;
    private PowerManager.WakeLock wakeLock;
    private Thread worker;
    private final AtomicBoolean stop = new AtomicBoolean();
    private String title = "Загрузка игры";
    private final Handler main = new Handler(Looper.getMainLooper());
    private final Runnable tick = new Runnable() { // from class: ru.stalker.anomaly.DownloadService.1
        @Override // java.lang.Runnable
        public void run() {
            if (DownloadService.state.running) {
                DownloadService.this.notifyProgress();
                DownloadService.this.main.postDelayed(this, 1000L);
            }
        }
    };

    @Override // android.app.Service
    public IBinder onBind(Intent intent) {
        return null;
    }

    static final class State {
        volatile long done;
        volatile String error;
        volatile boolean finished;
        volatile String mod;
        volatile boolean p2p;
        volatile int peers;
        volatile boolean running;
        volatile long speed;
        volatile long total;
        volatile int web;
        volatile String status = "";
        volatile String file = "";
        volatile int swarm = -1;

        State() {
        }
    }

    @Override // android.app.Service
    public int onStartCommand(Intent intent, int i, int i2) {
        String action = intent == null ? null : intent.getAction();
        if (ACTION_STOP.equals(action)) {
            this.stop.set(true);
            final GameDownload gameDownload = this.download;
            if (gameDownload != null) {
                Objects.requireNonNull(gameDownload);
                new Thread(new Runnable() { // from class: ru.stalker.anomaly.DownloadService$$ExternalSyntheticLambda3
                    @Override // java.lang.Runnable
                    public final void run() {
                        GameDownload.this.abort();
                    }
                }, "download-abort").start();
            }
            final ModDownload modDownload = this.modDownload;
            if (modDownload != null) {
                Objects.requireNonNull(modDownload);
                new Thread(new Runnable() { // from class: ru.stalker.anomaly.DownloadService$$ExternalSyntheticLambda4
                    @Override // java.lang.Runnable
                    public final void run() {
                        ModDownload.this.abort();
                    }
                }, "download-abort").start();
            }
            if (this.worker == null) {
                stopSelf();
            }
            return 2;
        }
        if (ACTION_START.equals(action) && this.worker == null) {
            final String stringExtra = intent.getStringExtra(EXTRA_LINK);
            final File file = new File(intent.getStringExtra(EXTRA_DIR));
            final boolean booleanExtra = intent.getBooleanExtra(EXTRA_P2P, false);
            String stringExtra2 = intent.getStringExtra(EXTRA_MOD);
            String stringExtra3 = intent.getStringExtra(EXTRA_PARTS);
            this.title = stringExtra2 != null ? "Загрузка мода" : "Загрузка игры";
            createChannel();
            Notification build = build(this.title, "Подготовка…", 0, 0, true);
            try {
                if (Build.VERSION.SDK_INT >= 29) {
                    startForeground(NOTIFY_ID, build, 1);
                } else {
                    startForeground(NOTIFY_ID, build);
                }
            } catch (RuntimeException e) {
                Log.w("stalker", "download without foreground service: " + String.valueOf(e));
            }
            PowerManager.WakeLock newWakeLock = ((PowerManager) getSystemService("power")).newWakeLock(1, "stalker:download");
            this.wakeLock = newWakeLock;
            newWakeLock.acquire(28800000L);
            this.stop.set(false);
            State state2 = state;
            state2.running = true;
            state2.finished = false;
            state2.error = null;
            state2.status = booleanExtra ? "Ищу других игроков…" : "Проверяю ссылку…";
            state2.p2p = booleanExtra;
            state2.web = 0;
            state2.peers = 0;
            state2.swarm = -1;
            state2.speed = 0L;
            state2.total = 0L;
            state2.done = 0L;
            state2.file = "";
            state2.mod = stringExtra2;
            if (stringExtra2 != null) {
                state2.status = "Получаю список файлов мода…";
            }
            final SharedPreferences sharedPreferences = getSharedPreferences("launcher_anomaly", 4);
            this.main.post(this.tick);
            if (stringExtra2 != null) {
                startModWorker(file, stringExtra2, stringExtra3);
                return 2;
            }
            Thread thread = new Thread(new Runnable() { // from class: ru.stalker.anomaly.DownloadService$$ExternalSyntheticLambda5
                @Override // java.lang.Runnable
                public final void run() {
                    DownloadService.this.m146lambda$onStartCommand$1$rustalkeranomalyDownloadService(booleanExtra, file, stringExtra, sharedPreferences);
                }
            }, "game-download");
            this.worker = thread;
            thread.start();
        }
        return 2;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r13v0 */
    /* JADX WARN: Type inference failed for: r13v11 */
    /* JADX WARN: Type inference failed for: r13v3 */
    /* JADX WARN: Type inference failed for: r13v4 */
    /* JADX WARN: Type inference failed for: r13v5 */
    /* JADX WARN: Type inference failed for: r13v6 */
    /* renamed from: lambda$onStartCommand$1$ru-stalker-anomaly-DownloadService, reason: not valid java name */
    /* synthetic */ void m146lambda$onStartCommand$1$rustalkeranomalyDownloadService(boolean z, File file, String str, SharedPreferences sharedPreferences) {
        final String str2;
        State state2;
        GameDownload gameDownload;
        GameDownload gameDownload2 = 0;
        GameDownload gameDownload3 = 0;
        final long[] jArr = {System.currentTimeMillis(), 0};
        GameDownload.Listener listener = new GameDownload.Listener() { // from class: ru.stalker.anomaly.DownloadService.2
            @Override // ru.stalker.anomaly.GameDownload.Listener
            public void onStatus(String str3) {
                DownloadService.state.status = str3;
            }

            @Override // ru.stalker.anomaly.GameDownload.Listener
            public void onProgress(String str3, long j, long j2) {
                long j3;
                long currentTimeMillis = System.currentTimeMillis();
                long[] jArr2 = jArr;
                if (currentTimeMillis - jArr2[0] >= 1000) {
                    long j4 = j - jArr2[1];
                    State state3 = DownloadService.state;
                    if (j4 >= 0) {
                        long[] jArr3 = jArr;
                        if (jArr3[1] > 0) {
                            j3 = (j4 * 1000) / (currentTimeMillis - jArr3[0]);
                            state3.speed = j3;
                            long[] jArr4 = jArr;
                            jArr4[0] = currentTimeMillis;
                            jArr4[1] = j;
                        }
                    }
                    j3 = DownloadService.state.speed;
                    state3.speed = j3;
                    long[] jArr42 = jArr;
                    jArr42[0] = currentTimeMillis;
                    jArr42[1] = j;
                }
                DownloadService.state.file = str3;
                DownloadService.state.done = j;
                DownloadService.state.total = j2;
                DownloadService.state.status = "Загрузка " + str3;
            }
        };
        try {
            try {
                if (z) {
                    try {
                        try {
                            gameDownload = null;
                            try {
                                P2p.download(this, P2p.ANOMALY, file, new File(getDir("files_anomaly", 0), EXTRA_P2P), "", false, new TorrentDownload.Listener() { // from class: ru.stalker.anomaly.DownloadService.3
                                    @Override // ru.stalker.hub.TorrentDownload.Listener
                                    public void onStatus(String str3) {
                                        DownloadService.state.status = str3;
                                    }

                                    @Override // ru.stalker.hub.TorrentDownload.Listener
                                    public void onProgress(TorrentDownload.Progress progress) {
                                        DownloadService.state.file = "";
                                        DownloadService.state.total = progress.total;
                                        DownloadService.state.done = progress.done;
                                        DownloadService.state.speed = progress.down;
                                        DownloadService.state.peers = progress.peers;
                                        DownloadService.state.web = progress.web;
                                        DownloadService.state.swarm = progress.swarm;
                                    }
                                }, this.stop);
                            } catch (P2p.Unavailable e) {
                                e = e;
                                Log.w("stalker", "p2p unavailable: " + String.valueOf(e.getCause()));
                                throw new GameDownload.Fatal("На этом телефоне обмен между игроками не запускается, а архив с нашего сервера больше не раздаётся. Выберите «Своя ссылка» и вставьте ссылку на копию игры.");
                            }
                        } catch (P2p.Unavailable e2) {
                            e = e2;
                        } catch (Exception e3) {
                            e = e3;
                            gameDownload3 = 0;
                            if (this.stop.get()) {
                                state.status = "Загрузка остановлена. «Скачать» продолжит с того же места.";
                                str2 = gameDownload3;
                            } else {
                                State state3 = state;
                                state3.error = e.getMessage() == null ? e.toString() : e.getMessage();
                                state3.status = "";
                                str2 = "Ошибка: " + state3.error;
                            }
                            this.download = gameDownload3;
                            state2 = state;
                            state2.running = false;
                            state2.speed = 0L;
                            this.main.post(new Runnable() { // from class: ru.stalker.anomaly.DownloadService$$ExternalSyntheticLambda1
                                @Override // java.lang.Runnable
                                public final void run() {
                                    DownloadService.this.m145lambda$onStartCommand$0$rustalkeranomalyDownloadService(str2);
                                }
                            });
                        } catch (Throwable th) {
                            th = th;
                            gameDownload2 = 0;
                            this.download = gameDownload2;
                            State state4 = state;
                            state4.running = false;
                            state4.speed = 0L;
                            throw th;
                        }
                    } catch (Exception e4) {
                        e = e4;
                        gameDownload3 = 0;
                    } catch (Throwable th2) {
                        th = th2;
                        gameDownload2 = 0;
                    }
                } else {
                    gameDownload = null;
                }
                if (z) {
                    List<String> missingArchives = GameFiles.missingArchives(file);
                    if (!missingArchives.isEmpty()) {
                        throw new GameDownload.Fatal("Загрузка закончилась, но не хватает архивов: " + String.valueOf(missingArchives));
                    }
                } else {
                    this.download = new GameDownload(file, str, sharedPreferences, listener, this.stop);
                    this.download.run();
                }
                sharedPreferences.edit().putString("game_dir", file.getAbsolutePath()).apply();
                state2 = state;
                state2.finished = true;
                state2.status = "Игра загружена — можно играть";
                str2 = state2.status;
                this.download = gameDownload;
            } catch (Exception e5) {
                e = e5;
            }
            state2.running = false;
            state2.speed = 0L;
            this.main.post(new Runnable() { // from class: ru.stalker.anomaly.DownloadService$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    DownloadService.this.m145lambda$onStartCommand$0$rustalkeranomalyDownloadService(str2);
                }
            });
        } catch (Throwable th3) {
            th = th3;
        }
    }

    private void startModWorker(final File file, final String str, final String str2) {
        Thread thread = new Thread(new Runnable() { // from class: ru.stalker.anomaly.DownloadService$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                DownloadService.this.m148lambda$startModWorker$3$rustalkeranomalyDownloadService(file, str, str2);
            }
        }, "mod-download");
        this.worker = thread;
        thread.start();
    }

    /* renamed from: lambda$startModWorker$3$ru-stalker-anomaly-DownloadService, reason: not valid java name */
    /* synthetic */ void m148lambda$startModWorker$3$rustalkeranomalyDownloadService(File file, String str, String str2) {
        final String str3;
        ModDownload.Mod mod;
        final long[] jArr = {System.currentTimeMillis(), 0};
        GameDownload.Listener listener = new GameDownload.Listener() { // from class: ru.stalker.anomaly.DownloadService.4
            @Override // ru.stalker.anomaly.GameDownload.Listener
            public void onStatus(String str4) {
                DownloadService.state.status = str4;
            }

            @Override // ru.stalker.anomaly.GameDownload.Listener
            public void onProgress(String str4, long j, long j2) {
                long j3;
                long currentTimeMillis = System.currentTimeMillis();
                long[] jArr2 = jArr;
                if (currentTimeMillis - jArr2[0] >= 1000) {
                    long j4 = j - jArr2[1];
                    State state2 = DownloadService.state;
                    if (j4 >= 0) {
                        long[] jArr3 = jArr;
                        if (jArr3[1] > 0) {
                            j3 = (j4 * 1000) / (currentTimeMillis - jArr3[0]);
                            state2.speed = j3;
                            long[] jArr4 = jArr;
                            jArr4[0] = currentTimeMillis;
                            jArr4[1] = j;
                        }
                    }
                    j3 = DownloadService.state.speed;
                    state2.speed = j3;
                    long[] jArr42 = jArr;
                    jArr42[0] = currentTimeMillis;
                    jArr42[1] = j;
                }
                DownloadService.state.file = str4;
                DownloadService.state.done = j;
                DownloadService.state.total = j2;
                DownloadService.state.status = "Загрузка " + str4;
            }
        };
        try {
            try {
                mod = null;
                for (ModDownload.Mod mod2 : ModDownload.fetch(this, file)) {
                    if (mod2.id.equals(str)) {
                        mod = mod2;
                    }
                }
            } catch (Exception e) {
                if (this.stop.get()) {
                    state.status = "Загрузка мода остановлена. «Установить» продолжит с того же места.";
                    str3 = null;
                } else {
                    State state2 = state;
                    state2.error = e.getMessage() == null ? e.toString() : e.getMessage();
                    state2.status = "";
                    str3 = "Ошибка: " + state2.error;
                }
            }
            if (mod == null) {
                throw new GameDownload.Fatal("Мода больше нет на сервере.");
            }
            HashSet hashSet = new HashSet();
            if (str2 != null) {
                for (String str4 : str2.split(",")) {
                    if (!str4.isEmpty()) {
                        hashSet.add(str4);
                    }
                }
            }
            this.modDownload = new ModDownload(file, mod, hashSet, listener, this.stop);
            this.modDownload.run();
            ModTrust.record(this, ModDownload.modDir(file, mod));
            State state3 = state;
            state3.finished = true;
            state3.status = "Мод «" + mod.title + "» установлен";
            str3 = state3.status;
            try {
                ModApi.installed(this, new File(new File(GameFiles.ownDir(file), "appdata"), "shop"), mod.id, mod.version);
            } catch (Exception unused) {
            }
            this.modDownload = null;
            State state4 = state;
            state4.running = false;
            state4.speed = 0L;
            this.main.post(new Runnable() { // from class: ru.stalker.anomaly.DownloadService$$ExternalSyntheticLambda2
                @Override // java.lang.Runnable
                public final void run() {
                    DownloadService.this.m147lambda$startModWorker$2$rustalkeranomalyDownloadService(str3);
                }
            });
        } catch (Throwable th) {
            this.modDownload = null;
            State state5 = state;
            state5.running = false;
            state5.speed = 0L;
            throw th;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* renamed from: finish, reason: merged with bridge method [inline-methods] and merged with bridge method [inline-methods] */
    public void m147lambda$startModWorker$2$rustalkeranomalyDownloadService(String str) {
        DownloadService downloadService;
        this.main.removeCallbacks(this.tick);
        PowerManager.WakeLock wakeLock = this.wakeLock;
        if (wakeLock != null && wakeLock.isHeld()) {
            this.wakeLock.release();
        }
        stopForeground(1);
        if (str != null) {
            downloadService = this;
            ((NotificationManager) getSystemService("notification")).notify(8, downloadService.build("S.T.A.L.K.E.R.", str, 0, 0, false));
        } else {
            downloadService = this;
        }
        downloadService.worker = null;
        stopSelf();
    }

    @Override // android.app.Service
    public void onDestroy() {
        this.stop.set(true);
        this.main.removeCallbacks(this.tick);
        PowerManager.WakeLock wakeLock = this.wakeLock;
        if (wakeLock != null && wakeLock.isHeld()) {
            this.wakeLock.release();
        }
        super.onDestroy();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void notifyProgress() {
        int i;
        int i2;
        String str;
        State state2 = state;
        String str2 = state2.status;
        long j = state2.done;
        long j2 = state2.total;
        if (j2 > 0) {
            int min = (int) Math.min(1000L, (j * 1000) / j2);
            str = describe(state2);
            i2 = min;
            i = 1000;
        } else {
            i = 0;
            i2 = 0;
            str = str2;
        }
        ((NotificationManager) getSystemService("notification")).notify(NOTIFY_ID, build(this.title, str, i, i2, true));
    }

    static String describe(State state2) {
        StringBuilder sb;
        String sb2;
        if (state2.p2p) {
            return describeP2p(state2);
        }
        long j = state2.done;
        long j2 = state2.total;
        long j3 = state2.speed;
        String str = state2.file;
        StringBuilder sb3 = new StringBuilder();
        if (str != null && !str.isEmpty()) {
            sb3.append(str);
            sb3.append("  ·  ");
        }
        sb3.append(gb(j));
        if (j2 > 0) {
            sb3.append(" из ");
            sb3.append(gb(j2));
        }
        sb3.append(" ГБ");
        if (j3 > 0) {
            sb3.append("  ·  ");
            sb3.append(String.format(Locale.ROOT, "%.1f", Double.valueOf(j3 / 1000000.0d)).replace('.', ','));
            sb3.append(" МБ/с");
            if (j2 > j) {
                long j4 = (j2 - j) / j3;
                sb3.append("  ·  осталось ");
                if (j4 >= 3600) {
                    sb2 = (j4 / 3600) + " ч " + ((j4 % 3600) / 60) + " мин";
                } else {
                    if (j4 >= 60) {
                        sb = new StringBuilder();
                        sb.append(j4 / 60);
                        sb.append(" мин");
                    } else {
                        sb = new StringBuilder();
                        sb.append(j4);
                        sb.append(" с");
                    }
                    sb2 = sb.toString();
                }
                sb3.append(sb2);
            }
        }
        return sb3.toString();
    }

    static String describeP2p(State state2) {
        StringBuilder sb;
        String sb2;
        long j = state2.done;
        long j2 = state2.total;
        long j3 = state2.speed;
        StringBuilder sb3 = new StringBuilder();
        sb3.append(gb(j));
        if (j2 > 0) {
            sb3.append(" из ");
            sb3.append(gb(j2));
            sb3.append(" ГБ (");
            sb3.append(Math.min(100L, (j * 100) / j2));
            sb3.append("%)");
        } else {
            sb3.append(" ГБ");
        }
        if (j3 > 0) {
            sb3.append("  ·  ");
            sb3.append(String.format(Locale.ROOT, "%.1f", Double.valueOf(j3 / 1000000.0d)).replace('.', ','));
            sb3.append(" МБ/с");
        }
        if (j3 > 0 && j2 > j) {
            long j4 = (j2 - j) / j3;
            sb3.append("  ·  осталось ");
            if (j4 >= 3600) {
                sb2 = (j4 / 3600) + " ч " + ((j4 % 3600) / 60) + " мин";
            } else {
                if (j4 >= 60) {
                    sb = new StringBuilder();
                    sb.append(j4 / 60);
                    sb.append(" мин");
                } else {
                    sb = new StringBuilder();
                    sb.append(j4);
                    sb.append(" с");
                }
                sb2 = sb.toString();
            }
            sb3.append(sb2);
        }
        return sb3.toString();
    }

    private static String gb(long j) {
        return String.format(Locale.ROOT, "%.1f", Double.valueOf(j / 1.0E9d)).replace('.', ',');
    }

    private void createChannel() {
        NotificationManager notificationManager = (NotificationManager) getSystemService("notification");
        NotificationChannel notificationChannel = new NotificationChannel(CHANNEL, "Загрузка игры", 2);
        notificationChannel.setShowBadge(false);
        notificationManager.createNotificationChannel(notificationChannel);
    }

    private Notification build(String str, String str2, int i, int i2, boolean z) {
        PendingIntent activity = PendingIntent.getActivity(this, 0, new Intent(this, (Class<?>) LauncherActivity.class).putExtra("hub", true).putExtra("page", CHANNEL).addFlags(536870912), 201326592);
        Notification.Builder builder = new Notification.Builder(this, CHANNEL);
        builder.setContentTitle(str).setContentText(str2).setStyle(new Notification.BigTextStyle().bigText(str2)).setSmallIcon(z ? android.R.drawable.stat_sys_download : android.R.drawable.stat_sys_download_done).setContentIntent(activity).setOngoing(z).setOnlyAlertOnce(true).setAutoCancel(!z);
        if (z && i > 0) {
            builder.setProgress(i, i2, false);
        } else if (z) {
            builder.setProgress(0, 0, true);
        }
        if (z) {
            builder.addAction(new Notification.Action.Builder((Icon) null, "Остановить", PendingIntent.getService(this, 1, new Intent(this, (Class<?>) DownloadService.class).setAction(ACTION_STOP), 67108864)).build());
        }
        return builder.build();
    }
}
