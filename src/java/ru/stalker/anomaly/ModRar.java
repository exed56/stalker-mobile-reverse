package ru.stalker.anomaly;

import android.os.ParcelFileDescriptor;
import android.system.Os;
import android.system.OsConstants;
import android.util.Log;
import java.io.IOException;
import java.io.InputStream;

/* loaded from: classes.dex */
final class ModRar implements AutoCloseable {
    private static boolean loaded;
    boolean dir;
    boolean encrypted;
    private long h;
    String name;
    long size;

    private static native void close(long j);

    private static native boolean dir(long j);

    private static native boolean encrypted(long j);

    private static native String next(long j) throws IOException;

    private static native long open(int i) throws IOException;

    /* JADX INFO: Access modifiers changed from: private */
    public static native int read(long j, byte[] bArr, int i, int i2) throws IOException;

    private static native long size(long j);

    private static native void skip(long j);

    static synchronized boolean available() {
        boolean z;
        synchronized (ModRar.class) {
            if (!loaded) {
                try {
                    System.loadLibrary("modrar");
                    loaded = true;
                } catch (Throwable th) {
                    Log.w("ModRar", "нет libmodrar: " + String.valueOf(th));
                }
            }
            z = loaded;
        }
        return z;
    }

    ModRar(ParcelFileDescriptor parcelFileDescriptor) throws IOException {
        if (!available()) {
            throw new IOException("распаковщик RAR не загрузился");
        }
        ParcelFileDescriptor dup = parcelFileDescriptor.dup();
        try {
            Os.lseek(dup.getFileDescriptor(), 0L, OsConstants.SEEK_SET);
            this.h = open(dup.detachFd());
        } catch (Exception unused) {
            dup.close();
            throw new IOException("RAR: файл нельзя перечитать с начала");
        }
    }

    boolean next() throws IOException {
        String next = next(this.h);
        this.name = next;
        if (next == null) {
            return false;
        }
        this.name = next.replace('\\', '/');
        this.size = size(this.h);
        this.dir = dir(this.h) || this.name.endsWith("/");
        this.encrypted = encrypted(this.h);
        return true;
    }

    void skipData() {
        skip(this.h);
    }

    InputStream stream() {
        return new InputStream() { // from class: ru.stalker.anomaly.ModRar.1
            final byte[] one = new byte[1];

            @Override // java.io.InputStream
            public int read() throws IOException {
                if (read(this.one, 0, 1) <= 0) {
                    return -1;
                }
                return this.one[0] & 255;
            }

            @Override // java.io.InputStream
            public int read(byte[] bArr, int i, int i2) throws IOException {
                if (i2 == 0) {
                    return 0;
                }
                int read = ModRar.read(ModRar.this.h, bArr, i, i2);
                if (read <= 0) {
                    return -1;
                }
                return read;
            }
        };
    }

    @Override // java.lang.AutoCloseable
    public void close() {
        long j = this.h;
        if (j != 0) {
            close(j);
        }
        this.h = 0L;
    }
}
