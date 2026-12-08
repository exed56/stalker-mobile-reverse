package ru.stalker.ts;

import ru.stalker.ts.ShopApi;
import ru.stalker.ts.SocialPage;
import ru.stalker.ts.WarPage;

/* compiled from: D8$$SyntheticClass */
/* loaded from: classes2.dex */
public final /* synthetic */ class SocialPage$24$$ExternalSyntheticLambda0 implements SocialPage.Reply {
    public final /* synthetic */ WarPage.Callback f$0;

    public /* synthetic */ SocialPage$24$$ExternalSyntheticLambda0(WarPage.Callback callback) {
        this.f$0 = callback;
    }

    @Override // ru.stalker.ts.SocialPage.Reply
    public final void done(ShopApi.Reply reply) {
        this.f$0.done(reply);
    }
}
