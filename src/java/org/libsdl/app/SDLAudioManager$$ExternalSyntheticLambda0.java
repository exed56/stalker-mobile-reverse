package org.libsdl.app;

import android.media.AudioDeviceInfo;
import java.util.function.ToIntFunction;

/* compiled from: D8$$SyntheticClass */
/* loaded from: classes.dex */
public final /* synthetic */ class SDLAudioManager$$ExternalSyntheticLambda0 implements ToIntFunction {
    @Override // java.util.function.ToIntFunction
    public final int applyAsInt(Object obj) {
        return ((AudioDeviceInfo) obj).getId();
    }
}
