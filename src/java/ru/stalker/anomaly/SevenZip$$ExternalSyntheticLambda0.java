package ru.stalker.anomaly;

import ru.stalker.anomaly.LzmaDecoder;
import ru.stalker.anomaly.SevenZip;

/* compiled from: D8$$SyntheticClass */
/* loaded from: classes.dex */
public final /* synthetic */ class SevenZip$$ExternalSyntheticLambda0 implements LzmaDecoder.Sink {
    public final /* synthetic */ SevenZip.FolderSink f$0;

    @Override // ru.stalker.anomaly.LzmaDecoder.Sink
    public final void write(byte[] bArr, int i, int i2) {
        this.f$0.data(bArr, i, i2);
    }
}
