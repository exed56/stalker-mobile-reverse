package ru.stalker.soc;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.StateListDrawable;
import android.os.Handler;
import android.os.Looper;
import android.text.TextUtils;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import ru.stalker.soc.InvOverlay;
import ru.stalker.soc.ShopHome;
import ru.stalker.soc.TalkOverlay;

/* loaded from: classes2.dex */
final class InvOverlay extends FrameLayout {
    private static final int AMBER = -1527238;
    private static final int A_ATTACH = 15;
    private static final int A_BAG = 3;
    private static final int A_BELT = 4;
    private static final int A_CLOSE = 11;
    private static final int A_DEAL = 14;
    private static final int A_DETACH = 16;
    private static final int A_DROP = 5;
    private static final int A_EQUIP = 2;
    private static final int A_PUT = 9;
    private static final int A_TAKE = 8;
    private static final int A_TAKE_ALL = 10;
    private static final int A_TO_BUY = 6;
    private static final int A_TO_SELL = 7;
    private static final int A_UNDEAL = 13;
    private static final int A_UNLOAD = 12;
    private static final int A_USE = 1;
    private static final String CAT_ORDER = "wpn ammo gear med food art misc";
    private static final int CREAM = -857384;
    private static final int DIM = -8620954;
    private static final int GREEN = -8408502;
    private static final int GREY = -5199720;
    static final boolean HELMETS = false;
    private static final int INK = -15068150;
    static final String PREF = "touch_windows_on";
    private static final int RED = -2533569;
    private Shelf bag;
    private TextView buyTotal;
    private LinearLayout catBar;
    private String catFilter;
    private FrameLayout content;
    private final float d;
    private TextView dBtn1;
    private TextView dBtn2;
    private TextView dBtnMid;
    private View dCondBar;
    private TextView dCondPct;
    private View dCondRow;
    private View dCondTrack;
    private TextView dDesc;
    private BigIcon dIcon;
    private TextView dName;
    private TextView dStat1;
    private TextView dealBtn;
    private FrameLayout detail;
    private Doll doll;
    private final Handler h;
    private String[] head;
    private final Map<String, Bitmap> icons;
    private final List<Item> items;
    private String leftFilter;
    private TextView leftMoney;
    private TextView leftName;
    private Portrait leftPortrait;
    private TextView leftRole;
    private Shelf leftShelf;
    private final Listener listener;
    private int mode;
    private TextView moneyTop;
    private final Runnable poll;
    private String rightFilter;
    private TextView rightMoney;
    private TextView rightName;
    private Portrait rightPortrait;
    private Shelf rightShelf;
    private boolean running;
    private int selectedId;
    private TextView sellTotal;
    private boolean shown;
    private TextView titleSub;
    private int version;
    private static final Typeface COND = SocHome.COND;
    private static final Typeface COND_REG = SocHome.COND_REG;
    private static final Comparator<Tile> TILE_ORDER = new Comparator() { // from class: ru.stalker.soc.InvOverlay$$ExternalSyntheticLambda0
        @Override // java.util.Comparator
        public final int compare(Object obj, Object obj2) {
            return InvOverlay.lambda$static$3((InvOverlay.Tile) obj, (InvOverlay.Tile) obj2);
        }
    };
    private static final String[][] CATS = {new String[]{"all", "ВСЕ ПРЕДМЕТЫ", "sh_i_home"}, new String[]{"wpn", "ОРУЖИЕ", "sh_i_weapons"}, new String[]{"ammo", "БОЕПРИПАСЫ", "sh_i_ammo"}, new String[]{"gear", "СНАРЯЖЕНИЕ", "sh_i_armor"}, new String[]{"med", "МЕДИЦИНА", "sh_i_med"}, new String[]{"food", "ЕДА И ПИТЬЁ", "sh_i_food"}, new String[]{"art", "АРТЕФАКТЫ", "sh_i_arts"}, new String[]{"misc", "ПРОЧЕЕ", "sh_i_gear"}};

    interface Listener {
        void onInvVisible(boolean z);
    }

    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        return true;
    }

    static final class Item {
        int cond;
        int count;
        String desc;
        String flags;
        String icon;
        int id;
        String list;
        String name;
        int price;
        String section;
        float weight;

        Item() {
        }

        boolean has(char c) {
            if (this.flags.indexOf(c) >= 0) {
                return true;
            }
            return InvOverlay.HELMETS;
        }

        boolean inDeal() {
            if (this.list.equals("ps") || this.list.equals("rs")) {
                return true;
            }
            return InvOverlay.HELMETS;
        }
    }

    InvOverlay(Context context, Listener listener) {
        super(context);
        this.h = new Handler(Looper.getMainLooper());
        this.version = -1;
        this.mode = -1;
        this.icons = new HashMap();
        this.items = new ArrayList();
        this.head = new String[0];
        this.leftFilter = "all";
        this.rightFilter = "all";
        this.selectedId = -1;
        this.poll = new Runnable() { // from class: ru.stalker.soc.InvOverlay.1
            @Override // java.lang.Runnable
            public void run() {
                byte[] bArr;
                if (InvOverlay.this.running) {
                    try {
                        bArr = GameActivity.nativeInvState(InvOverlay.this.version);
                    } catch (Throwable unused) {
                        bArr = null;
                    }
                    if (bArr != null) {
                        InvOverlay.this.apply(new String(bArr, StandardCharsets.UTF_8));
                    }
                    InvOverlay.this.h.postDelayed(this, InvOverlay.this.shown ? 80L : 150L);
                }
            }
        };
        this.catFilter = "all";
        this.listener = listener;
        this.d = context.getResources().getDisplayMetrics().density;
        setVisibility(A_TAKE);
        setWillNotDraw(HELMETS);
        setClickable(true);
    }

    void start() {
        if (this.running) {
            return;
        }
        this.running = true;
        try {
            GameActivity.nativeInvOverlay(true);
            this.h.post(this.poll);
        } catch (Throwable unused) {
            this.running = HELMETS;
        }
    }

    void stop() {
        this.running = HELMETS;
        this.h.removeCallbacks(this.poll);
        try {
            GameActivity.nativeInvOverlay(HELMETS);
        } catch (Throwable unused) {
        }
    }

    boolean showing() {
        return this.shown;
    }

    void off() {
        stop();
        setShown(HELMETS);
    }

    private String h(int i) {
        String[] strArr = this.head;
        return i < strArr.length ? strArr[i] : "";
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void apply(String str) {
        String[] split = str.split("\u001e", -1);
        try {
            this.version = Integer.parseInt(split[0]);
            if (split.length < 2 || split[1].isEmpty()) {
                setShown(HELMETS);
                return;
            }
            String[] split2 = split[1].split("\u001f", -1);
            this.head = split2;
            if (split2.length < A_TAKE) {
                setShown(HELMETS);
                return;
            }
            int parseInt = parseInt(h(0));
            this.items.clear();
            for (int i = 2; i < split.length; i++) {
                String str2 = split[i];
                if (!str2.isEmpty() && str2.charAt(0) == 'I') {
                    String[] split3 = str2.substring(1).split("\u001f", -1);
                    if (split3.length >= A_CLOSE) {
                        Item item = new Item();
                        item.list = split3[0];
                        item.id = parseInt(split3[1]);
                        item.section = split3[2];
                        item.name = TalkOverlay.clean(split3[3]);
                        item.count = Math.max(1, parseInt(split3[4]));
                        item.cond = parseInt(split3[A_DROP]);
                        item.weight = parseFloat(split3[A_TO_BUY]);
                        item.price = parseInt(split3[A_TO_SELL]);
                        item.icon = split3[A_TAKE];
                        item.flags = split3[A_PUT];
                        item.desc = TalkOverlay.clean(split3[A_TAKE_ALL]);
                        if (!item.icon.isEmpty() && !this.icons.containsKey(item.icon)) {
                            this.icons.put(item.icon, null);
                            final String str3 = item.icon;
                            TalkOverlay.Icons.load(str3, new TalkOverlay.Icons.Done() { // from class: ru.stalker.soc.InvOverlay$$ExternalSyntheticLambda17
                                @Override // ru.stalker.soc.TalkOverlay.Icons.Done
                                public final void accept(Bitmap bitmap) {
                                    InvOverlay.this.m7999lambda$apply$0$rustalkersocInvOverlay(str3, bitmap);
                                }
                            });
                        }
                        this.items.add(item);
                    }
                }
            }
            if (parseInt != this.mode || this.content == null) {
                build(parseInt);
            }
            bind();
            setShown(true);
        } catch (NumberFormatException unused) {
        }
    }

    /* renamed from: lambda$apply$0$ru-stalker-soc-InvOverlay, reason: not valid java name */
    /* synthetic */ void m7999lambda$apply$0$rustalkersocInvOverlay(String str, Bitmap bitmap) {
        this.icons.put(str, bitmap);
        refreshViews();
    }

    private void refreshViews() {
        Shelf shelf = this.leftShelf;
        if (shelf != null) {
            shelf.invalidate();
        }
        Shelf shelf2 = this.rightShelf;
        if (shelf2 != null) {
            shelf2.invalidate();
        }
        Shelf shelf3 = this.bag;
        if (shelf3 != null) {
            shelf3.invalidate();
        }
        Doll doll = this.doll;
        if (doll != null) {
            doll.invalidate();
        }
        BigIcon bigIcon = this.dIcon;
        if (bigIcon != null) {
            bigIcon.invalidate();
        }
        FrameLayout frameLayout = this.detail;
        if (frameLayout == null || frameLayout.getChildCount() <= 0) {
            return;
        }
        this.detail.getChildAt(0).invalidate();
    }

    private void build(int i) {
        this.mode = i;
        this.selectedId = -1;
        removeAllViews();
        FrameLayout frameLayout = new FrameLayout(getContext());
        this.content = frameLayout;
        addView(frameLayout, new FrameLayout.LayoutParams(-1, -1));
        this.bag = null;
        this.rightShelf = null;
        this.leftShelf = null;
        this.doll = null;
        this.detail = null;
        if (i == 1) {
            buildDoll();
        } else {
            buildVitrines();
        }
    }

    private void bind() {
        if (this.mode == 1) {
            bindDoll();
        } else {
            bindVitrines();
        }
    }

    private void setShown(boolean z) {
        if (z == this.shown) {
            return;
        }
        this.shown = z;
        if (z) {
            setVisibility(0);
            setAlpha(0.0f);
            animate().alpha(1.0f).setDuration(170L).start();
        } else {
            setVisibility(A_TAKE);
            removeAllViews();
            this.content = null;
            this.mode = -1;
        }
        Listener listener = this.listener;
        if (listener != null) {
            listener.onInvVisible(z);
        }
    }

    private void act(int i, int i2, int i3) {
        try {
            GameActivity.nativeInvAction(i, i2, i3);
        } catch (Throwable unused) {
        }
        performHapticFeedback(1);
    }

    private void buildVitrines() {
        Context context = getContext();
        final boolean z = this.mode == 2;
        LinearLayout linearLayout = new LinearLayout(context);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(dp(8.0f), dp(4.0f), dp(8.0f), dp(6.0f));
        this.content.addView(linearLayout, new FrameLayout.LayoutParams(-1, -1));
        linearLayout.addView(topBar(context, z ? "ТОРГОВЛЯ" : "ОБЫСК"), new LinearLayout.LayoutParams(-1, dp(40.0f)));
        LinearLayout linearLayout2 = new LinearLayout(context);
        linearLayout2.setOrientation(0);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, 0, 1.0f);
        layoutParams.topMargin = dp(6.0f);
        linearLayout.addView(linearLayout2, layoutParams);
        LinearLayout panel = panel(context);
        this.leftPortrait = new Portrait(context);
        Typeface typeface = COND;
        this.leftName = text(context, 15.0f, CREAM, typeface);
        Typeface typeface2 = COND_REG;
        this.leftRole = text(context, 11.0f, GREY, typeface2);
        TextView text = text(context, 13.0f, AMBER, typeface);
        this.leftMoney = text;
        panel.addView(personCard(context, this.leftPortrait, this.leftName, this.leftRole, z ? "У торговца:" : null, text));
        this.leftShelf = new Shelf(context, A_DROP, true);
        panel.addView(tabs(context, true));
        panel.addView(scroll(context, this.leftShelf), new LinearLayout.LayoutParams(-1, 0, 1.0f));
        linearLayout2.addView(panel, new LinearLayout.LayoutParams(0, -1, 0.395f));
        FrameLayout frameLayout = new FrameLayout(context);
        LinearLayout linearLayout3 = new LinearLayout(context);
        linearLayout3.setOrientation(1);
        linearLayout3.setPadding(dp(9.0f), dp(8.0f), dp(9.0f), dp(9.0f));
        linearLayout3.setBackground(new SolidFrame(context, 9.0f, -435155445));
        if (z) {
            this.buyTotal = dealRow(context, linearLayout3, "КУПИТЬ:", "▲");
            View view = new View(context);
            view.setBackgroundColor(1429877800);
            linearLayout3.addView(view, new LinearLayout.LayoutParams(-1, dp(1.0f)));
            this.sellTotal = dealRow(context, linearLayout3, "ПРОДАТЬ:", "▼");
        }
        TextView text2 = text(context, 17.0f, INK, typeface);
        this.dealBtn = text2;
        text2.setText(z ? "СДЕЛКА" : "ВЗЯТЬ ВСЁ");
        this.dealBtn.setGravity(17);
        this.dealBtn.setLetterSpacing(0.06f);
        this.dealBtn.setMaxLines(1);
        this.dealBtn.setAutoSizeTextTypeUniformWithConfiguration(A_TAKE_ALL, 17, 1, 2);
        this.dealBtn.setBackground(new ShopHome.FrameBg(context, ShopHome.BUY, 12.0f));
        int round = Math.round(ShopHome.BUY.inset(context, dp(12.0f), 1)) + dp(3.0f);
        this.dealBtn.setPadding(round, 0, round, 0);
        this.dealBtn.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.soc.InvOverlay$$ExternalSyntheticLambda3
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                InvOverlay.this.m8001lambda$buildVitrines$1$rustalkersocInvOverlay(z, view2);
            }
        });
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, dp(44.0f));
        layoutParams2.topMargin = dp(z ? 8.0f : 0.0f);
        linearLayout3.addView(this.dealBtn, layoutParams2);
        frameLayout.addView(linearLayout3, new FrameLayout.LayoutParams(-1, -2, 17));
        LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(0, -1, 0.21f);
        layoutParams3.leftMargin = dp(6.0f);
        layoutParams3.rightMargin = dp(6.0f);
        linearLayout2.addView(frameLayout, layoutParams3);
        LinearLayout panel2 = panel(context);
        this.rightPortrait = new Portrait(context);
        this.rightName = text(context, 15.0f, CREAM, typeface);
        TextView text3 = text(context, 11.0f, GREY, typeface2);
        text3.setText("Сталкер");
        TextView text4 = text(context, 13.0f, AMBER, typeface);
        this.rightMoney = text4;
        panel2.addView(personCard(context, this.rightPortrait, this.rightName, text3, "Мои деньги:", text4));
        this.rightShelf = new Shelf(context, A_DROP, HELMETS);
        panel2.addView(tabs(context, HELMETS));
        panel2.addView(scroll(context, this.rightShelf), new LinearLayout.LayoutParams(-1, 0, 1.0f));
        linearLayout2.addView(panel2, new LinearLayout.LayoutParams(0, -1, 0.395f));
        FrameLayout frameLayout2 = new FrameLayout(context);
        this.detail = frameLayout2;
        frameLayout2.setVisibility(A_TAKE);
        this.detail.setBackgroundColor(-1342177280);
        this.detail.setClickable(true);
        this.detail.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.soc.InvOverlay$$ExternalSyntheticLambda4
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                InvOverlay.this.m8002lambda$buildVitrines$2$rustalkersocInvOverlay(view2);
            }
        });
        this.content.addView(this.detail, new FrameLayout.LayoutParams(-1, -1));
    }

    /* renamed from: lambda$buildVitrines$1$ru-stalker-soc-InvOverlay, reason: not valid java name */
    /* synthetic */ void m8001lambda$buildVitrines$1$rustalkersocInvOverlay(boolean z, View view) {
        press(view);
        act(z ? A_DEAL : A_TAKE_ALL, 0, 1);
    }

    /* renamed from: lambda$buildVitrines$2$ru-stalker-soc-InvOverlay, reason: not valid java name */
    /* synthetic */ void m8002lambda$buildVitrines$2$rustalkersocInvOverlay(View view) {
        hideDetail();
    }

    private void bindVitrines() {
        String str;
        int i = this.mode;
        boolean z = HELMETS;
        boolean z2 = i == 2;
        int parseInt = parseInt(h(1));
        int parseInt2 = parseInt(h(2));
        String clean = TalkOverlay.clean(h(3));
        this.moneyTop.setText(rub(parseInt));
        TextView textView = this.titleSub;
        if (z2) {
            str = (clean.isEmpty() ? "Торговец" : clean) + " · " + TalkOverlay.factionName(h(A_CLOSE));
        } else {
            str = clean.isEmpty() ? "Тайник" : clean;
        }
        textView.setText(str);
        this.leftName.setText(clean.isEmpty() ? "ТАЙНИК" : clean.toUpperCase(Locale.ROOT));
        this.leftRole.setText(z2 ? "Торговец · " + TalkOverlay.factionName(h(A_CLOSE)) : clean.isEmpty() ? "Ящик" : "Тело");
        TextView textView2 = this.leftMoney;
        if (textView2 != null) {
            textView2.setText((!z2 || parseInt2 < 0) ? "" : rub(parseInt2));
        }
        this.rightName.setText(TalkOverlay.clean(h(A_TAKE_ALL)).isEmpty() ? "ВЫ" : TalkOverlay.clean(h(A_TAKE_ALL)));
        this.rightMoney.setText(rub(parseInt));
        this.leftPortrait.setSpec(h(A_TO_BUY));
        this.rightPortrait.setSpec(h(A_TO_SELL));
        ArrayList arrayList = new ArrayList();
        ArrayList arrayList2 = new ArrayList();
        for (Item item : this.items) {
            if (item.list.equals("r") || item.list.equals("rs")) {
                if (matches(item, this.rightFilter)) {
                    arrayList2.add(item);
                }
            } else if (matches(item, this.leftFilter)) {
                arrayList.add(item);
            }
        }
        this.leftShelf.set(merge(arrayList));
        this.rightShelf.set(merge(arrayList2));
        if (z2) {
            int parseInt3 = parseInt(h(A_TAKE));
            int parseInt4 = parseInt(h(A_PUT));
            this.buyTotal.setText(rub(parseInt3));
            this.sellTotal.setText(rub(parseInt4));
            if (parseInt3 > 0 || parseInt4 > 0) {
                z = true;
            }
            this.dealBtn.setAlpha(z ? 1.0f : 0.45f);
            this.dealBtn.setEnabled(z);
        }
    }

    private List<Tile> merge(List<Item> list) {
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        for (Item item : list) {
            String str = item.section + "\u0001" + ((item.cond < 0 || item.count != 1) ? 0 : item.id);
            Tile tile = (Tile) linkedHashMap.get(str);
            if (tile == null) {
                tile = new Tile();
                linkedHashMap.put(str, tile);
            }
            if (item.inDeal()) {
                tile.deal += item.count;
                tile.dealItem = item;
            } else {
                tile.free += item.count;
                tile.item = item;
            }
        }
        ArrayList arrayList = new ArrayList();
        for (Tile tile2 : linkedHashMap.values()) {
            if (tile2.item == null) {
                tile2.item = tile2.dealItem;
            }
            arrayList.add(tile2);
        }
        arrayList.sort(TILE_ORDER);
        return arrayList;
    }

    static /* synthetic */ int lambda$static$3(Tile tile, Tile tile2) {
        int compare = Integer.compare(CAT_ORDER.indexOf(category(tile.item)), CAT_ORDER.indexOf(category(tile2.item)));
        if (compare != 0) {
            return compare;
        }
        int compareTo = tile.item.name.compareTo(tile2.item.name);
        if (compareTo != 0) {
            return compareTo;
        }
        int compareTo2 = tile.item.section.compareTo(tile2.item.section);
        return compareTo2 != 0 ? compareTo2 : Integer.compare(tile.item.id, tile2.item.id);
    }

    static final class Tile {
        int deal;
        Item dealItem;
        int free;
        Item item;

        Tile() {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void tapTile(Tile tile, boolean z) {
        if (this.mode == 4) {
            act(z ? A_TAKE : A_PUT, tile.item.id, 1);
            return;
        }
        if (tile.free > 0 && tile.item != null && !tile.item.inDeal()) {
            if (z || !tile.item.has('q')) {
                act(z ? A_TO_BUY : A_TO_SELL, tile.item.id, 1);
                return;
            }
            return;
        }
        if (tile.dealItem != null) {
            act(A_UNDEAL, tile.dealItem.id, 1);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showDetail(final Tile tile, final boolean z) {
        LinearLayout linearLayout;
        Context context;
        final Item item = tile.item;
        Context context2 = getContext();
        this.detail.removeAllViews();
        LinearLayout linearLayout2 = new LinearLayout(context2);
        linearLayout2.setOrientation(0);
        linearLayout2.setPadding(dp(14.0f), dp(12.0f), dp(14.0f), dp(12.0f));
        linearLayout2.setBackground(new SolidFrame(context2, 16.0f, -149942773));
        linearLayout2.setClickable(true);
        LinearLayout linearLayout3 = new LinearLayout(context2);
        linearLayout3.setOrientation(1);
        linearLayout3.addView(new BigIcon(context2, item.icon), new LinearLayout.LayoutParams(dp(130.0f), dp(100.0f)));
        LinearLayout linearLayout4 = new LinearLayout(context2);
        linearLayout4.setOrientation(1);
        linearLayout4.setPadding(0, dp(6.0f), 0, 0);
        linearLayout4.addView(stat(context2, "Вес", String.format(Locale.ROOT, "%.2f кг", Float.valueOf(item.weight))));
        if (item.cond >= 0) {
            linearLayout4.addView(stat(context2, "Состояние", item.cond + " %"));
        }
        if (tile.free + tile.deal > 1) {
            linearLayout4.addView(stat(context2, "Количество", String.valueOf(tile.free + tile.deal)));
        }
        if (this.mode == 2 && item.price > 0) {
            linearLayout4.addView(stat(context2, z ? "Цена" : "Продажа", rub(item.price)));
        }
        linearLayout3.addView(linearLayout4, new LinearLayout.LayoutParams(dp(130.0f), -2));
        linearLayout2.addView(linearLayout3);
        LinearLayout linearLayout5 = new LinearLayout(context2);
        linearLayout5.setOrientation(1);
        linearLayout5.setPadding(dp(14.0f), 0, 0, 0);
        TextView text = text(context2, 16.0f, AMBER, COND);
        text.setText(item.name);
        linearLayout5.addView(text);
        TextView text2 = text(context2, 12.0f, CREAM, COND_REG);
        text2.setText(item.desc);
        text2.setLineSpacing(dp(2.0f), 1.0f);
        ScrollView scrollView = new ScrollView(context2);
        scrollView.addView(text2);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, 0, 1.0f);
        layoutParams.topMargin = dp(8.0f);
        linearLayout5.addView(scrollView, layoutParams);
        final int[] iArr = {1};
        int i = tile.free;
        if (i > 1) {
            linearLayout5.addView(stepper(context2, iArr, i));
        }
        LinearLayout linearLayout6 = new LinearLayout(context2);
        linearLayout6.setOrientation(0);
        linearLayout6.setPadding(0, dp(8.0f), 0, 0);
        if (this.mode == 2) {
            if (tile.free <= 0 || (!z && item.has('q'))) {
                context = context2;
                linearLayout = linearLayout6;
            } else {
                String str = z ? "КУПИТЬ" : "ПРОДАТЬ";
                Runnable runnable = new Runnable() { // from class: ru.stalker.soc.InvOverlay$$ExternalSyntheticLambda7
                    @Override // java.lang.Runnable
                    public final void run() {
                        InvOverlay.this.m8004lambda$showDetail$4$rustalkersocInvOverlay(z, item, iArr);
                    }
                };
                context = context2;
                linearLayout = linearLayout6;
                addAct(context, linearLayout, str, true, runnable);
            }
            if (tile.deal > 0 && tile.dealItem != null) {
                addAct(context, linearLayout, "УБРАТЬ ИЗ СДЕЛКИ", HELMETS, new Runnable() { // from class: ru.stalker.soc.InvOverlay$$ExternalSyntheticLambda8
                    @Override // java.lang.Runnable
                    public final void run() {
                        InvOverlay.this.m8005lambda$showDetail$5$rustalkersocInvOverlay(tile);
                    }
                });
            }
        } else {
            String str2 = z ? "ВЗЯТЬ" : "ПОЛОЖИТЬ";
            Runnable runnable2 = new Runnable() { // from class: ru.stalker.soc.InvOverlay$$ExternalSyntheticLambda9
                @Override // java.lang.Runnable
                public final void run() {
                    InvOverlay.this.m8006lambda$showDetail$6$rustalkersocInvOverlay(z, item, iArr);
                }
            };
            linearLayout = linearLayout6;
            addAct(context2, linearLayout, str2, true, runnable2);
        }
        linearLayout5.addView(linearLayout);
        linearLayout2.addView(linearLayout5, new LinearLayout.LayoutParams(0, -1, 1.0f));
        this.detail.addView(linearLayout2, new FrameLayout.LayoutParams(Math.min(getWidth() - dp(60.0f), dp(600.0f)), Math.min(getHeight() - dp(50.0f), dp(270.0f)), 17));
        this.detail.setVisibility(0);
        this.detail.setAlpha(0.0f);
        this.detail.animate().alpha(1.0f).setDuration(140L).start();
    }

    /* renamed from: lambda$showDetail$4$ru-stalker-soc-InvOverlay, reason: not valid java name */
    /* synthetic */ void m8004lambda$showDetail$4$rustalkersocInvOverlay(boolean z, Item item, int[] iArr) {
        act(z ? A_TO_BUY : A_TO_SELL, item.id, iArr[0]);
    }

    /* renamed from: lambda$showDetail$5$ru-stalker-soc-InvOverlay, reason: not valid java name */
    /* synthetic */ void m8005lambda$showDetail$5$rustalkersocInvOverlay(Tile tile) {
        act(A_UNDEAL, tile.dealItem.id, tile.deal);
    }

    /* renamed from: lambda$showDetail$6$ru-stalker-soc-InvOverlay, reason: not valid java name */
    /* synthetic */ void m8006lambda$showDetail$6$rustalkersocInvOverlay(boolean z, Item item, int[] iArr) {
        act(z ? A_TAKE : A_PUT, item.id, iArr[0]);
    }

    private void hideDetail() {
        FrameLayout frameLayout = this.detail;
        if (frameLayout == null) {
            return;
        }
        frameLayout.setVisibility(A_TAKE);
        this.detail.removeAllViews();
    }

    private void buildDoll() {
        Context context = getContext();
        LinearLayout linearLayout = new LinearLayout(context);
        boolean z = true;
        linearLayout.setOrientation(1);
        float f = 4.0f;
        linearLayout.setPadding(dp(8.0f), dp(4.0f), dp(8.0f), dp(6.0f));
        this.content.addView(linearLayout, new FrameLayout.LayoutParams(-1, -1));
        linearLayout.addView(topBar(context, "РЮКЗАК"), new LinearLayout.LayoutParams(-1, dp(40.0f)));
        LinearLayout linearLayout2 = new LinearLayout(context);
        linearLayout2.setOrientation(0);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, 0, 1.0f);
        layoutParams.topMargin = dp(6.0f);
        linearLayout.addView(linearLayout2, layoutParams);
        LinearLayout linearLayout3 = new LinearLayout(context);
        this.catBar = linearLayout3;
        linearLayout3.setOrientation(1);
        String[][] strArr = CATS;
        int length = strArr.length;
        int i = 0;
        while (i < length) {
            final String[] strArr2 = strArr[i];
            LinearLayout linearLayout4 = new LinearLayout(context);
            linearLayout4.setOrientation(0);
            linearLayout4.setGravity(A_DETACH);
            linearLayout4.setPadding(dp(6.0f), 0, dp(f), 0);
            linearLayout4.setTag(strArr2[0]);
            boolean z2 = z;
            linearLayout4.addView(new IconRes(context, strArr2[2]), new LinearLayout.LayoutParams(dp(20.0f), dp(20.0f)));
            TextView text = text(context, 10.0f, CREAM, COND);
            text.setText(strArr2[z2 ? 1 : 0]);
            text.setPadding(dp(6.0f), 0, 0, 0);
            text.setSingleLine(z2);
            linearLayout4.addView(text);
            linearLayout4.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.soc.InvOverlay$$ExternalSyntheticLambda10
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    InvOverlay.this.m8000lambda$buildDoll$7$rustalkersocInvOverlay(strArr2, view);
                }
            });
            LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, 0, 1.0f);
            layoutParams2.bottomMargin = dp(3.0f);
            this.catBar.addView(linearLayout4, layoutParams2);
            i++;
            z = true;
            f = 4.0f;
        }
        linearLayout2.addView(this.catBar, new LinearLayout.LayoutParams(dp(112.0f), -1));
        this.doll = new Doll(context);
        LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(0, -1, 0.44f);
        layoutParams3.leftMargin = dp(6.0f);
        linearLayout2.addView(this.doll, layoutParams3);
        LinearLayout linearLayout5 = new LinearLayout(context);
        linearLayout5.setOrientation(1);
        LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(0, -1, 0.56f);
        layoutParams4.leftMargin = dp(6.0f);
        linearLayout2.addView(linearLayout5, layoutParams4);
        LinearLayout panel = panel(context);
        Typeface typeface = COND;
        TextView text2 = text(context, 11.0f, GREY, typeface);
        text2.setText("СОДЕРЖИМОЕ РЮКЗАКА");
        text2.setLetterSpacing(0.08f);
        panel.addView(text2);
        this.bag = new Shelf(context, A_TO_BUY, HELMETS);
        LinearLayout.LayoutParams layoutParams5 = new LinearLayout.LayoutParams(-1, 0, 1.0f);
        layoutParams5.topMargin = dp(4.0f);
        panel.addView(scroll(context, this.bag), layoutParams5);
        linearLayout5.addView(panel, new LinearLayout.LayoutParams(-1, 0, 0.52f));
        LinearLayout panel2 = panel(context);
        panel2.setOrientation(0);
        panel2.setPadding(dp(8.0f), dp(7.0f), dp(8.0f), dp(7.0f));
        BigIcon bigIcon = new BigIcon(context, "");
        this.dIcon = bigIcon;
        panel2.addView(bigIcon, new LinearLayout.LayoutParams(dp(116.0f), -1));
        LinearLayout linearLayout6 = new LinearLayout(context);
        linearLayout6.setOrientation(1);
        linearLayout6.setPadding(dp(10.0f), 0, 0, 0);
        TextView text3 = text(context, 14.0f, CREAM, typeface);
        this.dName = text3;
        text3.setSingleLine(true);
        this.dName.setEllipsize(TextUtils.TruncateAt.END);
        linearLayout6.addView(this.dName);
        Typeface typeface2 = COND_REG;
        TextView text4 = text(context, 11.0f, GREY, typeface2);
        this.dStat1 = text4;
        text4.setSingleLine(true);
        this.dStat1.setEllipsize(TextUtils.TruncateAt.END);
        this.dStat1.setPadding(0, dp(2.0f), 0, dp(2.0f));
        linearLayout6.addView(this.dStat1);
        LinearLayout linearLayout7 = new LinearLayout(context);
        this.dCondRow = linearLayout7;
        linearLayout7.setOrientation(0);
        linearLayout7.setGravity(A_DETACH);
        TextView text5 = text(context, 10.0f, GREY, typeface);
        text5.setText("СОСТОЯНИЕ");
        linearLayout7.addView(text5);
        FrameLayout frameLayout = new FrameLayout(context);
        this.dCondTrack = frameLayout;
        frameLayout.setBackground(round(1711276032, 0, 0, dp(3.0f)));
        View view = new View(context);
        this.dCondBar = view;
        view.setBackground(round(GREEN, 0, 0, dp(3.0f)));
        frameLayout.addView(this.dCondBar, new FrameLayout.LayoutParams(0, dp(7.0f)));
        LinearLayout.LayoutParams layoutParams6 = new LinearLayout.LayoutParams(0, dp(7.0f), 1.0f);
        layoutParams6.leftMargin = dp(8.0f);
        layoutParams6.rightMargin = dp(8.0f);
        linearLayout7.addView(frameLayout, layoutParams6);
        TextView text6 = text(context, 10.0f, CREAM, typeface);
        this.dCondPct = text6;
        linearLayout7.addView(text6);
        linearLayout6.addView(linearLayout7);
        TextView text7 = text(context, 10.0f, GREY, typeface2);
        this.dDesc = text7;
        text7.setPadding(0, dp(3.0f), 0, 0);
        this.dDesc.setMaxLines(2);
        this.dDesc.setEllipsize(TextUtils.TruncateAt.END);
        linearLayout6.addView(this.dDesc);
        LinearLayout linearLayout8 = new LinearLayout(context);
        linearLayout8.setOrientation(0);
        this.dBtn1 = bigBtn(context, true);
        this.dBtn2 = bigBtn(context, HELMETS);
        linearLayout8.addView(this.dBtn1, new LinearLayout.LayoutParams(0, -1, 1.0f));
        this.dBtnMid = bigBtn(context, HELMETS);
        LinearLayout.LayoutParams layoutParams7 = new LinearLayout.LayoutParams(0, -1, 1.0f);
        layoutParams7.leftMargin = dp(6.0f);
        linearLayout8.addView(this.dBtnMid, layoutParams7);
        this.dBtnMid.setVisibility(A_TAKE);
        LinearLayout.LayoutParams layoutParams8 = new LinearLayout.LayoutParams(0, -1, 1.0f);
        layoutParams8.leftMargin = dp(6.0f);
        linearLayout8.addView(this.dBtn2, layoutParams8);
        linearLayout6.addView(new View(context), new LinearLayout.LayoutParams(1, 0, 1.0f));
        LinearLayout.LayoutParams layoutParams9 = new LinearLayout.LayoutParams(-1, dp(32.0f));
        layoutParams9.topMargin = dp(4.0f);
        linearLayout6.addView(linearLayout8, layoutParams9);
        panel2.addView(linearLayout6, new LinearLayout.LayoutParams(0, -1, 1.0f));
        LinearLayout.LayoutParams layoutParams10 = new LinearLayout.LayoutParams(-1, 0, 0.48f);
        layoutParams10.topMargin = dp(6.0f);
        linearLayout5.addView(panel2, layoutParams10);
    }

    /* renamed from: lambda$buildDoll$7$ru-stalker-soc-InvOverlay, reason: not valid java name */
    /* synthetic */ void m8000lambda$buildDoll$7$rustalkersocInvOverlay(String[] strArr, View view) {
        this.catFilter = strArr[0];
        bindDoll();
    }

    private void bindDoll() {
        int dp;
        int dp2;
        int i;
        int i2;
        this.moneyTop.setText(rub(parseInt(h(1))));
        for (int i3 = 0; i3 < this.catBar.getChildCount(); i3++) {
            View childAt = this.catBar.getChildAt(i3);
            if (this.catFilter.equals(childAt.getTag())) {
                dp = dp(2.0f);
                dp2 = dp(8.0f);
                i = -264623086;
                i2 = AMBER;
            } else {
                dp = dp(1.0f);
                dp2 = dp(8.0f);
                i = -871100148;
                i2 = 1429877800;
            }
            childAt.setBackground(round(i, i2, dp, dp2));
        }
        ArrayList<Item> arrayList = new ArrayList();
        HashMap hashMap = new HashMap();
        ArrayList arrayList2 = new ArrayList();
        for (Item item : this.items) {
            if (item.list.startsWith("s")) {
                hashMap.put(item.list, item);
            } else if (item.list.equals("b")) {
                arrayList2.add(item);
            } else if (matches(item, this.catFilter)) {
                arrayList.add(item);
            }
        }
        ArrayList arrayList3 = new ArrayList();
        for (Item item2 : arrayList) {
            Tile tile = new Tile();
            tile.item = item2;
            tile.free = item2.count;
            arrayList3.add(tile);
        }
        arrayList3.sort(TILE_ORDER);
        this.bag.set(arrayList3);
        this.doll.set(hashMap, arrayList2);
        Item item3 = null;
        for (Item item4 : this.items) {
            if (item4.id == this.selectedId) {
                item3 = item4;
            }
        }
        if (item3 == null && !arrayList3.isEmpty()) {
            item3 = ((Tile) arrayList3.get(0)).item;
            this.selectedId = item3.id;
        }
        showSelected(item3);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void select(Item item) {
        this.selectedId = item == null ? -1 : item.id;
        showSelected(item);
        this.bag.invalidate();
        this.doll.invalidate();
    }

    private void showSelected(final Item item) {
        String str;
        int i;
        int i2 = 4;
        String str2 = "";
        if (item == null) {
            this.dName.setText("");
            this.dStat1.setText("Выберите предмет");
            this.dDesc.setText("");
            this.dIcon.setSpec("");
            this.dBtn1.setVisibility(4);
            this.dBtn2.setVisibility(4);
            this.dBtnMid.setVisibility(A_TAKE);
            this.dCondRow.setVisibility(A_TAKE);
            return;
        }
        this.dName.setText(item.name);
        this.dStat1.setText(String.format(Locale.ROOT, "%.2f кг", Float.valueOf(item.weight)) + (item.count > 1 ? "  ·  " + item.count + " шт." : "") + "  ·  " + slotName(item.list));
        this.dDesc.setText(item.desc);
        this.dIcon.setSpec(item.icon);
        boolean z = item.cond >= 0;
        this.dCondRow.setVisibility(z ? 0 : A_TAKE);
        this.dCondPct.setText(z ? item.cond + "%" : "");
        if (z) {
            this.dCondTrack.post(new Runnable() { // from class: ru.stalker.soc.InvOverlay$$ExternalSyntheticLambda12
                @Override // java.lang.Runnable
                public final void run() {
                    InvOverlay.this.m8007lambda$showSelected$8$rustalkersocInvOverlay(item);
                }
            });
        }
        boolean z2 = item.list.startsWith("s") || item.list.equals("b");
        boolean has = item.has('u');
        int i3 = A_UNLOAD;
        if (has) {
            str2 = "ИСПОЛЬЗОВАТЬ";
            i2 = 1;
        } else if (z2) {
            str2 = "СНЯТЬ";
            i2 = 3;
        } else if (item.has('s')) {
            str2 = category(item).equals("wpn") ? "В РУКИ" : (item.section.contains("outfit") || item.section.contains("helm") || item.section.contains("exo")) ? "НАДЕТЬ" : "ЭКИПИРОВАТЬ";
            i2 = 2;
        } else if (item.has('b')) {
            str2 = "НА ПОЯС";
        } else if (item.has('w')) {
            str2 = "РАЗРЯДИТЬ";
            i2 = A_UNLOAD;
        } else if (item.has('a')) {
            i2 = A_ATTACH;
            str2 = "УСТАНОВИТЬ";
        } else {
            i2 = 0;
        }
        int i4 = item.has('q') ? 0 : A_DROP;
        if (!item.has('w') || i2 == A_UNLOAD) {
            i3 = 0;
        }
        if (z2 && item.has('x')) {
            i4 = A_DETACH;
            str = "СНЯТЬ ОБВЕСЫ";
        } else {
            str = "ВЫБРОСИТЬ";
        }
        if (i4 != 0 || i3 == 0) {
            int i5 = i3;
            i3 = i4;
            i = i5;
        } else {
            i = 0;
            str = "РАЗРЯДИТЬ";
        }
        setBtn(this.dBtn1, str2, i2, item.id);
        setBtn(this.dBtn2, str, i3, item.id);
        setBtn(this.dBtnMid, "РАЗРЯДИТЬ", i, item.id);
        if (i == 0) {
            this.dBtnMid.setVisibility(A_TAKE);
        }
        float f = i != 0 ? 11.0f : 13.0f;
        TextView[] textViewArr = {this.dBtn1, this.dBtnMid, this.dBtn2};
        for (int i6 = 0; i6 < 3; i6++) {
            textViewArr[i6].setTextSize(2, f);
        }
    }

    /* renamed from: lambda$showSelected$8$ru-stalker-soc-InvOverlay, reason: not valid java name */
    /* synthetic */ void m8007lambda$showSelected$8$rustalkersocInvOverlay(Item item) {
        ViewGroup.LayoutParams layoutParams = this.dCondBar.getLayoutParams();
        layoutParams.width = (this.dCondTrack.getWidth() * item.cond) / 100;
        this.dCondBar.setLayoutParams(layoutParams);
        this.dCondBar.setBackground(round(item.cond > 60 ? GREEN : item.cond > 30 ? AMBER : RED, 0, 0, dp(3.0f)));
    }

    private void setBtn(TextView textView, String str, final int i, final int i2) {
        textView.setVisibility(i == 0 ? 4 : 0);
        textView.setText(str);
        textView.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.soc.InvOverlay$$ExternalSyntheticLambda11
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                InvOverlay.this.m8003lambda$setBtn$9$rustalkersocInvOverlay(i, i2, view);
            }
        });
    }

    /* renamed from: lambda$setBtn$9$ru-stalker-soc-InvOverlay, reason: not valid java name */
    /* synthetic */ void m8003lambda$setBtn$9$rustalkersocInvOverlay(int i, int i2, View view) {
        press(view);
        act(i, i2, 1);
    }

    private final class Doll extends View {
        private List<Item> belt;
        private final List<RectF> beltRects;
        private String down;
        private final RectF fig;
        private Bitmap figure;
        private final Paint p;
        private final Map<String, RectF> slots;
        private final Paint t;
        private Map<String, Item> worn;

        Doll(Context context) {
            super(context);
            this.worn = new HashMap();
            this.belt = new ArrayList();
            this.p = new Paint(3);
            Paint paint = new Paint(1);
            this.t = paint;
            this.slots = new LinkedHashMap();
            this.beltRects = new ArrayList();
            this.fig = new RectF();
            paint.setTypeface(InvOverlay.COND);
            this.figure = ShopHome.bmp(context, "inv_doll");
        }

        void set(Map<String, Item> map, List<Item> list) {
            this.worn = map;
            this.belt = list;
            invalidate();
        }

        private RectF frac(float f, float f2, float f3, float f4) {
            float width = getWidth();
            float height = getHeight();
            return new RectF(f * width, f2 * height, width * f3, height * f4);
        }

        private void layoutSlots() {
            float width = getWidth();
            float height = getHeight();
            float f = 0.8f * height;
            float f2 = width / 2.0f;
            float width2 = (this.figure != null ? (r3.getWidth() * f) / this.figure.getHeight() : 0.4f * f) / 2.0f;
            this.fig.set(f2 - width2, 0.0f, f2 + width2, f);
            this.slots.clear();
            this.slots.put("s2", frac(0.035f, 0.025f, 0.295f, 0.25f));
            this.slots.put("s1", frac(0.035f, 0.33f, 0.295f, 0.47f));
            this.slots.put("s3", frac(0.705f, 0.025f, 0.965f, 0.43f));
            this.slots.put("s6", frac(0.705f, 0.49f, 0.965f, 0.695f));
            this.slots.put("s4", new RectF(this.fig.left + (this.fig.width() * 0.17f), this.fig.top + (this.fig.height() * 0.205f), this.fig.left + (this.fig.width() * 0.77f), this.fig.top + (this.fig.height() * 0.51f)));
            this.beltRects.clear();
            float f3 = 0.035f * width;
            float dp = InvOverlay.this.dp(5.0f);
            float f4 = (((width * 0.965f) - f3) - (4 * dp)) / InvOverlay.A_DROP;
            for (int i = 0; i < InvOverlay.A_DROP; i++) {
                float f5 = (i * (f4 + dp)) + f3;
                this.beltRects.add(new RectF(f5, f, f5 + f4, 0.935f * height));
            }
        }

        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Type inference failed for: r18v2 */
        /* JADX WARN: Type inference failed for: r18v3 */
        /* JADX WARN: Type inference failed for: r18v4 */
        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            boolean z;
            ?? r18;
            RectF rectF;
            layoutSlots();
            float width = getWidth();
            float height = getHeight();
            RectF rectF2 = new RectF(0.0f, 0.0f, width, height);
            this.p.setShader(new LinearGradient(0.0f, 0.0f, 0.0f, height, -14935531, -16053752, Shader.TileMode.CLAMP));
            canvas.drawRoundRect(rectF2, InvOverlay.this.dp(10.0f), InvOverlay.this.dp(10.0f), this.p);
            this.p.setShader(null);
            Bitmap bitmap = this.figure;
            if (bitmap != null) {
                canvas.drawBitmap(bitmap, (Rect) null, this.fig, this.p);
            }
            this.p.setStyle(Paint.Style.STROKE);
            this.p.setStrokeWidth(InvOverlay.this.dp(1.0f));
            this.p.setColor(1429877800);
            canvas.drawRoundRect(rectF2, InvOverlay.this.dp(10.0f), InvOverlay.this.dp(10.0f), this.p);
            this.p.setStyle(Paint.Style.FILL);
            String[][] strArr = {new String[]{"s5", "ГОЛОВА"}, new String[]{"s3", "ОРУЖИЕ"}, new String[]{"s2", "ПИСТОЛЕТ"}, new String[]{"s1", "НОЖ"}, new String[]{"s6", "ДЕТЕКТОР"}, new String[]{"s4", "КОСТЮМ"}};
            this.t.setTextSize(InvOverlay.this.dp(9.0f));
            char c = 0;
            int i = 0;
            while (i < InvOverlay.A_TO_BUY) {
                String[] strArr2 = strArr[i];
                RectF rectF3 = this.slots.get(strArr2[c]);
                if (rectF3 != null) {
                    Item item = this.worn.get(strArr2[c]);
                    boolean equals = strArr2[c].equals("s4");
                    if (equals) {
                        r18 = 1;
                        z = equals;
                        rectF = new RectF(rectF3.left, rectF3.top, rectF3.right, rectF3.bottom - InvOverlay.this.dp(13.0f));
                    } else {
                        z = equals;
                        r18 = 1;
                        rectF = rectF3;
                    }
                    drawSlot(canvas, rectF, item, (item == null || item.id != InvOverlay.this.selectedId) ? InvOverlay.HELMETS : r18);
                    this.t.setColor(item != null ? InvOverlay.CREAM : InvOverlay.GREY);
                    this.t.setTextAlign(z ? Paint.Align.CENTER : Paint.Align.LEFT);
                    if (z) {
                        this.p.setColor(-435352566);
                        canvas.drawRect(rectF3.left, rectF3.bottom - InvOverlay.this.dp(12.0f), rectF3.right, rectF3.bottom, this.p);
                        canvas.drawText(strArr2[r18], rectF3.centerX(), rectF3.bottom - InvOverlay.this.dp(3.0f), this.t);
                    } else {
                        canvas.drawText(strArr2[r18], rectF3.left + InvOverlay.this.dp(2.0f), rectF3.bottom + InvOverlay.this.dp(11.0f), this.t);
                    }
                }
                i++;
                c = 0;
            }
            int i2 = 0;
            while (i2 < this.beltRects.size()) {
                Item item2 = i2 < this.belt.size() ? this.belt.get(i2) : null;
                drawSlot(canvas, this.beltRects.get(i2), item2, (item2 == null || item2.id != InvOverlay.this.selectedId) ? InvOverlay.HELMETS : true);
                i2++;
            }
            this.t.setColor(InvOverlay.GREY);
            this.t.setTextAlign(Paint.Align.CENTER);
            canvas.drawText("АРТЕФАКТЫ", width / 2.0f, height - InvOverlay.this.dp(4.0f), this.t);
        }

        private void drawSlot(Canvas canvas, RectF rectF, Item item, boolean z) {
            this.p.setColor(-653259253);
            canvas.drawRoundRect(rectF, InvOverlay.this.dp(8.0f), InvOverlay.this.dp(8.0f), this.p);
            this.p.setStyle(Paint.Style.STROKE);
            this.p.setStrokeWidth(InvOverlay.this.dp(z ? 2.0f : 1.0f));
            this.p.setColor(z ? InvOverlay.AMBER : -2007347136);
            canvas.drawRoundRect(rectF, InvOverlay.this.dp(8.0f), InvOverlay.this.dp(8.0f), this.p);
            this.p.setStyle(Paint.Style.FILL);
            if (item == null) {
                return;
            }
            this.p.setAlpha(255);
            Bitmap bitmap = (Bitmap) InvOverlay.this.icons.get(item.icon);
            RectF rectF2 = new RectF(rectF.left + InvOverlay.this.dp(5.0f), rectF.top + InvOverlay.this.dp(5.0f), rectF.right - InvOverlay.this.dp(5.0f), rectF.bottom - InvOverlay.this.dp(11.0f));
            if (bitmap != null && rectF2.height() > rectF2.width() * 1.3f && bitmap.getWidth() > bitmap.getHeight() * 1.3f) {
                canvas.save();
                canvas.rotate(-90.0f, rectF2.centerX(), rectF2.centerY());
                InvOverlay.this.drawFit(canvas, bitmap, new RectF(rectF2.centerX() - (rectF2.height() / 2.0f), rectF2.centerY() - (rectF2.width() / 2.0f), rectF2.centerX() + (rectF2.height() / 2.0f), rectF2.centerY() + (rectF2.width() / 2.0f)), this.p);
                canvas.restore();
            } else if (bitmap != null) {
                InvOverlay.this.drawFit(canvas, bitmap, rectF2, this.p);
            }
            if (item.cond >= 0) {
                InvOverlay.this.drawCond(canvas, rectF, item.cond, this.p);
            }
        }

        /* JADX WARN: Removed duplicated region for block: B:39:0x00ad  */
        @Override // android.view.View
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public boolean onTouchEvent(android.view.MotionEvent r8) {
            /*
                r7 = this;
                java.util.Map<java.lang.String, android.graphics.RectF> r0 = r7.slots
                java.util.Set r0 = r0.entrySet()
                java.util.Iterator r0 = r0.iterator()
                r1 = 0
                r2 = r1
            Lc:
                boolean r3 = r0.hasNext()
                if (r3 == 0) goto L33
                java.lang.Object r3 = r0.next()
                java.util.Map$Entry r3 = (java.util.Map.Entry) r3
                java.lang.Object r4 = r3.getValue()
                android.graphics.RectF r4 = (android.graphics.RectF) r4
                float r5 = r8.getX()
                float r6 = r8.getY()
                boolean r4 = r4.contains(r5, r6)
                if (r4 == 0) goto Lc
                java.lang.Object r2 = r3.getKey()
                java.lang.String r2 = (java.lang.String) r2
                goto Lc
            L33:
                r0 = 0
            L34:
                java.util.List<android.graphics.RectF> r3 = r7.beltRects
                int r3 = r3.size()
                java.lang.String r4 = "b"
                if (r0 >= r3) goto L63
                java.util.List<android.graphics.RectF> r3 = r7.beltRects
                java.lang.Object r3 = r3.get(r0)
                android.graphics.RectF r3 = (android.graphics.RectF) r3
                float r5 = r8.getX()
                float r6 = r8.getY()
                boolean r3 = r3.contains(r5, r6)
                if (r3 == 0) goto L60
                java.lang.StringBuilder r2 = new java.lang.StringBuilder
                r2.<init>(r4)
                r2.append(r0)
                java.lang.String r2 = r2.toString()
            L60:
                int r0 = r0 + 1
                goto L34
            L63:
                int r0 = r8.getActionMasked()
                r3 = 1
                if (r0 != 0) goto L6d
                r7.down = r2
                return r3
            L6d:
                int r8 = r8.getActionMasked()
                if (r8 != r3) goto Lb2
                if (r2 == 0) goto Lb2
                java.lang.String r8 = r7.down
                boolean r8 = r2.equals(r8)
                if (r8 == 0) goto Lb2
                boolean r8 = r2.startsWith(r4)
                if (r8 == 0) goto La2
                java.lang.String r8 = r2.substring(r3)
                int r8 = java.lang.Integer.parseInt(r8)
                java.util.List<ru.stalker.soc.InvOverlay$Item> r0 = r7.belt
                int r0 = r0.size()
                if (r8 >= r0) goto Lab
                java.util.List<ru.stalker.soc.InvOverlay$Item> r8 = r7.belt
                java.lang.String r0 = r2.substring(r3)
                int r0 = java.lang.Integer.parseInt(r0)
                java.lang.Object r8 = r8.get(r0)
                goto La8
            La2:
                java.util.Map<java.lang.String, ru.stalker.soc.InvOverlay$Item> r8 = r7.worn
                java.lang.Object r8 = r8.get(r2)
            La8:
                r1 = r8
                ru.stalker.soc.InvOverlay$Item r1 = (ru.stalker.soc.InvOverlay.Item) r1
            Lab:
                if (r1 == 0) goto Lb2
                ru.stalker.soc.InvOverlay r8 = ru.stalker.soc.InvOverlay.this
                ru.stalker.soc.InvOverlay.m7993$$Nest$mselect(r8, r1)
            Lb2:
                return r3
            */
            throw new UnsupportedOperationException("Method not decompiled: ru.stalker.soc.InvOverlay.Doll.onTouchEvent(android.view.MotionEvent):boolean");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    final class Shelf extends View {
        private int columns;
        private float downX;
        private float downY;
        private boolean left;
        private final Runnable longPress;
        private final int maxColumns;
        private final Paint p;
        private int pressed;
        private final Paint t;
        private final List<Tile> tiles;

        /* renamed from: lambda$new$0$ru-stalker-soc-InvOverlay$Shelf, reason: not valid java name */
        /* synthetic */ void m8012lambda$new$0$rustalkersocInvOverlay$Shelf() {
            int i = this.pressed;
            if (i < 0 || i >= this.tiles.size()) {
                return;
            }
            Tile tile = this.tiles.get(this.pressed);
            this.pressed = -1;
            invalidate();
            performHapticFeedback(0);
            if (InvOverlay.this.mode == 1) {
                InvOverlay.this.select(tile.item);
            } else {
                InvOverlay.this.showDetail(tile, this.left);
            }
        }

        Shelf(Context context, int i, boolean z) {
            super(context);
            this.tiles = new ArrayList();
            this.p = new Paint(3);
            Paint paint = new Paint(1);
            this.t = paint;
            this.pressed = -1;
            this.longPress = new Runnable() { // from class: ru.stalker.soc.InvOverlay$Shelf$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    InvOverlay.Shelf.this.m8012lambda$new$0$rustalkersocInvOverlay$Shelf();
                }
            };
            this.maxColumns = i;
            this.columns = i;
            this.left = z;
            paint.setTypeface(InvOverlay.COND);
        }

        void set(List<Tile> list) {
            this.tiles.clear();
            this.tiles.addAll(list);
            requestLayout();
            invalidate();
        }

        private float cell() {
            return getWidth() / this.columns;
        }

        @Override // android.view.View
        protected void onMeasure(int i, int i2) {
            int size = View.MeasureSpec.getSize(i);
            float f = size;
            int max = Math.max(3, Math.min(this.maxColumns, (int) (f / InvOverlay.this.dp(54.0f))));
            this.columns = max;
            float f2 = f / max;
            int size2 = this.tiles.size();
            int i3 = this.columns;
            int max2 = ((int) (Math.max(1, ((size2 + i3) - 1) / i3) * f2 * 0.86f)) + InvOverlay.this.dp(4.0f);
            if (View.MeasureSpec.getMode(i2) == 1073741824) {
                max2 = Math.max(max2, View.MeasureSpec.getSize(i2));
            }
            setMeasuredDimension(size, max2);
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float f;
            InvOverlay invOverlay;
            float f2;
            float f3;
            float f4;
            char c;
            float f5;
            char c2;
            float cell = cell();
            float f6 = 0.86f * cell;
            float dp = InvOverlay.this.dp(3.0f);
            int max = Math.max(this.tiles.size(), ((int) (getHeight() / f6)) * this.columns);
            int size = this.tiles.size();
            while (true) {
                f = 2.0f;
                if (size >= max) {
                    break;
                }
                int i = this.columns;
                float f7 = dp / 2.0f;
                float f8 = ((size % i) * cell) + f7;
                float f9 = ((size / i) * f6) + f7;
                RectF rectF = new RectF(f8, f9, (f8 + cell) - dp, (f9 + f6) - dp);
                this.p.setColor(-1727263991);
                canvas.drawRoundRect(rectF, InvOverlay.this.dp(5.0f), InvOverlay.this.dp(5.0f), this.p);
                this.p.setStyle(Paint.Style.STROKE);
                this.p.setStrokeWidth(InvOverlay.this.dp(1.0f));
                this.p.setColor(1076832800);
                canvas.drawRoundRect(rectF, InvOverlay.this.dp(5.0f), InvOverlay.this.dp(5.0f), this.p);
                this.p.setStyle(Paint.Style.FILL);
                size++;
            }
            int i2 = 0;
            while (i2 < this.tiles.size()) {
                Tile tile = this.tiles.get(i2);
                Item item = tile.item;
                int i3 = this.columns;
                float f10 = dp / f;
                float f11 = ((i2 % i3) * cell) + f10;
                float f12 = ((i2 / i3) * f6) + f10;
                RectF rectF2 = new RectF(f11, f12, (f11 + cell) - dp, (f12 + f6) - dp);
                boolean z = (InvOverlay.this.mode == 1 && item.id == InvOverlay.this.selectedId) ? true : InvOverlay.HELMETS;
                boolean z2 = tile.deal > 0 ? true : InvOverlay.HELMETS;
                boolean z3 = (InvOverlay.this.mode != 2 || this.left || item.price > 0 || z2) ? InvOverlay.HELMETS : true;
                Paint paint = this.p;
                float f13 = rectF2.top;
                float f14 = rectF2.bottom;
                int i4 = this.pressed;
                paint.setShader(new LinearGradient(0.0f, f13, 0.0f, f14, i2 == i4 ? -261468128 : z2 ? -263900140 : -266462185, i2 == i4 ? -264229102 : z2 ? -265806324 : -267448821, Shader.TileMode.CLAMP));
                canvas.drawRoundRect(rectF2, InvOverlay.this.dp(5.0f), InvOverlay.this.dp(5.0f), this.p);
                this.p.setShader(null);
                this.p.setStyle(Paint.Style.STROKE);
                this.p.setStrokeWidth(InvOverlay.this.dp((z || z2) ? 2.0f : 1.0f));
                this.p.setColor((z || z2) ? InvOverlay.AMBER : item.has('q') ? -860845510 : -2141564864);
                canvas.drawRoundRect(rectF2, InvOverlay.this.dp(5.0f), InvOverlay.this.dp(5.0f), this.p);
                this.p.setStyle(Paint.Style.FILL);
                Bitmap bitmap = (Bitmap) InvOverlay.this.icons.get(item.icon);
                if (InvOverlay.this.mode == 2) {
                    invOverlay = InvOverlay.this;
                    f2 = 13.0f;
                } else {
                    invOverlay = InvOverlay.this;
                    f2 = 7.0f;
                }
                float dp2 = invOverlay.dp(f2);
                this.p.setAlpha(z3 ? 90 : 255);
                if (bitmap != null) {
                    f3 = cell;
                    f4 = f6;
                    InvOverlay.this.drawFit(canvas, bitmap, new RectF(rectF2.left + InvOverlay.this.dp(3.0f), rectF2.top + InvOverlay.this.dp(5.0f), rectF2.right - InvOverlay.this.dp(3.0f), rectF2.bottom - dp2), this.p);
                } else {
                    f3 = cell;
                    f4 = f6;
                }
                this.p.setAlpha(255);
                int i5 = InvOverlay.this.mode == 2 ? tile.free + tile.deal : tile.free;
                if (i5 > 1 || (InvOverlay.this.mode == 1 && item.count > 1)) {
                    this.t.setColor(InvOverlay.CREAM);
                    this.t.setTextSize(InvOverlay.this.dp(10.0f));
                    this.t.setTextAlign(Paint.Align.RIGHT);
                    if (InvOverlay.this.mode == 1) {
                        i5 = item.count;
                    }
                    canvas.drawText("x" + i5, rectF2.right - InvOverlay.this.dp(4.0f), rectF2.top + InvOverlay.this.dp(11.0f), this.t);
                }
                if (z2) {
                    this.t.setColor(InvOverlay.INK);
                    this.t.setTextSize(InvOverlay.this.dp(9.0f));
                    this.t.setTextAlign(Paint.Align.CENTER);
                    RectF rectF3 = new RectF(rectF2.left + InvOverlay.this.dp(3.0f), rectF2.top + InvOverlay.this.dp(3.0f), rectF2.left + InvOverlay.this.dp(26.0f), rectF2.top + InvOverlay.this.dp(15.0f));
                    this.p.setColor(InvOverlay.AMBER);
                    canvas.drawRoundRect(rectF3, InvOverlay.this.dp(8.0f), InvOverlay.this.dp(8.0f), this.p);
                    c = 0;
                    canvas.drawText("+" + tile.deal, rectF3.centerX(), rectF3.bottom - InvOverlay.this.dp(3.0f), this.t);
                } else {
                    c = 0;
                }
                float f15 = 0.0f;
                if (InvOverlay.this.mode != 2 || item.price <= 0) {
                    f5 = 2.0f;
                    c2 = 0;
                } else {
                    this.t.setColor(InvOverlay.AMBER);
                    this.t.setTextSize(InvOverlay.this.dp(10.0f));
                    this.t.setTextAlign(Paint.Align.RIGHT);
                    f5 = 2.0f;
                    c2 = 0;
                    this.t.setShadowLayer(InvOverlay.this.dp(2.0f), 0.0f, InvOverlay.this.dp(1.0f), -16777216);
                    canvas.drawText(InvOverlay.rub(item.price), rectF2.right - InvOverlay.this.dp(4.0f), rectF2.bottom - InvOverlay.this.dp(4.0f), this.t);
                    this.t.clearShadowLayer();
                }
                if (InvOverlay.this.mode != 2 && item.cond >= 0) {
                    InvOverlay.this.drawCond(canvas, rectF2, item.cond, this.p);
                }
                if (item.has('q')) {
                    if (InvOverlay.this.mode == 2 && item.price > 0) {
                        f15 = InvOverlay.this.dp(14.0f);
                    }
                    drawQuestMark(canvas, rectF2, f15);
                }
                i2++;
                f = f5;
                cell = f3;
                f6 = f4;
            }
        }

        private void drawQuestMark(Canvas canvas, RectF rectF, float f) {
            float min = Math.min(InvOverlay.this.dp(13.0f), Math.min(rectF.width(), rectF.height()) * 0.32f);
            RectF rectF2 = new RectF((rectF.right - min) - InvOverlay.this.dp(3.0f), ((rectF.bottom - min) - InvOverlay.this.dp(3.0f)) - f, rectF.right - InvOverlay.this.dp(3.0f), (rectF.bottom - InvOverlay.this.dp(3.0f)) - f);
            this.p.setColor(InvOverlay.INK);
            canvas.drawRoundRect(new RectF(rectF2.left - InvOverlay.this.dp(1.0f), rectF2.top - InvOverlay.this.dp(1.0f), rectF2.right + InvOverlay.this.dp(1.0f), rectF2.bottom + InvOverlay.this.dp(1.0f)), InvOverlay.this.dp(2.0f), InvOverlay.this.dp(2.0f), this.p);
            this.p.setColor(-1523680);
            canvas.drawRoundRect(rectF2, InvOverlay.this.dp(2.0f), InvOverlay.this.dp(2.0f), this.p);
            this.t.setColor(InvOverlay.INK);
            this.t.setTextSize(0.85f * min);
            this.t.setTextAlign(Paint.Align.CENTER);
            canvas.drawText("!", rectF2.centerX(), rectF2.bottom - (min * 0.18f), this.t);
        }

        @Override // android.view.View
        public boolean onTouchEvent(MotionEvent motionEvent) {
            float cell = cell();
            int y = (((int) (motionEvent.getY() / (0.86f * cell))) * this.columns) + ((int) (motionEvent.getX() / cell));
            int actionMasked = motionEvent.getActionMasked();
            if (actionMasked == 0) {
                this.downX = motionEvent.getX();
                this.downY = motionEvent.getY();
                if (y < 0 || y >= this.tiles.size()) {
                    y = -1;
                }
                this.pressed = y;
                if (y >= 0) {
                    InvOverlay.this.h.postDelayed(this.longPress, 420L);
                }
                invalidate();
                return true;
            }
            if (actionMasked == 1) {
                InvOverlay.this.h.removeCallbacks(this.longPress);
                int i = this.pressed;
                if (i >= 0 && i == y && i < this.tiles.size()) {
                    Tile tile = this.tiles.get(this.pressed);
                    if (InvOverlay.this.mode == 1) {
                        InvOverlay.this.select(tile.item);
                    } else {
                        InvOverlay.this.tapTile(tile, this.left);
                    }
                }
                this.pressed = -1;
                invalidate();
                return true;
            }
            if (actionMasked != 2) {
                if (actionMasked != 3) {
                    return true;
                }
                InvOverlay.this.h.removeCallbacks(this.longPress);
                this.pressed = -1;
                invalidate();
                return true;
            }
            if (Math.abs(motionEvent.getY() - this.downY) > InvOverlay.this.dp(10.0f) || Math.abs(motionEvent.getX() - this.downX) > InvOverlay.this.dp(10.0f)) {
                InvOverlay.this.h.removeCallbacks(this.longPress);
                this.pressed = -1;
                invalidate();
            }
            return true;
        }
    }

    private View topBar(Context context, String str) {
        float f;
        LinearLayout linearLayout = new LinearLayout(context);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(A_DETACH);
        Typeface typeface = COND;
        TextView text = text(context, 15.0f, INK, typeface);
        text.setText("☢");
        text.setGravity(17);
        text.setBackground(round(AMBER, 0, 0, dp(20.0f)));
        linearLayout.addView(text, new LinearLayout.LayoutParams(dp(28.0f), dp(28.0f)));
        TextView text2 = text(context, 20.0f, AMBER, typeface);
        text2.setText(str);
        text2.setLetterSpacing(0.04f);
        text2.setPadding(dp(8.0f), 0, dp(10.0f), 0);
        text2.setShadowLayer(dp(6.0f), 0.0f, dp(1.0f), -872415232);
        linearLayout.addView(text2);
        View view = new View(context);
        view.setBackgroundColor(1715090472);
        linearLayout.addView(view, new LinearLayout.LayoutParams(dp(1.0f), dp(24.0f)));
        TextView text3 = text(context, 11.0f, GREY, COND_REG);
        this.titleSub = text3;
        text3.setPadding(dp(10.0f), 0, 0, 0);
        this.titleSub.setSingleLine(true);
        this.titleSub.setEllipsize(TextUtils.TruncateAt.END);
        this.titleSub.setText(this.mode == 1 ? "Зона не прощает ошибок" : "");
        linearLayout.addView(this.titleSub, new LinearLayout.LayoutParams(0, -2, 1.0f));
        LinearLayout linearLayout2 = new LinearLayout(context);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(A_DETACH);
        linearLayout2.setPadding(dp(8.0f), 0, dp(10.0f), 0);
        linearLayout2.setBackground(round(-871100148, 1429877800, dp(1.0f), dp(8.0f)));
        linearLayout2.addView(new IconRes(context, "sh_coin"), new LinearLayout.LayoutParams(dp(18.0f), dp(18.0f)));
        TextView text4 = text(context, 14.0f, AMBER, typeface);
        this.moneyTop = text4;
        text4.setPadding(dp(6.0f), 0, 0, 0);
        linearLayout2.addView(this.moneyTop);
        linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(-2, dp(32.0f)));
        if (this.mode == 1) {
            LinearLayout linearLayout3 = new LinearLayout(context);
            linearLayout3.setOrientation(1);
            linearLayout3.setGravity(A_DETACH);
            linearLayout3.setPadding(dp(10.0f), 0, dp(10.0f), 0);
            linearLayout3.setBackground(round(-871100148, 1429877800, dp(1.0f), dp(8.0f)));
            float parseFloat = parseFloat(h(4));
            float parseFloat2 = parseFloat(h(A_DROP));
            TextView text5 = text(context, 11.0f, parseFloat > parseFloat2 ? RED : CREAM, typeface);
            text5.setText(String.format(Locale.ROOT, "%.1f / %.0f кг", Float.valueOf(parseFloat), Float.valueOf(parseFloat2)));
            linearLayout3.addView(text5);
            FrameLayout frameLayout = new FrameLayout(context);
            frameLayout.setBackground(round(1711276032, 0, 0, dp(3.0f)));
            View view2 = new View(context);
            view2.setBackground(round(parseFloat > parseFloat2 ? RED : AMBER, 0, 0, dp(3.0f)));
            frameLayout.addView(view2, new FrameLayout.LayoutParams((int) (dp(96.0f) * Math.max(0.0f, Math.min(1.0f, parseFloat2 > 0.0f ? parseFloat / parseFloat2 : 0.0f))), dp(4.0f)));
            linearLayout3.addView(frameLayout, new LinearLayout.LayoutParams(dp(96.0f), dp(4.0f)));
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, dp(32.0f));
            layoutParams.leftMargin = dp(6.0f);
            linearLayout.addView(linearLayout3, layoutParams);
            f = 10.0f;
        } else {
            f = 10.0f;
        }
        TextView text6 = text(context, f, GREY, typeface);
        text6.setText("КЛАССИКА");
        text6.setGravity(17);
        text6.setPadding(dp(8.0f), 0, dp(8.0f), 0);
        text6.setBackground(pressable(-1726738164, 1429877800));
        text6.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.soc.InvOverlay$$ExternalSyntheticLambda1
            @Override // android.view.View.OnClickListener
            public final void onClick(View view3) {
                InvOverlay.this.m8009lambda$topBar$10$rustalkersocInvOverlay(view3);
            }
        });
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-2, dp(32.0f));
        layoutParams2.leftMargin = dp(6.0f);
        linearLayout.addView(text6, layoutParams2);
        TextView text7 = text(context, 12.0f, CREAM, typeface);
        text7.setText("✕  ЗАКРЫТЬ");
        text7.setGravity(17);
        text7.setLetterSpacing(0.06f);
        text7.setPadding(dp(10.0f), 0, dp(10.0f), 0);
        text7.setBackground(pressable(-871100148, -1712803270));
        text7.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.soc.InvOverlay$$ExternalSyntheticLambda2
            @Override // android.view.View.OnClickListener
            public final void onClick(View view3) {
                InvOverlay.this.m8010lambda$topBar$11$rustalkersocInvOverlay(view3);
            }
        });
        LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-2, dp(32.0f));
        layoutParams3.leftMargin = dp(6.0f);
        linearLayout.addView(text7, layoutParams3);
        return linearLayout;
    }

    /* renamed from: lambda$topBar$10$ru-stalker-soc-InvOverlay, reason: not valid java name */
    /* synthetic */ void m8009lambda$topBar$10$rustalkersocInvOverlay(View view) {
        if (getContext() instanceof GameActivity) {
            ((GameActivity) getContext()).classicWindows();
        }
    }

    /* renamed from: lambda$topBar$11$ru-stalker-soc-InvOverlay, reason: not valid java name */
    /* synthetic */ void m8010lambda$topBar$11$rustalkersocInvOverlay(View view) {
        act(A_CLOSE, 0, 1);
    }

    private View personCard(Context context, Portrait portrait, TextView textView, TextView textView2, String str, TextView textView3) {
        LinearLayout linearLayout = new LinearLayout(context);
        linearLayout.setOrientation(0);
        linearLayout.setPadding(0, 0, 0, dp(5.0f));
        linearLayout.addView(portrait, new LinearLayout.LayoutParams(dp(64.0f), dp(46.0f)));
        LinearLayout linearLayout2 = new LinearLayout(context);
        linearLayout2.setOrientation(1);
        linearLayout2.setPadding(dp(8.0f), 0, 0, 0);
        textView.setSingleLine(true);
        textView.setEllipsize(TextUtils.TruncateAt.END);
        linearLayout2.addView(textView);
        linearLayout2.addView(textView2);
        if (str != null) {
            LinearLayout linearLayout3 = new LinearLayout(context);
            linearLayout3.setOrientation(0);
            linearLayout3.setGravity(A_DETACH);
            linearLayout3.setPadding(0, dp(3.0f), 0, 0);
            TextView text = text(context, 10.0f, GREY, COND_REG);
            text.setText(str);
            text.setSingleLine(true);
            linearLayout3.addView(text, new LinearLayout.LayoutParams(0, -2, 1.0f));
            linearLayout3.addView(textView3);
            linearLayout2.addView(linearLayout3);
        }
        linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(0, -2, 1.0f));
        return linearLayout;
    }

    private View tabs(Context context, final boolean z) {
        final LinearLayout linearLayout = new LinearLayout(context);
        linearLayout.setOrientation(0);
        String[][] strArr = {new String[]{"all", "ВСЕ"}, new String[]{"wpn", "ОРУЖИЕ"}, new String[]{"ammo", "ПАТРОНЫ"}, new String[]{"gear", "СНАРЯЖЕНИЕ"}, new String[]{"rest", "РАЗНОЕ"}};
        for (int i = 0; i < A_DROP; i++) {
            final String[] strArr2 = strArr[i];
            TextView text = text(context, 10.0f, CREAM, COND);
            text.setText(strArr2[1]);
            text.setGravity(17);
            text.setSingleLine(true);
            text.setSingleLine(HELMETS);
            text.setMaxLines(1);
            text.setAutoSizeTextTypeUniformWithConfiguration(A_TAKE, A_UNLOAD, 1, 2);
            text.setTag(strArr2[0]);
            text.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.soc.InvOverlay$$ExternalSyntheticLambda13
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    InvOverlay.this.m8008lambda$tabs$12$rustalkersocInvOverlay(z, strArr2, linearLayout, view);
                }
            });
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, dp(24.0f), strArr2[1].length() <= 3 ? 0.7f : strArr2[1].length() >= A_PUT ? 1.5f : 1.0f);
            layoutParams.rightMargin = dp(3.0f);
            linearLayout.addView(text, layoutParams);
        }
        styleTabs(linearLayout, z ? this.leftFilter : this.rightFilter);
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams2.bottomMargin = dp(4.0f);
        linearLayout.setLayoutParams(layoutParams2);
        return linearLayout;
    }

    /* renamed from: lambda$tabs$12$ru-stalker-soc-InvOverlay, reason: not valid java name */
    /* synthetic */ void m8008lambda$tabs$12$rustalkersocInvOverlay(boolean z, String[] strArr, LinearLayout linearLayout, View view) {
        if (z) {
            this.leftFilter = strArr[0];
        } else {
            this.rightFilter = strArr[0];
        }
        styleTabs(linearLayout, strArr[0]);
        bindVitrines();
    }

    private void styleTabs(LinearLayout linearLayout, String str) {
        for (int i = 0; i < linearLayout.getChildCount(); i++) {
            TextView textView = (TextView) linearLayout.getChildAt(i);
            boolean equals = str.equals(textView.getTag());
            textView.setTextColor(equals ? INK : CREAM);
            textView.setBackground(equals ? round(AMBER, 0, 0, dp(4.0f)) : round(-870705390, 1429877800, dp(1.0f), dp(4.0f)));
        }
    }

    private TextView dealRow(Context context, LinearLayout linearLayout, String str, String str2) {
        LinearLayout linearLayout2 = new LinearLayout(context);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(A_DETACH);
        linearLayout2.setPadding(0, dp(5.0f), 0, 0);
        Typeface typeface = COND;
        TextView text = text(context, 11.0f, GREY, typeface);
        text.setText(str);
        text.setSingleLine(true);
        linearLayout2.addView(text, new LinearLayout.LayoutParams(0, -2, 1.0f));
        TextView text2 = text(context, 11.0f, AMBER, typeface);
        text2.setText(str2);
        linearLayout2.addView(text2);
        linearLayout.addView(linearLayout2);
        TextView text3 = text(context, 15.0f, AMBER, typeface);
        text3.setSingleLine(true);
        text3.setText("0 RU");
        text3.setPadding(0, dp(1.0f), 0, dp(5.0f));
        linearLayout.addView(text3);
        return text3;
    }

    private View stepper(Context context, final int[] iArr, final int i) {
        LinearLayout linearLayout = new LinearLayout(context);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(A_DETACH);
        linearLayout.setPadding(0, dp(6.0f), 0, 0);
        TextView small = small(context, "−");
        TextView small2 = small(context, "+");
        TextView small3 = small(context, "ВСЕ");
        final TextView text = text(context, 15.0f, CREAM, COND);
        text.setGravity(17);
        text.setText("1");
        small.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.soc.InvOverlay$$ExternalSyntheticLambda14
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                InvOverlay.lambda$stepper$13(iArr, text, view);
            }
        });
        small2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.soc.InvOverlay$$ExternalSyntheticLambda15
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                InvOverlay.lambda$stepper$14(iArr, i, text, view);
            }
        });
        small3.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.soc.InvOverlay$$ExternalSyntheticLambda16
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                InvOverlay.lambda$stepper$15(iArr, i, text, view);
            }
        });
        linearLayout.addView(small, new LinearLayout.LayoutParams(dp(40.0f), dp(34.0f)));
        linearLayout.addView(text, new LinearLayout.LayoutParams(dp(48.0f), dp(34.0f)));
        linearLayout.addView(small2, new LinearLayout.LayoutParams(dp(40.0f), dp(34.0f)));
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(dp(56.0f), dp(34.0f));
        layoutParams.leftMargin = dp(10.0f);
        linearLayout.addView(small3, layoutParams);
        return linearLayout;
    }

    static /* synthetic */ void lambda$stepper$13(int[] iArr, TextView textView, View view) {
        int max = Math.max(1, iArr[0] - 1);
        iArr[0] = max;
        textView.setText(String.valueOf(max));
    }

    static /* synthetic */ void lambda$stepper$14(int[] iArr, int i, TextView textView, View view) {
        int min = Math.min(i, iArr[0] + 1);
        iArr[0] = min;
        textView.setText(String.valueOf(min));
    }

    static /* synthetic */ void lambda$stepper$15(int[] iArr, int i, TextView textView, View view) {
        iArr[0] = i;
        textView.setText(String.valueOf(i));
    }

    private TextView small(Context context, String str) {
        TextView text = text(context, str.length() > 1 ? 14.0f : 22.0f, CREAM, COND);
        text.setText(str);
        text.setGravity(17);
        text.setBackground(pressable(-871100148, -1712803270));
        return text;
    }

    private void addAct(Context context, LinearLayout linearLayout, String str, boolean z, final Runnable runnable) {
        TextView text = text(context, 12.0f, z ? INK : CREAM, COND);
        text.setText(str);
        text.setGravity(17);
        text.setLetterSpacing(0.05f);
        text.setPadding(dp(z ? 26.0f : 14.0f), 0, dp(z ? 26.0f : 14.0f), 0);
        text.setBackground(z ? new ShopHome.FrameBg(context, ShopHome.BUY, 12.0f) : pressable(-871100148, -1712803270));
        text.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.soc.InvOverlay$$ExternalSyntheticLambda6
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                InvOverlay.this.m7998lambda$addAct$16$rustalkersocInvOverlay(runnable, view);
            }
        });
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, dp(36.0f));
        if (linearLayout.getChildCount() > 0) {
            layoutParams.leftMargin = dp(10.0f);
        }
        linearLayout.addView(text, layoutParams);
    }

    /* renamed from: lambda$addAct$16$ru-stalker-soc-InvOverlay, reason: not valid java name */
    /* synthetic */ void m7998lambda$addAct$16$rustalkersocInvOverlay(Runnable runnable, View view) {
        runnable.run();
        hideDetail();
    }

    private TextView bigBtn(Context context, boolean z) {
        TextView text = text(context, 13.0f, z ? INK : CREAM, COND);
        text.setGravity(17);
        text.setLetterSpacing(0.05f);
        text.setBackground(z ? new ShopHome.FrameBg(context, ShopHome.BUY, 12.0f) : pressable(-535423984, -857165254));
        return text;
    }

    private View stat(Context context, String str, String str2) {
        LinearLayout linearLayout = new LinearLayout(context);
        linearLayout.setOrientation(0);
        TextView text = text(context, 11.0f, GREY, COND_REG);
        text.setText(str);
        TextView text2 = text(context, 11.0f, CREAM, COND);
        text2.setText(str2);
        linearLayout.addView(text, new LinearLayout.LayoutParams(0, -2, 1.0f));
        linearLayout.addView(text2);
        linearLayout.setPadding(0, dp(3.0f), 0, dp(3.0f));
        return linearLayout;
    }

    private LinearLayout panel(Context context) {
        LinearLayout linearLayout = new LinearLayout(context);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(dp(9.0f), dp(9.0f), dp(9.0f), dp(8.0f));
        linearLayout.setBackground(new SolidFrame(context, 10.0f, -435023856));
        return linearLayout;
    }

    private ScrollView scroll(Context context, View view) {
        ScrollView scrollView = new ScrollView(context);
        scrollView.setOverScrollMode(2);
        scrollView.setVerticalScrollBarEnabled(HELMETS);
        scrollView.setVerticalFadingEdgeEnabled(true);
        scrollView.setFadingEdgeLength(dp(18.0f));
        scrollView.setFillViewport(true);
        scrollView.addView(view);
        return scrollView;
    }

    private void press(final View view) {
        view.animate().scaleX(0.95f).scaleY(0.95f).setDuration(70L).withEndAction(new Runnable() { // from class: ru.stalker.soc.InvOverlay$$ExternalSyntheticLambda5
            @Override // java.lang.Runnable
            public final void run() {
                view.animate().scaleX(1.0f).scaleY(1.0f).setDuration(110L).start();
            }
        }).start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void drawFit(Canvas canvas, Bitmap bitmap, RectF rectF, Paint paint) {
        float min = Math.min(rectF.width() / bitmap.getWidth(), rectF.height() / bitmap.getHeight());
        float width = (bitmap.getWidth() * min) / 2.0f;
        float height = (bitmap.getHeight() * min) / 2.0f;
        canvas.drawBitmap(bitmap, (Rect) null, new RectF(rectF.centerX() - width, rectF.centerY() - height, rectF.centerX() + width, rectF.centerY() + height), paint);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void drawCond(Canvas canvas, RectF rectF, int i, Paint paint) {
        float width = rectF.width() - dp(14.0f);
        paint.setColor(1711276032);
        canvas.drawRect(dp(7.0f) + rectF.left, rectF.bottom - dp(8.0f), rectF.left + dp(7.0f) + width, rectF.bottom - dp(5.0f), paint);
        paint.setColor(i > 60 ? GREEN : i > 30 ? AMBER : RED);
        canvas.drawRect(dp(7.0f) + rectF.left, rectF.bottom - dp(8.0f), rectF.left + dp(7.0f) + ((width * i) / 100.0f), rectF.bottom - dp(5.0f), paint);
    }

    private boolean matches(Item item, String str) {
        if (str.equals("all")) {
            return true;
        }
        String category = category(item);
        if (!str.equals("rest")) {
            return category.equals(str);
        }
        if (category.equals("med") || category.equals("food") || category.equals("art") || category.equals("misc")) {
            return true;
        }
        return HELMETS;
    }

    static String category(Item item) {
        String str = item.section;
        if (str.startsWith("ammo_")) {
            return "ammo";
        }
        if ((str.startsWith("wpn_") && !str.startsWith("wpn_binoc")) || str.startsWith("grenade_")) {
            return "wpn";
        }
        if (str.startsWith("af_")) {
            return "art";
        }
        if (str.contains("outfit") || str.contains("helm") || str.contains("detector") || str.contains("exo") || str.startsWith("device_") || str.startsWith("wpn_binoc")) {
            return "gear";
        }
        if (str.contains("medkit") || str.contains("bandage") || str.contains("antirad") || str.startsWith("drug_") || str.contains("stimpack")) {
            return "med";
        }
        return item.has('u') ? "food" : "misc";
    }

    private static String slotName(String str) {
        str.hashCode();
        switch (str) {
            case "b":
                return "На поясе · артефакт";
            case "s1":
                return "На поясе · нож";
            case "s2":
                return "На поясе · пистолет";
            case "s3":
                return "В руках · основное оружие";
            case "s4":
                return "Надет · костюм";
            case "s5":
                return "Надет · шлем";
            case "s6":
                return "Детектор";
            case "s7":
                return "Рюкзак";
            default:
                return "В рюкзаке";
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    final class Portrait extends View {
        private Bitmap img;
        private final Paint p;
        private String spec;

        Portrait(Context context) {
            super(context);
            this.spec = "";
            this.p = new Paint(3);
        }

        void setSpec(final String str) {
            if (str == null || str.equals(this.spec)) {
                return;
            }
            this.spec = str;
            this.img = null;
            TalkOverlay.Icons.load(str, new TalkOverlay.Icons.Done() { // from class: ru.stalker.soc.InvOverlay$Portrait$$ExternalSyntheticLambda0
                @Override // ru.stalker.soc.TalkOverlay.Icons.Done
                public final void accept(Bitmap bitmap) {
                    InvOverlay.Portrait.this.m8011lambda$setSpec$0$rustalkersocInvOverlay$Portrait(str, bitmap);
                }
            });
            invalidate();
        }

        /* renamed from: lambda$setSpec$0$ru-stalker-soc-InvOverlay$Portrait, reason: not valid java name */
        /* synthetic */ void m8011lambda$setSpec$0$rustalkersocInvOverlay$Portrait(String str, Bitmap bitmap) {
            if (str.equals(this.spec)) {
                this.img = bitmap;
                invalidate();
            }
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            RectF rectF = new RectF(InvOverlay.this.dp(1.0f), InvOverlay.this.dp(1.0f), getWidth() - InvOverlay.this.dp(1.0f), getHeight() - InvOverlay.this.dp(1.0f));
            this.p.setStyle(Paint.Style.FILL);
            this.p.setColor(-15725046);
            canvas.drawRoundRect(rectF, InvOverlay.this.dp(8.0f), InvOverlay.this.dp(8.0f), this.p);
            if (this.img != null) {
                canvas.save();
                Path path = new Path();
                path.addRoundRect(rectF, InvOverlay.this.dp(8.0f), InvOverlay.this.dp(8.0f), Path.Direction.CW);
                canvas.clipPath(path);
                float max = Math.max(rectF.width() / this.img.getWidth(), rectF.height() / this.img.getHeight());
                float width = (this.img.getWidth() * max) / 2.0f;
                float height = (this.img.getHeight() * max) / 2.0f;
                canvas.drawBitmap(this.img, (Rect) null, new RectF(rectF.centerX() - width, rectF.centerY() - height, rectF.centerX() + width, rectF.centerY() + height), this.p);
                canvas.restore();
            }
            this.p.setStyle(Paint.Style.STROKE);
            this.p.setStrokeWidth(InvOverlay.this.dp(2.0f));
            this.p.setColor(-863344090);
            canvas.drawRoundRect(rectF, InvOverlay.this.dp(8.0f), InvOverlay.this.dp(8.0f), this.p);
            this.p.setStyle(Paint.Style.FILL);
        }
    }

    private final class BigIcon extends View {
        private final Paint p;
        private String spec;

        BigIcon(Context context, String str) {
            super(context);
            this.p = new Paint(3);
            this.spec = str;
        }

        void setSpec(String str) {
            this.spec = str;
            invalidate();
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            RectF rectF = new RectF(0.0f, 0.0f, getWidth(), getHeight());
            this.p.setShader(new LinearGradient(0.0f, 0.0f, 0.0f, getHeight(), -14540774, -15856374, Shader.TileMode.CLAMP));
            canvas.drawRoundRect(rectF, InvOverlay.this.dp(10.0f), InvOverlay.this.dp(10.0f), this.p);
            this.p.setShader(null);
            Bitmap bitmap = this.spec != null ? (Bitmap) InvOverlay.this.icons.get(this.spec) : null;
            this.p.setAlpha(255);
            if (bitmap != null) {
                InvOverlay.this.drawFit(canvas, bitmap, new RectF(rectF.left + InvOverlay.this.dp(12.0f), rectF.top + InvOverlay.this.dp(12.0f), rectF.right - InvOverlay.this.dp(12.0f), rectF.bottom - InvOverlay.this.dp(12.0f)), this.p);
            }
            this.p.setStyle(Paint.Style.STROKE);
            this.p.setStrokeWidth(InvOverlay.this.dp(1.0f));
            this.p.setColor(-2007347136);
            canvas.drawRoundRect(rectF, InvOverlay.this.dp(10.0f), InvOverlay.this.dp(10.0f), this.p);
            this.p.setStyle(Paint.Style.FILL);
        }
    }

    private final class IconRes extends View {
        private final Bitmap b;
        private final Paint p;

        IconRes(Context context, String str) {
            super(context);
            this.p = new Paint(3);
            this.b = ShopHome.bmp(context, str);
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            Bitmap bitmap = this.b;
            if (bitmap != null) {
                InvOverlay.this.drawFit(canvas, bitmap, new RectF(0.0f, 0.0f, getWidth(), getHeight()), this.p);
            }
        }
    }

    private static final class SolidFrame extends Drawable {
        private final Paint fill;
        private final ShopHome.FrameBg frame;
        private final float inset;
        private final RectF r;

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

        SolidFrame(Context context, float f, int i) {
            Paint paint = new Paint(1);
            this.fill = paint;
            this.r = new RectF();
            this.frame = new ShopHome.FrameBg(context, ShopHome.BANNER, f);
            this.inset = f * 0.45f * context.getResources().getDisplayMetrics().density;
            paint.setColor(i);
        }

        @Override // android.graphics.drawable.Drawable
        public void draw(Canvas canvas) {
            this.r.set(getBounds());
            RectF rectF = this.r;
            float f = this.inset;
            rectF.inset(f, f);
            canvas.drawRect(this.r, this.fill);
            this.frame.setBounds(getBounds());
            this.frame.draw(canvas);
        }
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        int width = getWidth();
        int height = getHeight();
        Paint paint = new Paint();
        paint.setColor(this.mode == 1 ? -234157560 : -938932217);
        canvas.drawRect(0.0f, 0.0f, width, height, paint);
        super.onDraw(canvas);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String rub(int i) {
        return String.format(Locale.ROOT, "%,d RU", Integer.valueOf(i)).replace(',', ' ');
    }

    private static int parseInt(String str) {
        try {
            return Integer.parseInt(str.trim());
        } catch (Exception unused) {
            return 0;
        }
    }

    private static float parseFloat(String str) {
        try {
            return Float.parseFloat(str.trim());
        } catch (Exception unused) {
            return 0.0f;
        }
    }

    private TextView text(Context context, float f, int i, Typeface typeface) {
        TextView textView = new TextView(context);
        textView.setTextSize(2, f);
        textView.setTextColor(i);
        textView.setTypeface(typeface);
        textView.setIncludeFontPadding(HELMETS);
        return textView;
    }

    private GradientDrawable round(int i, int i2, int i3, int i4) {
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(i);
        gradientDrawable.setCornerRadius(i4);
        if (i3 > 0) {
            gradientDrawable.setStroke(i3, i2);
        }
        return gradientDrawable;
    }

    private StateListDrawable pressable(int i, int i2) {
        StateListDrawable stateListDrawable = new StateListDrawable();
        stateListDrawable.addState(new int[]{android.R.attr.state_pressed}, round(-262520040, AMBER, dp(2.0f), dp(8.0f)));
        stateListDrawable.addState(new int[0], round(i, i2, dp(1.0f), dp(8.0f)));
        return stateListDrawable;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int dp(float f) {
        return Math.round(f * this.d);
    }
}
