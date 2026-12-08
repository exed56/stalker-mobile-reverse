package ru.stalker.soc;

import ru.stalker.soc.ShopApi;
import ru.stalker.soc.SocialPage;
import ru.stalker.soc.WarPage;

/* compiled from: D8$$SyntheticClass */
/* loaded from: classes2.dex */
public final /* synthetic */ class SocialPage$24$$ExternalSyntheticLambda1 implements SocialPage.Reply {
    public final /* synthetic */ WarPage.Callback f$0;

    public /* synthetic */ SocialPage$24$$ExternalSyntheticLambda1(WarPage.Callback callback) {
        this.f$0 = callback;
    }

    @Override // ru.stalker.soc.SocialPage.Reply
    public final void done(ShopApi.Reply reply) {
        this.f$0.done(reply);
    }
}
