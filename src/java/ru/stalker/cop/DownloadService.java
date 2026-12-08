package ru.stalker.cop;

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
import java.util.ArrayList;
import java.util.HashSet;
import java.util.Locale;
import java.util.Objects;
import java.util.concurrent.atomic.AtomicBoolean;
import ru.stalker.cop.GameDownload;
import ru.stalker.cop.ModDownload;

/* loaded from: classes.dex */
public class DownloadService extends Service {
    static final String ACTION_START = "ru.stalker.cop.download.START";
    static final String ACTION_STOP = "ru.stalker.cop.download.STOP";
    private static final String CHANNEL = "download";
    static final String EXTRA_DIR = "dir";
    static final String EXTRA_LINK = "link";
    static final String EXTRA_MAPS = "maps";
    static final String EXTRA_MOD = "mod";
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
    private final Runnable tick = new Runnable() { // from class: ru.stalker.cop.DownloadService.1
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
        volatile boolean running;
        volatile long speed;
        volatile long total;
        volatile String status = "";
        volatile String file = "";

        State() {
        }
    }

    @Override // android.app.Service
    public int onStartCommand(Intent intent, int i, int i2) {
        String str;
        String str2;
        String action = intent == null ? null : intent.getAction();
        if (ACTION_STOP.equals(action)) {
            this.stop.set(true);
            final GameDownload gameDownload = this.download;
            if (gameDownload != null) {
                Objects.requireNonNull(gameDownload);
                new Thread(new Runnable() { // from class: ru.stalker.cop.DownloadService$$ExternalSyntheticLambda1
                    @Override // java.lang.Runnable
                    public final void run() {
                        GameDownload.this.abort();
                    }
                }, "download-abort").start();
            }
            final ModDownload modDownload = this.modDownload;
            if (modDownload != null) {
                Objects.requireNonNull(modDownload);
                new Thread(new Runnable() { // from class: ru.stalker.cop.DownloadService$$ExternalSyntheticLambda2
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
            final String stringExtra2 = intent.getStringExtra(EXTRA_MOD);
            final String stringExtra3 = intent.getStringExtra(EXTRA_PARTS);
            final String stringExtra4 = intent.getStringExtra(EXTRA_MAPS);
            if (stringExtra4 != null) {
                str = "Загрузка сетевых карт";
            } else {
                str = stringExtra2 != null ? "Загрузка мода" : "Загрузка игры";
            }
            this.title = str;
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
            if (stringExtra4 != null) {
                str2 = "Получаю список карт…";
            } else {
                str2 = stringExtra2 != null ? "Получаю список файлов мода…" : "Проверяю ссылку…";
            }
            state2.status = str2;
            state2.mod = stringExtra4 != null ? "mp" : stringExtra2;
            state2.speed = 0L;
            state2.total = 0L;
            state2.done = 0L;
            state2.file = "";
            final SharedPreferences sharedPreferences = getSharedPreferences("launcher_cop", 4);
            this.main.post(this.tick);
            Thread thread = new Thread(new Runnable() { // from class: ru.stalker.cop.DownloadService$$ExternalSyntheticLambda3
                @Override // java.lang.Runnable
                public final void run() {
                    DownloadService.this.m2032lambda$onStartCommand$1$rustalkercopDownloadService(stringExtra4, file, stringExtra2, stringExtra3, stringExtra, sharedPreferences);
                }
            }, "game-download");
            this.worker = thread;
            thread.start();
        }
        return 2;
    }

    /* renamed from: lambda$onStartCommand$1$ru-stalker-cop-DownloadService, reason: not valid java name */
    /* synthetic */ void m2032lambda$onStartCommand$1$rustalkercopDownloadService(String str, File file, String str2, String str3, String str4, SharedPreferences sharedPreferences) {
        final String str5;
        State state2;
        final long[] jArr = {System.currentTimeMillis(), 0};
        GameDownload.Listener listener = new GameDownload.Listener() { // from class: ru.stalker.cop.DownloadService.2
            @Override // ru.stalker.cop.GameDownload.Listener
            public void onStatus(String str6) {
                DownloadService.state.status = str6;
            }

            @Override // ru.stalker.cop.GameDownload.Listener
            public void onProgress(String str6, long j, long j2) {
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
                DownloadService.state.file = str6;
                DownloadService.state.done = j;
                DownloadService.state.total = j2;
                DownloadService.state.status = "Загрузка " + str6;
            }
        };
        try {
            try {
                if (str != null) {
                    ArrayList arrayList = new ArrayList();
                    for (String str6 : str.split(",")) {
                        if (!str6.isEmpty()) {
                            arrayList.add(str6);
                        }
                    }
                    this.modDownload = MpMaps.job(file, arrayList, listener, this.stop);
                    this.modDownload.run();
                    State state3 = state;
                    state3.finished = true;
                    state3.status = arrayList.size() == 1 ? "Карта «" + GameFiles.dmMapName((String) arrayList.get(0)) + "» скачана" : "Сетевые карты скачаны";
                } else if (str2 != null) {
                    ModDownload.Mod mod = null;
                    for (ModDownload.Mod mod2 : ModDownload.fetch(this, file)) {
                        if (mod2.id.equals(str2)) {
                            mod = mod2;
                        }
                    }
                    if (mod == null) {
                        throw new GameDownload.Fatal("Мода больше нет на сервере.");
                    }
                    HashSet hashSet = new HashSet();
                    if (str3 != null) {
                        for (String str7 : str3.split(",")) {
                            if (!str7.isEmpty()) {
                                hashSet.add(str7);
                            }
                        }
                    }
                    this.modDownload = new ModDownload(file, mod, hashSet, listener, this.stop);
                    this.modDownload.run();
                    State state4 = state;
                    state4.finished = true;
                    state4.status = "Мод «" + mod.title + "» установлен";
                    try {
                        ModApi.installed(this, new File(GameFiles.appdata(file), "shop"), mod.id, mod.version);
                    } catch (Exception unused) {
                    }
                } else {
                    this.download = new GameDownload(file, str4, sharedPreferences, listener, this.stop);
                    this.download.run();
                    sharedPreferences.edit().putString("game_dir", file.getAbsolutePath()).apply();
                    State state5 = state;
                    state5.finished = true;
                    state5.status = "Игра загружена — можно играть";
                }
                state2 = state;
                str5 = state2.status;
                this.download = null;
                this.modDownload = null;
            } catch (Exception e) {
                if (this.stop.get()) {
                    state.status = "Загрузка остановлена. «Скачать» продолжит с того же места.";
                    str5 = null;
                } else {
                    State state6 = state;
                    state6.error = e.getMessage() == null ? e.toString() : e.getMessage();
                    state6.status = "";
                    str5 = "Ошибка: " + state6.error;
                }
                this.download = null;
                this.modDownload = null;
                state2 = state;
            }
            state2.running = false;
            state2.speed = 0L;
            this.main.post(new Runnable() { // from class: ru.stalker.cop.DownloadService$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    DownloadService.this.m2031lambda$onStartCommand$0$rustalkercopDownloadService(str5);
                }
            });
        } catch (Throwable th) {
            this.download = null;
            this.modDownload = null;
            State state7 = state;
            state7.running = false;
            state7.speed = 0L;
            throw th;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* renamed from: finish, reason: merged with bridge method [inline-methods] */
    public void m2031lambda$onStartCommand$0$rustalkercopDownloadService(String str) {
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
