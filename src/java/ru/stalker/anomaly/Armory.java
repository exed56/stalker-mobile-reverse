package ru.stalker.anomaly;

import android.app.ActivityManager;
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
import android.graphics.drawable.GradientDrawable;
import android.os.Handler;
import android.os.Looper;
import android.text.Layout;
import android.text.SpannableStringBuilder;
import android.text.StaticLayout;
import android.text.TextPaint;
import android.text.TextUtils;
import android.text.style.StrikethroughSpan;
import android.util.Log;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.HorizontalScrollView;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import java.io.File;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Objects;
import java.util.function.Consumer;
import java.util.function.Supplier;
import org.json.JSONArray;
import org.json.JSONObject;
import ru.stalker.anomaly.Armory;
import ru.stalker.anomaly.MercPanel;
import ru.stalker.anomaly.ModelView;
import ru.stalker.anomaly.ShopHome;
import ru.stalker.anomaly.ShopPage;
import ru.stalker.anomaly.SocialViews;

/* loaded from: classes.dex */
final class Armory extends FrameLayout {
    private int actorH;
    private int actorTop;
    private final TextView balanceView;
    private int boxL;
    private int boxW_;
    private int cat;
    private final LinearLayout chipRow;
    private final HorizontalScrollView chipScroll;
    private ShopPage.Item cmp;
    private final Context ctx;
    private ShopPage.Item cur;
    private int h;
    private final LinearLayout homeAction;
    private final LinearLayout homeCats;
    private boolean homeMode;
    private final LinearLayout homeTitle;
    private ShopPage.Item homeTop;
    private final Host host;
    private final IconStage iconStage;
    private int itemH;
    private int itemTop;
    private final LinearLayout kitBar;
    private final List<ShopPage.Item> kitItems;
    private int[] kitQty;
    private final LinearLayout left;
    private final LinearLayout list;
    private TextView listHead;
    private final ScrollView listScroll;
    private int mercWeapon;
    private ModelView model;
    private final FrameLayout modelBox;
    private boolean modelItem;
    private boolean modelShown;
    private final Runnable modelTimeout;
    private String modelVisual;
    private int pH;
    private int pLw;
    private int pM;
    private int pRw;
    private int pSl;
    private int pSr;
    private int pTop;
    private final Paint paint;
    private int qty;
    private LinearLayout right;
    private View selTab;
    private int sort;
    private final TextView spinHint;
    private final StageBg stage;
    private int sub;
    private final LinearLayout tabRow;
    private final HorizontalScrollView tabScroll;
    private final LinearLayout top;
    private float u;
    private final Handler ui;
    private int w;
    private static final int[] MORE = {8, 5, 6, 4, 9, 10};
    static final int CAT_HOME = 102;
    static final int CAT_BAGS = 100;
    private static final int CAT_MORE = 101;
    static final int CAT_MERCS = 105;
    static final int CAT_SERVICES = 104;
    static final int CAT_KITS = 103;
    private static final int[] ORDER = {CAT_HOME, 0, 2, CAT_BAGS, 7, 1, 3, CAT_MORE, CAT_MERCS, CAT_SERVICES, CAT_KITS};

    interface Host {
        int bagKg();

        List<ShopPage.Item> bags();

        long balance();

        int bundleOff();

        void buy(ShopPage.Item item, int i, TextView textView);

        void buyBundle(List<ShopPage.Item> list, int[] iArr, int i, TextView textView);

        String[] cats();

        void close();

        void daily(boolean z, Consumer<JSONObject> consumer);

        default String download(String str) {
            return null;
        }

        File gameDir();

        void history();

        default String hit() {
            return null;
        }

        boolean inGame();

        ShopPage.Item item(String str);

        List<ShopPage.Item> items();

        String kind(ShopPage.Item item);

        List<ShopHome.Offer> kits();

        MercPanel merc();

        ShopPage.Item offerItem(ShopHome.Offer offer);

        void openOld(String str);

        int[][] packs();

        String payNote();

        void payPack(int i);

        List<ShopHome.Offer> peace();

        int pop(String str);

        List<String> popular();

        JSONObject promo();

        List<ShopPage.Row> rows(ShopPage.Item item);

        int rubFor(long j);

        List<ShopHome.Offer> services();

        String[] subs(int i);

        List<String> together(String str);

        void topupFor(ShopPage.Item item, int i);
    }

    private static boolean isOfferCat(int i) {
        return i == CAT_KITS || i == CAT_SERVICES || i == CAT_MERCS;
    }

    /* renamed from: lambda$new$0$ru-stalker-anomaly-Armory, reason: not valid java name */
    /* synthetic */ void m41lambda$new$0$rustalkeranomalyArmory() {
        Log.i("shop3d", "no 3d: timeout 20 s (" + this.modelVisual + ")");
        dropModel();
    }

    Armory(Context context, final Host host) {
        super(context);
        this.ui = new Handler(Looper.getMainLooper());
        this.paint = new Paint(3);
        this.u = 1.0f;
        this.cat = -1;
        this.sub = 0;
        this.sort = 0;
        this.qty = 1;
        this.modelTimeout = new Runnable() { // from class: ru.stalker.anomaly.Armory$$ExternalSyntheticLambda25
            @Override // java.lang.Runnable
            public final void run() {
                Armory.this.m41lambda$new$0$rustalkeranomalyArmory();
            }
        };
        this.mercWeapon = -1;
        this.kitItems = new ArrayList();
        this.kitQty = new int[0];
        this.ctx = context;
        this.host = host;
        setClickable(true);
        setBackgroundColor(-16053752);
        StageBg stageBg = new StageBg(context);
        this.stage = stageBg;
        addView(stageBg, new FrameLayout.LayoutParams(-1, -1));
        IconStage iconStage = new IconStage(context);
        this.iconStage = iconStage;
        addView(iconStage, new FrameLayout.LayoutParams(0, 0));
        FrameLayout frameLayout = new FrameLayout(context);
        this.modelBox = frameLayout;
        addView(frameLayout, new FrameLayout.LayoutParams(0, 0));
        LinearLayout linearLayout = new LinearLayout(context);
        this.top = linearLayout;
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        TextView textView = new TextView(context);
        textView.setText("МАГАЗИН");
        textView.setTypeface(SettingsWidgets.COND);
        textView.setTextColor(-792634);
        textView.setGravity(17);
        textView.setLetterSpacing(0.14f);
        textView.setShadowLayer(3.0f, 0.0f, 1.0f, -16777216);
        textView.setBackground(new ShopHome.FrameBg(context, ShopHome.TITLE, 10.0f));
        textView.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.Armory$$ExternalSyntheticLambda26
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                Armory.this.m42lambda$new$1$rustalkeranomalyArmory(view);
            }
        });
        linearLayout.addView(textView);
        HorizontalScrollView horizontalScrollView = new HorizontalScrollView(context);
        this.tabScroll = horizontalScrollView;
        horizontalScrollView.setHorizontalScrollBarEnabled(false);
        LinearLayout linearLayout2 = new LinearLayout(context);
        this.tabRow = linearLayout2;
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(0, -1, 1.0f));
        TextView textView2 = new TextView(context);
        this.balanceView = textView2;
        textView2.setTypeface(SettingsWidgets.COND);
        textView2.setTextColor(-18822);
        textView2.setGravity(16);
        textView2.setBackground(new ShopHome.FrameBg(context, ShopHome.BALANCE, 8.0f));
        textView2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.Armory$$ExternalSyntheticLambda27
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                Armory.Host.this.topupFor(null, 0);
            }
        });
        linearLayout.addView(textView2);
        TextView textView3 = new TextView(context);
        textView3.setText("✕");
        textView3.setTypeface(SettingsWidgets.COND);
        textView3.setTextColor(-1450042);
        textView3.setGravity(17);
        textView3.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.Armory$$ExternalSyntheticLambda28
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                Armory.Host.this.close();
            }
        });
        linearLayout.addView(textView3);
        addView(linearLayout, new FrameLayout.LayoutParams(-1, 0));
        LinearLayout linearLayout3 = (LinearLayout) glass(new LinearLayout(context));
        this.left = linearLayout3;
        linearLayout3.setOrientation(1);
        HorizontalScrollView horizontalScrollView2 = new HorizontalScrollView(context);
        this.chipScroll = horizontalScrollView2;
        horizontalScrollView2.setHorizontalScrollBarEnabled(false);
        LinearLayout linearLayout4 = new LinearLayout(context);
        this.chipRow = linearLayout4;
        linearLayout4.setOrientation(0);
        horizontalScrollView2.addView(linearLayout4);
        TextView textView4 = new TextView(context);
        this.listHead = textView4;
        textView4.setTypeface(SettingsWidgets.COND);
        this.listHead.setTextColor(-1920374);
        this.listHead.setLetterSpacing(0.14f);
        linearLayout3.addView(this.listHead);
        linearLayout3.addView(horizontalScrollView2);
        SocialViews.Scroll scroll = new SocialViews.Scroll(context);
        this.listScroll = scroll;
        scroll.setVerticalScrollBarEnabled(false);
        scroll.setFadingEdgeLength(24);
        scroll.setVerticalFadingEdgeEnabled(true);
        LinearLayout linearLayout5 = new LinearLayout(context);
        this.list = linearLayout5;
        linearLayout5.setOrientation(1);
        scroll.addView(linearLayout5);
        linearLayout3.addView(scroll, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        addView(linearLayout3, new FrameLayout.LayoutParams(0, 0));
        LinearLayout linearLayout6 = (LinearLayout) glass(new LinearLayout(context));
        this.right = linearLayout6;
        linearLayout6.setOrientation(1);
        addView(this.right, new FrameLayout.LayoutParams(0, 0));
        LinearLayout linearLayout7 = (LinearLayout) glass(new LinearLayout(context));
        this.kitBar = linearLayout7;
        linearLayout7.setOrientation(0);
        linearLayout7.setGravity(16);
        linearLayout7.setVisibility(8);
        addView(linearLayout7, new FrameLayout.LayoutParams(0, 0));
        TextView textView5 = new TextView(context);
        this.spinHint = textView5;
        textView5.setTypeface(SettingsWidgets.COND_REG);
        textView5.setTextColor(-857154368);
        textView5.setText("⟲ крутите пальцем · двумя пальцами — ближе");
        textView5.setGravity(17);
        textView5.setVisibility(8);
        addView(textView5, new FrameLayout.LayoutParams(0, -2));
        LinearLayout linearLayout8 = new LinearLayout(context);
        this.homeTitle = linearLayout8;
        linearLayout8.setOrientation(1);
        linearLayout8.setGravity(1);
        linearLayout8.setVisibility(8);
        addView(linearLayout8, new FrameLayout.LayoutParams(0, -2));
        LinearLayout linearLayout9 = new LinearLayout(context);
        this.homeAction = linearLayout9;
        linearLayout9.setOrientation(0);
        linearLayout9.setGravity(17);
        linearLayout9.setVisibility(8);
        addView(linearLayout9, new FrameLayout.LayoutParams(0, -2));
        LinearLayout linearLayout10 = new LinearLayout(context);
        this.homeCats = linearLayout10;
        linearLayout10.setOrientation(0);
        linearLayout10.setVisibility(8);
        addView(linearLayout10, new FrameLayout.LayoutParams(0, 0));
    }

    /* renamed from: lambda$new$1$ru-stalker-anomaly-Armory, reason: not valid java name */
    /* synthetic */ void m42lambda$new$1$rustalkeranomalyArmory(View view) {
        openCat(CAT_HOME);
    }

    private static boolean isMore(int i) {
        for (int i2 : MORE) {
            if (i2 == i) {
                return true;
            }
        }
        return false;
    }

    private boolean hasItems(int i) {
        if (i >= this.host.cats().length) {
            return false;
        }
        Iterator<ShopPage.Item> it = this.host.items().iterator();
        while (it.hasNext()) {
            if (it.next().cat == i) {
                return true;
            }
        }
        return false;
    }

    private int firstMore() {
        for (int i : MORE) {
            if (hasItems(i)) {
                return i;
            }
        }
        return -1;
    }

    boolean isHome() {
        return this.cat == CAT_HOME;
    }

    void openCat(int i) {
        if (i == CAT_MORE) {
            i = firstMore();
        }
        if (i < 0) {
            return;
        }
        this.cat = i;
        this.sub = 0;
        this.sort = 0;
        this.cur = null;
        refresh(true);
    }

    void openItem(ShopPage.Item item) {
        if (item == null) {
            return;
        }
        this.cat = item.s.startsWith("pack:") ? CAT_BAGS : item.cat;
        this.sub = 0;
        this.sort = 0;
        this.cur = item;
        refresh(true);
    }

    void dataChanged() {
        if (this.cat < 0 || getVisibility() != 0) {
            return;
        }
        ShopPage.Item item = this.cur;
        if (item != null) {
            ShopPage.Item findBag = item.s.startsWith("pack:") ? findBag(this.cur.s) : this.host.item(this.cur.s);
            if (findBag != null) {
                this.cur = findBag;
            }
        }
        refresh(false);
    }

    void balanceChanged() {
        if (this.cat < 0) {
            return;
        }
        updateBalance();
        if (this.cat == CAT_HOME) {
            if (getVisibility() != 0 || this.w <= 0) {
                return;
            }
            showHome(false);
            return;
        }
        ShopPage.Item item = this.cur;
        if (item != null) {
            showRight(item);
        }
        updateKit();
    }

    void onHide() {
        this.ui.removeCallbacks(this.modelTimeout);
        releaseModel();
        this.modelVisual = null;
        this.iconStage.animate().cancel();
        this.iconStage.setAlpha(1.0f);
        this.spinHint.setVisibility(8);
    }

    private ShopPage.Item findBag(String str) {
        for (ShopPage.Item item : this.host.bags()) {
            if (item.s.equals(str)) {
                return item;
            }
        }
        return null;
    }

    @Override // android.view.View
    protected void onSizeChanged(int i, int i2, int i3, int i4) {
        super.onSizeChanged(i, i2, i3, i4);
        this.w = i;
        this.h = i2;
        this.u = Math.min(i / 1200.0f, i2 / 540.0f);
        this.ui.post(new Runnable() { // from class: ru.stalker.anomaly.Armory$$ExternalSyntheticLambda33
            @Override // java.lang.Runnable
            public final void run() {
                Armory.this.place();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int U(float f) {
        return Math.round(f * this.u);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void place() {
        if (this.w == 0) {
            return;
        }
        int U = U(64.0f);
        int U2 = U(300.0f);
        int U3 = U(320.0f);
        int U4 = U(12.0f);
        set(this.top, 0, 0, this.w, U);
        this.top.setPadding(U4, 0, U(6.0f), 0);
        View childAt = this.top.getChildAt(0);
        childAt.setLayoutParams(new LinearLayout.LayoutParams(U(146.0f), U(44.0f)));
        ((TextView) childAt).setTextSize(0, U(21.0f));
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(U(170.0f), U(46.0f));
        layoutParams.leftMargin = U(8.0f);
        this.balanceView.setLayoutParams(layoutParams);
        this.balanceView.setTextSize(0, U(20.0f));
        this.balanceView.setPadding(U(56.0f), 0, U(30.0f), 0);
        View childAt2 = this.top.getChildAt(3);
        childAt2.setLayoutParams(new LinearLayout.LayoutParams(U(40.0f), U(44.0f)));
        ((TextView) childAt2).setTextSize(0, U(20.0f));
        int U5 = U(4.0f) + U;
        int i = (this.h - U5) - U4;
        this.pM = U4;
        this.pLw = U2;
        this.pRw = U3;
        this.pTop = U5;
        this.pH = i;
        set(this.left, U4, U5, U2, i);
        set(this.right, (this.w - U4) - U3, U5, U3, i);
        int U6 = U2 + U4 + U(8.0f);
        int U7 = ((this.w - U4) - U3) - U(8.0f);
        this.pSl = U6;
        this.pSr = U7;
        int i2 = U7 - U6;
        set(this.kitBar, U6, (this.h - U4) - U(64.0f), i2, U(64.0f));
        this.stage.layoutPedestal();
        int round = Math.round(this.stage.pedY + U(40.0f));
        this.boxL = U6;
        this.boxW_ = i2;
        this.actorTop = U;
        this.actorH = Math.max(U(100.0f), round - U);
        this.itemTop = Math.max(U, Math.round(this.stage.pedY - U(175.0f)));
        int max = Math.max(U(100.0f), Math.round(this.stage.pedY + U(60.0f)) - this.itemTop);
        this.itemH = max;
        FrameLayout frameLayout = this.modelBox;
        boolean z = this.modelItem;
        int i3 = z ? this.itemTop : this.actorTop;
        if (!z) {
            max = this.actorH;
        }
        set(frameLayout, U6, i3, i2, max);
        set(this.iconStage, U6, U, i2, this.actorH);
        FrameLayout.LayoutParams layoutParams2 = new FrameLayout.LayoutParams(i2, -2);
        layoutParams2.leftMargin = U6;
        layoutParams2.topMargin = Math.round(this.stage.pedY + U(60.0f));
        this.spinHint.setLayoutParams(layoutParams2);
        this.spinHint.setTextSize(0, U(11.0f));
        boolean z2 = this.homeMode;
        this.homeMode = !z2;
        setHomeMode(z2);
        if (this.cat >= 0) {
            refresh(false);
        }
    }

    private static void set(View view, int i, int i2, int i3, int i4) {
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(i3, i4);
        layoutParams.leftMargin = i;
        layoutParams.topMargin = i2;
        view.setLayoutParams(layoutParams);
    }

    private <T extends View> T glass(T t) {
        t.setBackground(new PanelBg(-1930944));
        return t;
    }

    private void refresh(boolean z) {
        ShopPage.Item item;
        if (this.w == 0) {
            return;
        }
        buildTabs();
        setHomeMode(this.cat == CAT_HOME);
        if (this.cat == CAT_HOME) {
            showHome(z);
            return;
        }
        List<ShopPage.Item> listFor = listFor();
        if (this.cur != null) {
            Iterator<ShopPage.Item> it = listFor.iterator();
            while (it.hasNext()) {
                item = it.next();
                if (sameEntry(item, this.cur)) {
                    break;
                }
            }
        }
        item = null;
        if (item == null) {
            item = pickStart(listFor);
        }
        this.cur = item;
        buildChips();
        buildList(listFor);
        updateBalance();
        ShopPage.Item item2 = this.cur;
        if (item2 != null) {
            select(item2, z);
        } else {
            showEmpty();
        }
    }

    private boolean contains(List<ShopPage.Item> list, ShopPage.Item item) {
        Iterator<ShopPage.Item> it = list.iterator();
        while (it.hasNext()) {
            if (it.next().s.equals(item.s)) {
                return true;
            }
        }
        return false;
    }

    private List<ShopPage.Item> listFor() {
        ArrayList arrayList = new ArrayList();
        int i = this.cat;
        if (i == CAT_KITS) {
            Iterator<ShopHome.Offer> it = this.host.kits().iterator();
            while (it.hasNext()) {
                arrayList.add(offerEntry(it.next()));
            }
        } else {
            if (i != CAT_SERVICES) {
                if (i == CAT_MERCS) {
                    mercEntries(arrayList);
                    return arrayList;
                }
                if (i == CAT_BAGS) {
                    arrayList.addAll(this.host.bags());
                    return arrayList;
                }
                for (ShopPage.Item item : this.host.items()) {
                    if (item.cat == this.cat && (this.sub == 0 || item.sub == this.sub)) {
                        arrayList.add(item);
                    }
                }
                if (this.sort == 2) {
                    Collections.sort(arrayList, new Comparator() { // from class: ru.stalker.anomaly.Armory$$ExternalSyntheticLambda11
                        @Override // java.util.Comparator
                        public final int compare(Object obj, Object obj2) {
                            return Armory.this.m38lambda$listFor$4$rustalkeranomalyArmory((ShopPage.Item) obj, (ShopPage.Item) obj2);
                        }
                    });
                    return arrayList;
                }
                Collections.sort(arrayList, new Comparator() { // from class: ru.stalker.anomaly.Armory$$ExternalSyntheticLambda12
                    @Override // java.util.Comparator
                    public final int compare(Object obj, Object obj2) {
                        return Armory.this.m39lambda$listFor$5$rustalkeranomalyArmory((ShopPage.Item) obj, (ShopPage.Item) obj2);
                    }
                });
                return arrayList;
            }
            Iterator<ShopHome.Offer> it2 = this.host.services().iterator();
            while (it2.hasNext()) {
                arrayList.add(offerEntry(it2.next()));
            }
            Iterator<ShopHome.Offer> it3 = this.host.peace().iterator();
            while (it3.hasNext()) {
                arrayList.add(offerEntry(it3.next()));
            }
        }
        return arrayList;
    }

    /* renamed from: lambda$listFor$4$ru-stalker-anomaly-Armory, reason: not valid java name */
    /* synthetic */ int m38lambda$listFor$4$rustalkeranomalyArmory(ShopPage.Item item, ShopPage.Item item2) {
        return Integer.compare(this.host.pop(item2.s), this.host.pop(item.s));
    }

    /* renamed from: lambda$listFor$5$ru-stalker-anomaly-Armory, reason: not valid java name */
    /* synthetic */ int m39lambda$listFor$5$rustalkeranomalyArmory(ShopPage.Item item, ShopPage.Item item2) {
        return this.sort == 1 ? Integer.compare(item2.price, item.price) : Integer.compare(item.price, item2.price);
    }

    private ShopPage.Item pickStart(List<ShopPage.Item> list) {
        if (isOfferCat(this.cat)) {
            if (list.isEmpty()) {
                return null;
            }
            if (this.cat == CAT_MERCS && list.size() > 1) {
                r1 = 1;
            }
            return list.get(r1);
        }
        int i = 0;
        ShopPage.Item item = null;
        for (ShopPage.Item item2 : list) {
            int pop = this.host.pop(item2.s);
            if (pop > i) {
                item = item2;
                i = pop;
            }
        }
        if (item != null) {
            return item;
        }
        if (this.cat == CAT_BAGS) {
            for (ShopPage.Item item3 : list) {
                if (item3.price > 0) {
                    return item3;
                }
            }
        }
        if (list.isEmpty()) {
            return null;
        }
        return list.get(list.size() > 2 ? (list.size() * 2) / 3 : 0);
    }

    private void buildTabs() {
        String upperCase;
        String str;
        this.tabRow.removeAllViews();
        this.tabRow.setPadding(U(6.0f), 0, U(6.0f), 0);
        String[] cats = this.host.cats();
        int[] iArr = ORDER;
        int length = iArr.length;
        for (int i = 0; i < length; i++) {
            final int i2 = iArr[i];
            if (i2 == CAT_HOME) {
                upperCase = "ГЛАВНАЯ";
                str = "sh_i_home";
            } else if (i2 == CAT_BAGS) {
                if (!this.host.bags().isEmpty()) {
                    upperCase = "РЮКЗАКИ";
                    str = "sh_bp3";
                }
            } else if (i2 == CAT_MERCS) {
                if (this.host.merc() != null) {
                    upperCase = "НАЁМНИКИ";
                    str = "sh_i_mercs";
                }
            } else if (i2 == CAT_SERVICES) {
                if (!this.host.services().isEmpty() || !this.host.peace().isEmpty()) {
                    upperCase = "УСЛУГИ";
                    str = "sh_i_services";
                }
            } else if (i2 == CAT_KITS) {
                if (!this.host.kits().isEmpty()) {
                    upperCase = "НАБОРЫ";
                    str = "sh_i_kits";
                }
            } else if (i2 == CAT_MORE) {
                if (firstMore() >= 0) {
                    upperCase = "ЕЩЁ";
                    str = "sh_i_gear";
                }
            } else if (hasItems(i2)) {
                upperCase = cats[i2].toUpperCase(Locale.ROOT);
                str = i2 < ShopHome.CAT_ICON.length ? ShopHome.CAT_ICON[i2] : null;
            }
            int i3 = this.cat;
            this.tabRow.addView(tab(upperCase, str, i2 == i3 || (i2 == CAT_MORE && isMore(i3)), new View.OnClickListener() { // from class: ru.stalker.anomaly.Armory$$ExternalSyntheticLambda0
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    Armory.this.m32lambda$buildTabs$6$rustalkeranomalyArmory(i2, view);
                }
            }));
        }
    }

    /* renamed from: lambda$buildTabs$6$ru-stalker-anomaly-Armory, reason: not valid java name */
    /* synthetic */ void m32lambda$buildTabs$6$rustalkeranomalyArmory(int i, View view) {
        openCat(i);
    }

    private View tab(String str, String str2, boolean z, View.OnClickListener onClickListener) {
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        linearLayout.setGravity(17);
        linearLayout.setPadding(U(3.0f), U(3.0f), U(3.0f), U(3.0f));
        if (z) {
            linearLayout.setBackground(new ShopHome.FrameBg(this.ctx, ShopHome.TAB_SEL, 8.0f));
        } else {
            GradientDrawable gradientDrawable = new GradientDrawable(GradientDrawable.Orientation.TOP_BOTTOM, new int[]{-1205854953, -1072558325});
            gradientDrawable.setCornerRadius(U(5.0f));
            gradientDrawable.setStroke(Math.max(1, U(1.0f)), 788529151);
            linearLayout.setBackground(gradientDrawable);
        }
        Bitmap bmp = str2 == null ? null : ShopHome.bmp(this.ctx, str2);
        if (bmp != null) {
            ImageView imageView = new ImageView(this.ctx);
            imageView.setImageBitmap(bmp);
            imageView.setScaleType(ImageView.ScaleType.FIT_CENTER);
            imageView.setAlpha(z ? 1.0f : 0.85f);
            linearLayout.addView(imageView, new LinearLayout.LayoutParams(U(24.0f), U(24.0f)));
        }
        TextView textView = new TextView(this.ctx);
        textView.setText(str);
        textView.setTypeface(SettingsWidgets.COND);
        textView.setSingleLine(true);
        textView.setGravity(17);
        textView.setLetterSpacing(0.03f);
        textView.setTextColor(z ? -3121 : -3555156);
        textView.setAutoSizeTextTypeUniformWithConfiguration(Math.max(6, U(8.0f)), Math.max(7, U(12.5f)), 1, 0);
        if (z) {
            textView.setShadowLayer(U(3.0f), 0.0f, U(1.0f), -16777216);
        }
        linearLayout.addView(textView, new LinearLayout.LayoutParams(-1, U(17.0f)));
        linearLayout.setOnClickListener(onClickListener);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, U(54.0f), 1.0f);
        layoutParams.leftMargin = U(2.0f);
        layoutParams.rightMargin = U(2.0f);
        linearLayout.setLayoutParams(layoutParams);
        return linearLayout;
    }

    private void buildChips() {
        this.chipRow.removeAllViews();
        this.chipRow.setPadding(U(8.0f), U(8.0f), U(8.0f), U(6.0f));
        int i = this.cat;
        String[] subs = (i == CAT_BAGS || isOfferCat(i)) ? new String[0] : this.host.subs(this.cat);
        if (isMore(this.cat)) {
            String[] cats = this.host.cats();
            int[] iArr = MORE;
            int length = iArr.length;
            for (int i2 = 0; i2 < length; i2++) {
                final int i3 = iArr[i2];
                if (hasItems(i3)) {
                    this.chipRow.addView(chip(cats[i3].toUpperCase(Locale.ROOT), i3 == this.cat, new View.OnClickListener() { // from class: ru.stalker.anomaly.Armory$$ExternalSyntheticLambda40
                        @Override // android.view.View.OnClickListener
                        public final void onClick(View view) {
                            Armory.this.m28lambda$buildChips$7$rustalkeranomalyArmory(i3, view);
                        }
                    }));
                }
            }
            return;
        }
        if (subs.length > 1) {
            final int i4 = 0;
            while (i4 < subs.length) {
                String str = subs[i4];
                if (str != null) {
                    this.chipRow.addView(chip(str.toUpperCase(Locale.ROOT), i4 == this.sub, new View.OnClickListener() { // from class: ru.stalker.anomaly.Armory$$ExternalSyntheticLambda41
                        @Override // android.view.View.OnClickListener
                        public final void onClick(View view) {
                            Armory.this.m29lambda$buildChips$8$rustalkeranomalyArmory(i4, view);
                        }
                    }));
                }
                i4++;
            }
            return;
        }
        int i5 = this.cat;
        if (i5 != CAT_BAGS && !isOfferCat(i5)) {
            String[] strArr = {"ДЕШЕВЛЕ", "ДОРОЖЕ", "ХИТЫ"};
            final int i6 = 0;
            while (i6 < 3) {
                this.chipRow.addView(chip(strArr[i6], i6 == this.sort, new View.OnClickListener() { // from class: ru.stalker.anomaly.Armory$$ExternalSyntheticLambda42
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        Armory.this.m30lambda$buildChips$9$rustalkeranomalyArmory(i6, view);
                    }
                }));
                i6++;
            }
            return;
        }
        TextView textView = new TextView(this.ctx);
        textView.setText(chipNote());
        textView.setTypeface(SettingsWidgets.COND_REG);
        textView.setTextColor(-6581633);
        textView.setTextSize(0, U(12.0f));
        this.chipRow.addView(textView);
    }

    /* renamed from: lambda$buildChips$7$ru-stalker-anomaly-Armory, reason: not valid java name */
    /* synthetic */ void m28lambda$buildChips$7$rustalkeranomalyArmory(int i, View view) {
        openCat(i);
    }

    /* renamed from: lambda$buildChips$8$ru-stalker-anomaly-Armory, reason: not valid java name */
    /* synthetic */ void m29lambda$buildChips$8$rustalkeranomalyArmory(int i, View view) {
        this.sub = i;
        this.cur = null;
        refresh(true);
    }

    /* renamed from: lambda$buildChips$9$ru-stalker-anomaly-Armory, reason: not valid java name */
    /* synthetic */ void m30lambda$buildChips$9$rustalkeranomalyArmory(int i, View view) {
        this.sort = i;
        refresh(false);
    }

    private TextView chip(String str, boolean z, View.OnClickListener onClickListener) {
        TextView textView = new TextView(this.ctx);
        textView.setText(str);
        textView.setTypeface(SettingsWidgets.COND);
        textView.setTextSize(0, U(11.0f));
        textView.setLetterSpacing(0.04f);
        textView.setTextColor(z ? -14871547 : -4344672);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setCornerRadius(U(12.0f));
        if (z) {
            gradientDrawable.setColor(-1930944);
        } else {
            gradientDrawable.setStroke(Math.max(1, U(1.0f)), 620756991);
        }
        textView.setBackground(gradientDrawable);
        textView.setPadding(U(9.0f), U(4.0f), U(9.0f), U(5.0f));
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        layoutParams.rightMargin = U(4.0f);
        textView.setLayoutParams(layoutParams);
        textView.setOnClickListener(onClickListener);
        return textView;
    }

    private void buildList(List<ShopPage.Item> list) {
        String str;
        String[] cats = this.host.cats();
        int i = this.cat;
        if (i == CAT_BAGS) {
            str = "Рюкзаки";
        } else if (i == CAT_KITS) {
            str = "Наборы";
        } else if (i == CAT_SERVICES) {
            str = "Услуги";
        } else if (i == CAT_MERCS) {
            str = "Наёмники";
        } else {
            str = (i < 0 || i >= cats.length) ? "" : cats[i];
        }
        this.listHead.setText(str.toUpperCase(Locale.ROOT) + "  ·  " + list.size());
        this.listHead.setTextSize(0, (float) U(12.5f));
        this.listHead.setPadding(U(12.0f), U(10.0f), U(12.0f), 0);
        this.list.removeAllViews();
        this.list.setPadding(U(6.0f), 0, U(6.0f), U(6.0f));
        for (final ShopPage.Item item : list) {
            Row row = new Row(this.ctx, item);
            row.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.Armory$$ExternalSyntheticLambda32
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    Armory.this.m31lambda$buildList$10$rustalkeranomalyArmory(item, view);
                }
            });
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, U(56.0f));
            layoutParams.bottomMargin = U(4.0f);
            this.list.addView(row, layoutParams);
        }
    }

    /* renamed from: lambda$buildList$10$ru-stalker-anomaly-Armory, reason: not valid java name */
    /* synthetic */ void m31lambda$buildList$10$rustalkeranomalyArmory(ShopPage.Item item, View view) {
        select(item, true);
    }

    private void showEmpty() {
        this.right.removeAllViews();
        this.kitBar.setVisibility(8);
        this.iconStage.set(null);
        releaseModel();
        TextView text = text("В этом разделе пока пусто", 14.0f, -4607844, false);
        text.setGravity(17);
        this.right.addView(text, new LinearLayout.LayoutParams(-1, -1));
    }

    private void updateBalance() {
        long balance = this.host.balance();
        this.balanceView.setText(balance >= 0 ? ShopPage.fmt(balance) : "—");
    }

    private void select(ShopPage.Item item, boolean z) {
        ShopPage.Item item2 = this.cur;
        boolean z2 = (item2 != null && item2.s.equals(item.s) && modelMatches(item)) ? false : true;
        this.cur = item;
        this.qty = 1;
        this.cmp = defaultCompare(item);
        final View view = null;
        for (int i = 0; i < this.list.getChildCount(); i++) {
            View childAt = this.list.getChildAt(i);
            boolean z3 = childAt instanceof Row;
            boolean z4 = z3 && ((Row) childAt).it.s.equals(item.s);
            if (z3) {
                ((Row) childAt).setOn(z4);
            }
            if (z4) {
                view = childAt;
            }
        }
        if (view != null) {
            this.listScroll.post(new Runnable() { // from class: ru.stalker.anomaly.Armory$$ExternalSyntheticLambda38
                @Override // java.lang.Runnable
                public final void run() {
                    Armory.this.m43lambda$select$11$rustalkeranomalyArmory(view);
                }
            });
        }
        this.stage.setAccent(accent(item));
        this.iconStage.set(item);
        if (z2) {
            showModel(item);
        }
        showRight(item);
        updateKit();
        if (z) {
            this.right.setAlpha(0.4f);
            this.right.animate().alpha(1.0f).setDuration(180L).start();
            this.iconStage.pop();
        }
    }

    /* renamed from: lambda$select$11$ru-stalker-anomaly-Armory, reason: not valid java name */
    /* synthetic */ void m43lambda$select$11$rustalkeranomalyArmory(View view) {
        int top = view.getTop() - (this.listScroll.getHeight() / 3);
        int scrollY = this.listScroll.getScrollY();
        int height = this.listScroll.getHeight() + scrollY;
        if (view.getTop() < scrollY || view.getBottom() > height) {
            this.listScroll.smoothScrollTo(0, Math.max(0, top));
        }
    }

    private boolean modelMatches(ShopPage.Item item) {
        String str = this.modelVisual;
        return str != null && str.equals(visualOf(item));
    }

    private ShopPage.Item defaultCompare(ShopPage.Item item) {
        ShopPage.Item item2 = null;
        if (!item.s.startsWith("pack:") && item.cat != 4 && item.cat != 9 && !isOffer(item)) {
            for (ShopPage.Item item3 : this.host.items()) {
                if (item3.cat == item.cat && !item3.s.equals(item.s) && (item.cat != 0 || item3.sub == item.sub)) {
                    if (item3.price <= item.price && (item2 == null || item3.price > item2.price)) {
                        item2 = item3;
                    }
                }
            }
            if (item2 == null) {
                for (ShopPage.Item item4 : this.host.items()) {
                    if (item4.cat == item.cat && !item4.s.equals(item.s) && (item.cat != 0 || item4.sub == item.sub)) {
                        if (item2 == null || item4.price < item2.price) {
                            item2 = item4;
                        }
                    }
                }
            }
        }
        return item2;
    }

    private void nextCompare() {
        if (this.cur == null) {
            return;
        }
        ArrayList arrayList = new ArrayList();
        for (ShopPage.Item item : this.host.items()) {
            if (item.cat == this.cur.cat && !item.s.equals(this.cur.s) && (this.cur.cat != 0 || item.sub == this.cur.sub)) {
                arrayList.add(item);
            }
        }
        if (arrayList.isEmpty()) {
            return;
        }
        Collections.sort(arrayList, new Comparator() { // from class: ru.stalker.anomaly.Armory$$ExternalSyntheticLambda3
            @Override // java.util.Comparator
            public final int compare(Object obj, Object obj2) {
                int compare;
                compare = Integer.compare(((ShopPage.Item) obj).price, ((ShopPage.Item) obj2).price);
                return compare;
            }
        });
        ShopPage.Item item2 = this.cmp;
        this.cmp = (ShopPage.Item) arrayList.get(((item2 == null ? -1 : arrayList.indexOf(item2)) + 1) % arrayList.size());
        showRight(this.cur);
    }

    private void showRight(ShopPage.Item item) {
        this.right.removeAllViews();
        int U = U(14.0f);
        this.right.setPadding(U, U(12.0f), U, U(12.0f));
        LinearLayout linearLayout = this.right;
        SocialViews.Scroll scroll = new SocialViews.Scroll(this.ctx);
        scroll.setVerticalScrollBarEnabled(false);
        scroll.setFadingEdgeLength(U(16.0f));
        scroll.setVerticalFadingEdgeEnabled(true);
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(1);
        scroll.addView(linearLayout2);
        linearLayout.addView(scroll, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        this.right = linearLayout2;
        try {
            fillRight(item);
            this.right = linearLayout;
            View view = new View(this.ctx);
            view.setBackgroundColor(620756991);
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, Math.max(1, U(1.0f)));
            layoutParams.topMargin = U(6.0f);
            layoutParams.bottomMargin = U(6.0f);
            this.right.addView(view, layoutParams);
            buyBlock(item);
        } catch (Throwable th) {
            this.right = linearLayout;
            throw th;
        }
    }

    private void fillRight(ShopPage.Item item) {
        if (isOffer(item)) {
            fillOffer(item);
            return;
        }
        boolean startsWith = item.s.startsWith("pack:");
        int i = ShopPage.TIER_COLOR[item.tier];
        TextView text = text((startsWith ? "Рюкзак · навсегда" : this.host.kind(item)).toUpperCase(Locale.ROOT) + "  ·  " + ShopPage.TIER_NAME[item.tier].toUpperCase(Locale.ROOT), 10.5f, i, true);
        text.setLetterSpacing(0.14f);
        text.setShadowLayer((float) U(10.0f), 0.0f, 0.0f, SettingsWidgets.alpha(i, 0.5f));
        this.right.addView(text);
        TextView text2 = text(item.name.toUpperCase(Locale.ROOT), 26.0f, -2854, true);
        text2.setLetterSpacing(0.03f);
        text2.setMaxLines(2);
        text2.setEllipsize(TextUtils.TruncateAt.END);
        text2.setLineSpacing(0.0f, 0.92f);
        text2.setShadowLayer(U(8.0f), 0.0f, U(2.0f), -436207616);
        this.right.addView(text2);
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(0);
        int pop = this.host.pop(item.s);
        if (pop >= 5) {
            linearLayout.addView(proof("🔥 Взяли " + pop + " " + ShopPage.plural(pop, "сталкер", "сталкера", "сталкеров")));
        }
        if (startsWith) {
            linearLayout.addView(proof("+" + bagKgOf(item) + " кг к переноске"));
        } else {
            float num = item.num("additional_inventory_weight");
            if (num > 0.0f && num < 500.0f) {
                linearLayout.addView(proof("+" + Math.round(num) + " кг переноски"));
            } else if (item.weight > 0.0f) {
                linearLayout.addView(proof(fmtKg(item.weight)));
            }
        }
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.topMargin = U(5.0f);
        layoutParams.bottomMargin = U(8.0f);
        this.right.addView(linearLayout, layoutParams);
        if (startsWith) {
            bagStats(item);
        } else {
            stats(item);
        }
        if (!startsWith && item.cat == 0) {
            ammoFor(item);
        }
        if (startsWith) {
            return;
        }
        together(item);
    }

    private void stats(ShopPage.Item item) {
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        linearLayout.setBackground(card());
        linearLayout.setPadding(U(10.0f), U(8.0f), U(10.0f), U(6.0f));
        LinearLayout linearLayout2 = this.right;
        this.right = linearLayout;
        try {
            statsIn(item);
            this.right = linearLayout2;
            if (linearLayout.getChildCount() > 0) {
                this.right.addView(linearLayout, new LinearLayout.LayoutParams(-1, -2));
            }
        } catch (Throwable th) {
            this.right = linearLayout2;
            throw th;
        }
    }

    private void statsIn(ShopPage.Item item) {
        float f;
        List<ShopPage.Row> rows = this.host.rows(item);
        ShopPage.Item item2 = this.cmp;
        List<ShopPage.Row> rows2 = item2 != null ? this.host.rows(item2) : null;
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        TextView text = text("ХАРАКТЕРИСТИКИ", 11.5f, -4213604, true);
        text.setLetterSpacing(0.12f);
        linearLayout.addView(text);
        ShopPage.Item item3 = this.cmp;
        if (item3 != null) {
            TextView text2 = text("  против: " + item3.name + " ▾", 11.5f, -1930944, true);
            text2.setSingleLine(true);
            text2.setEllipsize(TextUtils.TruncateAt.END);
            text2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.Armory$$ExternalSyntheticLambda30
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    Armory.this.m57lambda$statsIn$13$rustalkeranomalyArmory(view);
                }
            });
            linearLayout.addView(text2, new LinearLayout.LayoutParams(0, -2, 1.0f));
        }
        this.right.addView(linearLayout);
        int i = 0;
        for (ShopPage.Row row : rows) {
            if (i >= 5) {
                break;
            }
            if (rows2 != null) {
                for (ShopPage.Row row2 : rows2) {
                    if (row2.label.equals(row.label)) {
                        f = row2.frac;
                        break;
                    }
                }
            }
            f = -1.0f;
            this.right.addView(new StatLine(this.ctx, row, f, ShopPage.TIER_COLOR[item.tier]), new LinearLayout.LayoutParams(-1, U(21.0f)));
            i++;
        }
        if (i != 0 || item.desc.isEmpty()) {
            return;
        }
        TextView text3 = text(item.desc, 11.5f, -4672350, false);
        text3.setMaxLines(5);
        text3.setEllipsize(TextUtils.TruncateAt.END);
        this.right.addView(text3);
    }

    /* renamed from: lambda$statsIn$13$ru-stalker-anomaly-Armory, reason: not valid java name */
    /* synthetic */ void m57lambda$statsIn$13$rustalkeranomalyArmory(View view) {
        nextCompare();
    }

    private void bagStats(ShopPage.Item item) {
        String str;
        int bagKg = this.host.bagKg();
        int bagKgOf = bagKgOf(item);
        TextView text = text("ПЕРЕНОСКА", 11.5f, -4213604, true);
        text.setLetterSpacing(0.12f);
        this.right.addView(text);
        if (bagKg > 0) {
            str = "+" + bagKg + " кг";
        } else {
            str = "без рюкзака";
        }
        String[][] strArr = {new String[]{"Сейчас", str}, new String[]{"С этим рюкзаком", "+" + bagKgOf + " кг"}};
        float[] fArr = {((float) bagKg) / 50.0f, ((float) bagKgOf) / 50.0f};
        int i = 0;
        while (i < 2) {
            String[] strArr2 = strArr[i];
            int i2 = -6581633;
            ShopPage.Row row = new ShopPage.Row(strArr2[0], strArr2[1], Math.max(0.04f, fArr[i]), i == 1 ? -7349142 : -6581633);
            LinearLayout linearLayout = this.right;
            Context context = this.ctx;
            if (i == 1) {
                i2 = -7349142;
            }
            linearLayout.addView(new StatLine(context, row, -1.0f, i2), new LinearLayout.LayoutParams(-1, U(22.0f)));
            i++;
        }
        TextView text2 = text("Действует в каждом сохранении этой игры и не пропадёт после переустановки.", 11.5f, -4672350, false);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.topMargin = U(6.0f);
        this.right.addView(text2, layoutParams);
    }

    private void ammoFor(ShopPage.Item item) {
        String str = item.str("ammo_class");
        if (str == null) {
            return;
        }
        ArrayList arrayList = new ArrayList();
        for (String str2 : str.split(",")) {
            ShopPage.Item item2 = this.host.item(str2.trim());
            if (item2 != null && !contains(arrayList, item2)) {
                arrayList.add(item2);
            }
            if (arrayList.size() >= 2) {
                break;
            }
        }
        if (arrayList.isEmpty()) {
            return;
        }
        TextView text = text("ПАТРОНЫ К НЕМУ", 11.5f, -4213604, true);
        text.setLetterSpacing(0.12f);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        layoutParams.topMargin = U(9.0f);
        layoutParams.bottomMargin = U(4.0f);
        this.right.addView(text, layoutParams);
        for (final ShopPage.Item item3 : arrayList) {
            LinearLayout linearLayout = new LinearLayout(this.ctx);
            linearLayout.setOrientation(0);
            linearLayout.setGravity(16);
            linearLayout.setBackground(card());
            linearLayout.setPadding(U(6.0f), 0, U(6.0f), 0);
            linearLayout.addView(new IconView(this.ctx, item3), new LinearLayout.LayoutParams(U(40.0f), U(34.0f)));
            LinearLayout linearLayout2 = new LinearLayout(this.ctx);
            linearLayout2.setOrientation(1);
            linearLayout2.setPadding(U(6.0f), 0, U(4.0f), 0);
            TextView text2 = text(item3.name, 12.0f, -1844798, true);
            text2.setSingleLine(true);
            text2.setEllipsize(TextUtils.TruncateAt.END);
            linearLayout2.addView(text2);
            int round = Math.round(item3.num("box_size"));
            linearLayout2.addView(text((round > 0 ? round + " шт. в пачке · " : "") + ShopPage.fmt(item3.price) + " за пачку", 10.5f, -6581633, false));
            linearLayout2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.Armory$$ExternalSyntheticLambda4
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    Armory.this.m25lambda$ammoFor$14$rustalkeranomalyArmory(item3, view);
                }
            });
            linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(0, -2, 1.0f));
            final TextView text3 = text("КУПИТЬ", 12.0f, -14871547, true);
            text3.setGravity(17);
            GradientDrawable gradientDrawable = new GradientDrawable();
            gradientDrawable.setCornerRadius(U(5.0f));
            gradientDrawable.setColor(-1930944);
            text3.setBackground(gradientDrawable);
            text3.setPadding(U(10.0f), 0, U(10.0f), 0);
            long balance = this.host.balance();
            if (balance >= 0 && item3.price > balance) {
                text3.setAlpha(0.55f);
                text3.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.Armory$$ExternalSyntheticLambda5
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        Armory.this.m26lambda$ammoFor$15$rustalkeranomalyArmory(item3, view);
                    }
                });
            } else {
                text3.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.Armory$$ExternalSyntheticLambda6
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        Armory.this.m27lambda$ammoFor$16$rustalkeranomalyArmory(item3, text3, view);
                    }
                });
            }
            linearLayout.addView(text3, new LinearLayout.LayoutParams(-2, U(28.0f)));
            LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, U(44.0f));
            layoutParams2.bottomMargin = U(4.0f);
            this.right.addView(linearLayout, layoutParams2);
        }
    }

    /* renamed from: lambda$ammoFor$14$ru-stalker-anomaly-Armory, reason: not valid java name */
    /* synthetic */ void m25lambda$ammoFor$14$rustalkeranomalyArmory(ShopPage.Item item, View view) {
        openItem(item);
    }

    /* renamed from: lambda$ammoFor$15$ru-stalker-anomaly-Armory, reason: not valid java name */
    /* synthetic */ void m26lambda$ammoFor$15$rustalkeranomalyArmory(ShopPage.Item item, View view) {
        this.host.topupFor(item, 1);
    }

    /* renamed from: lambda$ammoFor$16$ru-stalker-anomaly-Armory, reason: not valid java name */
    /* synthetic */ void m27lambda$ammoFor$16$rustalkeranomalyArmory(ShopPage.Item item, TextView textView, View view) {
        this.host.buy(item, 1, textView);
    }

    private void together(ShopPage.Item item) {
        ArrayList arrayList = new ArrayList();
        Iterator<String> it = this.host.together(item.s).iterator();
        while (it.hasNext()) {
            ShopPage.Item item2 = this.host.item(it.next());
            if (item2 != null && !item2.s.equals(item.s)) {
                arrayList.add(item2);
            }
            if (arrayList.size() >= 3) {
                break;
            }
        }
        if (arrayList.isEmpty()) {
            return;
        }
        TextView text = text("С НИМ ЧАЩЕ ВСЕГО БЕРУТ", 11.5f, -4213604, true);
        text.setLetterSpacing(0.12f);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        layoutParams.topMargin = U(10.0f);
        this.right.addView(text, layoutParams);
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(0);
        for (int i = 0; i < 3; i++) {
            LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(0, U(78.0f), 1.0f);
            if (i > 0) {
                layoutParams2.leftMargin = U(6.0f);
            }
            if (i < arrayList.size()) {
                Mini mini = new Mini(this.ctx, (ShopPage.Item) arrayList.get(i));
                final ShopPage.Item item3 = (ShopPage.Item) arrayList.get(i);
                mini.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.Armory$$ExternalSyntheticLambda39
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        Armory.this.m58lambda$together$17$rustalkeranomalyArmory(item3, view);
                    }
                });
                linearLayout.addView(mini, layoutParams2);
            } else {
                linearLayout.addView(new View(this.ctx), layoutParams2);
            }
        }
        LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams3.topMargin = U(5.0f);
        this.right.addView(linearLayout, layoutParams3);
    }

    /* renamed from: lambda$together$17$ru-stalker-anomaly-Armory, reason: not valid java name */
    /* synthetic */ void m58lambda$together$17$rustalkeranomalyArmory(ShopPage.Item item, View view) {
        openItem(item);
    }

    private void buyBlock(final ShopPage.Item item) {
        boolean z;
        boolean z2;
        boolean z3;
        int i;
        String str;
        String str2;
        String str3;
        boolean startsWith = item.s.startsWith("pack:");
        boolean z4 = startsWith && item.price <= 0;
        boolean z5 = !startsWith && (isOffer(item) || item.stackable()) && item.maxQty > 1;
        long j = item.price * this.qty;
        long balance = this.host.balance();
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        linearLayout.addView(text((!startsWith || this.host.bagKg() <= 0 || z4) ? z5 ? stackLabel(item) : "Цена" : "Доплата", 12.0f, -5660790, true), new LinearLayout.LayoutParams(0, -2, 1.0f));
        if (item.old > item.price && !startsWith) {
            TextView text = text(ShopPage.fmt(item.old), 13.0f, -7699856, true);
            SpannableStringBuilder spannableStringBuilder = new SpannableStringBuilder(text.getText());
            spannableStringBuilder.setSpan(new StrikethroughSpan(), 0, spannableStringBuilder.length(), 33);
            text.setText(spannableStringBuilder);
            text.setPadding(0, 0, U(8.0f), 0);
            linearLayout.addView(text);
        }
        TextView text2 = text(z4 ? "КУПЛЕН" : ShopPage.fmt(item.price), 26.0f, -18822, true);
        if (!z4) {
            ShopPage.TokenDrawable tokenDrawable = new ShopPage.TokenDrawable();
            tokenDrawable.setBounds(0, 0, U(26.0f), U(26.0f));
            text2.setCompoundDrawables(tokenDrawable, null, null, null);
            text2.setCompoundDrawablePadding(U(6.0f));
        }
        linearLayout.addView(text2);
        this.right.addView(linearLayout);
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        final TextView buyButton = ShopHome.buyButton(this.ctx);
        buyButton.setTextSize(0, U(18.0f));
        buyButton.setMinHeight(U(46.0f));
        if (z5) {
            LinearLayout linearLayout3 = new LinearLayout(this.ctx);
            linearLayout3.setOrientation(0);
            linearLayout3.setGravity(16);
            GradientDrawable gradientDrawable = new GradientDrawable();
            gradientDrawable.setCornerRadius(U(8.0f));
            gradientDrawable.setColor(-15395825);
            gradientDrawable.setStroke(Math.max(1, U(1.0f)), -11909578);
            linearLayout3.setBackground(gradientDrawable);
            TextView text3 = text("−", 22.0f, this.qty > 1 ? -792634 : -10857146, true);
            z = startsWith;
            TextView text4 = text(String.valueOf(this.qty), 18.0f, -792634, true);
            z2 = z4;
            TextView text5 = text("+", 22.0f, this.qty < Math.min(10, item.maxQty) ? -792634 : -10857146, true);
            TextView[] textViewArr = {text3, text4, text5};
            int i2 = 0;
            while (i2 < 3) {
                textViewArr[i2].setGravity(17);
                i2++;
                textViewArr = textViewArr;
            }
            z3 = z5;
            linearLayout3.addView(text3, new LinearLayout.LayoutParams(U(36.0f), U(46.0f)));
            linearLayout3.addView(text4, new LinearLayout.LayoutParams(U(30.0f), U(46.0f)));
            linearLayout3.addView(text5, new LinearLayout.LayoutParams(U(36.0f), U(46.0f)));
            text3.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.Armory$$ExternalSyntheticLambda7
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    Armory.this.m33lambda$buyBlock$18$rustalkeranomalyArmory(item, view);
                }
            });
            text5.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.Armory$$ExternalSyntheticLambda8
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    Armory.this.m34lambda$buyBlock$19$rustalkeranomalyArmory(item, view);
                }
            });
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
            layoutParams.rightMargin = U(8.0f);
            linearLayout2.addView(linearLayout3, layoutParams);
        } else {
            z = startsWith;
            z2 = z4;
            z3 = z5;
        }
        boolean z6 = balance >= 0 && j > balance;
        if (z2) {
            buyButton.setText("УЖЕ НАДЕТ");
            buyButton.setAlpha(0.6f);
            buyButton.setEnabled(false);
        } else if (z6) {
            if (z3) {
                str = "ПОПОЛНИТЬ";
            } else {
                str = z ? "ПОПОЛНИТЬ И НАДЕТЬ" : item.merc >= 0 ? "ПОПОЛНИТЬ И НАНЯТЬ" : "ПОПОЛНИТЬ И КУПИТЬ";
            }
            buyButton.setText(str);
            buyButton.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.Armory$$ExternalSyntheticLambda9
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    Armory.this.m35lambda$buyBlock$20$rustalkeranomalyArmory(item, view);
                }
            });
        } else {
            String str4 = item.merc >= 0 ? "НАНЯТЬ" : "КУПИТЬ";
            if (z) {
                str4 = "НАДЕТЬ НАВСЕГДА";
            } else if (z3 && (i = this.qty) > 1) {
                str4 = str4 + " ×" + i + " · " + ShopPage.fmt(j);
            }
            buyButton.setText(str4);
            buyButton.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.Armory$$ExternalSyntheticLambda10
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    Armory.this.m36lambda$buyBlock$21$rustalkeranomalyArmory(item, buyButton, view);
                }
            });
        }
        linearLayout2.addView(buyButton, new LinearLayout.LayoutParams(0, -2, 1.0f));
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams2.topMargin = U(6.0f);
        this.right.addView(linearLayout2, layoutParams2);
        String str5 = "";
        if (z2) {
            str2 = "Этот рюкзак у вас уже есть";
        } else if (balance < 0) {
            str2 = "Нет связи с магазином — баланс обновится сам";
        } else if (z6) {
            long j2 = j - balance;
            int rubFor = this.host.rubFor(j2);
            String fmt = ShopPage.fmt(j2);
            if (rubFor > 0) {
                str3 = " — пополнение от " + rubFor + " ₽";
            } else {
                str3 = "";
            }
            str2 = "Не хватает " + fmt + str3;
        } else {
            str2 = deliveryNote(item) + " · останется " + ShopPage.fmt(balance - j);
        }
        String download = z2 ? null : this.host.download(item.s);
        if (download != null) {
            if (z6) {
                str5 = "\n" + str2;
            }
            str2 = "Перед покупкой скачается модель · " + download + str5;
        }
        if (z && !z2 && this.host.bagKg() > 0) {
            str2 = "Ваш рюкзак засчитан — платите только разницу";
        }
        TextView text6 = text(str2, 11.5f, z6 ? -1930944 : -6581633, false);
        text6.setGravity(17);
        text6.setMaxLines(2);
        LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams3.topMargin = U(4.0f);
        this.right.addView(text6, layoutParams3);
    }

    /* renamed from: lambda$buyBlock$18$ru-stalker-anomaly-Armory, reason: not valid java name */
    /* synthetic */ void m33lambda$buyBlock$18$rustalkeranomalyArmory(ShopPage.Item item, View view) {
        int i = this.qty;
        if (i > 1) {
            this.qty = i - 1;
            showRight(item);
        }
    }

    /* renamed from: lambda$buyBlock$19$ru-stalker-anomaly-Armory, reason: not valid java name */
    /* synthetic */ void m34lambda$buyBlock$19$rustalkeranomalyArmory(ShopPage.Item item, View view) {
        if (this.qty < Math.min(10, item.maxQty)) {
            this.qty++;
            showRight(item);
        }
    }

    /* renamed from: lambda$buyBlock$20$ru-stalker-anomaly-Armory, reason: not valid java name */
    /* synthetic */ void m35lambda$buyBlock$20$rustalkeranomalyArmory(ShopPage.Item item, View view) {
        this.host.topupFor(item, this.qty);
    }

    /* renamed from: lambda$buyBlock$21$ru-stalker-anomaly-Armory, reason: not valid java name */
    /* synthetic */ void m36lambda$buyBlock$21$rustalkeranomalyArmory(ShopPage.Item item, TextView textView, View view) {
        this.host.buy(item, this.qty, textView);
    }

    private static boolean isOffer(ShopPage.Item item) {
        if (item != null) {
            return item.offer != null || item.merc >= 0;
        }
        return false;
    }

    private static boolean sameEntry(ShopPage.Item item, ShopPage.Item item2) {
        if (item.merc >= 0 || item2.merc >= 0) {
            return item.merc == item2.merc;
        }
        return item.s.equals(item2.s);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static int accent(ShopPage.Item item) {
        if (item.merc >= 0) {
            return -1748163;
        }
        if (item.offer != null) {
            if (item.offer.kind == 0) {
                return -538528;
            }
            return item.offer.kind == 2 ? -7420417 : -12597056;
        }
        return ShopPage.TIER_COLOR[item.tier];
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String tagOf(ShopPage.Item item) {
        String str;
        if (item.merc >= 0) {
            return "НАЁМНИК";
        }
        if (item.offer != null) {
            int discount = item.offer.discount();
            String label = item.offer.label();
            if (discount > 0) {
                str = "  ·  −" + discount + "%";
            } else {
                str = "";
            }
            return label + str;
        }
        return ShopPage.TIER_NAME[item.tier].toUpperCase(Locale.ROOT);
    }

    private String chipNote() {
        int i = this.cat;
        if (i == CAT_KITS) {
            return "Готовые комплекты со скидкой — сразу в рюкзак";
        }
        if (i == CAT_SERVICES) {
            return "Ремонт, лечение, тайники и мир с группировками";
        }
        if (i == CAT_MERCS) {
            return "Отряд за жетоны: идут за вами и бьют ваших врагов";
        }
        return "Навсегда · во всех сохранениях";
    }

    private ShopPage.Item offerEntry(ShopHome.Offer offer) {
        ShopPage.Item offerItem = this.host.offerItem(offer);
        offerItem.offer = offer;
        offerItem.old = offer.old;
        offerItem.art = ShopHome.bmp(this.ctx, offer.art);
        if (offerItem.desc == null) {
            offerItem.desc = "";
        }
        return offerItem;
    }

    private void mercEntries(List<ShopPage.Item> list) {
        MercPanel merc = this.host.merc();
        if (merc == null) {
            return;
        }
        List<MercPanel.Type> typeList = merc.typeList();
        List<MercPanel.Weapon> weaponList = merc.weaponList();
        if (typeList.isEmpty() || weaponList.isEmpty()) {
            return;
        }
        int i = this.mercWeapon;
        if (i < 0 || i >= weaponList.size()) {
            this.mercWeapon = Math.max(0, Math.min(weaponList.size() - 1, merc.defaultWeapon()));
        }
        MercPanel.Weapon weapon = weaponList.get(this.mercWeapon);
        for (int i2 = 0; i2 < typeList.size(); i2++) {
            MercPanel.Type type = typeList.get(i2);
            ShopPage.Item item = new ShopPage.Item();
            item.s = "merc:" + type.id + ":" + weapon.id;
            item.name = type.name;
            item.desc = type.desc == null ? "" : type.desc;
            item.price = type.price + weapon.price;
            item.maxQty = Math.max(1, merc.maxQty());
            item.cat = -1;
            item.merc = i2;
            item.art = MercPanel.portrait(this.ctx, MercPanel.artIndex(type.id));
            item.actorVisual = MercPanel.visualFor(type.id);
            item.buyLabel = type.name + " · " + merc.weaponLabel(weapon);
            list.add(item);
        }
    }

    private void fillOffer(ShopPage.Item item) {
        int accent = accent(item);
        TextView text = text(tagOf(item), 10.5f, accent, true);
        text.setLetterSpacing(0.14f);
        text.setShadowLayer(U(10.0f), 0.0f, 0.0f, SettingsWidgets.alpha(accent, 0.5f));
        this.right.addView(text);
        TextView text2 = text(item.name.toUpperCase(Locale.ROOT), 26.0f, -2854, true);
        text2.setLetterSpacing(0.03f);
        text2.setMaxLines(2);
        text2.setEllipsize(TextUtils.TruncateAt.END);
        text2.setLineSpacing(0.0f, 0.92f);
        text2.setShadowLayer(U(8.0f), 0.0f, U(2.0f), -436207616);
        this.right.addView(text2);
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(0);
        MercPanel merc = this.host.merc();
        if (item.merc >= 0 && merc != null) {
            linearLayout.addView(proof("До " + merc.maxAlive() + " бойцов в отряде"));
        } else if (item.offer != null && item.old > item.price) {
            linearLayout.addView(proof("Выгода " + ShopPage.fmt(item.old - item.price) + " " + ShopPage.plural(item.old - item.price, "жетон", "жетона", "жетонов")));
        }
        if (linearLayout.getChildCount() > 0) {
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
            layoutParams.topMargin = U(5.0f);
            this.right.addView(linearLayout, layoutParams);
        }
        if (!item.desc.isEmpty()) {
            TextView text3 = text(item.desc, 12.0f, -2699850, false);
            text3.setBackground(card());
            text3.setPadding(U(10.0f), U(8.0f), U(10.0f), U(8.0f));
            text3.setLineSpacing(0.0f, 1.05f);
            LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, -2);
            layoutParams2.topMargin = U(8.0f);
            this.right.addView(text3, layoutParams2);
        }
        if (item.offer != null && item.offer.kind == 0) {
            kitContents(item.offer);
        }
        if (item.merc < 0 || merc == null) {
            return;
        }
        mercDetails(item, merc);
    }

    private void kitContents(ShopHome.Offer offer) {
        TextView text = text("СОСТАВ", 11.5f, -4213604, true);
        text.setLetterSpacing(0.12f);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        layoutParams.topMargin = U(10.0f);
        layoutParams.bottomMargin = U(4.0f);
        this.right.addView(text, layoutParams);
        for (int i = 0; i < offer.itemS.size(); i++) {
            final ShopPage.Item item = this.host.item(offer.itemS.get(i));
            if (item != null) {
                int intValue = offer.itemN.get(i).intValue();
                LinearLayout linearLayout = new LinearLayout(this.ctx);
                linearLayout.setOrientation(0);
                linearLayout.setGravity(16);
                linearLayout.setBackground(card());
                linearLayout.setPadding(U(6.0f), 0, U(10.0f), 0);
                linearLayout.addView(new IconView(this.ctx, item), new LinearLayout.LayoutParams(U(44.0f), U(34.0f)));
                TextView text2 = text(item.name, 12.0f, -1844798, true);
                text2.setSingleLine(true);
                text2.setEllipsize(TextUtils.TruncateAt.END);
                text2.setPadding(U(6.0f), 0, U(4.0f), 0);
                text2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.Armory$$ExternalSyntheticLambda1
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        Armory.this.m37lambda$kitContents$22$rustalkeranomalyArmory(item, view);
                    }
                });
                linearLayout.addView(text2, new LinearLayout.LayoutParams(0, -2, 1.0f));
                linearLayout.addView(text("×" + intValue, 13.0f, -18822, true));
                LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, U(40.0f));
                layoutParams2.bottomMargin = U(4.0f);
                this.right.addView(linearLayout, layoutParams2);
            }
        }
    }

    /* renamed from: lambda$kitContents$22$ru-stalker-anomaly-Armory, reason: not valid java name */
    /* synthetic */ void m37lambda$kitContents$22$rustalkeranomalyArmory(ShopPage.Item item, View view) {
        openItem(item);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r10v1 */
    /* JADX WARN: Type inference failed for: r10v2, types: [boolean, int] */
    /* JADX WARN: Type inference failed for: r10v4 */
    /* JADX WARN: Type inference failed for: r11v1 */
    /* JADX WARN: Type inference failed for: r11v2, types: [boolean, int] */
    /* JADX WARN: Type inference failed for: r11v4 */
    private void mercDetails(ShopPage.Item item, MercPanel mercPanel) {
        ?? r10;
        int i;
        ?? r11;
        String str;
        MercPanel.Type type = item.merc < mercPanel.typeList().size() ? mercPanel.typeList().get(item.merc) : null;
        int i2 = -1748163;
        int i3 = 5;
        int i4 = 1;
        if (type != null) {
            LinearLayout linearLayout = new LinearLayout(this.ctx);
            linearLayout.setOrientation(1);
            linearLayout.setBackground(card());
            linearLayout.setPadding(U(10.0f), U(8.0f), U(10.0f), U(6.0f));
            TextView text = text("БОЕЦ", 11.5f, -4213604, true);
            text.setLetterSpacing(0.12f);
            linearLayout.addView(text);
            String[] strArr = {"Меткость", "Живучесть"};
            int[] iArr = {type.aim, type.hp};
            int i5 = 0;
            while (i5 < 2) {
                int max = Math.max(i4, Math.min(i3, iArr[i5]));
                LinearLayout linearLayout2 = linearLayout;
                linearLayout2.addView(new StatLine(this.ctx, new ShopPage.Row(strArr[i5], max + " из 5", max / 5.0f, i2), -1.0f, -1748163), new LinearLayout.LayoutParams(-1, U(21.0f)));
                i5++;
                i4 = 1;
                linearLayout = linearLayout2;
                i2 = -1748163;
                i3 = 5;
            }
            r10 = i4;
            r11 = 0;
            i = -2;
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
            layoutParams.topMargin = U(8.0f);
            this.right.addView(linearLayout, layoutParams);
        } else {
            r10 = 1;
            i = -2;
            r11 = 0;
        }
        TextView text2 = text("ОРУЖИЕ", 11.5f, -4213604, r10);
        text2.setLetterSpacing(0.12f);
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(i, i);
        layoutParams2.topMargin = U(10.0f);
        float f = 4.0f;
        layoutParams2.bottomMargin = U(4.0f);
        this.right.addView(text2, layoutParams2);
        List<MercPanel.Weapon> weaponList = mercPanel.weaponList();
        final int i6 = r11;
        while (i6 < weaponList.size()) {
            MercPanel.Weapon weapon = weaponList.get(i6);
            boolean z = i6 == this.mercWeapon ? r10 : r11;
            LinearLayout linearLayout3 = new LinearLayout(this.ctx);
            linearLayout3.setOrientation(r11);
            linearLayout3.setGravity(16);
            GradientDrawable card = card();
            if (z) {
                card.setColor(SettingsWidgets.alpha(-1748163, 0.18f));
                card.setStroke(Math.max((int) r10, U(1.0f)), SettingsWidgets.alpha(-1748163, 0.85f));
            }
            linearLayout3.setBackground(card);
            linearLayout3.setPadding(U(6.0f), r11, U(10.0f), r11);
            ShopPage.Item item2 = this.host.item(weapon.section);
            if (item2 != null) {
                linearLayout3.addView(new IconView(this.ctx, item2), new LinearLayout.LayoutParams(U(44.0f), U(34.0f)));
            }
            LinearLayout linearLayout4 = new LinearLayout(this.ctx);
            linearLayout4.setOrientation(r10);
            linearLayout4.setPadding(U(6.0f), r11, U(f), r11);
            TextView text3 = text(mercPanel.weaponLabel(weapon), 12.0f, z ? -2854 : -1844798, r10);
            text3.setSingleLine(r10);
            text3.setEllipsize(TextUtils.TruncateAt.END);
            linearLayout4.addView(text3);
            linearLayout4.addView(text("урон " + Math.max((int) r10, Math.min(5, weapon.dmg)) + " из 5 · дальность " + Math.max((int) r10, Math.min(5, weapon.range)) + " из 5", 10.5f, -6581633, r11));
            linearLayout3.addView(linearLayout4, new LinearLayout.LayoutParams(r11, -2, 1.0f));
            if (weapon.price > 0) {
                str = "+" + ShopPage.fmt(weapon.price);
            } else {
                str = "входит";
            }
            linearLayout3.addView(text(str, 12.5f, z ? -18822 : -4608366, r10));
            linearLayout3.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.Armory$$ExternalSyntheticLambda31
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    Armory.this.m40lambda$mercDetails$23$rustalkeranomalyArmory(i6, view);
                }
            });
            LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-1, U(44.0f));
            layoutParams3.bottomMargin = U(4.0f);
            this.right.addView(linearLayout3, layoutParams3);
            i6++;
            f = 4.0f;
        }
    }

    /* renamed from: lambda$mercDetails$23$ru-stalker-anomaly-Armory, reason: not valid java name */
    /* synthetic */ void m40lambda$mercDetails$23$rustalkeranomalyArmory(int i, View view) {
        if (this.mercWeapon == i) {
            return;
        }
        this.mercWeapon = i;
        refresh(false);
    }

    private static String stackLabel(ShopPage.Item item) {
        return item.merc >= 0 ? "Цена за бойца" : item.offer != null ? "Цена за набор" : "Цена за штуку";
    }

    private String deliveryNote(ShopPage.Item item) {
        return item.merc >= 0 ? this.host.inGame() ? "Прибудут через пару секунд" : "Прибудут, когда вы войдёте в игру" : item.s.startsWith("svc:") ? this.host.inGame() ? "Сработает сразу" : "Сработает, когда вы войдёте в игру" : this.host.inGame() ? "Сразу в рюкзак" : "Придёт в рюкзак при входе в игру";
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void drawArtCell(Canvas canvas, Bitmap bitmap, RectF rectF) {
        if (bitmap == null || bitmap.getWidth() <= 0 || bitmap.getHeight() <= 0 || rectF.width() < 1.0f || rectF.height() < 1.0f) {
            return;
        }
        float max = Math.max(rectF.width() / bitmap.getWidth(), rectF.height() / bitmap.getHeight());
        float width = rectF.width() / max;
        float height = rectF.height() / max;
        float width2 = (bitmap.getWidth() - width) / 2.0f;
        float height2 = (bitmap.getHeight() - height) * 0.3f;
        Rect rect = new Rect(Math.round(width2), Math.round(height2), Math.round(width2 + width), Math.round(height2 + height));
        canvas.save();
        Path path = new Path();
        path.addRoundRect(rectF, U(4.0f), U(4.0f), Path.Direction.CW);
        canvas.clipPath(path);
        canvas.drawBitmap(bitmap, rect, rectF, this.paint);
        canvas.restore();
    }

    private void updateKit() {
        this.kitBar.removeAllViews();
        this.kitItems.clear();
        int bundleOff = this.host.bundleOff();
        ShopPage.Item item = this.cur;
        if (bundleOff <= 0 || item == null || item.s.startsWith("pack:") || ((item.cat != 0 && item.cat != 2 && item.cat != 7) || item.s.contains(":"))) {
            this.kitBar.setVisibility(8);
            return;
        }
        ArrayList arrayList = new ArrayList();
        this.kitItems.add(item);
        arrayList.add(new int[]{1});
        if (item.cat == 0) {
            String str = item.str("ammo_class");
            if (str != null) {
                String[] split = str.split(",");
                int length = split.length;
                int i = 0;
                while (true) {
                    if (i >= length) {
                        break;
                    }
                    ShopPage.Item item2 = this.host.item(split[i].trim());
                    if (item2 != null) {
                        this.kitItems.add(item2);
                        arrayList.add(new int[]{Math.min(3, item2.maxQty)});
                        break;
                    }
                    i++;
                }
            }
            addKit(arrayList, new String[]{"medkit_army", "medkit"}, 3);
        } else if (item.cat == 2) {
            addKit(arrayList, new String[]{"medkit_army", "medkit"}, 3);
            addKit(arrayList, new String[]{"antirad"}, 3);
        } else {
            addKit(arrayList, new String[]{"antirad"}, 5);
            addKit(arrayList, new String[]{"medkit_army", "medkit"}, 2);
        }
        if (this.kitItems.size() < 2) {
            this.kitBar.setVisibility(8);
            return;
        }
        this.kitQty = new int[this.kitItems.size()];
        int i2 = 0;
        final int i3 = 0;
        for (int i4 = 0; i4 < this.kitItems.size(); i4++) {
            this.kitQty[i4] = arrayList.get(i4)[0];
            i2 += this.kitItems.get(i4).price * this.kitQty[i4];
            i3 += Math.max(1, (this.kitItems.get(i4).price * (100 - bundleOff)) / CAT_BAGS) * this.kitQty[i4];
        }
        this.kitBar.setPadding(U(10.0f), 0, U(8.0f), 0);
        TextView text = text("КОМПЛЕКТ\n−" + bundleOff + "%", 12.0f, ShopPage.TIER_COLOR[item.tier], true);
        text.setLetterSpacing(0.08f);
        text.setLineSpacing(0.0f, 0.95f);
        this.kitBar.addView(text, new LinearLayout.LayoutParams(U(78.0f), -2));
        int i5 = 0;
        while (i5 < this.kitItems.size()) {
            if (i5 > 0) {
                this.kitBar.addView(text("+", 18.0f, -7699856, true));
            }
            IconView iconView = new IconView(this.ctx, this.kitItems.get(i5));
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(U(i5 == 0 ? 74.0f : 46.0f), U(44.0f));
            layoutParams.leftMargin = U(4.0f);
            layoutParams.rightMargin = U(2.0f);
            this.kitBar.addView(iconView, layoutParams);
            int i6 = this.kitQty[i5];
            if (i6 > 1) {
                this.kitBar.addView(text("×" + i6, 12.0f, -2239555, true));
            }
            i5++;
        }
        this.kitBar.addView(new View(this.ctx), new LinearLayout.LayoutParams(0, 1, 1.0f));
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        linearLayout.setGravity(8388613);
        TextView text2 = text(ShopPage.fmt(i2), 12.5f, -7699856, true);
        SpannableStringBuilder spannableStringBuilder = new SpannableStringBuilder(text2.getText());
        spannableStringBuilder.setSpan(new StrikethroughSpan(), 0, spannableStringBuilder.length(), 33);
        text2.setText(spannableStringBuilder);
        linearLayout.addView(text2);
        linearLayout.addView(text(ShopPage.fmt(i3), 16.0f, -20626, true));
        this.kitBar.addView(linearLayout);
        final TextView buyButton = ShopHome.buyButton(this.ctx);
        buyButton.setText("ВЗЯТЬ");
        buyButton.setTextSize(0, U(14.0f));
        buyButton.setMinHeight(U(38.0f));
        buyButton.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.Armory$$ExternalSyntheticLambda34
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                Armory.this.m59lambda$updateKit$24$rustalkeranomalyArmory(i3, buyButton, view);
            }
        });
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(U(92.0f), U(40.0f));
        layoutParams2.leftMargin = U(10.0f);
        this.kitBar.addView(buyButton, layoutParams2);
        this.kitBar.setVisibility(0);
    }

    /* renamed from: lambda$updateKit$24$ru-stalker-anomaly-Armory, reason: not valid java name */
    /* synthetic */ void m59lambda$updateKit$24$rustalkeranomalyArmory(int i, TextView textView, View view) {
        long balance = this.host.balance();
        if (balance >= 0 && i > balance) {
            this.host.topupFor(null, 0);
        } else {
            this.host.buyBundle(new ArrayList(this.kitItems), (int[]) this.kitQty.clone(), i, textView);
        }
    }

    private void addKit(List<int[]> list, String[] strArr, int i) {
        for (String str : strArr) {
            ShopPage.Item item = this.host.item(str);
            if (item != null && !contains(this.kitItems, item)) {
                this.kitItems.add(item);
                list.add(new int[]{Math.min(i, item.maxQty)});
                return;
            }
        }
    }

    private void setHomeMode(boolean z) {
        if (this.w == 0 || this.pH == 0) {
            this.homeMode = z;
            return;
        }
        if (z == this.homeMode) {
            return;
        }
        this.homeMode = z;
        int U = U(100.0f);
        int U2 = U(8.0f);
        int i = this.pH;
        if (z) {
            i = (i - U) - U2;
        }
        set(this.left, this.pM, this.pTop, this.pLw, i);
        LinearLayout linearLayout = this.right;
        int i2 = this.w - this.pM;
        int i3 = this.pRw;
        set(linearLayout, i2 - i3, this.pTop, i3, i);
        LinearLayout linearLayout2 = this.homeCats;
        int i4 = this.pM;
        set(linearLayout2, i4, this.pTop + i + U2, this.w - (i4 * 2), U);
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(this.pSr - this.pSl, -2);
        layoutParams.leftMargin = this.pSl;
        layoutParams.topMargin = this.pTop + U(6.0f);
        this.homeTitle.setLayoutParams(layoutParams);
        FrameLayout.LayoutParams layoutParams2 = new FrameLayout.LayoutParams(this.pSr - this.pSl, -2);
        layoutParams2.leftMargin = this.pSl;
        layoutParams2.topMargin = Math.min(Math.round(this.stage.pedY + U(24.0f)), ((this.pTop + i) + U2) - U(50.0f));
        this.homeAction.setLayoutParams(layoutParams2);
        int i5 = this.pTop;
        this.actorTop = z ? i5 + U(56.0f) : i5 - U(4.0f);
        int max = Math.max(U(100.0f), Math.round(this.stage.pedY + U(40.0f)) - this.actorTop);
        this.actorH = max;
        if (!this.modelItem) {
            set(this.modelBox, this.boxL, this.actorTop, this.boxW_, max);
        }
        set(this.iconStage, this.boxL, this.actorTop, this.boxW_, this.actorH);
        if (z) {
            this.spinHint.setVisibility(8);
        }
        this.homeTitle.setVisibility(z ? 0 : 8);
        this.homeAction.setVisibility(z ? 0 : 8);
        this.homeCats.setVisibility(z ? 0 : 8);
        this.chipScroll.setVisibility(z ? 8 : 0);
        if (z) {
            this.kitBar.setVisibility(8);
        }
    }

    private ShopPage.Item pickTop() {
        String hit = this.host.hit();
        ShopPage.Item item = null;
        ShopPage.Item item2 = hit == null ? null : this.host.item(hit);
        if (item2 != null) {
            return item2;
        }
        int i = -1;
        ShopPage.Item item3 = null;
        ShopPage.Item item4 = null;
        for (String str : this.host.popular()) {
            ShopPage.Item item5 = this.host.item(str);
            if (item5 != null && (item5.cat == 0 || item5.cat == 2)) {
                if (item5.tier >= 2) {
                    if (item4 == null) {
                        item4 = item5;
                    }
                    int pop = this.host.pop(str);
                    if (pop > i) {
                        i = pop;
                        item3 = item5;
                    }
                }
            }
        }
        if (item3 != null && i >= 3) {
            return item3;
        }
        if (item4 != null) {
            return item4;
        }
        for (ShopPage.Item item6 : this.host.items()) {
            if (item6.cat == 0 || item6.cat == 2) {
                if (item == null || item6.price > item.price) {
                    item = item6;
                }
            }
        }
        return item;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Removed duplicated region for block: B:161:0x07db  */
    /* JADX WARN: Removed duplicated region for block: B:163:0x07e5  */
    /* JADX WARN: Removed duplicated region for block: B:166:0x087a  */
    /* JADX WARN: Removed duplicated region for block: B:170:0x0883  */
    /* JADX WARN: Removed duplicated region for block: B:171:0x07dd  */
    /* JADX WARN: Removed duplicated region for block: B:80:0x03b9  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private void showHome(boolean r24) {
        /*
            Method dump skipped, instructions count: 2262
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.anomaly.Armory.showHome(boolean):void");
    }

    /* renamed from: lambda$showHome$25$ru-stalker-anomaly-Armory, reason: not valid java name */
    /* synthetic */ int m44lambda$showHome$25$rustalkeranomalyArmory(ShopPage.Item item, ShopPage.Item item2) {
        return Integer.compare(this.host.pop(item2.s), this.host.pop(item.s));
    }

    static /* synthetic */ int lambda$showHome$26(ShopPage.Item item, ShopPage.Item item2) {
        int i;
        int i2;
        if (item.tier != item2.tier) {
            i = item2.tier;
            i2 = item.tier;
        } else {
            i = item2.price;
            i2 = item.price;
        }
        return Integer.compare(i, i2);
    }

    /* renamed from: lambda$showHome$27$ru-stalker-anomaly-Armory, reason: not valid java name */
    /* synthetic */ void m45lambda$showHome$27$rustalkeranomalyArmory(ShopPage.Item item, View view) {
        openItem(item);
    }

    /* renamed from: lambda$showHome$28$ru-stalker-anomaly-Armory, reason: not valid java name */
    /* synthetic */ void m46lambda$showHome$28$rustalkeranomalyArmory(ShopPage.Item item, TextView textView, View view) {
        long balance = this.host.balance();
        if (balance < 0 || item.price <= balance) {
            this.host.buy(item, 1, textView);
        } else {
            this.host.topupFor(item, 1);
        }
    }

    /* renamed from: lambda$showHome$29$ru-stalker-anomaly-Armory, reason: not valid java name */
    /* synthetic */ void m47lambda$showHome$29$rustalkeranomalyArmory(ShopPage.Item item, View view) {
        openItem(item);
    }

    /* renamed from: lambda$showHome$30$ru-stalker-anomaly-Armory, reason: not valid java name */
    /* synthetic */ void m48lambda$showHome$30$rustalkeranomalyArmory(ShopPage.Item item, View view) {
        if (this.homeMode) {
            openItem(item);
        }
    }

    /* renamed from: lambda$showHome$31$ru-stalker-anomaly-Armory, reason: not valid java name */
    /* synthetic */ void m49lambda$showHome$31$rustalkeranomalyArmory(View view) {
        this.host.history();
    }

    /* renamed from: lambda$showHome$32$ru-stalker-anomaly-Armory, reason: not valid java name */
    /* synthetic */ void m50lambda$showHome$32$rustalkeranomalyArmory(View view) {
        this.host.topupFor(null, 0);
    }

    /* renamed from: lambda$showHome$33$ru-stalker-anomaly-Armory, reason: not valid java name */
    /* synthetic */ void m51lambda$showHome$33$rustalkeranomalyArmory(int i, View view) {
        this.host.payPack(i);
    }

    /* renamed from: lambda$showHome$34$ru-stalker-anomaly-Armory, reason: not valid java name */
    /* synthetic */ void m52lambda$showHome$34$rustalkeranomalyArmory(View view) {
        this.host.topupFor(null, 0);
    }

    /* renamed from: lambda$showHome$35$ru-stalker-anomaly-Armory, reason: not valid java name */
    /* synthetic */ void m53lambda$showHome$35$rustalkeranomalyArmory(View view) {
        openCat(CAT_BAGS);
    }

    /* renamed from: lambda$showHome$36$ru-stalker-anomaly-Armory, reason: not valid java name */
    /* synthetic */ void m54lambda$showHome$36$rustalkeranomalyArmory(int i, View view) {
        openCat(i);
    }

    private final class PackTile extends View {
        private final Bitmap art;
        private final String badge;
        private final boolean hot;
        private final int[] pk;
        private final boolean sel;
        private final TextPaint tp;

        PackTile(Context context, int[] iArr, int i, String str, boolean z, boolean z2) {
            super(context);
            this.tp = new TextPaint(1);
            this.pk = iArr;
            this.badge = str;
            this.sel = z;
            this.hot = z2;
            this.art = ShopHome.bmp(context, "sh_pack" + Math.max(1, Math.min(4, i)));
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            int width = getWidth();
            int height = getHeight();
            Paint paint = new Paint(1);
            RectF rectF = new RectF(Armory.this.U(1.0f), Armory.this.U(8.0f), width - Armory.this.U(1.0f), height - Armory.this.U(1.0f));
            paint.setColor(268435455);
            canvas.drawRoundRect(rectF, Armory.this.U(5.0f), Armory.this.U(5.0f), paint);
            paint.setStyle(Paint.Style.STROKE);
            paint.setStrokeWidth(this.sel ? Armory.this.U(2.0f) : Math.max(1, Armory.this.U(1.0f)));
            paint.setColor(this.sel ? -1930944 : 620756991);
            canvas.drawRoundRect(rectF, Armory.this.U(5.0f), Armory.this.U(5.0f), paint);
            paint.setStyle(Paint.Style.FILL);
            if (this.art != null) {
                float U = Armory.this.U(40.0f);
                float f = width / 2.0f;
                float f2 = U / 2.0f;
                canvas.drawBitmap(this.art, (Rect) null, new RectF(f - f2, Armory.this.U(12.0f), f + f2, Armory.this.U(12.0f) + U), Armory.this.paint);
            }
            this.tp.setTypeface(SettingsWidgets.COND);
            this.tp.setTextAlign(Paint.Align.CENTER);
            this.tp.setTextSize(Armory.this.U(14.0f));
            this.tp.setColor(-3633);
            float f3 = width / 2.0f;
            canvas.drawText(ShopPage.fmt(this.pk[0]) + " ₽", f3, Armory.this.U(70.0f), this.tp);
            this.tp.setTextSize((float) Armory.this.U(12.0f));
            this.tp.setColor(-20626);
            canvas.drawText(ShopPage.fmt((long) this.pk[1]), ((float) Armory.this.U(6.0f)) + f3, (float) Armory.this.U(87.0f), this.tp);
            ShopPage.drawToken(canvas, paint, (f3 - (this.tp.measureText(ShopPage.fmt(this.pk[1])) / 2.0f)) - Armory.this.U(4.0f), Armory.this.U(83.0f), Armory.this.U(5.5f));
            this.tp.setTextSize(Armory.this.U(9.0f));
            float measureText = this.tp.measureText(this.badge) + Armory.this.U(10.0f);
            paint.setColor(this.hot ? -4050401 : -1469620);
            float f4 = measureText / 2.0f;
            canvas.drawRoundRect(new RectF(f3 - f4, 0.0f, f4 + f3, Armory.this.U(14.0f)), Armory.this.U(3.0f), Armory.this.U(3.0f), paint);
            this.tp.setColor(this.hot ? -1 : -14871547);
            canvas.drawText(this.badge, f3, Armory.this.U(10.5f), this.tp);
        }
    }

    private static String visualOf(ShopPage.Item item) {
        if (item == null) {
            return null;
        }
        if (item.merc >= 0) {
            return item.actorVisual;
        }
        String str = (item.cat != 2 || item.actorVisual == null || item.actorVisual.isEmpty()) ? item.visual : item.actorVisual;
        if (str == null || str.isEmpty()) {
            return null;
        }
        return str;
    }

    private boolean bigPhone() {
        try {
            ActivityManager activityManager = (ActivityManager) this.ctx.getSystemService("activity");
            ActivityManager.MemoryInfo memoryInfo = new ActivityManager.MemoryInfo();
            activityManager.getMemoryInfo(memoryInfo);
            if (memoryInfo.totalMem >= 7516192768L) {
                return !memoryInfo.lowMemory;
            }
            return false;
        } catch (Throwable unused) {
            return false;
        }
    }

    private boolean can3d() {
        if (this.host.inGame()) {
            Log.i("shop3d", "no 3d: in game");
            return false;
        }
        if (!SkinViewNative.OK) {
            Log.i("shop3d", "no 3d: library");
            return false;
        }
        File gameDir = this.host.gameDir();
        if (gameDir == null || !gameDir.isDirectory()) {
            Log.i("shop3d", "no 3d: game dir " + String.valueOf(gameDir));
            return false;
        }
        try {
            ActivityManager activityManager = (ActivityManager) this.ctx.getSystemService("activity");
            ActivityManager.MemoryInfo memoryInfo = new ActivityManager.MemoryInfo();
            activityManager.getMemoryInfo(memoryInfo);
            if (!activityManager.isLowRamDevice() && memoryInfo.totalMem >= 3221225472L && !memoryInfo.lowMemory) {
                return true;
            }
            Log.i("shop3d", "no 3d: memory total=" + (memoryInfo.totalMem >> 20) + " low=" + memoryInfo.lowMemory);
            return false;
        } catch (Throwable unused) {
            return true;
        }
    }

    private void showModel(ShopPage.Item item) {
        this.ui.removeCallbacks(this.modelTimeout);
        boolean z = false;
        this.modelShown = false;
        this.iconStage.animate().cancel();
        this.iconStage.setAlpha(1.0f);
        this.spinHint.setVisibility(8);
        final String visualOf = visualOf(item);
        this.modelVisual = visualOf;
        if (visualOf == null || !can3d()) {
            releaseModel();
            this.modelVisual = null;
            return;
        }
        try {
            if (this.model == null) {
                Context context = this.ctx;
                final Host host = this.host;
                Objects.requireNonNull(host);
                ModelView modelView = new ModelView(context, (Supplier<File>) new Supplier() { // from class: ru.stalker.anomaly.Armory$$ExternalSyntheticLambda35
                    @Override // java.util.function.Supplier
                    public final Object get() {
                        return Armory.Host.this.gameDir();
                    }
                });
                this.model = modelView;
                if (!modelView.supported()) {
                    this.model = null;
                    return;
                }
                this.model.transparent = true;
                this.model.fps = 60;
                this.model.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.Armory$$ExternalSyntheticLambda36
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        Armory.this.m55lambda$showModel$37$rustalkeranomalyArmory(view);
                    }
                });
                this.modelBox.addView(this.model, new FrameLayout.LayoutParams(-1, -1));
            }
            final ModelView modelView2 = this.model;
            modelView2.setAlpha(0.0f);
            if (item.cat != 2 && item.merc < 0) {
                z = true;
            }
            modelView2.item = z;
            if (this.modelItem != modelView2.item && this.boxW_ > 0) {
                boolean z2 = modelView2.item;
                this.modelItem = z2;
                set(this.modelBox, this.boxL, z2 ? this.itemTop : this.actorTop, this.boxW_, z2 ? this.itemH : this.actorH);
            }
            modelView2.setAccent(accent(item));
            modelView2.setListener(new ModelView.Listener() { // from class: ru.stalker.anomaly.Armory$$ExternalSyntheticLambda37
                @Override // ru.stalker.anomaly.ModelView.Listener
                public final void shown(String str) {
                    Armory.this.m56lambda$showModel$38$rustalkeranomalyArmory(modelView2, visualOf, str);
                }
            });
            modelView2.show(visualOf);
            this.ui.postDelayed(this.modelTimeout, 20000L);
        } catch (Throwable unused) {
            dropModel();
        }
    }

    /* renamed from: lambda$showModel$37$ru-stalker-anomaly-Armory, reason: not valid java name */
    /* synthetic */ void m55lambda$showModel$37$rustalkeranomalyArmory(View view) {
        ShopPage.Item item;
        if (!this.homeMode || (item = this.homeTop) == null) {
            return;
        }
        openItem(item);
    }

    /* renamed from: lambda$showModel$38$ru-stalker-anomaly-Armory, reason: not valid java name */
    /* synthetic */ void m56lambda$showModel$38$rustalkeranomalyArmory(ModelView modelView, String str, String str2) {
        if (modelView != this.model) {
            return;
        }
        if (str2 != null) {
            Log.i("shop3d", "no 3d: " + str2 + " (" + str + ")");
            dropModel();
            return;
        }
        this.ui.removeCallbacks(this.modelTimeout);
        this.modelShown = true;
        modelView.animate().alpha(1.0f).setDuration(380L).start();
        this.iconStage.animate().alpha(0.0f).setDuration(300L).start();
        if (this.homeMode) {
            return;
        }
        this.spinHint.setVisibility(0);
    }

    private void dropModel() {
        if (this.modelShown) {
            return;
        }
        releaseModel();
        this.modelVisual = null;
        this.iconStage.animate().cancel();
        this.iconStage.setAlpha(1.0f);
        this.spinHint.setVisibility(8);
    }

    private void releaseModel() {
        ModelView modelView = this.model;
        this.model = null;
        this.modelShown = false;
        if (modelView == null) {
            return;
        }
        try {
            modelView.setListener(null);
            this.modelBox.removeView(modelView);
            modelView.release();
        } catch (Throwable unused) {
        }
    }

    private int bagKgOf(ShopPage.Item item) {
        String[] split = item.s.split(":");
        int parse = split.length > 1 ? parse(split[1]) : 0;
        if (parse == 1) {
            return 10;
        }
        if (parse == 2) {
            return 20;
        }
        if (parse == 3) {
            return 35;
        }
        return parse == 4 ? 50 : 0;
    }

    private static int parse(String str) {
        try {
            return Integer.parseInt(str.trim());
        } catch (NumberFormatException unused) {
            return 0;
        }
    }

    private static String fmtKg(float f) {
        return (f == ((float) Math.round(f)) ? String.valueOf(Math.round(f)) : String.format(Locale.ROOT, "%.1f", Float.valueOf(f)).replace('.', ',')) + " кг";
    }

    private TextView text(String str, float f, int i, boolean z) {
        TextView textView = new TextView(this.ctx);
        textView.setText(str);
        textView.setTypeface(z ? SettingsWidgets.COND : SettingsWidgets.COND_REG);
        textView.setTextColor(i);
        textView.setTextSize(0, f * this.u);
        textView.setIncludeFontPadding(false);
        return textView;
    }

    private TextView proof(String str) {
        TextView text = text(str, 11.0f, -1450042, true);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setCornerRadius(U(11.0f));
        gradientDrawable.setColor(Integer.MIN_VALUE);
        gradientDrawable.setStroke(Math.max(1, U(1.0f)), 620756991);
        text.setBackground(gradientDrawable);
        text.setPadding(U(8.0f), U(3.0f), U(8.0f), U(4.0f));
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        layoutParams.rightMargin = U(5.0f);
        text.setLayoutParams(layoutParams);
        return text;
    }

    private final class StageBg extends View {
        private int accent;
        private Bitmap bg;
        private final RectF dst;
        float pedX;
        float pedY;
        private final Rect src;

        StageBg(Context context) {
            super(context);
            this.src = new Rect();
            this.dst = new RectF();
            this.accent = -875677;
            this.bg = ShopHome.bmp(context, "sh_stage");
        }

        void setAccent(int i) {
            this.accent = i;
            invalidate();
        }

        void layoutPedestal() {
            int i = Armory.this.w;
            int i2 = Armory.this.h;
            if (this.bg == null || i == 0) {
                this.pedX = i / 2.0f;
                this.pedY = i2 * 0.68f;
                return;
            }
            float f = i;
            float f2 = i2;
            float max = Math.max(f / r2.getWidth(), f2 / this.bg.getHeight());
            float width = this.bg.getWidth() * max;
            float height = this.bg.getHeight() * max;
            float f3 = (f - width) / 2.0f;
            float f4 = (f2 - height) / 2.0f;
            this.dst.set(f3, f4, f3 + width, f4 + height);
            this.src.set(0, 0, this.bg.getWidth(), this.bg.getHeight());
            this.pedX = f3 + (width * 0.5f);
            this.pedY = f4 + (height * 0.685f);
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            Canvas canvas2;
            int width = getWidth();
            int height = getHeight();
            Bitmap bitmap = this.bg;
            if (bitmap != null) {
                canvas2 = canvas;
                canvas2.drawBitmap(bitmap, this.src, this.dst, Armory.this.paint);
            } else {
                canvas2 = canvas;
            }
            Paint paint = new Paint(1);
            float f = height;
            paint.setShader(new RadialGradient(this.pedX, this.pedY - (0.12f * f), f * 0.42f, SettingsWidgets.alpha(this.accent, 0.26f), 0, Shader.TileMode.CLAMP));
            float f2 = width;
            canvas2.drawRect(0.0f, 0.0f, f2, f, paint);
            paint.setShader(new LinearGradient(0.0f, 0.0f, f2, 0.0f, new int[]{-1073741824, 637534208, 0, 0, -1946157056, -805306368}, new float[]{0.0f, 0.26f, 0.42f, 0.6f, 0.76f, 1.0f}, Shader.TileMode.CLAMP));
            canvas.drawRect(0.0f, 0.0f, f2, f, paint);
            paint.setShader(new LinearGradient(0.0f, 0.0f, 0.0f, f, new int[]{-671088640, Integer.MIN_VALUE, 0, 0, -1073741824}, new float[]{0.0f, 0.1f, 0.22f, 0.72f, 1.0f}, Shader.TileMode.CLAMP));
            canvas.drawRect(0.0f, 0.0f, f2, f, paint);
        }
    }

    private final class IconStage extends View {
        private Bitmap bag;
        private ShopPage.Item it;
        private float popT;
        private final long start;

        IconStage(Context context) {
            super(context);
            this.popT = 1.0f;
            this.start = System.currentTimeMillis();
        }

        void set(ShopPage.Item item) {
            Bitmap bitmap;
            this.it = item;
            if (item == null || !item.s.startsWith("pack:")) {
                bitmap = null;
            } else {
                bitmap = ShopHome.bmp(Armory.this.ctx, "sh_bp" + item.s.substring(5));
            }
            this.bag = bitmap;
            invalidate();
        }

        void pop() {
            this.popT = 0.0f;
            invalidate();
        }

        private void drawCard(Canvas canvas) {
            RectF rectF;
            int i;
            float f;
            Object obj;
            float f2;
            Bitmap bitmap = this.it.art;
            int width = getWidth();
            int height = getHeight();
            if (bitmap == null || width <= 0 || height <= 0 || bitmap.getWidth() <= 0 || bitmap.getHeight() <= 0) {
                return;
            }
            float currentTimeMillis = (System.currentTimeMillis() - this.start) / 1000.0f;
            float f3 = this.popT;
            if (f3 < 1.0f) {
                this.popT = Math.min(1.0f, f3 + 0.06f);
            }
            float f4 = this.popT;
            float sin = ((float) Math.sin(currentTimeMillis * 1.2f)) * Armory.this.U(3.0f);
            float f5 = width;
            float min = Math.min((0.66f * f5) / bitmap.getWidth(), (height * 0.7f) / bitmap.getHeight()) * (((1.0f - ((1.0f - f4) * (1.0f - f4))) * 0.06f) + 0.94f);
            float width2 = bitmap.getWidth() * min;
            float height2 = bitmap.getHeight() * min;
            if (width2 < 1.0f || height2 < 1.0f) {
                return;
            }
            float f6 = f5 / 2.0f;
            float U = height - Armory.this.U(62.0f);
            float f7 = width2 / 2.0f;
            RectF rectF2 = new RectF(f6 - f7, (U - height2) + sin, f7 + f6, sin + U);
            int accent = Armory.accent(this.it);
            Paint paint = new Paint(1);
            float f8 = 2.0f;
            float f9 = 0.5f * width2;
            paint.setShader(new RadialGradient(f6, Armory.this.U(24.0f) + U, f9, -1342177280, 0, Shader.TileMode.CLAMP));
            canvas.save();
            canvas.scale(1.0f, 0.16f, f6, Armory.this.U(24.0f) + U);
            canvas.drawCircle(f6, U + Armory.this.U(24.0f), f9, paint);
            canvas.restore();
            Paint paint2 = new Paint(1);
            float max = Math.max(width2, height2) * 0.72f;
            paint2.setShader(new RadialGradient(f6, rectF2.centerY(), max, SettingsWidgets.alpha(accent, 0.26f), 0, Shader.TileMode.CLAMP));
            canvas.drawCircle(f6, rectF2.centerY(), max, paint2);
            Path path = new Path();
            path.addRoundRect(rectF2, Armory.this.U(8.0f), Armory.this.U(8.0f), Path.Direction.CW);
            canvas.save();
            canvas.clipPath(path);
            Object obj2 = null;
            canvas.drawBitmap(bitmap, (Rect) null, rectF2, Armory.this.paint);
            ShopHome.Offer offer = this.it.offer;
            if (offer != null && offer.kind == 0 && !offer.itemS.isEmpty()) {
                float min2 = Math.min(Armory.this.U(54.0f), height2 * 0.34f);
                Paint paint3 = new Paint();
                float f10 = min2 * 1.5f;
                paint3.setShader(new LinearGradient(0.0f, rectF2.bottom - f10, 0.0f, rectF2.bottom, 0, -401929720, Shader.TileMode.CLAMP));
                i = accent;
                rectF = rectF2;
                canvas.drawRect(rectF2.left, rectF2.bottom - f10, rectF2.right, rectF2.bottom, paint3);
                float f11 = 1.15f * min2;
                float f12 = 10.0f;
                float U2 = rectF.left + Armory.this.U(10.0f);
                TextPaint textPaint = new TextPaint(1);
                textPaint.setTypeface(SettingsWidgets.COND);
                textPaint.setTextSize(Math.max(8.0f, 0.28f * min2));
                textPaint.setColor(-11088);
                textPaint.setShadowLayer(Armory.this.U(3.0f), 0.0f, Armory.this.U(1.0f), -16777216);
                int i2 = 0;
                while (i2 < offer.itemS.size()) {
                    float f13 = U2 + f11;
                    if (f13 > rectF.right - Armory.this.U(6.0f)) {
                        break;
                    }
                    ShopPage.Item item = Armory.this.host.item(offer.itemS.get(i2));
                    if (item == null || item.icon == null) {
                        f = f11;
                        obj = obj2;
                        f2 = f8;
                    } else {
                        Bitmap bitmap2 = item.icon;
                        float min3 = Math.min((f11 - Armory.this.U(6.0f)) / bitmap2.getWidth(), (min2 - Armory.this.U(f12)) / bitmap2.getHeight());
                        float width3 = bitmap2.getWidth() * min3;
                        float height3 = bitmap2.getHeight() * min3;
                        f = f11;
                        float U3 = (rectF.bottom - Armory.this.U(6.0f)) - height3;
                        obj = null;
                        canvas.drawBitmap(bitmap2, (Rect) null, new RectF(U2 + ((f - width3) / f8), U3, U2 + ((f + width3) / f8), height3 + U3), Armory.this.paint);
                        int intValue = offer.itemN.get(i2).intValue();
                        if (intValue > 1) {
                            f2 = f8;
                            canvas.drawText("×" + intValue, (f13 - textPaint.measureText("×" + intValue)) - ((float) Armory.this.U(f2)), rectF.bottom - ((float) Armory.this.U(6.0f)), textPaint);
                        } else {
                            f2 = f8;
                        }
                        U2 = f13;
                    }
                    i2++;
                    obj2 = obj;
                    f8 = f2;
                    f11 = f;
                    f12 = 10.0f;
                }
            } else {
                rectF = rectF2;
                i = accent;
            }
            canvas.restore();
            Paint paint4 = new Paint(1);
            paint4.setStyle(Paint.Style.STROKE);
            paint4.setStrokeWidth(Math.max(1, Armory.this.U(1.5f)));
            paint4.setColor(SettingsWidgets.alpha(i, 0.85f));
            canvas.drawRoundRect(rectF, Armory.this.U(8.0f), Armory.this.U(8.0f), paint4);
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            ShopPage.Item item = this.it;
            if (item == null) {
                return;
            }
            if (item.art != null) {
                drawCard(canvas);
                postInvalidateOnAnimation();
                return;
            }
            Bitmap bitmap = this.bag;
            if (bitmap == null) {
                bitmap = this.it.icon;
            }
            if (bitmap == null) {
                return;
            }
            int width = getWidth();
            int height = getHeight();
            float currentTimeMillis = (System.currentTimeMillis() - this.start) / 1000.0f;
            float f = this.popT;
            if (f < 1.0f) {
                this.popT = Math.min(1.0f, f + 0.06f);
            }
            float f2 = this.popT;
            float f3 = 1.0f - ((1.0f - f2) * (1.0f - f2));
            float sin = ((float) Math.sin(currentTimeMillis * 1.6f)) * Armory.this.U(5.0f);
            boolean z = this.it.cat == 2 || this.bag != null;
            float f4 = width;
            float min = Math.min(((z ? 0.42f : 0.72f) * f4) / bitmap.getWidth(), (height * (z ? 0.74f : 0.52f)) / bitmap.getHeight()) * ((f3 * 0.1f) + 0.9f);
            float width2 = bitmap.getWidth() * min;
            float height2 = bitmap.getHeight() * min;
            if (width <= 0 || height <= 0 || width2 < 1.0f || height2 < 1.0f) {
                return;
            }
            float f5 = f4 / 2.0f;
            float U = height - Armory.this.U(46.0f);
            Paint paint = new Paint(1);
            float f6 = 0.5f * width2;
            paint.setShader(new RadialGradient(f5, Armory.this.U(8.0f) + U, f6, -1342177280, 0, Shader.TileMode.CLAMP));
            canvas.save();
            canvas.scale(1.0f, 0.16f, f5, Armory.this.U(8.0f) + U);
            canvas.drawCircle(f5, Armory.this.U(8.0f) + U, f6, paint);
            canvas.restore();
            int i = ShopPage.TIER_COLOR[this.it.tier];
            Paint paint2 = new Paint(1);
            float U2 = ((U - (height2 / 2.0f)) - Armory.this.U(10.0f)) + sin;
            paint2.setShader(new RadialGradient(f5, U2, Math.max(width2, height2) * 0.62f, SettingsWidgets.alpha(i, 0.22f), 0, Shader.TileMode.CLAMP));
            canvas.drawCircle(f5, U2, Math.max(width2, height2) * 0.62f, paint2);
            float f7 = width2 / 2.0f;
            canvas.drawBitmap(bitmap, (Rect) null, new RectF(f5 - f7, ((U - height2) - Armory.this.U(10.0f)) + sin, f5 + f7, (U - Armory.this.U(10.0f)) + sin), Armory.this.paint);
            postInvalidateOnAnimation();
        }
    }

    private final class Row extends View {
        final ShopPage.Item it;
        private boolean on;
        int rank;
        private final TextPaint tp;

        Row(Context context, ShopPage.Item item) {
            super(context);
            this.tp = new TextPaint(1);
            this.it = item;
        }

        void setOn(boolean z) {
            this.on = z;
            invalidate();
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            Bitmap bitmap;
            float f;
            Canvas canvas2 = canvas;
            int width = getWidth();
            int height = getHeight();
            int accent = Armory.accent(this.it);
            Paint paint = new Paint(1);
            float f2 = width;
            float f3 = height;
            RectF rectF = new RectF(0.0f, 0.0f, f2, f3);
            if (this.on) {
                paint.setColor(702712128);
                canvas2.drawRoundRect(rectF, Armory.this.U(5.0f), Armory.this.U(5.0f), paint);
                paint.setStyle(Paint.Style.STROKE);
                paint.setStrokeWidth(Math.max(1, Armory.this.U(1.0f)));
                paint.setColor(-1931310784);
                canvas2.drawRoundRect(rectF, Armory.this.U(5.0f), Armory.this.U(5.0f), paint);
                paint.setStyle(Paint.Style.FILL);
            }
            paint.setColor(accent);
            canvas2.drawRoundRect(new RectF(0.0f, Armory.this.U(8.0f), Armory.this.U(3.0f), height - Armory.this.U(8.0f)), Armory.this.U(2.0f), Armory.this.U(2.0f), paint);
            String str = "pack:";
            if (this.it.s.startsWith("pack:")) {
                bitmap = ShopHome.bmp(Armory.this.ctx, "sh_bp" + this.it.s.substring(5));
            } else {
                bitmap = this.it.icon;
            }
            Bitmap bitmap2 = bitmap;
            float U = Armory.this.U(92.0f);
            RectF rectF2 = new RectF(Armory.this.U(8.0f), Armory.this.U(4.0f), Armory.this.U(8.0f) + U, height - Armory.this.U(4.0f));
            Paint paint2 = new Paint(1);
            paint2.setShader(new RadialGradient(rectF2.centerX(), rectF2.centerY(), U * 0.62f, SettingsWidgets.alpha(accent, this.on ? 0.3f : 0.16f), -535818741, Shader.TileMode.CLAMP));
            canvas2.drawRoundRect(rectF2, Armory.this.U(4.0f), Armory.this.U(4.0f), paint2);
            paint2.setShader(null);
            paint2.setColor(285212671);
            paint2.setStrokeWidth(Math.max(1, Armory.this.U(0.7f)));
            float U2 = rectF2.left + Armory.this.U(12.0f);
            while (U2 < rectF2.right) {
                RectF rectF3 = rectF2;
                canvas2.drawLine(U2, rectF2.top, U2, rectF3.bottom, paint2);
                U2 += Armory.this.U(12.0f);
                canvas2 = canvas;
                rectF2 = rectF3;
                str = str;
            }
            String str2 = str;
            RectF rectF4 = rectF2;
            float U3 = rectF4.top + Armory.this.U(12.0f);
            while (U3 < rectF4.bottom) {
                canvas.drawLine(rectF4.left, U3, rectF4.right, U3, paint2);
                U3 += Armory.this.U(12.0f);
            }
            paint2.setStyle(Paint.Style.STROKE);
            paint2.setColor(SettingsWidgets.alpha(accent, this.on ? 0.75f : 0.28f));
            canvas.drawRoundRect(rectF4, Armory.this.U(4.0f), Armory.this.U(4.0f), paint2);
            if (this.it.art != null) {
                Armory.this.drawArtCell(canvas, this.it.art, rectF4);
                canvas.drawRoundRect(rectF4, Armory.this.U(4.0f), Armory.this.U(4.0f), paint2);
                bitmap2 = null;
            }
            if (bitmap2 != null) {
                float min = Math.min(U / bitmap2.getWidth(), (height - Armory.this.U(8.0f)) / bitmap2.getHeight());
                float width2 = bitmap2.getWidth() * min * 0.9f;
                float height2 = bitmap2.getHeight() * min * 0.9f;
                f = 2.0f;
                canvas.drawBitmap(bitmap2, (Rect) null, new RectF(Armory.this.U(8.0f) + ((U - width2) / 2.0f), (f3 - height2) / 2.0f, Armory.this.U(8.0f) + ((U + width2) / 2.0f), (height2 + f3) / 2.0f), Armory.this.paint);
            } else {
                f = 2.0f;
            }
            if (this.rank == 0 && (Armory.this.host.pop(this.it.s) >= 10 || this.it.s.equals(Armory.this.host.hit()))) {
                paint.setColor(-1469620);
                this.tp.setTypeface(SettingsWidgets.COND);
                this.tp.setTextSize(Armory.this.U(8.5f));
                this.tp.setColor(-14871547);
                float f4 = f;
                canvas.drawRoundRect(new RectF(Armory.this.U(6.0f), Armory.this.U(3.0f), Armory.this.U(6.0f) + this.tp.measureText("ХИТ") + Armory.this.U(6.0f), Armory.this.U(3.0f) + Armory.this.U(11.0f)), Armory.this.U(f4), Armory.this.U(f4), paint);
                canvas.drawText("ХИТ", Armory.this.U(9.0f), Armory.this.U(12.0f), this.tp);
            }
            float U4 = Armory.this.U(8.0f) + U + Armory.this.U(8.0f);
            String fmt = (!this.it.s.startsWith(str2) || this.it.price > 0) ? ShopPage.fmt(this.it.price) : "есть";
            this.tp.setTypeface(SettingsWidgets.COND);
            this.tp.setTextSize(Armory.this.U(14.0f));
            float measureText = ((f2 - U4) - (this.tp.measureText(fmt) + Armory.this.U(18.0f))) - Armory.this.U(8.0f);
            this.tp.setColor(-1844798);
            this.tp.setTextSize(Armory.this.U(13.0f));
            CharSequence ellipsize = TextUtils.ellipsize(this.it.name, this.tp, (measureText * 2.0f) - Armory.this.U(10.0f), TextUtils.TruncateAt.END);
            StaticLayout build = StaticLayout.Builder.obtain(ellipsize, 0, ellipsize.length(), this.tp, Math.max(1, (int) measureText)).setMaxLines(2).setEllipsize(TextUtils.TruncateAt.END).setLineSpacing(0.0f, 0.92f).setIncludePad(false).build();
            float U5 = Armory.this.U(11.0f);
            float height3 = (((height - build.getHeight()) - U5) - Armory.this.U(2.0f)) / 2.0f;
            canvas.save();
            canvas.translate(U4, height3);
            build.draw(canvas);
            canvas.restore();
            this.tp.setTextSize(Armory.this.U(10.0f));
            int pop = Armory.this.host.pop(this.it.s);
            if (this.rank > 0 && pop > 0) {
                this.tp.setColor(-1467814);
                canvas.drawText("🔥 взяли " + pop, U4, height3 + build.getHeight() + U5, this.tp);
            } else {
                this.tp.setColor(accent);
                canvas.drawText(Armory.tagOf(this.it), U4, height3 + build.getHeight() + U5, this.tp);
            }
            if (this.rank > 0) {
                Paint paint3 = new Paint(1);
                paint3.setColor(this.rank == 1 ? -1469620 : -872415232);
                canvas.drawCircle(Armory.this.U(14.0f), Armory.this.U(12.0f), Armory.this.U(8.0f), paint3);
                this.tp.setTextAlign(Paint.Align.CENTER);
                this.tp.setColor(this.rank == 1 ? -14871547 : -1450042);
                canvas.drawText(String.valueOf(this.rank), Armory.this.U(14.0f), Armory.this.U(15.5f), this.tp);
                this.tp.setTextAlign(Paint.Align.LEFT);
            }
            this.tp.setTextSize(Armory.this.U(14.0f));
            this.tp.setColor(-20626);
            float U6 = (width - Armory.this.U(8.0f)) - this.tp.measureText(fmt);
            float f5 = f3 / 2.0f;
            canvas.drawText(fmt, U6, Armory.this.U(5.0f) + f5, this.tp);
            if (!this.it.s.startsWith(str2) || this.it.price > 0) {
                ShopPage.drawToken(canvas, paint, U6 - Armory.this.U(9.0f), f5, Armory.this.U(7.0f));
            }
        }
    }

    private final class StatLine extends View {
        private final int color;
        private final float other;
        private final ShopPage.Row r;
        private final TextPaint tp;

        StatLine(Context context, ShopPage.Row row, float f, int i) {
            super(context);
            this.tp = new TextPaint(1);
            this.r = row;
            this.other = f;
            this.color = i;
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float f;
            int width = getWidth();
            int height = getHeight();
            this.tp.setTypeface(SettingsWidgets.COND);
            this.tp.setTextSize(Armory.this.U(12.0f));
            this.tp.setColor(-5660790);
            float f2 = height / 2.0f;
            canvas.drawText(this.r.label, 0.0f, Armory.this.U(4.0f) + f2, this.tp);
            float f3 = width;
            float f4 = f3 * 0.4f;
            float f5 = 0.36f * f3;
            String str = this.r.value;
            if (this.r.frac >= 0.0f) {
                Paint paint = new Paint(1);
                paint.setColor(352321535);
                f = 0.0f;
                float f6 = f4 + f5;
                RectF rectF = new RectF(f4, f2 - Armory.this.U(3.0f), f6, Armory.this.U(3.0f) + f2);
                canvas.drawRoundRect(rectF, Armory.this.U(3.0f), Armory.this.U(3.0f), paint);
                if (this.other >= 0.0f) {
                    paint.setColor(1439221960);
                    canvas.drawRoundRect(new RectF(f4, rectF.top, (Math.min(1.0f, this.other) * f5) + f4, rectF.bottom), Armory.this.U(3.0f), Armory.this.U(3.0f), paint);
                }
                int i = (this.r.color == 0 || this.r.color == -2523081) ? this.color : this.r.color;
                paint.setShader(new LinearGradient(f4, 0.0f, f6, 0.0f, SettingsWidgets.alpha(i, 0.55f), i, Shader.TileMode.CLAMP));
                canvas.drawRoundRect(new RectF(f4, rectF.top + Armory.this.U(1.5f), (Math.min(1.0f, this.r.frac) * f5) + f4, rectF.bottom - Armory.this.U(1.5f)), Armory.this.U(2.0f), Armory.this.U(2.0f), paint);
                if (this.other >= 0.0f && Math.abs(this.r.frac - this.other) > 0.02f) {
                    boolean z = this.r.frac > this.other;
                    String str2 = (z ? "▲ " : "▼ ") + str;
                    this.tp.setColor(z ? -7349142 : -1546673);
                    canvas.drawText(str2, f3 - this.tp.measureText(str2), f2 + Armory.this.U(4.0f), this.tp);
                    return;
                }
            } else {
                f = 0.0f;
            }
            this.tp.setColor(-2239555);
            CharSequence ellipsize = TextUtils.ellipsize(str, this.tp, this.r.frac >= f ? ((f3 - f4) - f5) - Armory.this.U(6.0f) : f3 - f4, TextUtils.TruncateAt.END);
            canvas.drawText(ellipsize, 0, ellipsize.length(), f3 - this.tp.measureText(ellipsize, 0, ellipsize.length()), Armory.this.U(4.0f) + f2, this.tp);
        }
    }

    private final class Mini extends View {
        private final ShopPage.Item it;
        private final TextPaint tp;

        Mini(Context context, ShopPage.Item item) {
            super(context);
            this.tp = new TextPaint(1);
            this.it = item;
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float f;
            int width = getWidth();
            int height = getHeight();
            Paint paint = new Paint(1);
            float f2 = width;
            RectF rectF = new RectF(0.0f, 0.0f, f2, height);
            paint.setColor(184549375);
            canvas.drawRoundRect(rectF, Armory.this.U(5.0f), Armory.this.U(5.0f), paint);
            paint.setStyle(Paint.Style.STROKE);
            paint.setStrokeWidth(Math.max(1, Armory.this.U(1.0f)));
            paint.setColor(486539263);
            canvas.drawRoundRect(rectF, Armory.this.U(5.0f), Armory.this.U(5.0f), paint);
            paint.setStyle(Paint.Style.FILL);
            if (this.it.icon != null) {
                float min = Math.min((width - Armory.this.U(10.0f)) / this.it.icon.getWidth(), Armory.this.U(32.0f) / this.it.icon.getHeight());
                float width2 = this.it.icon.getWidth() * min;
                float height2 = this.it.icon.getHeight() * min;
                f = 2.0f;
                canvas.drawBitmap(this.it.icon, (Rect) null, new RectF((f2 - width2) / 2.0f, Armory.this.U(4.0f) + ((Armory.this.U(32.0f) - height2) / 2.0f), (width2 + f2) / 2.0f, Armory.this.U(4.0f) + ((Armory.this.U(32.0f) + height2) / 2.0f)), Armory.this.paint);
            } else {
                f = 2.0f;
            }
            this.tp.setTypeface(SettingsWidgets.COND);
            this.tp.setTextSize(Armory.this.U(10.5f));
            this.tp.setColor(-2700107);
            StaticLayout build = StaticLayout.Builder.obtain(this.it.name, 0, this.it.name.length(), this.tp, Math.max(1, width - Armory.this.U(6.0f))).setMaxLines(2).setEllipsize(TextUtils.TruncateAt.END).setAlignment(Layout.Alignment.ALIGN_CENTER).setLineSpacing(0.0f, 0.9f).setIncludePad(false).build();
            canvas.save();
            canvas.translate(Armory.this.U(3.0f), Armory.this.U(38.0f));
            build.draw(canvas);
            canvas.restore();
            this.tp.setTextSize(Armory.this.U(12.0f));
            this.tp.setColor(-20626);
            String fmt = ShopPage.fmt(this.it.price);
            float measureText = ((f2 - this.tp.measureText(fmt)) / f) + Armory.this.U(6.0f);
            canvas.drawText(fmt, measureText, height - Armory.this.U(5.0f), this.tp);
            ShopPage.drawToken(canvas, paint, measureText - Armory.this.U(9.0f), height - Armory.this.U(9.0f), Armory.this.U(6.0f));
        }
    }

    private final class IconView extends View {
        private final ShopPage.Item it;

        IconView(Context context, ShopPage.Item item) {
            super(context);
            this.it = item;
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            if (this.it.icon == null) {
                return;
            }
            float min = Math.min(getWidth() / this.it.icon.getWidth(), getHeight() / this.it.icon.getHeight());
            float width = this.it.icon.getWidth() * min;
            float height = this.it.icon.getHeight() * min;
            canvas.drawBitmap(this.it.icon, (Rect) null, new RectF((getWidth() - width) / 2.0f, (getHeight() - height) / 2.0f, (getWidth() + width) / 2.0f, (getHeight() + height) / 2.0f), Armory.this.paint);
        }
    }

    private final class PanelBg extends Drawable {
        private final int accent;
        private final Paint p = new Paint(1);

        @Override // android.graphics.drawable.Drawable
        public int getOpacity() {
            return -3;
        }

        PanelBg(int i) {
            this.accent = i;
        }

        @Override // android.graphics.drawable.Drawable
        public void draw(Canvas canvas) {
            Rect bounds = getBounds();
            float U = Armory.this.U(6.0f);
            float U2 = Armory.this.U(16.0f);
            float max = Math.max(1, Armory.this.U(1.5f));
            RectF rectF = new RectF(bounds);
            this.p.setStyle(Paint.Style.FILL);
            this.p.setShader(new LinearGradient(0.0f, bounds.top, 0.0f, bounds.bottom, -669510383, -435484152, Shader.TileMode.CLAMP));
            canvas.drawRoundRect(rectF, U, U, this.p);
            this.p.setShader(new LinearGradient(0.0f, bounds.top, 0.0f, bounds.top + Armory.this.U(60.0f), SettingsWidgets.alpha(this.accent, 0.1f), 0, Shader.TileMode.CLAMP));
            canvas.drawRoundRect(rectF, U, U, this.p);
            this.p.setShader(null);
            this.p.setStyle(Paint.Style.STROKE);
            this.p.setStrokeWidth(Math.max(1, Armory.this.U(1.0f)));
            this.p.setColor(SettingsWidgets.alpha(this.accent, 0.22f));
            rectF.inset(0.5f, 0.5f);
            canvas.drawRoundRect(rectF, U, U, this.p);
            this.p.setStrokeWidth(max);
            this.p.setColor(SettingsWidgets.alpha(this.accent, 0.85f));
            float f = max / 2.0f;
            float f2 = bounds.left + f;
            float f3 = bounds.top + f;
            float f4 = bounds.right - f;
            float f5 = bounds.bottom - f;
            float f6 = f3 + U2;
            float f7 = f3 + U;
            canvas.drawLine(f2, f6, f2, f7, this.p);
            float f8 = f2 + U;
            float f9 = f2 + U2;
            canvas.drawLine(f8, f3, f9, f3, this.p);
            float f10 = f4 - U2;
            float f11 = f4 - U;
            canvas.drawLine(f10, f3, f11, f3, this.p);
            canvas.drawLine(f4, f7, f4, f6, this.p);
            float f12 = f5 - U2;
            float f13 = f5 - U;
            canvas.drawLine(f2, f12, f2, f13, this.p);
            canvas.drawLine(f8, f5, f9, f5, this.p);
            canvas.drawLine(f10, f5, f11, f5, this.p);
            canvas.drawLine(f4, f13, f4, f12, this.p);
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

    private void addDailyCard(LinearLayout linearLayout) {
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        linearLayout2.setBackground(card());
        linearLayout2.setPadding(U(8.0f), 0, U(8.0f), 0);
        ImageView imageView = new ImageView(this.ctx);
        imageView.setImageBitmap(ShopHome.bmp(this.ctx, "sh_i_med"));
        imageView.setScaleType(ImageView.ScaleType.FIT_CENTER);
        linearLayout2.addView(imageView, new LinearLayout.LayoutParams(U(40.0f), U(44.0f)));
        LinearLayout linearLayout3 = new LinearLayout(this.ctx);
        linearLayout3.setOrientation(1);
        linearLayout3.setPadding(U(8.0f), 0, 0, 0);
        TextView text = text("ЕЖЕДНЕВНЫЙ ТАЙНИК", 13.0f, -874389, true);
        final TextView text2 = text("Загружаем…", 11.0f, -6581633, false);
        text2.setMaxLines(2);
        linearLayout3.addView(text);
        linearLayout3.addView(text2);
        linearLayout2.addView(linearLayout3, new LinearLayout.LayoutParams(0, -2, 1.0f));
        final TextView text3 = text("ЗАБРАТЬ", 12.0f, -15068666, true);
        text3.setGravity(17);
        text3.setPadding(U(10.0f), U(6.0f), U(10.0f), U(6.0f));
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setCornerRadius(U(6.0f));
        gradientDrawable.setColor(-881349);
        text3.setBackground(gradientDrawable);
        text3.setVisibility(8);
        linearLayout2.addView(text3);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, U(60.0f));
        layoutParams.topMargin = U(12.0f);
        linearLayout.addView(linearLayout2, layoutParams);
        final Consumer<JSONObject> consumer = new Consumer<JSONObject>() { // from class: ru.stalker.anomaly.Armory.1
            @Override // java.util.function.Consumer
            public void accept(JSONObject jSONObject) {
                if (jSONObject == null) {
                    text2.setText("Нет связи — тайник подождёт");
                    text3.setVisibility(8);
                    return;
                }
                JSONObject optJSONObject = jSONObject.optJSONObject("today");
                JSONArray optJSONArray = jSONObject.optJSONArray("week");
                if (optJSONObject == null) {
                    text2.setText("Тайник недоступен");
                    return;
                }
                int optInt = optJSONObject.optInt("day", 1);
                String dailyName = Armory.dailyName(optJSONObject);
                JSONObject optJSONObject2 = jSONObject.optJSONObject("got");
                if (optJSONObject2 != null) {
                    text2.setText("Забрано: " + Armory.dailyName(optJSONObject2) + " — уже в игре");
                    text3.setVisibility(8);
                    return;
                }
                if (jSONObject.optBoolean("claimed")) {
                    JSONObject optJSONObject3 = optJSONArray != null ? optJSONArray.optJSONObject(optInt % 7) : null;
                    text2.setText("День " + optInt + " из 7 забран · завтра: " + (optJSONObject3 != null ? Armory.dailyName(optJSONObject3) : "новая вещь"));
                    text3.setVisibility(8);
                    return;
                }
                text2.setText("День " + optInt + " из 7 · сегодня: " + dailyName + (optInt == 7 ? "" : " · на 7-й день — артефакт"));
                text3.setVisibility(0);
            }
        };
        text3.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.Armory$$ExternalSyntheticLambda29
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                Armory.this.m24lambda$addDailyCard$40$rustalkeranomalyArmory(text3, consumer, view);
            }
        });
        this.host.daily(false, consumer);
    }

    /* renamed from: lambda$addDailyCard$40$ru-stalker-anomaly-Armory, reason: not valid java name */
    /* synthetic */ void m24lambda$addDailyCard$40$rustalkeranomalyArmory(final TextView textView, final Consumer consumer, View view) {
        textView.setEnabled(false);
        textView.setText("…");
        this.host.daily(true, new Consumer() { // from class: ru.stalker.anomaly.Armory$$ExternalSyntheticLambda2
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                Armory.lambda$addDailyCard$39(textView, consumer, (JSONObject) obj);
            }
        });
    }

    static /* synthetic */ void lambda$addDailyCard$39(TextView textView, Consumer consumer, JSONObject jSONObject) {
        textView.setEnabled(true);
        textView.setText("ЗАБРАТЬ");
        consumer.accept(jSONObject);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String dailyName(JSONObject jSONObject) {
        int optInt = jSONObject.optInt("n", 1);
        String trim = jSONObject.optString("name", "").replace("\"", "").trim();
        if (trim.isEmpty()) {
            trim = jSONObject.optString("s");
        }
        if (optInt <= 1) {
            return trim;
        }
        return trim + " ×" + optInt;
    }

    private GradientDrawable card() {
        GradientDrawable gradientDrawable = new GradientDrawable(GradientDrawable.Orientation.TOP_BOTTOM, new int[]{352321535, 150994943});
        gradientDrawable.setCornerRadius(U(6.0f));
        gradientDrawable.setStroke(Math.max(1, U(1.0f)), 452984831);
        return gradientDrawable;
    }

    private static final class Underline extends Drawable {
        private final int hh;
        private final Paint p;

        @Override // android.graphics.drawable.Drawable
        public int getOpacity() {
            return -3;
        }

        Underline(int i, int i2) {
            Paint paint = new Paint(1);
            this.p = paint;
            paint.setColor(i);
            this.hh = Math.max(1, i2);
        }

        @Override // android.graphics.drawable.Drawable
        public void draw(Canvas canvas) {
            Rect bounds = getBounds();
            canvas.drawRect(bounds.left + (bounds.width() * 0.08f), (bounds.bottom - this.hh) - (bounds.height() * 0.12f), bounds.right - (bounds.width() * 0.08f), bounds.bottom - (bounds.height() * 0.12f), this.p);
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
}
