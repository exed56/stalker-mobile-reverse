package ru.stalker.soc;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Paint;
import android.graphics.RectF;
import android.os.SystemClock;
import android.view.View;
import java.util.ArrayDeque;
import org.json.JSONObject;

/* loaded from: classes2.dex */
final class MedalToast extends View {
    private static final long HOLD = 4500;
    private static final long IN = 380;
    private static final long OUT = 420;
    private JSONObject cur;
    private Bitmap icon;
    private Runnable onShow;
    private final Paint p;
    private float plaqueScale;
    private final ArrayDeque<JSONObject> queue;
    private final RectF r;
    private long shownAt;

    MedalToast(Context context) {
        super(context);
        this.queue = new ArrayDeque<>();
        this.p = new Paint(3);
        this.r = new RectF();
        this.plaqueScale = 1.0f;
        this.plaqueScale = SocialApi.plaqueScale(context);
        setClickable(false);
        setFocusable(false);
    }

    void setOnShow(Runnable runnable) {
        this.onShow = runnable;
    }

    void add(JSONObject jSONObject) {
        this.queue.add(jSONObject);
        if (this.cur == null) {
            next();
        }
    }

    private void next() {
        JSONObject poll = this.queue.poll();
        this.cur = poll;
        if (poll == null) {
            invalidate();
            return;
        }
        this.icon = SocialArt.medal(getContext(), this.cur.optString("id"));
        this.shownAt = SystemClock.uptimeMillis();
        Runnable runnable = this.onShow;
        if (runnable != null) {
            runnable.run();
        }
        invalidate();
    }

    private float dp(float f) {
        return f * getResources().getDisplayMetrics().density * this.plaqueScale;
    }

    /* JADX WARN: Removed duplicated region for block: B:15:0x0177  */
    /* JADX WARN: Removed duplicated region for block: B:18:0x0199  */
    /* JADX WARN: Removed duplicated region for block: B:21:0x02a1 A[LOOP:0: B:21:0x02a1->B:25:0x02c3, LOOP_START, PHI: r2
      0x02a1: PHI (r2v52 java.lang.String) = (r2v50 java.lang.String), (r2v54 java.lang.String) binds: [B:20:0x029f, B:25:0x02c3] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Removed duplicated region for block: B:31:0x0191  */
    @Override // android.view.View
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    protected void onDraw(android.graphics.Canvas r31) {
        /*
            Method dump skipped, instructions count: 749
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.soc.MedalToast.onDraw(android.graphics.Canvas):void");
    }

    private static float ease(float f) {
        float max = 1.0f - Math.max(0.0f, Math.min(1.0f, f));
        return 1.0f - ((max * max) * max);
    }
}
