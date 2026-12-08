package ru.stalker.ns;

import android.app.job.JobParameters;
import android.app.job.JobService;
import ru.stalker.hub.HubNews;
import ru.stalker.ns.UpdateChecker;

/* loaded from: classes.dex */
public final class UpdateJobService extends JobService {
    @Override // android.app.job.JobService
    public boolean onStopJob(JobParameters jobParameters) {
        return true;
    }

    @Override // android.app.job.JobService
    public boolean onStartJob(final JobParameters jobParameters) {
        new Thread(new Runnable() { // from class: ru.stalker.ns.UpdateJobService$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                UpdateJobService.this.m7578lambda$onStartJob$0$rustalkernsUpdateJobService(jobParameters);
            }
        }, "update-job").start();
        return true;
    }

    /* renamed from: lambda$onStartJob$0$ru-stalker-ns-UpdateJobService, reason: not valid java name */
    /* synthetic */ void m7578lambda$onStartJob$0$rustalkernsUpdateJobService(JobParameters jobParameters) {
        UpdateChecker.Info fetch = UpdateChecker.fetch(getApplicationContext());
        if (fetch != null) {
            UpdateChecker.notifyIfNew(getApplicationContext(), fetch);
        }
        HubNews.notifyPending(getApplicationContext());
        jobFinished(jobParameters, false);
    }
}
