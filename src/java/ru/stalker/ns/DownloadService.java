package ru.stalker.ns;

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
import java.util.Locale;
import java.util.Objects;
import java.util.concurrent.atomic.AtomicBoolean;
import ru.stalker.hub.NsGithub;
import ru.stalker.hub.TorrentDownload;
import ru.stalker.ns.GameDownload;
import ru.stalker.ns.ModDownload;

/* loaded from: classes.dex */
public class DownloadService extends Service {
    static final String ACTION_START = "ru.stalker.ns.download.START";
    static final String ACTION_STOP = "ru.stalker.ns.download.STOP";
    private static final String CHANNEL = "download";
    static final String EXTRA_DIR = "dir";
    static final String EXTRA_GITHUB = "github";
    static final String EXTRA_LINK = "link";
    static final String EXTRA_MOD = "mod";
    static final String EXTRA_PARTS = "parts";
    static final String EXTRA_TORRENT = "torrent";
    static final String EXTRA_VERIFY = "verify";
    private static final int NOTIFY_ID = 7;
    static final State state = new State();
    private volatile GameDownload download;
    private volatile ModDownload modDownload;
    private volatile NsGithub nsGithub;
    private volatile TorrentDownload torrentDownload;
    private PowerManager.WakeLock wakeLock;
    private Thread worker;
    private final AtomicBoolean stop = new AtomicBoolean();
    private String title = "Загрузка игры";
    private final Handler main = new Handler(Looper.getMainLooper());
    private final Runnable tick = new Runnable() { // from class: ru.stalker.ns.DownloadService.1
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
        volatile boolean github;
        volatile String mod;
        volatile int peers;
        volatile boolean running;
        volatile int seeds;
        volatile long speed;
        volatile boolean torrent;
        volatile long total;
        volatile long upSpeed;
        volatile int web;
        volatile String status = "";
        volatile String file = "";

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
                new Thread(new Runnable() { // from class: ru.stalker.ns.DownloadService$$ExternalSyntheticLambda1
                    @Override // java.lang.Runnable
                    public final void run() {
                        GameDownload.this.abort();
                    }
                }, "download-abort").start();
            }
            final ModDownload modDownload = this.modDownload;
            if (modDownload != null) {
                Objects.requireNonNull(modDownload);
                new Thread(new Runnable() { // from class: ru.stalker.ns.DownloadService$$ExternalSyntheticLambda2
                    @Override // java.lang.Runnable
                    public final void run() {
                        ModDownload.this.abort();
                    }
                }, "download-abort").start();
            }
            TorrentDownload torrentDownload = this.torrentDownload;
            if (torrentDownload != null) {
                torrentDownload.abort();
            }
            final NsGithub nsGithub = this.nsGithub;
            if (nsGithub != null) {
                Objects.requireNonNull(nsGithub);
                new Thread(new Runnable() { // from class: ru.stalker.ns.DownloadService$$ExternalSyntheticLambda3
                    @Override // java.lang.Runnable
                    public final void run() {
                        NsGithub.this.abort();
                    }
                }, "download-abort").start();
            }
            if (this.worker == null) {
                stopSelf();
            }
            return 2;
        }
        if (!ACTION_START.equals(action) || this.worker != null) {
            return 2;
        }
        final String stringExtra = intent.getStringExtra(EXTRA_LINK);
        final File file = new File(intent.getStringExtra(EXTRA_DIR));
        final String stringExtra2 = intent.getStringExtra(EXTRA_MOD);
        final String stringExtra3 = intent.getStringExtra(EXTRA_PARTS);
        String stringExtra4 = stringExtra2 == null ? intent.getStringExtra(EXTRA_TORRENT) : null;
        final boolean booleanExtra = intent.getBooleanExtra(EXTRA_VERIFY, false);
        boolean z = stringExtra2 == null && stringExtra4 == null && intent.getBooleanExtra(EXTRA_GITHUB, false);
        this.title = stringExtra2 != null ? "Загрузка мода" : "Загрузка игры";
        if (stringExtra4 != null || z) {
            this.title = "Загрузка «Народной солянки»";
        }
        createChannel();
        final boolean z2 = z;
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
        state2.status = stringExtra2 != null ? "Получаю список файлов мода…" : "Проверяю ссылку…";
        state2.mod = stringExtra2;
        state2.torrent = stringExtra4 != null;
        state2.web = 0;
        state2.seeds = 0;
        state2.peers = 0;
        state2.upSpeed = 0L;
        if (stringExtra4 != null) {
            state2.status = "Готовлю торрент…";
        }
        state2.github = z2;
        if (z2) {
            state2.status = "Подключаюсь к GitHub автора сборки…";
        }
        state2.speed = 0L;
        state2.total = 0L;
        state2.done = 0L;
        state2.file = "";
        final SharedPreferences sharedPreferences = getSharedPreferences("launcher_ns", 4);
        this.main.post(this.tick);
        final String str = stringExtra4;
        Thread thread = new Thread(new Runnable() { // from class: ru.stalker.ns.DownloadService$$ExternalSyntheticLambda4
            @Override // java.lang.Runnable
            public final void run() {
                DownloadService.this.m5903lambda$onStartCommand$1$rustalkernsDownloadService(stringExtra2, file, stringExtra3, z2, booleanExtra, sharedPreferences, str, stringExtra);
            }
        }, "game-download");
        this.worker = thread;
        thread.start();
        return 2;
    }

    /* JADX WARN: Type inference failed for: r2v0, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r2v1 */
    /* JADX WARN: Type inference failed for: r2v2 */
    /* JADX WARN: Type inference failed for: r2v23 */
    /* JADX WARN: Type inference failed for: r2v24, types: [ru.stalker.hub.NsGithub, ru.stalker.hub.TorrentDownload, ru.stalker.ns.GameDownload, ru.stalker.ns.ModDownload] */
    /* JADX WARN: Type inference failed for: r2v25 */
    /* JADX WARN: Type inference failed for: r2v3, types: [ru.stalker.hub.NsGithub, ru.stalker.hub.TorrentDownload, ru.stalker.ns.GameDownload, ru.stalker.ns.ModDownload] */
    /* JADX WARN: Type inference failed for: r2v34 */
    /* JADX WARN: Type inference failed for: r2v5, types: [ru.stalker.hub.NsGithub, ru.stalker.hub.TorrentDownload, ru.stalker.ns.GameDownload, ru.stalker.ns.ModDownload] */
    /* JADX WARN: Type inference failed for: r2v7 */
    /* renamed from: lambda$onStartCommand$1$ru-stalker-ns-DownloadService, reason: not valid java name */
    /* synthetic */ void m5903lambda$onStartCommand$1$rustalkernsDownloadService(String str, File file, String str2, boolean z, boolean z2, SharedPreferences sharedPreferences, String str3, String str4) {
        ?? r2;
        String str5;
        final String str6;
        ?? r22 = str2;
        final long[] jArr = {System.currentTimeMillis(), 0};
        GameDownload.Listener listener = new GameDownload.Listener() { // from class: ru.stalker.ns.DownloadService.2
            @Override // ru.stalker.ns.GameDownload.Listener
            public void onStatus(String str7) {
                DownloadService.state.status = str7;
            }

            @Override // ru.stalker.ns.GameDownload.Listener
            public void onProgress(String str7, long j, long j2) {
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
                DownloadService.state.file = str7;
                DownloadService.state.done = j;
                DownloadService.state.total = j2;
                DownloadService.state.status = "Загрузка " + str7;
            }
        };
        try {
            try {
                try {
                } catch (Throwable th) {
                    th = th;
                    this.download = r22;
                    this.modDownload = r22;
                    this.torrentDownload = r22;
                    this.nsGithub = r22;
                    State state2 = state;
                    state2.running = false;
                    state2.speed = 0L;
                    throw th;
                }
            } catch (Exception e) {
                e = e;
                r2 = 0;
            }
            if (str != null) {
                ModDownload.Mod mod = null;
                for (ModDownload.Mod mod2 : ModDownload.fetch(file)) {
                    if (mod2.id.equals(str)) {
                        mod = mod2;
                    }
                }
                if (mod == null) {
                    throw new GameDownload.Fatal("Мода больше нет на сервере.");
                }
                HashSet hashSet = new HashSet();
                if (r22 != 0) {
                    for (String str7 : r22.split(",")) {
                        if (!str7.isEmpty()) {
                            hashSet.add(str7);
                        }
                    }
                }
                ModDownload.Mod mod3 = mod;
                this.modDownload = new ModDownload(file, mod3, hashSet, listener, this.stop);
                this.modDownload.run();
                State state3 = state;
                state3.finished = true;
                state3.status = "Мод «" + mod3.title + "» установлен";
                try {
                    ModApi.installed(this, new File(GameFiles.appdata(file), "shop"), mod3.id, mod3.version);
                } catch (Exception unused) {
                }
            } else if (z) {
                this.nsGithub = new NsGithub(file, z2, new NsGithub.Listener() { // from class: ru.stalker.ns.DownloadService.3
                    @Override // ru.stalker.hub.NsGithub.Listener
                    public void onStatus(String str8) {
                        DownloadService.state.status = str8;
                    }

                    @Override // ru.stalker.hub.NsGithub.Listener
                    public void onProgress(String str8, long j, long j2, long j3) {
                        DownloadService.state.file = str8;
                        DownloadService.state.done = j;
                        DownloadService.state.total = j2;
                        DownloadService.state.speed = j3;
                    }
                }, this.stop);
                this.nsGithub.run();
                sharedPreferences.edit().putString("game_dir", file.getAbsolutePath()).apply();
                State state4 = state;
                state4.finished = true;
                state4.status = "«Народная солянка» скачана, сверена и собрана — можно играть";
            } else {
                if (str3 == null) {
                    r2 = 0;
                    try {
                        this.download = new GameDownload(file, str4, sharedPreferences, listener, this.stop);
                        this.download.run();
                        sharedPreferences.edit().putString("game_dir", file.getAbsolutePath()).apply();
                        State state5 = state;
                        state5.finished = true;
                        state5.status = "Игра загружена — можно играть";
                        r2 = r2;
                        State state6 = state;
                        str6 = state6.status;
                        this.download = r2;
                        this.modDownload = r2;
                        this.torrentDownload = r2;
                        this.nsGithub = r2;
                        state6.running = false;
                        state6.speed = 0L;
                    } catch (Exception e2) {
                        e = e2;
                        if (this.stop.get()) {
                            state.status = "Загрузка остановлена. «Скачать» продолжит с того же места.";
                            str5 = r2;
                        } else {
                            State state7 = state;
                            state7.error = e.getMessage() == null ? e.toString() : e.getMessage();
                            state7.status = "";
                            str5 = "Ошибка: " + state7.error;
                        }
                        this.download = r2;
                        this.modDownload = r2;
                        this.torrentDownload = r2;
                        this.nsGithub = r2;
                        State state8 = state;
                        state8.running = false;
                        state8.speed = 0L;
                        str6 = str5;
                        this.main.post(new Runnable() { // from class: ru.stalker.ns.DownloadService$$ExternalSyntheticLambda0
                            @Override // java.lang.Runnable
                            public final void run() {
                                DownloadService.this.m5902lambda$onStartCommand$0$rustalkernsDownloadService(str6);
                            }
                        });
                    }
                    this.main.post(new Runnable() { // from class: ru.stalker.ns.DownloadService$$ExternalSyntheticLambda0
                        @Override // java.lang.Runnable
                        public final void run() {
                            DownloadService.this.m5902lambda$onStartCommand$0$rustalkernsDownloadService(str6);
                        }
                    });
                }
                this.torrentDownload = new TorrentDownload(this, new File(getDir("files_ns", 0), EXTRA_TORRENT), file, str3, z2, new TorrentDownload.Listener() { // from class: ru.stalker.ns.DownloadService.4
                    @Override // ru.stalker.hub.TorrentDownload.Listener
                    public void onStatus(String str8) {
                        DownloadService.state.status = str8;
                    }

                    @Override // ru.stalker.hub.TorrentDownload.Listener
                    public void onProgress(TorrentDownload.Progress progress) {
                        DownloadService.state.file = progress.file;
                        DownloadService.state.total = progress.total;
                        DownloadService.state.done = progress.done;
                        DownloadService.state.speed = progress.down;
                        DownloadService.state.upSpeed = progress.up;
                        DownloadService.state.peers = progress.peers;
                        DownloadService.state.seeds = progress.seeds;
                        DownloadService.state.web = progress.web;
                    }
                }, this.stop);
                this.torrentDownload.run();
                if (this.torrentDownload.isMain()) {
                    sharedPreferences.edit().putString("game_dir", this.torrentDownload.gameDir().getAbsolutePath()).apply();
                }
                State state9 = state;
                state9.finished = true;
                state9.status = this.torrentDownload.isMain() ? "«Народная солянка» загружена и сверена с хешами — можно играть" : "Раздача загружена: " + this.torrentDownload.gameDir().getAbsolutePath();
            }
            r2 = 0;
            State state62 = state;
            str6 = state62.status;
            this.download = r2;
            this.modDownload = r2;
            this.torrentDownload = r2;
            this.nsGithub = r2;
            state62.running = false;
            state62.speed = 0L;
            this.main.post(new Runnable() { // from class: ru.stalker.ns.DownloadService$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    DownloadService.this.m5902lambda$onStartCommand$0$rustalkernsDownloadService(str6);
                }
            });
        } catch (Throwable th2) {
            th = th2;
            r22 = 0;
            this.download = r22;
            this.modDownload = r22;
            this.torrentDownload = r22;
            this.nsGithub = r22;
            State state22 = state;
            state22.running = false;
            state22.speed = 0L;
            throw th;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* renamed from: finish, reason: merged with bridge method [inline-methods] */
    public void m5902lambda$onStartCommand$0$rustalkernsDownloadService(String str) {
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
        if (state2.torrent) {
            return describeTorrent(state2);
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

    static String describeTorrent(State state2) {
        long j;
        StringBuilder sb;
        String sb2;
        long j2 = state2.done;
        long j3 = state2.total;
        long j4 = state2.speed;
        long j5 = state2.upSpeed;
        int i = state2.peers;
        int i2 = state2.web;
        StringBuilder sb3 = new StringBuilder();
        sb3.append(gb(j2));
        if (j3 > 0) {
            sb3.append(" из ");
            sb3.append(gb(j3));
            sb3.append(" ГБ (");
            j = 0;
            sb3.append(Math.min(100L, (j2 * 100) / j3));
            sb3.append("%)");
        } else {
            j = 0;
            sb3.append(" ГБ");
        }
        if (j4 > j) {
            sb3.append("  ·  ");
            sb3.append(String.format(Locale.ROOT, "%.1f", Double.valueOf(j4 / 1000000.0d)).replace('.', ','));
            sb3.append(" МБ/с");
        }
        sb3.append("  ·  источников ");
        sb3.append(i);
        if (i2 > 0) {
            sb3.append(", серверов ");
            sb3.append(i2);
        }
        if (j4 > j && j3 > j2) {
            long j6 = (j3 - j2) / j4;
            sb3.append("  ·  осталось ");
            if (j6 >= 3600) {
                sb2 = (j6 / 3600) + " ч " + ((j6 % 3600) / 60) + " мин";
            } else {
                if (j6 >= 60) {
                    sb = new StringBuilder();
                    sb.append(j6 / 60);
                    sb.append(" мин");
                } else {
                    sb = new StringBuilder();
                    sb.append(j6);
                    sb.append(" с");
                }
                sb2 = sb.toString();
            }
            sb3.append(sb2);
        }
        if (j5 > j) {
            sb3.append("  ·  отдача ");
            sb3.append(j5 / 1024);
            sb3.append(" КБ/с");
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
