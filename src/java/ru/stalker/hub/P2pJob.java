package ru.stalker.hub;

import android.app.job.JobInfo;
import android.app.job.JobParameters;
import android.app.job.JobScheduler;
import android.app.job.JobService;
import android.content.ComponentName;
import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;

/* loaded from: classes.dex */
public class P2pJob extends JobService {
    static final int ID = 7701;
    private static final long RUN_MS = 540000;
    private JobParameters current;
    private final Handler main = new Handler(Looper.getMainLooper());

    static void schedule(Context context) {
        JobScheduler jobScheduler = (JobScheduler) context.getSystemService("jobscheduler");
        if (jobScheduler == null) {
            return;
        }
        boolean z = P2p.on(context, P2p.K_SEED) && P2p.on(context, P2p.K_BG) && P2p.anyInstalled(context);
        int i = P2p.on(context, P2p.K_MOBILE) ? 1 : 2;
        try {
            JobInfo pendingJob = jobScheduler.getPendingJob(ID);
            if (!z) {
                if (pendingJob != null) {
                    jobScheduler.cancel(ID);
                }
            } else {
                if (pendingJob != null && pendingJob.getNetworkType() == i && pendingJob.isRequireCharging()) {
                    return;
                }
                try {
                    jobScheduler.schedule(new JobInfo.Builder(ID, new ComponentName(context, (Class<?>) P2pJob.class)).setPeriodic(900000L).setRequiresCharging(true).setRequiredNetworkType(i).setPersisted(true).build());
                } catch (RuntimeException e) {
                    Log.w("StalkerP2p", "job: " + String.valueOf(e));
                }
            }
        } catch (RuntimeException e2) {
            Log.w("StalkerP2p", "job: " + String.valueOf(e2));
        }
    }

    @Override // android.app.job.JobService
    public boolean onStartJob(JobParameters jobParameters) {
        if (!P2p.ready() || !P2p.on(this, P2p.K_SEED) || !P2p.on(this, P2p.K_BG)) {
            return false;
        }
        this.current = jobParameters;
        P2p.jobStart(new Runnable() { // from class: ru.stalker.hub.P2pJob$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                P2pJob.this.m5736lambda$onStartJob$0$rustalkerhubP2pJob();
            }
        });
        this.main.postDelayed(new P2pJob$$ExternalSyntheticLambda1(this), RUN_MS);
        return true;
    }

    /* renamed from: lambda$onStartJob$0$ru-stalker-hub-P2pJob, reason: not valid java name */
    /* synthetic */ void m5736lambda$onStartJob$0$rustalkerhubP2pJob() {
        this.main.post(new P2pJob$$ExternalSyntheticLambda1(this));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void finish() {
        JobParameters jobParameters = this.current;
        if (jobParameters == null) {
            return;
        }
        this.current = null;
        this.main.removeCallbacksAndMessages(null);
        P2p.jobStop();
        jobFinished(jobParameters, false);
    }

    @Override // android.app.job.JobService
    public boolean onStopJob(JobParameters jobParameters) {
        this.current = null;
        this.main.removeCallbacksAndMessages(null);
        P2p.jobStop();
        return false;
    }
}
