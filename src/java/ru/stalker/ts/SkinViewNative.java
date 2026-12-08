package ru.stalker.ts;

/* loaded from: classes2.dex */
final class SkinViewNative {
    static final boolean OK;

    static native void accent(long j, float f, float f2, float f3);

    static native long create();

    /* JADX INFO: Access modifiers changed from: package-private */
    public static native void destroy(long j);

    static native boolean draw(long j, int i, int i2, float f);

    static native void glInit(long j);

    static native void glRelease(long j);

    static native void item(long j, boolean z);

    static native boolean mount(String str);

    static native String prepare(long j, String str);

    static native void transparent(long j, boolean z);

    static native void view(long j, float f, float f2, float f3, float f4);

    static native void weapon(long j, int i);

    static {
        boolean z;
        try {
            System.loadLibrary("skinview");
            z = true;
        } catch (Throwable unused) {
            z = false;
        }
        OK = z;
    }

    private SkinViewNative() {
    }
}
