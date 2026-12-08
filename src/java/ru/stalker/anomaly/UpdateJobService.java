package ru.stalker.anomaly;

import android.app.job.JobParameters;
import android.app.job.JobService;
import ru.stalker.anomaly.UpdateChecker;
import ru.stalker.hub.HubNews;

/* loaded from: classes.dex */
public final class UpdateJobService extends JobService {
    @Override // android.app.job.JobService
    public boolean onStopJob(JobParameters jobParameters) {
        return true;
    }

    @Override // android.app.job.JobService
    public boolean onStartJob(final JobParameters jobParameters) {
        new Thread(new Runnable() { // from class: ru.stalker.anomaly.UpdateJobService$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                UpdateJobService.this.m1771lambda$onStartJob$0$rustalkeranomalyUpdateJobService(jobParameters);
            }
        }, "update-job").start();
        return true;
    }

    /* renamed from: lambda$onStartJob$0$ru-stalker-anomaly-UpdateJobService, reason: not valid java name */
    /* synthetic */ void m1771lambda$onStartJob$0$rustalkeranomalyUpdateJobService(JobParameters jobParameters) {
        UpdateChecker.Info fetch = UpdateChecker.fetch(getApplicationContext());
        if (fetch != null) {
            UpdateChecker.notifyIfNew(getApplicationContext(), fetch);
        }
        HubNews.notifyPending(getApplicationContext());
        jobFinished(jobParameters, false);
    }
}
