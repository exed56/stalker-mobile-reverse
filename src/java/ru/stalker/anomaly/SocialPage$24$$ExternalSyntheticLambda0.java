package ru.stalker.anomaly;

import ru.stalker.anomaly.ShopApi;
import ru.stalker.anomaly.SocialPage;
import ru.stalker.anomaly.WarPage;

/* compiled from: D8$$SyntheticClass */
/* loaded from: classes.dex */
public final /* synthetic */ class SocialPage$24$$ExternalSyntheticLambda0 implements SocialPage.Reply {
    public final /* synthetic */ WarPage.Callback f$0;

    public /* synthetic */ SocialPage$24$$ExternalSyntheticLambda0(WarPage.Callback callback) {
        this.f$0 = callback;
    }

    @Override // ru.stalker.anomaly.SocialPage.Reply
    public final void done(ShopApi.Reply reply) {
        this.f$0.done(reply);
    }
}
