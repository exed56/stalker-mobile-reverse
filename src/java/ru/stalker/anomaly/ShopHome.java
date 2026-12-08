package ru.stalker.anomaly;

import android.animation.ValueAnimator;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RadialGradient;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.drawable.Drawable;
import android.os.Handler;
import android.os.Looper;
import android.text.StaticLayout;
import android.text.TextPaint;
import android.text.TextUtils;
import android.util.TypedValue;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import android.view.animation.DecelerateInterpolator;
import android.widget.FrameLayout;
import android.widget.HorizontalScrollView;
import android.widget.LinearLayout;
import android.widget.TextView;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Objects;
import java.util.Set;
import org.json.JSONArray;
import org.json.JSONObject;
import ru.stalker.anomaly.ShopHome;
import ru.stalker.anomaly.ShopPage;
import ru.stalker.anomaly.SocialViews;

/* loaded from: classes.dex */
final class ShopHome {
    static final int AMBER = -1140913;
    static final int AMBER_HI = -541299;
    static final int BLOOD = -3655381;
    static final int C_ALL = -923910;
    static final int C_KIT = -538528;
    static final int C_MERC = -1748163;
    static final int C_PEACE = -7420417;
    static final int INK = -15463652;
    static final int MUTED = -5924942;
    static final int PAPER = -923910;
    static final int STEEL = -15199202;
    private Carousel carousel;
    private final Context ctx;
    private final Host host;
    static final Frame TAB = new Frame("sh_tab", 0.06f, 0.24f, 0.06f, 0.24f);
    static final Frame TAB_SEL = new Frame("sh_tab_sel", 0.06f, 0.25f, 0.06f, 0.25f);
    static final Frame TITLE = new Frame("sh_title", 0.05f, 0.22f, 0.05f, 0.22f);
    static final Frame CARD = new Frame("sh_card", 0.08f, 0.06f, 0.08f, 0.19f);
    static final Frame BANNER = new Frame("sh_banner", 0.04f, 0.12f, 0.04f, 0.12f);
    static final Frame BUY = new Frame("sh_buy", 0.09f, 0.24f, 0.09f, 0.24f);
    static final Frame BALANCE = new Frame("sh_balance", 0.25f, 0.2f, 0.23f, 0.2f);
    static final Frame BADGE = new Frame("sh_badge", 0.12f, 0.2f, 0.12f, 0.2f);
    static final String[] CAT_ICON = {"sh_i_weapons", "sh_i_ammo", "sh_i_armor", "sh_i_med", "sh_i_food", "sh_i_nades", "sh_i_addons", "sh_i_arts", "sh_i_gear", "sh_i_parts", "sh_i_workshop"};
    static final int C_WPN = -4732970;
    static final int C_ARMOR = -8402086;
    static final int C_MED = -10497126;
    static final int C_POP = -34244;
    static final int C_ART = -673142;
    static final int C_SVC = -12597056;
    static final int C_WORK = -2057632;
    static final int[] CAT_COLOR = {C_WPN, -2049952, C_ARMOR, C_MED, -1531798, C_POP, -6310712, C_ART, C_SVC, -2590086, C_WORK};
    private static final String[] FALLBACK = {"kit:assault", "svc:repair", "medkit", "wpn_ak74", "kit:novice", "svc:stash", "antirad", "kit:hunter", "ammo_5.45x39_fmj", "svc:heal", "detector_advanced", "kit:master", "lead_box", "grenade_f1", "kit:sniper"};
    private final Handler ui = new Handler(Looper.getMainLooper());
    private final Paint paint = new Paint(3);
    private final RectF rf = new RectF();
    private final Path clip = new Path();

    interface Host {
        int catCount(int i);

        void drawItem(Canvas canvas, ShopPage.Item item, RectF rectF);

        ShopPage.Item item(String str);

        List<Offer> kits();

        boolean mercs();

        void openCat(int i);

        void openItem(ShopPage.Item item);

        void openKits();

        void openMercs();

        void openOffer(Offer offer);

        void openServices();

        List<Offer> peace();

        List<String> popular();

        List<ShopPage.Item> priced();

        JSONArray promos();

        List<Offer> services();
    }

    static Bitmap bmp(Context context, String str) {
        return SocialArt.res(context, str);
    }

    static final class Frame {
        private static final Paint FP = new Paint(3);
        final float b;
        private Bitmap bitmap;
        final float l;
        final float r;
        final String res;
        private int[] spec;
        final float t;

        Frame(String str, float f, float f2, float f3, float f4) {
            this.res = str;
            this.l = f;
            this.t = f2;
            this.r = f3;
            this.b = f4;
        }

        private boolean load(Context context) {
            if (this.bitmap != null) {
                return true;
            }
            Bitmap bmp = ShopHome.bmp(context, this.res);
            this.bitmap = bmp;
            if (bmp == null) {
                return false;
            }
            float width = bmp.getWidth();
            float height = this.bitmap.getHeight();
            this.spec = new int[]{0, Math.round(this.l * width), Math.round(this.t * height), Math.round(this.r * width), Math.round(this.b * height)};
            return true;
        }

        void draw(Context context, Canvas canvas, RectF rectF, float f, Paint paint) {
            draw(context, canvas, rectF, f, 255);
        }

        void draw(Context context, Canvas canvas, RectF rectF, float f, int i) {
            if (load(context)) {
                Paint paint = FP;
                paint.setAlpha(i);
                SocialArt.nine(canvas, this.bitmap, this.spec, rectF, f / Math.max(1, r2[2]), paint);
            }
        }

        float inset(Context context, float f, int i) {
            if (!load(context)) {
                return 0.0f;
            }
            int[] iArr = this.spec;
            return (iArr[i] * f) / Math.max(1, iArr[2]);
        }
    }

    static final class FrameBg extends Drawable {
        private final Context c;
        private final float edge;
        private final Frame f;
        private final Paint p = new Paint(3);
        private final RectF r = new RectF();

        @Override // android.graphics.drawable.Drawable
        public int getOpacity() {
            return -3;
        }

        FrameBg(Context context, Frame frame, float f) {
            this.c = context;
            this.f = frame;
            this.edge = ShopHome.dp(context, f);
        }

        @Override // android.graphics.drawable.Drawable
        public void draw(Canvas canvas) {
            this.r.set(getBounds());
            this.f.draw(this.c, canvas, this.r, this.edge, this.p.getAlpha());
        }

        @Override // android.graphics.drawable.Drawable
        public void setAlpha(int i) {
            this.p.setAlpha(i);
        }

        @Override // android.graphics.drawable.Drawable
        public void setColorFilter(ColorFilter colorFilter) {
            this.p.setColorFilter(colorFilter);
        }
    }

    static final class BunkerBg extends Drawable {
        private final Bitmap art;
        private final boolean overGame;
        private final Paint p = new Paint(3);
        private final RectF r = new RectF();

        @Override // android.graphics.drawable.Drawable
        public int getOpacity() {
            return -1;
        }

        @Override // android.graphics.drawable.Drawable
        public void setAlpha(int i) {
        }

        @Override // android.graphics.drawable.Drawable
        public void setColorFilter(ColorFilter colorFilter) {
        }

        BunkerBg(Context context, boolean z) {
            this.art = ShopHome.bmp(context, "sh_bg");
            this.overGame = z;
        }

        @Override // android.graphics.drawable.Drawable
        public void draw(Canvas canvas) {
            Canvas canvas2;
            Rect bounds = getBounds();
            this.r.set(bounds);
            this.p.setShader(null);
            this.p.setColor(-16054002);
            canvas.drawRect(this.r, this.p);
            if (this.art != null) {
                this.p.setAlpha(this.overGame ? 170 : 200);
                canvas2 = canvas;
                SocialArt.cover(canvas2, this.art, this.r, 0.5f, 0.45f, this.p);
                this.p.setAlpha(255);
            } else {
                canvas2 = canvas;
            }
            this.p.setShader(new LinearGradient(0.0f, bounds.top, 0.0f, bounds.bottom, new int[]{1879048192, 805306368, -1610612736}, (float[]) null, Shader.TileMode.CLAMP));
            canvas2.drawRect(this.r, this.p);
            this.p.setShader(new RadialGradient(bounds.exactCenterX(), bounds.exactCenterY(), Math.max(bounds.width(), bounds.height()) * 0.7f, new int[]{0, 0, -1879048192}, new float[]{0.0f, 0.6f, 1.0f}, Shader.TileMode.CLAMP));
            canvas2.drawRect(this.r, this.p);
            this.p.setShader(null);
        }
    }

    static TextView buyButton(Context context) {
        TextView textView = new TextView(context);
        textView.setTypeface(SettingsWidgets.COND);
        textView.setTextColor(INK);
        textView.setTextSize(2, 18.0f);
        textView.setLetterSpacing(0.08f);
        textView.setGravity(17);
        textView.setAllCaps(true);
        textView.setSingleLine(true);
        textView.setBackground(new FrameBg(context, BUY, 13.0f));
        int round = Math.round(dp(context, 22.0f));
        textView.setPadding(round, 0, round, 0);
        textView.setMinHeight(Math.round(dp(context, 50.0f)));
        textView.setClickable(true);
        textView.setOnTouchListener(new View.OnTouchListener() { // from class: ru.stalker.anomaly.ShopHome$$ExternalSyntheticLambda1
            @Override // android.view.View.OnTouchListener
            public final boolean onTouch(View view, MotionEvent motionEvent) {
                return ShopHome.lambda$buyButton$0(view, motionEvent);
            }
        });
        return textView;
    }

    static /* synthetic */ boolean lambda$buyButton$0(View view, MotionEvent motionEvent) {
        if (motionEvent.getActionMasked() == 0) {
            view.animate().scaleX(0.97f).scaleY(0.97f).setDuration(70L).start();
            return false;
        }
        if (motionEvent.getActionMasked() != 1 && motionEvent.getActionMasked() != 3) {
            return false;
        }
        view.animate().scaleX(1.0f).scaleY(1.0f).setDuration(160L).start();
        return false;
    }

    static float dp(Context context, float f) {
        return TypedValue.applyDimension(1, f, context.getResources().getDisplayMetrics());
    }

    static final class Offer {
        static final int KIT = 0;
        static final int PEACE = 2;
        static final int SERVICE = 1;
        final String art;
        final String desc;
        final String id;
        final int kind;
        final int maxQty;
        final String name;
        final int old;
        final int price;
        final String s;
        final List<String> itemS = new ArrayList();
        final List<Integer> itemN = new ArrayList();

        Offer(int i, String str, String str2, String str3, String str4, String str5, int i2, int i3, int i4) {
            this.kind = i;
            this.s = str;
            this.id = str2;
            this.name = str3;
            this.desc = str4;
            this.art = str5;
            this.price = i2;
            this.old = i3;
            this.maxQty = i4;
        }

        int discount() {
            int i = this.old;
            if (i <= this.price || i <= 0) {
                return 0;
            }
            return Math.round(((i - r1) * 100.0f) / i);
        }

        String label() {
            int i = this.kind;
            return i == 0 ? "НАБОР" : i == 2 ? "МИР С ГРУППИРОВКОЙ" : "УСЛУГА";
        }
    }

    static void parse(JSONObject jSONObject, List<Offer> list, List<Offer> list2, List<Offer> list3) {
        JSONArray optJSONArray = jSONObject.optJSONArray("kits");
        if (optJSONArray != null) {
            for (int i = 0; i < optJSONArray.length(); i++) {
                JSONObject optJSONObject = optJSONArray.optJSONObject(i);
                if (optJSONObject != null) {
                    String optString = optJSONObject.optString("id");
                    Offer offer = new Offer(0, "kit:" + optString, optString, optJSONObject.optString("n"), optJSONObject.optString("d"), "sh_kit_" + optString, optJSONObject.optInt("p"), optJSONObject.optInt("old"), 5);
                    JSONArray optJSONArray2 = optJSONObject.optJSONArray("items");
                    if (optJSONArray2 != null) {
                        for (int i2 = 0; i2 < optJSONArray2.length(); i2++) {
                            JSONArray optJSONArray3 = optJSONArray2.optJSONArray(i2);
                            if (optJSONArray3 != null) {
                                offer.itemS.add(optJSONArray3.optString(0));
                                offer.itemN.add(Integer.valueOf(optJSONArray3.optInt(1, 1)));
                            }
                        }
                    }
                    if (offer.price > 0) {
                        list.add(offer);
                    }
                }
            }
        }
        JSONArray optJSONArray4 = jSONObject.optJSONArray("services");
        if (optJSONArray4 != null) {
            for (int i3 = 0; i3 < optJSONArray4.length(); i3++) {
                JSONObject optJSONObject2 = optJSONArray4.optJSONObject(i3);
                if (optJSONObject2 != null) {
                    String optString2 = optJSONObject2.optString("id");
                    if (optJSONObject2.optInt("p") > 0) {
                        list2.add(new Offer(1, "svc:" + optString2, optString2, optJSONObject2.optString("n"), optJSONObject2.optString("d"), "sh_svc_" + optString2, optJSONObject2.optInt("p"), optJSONObject2.optInt("o"), 1));
                    }
                }
            }
        }
        JSONObject optJSONObject3 = jSONObject.optJSONObject("peace");
        JSONArray optJSONArray5 = optJSONObject3 == null ? null : optJSONObject3.optJSONArray("factions");
        if (optJSONArray5 != null) {
            for (int i4 = 0; i4 < optJSONArray5.length(); i4++) {
                JSONArray optJSONArray6 = optJSONArray5.optJSONArray(i4);
                if (optJSONArray6 != null) {
                    String optString3 = optJSONArray6.optString(0);
                    list3.add(new Offer(2, "svc:peace:" + optString3, optString3, optJSONArray6.optString(1), optJSONObject3.optString("d"), "sh_peace_" + ("military".equals(optString3) ? "army" : optString3), optJSONObject3.optInt("p"), optJSONObject3.optInt("o"), 1));
                }
            }
        }
    }

    ShopHome(Context context, Host host) {
        this.ctx = context;
        this.host = host;
        if (ShopPage.coinArt == null) {
            ShopPage.coinArt = bmp(context, "sh_coin");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int px(float f) {
        return Math.round(dp(this.ctx, f));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void fresh() {
        this.paint.setShader(null);
        this.paint.setColorFilter(null);
        this.paint.setStyle(Paint.Style.FILL);
        this.paint.setColor(-1);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public float sp(float f) {
        return TypedValue.applyDimension(2, f, this.ctx.getResources().getDisplayMetrics());
    }

    void onShow() {
        Carousel carousel = this.carousel;
        if (carousel != null) {
            carousel.start();
        }
    }

    void onHide() {
        Carousel carousel = this.carousel;
        if (carousel != null) {
            carousel.stop();
        }
    }

    View home() {
        SocialViews.Scroll scroll = new SocialViews.Scroll(this.ctx);
        scroll.setVerticalScrollBarEnabled(false);
        scroll.setVerticalFadingEdgeEnabled(true);
        scroll.setFadingEdgeLength(px(26.0f));
        scroll.setClipToPadding(false);
        scroll.setPadding(0, px(6.0f), 0, px(18.0f));
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        scroll.addView(linearLayout);
        JSONArray promos = this.host.promos();
        JSONObject optJSONObject = promos == null ? null : promos.optJSONObject(0);
        if (optJSONObject != null) {
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, px(64.0f));
            layoutParams.bottomMargin = px(8.0f);
            linearLayout.addView(new PromoBanner(this.ctx, optJSONObject, promos.length()), layoutParams);
        }
        ArrayList arrayList = new ArrayList();
        Iterator<Offer> it = this.host.kits().iterator();
        while (it.hasNext()) {
            arrayList.add(new Slide(it.next()));
        }
        if (this.host.mercs()) {
            arrayList.add(new Slide(null));
        }
        if (!arrayList.isEmpty()) {
            Carousel carousel = new Carousel(this.ctx, arrayList);
            this.carousel = carousel;
            linearLayout.addView(carousel, new LinearLayout.LayoutParams(-1, px(176.0f)));
        }
        List<View> arrayList2 = new ArrayList<>();
        Set<String> hashSet = new HashSet<>();
        Iterator<String> it2 = this.host.popular().iterator();
        while (it2.hasNext()) {
            addPopular(arrayList2, hashSet, it2.next());
        }
        for (String str : FALLBACK) {
            if (arrayList2.size() >= 10) {
                break;
            }
            addPopular(arrayList2, hashSet, str);
        }
        if (arrayList2.size() < 10) {
            ArrayList<ShopPage.Item> arrayList3 = new ArrayList(this.host.priced());
            Collections.sort(arrayList3, new Comparator() { // from class: ru.stalker.anomaly.ShopHome$$ExternalSyntheticLambda6
                @Override // java.util.Comparator
                public final int compare(Object obj, Object obj2) {
                    int compare;
                    compare = Integer.compare(((ShopPage.Item) obj2).price, ((ShopPage.Item) obj).price);
                    return compare;
                }
            });
            for (ShopPage.Item item : arrayList3) {
                if (arrayList2.size() >= 10) {
                    break;
                }
                if (item.cat == 0 || item.cat == 2 || item.cat == 7) {
                    addPopular(arrayList2, hashSet, item.s);
                }
            }
        }
        for (int i = 0; i < Math.min(3, arrayList2.size()); i++) {
            if (arrayList2.get(i) instanceof Tile) {
                ((Tile) arrayList2.get(i)).hit = true;
            }
        }
        section(linearLayout, "sh_i_popular", "Популярное", "Чаще всего берут сталкеры", null, arrayList2, C_POP);
        List<View> arrayList4 = new ArrayList<>();
        Iterator<Offer> it3 = this.host.services().iterator();
        while (it3.hasNext()) {
            arrayList4.add(offerTile(it3.next()));
        }
        final Host host = this.host;
        Objects.requireNonNull(host);
        section(linearLayout, "sh_i_services", "Услуги", "Срабатывают сразу, в игре", new Runnable() { // from class: ru.stalker.anomaly.ShopHome$$ExternalSyntheticLambda7
            @Override // java.lang.Runnable
            public final void run() {
                ShopHome.Host.this.openServices();
            }
        }, arrayList4, C_SVC);
        List<View> arrayList5 = new ArrayList<>();
        Iterator<Offer> it4 = this.host.kits().iterator();
        while (it4.hasNext()) {
            arrayList5.add(kitTile(it4.next()));
        }
        final Host host2 = this.host;
        Objects.requireNonNull(host2);
        section(linearLayout, "sh_i_kits", "Наборы", "Выгоднее, чем по одному", new Runnable() { // from class: ru.stalker.anomaly.ShopHome$$ExternalSyntheticLambda8
            @Override // java.lang.Runnable
            public final void run() {
                ShopHome.Host.this.openKits();
            }
        }, arrayList5, C_KIT);
        if (this.host.mercs()) {
            MercStrip mercStrip = new MercStrip(this.ctx);
            mercStrip.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ShopHome$$ExternalSyntheticLambda9
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    ShopHome.this.m919lambda$home$2$rustalkeranomalyShopHome(view);
                }
            });
            LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, px(96.0f));
            layoutParams2.topMargin = px(14.0f);
            linearLayout.addView(mercStrip, layoutParams2);
        }
        List<View> arrayList6 = new ArrayList<>();
        Iterator<Offer> it5 = this.host.peace().iterator();
        while (it5.hasNext()) {
            arrayList6.add(offerTile(it5.next()));
        }
        final Host host3 = this.host;
        Objects.requireNonNull(host3);
        section(linearLayout, "sh_i_peace", "Мир с группировками", "Налаживает отношения с бойцами", new Runnable() { // from class: ru.stalker.anomaly.ShopHome$$ExternalSyntheticLambda7
            @Override // java.lang.Runnable
            public final void run() {
                ShopHome.Host.this.openServices();
            }
        }, arrayList6, C_PEACE);
        top(linearLayout, 0, "sh_i_weapons", "Лучшее оружие", "Самые сильные стволы витрины", false, C_WPN);
        top(linearLayout, 2, "sh_i_armor", "Броня", "Костюмы и бронекостюмы", false, C_ARMOR);
        top(linearLayout, 7, "sh_i_arts", "Редкие артефакты", "Находки из самых опасных аномалий", false, C_ART);
        top(linearLayout, 3, "sh_i_med", "Для выживания", "Аптечки, бинты, препараты и стимуляторы", false, C_MED);
        top(linearLayout, 10, "sh_i_workshop", "Мастерская", "Ремкомплекты, инструменты и наборы улучшений", false, C_WORK);
        top(linearLayout, 8, "sh_i_gear", "Снаряжение", "Детекторы, фонари с ночным видением и рюкзаки", false, C_SVC);
        ArrayList arrayList7 = new ArrayList();
        for (final int i2 = 0; i2 < ShopPage.CATS.length; i2++) {
            int catCount = this.host.catCount(i2);
            if (catCount != 0) {
                CatTile catTile = new CatTile(this.ctx, CAT_ICON[i2], ShopPage.CATS[i2], catCount);
                catTile.tint = CAT_COLOR[i2];
                catTile.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ShopHome$$ExternalSyntheticLambda10
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        ShopHome.this.m920lambda$home$3$rustalkeranomalyShopHome(i2, view);
                    }
                });
                arrayList7.add(catTile);
            }
        }
        if (!arrayList7.isEmpty()) {
            LinearLayout linearLayout2 = new LinearLayout(this.ctx);
            linearLayout2.setOrientation(1);
            linearLayout2.setBackground(new ShelfBg(-923910));
            linearLayout2.setPadding(px(10.0f), 0, px(10.0f), px(10.0f));
            LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-1, -2);
            layoutParams3.topMargin = px(12.0f);
            linearLayout.addView(linearLayout2, layoutParams3);
            header(linearLayout2, "sh_i_home", "Все разделы", null, null);
            Flow flow = new Flow(this.ctx, px(112.0f), px(92.0f));
            Iterator it6 = arrayList7.iterator();
            while (it6.hasNext()) {
                flow.addView((View) it6.next());
            }
            linearLayout2.addView(flow, new LinearLayout.LayoutParams(-1, -2));
        }
        return scroll;
    }

    /* renamed from: lambda$home$2$ru-stalker-anomaly-ShopHome, reason: not valid java name */
    /* synthetic */ void m919lambda$home$2$rustalkeranomalyShopHome(View view) {
        this.host.openMercs();
    }

    /* renamed from: lambda$home$3$ru-stalker-anomaly-ShopHome, reason: not valid java name */
    /* synthetic */ void m920lambda$home$3$rustalkeranomalyShopHome(int i, View view) {
        this.host.openCat(i);
    }

    private void addPopular(List<View> list, Set<String> set, String str) {
        if (str == null || !set.add(str)) {
            return;
        }
        Offer offer = offer(str);
        if (offer != null) {
            list.add(offer.kind == 0 ? kitTile(offer) : offerTile(offer));
            return;
        }
        for (ShopPage.Item item : this.host.priced()) {
            if (item.s.equals(str)) {
                list.add(itemTile(item));
                return;
            }
        }
    }

    private Offer offer(String str) {
        for (Offer offer : this.host.kits()) {
            if (offer.s.equals(str)) {
                return offer;
            }
        }
        for (Offer offer2 : this.host.services()) {
            if (offer2.s.equals(str)) {
                return offer2;
            }
        }
        for (Offer offer3 : this.host.peace()) {
            if (offer3.s.equals(str)) {
                return offer3;
            }
        }
        return null;
    }

    private void top(LinearLayout linearLayout, final int i, String str, String str2, String str3, final boolean z, int i2) {
        ArrayList arrayList = new ArrayList();
        for (ShopPage.Item item : this.host.priced()) {
            if (item.cat == i) {
                arrayList.add(item);
            }
        }
        if (arrayList.isEmpty()) {
            return;
        }
        Collections.sort(arrayList, new Comparator() { // from class: ru.stalker.anomaly.ShopHome$$ExternalSyntheticLambda12
            @Override // java.util.Comparator
            public final int compare(Object obj, Object obj2) {
                return ShopHome.lambda$top$4(z, (ShopPage.Item) obj, (ShopPage.Item) obj2);
            }
        });
        ArrayList arrayList2 = new ArrayList();
        for (int i3 = 0; i3 < Math.min(10, arrayList.size()); i3++) {
            arrayList2.add(itemTile((ShopPage.Item) arrayList.get(i3)));
        }
        section(linearLayout, str, str2, str3, new Runnable() { // from class: ru.stalker.anomaly.ShopHome$$ExternalSyntheticLambda13
            @Override // java.lang.Runnable
            public final void run() {
                ShopHome.this.m925lambda$top$5$rustalkeranomalyShopHome(i);
            }
        }, arrayList2, i2);
    }

    static /* synthetic */ int lambda$top$4(boolean z, ShopPage.Item item, ShopPage.Item item2) {
        int i;
        int i2;
        if (z) {
            i = item.price;
            i2 = item2.price;
        } else {
            i = item2.price;
            i2 = item.price;
        }
        return Integer.compare(i, i2);
    }

    /* renamed from: lambda$top$5$ru-stalker-anomaly-ShopHome, reason: not valid java name */
    /* synthetic */ void m925lambda$top$5$rustalkeranomalyShopHome(int i) {
        this.host.openCat(i);
    }

    private void section(LinearLayout linearLayout, String str, String str2, String str3, Runnable runnable, List<View> list) {
        section(linearLayout, str, str2, str3, runnable, list, -923910);
    }

    private void section(LinearLayout linearLayout, String str, String str2, String str3, Runnable runnable, List<View> list, int i) {
        if (list.isEmpty()) {
            return;
        }
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(1);
        linearLayout2.setBackground(new ShelfBg(i));
        linearLayout2.setPadding(px(10.0f), 0, px(10.0f), px(10.0f));
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.topMargin = px(12.0f);
        linearLayout.addView(linearLayout2, layoutParams);
        for (View view : list) {
            if (view instanceof Tile) {
                Tile tile = (Tile) view;
                if (tile.accent == 0) {
                    tile.accent = i;
                }
            }
        }
        header(linearLayout2, str, str2, str3, runnable, i);
        HorizontalScrollView horizontalScrollView = new HorizontalScrollView(this.ctx);
        horizontalScrollView.setHorizontalScrollBarEnabled(false);
        horizontalScrollView.setClipToPadding(false);
        horizontalScrollView.setOverScrollMode(2);
        LinearLayout linearLayout3 = new LinearLayout(this.ctx);
        linearLayout3.setOrientation(0);
        for (int i2 = 0; i2 < list.size(); i2++) {
            View view2 = list.get(i2);
            boolean z = view2 instanceof Tile;
            LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(px(z ? ((Tile) view2).widthDp : 120), px(z ? ((Tile) view2).heightDp : 160.0f));
            if (i2 > 0) {
                layoutParams2.leftMargin = px(10.0f);
            }
            linearLayout3.addView(view2, layoutParams2);
        }
        horizontalScrollView.addView(linearLayout3);
        linearLayout2.addView(horizontalScrollView, new LinearLayout.LayoutParams(-1, -2));
    }

    private void header(LinearLayout linearLayout, String str, String str2, String str3, Runnable runnable) {
        header(linearLayout, str, str2, str3, runnable, -923910);
    }

    private void header(LinearLayout linearLayout, String str, String str2, String str3, final Runnable runnable, int i) {
        Header header = new Header(this.ctx, str, str2, str3, runnable != null);
        header.accent = i;
        if (runnable != null) {
            header.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ShopHome$$ExternalSyntheticLambda3
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    runnable.run();
                }
            });
        }
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, px(40.0f));
        layoutParams.topMargin = px(6.0f);
        layoutParams.bottomMargin = px(6.0f);
        linearLayout.addView(header, layoutParams);
    }

    private Tile itemTile(final ShopPage.Item item) {
        String str;
        Tile tile = new Tile(this.ctx, 128, 176);
        tile.item = item;
        tile.title = item.name;
        tile.price = item.price;
        tile.old = item.old;
        if (item.old > item.price) {
            str = "−" + Math.round(((item.old - item.price) * 100.0f) / item.old) + "%";
        } else {
            str = null;
        }
        tile.badge = str;
        tile.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ShopHome$$ExternalSyntheticLambda0
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ShopHome.this.m921lambda$itemTile$7$rustalkeranomalyShopHome(item, view);
            }
        });
        return tile;
    }

    /* renamed from: lambda$itemTile$7$ru-stalker-anomaly-ShopHome, reason: not valid java name */
    /* synthetic */ void m921lambda$itemTile$7$rustalkeranomalyShopHome(ShopPage.Item item, View view) {
        this.host.openItem(item);
    }

    private Tile offerTile(final Offer offer) {
        String str;
        String str2;
        Tile tile = new Tile(this.ctx, 150, 190);
        tile.offer = offer;
        tile.art = bmp(this.ctx, offer.art);
        if (offer.kind == 2) {
            str = "Мир: " + offer.name;
        } else {
            str = offer.name;
        }
        tile.title = str;
        tile.price = offer.price;
        tile.old = offer.old;
        if (offer.discount() > 0) {
            str2 = "−" + offer.discount() + "%";
        } else {
            str2 = null;
        }
        tile.badge = str2;
        tile.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ShopHome$$ExternalSyntheticLambda11
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ShopHome.this.m924lambda$offerTile$8$rustalkeranomalyShopHome(offer, view);
            }
        });
        return tile;
    }

    /* renamed from: lambda$offerTile$8$ru-stalker-anomaly-ShopHome, reason: not valid java name */
    /* synthetic */ void m924lambda$offerTile$8$rustalkeranomalyShopHome(Offer offer, View view) {
        this.host.openOffer(offer);
    }

    private Tile kitTile(final Offer offer) {
        String str;
        Tile tile = new Tile(this.ctx, 236, 190);
        tile.offer = offer;
        tile.art = bmp(this.ctx, offer.art);
        tile.artFocusX = 0.28f;
        tile.title = offer.name;
        tile.price = offer.price;
        tile.old = offer.old;
        if (offer.discount() > 0) {
            str = "−" + offer.discount() + "%";
        } else {
            str = null;
        }
        tile.badge = str;
        tile.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ShopHome$$ExternalSyntheticLambda4
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ShopHome.this.m922lambda$kitTile$9$rustalkeranomalyShopHome(offer, view);
            }
        });
        return tile;
    }

    /* renamed from: lambda$kitTile$9$ru-stalker-anomaly-ShopHome, reason: not valid java name */
    /* synthetic */ void m922lambda$kitTile$9$rustalkeranomalyShopHome(Offer offer, View view) {
        this.host.openOffer(offer);
    }

    View kitsPage() {
        SocialViews.Scroll scroll = new SocialViews.Scroll(this.ctx);
        scroll.setVerticalScrollBarEnabled(false);
        scroll.setVerticalFadingEdgeEnabled(true);
        scroll.setFadingEdgeLength(px(26.0f));
        scroll.setClipToPadding(false);
        scroll.setPadding(0, px(6.0f), 0, px(18.0f));
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        for (final Offer offer : this.host.kits()) {
            BigKit bigKit = new BigKit(this.ctx, offer);
            bigKit.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ShopHome$$ExternalSyntheticLambda2
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    ShopHome.this.m923lambda$kitsPage$10$rustalkeranomalyShopHome(offer, view);
                }
            });
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, px(192.0f));
            layoutParams.bottomMargin = px(12.0f);
            linearLayout.addView(bigKit, layoutParams);
        }
        scroll.addView(linearLayout);
        return scroll;
    }

    /* renamed from: lambda$kitsPage$10$ru-stalker-anomaly-ShopHome, reason: not valid java name */
    /* synthetic */ void m923lambda$kitsPage$10$rustalkeranomalyShopHome(Offer offer, View view) {
        this.host.openOffer(offer);
    }

    View servicesPage() {
        SocialViews.Scroll scroll = new SocialViews.Scroll(this.ctx);
        scroll.setVerticalScrollBarEnabled(false);
        scroll.setVerticalFadingEdgeEnabled(true);
        scroll.setFadingEdgeLength(px(26.0f));
        scroll.setClipToPadding(false);
        scroll.setPadding(0, px(2.0f), 0, px(18.0f));
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        Flow flow = new Flow(this.ctx, px(160.0f), px(200.0f));
        Iterator<Offer> it = this.host.services().iterator();
        while (it.hasNext()) {
            flow.addView(offerTile(it.next()));
        }
        linearLayout.addView(flow, new LinearLayout.LayoutParams(-1, -2));
        if (!this.host.peace().isEmpty()) {
            header(linearLayout, "sh_i_peace", "Мир с группировками", "Налаживает отношения с бойцами. Сюжетные правила действуют.", null);
            Flow flow2 = new Flow(this.ctx, px(160.0f), px(200.0f));
            Iterator<Offer> it2 = this.host.peace().iterator();
            while (it2.hasNext()) {
                flow2.addView(offerTile(it2.next()));
            }
            linearLayout.addView(flow2, new LinearLayout.LayoutParams(-1, -2));
        }
        scroll.addView(linearLayout);
        return scroll;
    }

    View offerBody(Offer offer, final Runnable runnable) {
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        FrameLayout frameLayout = new FrameLayout(this.ctx);
        Context context = this.ctx;
        frameLayout.addView(new Art(context, bmp(context, offer.art), offer.kind == 0 ? 0.3f : 0.5f), new FrameLayout.LayoutParams(-1, -1));
        TextView label = label("✕", 17.0f, -923910, true);
        label.setGravity(17);
        label.setShadowLayer(px(4.0f), 0.0f, 0.0f, -16777216);
        label.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ShopHome$$ExternalSyntheticLambda5
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                runnable.run();
            }
        });
        frameLayout.addView(label, new FrameLayout.LayoutParams(px(42.0f), px(42.0f), 8388661));
        if (offer.discount() > 0) {
            TextView badge = badge("−" + offer.discount() + "%", 15.0f);
            FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-2, px(34.0f), 8388659);
            layoutParams.setMargins(px(12.0f), px(12.0f), 0, 0);
            frameLayout.addView(badge, layoutParams);
        }
        linearLayout.addView(frameLayout, new LinearLayout.LayoutParams(-1, px(offer.kind == 0 ? 150.0f : 170.0f)));
        SocialViews.Scroll scroll = new SocialViews.Scroll(this.ctx);
        scroll.setVerticalScrollBarEnabled(false);
        scroll.setFadingEdgeLength(px(18.0f));
        scroll.setVerticalFadingEdgeEnabled(true);
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(1);
        linearLayout2.setPadding(px(18.0f), px(8.0f), px(18.0f), px(10.0f));
        TextView label2 = label(offer.label(), 11.0f, AMBER, true);
        label2.setLetterSpacing(0.16f);
        linearLayout2.addView(label2);
        TextView label3 = label(offer.kind == 2 ? "Мир: " + offer.name : offer.name, 23.0f, -923910, true);
        label3.setLetterSpacing(0.02f);
        linearLayout2.addView(label3);
        TextView label4 = label(offer.desc, 13.0f, -4016433, false);
        label4.setLineSpacing(0.0f, 1.12f);
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams2.topMargin = px(6.0f);
        linearLayout2.addView(label4, layoutParams2);
        if (offer.kind == 0 && !offer.itemS.isEmpty()) {
            TextView label5 = label("В НАБОРЕ", 11.0f, AMBER, true);
            label5.setLetterSpacing(0.16f);
            LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-2, -2);
            layoutParams3.topMargin = px(12.0f);
            linearLayout2.addView(label5, layoutParams3);
            for (int i = 0; i < offer.itemS.size(); i++) {
                KitLine kitLine = new KitLine(this.ctx, this.host.item(offer.itemS.get(i)), offer.itemS.get(i), offer.itemN.get(i).intValue());
                LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(-1, px(40.0f));
                layoutParams4.topMargin = px(4.0f);
                linearLayout2.addView(kitLine, layoutParams4);
            }
            if (offer.old > offer.price) {
                TextView label6 = label("Отдельно эти вещи стоят " + ShopPage.fmt(offer.old) + " — вы экономите " + ShopPage.fmt(offer.old - offer.price) + " " + ShopPage.plural(offer.old - offer.price, "жетон", "жетона", "жетонов"), 12.5f, -6501526, true);
                LinearLayout.LayoutParams layoutParams5 = new LinearLayout.LayoutParams(-1, -2);
                layoutParams5.topMargin = px(10.0f);
                linearLayout2.addView(label6, layoutParams5);
            }
        }
        scroll.addView(linearLayout2);
        linearLayout.addView(scroll, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        return linearLayout;
    }

    private TextView label(String str, float f, int i, boolean z) {
        TextView textView = new TextView(this.ctx);
        textView.setText(str);
        textView.setTextSize(2, f);
        textView.setTextColor(i);
        textView.setTypeface(z ? SettingsWidgets.COND : SettingsWidgets.COND_REG);
        textView.setIncludeFontPadding(false);
        return textView;
    }

    private TextView badge(String str, float f) {
        TextView label = label(str, f, -2844, true);
        label.setGravity(17);
        label.setBackground(new FrameBg(this.ctx, BADGE, 7.0f));
        label.setPadding(px(12.0f), 0, px(12.0f), px(1.0f));
        return label;
    }

    private final class ShelfBg extends Drawable {
        final int accent;
        private final Paint p = new Paint(1);

        @Override // android.graphics.drawable.Drawable
        public int getOpacity() {
            return -3;
        }

        @Override // android.graphics.drawable.Drawable
        public void setAlpha(int i) {
        }

        @Override // android.graphics.drawable.Drawable
        public void setColorFilter(ColorFilter colorFilter) {
        }

        ShelfBg(int i) {
            this.accent = i;
        }

        @Override // android.graphics.drawable.Drawable
        public void draw(Canvas canvas) {
            Rect bounds = getBounds();
            RectF rectF = new RectF(bounds.left + ShopHome.this.px(1.0f), bounds.top + ShopHome.this.px(1.0f), bounds.right - ShopHome.this.px(1.0f), bounds.bottom - ShopHome.this.px(1.0f));
            float px = ShopHome.this.px(10.0f);
            this.p.setStyle(Paint.Style.FILL);
            this.p.setShader(new LinearGradient(0.0f, bounds.top, 0.0f, bounds.bottom, -535687657, -351927032, Shader.TileMode.CLAMP));
            canvas.drawRoundRect(rectF, px, px, this.p);
            this.p.setShader(new LinearGradient(0.0f, bounds.top, 0.0f, bounds.top + ShopHome.this.px(60.0f), SettingsWidgets.alpha(this.accent, 0.16f), 0, Shader.TileMode.CLAMP));
            canvas.drawRoundRect(rectF, px, px, this.p);
            this.p.setShader(null);
            this.p.setStyle(Paint.Style.STROKE);
            this.p.setStrokeWidth(ShopHome.this.px(1.2f));
            this.p.setColor(SettingsWidgets.alpha(this.accent, 0.45f));
            canvas.drawRoundRect(rectF, px, px, this.p);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void drawPrice(Canvas canvas, TextPaint textPaint, float f, float f2, int i, int i2, boolean z) {
        float f3;
        String fmt = ShopPage.fmt(i);
        float textSize = textPaint.getTextSize() * 0.42f;
        float f4 = textSize * 2.0f;
        float px = px(5.0f) + f4 + textPaint.measureText(fmt);
        TextPaint textPaint2 = null;
        String fmt2 = i2 > i ? ShopPage.fmt(i2) : null;
        if (fmt2 != null) {
            textPaint2 = new TextPaint(textPaint);
            textPaint2.setTextSize(textPaint.getTextSize() * 0.72f);
            textPaint2.setColor(MUTED);
            textPaint2.setTypeface(SettingsWidgets.COND_REG);
            f3 = textPaint2.measureText(fmt2) + px(8.0f);
        } else {
            f3 = 0.0f;
        }
        float f5 = z ? (f - px) - f3 : f;
        if (fmt2 != null) {
            canvas.drawText(Lang.t(fmt2), f5, f2, textPaint2);
            float textSize2 = f2 - (textPaint2.getTextSize() * 0.33f);
            this.paint.setColor(BLOOD);
            this.paint.setStrokeWidth(px(1.6f));
            float f6 = f5 + f3;
            canvas.drawLine(f5 - px(1.0f), px(2.0f) + textSize2, f6 - px(7.0f), textSize2 - px(2.0f), this.paint);
            f5 = f6;
        }
        ShopPage.drawToken(canvas, this.paint, f5 + textSize, f2 - (textPaint.getTextSize() * 0.34f), textSize);
        canvas.drawText(Lang.t(fmt), f5 + f4 + px(5.0f), f2, textPaint);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void drawPriceCentered(Canvas canvas, TextPaint textPaint, float f, float f2, int i, int i2) {
        float f3;
        float textSize = (textPaint.getTextSize() * 0.42f * 2.0f) + px(5.0f) + textPaint.measureText(ShopPage.fmt(i));
        if (i2 > i) {
            TextPaint textPaint2 = new TextPaint(textPaint);
            textPaint2.setTextSize(textPaint.getTextSize() * 0.72f);
            textPaint2.setTypeface(SettingsWidgets.COND_REG);
            f3 = textPaint2.measureText(ShopPage.fmt(i2)) + px(8.0f);
        } else {
            f3 = 0.0f;
        }
        drawPrice(canvas, textPaint, f - ((textSize + f3) / 2.0f), f2, i, i2, false);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static StaticLayout textLayout(String str, TextPaint textPaint, int i, int i2) {
        return StaticLayout.Builder.obtain(str, 0, str.length(), textPaint, Math.max(1, i)).setMaxLines(i2).setEllipsize(TextUtils.TruncateAt.END).setIncludePad(false).setLineSpacing(0.0f, 0.92f).build();
    }

    private final class Tile extends View {
        int accent;
        Bitmap art;
        float artFocusX;
        String badge;
        private final TextPaint bp;
        final int heightDp;
        boolean hit;
        ShopPage.Item item;
        private int layoutW;
        private StaticLayout nameLayout;
        private final TextPaint np;
        Offer offer;
        int old;
        private final TextPaint pp;
        int price;
        String title;
        final int widthDp;

        Tile(Context context, int i, int i2) {
            super(context);
            this.artFocusX = 0.5f;
            this.layoutW = -1;
            TextPaint textPaint = new TextPaint(1);
            this.np = textPaint;
            TextPaint textPaint2 = new TextPaint(1);
            this.pp = textPaint2;
            TextPaint textPaint3 = new TextPaint(1);
            this.bp = textPaint3;
            this.widthDp = i;
            this.heightDp = i2;
            setClickable(true);
            textPaint.setTypeface(SettingsWidgets.COND);
            textPaint.setTextSize(ShopHome.this.sp(14.0f));
            textPaint.setColor(-923910);
            textPaint.setLetterSpacing(0.02f);
            textPaint2.setTypeface(SettingsWidgets.COND);
            textPaint2.setTextSize(ShopHome.this.sp(18.0f));
            textPaint2.setColor(-923910);
            textPaint2.setShadowLayer(ShopHome.this.px(2.0f), 0.0f, ShopHome.this.px(1.0f), -1073741824);
            textPaint3.setTypeface(SettingsWidgets.COND);
            textPaint3.setTextSize(ShopHome.this.sp(11.0f));
            textPaint3.setColor(ShopHome.INK);
            textPaint3.setLetterSpacing(0.1f);
            textPaint3.setTextAlign(Paint.Align.CENTER);
        }

        @Override // android.view.View
        public void setPressed(boolean z) {
            super.setPressed(z);
            animate().scaleX(z ? 0.965f : 1.0f).scaleY(z ? 0.965f : 1.0f).setDuration(z ? 70L : 160L).start();
        }

        /* JADX WARN: Removed duplicated region for block: B:11:0x02c4  */
        /* JADX WARN: Removed duplicated region for block: B:18:0x0368  */
        /* JADX WARN: Removed duplicated region for block: B:21:0x0484  */
        /* JADX WARN: Removed duplicated region for block: B:24:? A[RETURN, SYNTHETIC] */
        /* JADX WARN: Removed duplicated region for block: B:25:0x03ec  */
        /* JADX WARN: Removed duplicated region for block: B:29:0x02c7  */
        /* JADX WARN: Removed duplicated region for block: B:32:0x021e  */
        /* JADX WARN: Removed duplicated region for block: B:7:0x0206  */
        @Override // android.view.View
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        protected void onDraw(android.graphics.Canvas r32) {
            /*
                Method dump skipped, instructions count: 1192
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: ru.stalker.anomaly.ShopHome.Tile.onDraw(android.graphics.Canvas):void");
        }
    }

    private final class CatTile extends View {
        final int count;
        private final TextPaint cp;
        final Bitmap icon;
        final String name;
        private final TextPaint np;
        int tint;

        CatTile(Context context, String str, String str2, int i) {
            super(context);
            this.tint = -923910;
            TextPaint textPaint = new TextPaint(1);
            this.np = textPaint;
            TextPaint textPaint2 = new TextPaint(1);
            this.cp = textPaint2;
            this.icon = ShopHome.bmp(context, str);
            this.name = str2;
            this.count = i;
            setClickable(true);
            textPaint.setTypeface(SettingsWidgets.COND);
            textPaint.setTextSize(ShopHome.this.sp(14.0f));
            textPaint.setColor(-923910);
            textPaint.setTextAlign(Paint.Align.CENTER);
            textPaint2.setTypeface(SettingsWidgets.COND_REG);
            textPaint2.setTextSize(ShopHome.this.sp(11.0f));
            textPaint2.setColor(ShopHome.MUTED);
            textPaint2.setTextAlign(Paint.Align.CENTER);
        }

        @Override // android.view.View
        public void setPressed(boolean z) {
            super.setPressed(z);
            animate().scaleX(z ? 0.96f : 1.0f).scaleY(z ? 0.96f : 1.0f).setDuration(z ? 70L : 160L).start();
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            ShopHome.this.fresh();
            float width = getWidth();
            float height = getHeight();
            ShopHome.this.rf.set(0.0f, 0.0f, width, height);
            ShopHome.TAB.draw(ShopHome.this.ctx, canvas, ShopHome.this.rf, ShopHome.this.px(9.0f), ShopHome.this.paint);
            float f = 0.42f * height;
            Bitmap bitmap = this.icon;
            if (bitmap != null) {
                float f2 = width / 2.0f;
                float f3 = f / 2.0f;
                SocialArt.tinted(canvas, bitmap, new RectF(f2 - f3, ShopHome.this.px(10.0f), f2 + f3, ShopHome.this.px(10.0f) + f), this.tint, ShopHome.this.paint);
            }
            float f4 = width / 2.0f;
            canvas.drawText(Lang.t(this.name), f4, height - ShopHome.this.px(24.0f), this.np);
            int i = this.count;
            canvas.drawText(Lang.t(i + " " + ShopPage.plural(i, "товар", "товара", "товаров")), f4, height - ShopHome.this.px(10.0f), this.cp);
        }
    }

    private final class Header extends View {
        int accent;
        final Bitmap icon;
        final boolean more;
        private final TextPaint mp;
        private final TextPaint sp2;
        final String sub;
        final String title;
        private final TextPaint tp;

        Header(Context context, String str, String str2, String str3, boolean z) {
            super(context);
            this.accent = -923910;
            TextPaint textPaint = new TextPaint(1);
            this.tp = textPaint;
            TextPaint textPaint2 = new TextPaint(1);
            this.sp2 = textPaint2;
            TextPaint textPaint3 = new TextPaint(1);
            this.mp = textPaint3;
            this.icon = ShopHome.bmp(context, str);
            this.title = str2.toUpperCase(Locale.ROOT);
            this.sub = str3;
            this.more = z;
            setClickable(z);
            textPaint.setTypeface(SettingsWidgets.COND);
            textPaint.setTextSize(ShopHome.this.sp(17.0f));
            textPaint.setLetterSpacing(0.12f);
            textPaint.setColor(-923910);
            textPaint.setShadowLayer(ShopHome.this.px(3.0f), 0.0f, ShopHome.this.px(1.0f), -1073741824);
            textPaint2.setTypeface(SettingsWidgets.COND_REG);
            textPaint2.setTextSize(ShopHome.this.sp(12.0f));
            textPaint2.setColor(ShopHome.MUTED);
            textPaint3.setTypeface(SettingsWidgets.COND);
            textPaint3.setTextSize(ShopHome.this.sp(13.5f));
            textPaint3.setColor(ShopHome.AMBER_HI);
            textPaint3.setTextAlign(Paint.Align.RIGHT);
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float f;
            ShopHome.this.fresh();
            float width = getWidth();
            float height = getHeight();
            Bitmap bitmap = this.icon;
            if (bitmap != null) {
                float f2 = 0.78f * height;
                SocialArt.tinted(canvas, bitmap, new RectF(0.0f, (height - f2) / 2.0f, f2, (height + f2) / 2.0f), this.accent, ShopHome.this.paint);
                f = f2 + ShopHome.this.px(8.0f);
            } else {
                f = 0.0f;
            }
            float px = (height / 2.0f) + ShopHome.this.px(6.0f);
            canvas.drawText(Lang.t(this.title), f, px, this.tp);
            float measureText = f + this.tp.measureText(this.title) + ShopHome.this.px(12.0f);
            float measureText2 = this.more ? (width - this.mp.measureText("Все ›")) - ShopHome.this.px(14.0f) : width;
            if (this.sub != null && measureText < measureText2 - ShopHome.this.px(40.0f)) {
                canvas.drawText(Lang.t(TextUtils.ellipsize(this.sub, this.sp2, measureText2 - measureText, TextUtils.TruncateAt.END).toString()), measureText, px, this.sp2);
            }
            this.mp.setColor(this.accent);
            if (this.more) {
                canvas.drawText(Lang.t("Все ›"), width - ShopHome.this.px(2.0f), px, this.mp);
            }
            ShopHome.this.paint.setShader(new LinearGradient(0.0f, 0.0f, width, 0.0f, new int[]{SettingsWidgets.alpha(this.accent, 0.85f), SettingsWidgets.alpha(this.accent, 0.25f), SettingsWidgets.alpha(this.accent, 0.0f)}, (float[]) null, Shader.TileMode.CLAMP));
            canvas.drawRect(0.0f, height - ShopHome.this.px(1.5f), width, height, ShopHome.this.paint);
            ShopHome.this.paint.setShader(null);
        }

        @Override // android.view.View
        public void setPressed(boolean z) {
            super.setPressed(z);
            invalidate();
        }
    }

    private final class MercStrip extends View {
        final Bitmap art;
        private final TextPaint sp2;
        private final TextPaint tp;

        MercStrip(Context context) {
            super(context);
            this.art = ShopHome.bmp(ShopHome.this.ctx, "merc_banner");
            TextPaint textPaint = new TextPaint(1);
            this.tp = textPaint;
            TextPaint textPaint2 = new TextPaint(1);
            this.sp2 = textPaint2;
            setClickable(true);
            textPaint.setTypeface(SettingsWidgets.COND);
            textPaint.setTextSize(ShopHome.this.sp(24.0f));
            textPaint.setLetterSpacing(0.08f);
            textPaint.setColor(-923910);
            textPaint.setShadowLayer(ShopHome.this.px(4.0f), 0.0f, ShopHome.this.px(1.0f), -16777216);
            textPaint2.setTypeface(SettingsWidgets.COND_REG);
            textPaint2.setTextSize(ShopHome.this.sp(13.0f));
            textPaint2.setColor(-2568730);
            textPaint2.setShadowLayer(ShopHome.this.px(3.0f), 0.0f, ShopHome.this.px(1.0f), -16777216);
        }

        @Override // android.view.View
        public void setPressed(boolean z) {
            super.setPressed(z);
            animate().scaleX(z ? 0.985f : 1.0f).scaleY(z ? 0.985f : 1.0f).setDuration(z ? 70L : 160L).start();
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            ShopHome.this.fresh();
            float width = getWidth();
            float height = getHeight();
            float px = ShopHome.this.px(10.0f);
            RectF rectF = new RectF(0.0f, 0.0f, width, height);
            float inset = ShopHome.BANNER.inset(ShopHome.this.ctx, px, 2) * 0.6f;
            RectF rectF2 = new RectF(inset, inset, width - inset, height - inset);
            canvas.save();
            canvas.clipRect(rectF2);
            Bitmap bitmap = this.art;
            if (bitmap != null) {
                SocialArt.cover(canvas, bitmap, rectF2, 0.6f, 0.35f, ShopHome.this.paint);
            }
            ShopHome.this.paint.setShader(new LinearGradient(0.0f, 0.0f, width, 0.0f, new int[]{-535819244, -2146431980, 1051668}, new float[]{0.0f, 0.45f, 0.8f}, Shader.TileMode.CLAMP));
            canvas.drawRect(rectF2, ShopHome.this.paint);
            ShopHome.this.paint.setShader(null);
            canvas.restore();
            ShopHome.this.paint.setStyle(Paint.Style.STROKE);
            ShopHome.this.paint.setStrokeWidth(ShopHome.this.px(2.0f));
            ShopHome.this.paint.setColor(SettingsWidgets.alpha(ShopHome.C_MERC, 0.8f));
            canvas.drawRect(rectF2, ShopHome.this.paint);
            ShopHome.this.paint.setStyle(Paint.Style.FILL);
            this.tp.setColor(-7464);
            float f = height / 2.0f;
            canvas.drawText(Lang.t("НАЁМНИКИ"), ShopHome.this.px(22.0f), f - ShopHome.this.px(2.0f), this.tp);
            canvas.drawText(Lang.t("Отряд за жетоны: идут за вами и бьют ваших врагов ›"), ShopHome.this.px(22.0f), f + ShopHome.this.px(20.0f), this.sp2);
            ShopHome.BANNER.draw(ShopHome.this.ctx, canvas, rectF, px, ShopHome.this.paint);
        }
    }

    private final class KitLine extends View {
        private final TextPaint cp;
        final ShopPage.Item it;
        final int n;
        private final TextPaint np;
        final String section;

        KitLine(Context context, ShopPage.Item item, String str, int i) {
            super(context);
            TextPaint textPaint = new TextPaint(1);
            this.np = textPaint;
            TextPaint textPaint2 = new TextPaint(1);
            this.cp = textPaint2;
            this.it = item;
            this.section = str;
            this.n = i;
            textPaint.setTypeface(SettingsWidgets.COND);
            textPaint.setTextSize(ShopHome.this.sp(14.0f));
            textPaint.setColor(-923910);
            textPaint2.setTypeface(SettingsWidgets.COND);
            textPaint2.setTextSize(ShopHome.this.sp(15.0f));
            textPaint2.setColor(ShopHome.AMBER_HI);
            textPaint2.setTextAlign(Paint.Align.RIGHT);
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            ShopHome.this.fresh();
            float width = getWidth();
            float height = getHeight();
            ShopHome.this.rf.set(0.0f, 0.0f, width, height);
            ShopHome.this.paint.setColor(1073741824);
            canvas.drawRoundRect(ShopHome.this.rf, ShopHome.this.px(4.0f), ShopHome.this.px(4.0f), ShopHome.this.paint);
            float px = ShopHome.this.px(64.0f);
            if (this.it != null) {
                ShopHome.this.host.drawItem(canvas, this.it, new RectF(ShopHome.this.px(4.0f), ShopHome.this.px(3.0f), px, height - ShopHome.this.px(3.0f)));
            }
            ShopPage.Item item = this.it;
            String str = item != null ? item.name : this.section;
            String str2 = "×" + this.n;
            float f = height / 2.0f;
            canvas.drawText(Lang.t(TextUtils.ellipsize(str, this.np, ((width - px) - ShopHome.this.px(12.0f)) - (this.cp.measureText(str2) + ShopHome.this.px(10.0f)), TextUtils.TruncateAt.END).toString()), px + ShopHome.this.px(8.0f), f - ((this.np.descent() + this.np.ascent()) / 2.0f), this.np);
            canvas.drawText(Lang.t(str2), width - ShopHome.this.px(8.0f), f - ((this.cp.descent() + this.cp.ascent()) / 2.0f), this.cp);
        }
    }

    private final class Art extends View {
        final Bitmap art;
        final float fx;

        Art(Context context, Bitmap bitmap, float f) {
            super(context);
            this.art = bitmap;
            this.fx = f;
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            ShopHome.this.fresh();
            float width = getWidth();
            float height = getHeight();
            RectF rectF = new RectF(0.0f, 0.0f, width, height);
            ShopHome.this.paint.setColor(ShopHome.STEEL);
            canvas.drawRect(rectF, ShopHome.this.paint);
            Bitmap bitmap = this.art;
            if (bitmap != null) {
                SocialArt.cover(canvas, bitmap, rectF, this.fx, 0.45f, ShopHome.this.paint);
            }
            ShopHome.this.paint.setShader(new LinearGradient(0.0f, height * 0.45f, 0.0f, height, 0, -267449581, Shader.TileMode.CLAMP));
            canvas.drawRect(rectF, ShopHome.this.paint);
            ShopHome.this.paint.setShader(null);
        }
    }

    private final class BigKit extends View {
        final Bitmap art;
        private final TextPaint bp;
        private StaticLayout descLayout;
        private int descW;
        private final TextPaint dp2;
        private final TextPaint np;
        final Offer o;
        private final TextPaint pp;
        private final TextPaint tp;

        BigKit(Context context, Offer offer) {
            super(context);
            TextPaint textPaint = new TextPaint(1);
            this.tp = textPaint;
            TextPaint textPaint2 = new TextPaint(1);
            this.dp2 = textPaint2;
            TextPaint textPaint3 = new TextPaint(1);
            this.pp = textPaint3;
            TextPaint textPaint4 = new TextPaint(1);
            this.np = textPaint4;
            TextPaint textPaint5 = new TextPaint(1);
            this.bp = textPaint5;
            this.descW = -1;
            this.o = offer;
            this.art = ShopHome.bmp(context, offer.art);
            setClickable(true);
            textPaint.setTypeface(SettingsWidgets.COND);
            textPaint.setTextSize(ShopHome.this.sp(22.0f));
            textPaint.setLetterSpacing(0.04f);
            textPaint.setColor(-923910);
            textPaint.setShadowLayer(ShopHome.this.px(3.0f), 0.0f, ShopHome.this.px(1.0f), -16777216);
            textPaint2.setTypeface(SettingsWidgets.COND_REG);
            textPaint2.setTextSize(ShopHome.this.sp(12.5f));
            textPaint2.setColor(-4016433);
            textPaint3.setTypeface(SettingsWidgets.COND);
            textPaint3.setTextSize(ShopHome.this.sp(22.0f));
            textPaint3.setColor(ShopHome.AMBER_HI);
            textPaint4.setTypeface(SettingsWidgets.COND);
            textPaint4.setTextSize(ShopHome.this.sp(11.0f));
            textPaint4.setColor(-923910);
            textPaint4.setTextAlign(Paint.Align.RIGHT);
            textPaint5.setTypeface(SettingsWidgets.COND);
            textPaint5.setTextSize(ShopHome.this.sp(15.0f));
            textPaint5.setColor(-2844);
            textPaint5.setTextAlign(Paint.Align.CENTER);
        }

        @Override // android.view.View
        public void setPressed(boolean z) {
            super.setPressed(z);
            animate().scaleX(z ? 0.985f : 1.0f).scaleY(z ? 0.985f : 1.0f).setDuration(z ? 70L : 160L).start();
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            RectF rectF;
            int px;
            float f;
            float f2;
            float f3;
            TextPaint textPaint;
            ShopHome.this.fresh();
            float width = getWidth();
            float height = getHeight();
            float px2 = ShopHome.this.px(10.0f);
            float inset = ShopHome.BANNER.inset(ShopHome.this.ctx, px2, 2) * 0.6f;
            RectF rectF2 = new RectF(inset, inset, width - inset, height - inset);
            ShopHome.this.paint.setColor(-267449581);
            canvas.drawRect(rectF2, ShopHome.this.paint);
            float f4 = width * 0.42f;
            canvas.save();
            canvas.clipRect(rectF2);
            Bitmap bitmap = this.art;
            if (bitmap != null) {
                SocialArt.cover(canvas, bitmap, new RectF(rectF2.left, rectF2.top, rectF2.left + f4 + ShopHome.this.px(60.0f), rectF2.bottom), 0.28f, 0.45f, ShopHome.this.paint);
            }
            ShopHome.this.paint.setShader(new LinearGradient((rectF2.left + f4) - ShopHome.this.px(30.0f), 0.0f, rectF2.left + f4 + ShopHome.this.px(60.0f), 0.0f, 985875, -15791341, Shader.TileMode.CLAMP));
            canvas.drawRect((rectF2.left + f4) - ShopHome.this.px(30.0f), rectF2.top, rectF2.left + f4 + ShopHome.this.px(61.0f), rectF2.bottom, ShopHome.this.paint);
            ShopHome.this.paint.setShader(null);
            canvas.restore();
            float px3 = rectF2.left + f4 + ShopHome.this.px(18.0f);
            float px4 = rectF2.right - ShopHome.this.px(14.0f);
            canvas.drawText(Lang.t(this.o.name.toUpperCase(Locale.ROOT)), px3, rectF2.top + ShopHome.this.px(30.0f), this.tp);
            int i = (int) (px4 - px3);
            if (this.descLayout == null || this.descW != i) {
                this.descW = i;
                this.descLayout = ShopHome.textLayout(this.o.desc, this.dp2, i, 2);
            }
            canvas.save();
            canvas.translate(px3, rectF2.top + ShopHome.this.px(38.0f));
            this.descLayout.draw(canvas);
            canvas.restore();
            TextPaint textPaint2 = new TextPaint(this.bp);
            textPaint2.setColor(ShopHome.INK);
            textPaint2.setTextSize(ShopHome.this.sp(16.0f));
            textPaint2.setLetterSpacing(0.08f);
            String str = "КУПИТЬ";
            RectF rectF3 = new RectF(px4 - (textPaint2.measureText("КУПИТЬ") + ShopHome.this.px(44.0f)), (rectF2.bottom - ShopHome.this.px(10.0f)) - ShopHome.this.px(40.0f), px4, rectF2.bottom - ShopHome.this.px(10.0f));
            float px5 = rectF2.top + ShopHome.this.px(76.0f);
            float min = Math.min(ShopHome.this.px(36.0f), (rectF3.top - ShopHome.this.px(6.0f)) - px5);
            float f5 = 1.25f * min;
            int size = this.o.itemS.size();
            int i2 = 0;
            int i3 = 0;
            float f6 = px3;
            while (true) {
                if (i3 >= size) {
                    rectF = rectF3;
                    break;
                }
                float f7 = f5;
                if (i3 == size - 1) {
                    rectF = rectF3;
                    px = 0;
                } else {
                    rectF = rectF3;
                    px = ShopHome.this.px(6.0f) + ShopHome.this.px(30.0f);
                }
                if (f7 + px + f6 > px4) {
                    break;
                }
                ShopPage.Item item = ShopHome.this.host.item(this.o.itemS.get(i3));
                float f8 = px2;
                String str2 = str;
                RectF rectF4 = new RectF(f6, px5, f6 + f7, px5 + min);
                ShopHome.this.paint.setColor(1342177280);
                float f9 = f6;
                canvas.drawRoundRect(rectF4, ShopHome.this.px(4.0f), ShopHome.this.px(4.0f), ShopHome.this.paint);
                if (item != null) {
                    f = px5;
                    f2 = width;
                    f3 = height;
                    textPaint = textPaint2;
                    ShopHome.this.host.drawItem(canvas, item, new RectF(rectF4.left + ShopHome.this.px(3.0f), rectF4.top + ShopHome.this.px(3.0f), rectF4.right - ShopHome.this.px(3.0f), rectF4.bottom - ShopHome.this.px(3.0f)));
                } else {
                    f = px5;
                    f2 = width;
                    f3 = height;
                    textPaint = textPaint2;
                }
                if (this.o.itemN.get(i3).intValue() > 1) {
                    canvas.drawText(Lang.t("×" + String.valueOf(this.o.itemN.get(i3))), rectF4.right - ShopHome.this.px(3.0f), rectF4.bottom - ShopHome.this.px(3.0f), this.np);
                }
                f6 = f9 + f7 + ShopHome.this.px(6.0f);
                i2++;
                i3++;
                f5 = f7;
                rectF3 = rectF;
                px2 = f8;
                str = str2;
                px5 = f;
                width = f2;
                height = f3;
                textPaint2 = textPaint;
            }
            float f10 = f6;
            float f11 = px5;
            float f12 = width;
            float f13 = height;
            float f14 = px2;
            TextPaint textPaint3 = textPaint2;
            String str3 = str;
            if (i2 < size) {
                TextPaint textPaint4 = new TextPaint(this.np);
                textPaint4.setTextAlign(Paint.Align.LEFT);
                textPaint4.setTextSize(ShopHome.this.sp(14.0f));
                textPaint4.setColor(ShopHome.AMBER_HI);
                canvas.drawText(Lang.t("+" + (size - i2)), f10 + ShopHome.this.px(2.0f), (f11 + (min / 2.0f)) - ((textPaint4.descent() + textPaint4.ascent()) / 2.0f), textPaint4);
            }
            float px6 = rectF2.bottom - ShopHome.this.px(18.0f);
            if (this.o.discount() > 0) {
                String str4 = "−" + this.o.discount() + "%";
                float measureText = px3 + this.bp.measureText(str4) + ShopHome.this.px(18.0f);
                RectF rectF5 = new RectF(px3, (px6 - ShopHome.this.px(26.0f)) + ShopHome.this.px(5.0f), measureText, ShopHome.this.px(5.0f) + px6);
                ShopHome.BADGE.draw(ShopHome.this.ctx, canvas, rectF5, ShopHome.this.px(6.0f), ShopHome.this.paint);
                canvas.drawText(Lang.t(str4), rectF5.centerX(), rectF5.centerY() - ((this.bp.descent() + this.bp.ascent()) / 2.0f), this.bp);
                ShopHome.this.drawPrice(canvas, this.pp, measureText + r1.px(12.0f), px6, this.o.price, this.o.old, false);
            } else {
                ShopHome.this.drawPrice(canvas, this.pp, px3, px6, this.o.price, 0, false);
            }
            ShopHome.BUY.draw(ShopHome.this.ctx, canvas, rectF, ShopHome.this.px(10.0f), ShopHome.this.paint);
            canvas.drawText(Lang.t(str3), rectF.centerX(), rectF.centerY() - ((textPaint3.descent() + textPaint3.ascent()) / 2.0f), textPaint3);
            ShopHome.BANNER.draw(ShopHome.this.ctx, canvas, new RectF(0.0f, 0.0f, f12, f13), f14, ShopHome.this.paint);
        }
    }

    private static final class Flow extends ViewGroup {
        final int cellH;
        final int cellW;
        final int gap;

        Flow(Context context, int i, int i2) {
            super(context);
            this.cellW = i;
            this.cellH = i2;
            this.gap = Math.round(ShopHome.dp(context, 10.0f));
        }

        private int cols(int i) {
            int i2 = this.gap;
            return Math.max(1, (i + i2) / (this.cellW + i2));
        }

        @Override // android.view.View
        protected void onMeasure(int i, int i2) {
            int size = View.MeasureSpec.getSize(i);
            int cols = cols(size);
            int i3 = (size - (this.gap * (cols - 1))) / cols;
            int childCount = getChildCount();
            for (int i4 = 0; i4 < childCount; i4++) {
                getChildAt(i4).measure(View.MeasureSpec.makeMeasureSpec(i3, 1073741824), View.MeasureSpec.makeMeasureSpec(this.cellH, 1073741824));
            }
            int i5 = ((childCount + cols) - 1) / cols;
            setMeasuredDimension(size, i5 != 0 ? (this.cellH * i5) + ((i5 - 1) * this.gap) : 0);
        }

        @Override // android.view.ViewGroup, android.view.View
        protected void onLayout(boolean z, int i, int i2, int i3, int i4) {
            int i5 = i3 - i;
            int cols = cols(i5);
            int i6 = (i5 - (this.gap * (cols - 1))) / cols;
            for (int i7 = 0; i7 < getChildCount(); i7++) {
                int i8 = this.gap;
                int i9 = (i7 % cols) * (i6 + i8);
                int i10 = (i7 / cols) * (this.cellH + i8);
                getChildAt(i7).layout(i9, i10, i9 + i6, this.cellH + i10);
            }
        }
    }

    private final class Slide {
        final Bitmap art;
        StaticLayout desc;
        int descW = -1;
        final Offer offer;

        Slide(Offer offer) {
            this.offer = offer;
            this.art = ShopHome.bmp(ShopHome.this.ctx, offer == null ? "merc_banner" : offer.art);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    final class Carousel extends View {
        private final TextPaint bp;
        private float downPos;
        private float downX;
        private float downY;
        private final TextPaint dp2;
        private boolean dragging;
        private final TextPaint kp;
        float pos;
        private final TextPaint pp;
        private ValueAnimator settle;
        final List<Slide> slides;
        private final int slop;
        private final Runnable tick;
        private final TextPaint tp;
        private final TextPaint yp;

        Carousel(Context context, List<Slide> list) {
            super(context);
            TextPaint textPaint = new TextPaint(1);
            this.kp = textPaint;
            TextPaint textPaint2 = new TextPaint(1);
            this.tp = textPaint2;
            TextPaint textPaint3 = new TextPaint(1);
            this.dp2 = textPaint3;
            TextPaint textPaint4 = new TextPaint(1);
            this.pp = textPaint4;
            TextPaint textPaint5 = new TextPaint(1);
            this.bp = textPaint5;
            TextPaint textPaint6 = new TextPaint(1);
            this.yp = textPaint6;
            this.tick = new Runnable() { // from class: ru.stalker.anomaly.ShopHome.Carousel.1
                @Override // java.lang.Runnable
                public void run() {
                    if (Carousel.this.isAttachedToWindow()) {
                        if (!Carousel.this.dragging && Carousel.this.isShown()) {
                            Carousel carousel = Carousel.this;
                            carousel.go(Math.round(carousel.pos) + 1);
                        }
                        ShopHome.this.ui.postDelayed(this, 6000L);
                    }
                }
            };
            this.slides = list;
            this.slop = ViewConfiguration.get(context).getScaledTouchSlop();
            textPaint.setTypeface(SettingsWidgets.COND);
            textPaint.setTextSize(ShopHome.this.sp(12.0f));
            textPaint.setLetterSpacing(0.2f);
            textPaint.setColor(ShopHome.AMBER);
            textPaint2.setTypeface(SettingsWidgets.COND);
            textPaint2.setTextSize(ShopHome.this.sp(28.0f));
            textPaint2.setLetterSpacing(0.03f);
            textPaint2.setColor(-923910);
            textPaint2.setShadowLayer(ShopHome.this.px(5.0f), 0.0f, ShopHome.this.px(1.0f), -16777216);
            textPaint3.setTypeface(SettingsWidgets.COND_REG);
            textPaint3.setTextSize(ShopHome.this.sp(13.0f));
            textPaint3.setColor(-2700060);
            textPaint3.setShadowLayer(ShopHome.this.px(3.0f), 0.0f, ShopHome.this.px(1.0f), -16777216);
            textPaint4.setTypeface(SettingsWidgets.COND);
            textPaint4.setTextSize(ShopHome.this.sp(26.0f));
            textPaint4.setColor(ShopHome.AMBER_HI);
            textPaint4.setShadowLayer(ShopHome.this.px(4.0f), 0.0f, ShopHome.this.px(1.0f), -16777216);
            textPaint5.setTypeface(SettingsWidgets.COND);
            textPaint5.setTextSize(ShopHome.this.sp(18.0f));
            textPaint5.setColor(-2844);
            textPaint5.setTextAlign(Paint.Align.CENTER);
            textPaint6.setTypeface(SettingsWidgets.COND);
            textPaint6.setTextSize(ShopHome.this.sp(17.0f));
            textPaint6.setLetterSpacing(0.08f);
            textPaint6.setColor(ShopHome.INK);
            textPaint6.setTextAlign(Paint.Align.CENTER);
            setClickable(true);
        }

        void start() {
            ShopHome.this.ui.removeCallbacks(this.tick);
            if (this.slides.size() > 1) {
                ShopHome.this.ui.postDelayed(this.tick, 6000L);
            }
        }

        void stop() {
            ShopHome.this.ui.removeCallbacks(this.tick);
        }

        @Override // android.view.View
        protected void onAttachedToWindow() {
            super.onAttachedToWindow();
            start();
        }

        @Override // android.view.View
        protected void onDetachedFromWindow() {
            super.onDetachedFromWindow();
            stop();
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void go(int i) {
            ValueAnimator valueAnimator = this.settle;
            if (valueAnimator != null) {
                valueAnimator.cancel();
            }
            ValueAnimator ofFloat = ValueAnimator.ofFloat(this.pos, i);
            this.settle = ofFloat;
            ofFloat.setDuration(420L);
            this.settle.setInterpolator(new DecelerateInterpolator(2.0f));
            this.settle.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: ru.stalker.anomaly.ShopHome$Carousel$$ExternalSyntheticLambda0
                @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                public final void onAnimationUpdate(ValueAnimator valueAnimator2) {
                    ShopHome.Carousel.this.m928lambda$go$0$rustalkeranomalyShopHome$Carousel(valueAnimator2);
                }
            });
            this.settle.start();
        }

        /* renamed from: lambda$go$0$ru-stalker-anomaly-ShopHome$Carousel, reason: not valid java name */
        /* synthetic */ void m928lambda$go$0$rustalkeranomalyShopHome$Carousel(ValueAnimator valueAnimator) {
            this.pos = ((Float) valueAnimator.getAnimatedValue()).floatValue();
            invalidate();
        }

        private int index(int i) {
            return Math.floorMod(i, this.slides.size());
        }

        @Override // android.view.View
        public boolean onTouchEvent(MotionEvent motionEvent) {
            float max = Math.max(1, getWidth());
            int actionMasked = motionEvent.getActionMasked();
            if (actionMasked == 0) {
                ValueAnimator valueAnimator = this.settle;
                if (valueAnimator != null) {
                    valueAnimator.cancel();
                }
                this.downX = motionEvent.getX();
                this.downY = motionEvent.getY();
                this.downPos = this.pos;
                this.dragging = false;
                return true;
            }
            if (actionMasked == 1) {
                getParent().requestDisallowInterceptTouchEvent(false);
                if (this.dragging) {
                    float f = this.pos - this.downPos;
                    go(Math.abs(f) > 0.15f ? f > 0.0f ? ((int) Math.floor(this.downPos)) + 1 : ((int) Math.ceil(this.downPos)) - 1 : Math.round(this.pos));
                    this.dragging = false;
                    start();
                    return true;
                }
                if (Math.abs(motionEvent.getY() - this.downY) > this.slop) {
                    return true;
                }
                Slide slide = this.slides.get(index(Math.round(this.pos)));
                if (slide.offer != null) {
                    ShopHome.this.host.openOffer(slide.offer);
                } else {
                    ShopHome.this.host.openMercs();
                }
                return true;
            }
            if (actionMasked != 2) {
                if (actionMasked == 3) {
                    getParent().requestDisallowInterceptTouchEvent(false);
                    this.dragging = false;
                    go(Math.round(this.pos));
                    return true;
                }
                return super.onTouchEvent(motionEvent);
            }
            float x = motionEvent.getX() - this.downX;
            float y = motionEvent.getY() - this.downY;
            if (!this.dragging && Math.abs(x) > this.slop && Math.abs(x) > Math.abs(y)) {
                this.dragging = true;
                getParent().requestDisallowInterceptTouchEvent(true);
            }
            if (this.dragging) {
                this.pos = this.downPos - (x / max);
                invalidate();
            }
            return true;
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            ShopHome.this.fresh();
            float width = getWidth();
            float height = getHeight();
            int floor = (int) Math.floor(this.pos);
            for (int i = floor; i <= floor + 1; i++) {
                float f = (i - this.pos) * width;
                if (f > (-width) && f < width) {
                    canvas.save();
                    canvas.translate(f, 0.0f);
                    drawSlide(canvas, this.slides.get(index(i)), width, height);
                    canvas.restore();
                }
            }
            int size = this.slides.size();
            if (size > 1) {
                float px = ShopHome.this.px(3.2f);
                float px2 = ShopHome.this.px(12.0f);
                float f2 = (width / 2.0f) - (((size - 1) * px2) / 2.0f);
                float px3 = height - ShopHome.this.px(13.0f);
                float floorMod = Math.floorMod(Math.round(this.pos), size);
                for (int i2 = 0; i2 < size; i2++) {
                    float f3 = i2;
                    ShopHome.this.paint.setColor(f3 == floorMod ? ShopHome.AMBER_HI : -2131630342);
                    canvas.drawCircle((f3 * px2) + f2, px3, f3 == floorMod ? 1.25f * px : px, ShopHome.this.paint);
                }
            }
        }

        private void drawSlide(Canvas canvas, Slide slide, float f, float f2) {
            RectF rectF;
            Canvas canvas2 = canvas;
            float px = ShopHome.this.px(11.0f);
            float inset = ShopHome.BANNER.inset(ShopHome.this.ctx, px, 2) * 0.6f;
            RectF rectF2 = new RectF(inset, inset, f - inset, f2 - inset);
            ShopHome.this.paint.setColor(-15791341);
            canvas2.drawRect(rectF2, ShopHome.this.paint);
            canvas2.save();
            canvas2.clipRect(rectF2);
            if (slide.art != null) {
                SocialArt.cover(canvas, slide.art, rectF2, slide.offer == null ? 0.55f : 0.3f, 0.42f, ShopHome.this.paint);
                canvas2 = canvas;
                rectF = rectF2;
            } else {
                rectF = rectF2;
            }
            ShopHome.this.paint.setShader(new LinearGradient(rectF.left + (f * 0.3f), 0.0f, rectF.right, 0.0f, new int[]{591372, -1341585908, -402061812}, new float[]{0.0f, 0.45f, 1.0f}, Shader.TileMode.CLAMP));
            canvas2.drawRect(rectF, ShopHome.this.paint);
            ShopHome.this.paint.setShader(null);
            canvas2.restore();
            float f3 = f * 0.44f;
            float px2 = rectF.right - ShopHome.this.px(18.0f);
            Offer offer = slide.offer;
            canvas2.drawText(Lang.t(offer == null ? "ОТРЯД ЗА ЖЕТОНЫ" : offer.label()), f3, rectF.top + ShopHome.this.px(30.0f), this.kp);
            float f4 = px2 - f3;
            canvas2.drawText(Lang.t(TextUtils.ellipsize((offer == null ? "Наёмники" : offer.name).toUpperCase(Locale.ROOT), this.tp, f4, TextUtils.TruncateAt.END).toString()), f3, rectF.top + ShopHome.this.px(60.0f), this.tp);
            String str = offer == null ? "Бойцы идут за вами по Зоне, прикрывают и бьют ваших врагов. До шести в отряде." : offer.desc;
            int i = (int) f4;
            if (slide.desc == null || slide.descW != i) {
                slide.descW = i;
                slide.desc = ShopHome.textLayout(str, this.dp2, i, 2);
            }
            canvas2.save();
            canvas2.translate(f3, rectF.top + ShopHome.this.px(70.0f));
            slide.desc.draw(canvas2);
            canvas2.restore();
            float px3 = rectF.bottom - ShopHome.this.px(24.0f);
            String str2 = offer == null ? "ОТКРЫТЬ" : "КУПИТЬ";
            RectF rectF3 = new RectF(px2 - (this.yp.measureText(str2) + ShopHome.this.px(46.0f)), (px3 - ShopHome.this.px(42.0f)) + ShopHome.this.px(8.0f), px2, ShopHome.this.px(8.0f) + px3);
            ShopHome.BUY.draw(ShopHome.this.ctx, canvas2, rectF3, ShopHome.this.px(10.0f), ShopHome.this.paint);
            canvas2.drawText(Lang.t(str2), rectF3.centerX(), rectF3.centerY() - ((this.yp.descent() + this.yp.ascent()) / 2.0f), this.yp);
            if (offer != null) {
                if ((offer.discount() > 0 ? this.bp.measureText("−99%") + ShopHome.this.px(32.0f) : 0.0f) + (this.pp.getTextSize() * 0.84f) + ShopHome.this.px(5.0f) + this.pp.measureText(ShopPage.fmt(offer.price)) + (offer.old > offer.price ? (this.pp.getTextSize() * 0.72f * 2.2f) + ShopHome.this.px(8.0f) : 0.0f) + f3 > rectF3.left - ShopHome.this.px(10.0f)) {
                    px3 = rectF3.top - ShopHome.this.px(12.0f);
                }
                if (offer.discount() > 0) {
                    String str3 = "−" + offer.discount() + "%";
                    float measureText = this.bp.measureText(str3) + ShopHome.this.px(20.0f);
                    RectF rectF4 = new RectF(f3, (px3 - ShopHome.this.px(30.0f)) + ShopHome.this.px(6.0f), f3 + measureText, ShopHome.this.px(6.0f) + px3);
                    ShopHome.BADGE.draw(ShopHome.this.ctx, canvas2, rectF4, ShopHome.this.px(7.0f), ShopHome.this.paint);
                    canvas2.drawText(Lang.t(str3), rectF4.centerX(), rectF4.centerY() - ((this.bp.descent() + this.bp.ascent()) / 2.0f), this.bp);
                    f3 += measureText + ShopHome.this.px(12.0f);
                }
                ShopHome.this.drawPrice(canvas, this.pp, f3, px3, offer.price, offer.old, false);
            }
            ShopHome.BANNER.draw(ShopHome.this.ctx, canvas, new RectF(0.0f, 0.0f, f, f2), px, ShopHome.this.paint);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    final class PromoBanner extends View {
        private final ValueAnimator anim;
        private final TextPaint big;
        private final long ends;
        private final TextPaint mid;
        private final String pct;
        private float phase;
        private final TextPaint small;
        private final String sub;
        private final TextPaint tim;
        private final String title;

        PromoBanner(Context context, JSONObject jSONObject, int i) {
            super(context);
            TextPaint textPaint = new TextPaint(1);
            this.tim = textPaint;
            TextPaint textPaint2 = new TextPaint(1);
            this.big = textPaint2;
            TextPaint textPaint3 = new TextPaint(1);
            this.mid = textPaint3;
            TextPaint textPaint4 = new TextPaint(1);
            this.small = textPaint4;
            ValueAnimator ofFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
            this.anim = ofFloat;
            int optInt = jSONObject.optInt("percent");
            StringBuilder sb = "bonus".equals(jSONObject.optString("kind")) ? new StringBuilder("+") : new StringBuilder("−");
            sb.append(optInt);
            sb.append("%");
            this.pct = sb.toString();
            String str = "";
            String optString = jSONObject.optString("title", "");
            this.title = optString.isEmpty() ? "bonus".equals(jSONObject.optString("kind")) ? "Бонус к пополнению" : "Скидки в магазине" : optString;
            String optString2 = jSONObject.optString("subtitle", "");
            if (i > 1) {
                if (!optString2.isEmpty()) {
                    str = optString2 + "  ·  ";
                }
                optString2 = str + "ещё акций: " + (i - 1);
            }
            this.sub = optString2;
            this.ends = jSONObject.optLong("ends");
            textPaint.setTypeface(SettingsWidgets.COND);
            textPaint.setTextSize(ShopHome.this.px(21.0f));
            textPaint.setColor(ShopHome.AMBER);
            textPaint.setTextAlign(Paint.Align.RIGHT);
            textPaint2.setTypeface(SettingsWidgets.COND);
            textPaint2.setTextSize(ShopHome.this.px(30.0f));
            textPaint2.setColor(-1);
            textPaint3.setTypeface(SettingsWidgets.COND);
            textPaint3.setTextSize(ShopHome.this.px(17.0f));
            textPaint3.setColor(-923910);
            textPaint4.setTypeface(SettingsWidgets.COND_REG);
            textPaint4.setTextSize(ShopHome.this.px(12.0f));
            textPaint4.setColor(ShopHome.MUTED);
            ofFloat.setDuration(2600L);
            ofFloat.setRepeatCount(-1);
            ofFloat.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: ru.stalker.anomaly.ShopHome$PromoBanner$$ExternalSyntheticLambda0
                @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                    ShopHome.PromoBanner.this.m929lambda$new$0$rustalkeranomalyShopHome$PromoBanner(valueAnimator);
                }
            });
        }

        /* renamed from: lambda$new$0$ru-stalker-anomaly-ShopHome$PromoBanner, reason: not valid java name */
        /* synthetic */ void m929lambda$new$0$rustalkeranomalyShopHome$PromoBanner(ValueAnimator valueAnimator) {
            this.phase = ((Float) valueAnimator.getAnimatedValue()).floatValue();
            invalidate();
        }

        @Override // android.view.View
        protected void onAttachedToWindow() {
            super.onAttachedToWindow();
            this.anim.start();
        }

        @Override // android.view.View
        protected void onDetachedFromWindow() {
            this.anim.cancel();
            super.onDetachedFromWindow();
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float width = getWidth();
            float height = getHeight();
            float px = ShopHome.this.px(10.0f);
            RectF rectF = new RectF(ShopHome.this.px(1.0f), ShopHome.this.px(1.0f), width - ShopHome.this.px(1.0f), height - ShopHome.this.px(1.0f));
            ShopHome.this.paint.setShader(new LinearGradient(0.0f, 0.0f, width, 0.0f, new int[]{-232779000, -435155960, -653522167}, (float[]) null, Shader.TileMode.CLAMP));
            canvas.drawRoundRect(rectF, px, px, ShopHome.this.paint);
            float f = ((-width) * 0.3f) + (1.6f * width * this.phase);
            ShopHome.this.paint.setShader(new LinearGradient(f - ShopHome.this.px(60.0f), 0.0f, f + ShopHome.this.px(60.0f), 0.0f, new int[]{16777215, 587202559, 16777215}, (float[]) null, Shader.TileMode.CLAMP));
            canvas.drawRoundRect(rectF, px, px, ShopHome.this.paint);
            ShopHome.this.paint.setShader(null);
            ShopHome.this.paint.setStyle(Paint.Style.STROKE);
            ShopHome.this.paint.setStrokeWidth(ShopHome.this.px(1.5f));
            ShopHome.this.paint.setColor(ShopHome.AMBER);
            canvas.drawRoundRect(rectF, px, px, ShopHome.this.paint);
            ShopHome.this.paint.setStyle(Paint.Style.FILL);
            RectF rectF2 = new RectF(ShopHome.this.px(8.0f), ShopHome.this.px(8.0f), ShopHome.this.px(8.0f) + this.big.measureText(this.pct) + ShopHome.this.px(24.0f), height - ShopHome.this.px(8.0f));
            ShopHome.this.paint.setColor(ShopHome.C_MERC);
            canvas.drawRoundRect(rectF2, ShopHome.this.px(8.0f), ShopHome.this.px(8.0f), ShopHome.this.paint);
            canvas.drawText(this.pct, rectF2.left + ShopHome.this.px(12.0f), rectF2.centerY() - ((this.big.descent() + this.big.ascent()) / 2.0f), this.big);
            float px2 = rectF2.right + ShopHome.this.px(14.0f);
            float f2 = width - px2;
            float f3 = 0.45f * height;
            canvas.drawText(TextUtils.ellipsize(this.title, this.mid, f2 - ShopHome.this.px(110.0f), TextUtils.TruncateAt.END).toString(), px2, f3, this.mid);
            if (!this.sub.isEmpty()) {
                canvas.drawText(TextUtils.ellipsize(this.sub, this.small, f2 - ShopHome.this.px(110.0f), TextUtils.TruncateAt.END).toString(), px2, f3 + ShopHome.this.px(18.0f), this.small);
            }
            long currentTimeMillis = this.ends - System.currentTimeMillis();
            if (currentTimeMillis > 0) {
                long j = currentTimeMillis / 1000;
                long j2 = j / 3600;
                this.small.setTextAlign(Paint.Align.RIGHT);
                if (j2 >= 48) {
                    canvas.drawText("ещё " + (j2 / 24) + " " + ShopPage.plural((int) r7, "день", "дня", "дней"), width - ShopHome.this.px(14.0f), (height * 0.5f) - ((this.small.descent() + this.small.ascent()) / 2.0f), this.small);
                } else {
                    float f4 = height * 0.5f;
                    canvas.drawText(Lang.english() ? "ENDS IN" : "ДО КОНЦА", width - ShopHome.this.px(14.0f), f4 - ShopHome.this.px(7.0f), this.small);
                    canvas.drawText(String.format(Locale.ROOT, "%d:%02d:%02d", Long.valueOf(j2), Long.valueOf((j / 60) % 60), Long.valueOf(j % 60)), width - ShopHome.this.px(14.0f), f4 + ShopHome.this.px(17.0f), this.tim);
                }
                this.small.setTextAlign(Paint.Align.LEFT);
            }
        }
    }
}
