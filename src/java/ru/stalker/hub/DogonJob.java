package ru.stalker.hub;

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.app.job.JobInfo;
import android.app.job.JobParameters;
import android.app.job.JobScheduler;
import android.app.job.JobService;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.os.PersistableBundle;
import android.util.Log;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URLEncoder;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Locale;
import org.json.JSONObject;

/* loaded from: classes.dex */
public class DogonJob extends JobService {
    private static final String API = "https://stalker-mobile.ru/api/shop/dogon?w=";
    private static final String CHANNEL = "shop_offer";
    private static final long DELAY_MS = 600000;
    private static final int ID = 7702;

    @Override // android.app.job.JobService
    public boolean onStopJob(JobParameters jobParameters) {
        return false;
    }

    public static void schedule(Context context, String str, String str2, String str3) {
        if (str == null || str2 == null || str3 == null) {
            return;
        }
        try {
            JobScheduler jobScheduler = (JobScheduler) context.getSystemService("jobscheduler");
            if (jobScheduler == null) {
                return;
            }
            PersistableBundle persistableBundle = new PersistableBundle();
            persistableBundle.putString("w", str);
            persistableBundle.putString("k", str2);
            persistableBundle.putString("l", str3);
            jobScheduler.schedule(new JobInfo.Builder(ID, new ComponentName(context, (Class<?>) DogonJob.class)).setMinimumLatency(DELAY_MS).setOverrideDeadline(1800000L).setRequiredNetworkType(1).setExtras(persistableBundle).build());
        } catch (RuntimeException e) {
            Log.w("StalkerDogon", "schedule: " + String.valueOf(e));
        }
    }

    @Override // android.app.job.JobService
    public boolean onStartJob(final JobParameters jobParameters) {
        final PersistableBundle extras = jobParameters.getExtras();
        new Thread(new Runnable() { // from class: ru.stalker.hub.DogonJob$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                DogonJob.this.m5654lambda$onStartJob$0$rustalkerhubDogonJob(extras, jobParameters);
            }
        }, "dogon").start();
        return true;
    }

    /* renamed from: lambda$onStartJob$0$ru-stalker-hub-DogonJob, reason: not valid java name */
    /* synthetic */ void m5654lambda$onStartJob$0$rustalkerhubDogonJob(PersistableBundle persistableBundle, JobParameters jobParameters) {
        try {
            check(getApplicationContext(), persistableBundle.getString("w"), persistableBundle.getString("k"), persistableBundle.getString("l"));
        } catch (Exception e) {
            Log.w("StalkerDogon", "check: " + String.valueOf(e));
        }
        jobFinished(jobParameters, false);
    }

    private static void check(Context context, String str, String str2, String str3) throws Exception {
        if (str == null || str2 == null || str3 == null) {
            return;
        }
        HttpURLConnection open = Channel.open(API + URLEncoder.encode(str, "UTF-8"));
        open.setConnectTimeout(10000);
        open.setReadTimeout(20000);
        open.setRequestProperty("Accept", "application/json");
        open.setRequestProperty("X-Shop-Key", str2);
        if (open.getResponseCode() != 200) {
            return;
        }
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        InputStream inputStream = open.getInputStream();
        try {
            byte[] bArr = new byte[4096];
            while (true) {
                int read = inputStream.read(bArr);
                if (read <= 0) {
                    break;
                } else {
                    byteArrayOutputStream.write(bArr, 0, read);
                }
            }
            if (inputStream != null) {
                inputStream.close();
            }
            JSONObject jSONObject = new JSONObject(byteArrayOutputStream.toString("UTF-8"));
            if (jSONObject.optBoolean("offer")) {
                notifyOffer(context, jSONObject.optInt("bonus", 30), jSONObject.optLong("until", System.currentTimeMillis() + 86400000), str3);
            }
        } catch (Throwable th) {
            if (inputStream != null) {
                try {
                    inputStream.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
            }
            throw th;
        }
    }

    private static void notifyOffer(Context context, int i, long j, String str) {
        NotificationManager notificationManager = (NotificationManager) context.getSystemService("notification");
        if (notificationManager == null) {
            return;
        }
        notificationManager.createNotificationChannel(new NotificationChannel(CHANNEL, "Предложения магазина", 4));
        PendingIntent activity = PendingIntent.getActivity(context, ID, new Intent().setClassName(context, str).putExtra("hub", true).putExtra("dogon_topup", true).addFlags(335544320), 201326592);
        String str2 = "Оплата не завершилась — дарим +" + i + "% жетонов";
        String str3 = "Мы видели, что вы не заплатили. Пополните сейчас — получите на " + i + "% больше жетонов. Бонус действует до " + new SimpleDateFormat("HH:mm", new Locale("ru")).format(new Date(j)) + " завтра.";
        Notification.Builder builder = new Notification.Builder(context, CHANNEL);
        builder.setSmallIcon(android.R.drawable.ic_dialog_info).setContentTitle(str2).setContentText(str3).setStyle(new Notification.BigTextStyle().bigText(str3)).setContentIntent(activity).setAutoCancel(true);
        try {
            notificationManager.notify(ID, builder.build());
        } catch (SecurityException unused) {
        }
    }
}
