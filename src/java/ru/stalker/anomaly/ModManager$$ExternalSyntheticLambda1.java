package ru.stalker.anomaly;

import android.net.Uri;
import java.util.function.Consumer;

/* compiled from: D8$$SyntheticClass */
/* loaded from: classes.dex */
public final /* synthetic */ class ModManager$$ExternalSyntheticLambda1 implements Consumer {
    public final /* synthetic */ ModManager f$0;

    public /* synthetic */ ModManager$$ExternalSyntheticLambda1(ModManager modManager) {
        this.f$0 = modManager;
    }

    @Override // java.util.function.Consumer
    public final void accept(Object obj) {
        this.f$0.opened((Uri) obj);
    }
}
