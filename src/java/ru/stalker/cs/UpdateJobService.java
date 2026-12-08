package ru.stalker.cs;

import android.app.job.JobParameters;
import android.app.job.JobService;
import ru.stalker.cs.UpdateChecker;
import ru.stalker.hub.HubNews;

/* loaded from: classes.dex */
public final class UpdateJobService extends JobService {
    @Override // android.app.job.JobService
    public boolean onStopJob(JobParameters jobParameters) {
        return true;
    }

    @Override // android.app.job.JobService
    public boolean onStartJob(final JobParameters jobParameters) {
        new Thread(new Runnable() { // from class: ru.stalker.cs.UpdateJobService$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                UpdateJobService.this.m5562lambda$onStartJob$0$rustalkercsUpdateJobService(jobParameters);
            }
        }, "update-job").start();
        return true;
    }

    /* renamed from: lambda$onStartJob$0$ru-stalker-cs-UpdateJobService, reason: not valid java name */
    /* synthetic */ void m5562lambda$onStartJob$0$rustalkercsUpdateJobService(JobParameters jobParameters) {
        UpdateChecker.Info fetch = UpdateChecker.fetch(getApplicationContext());
        if (fetch != null) {
            UpdateChecker.notifyIfNew(getApplicationContext(), fetch);
        }
        HubNews.notifyPending(getApplicationContext());
        jobFinished(jobParameters, false);
    }
}
