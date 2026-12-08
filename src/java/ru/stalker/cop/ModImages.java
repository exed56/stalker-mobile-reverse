package ru.stalker.cop;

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
    private static final LruCache<String, Bitmap> memory = new LruCache<String, Bitmap>(25165824) { // from class: ru.stalker.cop.ModImages.1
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

    static void load(final Context context, final String str, final ImageView imageView, final int i) {
        if (str == null) {
            return;
        }
        final String str2 = str + "@" + i;
        imageView.setTag(str2);
        Bitmap bitmap = memory.get(str2);
        if (bitmap != null) {
            imageView.setImageBitmap(bitmap);
        } else {
            final File file = new File(context.getCacheDir(), "cop_mods");
            io.execute(new Runnable() { // from class: ru.stalker.cop.ModImages$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    ModImages.lambda$load$1(context, file, str, i, str2, imageView);
                }
            });
        }
    }

    static /* synthetic */ void lambda$load$1(Context context, File file, String str, int i, final String str2, final ImageView imageView) {
        final Bitmap decode = decode(file(context, file, str), i);
        if (decode != null) {
            memory.put(str2, decode);
        }
        ui.post(new Runnable() { // from class: ru.stalker.cop.ModImages$$ExternalSyntheticLambda1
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

    /* JADX WARN: Code restructure failed: missing block: B:27:0x00a5, code lost:
    
        if (r2.renameTo(r1) != false) goto L40;
     */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Removed duplicated region for block: B:98:0x011a  */
    /* JADX WARN: Type inference failed for: r5v3, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r7v7, types: [android.content.res.AssetManager] */
    /* JADX WARN: Type inference failed for: r8v11, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r8v12 */
    /* JADX WARN: Type inference failed for: r8v14, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r8v15, types: [java.lang.Throwable] */
    /* JADX WARN: Type inference failed for: r8v16, types: [java.io.FileOutputStream, java.io.OutputStream] */
    /* JADX WARN: Type inference failed for: r8v21 */
    /* JADX WARN: Type inference failed for: r8v22 */
    /* JADX WARN: Type inference failed for: r8v23 */
    /* JADX WARN: Type inference failed for: r8v24 */
    /* JADX WARN: Type inference failed for: r8v3 */
    /* JADX WARN: Type inference failed for: r8v5 */
    /* JADX WARN: Type inference failed for: r8v7, types: [java.net.HttpURLConnection] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private static java.io.File file(android.content.Context r7, java.io.File r8, java.lang.String r9) {
        /*
            Method dump skipped, instructions count: 286
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.cop.ModImages.file(android.content.Context, java.io.File, java.lang.String):java.io.File");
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
