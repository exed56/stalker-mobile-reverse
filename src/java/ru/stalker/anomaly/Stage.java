package ru.stalker.anomaly;

import android.content.Context;
import android.content.res.Configuration;
import android.graphics.Rect;
import android.os.Build;
import android.util.DisplayMetrics;
import android.view.WindowManager;

/* loaded from: classes.dex */
final class Stage {
    static final int STAGE_H = 400;
    static final int STAGE_W = 800;

    private Stage() {
    }

    static Configuration config(Context context) {
        int i;
        int i2;
        try {
            WindowManager windowManager = (WindowManager) context.getSystemService("window");
            if (Build.VERSION.SDK_INT >= 30) {
                Rect bounds = windowManager.getMaximumWindowMetrics().getBounds();
                i = bounds.width();
                i2 = bounds.height();
            } else {
                DisplayMetrics displayMetrics = new DisplayMetrics();
                windowManager.getDefaultDisplay().getRealMetrics(displayMetrics);
                int i3 = displayMetrics.widthPixels;
                int i4 = displayMetrics.heightPixels;
                i = i3;
                i2 = i4;
            }
            int max = Math.max(i, i2);
            int min = Math.min(i, i2);
            if (max > 0 && min > 0) {
                float min2 = Math.min(min / 400.0f, max / 800.0f);
                Configuration configuration = new Configuration();
                configuration.densityDpi = Math.max(80, (int) (min2 * 160.0f));
                configuration.fontScale = 1.0f;
                return configuration;
            }
        } catch (Throwable unused) {
        }
        return null;
    }
}
