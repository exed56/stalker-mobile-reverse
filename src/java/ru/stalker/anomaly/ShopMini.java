package ru.stalker.anomaly;

import android.animation.ValueAnimator;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.RadialGradient;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.Typeface;
import android.os.Handler;
import android.os.Looper;
import android.text.Layout;
import android.text.StaticLayout;
import android.text.TextPaint;
import android.text.TextUtils;
import android.view.View;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashSet;
import java.util.List;
import java.util.Set;
import ru.stalker.anomaly.ShopHome;
import ru.stalker.anomaly.ShopMini;
import ru.stalker.anomaly.ShopPage;

/* loaded from: classes.dex */
final class ShopMini {
    static final int AMBER = -1474260;
    static final int AMBER_HI = -547744;
    static final int KIT = -547744;
    static final int MAX = 8;
    static final int NEW = -12597056;
    static final int RARE = -673142;
    static final int RED = -1748163;
    static final int TOP = -34244;

    interface Host {
        void drawItem(Canvas canvas, ShopPage.Item item, RectF rectF);

        String hit();

        ShopPage.Item item(String str);

        List<ShopHome.Offer> kits();

        ShopPage.Item offerItem(ShopHome.Offer offer);

        List<String> popular();

        List<ShopPage.Item> priced();

        boolean ready();
    }

    ShopMini() {
    }

    static final class Pick {
        Bitmap art;
        final String badge;
        final int color;
        final ShopPage.Item it;
        final ShopHome.Offer offer;

        Pick(ShopPage.Item item, ShopHome.Offer offer, String str, int i) {
            this.it = item;
            this.offer = offer;
            this.badge = str;
            this.color = i;
        }

        int old() {
            ShopHome.Offer offer = this.offer;
            return offer != null ? offer.old : this.it.old;
        }

        int price() {
            return this.it.price;
        }

        String name() {
            ShopHome.Offer offer = this.offer;
            return offer != null ? offer.name : this.it.name;
        }
    }

    static List<Pick> build(Context context, Host host) {
        ArrayList arrayList = new ArrayList();
        List<ShopPage.Item> priced = host.priced();
        if (priced != null && !priced.isEmpty() && host.ready()) {
            HashSet hashSet = new HashSet();
            for (ShopPage.Item item : priced) {
                if (item.price > 0) {
                    hashSet.add(item.s);
                }
            }
            HashSet hashSet2 = new HashSet();
            String hit = host.hit();
            if (hit != null && hashSet.contains(hit)) {
                add(arrayList, hashSet2, host.item(hit), null, "ХИТ ДНЯ", RED);
            }
            ArrayList<ShopPage.Item> arrayList2 = new ArrayList();
            for (ShopPage.Item item2 : priced) {
                if (item2.old > item2.price && item2.price > 0) {
                    arrayList2.add(item2);
                }
            }
            Collections.sort(arrayList2, new Comparator() { // from class: ru.stalker.anomaly.ShopMini$$ExternalSyntheticLambda0
                @Override // java.util.Comparator
                public final int compare(Object obj, Object obj2) {
                    int compare;
                    ShopPage.Item item3 = (ShopPage.Item) obj;
                    ShopPage.Item item4 = (ShopPage.Item) obj2;
                    compare = Float.compare((item4.old - item4.price) / item4.old, (item3.old - item3.price) / item3.old);
                    return compare;
                }
            });
            for (ShopPage.Item item3 : arrayList2) {
                if (arrayList.size() >= 4) {
                    break;
                }
                add(arrayList, hashSet2, item3, null, "СКИДКА −" + Math.round(((item3.old - item3.price) * 100.0f) / item3.old) + "%", RED);
            }
            ArrayList<ShopHome.Offer> arrayList3 = new ArrayList(host.kits());
            Collections.sort(arrayList3, new Comparator() { // from class: ru.stalker.anomaly.ShopMini$$ExternalSyntheticLambda1
                @Override // java.util.Comparator
                public final int compare(Object obj, Object obj2) {
                    int compare;
                    compare = Integer.compare(((ShopHome.Offer) obj2).discount(), ((ShopHome.Offer) obj).discount());
                    return compare;
                }
            });
            int i = 0;
            int i2 = 0;
            for (ShopHome.Offer offer : arrayList3) {
                if (i2 >= 2 || offer.price <= 0) {
                    break;
                }
                ShopPage.Item offerItem = host.offerItem(offer);
                if (offerItem != null) {
                    Pick add = add(arrayList, hashSet2, offerItem, offer, offer.discount() > 0 ? "НАБОР −" + offer.discount() + "%" : "ВЫГОДНЫЙ НАБОР", -547744);
                    if (add != null) {
                        add.art = offer.art == null ? null : ShopHome.bmp(context, offer.art);
                        i2++;
                    }
                }
            }
            for (String str : host.popular()) {
                if (arrayList.size() >= MAX) {
                    break;
                }
                if (hashSet.contains(str)) {
                    i++;
                    add(arrayList, hashSet2, host.item(str), null, "ХИТ ПРОДАЖ №" + i, TOP);
                }
            }
            ArrayList<ShopPage.Item> arrayList4 = new ArrayList();
            for (ShopPage.Item item4 : priced) {
                if (item4.price > 0 && item4.special()) {
                    arrayList4.add(item4);
                }
            }
            Collections.sort(arrayList4, new Comparator() { // from class: ru.stalker.anomaly.ShopMini$$ExternalSyntheticLambda2
                @Override // java.util.Comparator
                public final int compare(Object obj, Object obj2) {
                    int compare;
                    compare = Integer.compare(((ShopPage.Item) obj2).price, ((ShopPage.Item) obj).price);
                    return compare;
                }
            });
            for (ShopPage.Item item5 : arrayList4) {
                if (arrayList.size() >= MAX) {
                    break;
                }
                add(arrayList, hashSet2, item5, null, "РЕДКОЕ", RARE);
            }
        }
        return arrayList;
    }

    private static Pick add(List<Pick> list, Set<String> set, ShopPage.Item item, ShopHome.Offer offer, String str, int i) {
        if (item == null || set.contains(item.s) || list.size() >= MAX) {
            return null;
        }
        set.add(item.s);
        Pick pick = new Pick(item, offer, str, i);
        list.add(pick);
        return pick;
    }

    static final class Teaser extends View {
        private static final long SHOW_MS = 4000;
        private final ValueAnimator anim;
        private int idx;
        private String key;
        private final OnPick onPick;
        private final Paint paint;
        private float phase;
        private List<Pick> picks;
        private final RectF rf;
        private boolean running;
        private long shownAt;
        private final Source src;
        private final Runnable tick;
        private final TextPaint tp;
        private final Handler ui;

        interface OnPick {
            void open(Pick pick);
        }

        interface Source {
            Host host();
        }

        Teaser(Context context, Source source, final OnPick onPick) {
            super(context);
            this.ui = new Handler(Looper.getMainLooper());
            this.paint = new Paint(3);
            this.tp = new TextPaint(1);
            this.rf = new RectF();
            this.picks = new ArrayList();
            this.key = "";
            this.tick = new Runnable() { // from class: ru.stalker.anomaly.ShopMini.Teaser.1
                @Override // java.lang.Runnable
                public void run() {
                    if (Teaser.this.running) {
                        Teaser.this.refresh();
                        if (Teaser.this.picks.size() > 1 && System.currentTimeMillis() - Teaser.this.shownAt >= Teaser.SHOW_MS) {
                            Teaser.this.next();
                        }
                        Teaser.this.ui.postDelayed(this, 300L);
                    }
                }
            };
            this.src = source;
            this.onPick = onPick;
            setClickable(true);
            setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ShopMini$Teaser$$ExternalSyntheticLambda1
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    ShopMini.Teaser.this.m936lambda$new$0$rustalkeranomalyShopMini$Teaser(onPick, view);
                }
            });
            ValueAnimator ofFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
            this.anim = ofFloat;
            ofFloat.setDuration(2400L);
            ofFloat.setRepeatCount(-1);
            ofFloat.setInterpolator(null);
            ofFloat.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: ru.stalker.anomaly.ShopMini$Teaser$$ExternalSyntheticLambda2
                @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                    ShopMini.Teaser.this.m937lambda$new$1$rustalkeranomalyShopMini$Teaser(valueAnimator);
                }
            });
            setVisibility(ShopMini.MAX);
        }

        /* renamed from: lambda$new$0$ru-stalker-anomaly-ShopMini$Teaser, reason: not valid java name */
        /* synthetic */ void m936lambda$new$0$rustalkeranomalyShopMini$Teaser(OnPick onPick, View view) {
            Pick cur = cur();
            if (cur != null) {
                onPick.open(cur);
            }
        }

        /* renamed from: lambda$new$1$ru-stalker-anomaly-ShopMini$Teaser, reason: not valid java name */
        /* synthetic */ void m937lambda$new$1$rustalkeranomalyShopMini$Teaser(ValueAnimator valueAnimator) {
            this.phase = ((Float) valueAnimator.getAnimatedValue()).floatValue();
            invalidate();
        }

        Pick cur() {
            int i = this.idx;
            if (i < 0 || i >= this.picks.size()) {
                return null;
            }
            return this.picks.get(this.idx);
        }

        void setRunning(boolean z) {
            if (z == this.running) {
                return;
            }
            this.running = z;
            this.ui.removeCallbacks(this.tick);
            if (z) {
                refresh();
                if (!this.anim.isStarted()) {
                    this.anim.start();
                }
                this.ui.postDelayed(this.tick, 300L);
                return;
            }
            this.anim.cancel();
            animate().cancel();
            setVisibility(ShopMini.MAX);
            this.key = "";
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void refresh() {
            Host host = this.src.host();
            List<Pick> arrayList = host == null ? new ArrayList<>() : ShopMini.build(getContext(), host);
            StringBuilder sb = new StringBuilder();
            for (Pick pick : arrayList) {
                sb.append(pick.it.s);
                sb.append(':');
                sb.append(pick.price());
                sb.append(';');
            }
            if (sb.toString().equals(this.key)) {
                return;
            }
            String str = cur() == null ? null : cur().it.s;
            this.picks = arrayList;
            this.key = sb.toString();
            this.idx = 0;
            for (int i = 0; i < this.picks.size(); i++) {
                if (this.picks.get(i).it.s.equals(str)) {
                    this.idx = i;
                }
            }
            this.shownAt = System.currentTimeMillis();
            boolean isEmpty = this.picks.isEmpty();
            if (isEmpty || getVisibility() == 0) {
                if (isEmpty) {
                    setVisibility(ShopMini.MAX);
                }
            } else {
                setVisibility(0);
                setAlpha(0.0f);
                setTranslationY(px(12.0f));
                animate().alpha(1.0f).translationY(0.0f).setDuration(280L).start();
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void next() {
            this.shownAt = System.currentTimeMillis();
            animate().cancel();
            animate().alpha(0.0f).translationX(-px(18.0f)).setDuration(170L).withEndAction(new Runnable() { // from class: ru.stalker.anomaly.ShopMini$Teaser$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    ShopMini.Teaser.this.m938lambda$next$2$rustalkeranomalyShopMini$Teaser();
                }
            }).start();
        }

        /* renamed from: lambda$next$2$ru-stalker-anomaly-ShopMini$Teaser, reason: not valid java name */
        /* synthetic */ void m938lambda$next$2$rustalkeranomalyShopMini$Teaser() {
            this.idx = (this.idx + 1) % Math.max(1, this.picks.size());
            setTranslationX(px(18.0f));
            animate().alpha(1.0f).translationX(0.0f).setDuration(230L).start();
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float f;
            Pick cur = cur();
            if (cur == null) {
                return;
            }
            float width = getWidth();
            float height = getHeight();
            float px = px(10.0f);
            this.rf.set(px(1.0f), px(1.0f), width - px(1.0f), height - px(1.0f));
            this.paint.setShader(new LinearGradient(0.0f, 0.0f, 0.0f, height, -232514539, -233960183, Shader.TileMode.CLAMP));
            canvas.drawRoundRect(this.rf, px, px, this.paint);
            this.paint.setShader(null);
            float sin = (((float) Math.sin(this.phase * 3.141592653589793d * 2.0d)) * 0.5f) + 0.5f;
            this.paint.setStyle(Paint.Style.STROKE);
            this.paint.setStrokeWidth(px(1.5f));
            this.paint.setColor(blend(1722326918, cur.color, sin));
            canvas.drawRoundRect(this.rf, px, px, this.paint);
            this.paint.setStyle(Paint.Style.FILL);
            float px2 = height - px(10.0f);
            RectF rectF = new RectF(px(5.0f), px(5.0f), px(5.0f) + (1.25f * px2), px(5.0f) + px2);
            this.paint.setShader(new RadialGradient(rectF.centerX(), rectF.centerY(), Math.max(rectF.width(), rectF.height()) * 0.6f, (cur.color & 16777215) | 1426063360, cur.color & 16777215, Shader.TileMode.CLAMP));
            canvas.drawRect(rectF, this.paint);
            this.paint.setShader(null);
            float sin2 = ((float) Math.sin(this.phase * 3.141592653589793d * 2.0d)) * px(1.5f);
            RectF rectF2 = new RectF(rectF.left + px(2.0f), rectF.top + px(2.0f) + sin2, rectF.right - px(2.0f), (rectF.bottom - px(2.0f)) + sin2);
            if (cur.art != null) {
                float min = Math.min(rectF2.width() / cur.art.getWidth(), rectF2.height() / cur.art.getHeight());
                float width2 = (cur.art.getWidth() * min) / 2.0f;
                float height2 = (cur.art.getHeight() * min) / 2.0f;
                this.rf.set(rectF2.centerX() - width2, rectF2.centerY() - height2, rectF2.centerX() + width2, rectF2.centerY() + height2);
                canvas.drawBitmap(cur.art, (Rect) null, this.rf, this.paint);
            } else {
                Host host = this.src.host();
                if (host != null) {
                    host.drawItem(canvas, cur.it, rectF2);
                }
            }
            float px3 = rectF.right + px(8.0f);
            float px4 = width - px(8.0f);
            this.tp.setTypeface(Typeface.DEFAULT_BOLD);
            this.tp.setTextSize(px(9.5f));
            float measureText = this.tp.measureText(cur.badge) + px(10.0f);
            float px5 = px(15.0f);
            float max = (((float) Math.max(0.0d, Math.sin(this.phase * 3.141592653589793d * 2.0d))) * 0.05f) + 1.0f;
            canvas.save();
            canvas.scale(max, max, px3, px(6.0f) + (px5 / 2.0f));
            this.rf.set(px3, px(6.0f), measureText + px3, px(6.0f) + px5);
            this.paint.setShader(new LinearGradient(0.0f, this.rf.top, 0.0f, this.rf.bottom, lighten(cur.color), cur.color, Shader.TileMode.CLAMP));
            canvas.drawRoundRect(this.rf, px(4.0f), px(4.0f), this.paint);
            this.paint.setShader(null);
            this.tp.setColor(-15463163);
            canvas.drawText(cur.badge, px(5.0f) + px3, this.rf.centerY() - ((this.tp.ascent() + this.tp.descent()) / 2.0f), this.tp);
            canvas.restore();
            this.tp.setTypeface(Typeface.DEFAULT_BOLD);
            this.tp.setTextSize(px(12.5f));
            this.tp.setColor(-792634);
            float f2 = px4 - px3;
            int max2 = Math.max(10, Math.round(f2));
            StaticLayout staticLayout = new StaticLayout(cur.name(), this.tp, max2, Layout.Alignment.ALIGN_NORMAL, 0.95f, 0.0f, false);
            int min2 = Math.min(2, staticLayout.getLineCount());
            canvas.save();
            canvas.translate(px3, px(25.0f));
            if (staticLayout.getLineCount() > 2) {
                staticLayout = new StaticLayout(TextUtils.ellipsize(cur.name(), this.tp, max2 * 1.85f, TextUtils.TruncateAt.END), this.tp, max2, Layout.Alignment.ALIGN_NORMAL, 0.95f, 0.0f, false);
            }
            StaticLayout staticLayout2 = staticLayout;
            canvas.clipRect(0, 0, max2, staticLayout2.getLineBottom(min2 - 1));
            staticLayout2.draw(canvas);
            canvas.restore();
            float px6 = height - px(10.0f);
            ShopPage.drawToken(canvas, this.paint, px(6.0f) + px3, px6 - px(5.0f), px(6.5f));
            this.tp.setTextSize(px(15.0f));
            this.tp.setColor(-547744);
            String fmt = ShopPage.fmt(cur.price());
            canvas.drawText(fmt, px(16.0f) + px3, px6, this.tp);
            float px7 = px(6.0f) + px(16.0f) + px3 + this.tp.measureText(fmt);
            int old = cur.old();
            if (old > cur.price()) {
                this.tp.setTypeface(Typeface.DEFAULT);
                this.tp.setTextSize(px(11.0f));
                this.tp.setColor(-7568784);
                String fmt2 = ShopPage.fmt(old);
                canvas.drawText(fmt2, px7, px6, this.tp);
                this.paint.setColor(-7568784);
                this.paint.setStrokeWidth(Math.max(1.0f, px(1.0f)));
                f = 1.0f;
                canvas.drawLine(px7, px6 - px(4.0f), this.tp.measureText(fmt2) + px7, px6 - px(4.0f), this.paint);
            } else {
                f = 1.0f;
            }
            this.tp.setTypeface(Typeface.DEFAULT_BOLD);
            this.tp.setTextSize(px(11.0f));
            this.tp.setColor(ShopMini.AMBER);
            canvas.drawText("КУПИТЬ ›", px4 - this.tp.measureText("КУПИТЬ ›"), px6, this.tp);
            if (this.picks.size() > 1) {
                float min3 = Math.min(f, (System.currentTimeMillis() - this.shownAt) / 4000.0f);
                this.paint.setColor(872415231);
                canvas.drawRect(px3, height - px(3.0f), px4, height - px(2.0f), this.paint);
                this.paint.setColor(cur.color);
                canvas.drawRect(px3, height - px(3.0f), px3 + (f2 * min3), height - px(2.0f), this.paint);
            }
        }

        private static int lighten(int i) {
            return Math.min(255, (i & 255) + 40) | (Math.min(255, ((i >> 16) & 255) + 40) << 16) | (-16777216) | (Math.min(255, ((i >> ShopMini.MAX) & 255) + 40) << ShopMini.MAX);
        }

        private static int blend(int i, int i2, float f) {
            int i3 = i >>> 24;
            int i4 = (i >> 16) & 255;
            int i5 = (i >> ShopMini.MAX) & 255;
            return Math.round((i & 255) + (((i2 & 255) - r7) * f)) | (Math.round(i3 + (((i2 >>> 24) - i3) * f)) << 24) | (Math.round(i4 + ((((i2 >> 16) & 255) - i4) * f)) << 16) | (Math.round(i5 + ((((i2 >> ShopMini.MAX) & 255) - i5) * f)) << ShopMini.MAX);
        }

        private float px(float f) {
            return f * getResources().getDisplayMetrics().density;
        }
    }
}
