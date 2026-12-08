package ru.stalker.anomaly;

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.app.Service;
import android.content.Context;
import android.content.Intent;
import android.os.Build;
import android.os.IBinder;
import android.os.PowerManager;

/* loaded from: classes.dex */
public final class CoopKeepAlive extends Service {
    private static final String CHANNEL = "coop";
    private static final int NOTIFY_ID = 4501;
    private PowerManager.WakeLock wakeLock;

    @Override // android.app.Service
    public IBinder onBind(Intent intent) {
        return null;
    }

    static void start(Context context, boolean z) {
        try {
            context.startForegroundService(new Intent(context, (Class<?>) CoopKeepAlive.class).putExtra("host", z));
        } catch (Throwable th) {
            CoopLog.ev("служба отряда не запустилась: " + String.valueOf(th));
        }
    }

    static void stop(Context context) {
        try {
            context.stopService(new Intent(context, (Class<?>) CoopKeepAlive.class));
        } catch (Throwable unused) {
        }
    }

    @Override // android.app.Service
    public int onStartCommand(Intent intent, int i, int i2) {
        String str;
        boolean z = intent != null && intent.getBooleanExtra("host", false);
        NotificationManager notificationManager = (NotificationManager) getSystemService("notification");
        NotificationChannel notificationChannel = new NotificationChannel(CHANNEL, "Отряд в Зоне", 2);
        notificationChannel.setShowBadge(false);
        notificationManager.createNotificationChannel(notificationChannel);
        PendingIntent activity = PendingIntent.getActivity(this, 0, new Intent(this, (Class<?>) GameActivity.class).addFlags(805306368), 201326592);
        Notification.Builder builder = new Notification.Builder(this, CHANNEL);
        if (z) {
            str = "Вы командир: пока игра свёрнута, мир отряда на паузе. Вернитесь, чтобы продолжить.";
        } else {
            str = "Связь с командиром держится. Вернитесь в игру, чтобы продолжить.";
        }
        builder.setContentTitle("Отряд в Зоне").setContentText(str).setStyle(new Notification.BigTextStyle().bigText(str)).setSmallIcon(android.R.drawable.stat_sys_upload).setOngoing(true).setContentIntent(activity);
        Notification build = builder.build();
        try {
            if (Build.VERSION.SDK_INT >= 29) {
                startForeground(NOTIFY_ID, build, 1);
            } else {
                startForeground(NOTIFY_ID, build);
            }
            if (this.wakeLock == null) {
                PowerManager.WakeLock newWakeLock = ((PowerManager) getSystemService("power")).newWakeLock(1, "stalker:coop");
                this.wakeLock = newWakeLock;
                newWakeLock.setReferenceCounted(false);
                this.wakeLock.acquire(10800000L);
            }
            CoopLog.ev("служба отряда запущена (" + (z ? "командир" : "боец") + ")");
            return 2;
        } catch (Throwable th) {
            CoopLog.ev("служба отряда: startForeground не удался: " + String.valueOf(th));
            stopSelf();
            return 2;
        }
    }

    @Override // android.app.Service
    public void onDestroy() {
        PowerManager.WakeLock wakeLock = this.wakeLock;
        if (wakeLock != null && wakeLock.isHeld()) {
            this.wakeLock.release();
        }
        super.onDestroy();
    }
}
