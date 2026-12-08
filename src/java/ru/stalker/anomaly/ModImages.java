package ru.stalker.anomaly;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.os.Handler;
import android.os.Looper;
import android.util.LruCache;
import android.widget.ImageView;
import java.io.File;
import java.security.MessageDigest;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/* loaded from: classes.dex */
final class ModImages {
    private static final LruCache<String, Bitmap> memory = new LruCache<String, Bitmap>(25165824) { // from class: ru.stalker.anomaly.ModImages.1
        /* JADX INFO: Access modifiers changed from: protected */
        @Override // android.util.LruCache
        public int sizeOf(String str, Bitmap bitmap) {
            return bitmap.getByteCount();
        }
    };
    private static final ExecutorService io = Executors.newFixedThreadPool(3);
    private static final Handler ui = new Handler(Looper.getMainLooper());

    private ModImages() {
    }

    static void load(Context context, final String str, final ImageView imageView, final int i) {
        if (str == null) {
            return;
        }
        final String str2 = str + "@" + i;
        imageView.setTag(str2);
        Bitmap bitmap = memory.get(str2);
        if (bitmap != null) {
            imageView.setImageBitmap(bitmap);
        } else {
            final File file = new File(context.getCacheDir(), "anomaly_mods");
            io.execute(new Runnable() { // from class: ru.stalker.anomaly.ModImages$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    ModImages.lambda$load$1(file, str, i, str2, imageView);
                }
            });
        }
    }

    static /* synthetic */ void lambda$load$1(File file, String str, int i, final String str2, final ImageView imageView) {
        final Bitmap decode = decode(file(file, str), i);
        if (decode != null) {
            memory.put(str2, decode);
        }
        ui.post(new Runnable() { // from class: ru.stalker.anomaly.ModImages$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                ModImages.lambda$load$0(decode, str2, imageView);
            }
        });
    }

    static /* synthetic */ void lambda$load$0(Bitmap bitmap, String str, ImageView imageView) {
        if (bitmap == null || !str.equals(imageView.getTag())) {
            return;
        }
        imageView.setImageBitmap(bitmap);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Removed duplicated region for block: B:61:0x00ad  */
    /* JADX WARN: Type inference failed for: r9v0, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r9v2 */
    /* JADX WARN: Type inference failed for: r9v4, types: [java.net.HttpURLConnection] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private static java.io.File file(java.io.File r8, java.lang.String r9) {
        /*
            java.io.File r0 = new java.io.File
            java.lang.String r1 = hash(r9)
            r0.<init>(r8, r1)
            boolean r1 = r0.isFile()
            if (r1 == 0) goto L1a
            long r1 = r0.length()
            r3 = 0
            int r1 = (r1 > r3 ? 1 : (r1 == r3 ? 0 : -1))
            if (r1 <= 0) goto L1a
            return r0
        L1a:
            r8.mkdirs()
            java.io.File r1 = new java.io.File
            java.lang.String r2 = r0.getName()
            java.lang.StringBuilder r3 = new java.lang.StringBuilder
            r3.<init>()
            r3.append(r2)
            java.lang.String r2 = ".part"
            r3.append(r2)
            java.lang.String r2 = r3.toString()
            r1.<init>(r8, r2)
            r8 = 0
            java.net.HttpURLConnection r9 = ru.stalker.anomaly.Channel.open(r9)     // Catch: java.lang.Throwable -> L9c java.lang.Exception -> La1
            r2 = 8000(0x1f40, float:1.121E-41)
            r9.setConnectTimeout(r2)     // Catch: java.lang.Throwable -> L9a java.lang.Exception -> La2
            r2 = 20000(0x4e20, float:2.8026E-41)
            r9.setReadTimeout(r2)     // Catch: java.lang.Throwable -> L9a java.lang.Exception -> La2
            int r2 = r9.getResponseCode()     // Catch: java.lang.Throwable -> L9a java.lang.Exception -> La2
            int r2 = r2 / 100
            r3 = 2
            if (r2 == r3) goto L55
            if (r9 == 0) goto L54
            r9.disconnect()
        L54:
            return r8
        L55:
            java.io.InputStream r2 = r9.getInputStream()     // Catch: java.lang.Throwable -> L9a java.lang.Exception -> La2
            java.io.FileOutputStream r3 = new java.io.FileOutputStream     // Catch: java.lang.Throwable -> L8e
            r3.<init>(r1)     // Catch: java.lang.Throwable -> L8e
            r4 = 32768(0x8000, float:4.5918E-41)
            byte[] r4 = new byte[r4]     // Catch: java.lang.Throwable -> L84
        L63:
            int r5 = r2.read(r4)     // Catch: java.lang.Throwable -> L84
            if (r5 <= 0) goto L6e
            r6 = 0
            r3.write(r4, r6, r5)     // Catch: java.lang.Throwable -> L84
            goto L63
        L6e:
            r3.close()     // Catch: java.lang.Throwable -> L8e
            if (r2 == 0) goto L76
            r2.close()     // Catch: java.lang.Throwable -> L9a java.lang.Exception -> La2
        L76:
            boolean r1 = r1.renameTo(r0)     // Catch: java.lang.Throwable -> L9a java.lang.Exception -> La2
            if (r1 == 0) goto L7d
            goto L7e
        L7d:
            r0 = r8
        L7e:
            if (r9 == 0) goto L83
            r9.disconnect()
        L83:
            return r0
        L84:
            r0 = move-exception
            r3.close()     // Catch: java.lang.Throwable -> L89
            goto L8d
        L89:
            r3 = move-exception
            r0.addSuppressed(r3)     // Catch: java.lang.Throwable -> L8e
        L8d:
            throw r0     // Catch: java.lang.Throwable -> L8e
        L8e:
            r0 = move-exception
            if (r2 == 0) goto L99
            r2.close()     // Catch: java.lang.Throwable -> L95
            goto L99
        L95:
            r2 = move-exception
            r0.addSuppressed(r2)     // Catch: java.lang.Throwable -> L9a java.lang.Exception -> La2
        L99:
            throw r0     // Catch: java.lang.Throwable -> L9a java.lang.Exception -> La2
        L9a:
            r8 = move-exception
            goto Lab
        L9c:
            r9 = move-exception
            r7 = r9
            r9 = r8
            r8 = r7
            goto Lab
        La1:
            r9 = r8
        La2:
            r1.delete()     // Catch: java.lang.Throwable -> L9a
            if (r9 == 0) goto Laa
            r9.disconnect()
        Laa:
            return r8
        Lab:
            if (r9 == 0) goto Lb0
            r9.disconnect()
        Lb0:
            throw r8
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.anomaly.ModImages.file(java.io.File, java.lang.String):java.io.File");
    }

    private static Bitmap decode(File file, int i) {
        if (file == null) {
            return null;
        }
        BitmapFactory.Options options = new BitmapFactory.Options();
        int i2 = 1;
        options.inJustDecodeBounds = true;
        BitmapFactory.decodeFile(file.getAbsolutePath(), options);
        if (options.outWidth <= 0) {
            file.delete();
            return null;
        }
        while (true) {
            int i3 = i2 * 2;
            if (options.outWidth / i3 < i) {
                BitmapFactory.Options options2 = new BitmapFactory.Options();
                options2.inSampleSize = i2;
                return BitmapFactory.decodeFile(file.getAbsolutePath(), options2);
            }
            i2 = i3;
        }
    }

    private static String hash(String str) {
        try {
            byte[] digest = MessageDigest.getInstance("SHA-1").digest(str.getBytes("UTF-8"));
            StringBuilder sb = new StringBuilder();
            for (byte b : digest) {
                sb.append(String.format("%02x", Byte.valueOf(b)));
            }
            return sb.toString();
        } catch (Exception unused) {
            return Integer.toHexString(str.hashCode());
        }
    }
}
