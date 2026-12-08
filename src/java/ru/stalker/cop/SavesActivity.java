package ru.stalker.cop;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.RadialGradient;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.Typeface;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.text.TextPaint;
import android.text.TextUtils;
import android.view.View;
import android.view.ViewTreeObserver;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;
import java.io.File;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.LinkedBlockingQueue;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import ru.stalker.cop.CloudSaves;
import ru.stalker.cop.DonateActivity;
import ru.stalker.cop.SavesActivity;
import ru.stalker.hub.Skin;

/* loaded from: classes.dex */
public class SavesActivity extends Activity {
    static final String EXTRA_LOAD = "load";
    private static final String[] MONTHS = {"января", "февраля", "марта", "апреля", "мая", "июня", "июля", "августа", "сентября", "октября", "ноября", "декабря"};
    private static final int TAB_ALL = 0;
    private static final int TAB_CLOUD = 2;
    private static final int TAB_PHONE = 1;
    private int btnGap;
    private boolean busy;
    private DonateActivity.Btn cloudBtn;
    private boolean cloudKnown;
    private DonateActivity.Btn delBtn;
    private TextView empty;
    private File gameDir;
    private DonateActivity.Btn go;
    private LinearLayout grid;
    private float kList;
    private float kPanel;
    private boolean noProfile;
    private boolean offline;
    private TextView pMeta;
    private TextView pName;
    private TextView pPlace;
    private TextView pState;
    private TextView pTime;
    private LinearLayout panelForm;
    private int refits;
    private Item selected;
    private Shot shot;
    private CloudSaves.Slot slot;
    private TextView stats;
    private DonateActivity.Btn tabAll;
    private DonateActivity.Btn tabCloud;
    private DonateActivity.Btn tabPhone;
    private final ExecutorService io = quietExecutor();
    private final ExecutorService net = quietExecutor();
    private final Handler ui = new Handler(Looper.getMainLooper());
    private final List<Item> items = new ArrayList();
    private final Map<String, Bitmap> thumbs = new HashMap();
    private int tab = 0;

    static /* synthetic */ void lambda$bindPanel$12() {
    }

    static final class Item {
        Map<String, String> info = Collections.EMPTY_MAP;
        CloudSaves.Local local;
        String name;
        CloudSaves.Remote remote;

        Item() {
        }

        long at() {
            CloudSaves.Local local = this.local;
            if (local == null) {
                return this.remote.at;
            }
            long j = local.mtime;
            CloudSaves.Remote remote = this.remote;
            return Math.max(j, remote != null ? remote.at : 0L);
        }

        boolean synced() {
            CloudSaves.Local local = this.local;
            return local != null && this.remote != null && local.size == this.remote.size && Math.abs(this.local.mtime - this.remote.at) < 2000;
        }
    }

    static Intent intent(Context context, File file) {
        return new Intent(context, (Class<?>) SavesActivity.class).putExtra("dir", file == null ? null : file.getAbsolutePath());
    }

    @Override // android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        float fitScale = DonateActivity.fitScale(this, 500.0f);
        this.kPanel = fitScale;
        this.kList = fitScale;
        DonateActivity.K = fitScale;
        String stringExtra = getIntent().getStringExtra("dir");
        File file = stringExtra == null ? null : new File(stringExtra);
        this.gameDir = file;
        CloudSaves.useGameDir(this, file);
        build();
        reload();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void build() {
        DonateActivity.K = this.kList;
        FrameLayout frameLayout = new FrameLayout(this);
        frameLayout.addView(Skin.backdrop(this, "cop"), match());
        frameLayout.addView(new Shade(this), match());
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(0);
        linearLayout.setPadding(px(14.0f), px(10.0f), px(14.0f), px(10.0f));
        frameLayout.addView(linearLayout, match());
        LinearLayout linearLayout2 = new LinearLayout(this);
        linearLayout2.setOrientation(1);
        LinearLayout linearLayout3 = new LinearLayout(this);
        linearLayout3.setOrientation(0);
        linearLayout3.setGravity(16);
        DonateActivity.Btn btn = new DonateActivity.Btn(this, ru.stalker.soc.R.drawable.cop__don_back, "‹  НАЗАД", 11.0f);
        btn.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.SavesActivity$$ExternalSyntheticLambda8
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SavesActivity.this.m2752lambda$build$0$rustalkercopSavesActivity(view);
            }
        });
        linearLayout3.addView(btn, new LinearLayout.LayoutParams(px(104.0f), px(36.0f)));
        LinearLayout linearLayout4 = new LinearLayout(this);
        linearLayout4.setOrientation(1);
        linearLayout4.setPadding(px(12.0f), 0, 0, 0);
        TextView fitLine = DonateActivity.fitLine(lbl("СОХРАНЕНИЯ", 25.0f, -1186874, MpLobby.COND, 0.1f));
        fitLine.setShadowLayer(px(6.0f), 0.0f, px(1.0f), -436207616);
        linearLayout4.addView(fitLine);
        TextView fitLine2 = DonateActivity.fitLine(lbl("Ищем сохранения…", 11.0f, -1002168, MpLobby.COND, 0.14f));
        this.stats = fitLine2;
        fitLine2.setShadowLayer(px(4.0f), 0.0f, 0.0f, -436207616);
        linearLayout4.addView(this.stats);
        linearLayout3.addView(linearLayout4, new LinearLayout.LayoutParams(0, -2, 1.0f));
        linearLayout2.addView(linearLayout3);
        LinearLayout linearLayout5 = new LinearLayout(this);
        linearLayout5.setOrientation(0);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.topMargin = px(8.0f);
        this.tabAll = new DonateActivity.Btn(this, ru.stalker.soc.R.drawable.cop__don_tab_on, "ВСЕ", 11.5f);
        this.tabPhone = new DonateActivity.Btn(this, ru.stalker.soc.R.drawable.cop__don_tab, "НА ТЕЛЕФОНЕ", 11.5f);
        DonateActivity.Btn btn2 = new DonateActivity.Btn(this, ru.stalker.soc.R.drawable.cop__don_tab, "В ОБЛАКЕ", 11.5f);
        this.tabCloud = btn2;
        DonateActivity.Btn[] btnArr = {this.tabAll, this.tabPhone, btn2};
        final int i = 0;
        for (int i2 = 3; i < i2; i2 = 3) {
            btnArr[i].setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.SavesActivity$$ExternalSyntheticLambda9
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    SavesActivity.this.m2753lambda$build$1$rustalkercopSavesActivity(i, view);
                }
            });
            LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(px(i == 0 ? 92.0f : 132.0f), px(32.0f));
            layoutParams2.rightMargin = px(6.0f);
            linearLayout5.addView(btnArr[i], layoutParams2);
            i++;
        }
        linearLayout2.addView(linearLayout5, layoutParams);
        ScrollView scrollView = new ScrollView(this);
        scrollView.setVerticalScrollBarEnabled(false);
        scrollView.setFadingEdgeLength(px(18.0f));
        scrollView.setVerticalFadingEdgeEnabled(true);
        FrameLayout frameLayout2 = new FrameLayout(this);
        LinearLayout linearLayout6 = new LinearLayout(this);
        this.grid = linearLayout6;
        linearLayout6.setOrientation(1);
        frameLayout2.addView(this.grid, new FrameLayout.LayoutParams(-1, -2));
        scrollView.addView(frameLayout2);
        FrameLayout frameLayout3 = new FrameLayout(this);
        frameLayout3.addView(scrollView, match());
        TextView lbl = lbl("", 13.0f, -5003122, MpLobby.COND, 0.04f);
        this.empty = lbl;
        lbl.setSingleLine(false);
        this.empty.setGravity(17);
        this.empty.setShadowLayer(px(4.0f), 0.0f, 0.0f, -436207616);
        this.empty.setVisibility(8);
        FrameLayout.LayoutParams layoutParams3 = new FrameLayout.LayoutParams(-1, -2, 17);
        layoutParams3.setMargins(px(30.0f), 0, px(30.0f), 0);
        frameLayout3.addView(this.empty, layoutParams3);
        LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(-1, 0, 1.0f);
        layoutParams4.topMargin = px(6.0f);
        linearLayout2.addView(frameLayout3, layoutParams4);
        linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(0, -1, 0.58f));
        DonateActivity.K = this.kPanel;
        DonateActivity.Crate crate = new DonateActivity.Crate(this, px(12.0f));
        LinearLayout linearLayout7 = new LinearLayout(this);
        this.panelForm = linearLayout7;
        linearLayout7.setOrientation(1);
        crate.addView(linearLayout7);
        Shot shot = new Shot(this);
        this.shot = shot;
        linearLayout7.addView(shot, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        TextView fitLine3 = DonateActivity.fitLine(lbl("", 19.0f, -1186874, MpLobby.COND, 0.04f));
        this.pName = fitLine3;
        fitLine3.setShadowLayer(px(5.0f), 0.0f, px(1.0f), -436207616);
        LinearLayout.LayoutParams layoutParams5 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams5.topMargin = px(8.0f);
        linearLayout7.addView(this.pName, layoutParams5);
        TextView fitLine4 = DonateActivity.fitLine(lbl("", 13.0f, -1002168, MpLobby.COND, 0.06f));
        this.pPlace = fitLine4;
        linearLayout7.addView(fitLine4);
        TextView fitLine5 = DonateActivity.fitLine(lbl("", 11.5f, -5003122, MpLobby.COND_REG, 0.02f));
        this.pTime = fitLine5;
        linearLayout7.addView(fitLine5);
        TextView lbl2 = lbl("", 11.5f, -5003122, MpLobby.COND_REG, 0.02f);
        this.pMeta = lbl2;
        lbl2.setSingleLine(false);
        this.pMeta.setLines(2);
        linearLayout7.addView(this.pMeta);
        this.pState = DonateActivity.fitLine(lbl("", 11.0f, -3562918, MpLobby.COND, 0.08f));
        LinearLayout.LayoutParams layoutParams6 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams6.topMargin = px(4.0f);
        linearLayout7.addView(this.pState, layoutParams6);
        DonateActivity.Btn btn3 = new DonateActivity.Btn(this, ru.stalker.soc.R.drawable.cop__don_go, "ЗАГРУЗИТЬ", 19.0f);
        this.go = btn3;
        btn3.sub = "ИГРА ЗАПУСТИТСЯ С ЭТОГО МЕСТА";
        this.go.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.SavesActivity$$ExternalSyntheticLambda10
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SavesActivity.this.m2754lambda$build$2$rustalkercopSavesActivity(view);
            }
        });
        LinearLayout.LayoutParams layoutParams7 = new LinearLayout.LayoutParams(-1, px(60.0f));
        layoutParams7.topMargin = px(8.0f);
        linearLayout7.addView(this.go, layoutParams7);
        LinearLayout linearLayout8 = new LinearLayout(this);
        linearLayout8.setOrientation(0);
        DonateActivity.Btn btn4 = new DonateActivity.Btn(this, ru.stalker.soc.R.drawable.cop__don_tab, "В ОБЛАКО", 11.0f);
        this.cloudBtn = btn4;
        btn4.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.SavesActivity$$ExternalSyntheticLambda11
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SavesActivity.this.m2755lambda$build$3$rustalkercopSavesActivity(view);
            }
        });
        DonateActivity.Btn btn5 = new DonateActivity.Btn(this, ru.stalker.soc.R.drawable.cop__don_tab, "УДАЛИТЬ", 11.0f);
        this.delBtn = btn5;
        btn5.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.SavesActivity$$ExternalSyntheticLambda12
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SavesActivity.this.m2756lambda$build$4$rustalkercopSavesActivity(view);
            }
        });
        linearLayout8.setMinimumHeight(px(32.0f));
        this.btnGap = px(6.0f);
        LinearLayout.LayoutParams layoutParams8 = new LinearLayout.LayoutParams(0, px(32.0f), 1.0f);
        layoutParams8.rightMargin = this.btnGap;
        linearLayout8.addView(this.cloudBtn, layoutParams8);
        linearLayout8.addView(this.delBtn, new LinearLayout.LayoutParams(0, px(32.0f), 1.0f));
        LinearLayout.LayoutParams layoutParams9 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams9.topMargin = px(6.0f);
        linearLayout7.addView(linearLayout8, layoutParams9);
        DonateActivity.K = this.kList;
        LinearLayout.LayoutParams layoutParams10 = new LinearLayout.LayoutParams(0, -1, 0.42f);
        layoutParams10.leftMargin = px(12.0f);
        linearLayout.addView(crate, layoutParams10);
        setContentView(frameLayout);
        hideBars();
        bindTabs();
        if (this.slot != null || this.gameDir == null) {
            bindStats();
            bindGrid();
        }
        bindPanel();
        fitPanel();
    }

    /* renamed from: lambda$build$0$ru-stalker-cop-SavesActivity, reason: not valid java name */
    /* synthetic */ void m2752lambda$build$0$rustalkercopSavesActivity(View view) {
        finish();
    }

    /* renamed from: lambda$build$1$ru-stalker-cop-SavesActivity, reason: not valid java name */
    /* synthetic */ void m2753lambda$build$1$rustalkercopSavesActivity(int i, View view) {
        this.tab = i;
        bindTabs();
        bindGrid();
    }

    /* renamed from: lambda$build$2$ru-stalker-cop-SavesActivity, reason: not valid java name */
    /* synthetic */ void m2754lambda$build$2$rustalkercopSavesActivity(View view) {
        load();
    }

    /* renamed from: lambda$build$3$ru-stalker-cop-SavesActivity, reason: not valid java name */
    /* synthetic */ void m2755lambda$build$3$rustalkercopSavesActivity(View view) {
        cloudAction();
    }

    /* renamed from: lambda$build$4$ru-stalker-cop-SavesActivity, reason: not valid java name */
    /* synthetic */ void m2756lambda$build$4$rustalkercopSavesActivity(View view) {
        askDelete();
    }

    private void fitPanel() {
        final Shot shot = this.shot;
        shot.getViewTreeObserver().addOnGlobalLayoutListener(new ViewTreeObserver.OnGlobalLayoutListener() { // from class: ru.stalker.cop.SavesActivity.1
            @Override // android.view.ViewTreeObserver.OnGlobalLayoutListener
            public void onGlobalLayout() {
                float min;
                int height = SavesActivity.this.panelForm.getHeight();
                int base = shot.base() - shot.getHeight();
                if (shot != SavesActivity.this.shot || height <= 0) {
                    return;
                }
                shot.getViewTreeObserver().removeOnGlobalLayoutListener(this);
                if (SavesActivity.this.refits >= 4) {
                    return;
                }
                if (base > 0) {
                    min = DonateActivity.fitPanel(base + height, height, SavesActivity.this.kPanel, SavesActivity.this.kList);
                } else {
                    min = base < (-shot.base()) / 4 ? Math.min(Math.min(1.4f, SavesActivity.this.kList * 1.3f), (SavesActivity.this.kPanel * height) / (height + base)) : SavesActivity.this.kPanel;
                }
                if (Math.abs(min - SavesActivity.this.kPanel) > 0.01f) {
                    SavesActivity.this.refits++;
                    SavesActivity.this.kPanel = min;
                    SavesActivity.this.build();
                }
            }
        });
    }

    @Override // android.app.Activity, android.view.Window.Callback
    public void onWindowFocusChanged(boolean z) {
        super.onWindowFocusChanged(z);
        if (z) {
            hideBars();
        }
    }

    @Override // android.app.Activity
    protected void onDestroy() {
        super.onDestroy();
        this.io.shutdownNow();
        this.net.shutdownNow();
    }

    private void reload() {
        if (this.gameDir == null) {
            this.stats.setText("Папка игры не найдена");
            bindGrid();
        } else {
            this.io.execute(new Runnable() { // from class: ru.stalker.cop.SavesActivity$$ExternalSyntheticLambda21
                @Override // java.lang.Runnable
                public final void run() {
                    SavesActivity.this.m2766lambda$reload$8$rustalkercopSavesActivity();
                }
            });
        }
    }

    /* renamed from: lambda$reload$8$ru-stalker-cop-SavesActivity, reason: not valid java name */
    /* synthetic */ void m2766lambda$reload$8$rustalkercopSavesActivity() {
        final CloudSaves.Slot slot = CloudSaves.slot(this.gameDir);
        List<CloudSaves.Local> scan = CloudSaves.scan(slot);
        final ArrayList arrayList = new ArrayList();
        for (CloudSaves.Local local : scan) {
            Item item = new Item();
            item.name = local.name;
            item.local = local;
            item.info = CloudSaves.localInfo(local);
            arrayList.add(item);
        }
        this.ui.post(new Runnable() { // from class: ru.stalker.cop.SavesActivity$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                SavesActivity.this.m2763lambda$reload$5$rustalkercopSavesActivity(slot, arrayList);
            }
        });
        this.net.execute(new Runnable() { // from class: ru.stalker.cop.SavesActivity$$ExternalSyntheticLambda2
            @Override // java.lang.Runnable
            public final void run() {
                SavesActivity.this.m2765lambda$reload$7$rustalkercopSavesActivity(slot, arrayList);
            }
        });
    }

    /* renamed from: lambda$reload$5$ru-stalker-cop-SavesActivity, reason: not valid java name */
    /* synthetic */ void m2763lambda$reload$5$rustalkercopSavesActivity(CloudSaves.Slot slot, List list) {
        this.slot = slot;
        merge(list, null);
    }

    /* renamed from: lambda$reload$7$ru-stalker-cop-SavesActivity, reason: not valid java name */
    /* synthetic */ void m2765lambda$reload$7$rustalkercopSavesActivity(CloudSaves.Slot slot, final List list) {
        final CloudSaves.Cloud list2 = CloudSaves.list(slot);
        this.ui.post(new Runnable() { // from class: ru.stalker.cop.SavesActivity$$ExternalSyntheticLambda14
            @Override // java.lang.Runnable
            public final void run() {
                SavesActivity.this.m2764lambda$reload$6$rustalkercopSavesActivity(list2, list);
            }
        });
    }

    /* renamed from: lambda$reload$6$ru-stalker-cop-SavesActivity, reason: not valid java name */
    /* synthetic */ void m2764lambda$reload$6$rustalkercopSavesActivity(CloudSaves.Cloud cloud, List list) {
        this.cloudKnown = true;
        this.offline = cloud == null;
        this.noProfile = cloud != null && cloud.noProfile;
        merge(list, (cloud == null || cloud.noProfile) ? null : cloud.list);
    }

    private void merge(List<Item> list, List<CloudSaves.Remote> list2) {
        Item item = this.selected;
        String str = item != null ? item.name : null;
        this.items.clear();
        HashMap hashMap = new HashMap();
        for (Item item2 : list) {
            Item item3 = new Item();
            item3.name = item2.name;
            item3.local = item2.local;
            item3.info = item2.info;
            this.items.add(item3);
            hashMap.put(item3.name, item3);
        }
        if (list2 != null) {
            for (CloudSaves.Remote remote : list2) {
                Item item4 = (Item) hashMap.get(remote.name);
                if (item4 == null) {
                    item4 = new Item();
                    item4.name = remote.name;
                    this.items.add(item4);
                    hashMap.put(item4.name, item4);
                }
                item4.remote = remote;
            }
        }
        Collections.sort(this.items, new Comparator() { // from class: ru.stalker.cop.SavesActivity$$ExternalSyntheticLambda18
            @Override // java.util.Comparator
            public final int compare(Object obj, Object obj2) {
                int compare;
                compare = Long.compare(((SavesActivity.Item) obj2).at(), ((SavesActivity.Item) obj).at());
                return compare;
            }
        });
        Item item5 = str != null ? (Item) hashMap.get(str) : null;
        this.selected = item5;
        if (item5 == null && !visible().isEmpty()) {
            this.selected = visible().get(0);
        }
        bindStats();
        bindGrid();
        bindPanel();
    }

    private List<Item> visible() {
        ArrayList arrayList = new ArrayList();
        for (Item item : this.items) {
            int i = this.tab;
            if (i == 0 || ((i == 1 && item.local != null) || (this.tab == 2 && item.remote != null))) {
                arrayList.add(item);
            }
        }
        return arrayList;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void thumb(final Item item, final Runnable runnable) {
        if (this.thumbs.containsKey(item.name)) {
            return;
        }
        this.thumbs.put(item.name, null);
        (item.local != null ? this.io : this.net).execute(new Runnable() { // from class: ru.stalker.cop.SavesActivity$$ExternalSyntheticLambda13
            @Override // java.lang.Runnable
            public final void run() {
                SavesActivity.this.m2768lambda$thumb$11$rustalkercopSavesActivity(item, runnable);
            }
        });
    }

    /* renamed from: lambda$thumb$11$ru-stalker-cop-SavesActivity, reason: not valid java name */
    /* synthetic */ void m2768lambda$thumb$11$rustalkercopSavesActivity(final Item item, final Runnable runnable) {
        CloudSaves.Slot slot;
        byte[] localThumb = item.local != null ? CloudSaves.localThumb(item.local) : null;
        if (localThumb == null && item.remote != null && item.remote.thumb && (slot = this.slot) != null) {
            localThumb = CloudSaves.cloudThumb(slot, item.name);
        }
        final Bitmap dds = dds(localThumb);
        this.ui.post(new Runnable() { // from class: ru.stalker.cop.SavesActivity$$ExternalSyntheticLambda5
            @Override // java.lang.Runnable
            public final void run() {
                SavesActivity.this.m2767lambda$thumb$10$rustalkercopSavesActivity(item, dds, runnable);
            }
        });
    }

    /* renamed from: lambda$thumb$10$ru-stalker-cop-SavesActivity, reason: not valid java name */
    /* synthetic */ void m2767lambda$thumb$10$rustalkercopSavesActivity(Item item, Bitmap bitmap, Runnable runnable) {
        this.thumbs.put(item.name, bitmap);
        runnable.run();
        for (int i = 0; i < this.grid.getChildCount(); i++) {
            this.grid.getChildAt(i).invalidate();
        }
        Item item2 = this.selected;
        if (item2 == null || !item2.name.equals(item.name)) {
            return;
        }
        this.shot.set(bitmap, this.selected);
    }

    private void bindStats() {
        String str;
        if (this.gameDir == null) {
            this.stats.setText("Папка игры не найдена");
            return;
        }
        int i = 0;
        int i2 = 0;
        for (Item item : this.items) {
            if (item.local != null) {
                i++;
            }
            if (item.remote != null) {
                i2++;
            }
        }
        String str2 = "НА ТЕЛЕФОНЕ " + i;
        if (!this.cloudKnown) {
            str = str2 + " · ПРОВЕРЯЕМ ОБЛАКО…";
        } else if (this.noProfile) {
            str = str2 + " · ОБЛАКО — ПОСЛЕ ПРОФИЛЯ В «СТАЛКЕРАХ»";
        } else if (this.offline) {
            str = str2 + " · ОБЛАКО НЕДОСТУПНО — НЕТ СВЯЗИ";
        } else {
            str = str2 + " · В ОБЛАКЕ " + i2;
        }
        this.stats.setText(str);
    }

    private void bindTabs() {
        DonateActivity.Btn btn = this.tabAll;
        int i = this.tab;
        int i2 = ru.stalker.soc.R.drawable.cop__don_tab_on;
        btn.setImage(i == 0 ? ru.stalker.soc.R.drawable.cop__don_tab_on : ru.stalker.soc.R.drawable.cop__don_tab);
        this.tabPhone.setImage(this.tab == 1 ? ru.stalker.soc.R.drawable.cop__don_tab_on : ru.stalker.soc.R.drawable.cop__don_tab);
        DonateActivity.Btn btn2 = this.tabCloud;
        if (this.tab != 2) {
            i2 = ru.stalker.soc.R.drawable.cop__don_tab;
        }
        btn2.setImage(i2);
    }

    private void bindGrid() {
        this.grid.removeAllViews();
        List<Item> visible = visible();
        if (visible.isEmpty()) {
            this.empty.setVisibility(0);
            File file = this.gameDir;
            if (file == null) {
                this.empty.setText("Папка игры не найдена — выберите её на главном экране");
                return;
            }
            int i = this.tab;
            if (i == 2 && this.noProfile) {
                this.empty.setText("Заведите сталкера в «Сталкерах», и прохождение будет храниться в облаке — его можно будет скачать на любом телефоне");
                return;
            }
            if (i == 2 && this.offline) {
                this.empty.setText("Нет связи с сервером — облачные сохранения появятся, когда связь вернётся");
                return;
            }
            if (i == 2) {
                this.empty.setText(this.cloudKnown ? "В облаке пока пусто. После каждой игры новые сохранения уходят туда сами" : "Проверяем облако…");
                return;
            }
            if (GameFiles.hiddenGunslingerSaves(file) > 0) {
                this.empty.setText("Здесь сохранения без мода. Сохранения «Ганслингера» (" + GameFiles.hiddenGunslingerSaves(this.gameDir) + ") видны, когда мод включён: «Моды» → «Ганслингер»");
                return;
            }
            this.empty.setText("Сохранений пока нет.\nНачните игру — каждое сохранение появится здесь со снимком из игры");
            return;
        }
        this.empty.setVisibility(8);
        for (Item item : visible) {
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, px(96.0f));
            layoutParams.bottomMargin = px(8.0f);
            this.grid.addView(new Card(this, item), layoutParams);
        }
    }

    private void bindPanel() {
        String str;
        String str2;
        Item item = this.selected;
        boolean z = item != null;
        this.go.setEnabled(z && !this.busy);
        this.go.setAlpha((!z || this.busy) ? 0.45f : 1.0f);
        int i = 8;
        this.cloudBtn.setVisibility((!z || (item.local == null && item.remote == null)) ? 8 : 0);
        this.delBtn.setVisibility((!z || item.local == null) ? 8 : 0);
        String str3 = "";
        if (!z) {
            this.pName.setText(this.items.isEmpty() ? "" : "Выберите сохранение");
            this.pPlace.setText("");
            this.pTime.setText("");
            this.pMeta.setText("");
            this.pState.setText("");
            this.shot.hint = this.items.isEmpty() ? "ЗДЕСЬ ПОЯВИТСЯ СНИМОК ИЗ ИГРЫ" : "ВЫБЕРИТЕ СОХРАНЕНИЕ";
            this.shot.set(null, null);
            return;
        }
        this.pName.setText(CloudSaves.baseName(item.name));
        String str4 = item.info.get("level_name");
        this.pPlace.setText((str4 == null || str4.isEmpty() || str4.equals(item.info.get("level"))) ? kind(item) : str4.toUpperCase(SocialViews.RU));
        String gameTime = gameTime(item.info.get("game_time"));
        TextView textView = this.pTime;
        if (gameTime != null) {
            str = "Игровое время: " + gameTime;
        } else {
            str = "Сохранено " + when(item.at());
        }
        textView.setText(str);
        StringBuilder sb = new StringBuilder();
        if (gameTime != null) {
            sb.append("Сохранено ");
            sb.append(when(item.at()));
        }
        String str5 = item.info.get("health");
        String str6 = item.info.get("money");
        if (str5 != null) {
            if (sb.length() <= 0) {
                str2 = "";
            } else {
                str2 = "\n";
            }
            sb.append(str2);
            sb.append("Здоровье ");
            sb.append(str5);
            sb.append(" %");
        }
        if (str6 != null) {
            if (str5 != null) {
                str3 = " · ";
            } else if (sb.length() > 0) {
                str3 = "\n";
            }
            sb.append(str3);
            sb.append(DonateActivity.money(parse(str6)));
            sb.append(" руб.");
        }
        this.pMeta.setText(sb);
        if (item.local != null && item.remote != null) {
            this.pState.setText(item.synced() ? "☁  СОХРАНЕНО В ОБЛАКЕ" : "☁  В ОБЛАКЕ ДРУГАЯ КОПИЯ ЭТОГО СОХРАНЕНИЯ");
        } else if (item.local != null) {
            this.pState.setText(this.noProfile ? "ТОЛЬКО НА ЭТОМ ТЕЛЕФОНЕ" : "ТОЛЬКО НА ЭТОМ ТЕЛЕФОНЕ — В ОБЛАКО УЙДЁТ ПОСЛЕ ИГРЫ");
        } else {
            this.pState.setText("☁  ТОЛЬКО В ОБЛАКЕ — СКАЧАЕТСЯ ПЕРЕД ЗАГРУЗКОЙ");
        }
        this.cloudBtn.title = item.local != null ? "В ОБЛАКО" : "СКАЧАТЬ";
        this.cloudBtn.invalidate();
        DonateActivity.Btn btn = this.cloudBtn;
        if (item.local == null || (!this.noProfile && !item.synced())) {
            i = 0;
        }
        btn.setVisibility(i);
        ((LinearLayout.LayoutParams) this.cloudBtn.getLayoutParams()).rightMargin = this.delBtn.getVisibility() == 0 ? this.btnGap : 0;
        this.cloudBtn.requestLayout();
        this.go.sub = item.local != null ? "ИГРА ЗАПУСТИТСЯ С ЭТОГО МЕСТА" : "СКАЧАЕТСЯ ИЗ ОБЛАКА И ЗАПУСТИТСЯ";
        this.go.invalidate();
        this.shot.set(this.thumbs.get(item.name), item);
        if (this.thumbs.containsKey(item.name)) {
            return;
        }
        thumb(item, new Runnable() { // from class: ru.stalker.cop.SavesActivity$$ExternalSyntheticLambda6
            @Override // java.lang.Runnable
            public final void run() {
                SavesActivity.lambda$bindPanel$12();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String kind(Item item) {
        String lowerCase = item.name.toLowerCase(Locale.ROOT);
        return lowerCase.contains("autosave") ? "АВТОСОХРАНЕНИЕ" : lowerCase.contains("quicksave") ? "БЫСТРОЕ СОХРАНЕНИЕ" : "СОХРАНЕНИЕ";
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void select(Item item) {
        this.selected = item;
        for (int i = 0; i < this.grid.getChildCount(); i++) {
            this.grid.getChildAt(i).invalidate();
        }
        bindPanel();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void load() {
        final Item item = this.selected;
        if (item == null || this.busy) {
            return;
        }
        if (item.local != null) {
            setResult(-1, new Intent().putExtra(EXTRA_LOAD, CloudSaves.baseName(item.name)));
            finish();
            return;
        }
        this.busy = true;
        this.go.title = "СКАЧИВАЮ…";
        this.go.invalidate();
        bindPanel();
        this.net.execute(new Runnable() { // from class: ru.stalker.cop.SavesActivity$$ExternalSyntheticLambda19
            @Override // java.lang.Runnable
            public final void run() {
                SavesActivity.this.m2762lambda$load$14$rustalkercopSavesActivity(item);
            }
        });
    }

    /* renamed from: lambda$load$14$ru-stalker-cop-SavesActivity, reason: not valid java name */
    /* synthetic */ void m2762lambda$load$14$rustalkercopSavesActivity(final Item item) {
        CloudSaves.Slot slot = this.slot;
        final boolean z = slot != null && CloudSaves.downloadOne(slot, item.remote);
        this.ui.post(new Runnable() { // from class: ru.stalker.cop.SavesActivity$$ExternalSyntheticLambda7
            @Override // java.lang.Runnable
            public final void run() {
                SavesActivity.this.m2761lambda$load$13$rustalkercopSavesActivity(z, item);
            }
        });
    }

    /* renamed from: lambda$load$13$ru-stalker-cop-SavesActivity, reason: not valid java name */
    /* synthetic */ void m2761lambda$load$13$rustalkercopSavesActivity(boolean z, Item item) {
        this.busy = false;
        this.go.title = "ЗАГРУЗИТЬ";
        this.go.invalidate();
        if (z) {
            setResult(-1, new Intent().putExtra(EXTRA_LOAD, CloudSaves.baseName(item.name)));
            finish();
        } else {
            toast("Не удалось скачать — нет связи с сервером");
            bindPanel();
        }
    }

    private void cloudAction() {
        final Item item = this.selected;
        if (item == null || this.busy || this.slot == null) {
            return;
        }
        this.busy = true;
        bindPanel();
        if (item.local != null) {
            this.pState.setText("ОТПРАВЛЯЮ В ОБЛАКО…");
            this.net.execute(new Runnable() { // from class: ru.stalker.cop.SavesActivity$$ExternalSyntheticLambda15
                @Override // java.lang.Runnable
                public final void run() {
                    SavesActivity.this.m2758lambda$cloudAction$16$rustalkercopSavesActivity(item);
                }
            });
        } else {
            this.pState.setText("СКАЧИВАЮ…");
            this.net.execute(new Runnable() { // from class: ru.stalker.cop.SavesActivity$$ExternalSyntheticLambda16
                @Override // java.lang.Runnable
                public final void run() {
                    SavesActivity.this.m2760lambda$cloudAction$18$rustalkercopSavesActivity(item);
                }
            });
        }
    }

    /* renamed from: lambda$cloudAction$16$ru-stalker-cop-SavesActivity, reason: not valid java name */
    /* synthetic */ void m2758lambda$cloudAction$16$rustalkercopSavesActivity(Item item) {
        final int uploadOne = CloudSaves.uploadOne(this.slot, item.local);
        this.ui.post(new Runnable() { // from class: ru.stalker.cop.SavesActivity$$ExternalSyntheticLambda17
            @Override // java.lang.Runnable
            public final void run() {
                SavesActivity.this.m2757lambda$cloudAction$15$rustalkercopSavesActivity(uploadOne);
            }
        });
    }

    /* renamed from: lambda$cloudAction$15$ru-stalker-cop-SavesActivity, reason: not valid java name */
    /* synthetic */ void m2757lambda$cloudAction$15$rustalkercopSavesActivity(int i) {
        this.busy = false;
        toast(i == 200 ? "Сохранение в облаке" : i == 204 ? "В облаке уже лежит более новая копия" : i == 404 ? "Заведите сталкера в «Сталкерах», чтобы хранить сохранения в облаке" : i == 413 ? "В облаке не хватает места" : i == 507 ? "Облако временно переполнено — сохранение уйдёт позже само" : i < 0 ? "Нет связи с сервером" : "Облако не приняло сохранение");
        reload();
    }

    /* renamed from: lambda$cloudAction$18$ru-stalker-cop-SavesActivity, reason: not valid java name */
    /* synthetic */ void m2760lambda$cloudAction$18$rustalkercopSavesActivity(Item item) {
        final boolean downloadOne = CloudSaves.downloadOne(this.slot, item.remote);
        this.ui.post(new Runnable() { // from class: ru.stalker.cop.SavesActivity$$ExternalSyntheticLambda20
            @Override // java.lang.Runnable
            public final void run() {
                SavesActivity.this.m2759lambda$cloudAction$17$rustalkercopSavesActivity(downloadOne);
            }
        });
    }

    /* renamed from: lambda$cloudAction$17$ru-stalker-cop-SavesActivity, reason: not valid java name */
    /* synthetic */ void m2759lambda$cloudAction$17$rustalkercopSavesActivity(boolean z) {
        this.busy = false;
        toast(z ? "Скачано на телефон" : "Не удалось скачать — нет связи с сервером");
        reload();
    }

    private void askDelete() {
        final Item item = this.selected;
        if (item == null || item.local == null || this.busy) {
            return;
        }
        CopHome.dialog(this, "Удалить сохранение", "«" + CloudSaves.baseName(item.name) + "» будет удалено с телефона." + (item.remote != null ? " Копия в облаке останется — её можно будет скачать снова." : " Копии в облаке у него нет."), "Удалить", new Runnable() { // from class: ru.stalker.cop.SavesActivity$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                SavesActivity.this.m2751lambda$askDelete$21$rustalkercopSavesActivity(item);
            }
        }, null, null, "Отмена");
    }

    /* renamed from: lambda$askDelete$21$ru-stalker-cop-SavesActivity, reason: not valid java name */
    /* synthetic */ void m2751lambda$askDelete$21$rustalkercopSavesActivity(final Item item) {
        this.io.execute(new Runnable() { // from class: ru.stalker.cop.SavesActivity$$ExternalSyntheticLambda3
            @Override // java.lang.Runnable
            public final void run() {
                SavesActivity.this.m2750lambda$askDelete$20$rustalkercopSavesActivity(item);
            }
        });
    }

    /* renamed from: lambda$askDelete$20$ru-stalker-cop-SavesActivity, reason: not valid java name */
    /* synthetic */ void m2750lambda$askDelete$20$rustalkercopSavesActivity(final Item item) {
        final boolean deleteLocal = CloudSaves.deleteLocal(item.local);
        this.ui.post(new Runnable() { // from class: ru.stalker.cop.SavesActivity$$ExternalSyntheticLambda4
            @Override // java.lang.Runnable
            public final void run() {
                SavesActivity.this.m2749lambda$askDelete$19$rustalkercopSavesActivity(deleteLocal, item);
            }
        });
    }

    /* renamed from: lambda$askDelete$19$ru-stalker-cop-SavesActivity, reason: not valid java name */
    /* synthetic */ void m2749lambda$askDelete$19$rustalkercopSavesActivity(boolean z, Item item) {
        toast(z ? "Сохранение удалено" : "Не удалось удалить файл");
        this.thumbs.remove(item.name);
        this.selected = null;
        reload();
    }

    static Bitmap dds(byte[] bArr) {
        byte[] bArr2 = bArr;
        if (bArr2 != null) {
            int i = 128;
            if (bArr2.length >= 128 && bArr2[0] == 68 && bArr2[1] == 68 && bArr2[2] == 83 && bArr2[3] == 32) {
                int le = le(bArr2, 12);
                int le2 = le(bArr2, 16);
                int le3 = le(bArr2, 80);
                int le4 = le(bArr2, 84);
                int le5 = le(bArr2, 88);
                int le6 = le(bArr2, 92);
                int le7 = le(bArr2, 96);
                int le8 = le(bArr2, 100);
                le(bArr2, 104);
                if ((le3 & 4) != 0) {
                    if (le4 != 808540228 || bArr2.length < 148) {
                        return null;
                    }
                    int le9 = le(bArr2, 128);
                    le6 = 16711680;
                    le7 = 65280;
                    if (le9 == 28 || le9 == 29) {
                        le5 = 32;
                        i = 148;
                        le8 = 16711680;
                        le6 = 255;
                    } else {
                        if (le9 != 87 && le9 != 91) {
                            return null;
                        }
                        le5 = 32;
                        i = 148;
                        le8 = 255;
                    }
                }
                if (le5 != 32 || le2 <= 0 || le <= 0 || le2 > 1024 || le > 1024) {
                    return null;
                }
                boolean z = 16;
                if (i + (le2 * 4 * le) > bArr2.length) {
                    return null;
                }
                int numberOfTrailingZeros = Integer.numberOfTrailingZeros(le6);
                int numberOfTrailingZeros2 = Integer.numberOfTrailingZeros(le7);
                int numberOfTrailingZeros3 = Integer.numberOfTrailingZeros(le8);
                int i2 = le2 * le;
                int[] iArr = new int[i2];
                int i3 = 0;
                while (i3 < i2) {
                    int le10 = le(bArr2, (i3 * 4) + i);
                    iArr[i3] = ((((le10 & le7) >>> numberOfTrailingZeros2) & 255) << 8) | ((((le10 & le6) >>> numberOfTrailingZeros) & 255) << 16) | (-16777216) | (((le10 & le8) >>> numberOfTrailingZeros3) & 255);
                    i3++;
                    bArr2 = bArr;
                    z = z;
                }
                return Bitmap.createBitmap(iArr, le2, le, Bitmap.Config.ARGB_8888);
            }
        }
        return null;
    }

    private static int le(byte[] bArr, int i) {
        return ((bArr[i + 3] & 255) << 24) | (bArr[i] & 255) | ((bArr[i + 1] & 255) << 8) | ((bArr[i + 2] & 255) << 16);
    }

    static String gameTime(String str) {
        int parseInt;
        if (str == null) {
            return null;
        }
        Matcher matcher = Pattern.compile("(\\d{1,2})\\.(\\d{1,2})\\.(\\d{4}) (\\d{1,2}):(\\d{2})").matcher(str);
        if (!matcher.matches() || (parseInt = Integer.parseInt(matcher.group(2))) < 1 || parseInt > 12) {
            return null;
        }
        return Integer.parseInt(matcher.group(1)) + " " + MONTHS[parseInt - 1] + " " + matcher.group(3) + ", " + matcher.group(4) + ":" + matcher.group(5);
    }

    static String when(long j) {
        Calendar calendar = Calendar.getInstance();
        Calendar calendar2 = Calendar.getInstance();
        calendar.setTimeInMillis(j);
        String format = String.format(Locale.ROOT, "%02d:%02d", Integer.valueOf(calendar.get(11)), Integer.valueOf(calendar.get(12)));
        if (calendar.get(1) == calendar2.get(1) && calendar.get(6) == calendar2.get(6)) {
            return "сегодня, " + format;
        }
        calendar2.add(6, -1);
        if (calendar.get(1) == calendar2.get(1) && calendar.get(6) == calendar2.get(6)) {
            return "вчера, " + format;
        }
        String str = calendar.get(5) + " " + MONTHS[calendar.get(2)];
        if (calendar.get(1) != Calendar.getInstance().get(1)) {
            str = str + " " + calendar.get(1);
        }
        return str + ", " + format;
    }

    private static long parse(String str) {
        try {
            return Long.parseLong(str.trim());
        } catch (RuntimeException unused) {
            return 0L;
        }
    }

    private void toast(String str) {
        Toast.makeText(this, str, 1).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int px(float f) {
        return Math.round(CopHome.dp(this, f) * DonateActivity.K);
    }

    private TextView lbl(String str, float f, int i, Typeface typeface, float f2) {
        TextView label = CopHome.label(this, str, f, i, typeface, f2);
        label.setTextSize(1, f * DonateActivity.K);
        return label;
    }

    private static FrameLayout.LayoutParams match() {
        return new FrameLayout.LayoutParams(-1, -1);
    }

    private void hideBars() {
        DonateActivity.immersive(this);
    }

    static final class Shade extends View {
        private final Paint p;

        Shade(Context context) {
            super(context);
            this.p = new Paint();
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            this.p.setShader(new LinearGradient(0.0f, 0.0f, getWidth(), 0.0f, new int[]{-804977661, -1710947325, 1879376899}, (float[]) null, Shader.TileMode.CLAMP));
            canvas.drawRect(0.0f, 0.0f, getWidth(), getHeight(), this.p);
            this.p.setShader(new LinearGradient(0.0f, 0.0f, 0.0f, getHeight(), new int[]{-1879048192, 0, 0, -1610612736}, new float[]{0.0f, 0.22f, 0.75f, 1.0f}, Shader.TileMode.CLAMP));
            canvas.drawRect(0.0f, 0.0f, getWidth(), getHeight(), this.p);
            this.p.setShader(null);
        }
    }

    final class Card extends View {
        private final Item it;
        private final Paint p;
        private final Bitmap plate;
        private final RectF r;

        Card(Context context, final Item item) {
            super(context);
            this.p = new Paint(3);
            this.plate = MpLobby.bitmap(SavesActivity.this, ru.stalker.soc.R.drawable.cop__don_row);
            this.r = new RectF();
            this.it = item;
            setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.SavesActivity$Card$$ExternalSyntheticLambda0
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    SavesActivity.Card.this.m2769lambda$new$0$rustalkercopSavesActivity$Card(item, view);
                }
            });
            setOnLongClickListener(new View.OnLongClickListener() { // from class: ru.stalker.cop.SavesActivity$Card$$ExternalSyntheticLambda1
                @Override // android.view.View.OnLongClickListener
                public final boolean onLongClick(View view) {
                    return SavesActivity.Card.this.m2770lambda$new$1$rustalkercopSavesActivity$Card(item, view);
                }
            });
            if (SavesActivity.this.thumbs.containsKey(item.name)) {
                return;
            }
            SavesActivity.this.thumb(item, new Runnable() { // from class: ru.stalker.cop.SavesActivity$Card$$ExternalSyntheticLambda2
                @Override // java.lang.Runnable
                public final void run() {
                    SavesActivity.Card.this.invalidate();
                }
            });
        }

        /* renamed from: lambda$new$0$ru-stalker-cop-SavesActivity$Card, reason: not valid java name */
        /* synthetic */ void m2769lambda$new$0$rustalkercopSavesActivity$Card(Item item, View view) {
            SavesActivity.this.select(item);
        }

        /* renamed from: lambda$new$1$ru-stalker-cop-SavesActivity$Card, reason: not valid java name */
        /* synthetic */ boolean m2770lambda$new$1$rustalkercopSavesActivity$Card(Item item, View view) {
            SavesActivity.this.select(item);
            SavesActivity.this.load();
            return true;
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float width = getWidth();
            float height = getHeight();
            float px = SavesActivity.this.px(6.0f);
            boolean z = SavesActivity.this.selected == this.it;
            this.p.setAlpha(z ? 255 : 215);
            Bitmap bitmap = this.plate;
            String str = null;
            if (bitmap != null) {
                canvas.drawBitmap(bitmap, (Rect) null, new RectF(0.0f, 0.0f, width, height), this.p);
            }
            this.p.setAlpha(255);
            if (z) {
                this.p.setStyle(Paint.Style.STROKE);
                this.p.setStrokeWidth(SavesActivity.this.px(1.6f));
                this.p.setColor(-1002168);
                this.r.set(SavesActivity.this.px(1.0f), SavesActivity.this.px(1.0f), width - SavesActivity.this.px(1.0f), height - SavesActivity.this.px(1.0f));
                canvas.drawRoundRect(this.r, SavesActivity.this.px(4.0f), SavesActivity.this.px(4.0f), this.p);
                this.p.setStyle(Paint.Style.FILL);
            }
            float f = height - (2.0f * px);
            float px2 = SavesActivity.this.px(14.0f);
            this.r.set(px2, px, ((f * 16.0f) / 9.0f) + px2, f + px);
            Bitmap bitmap2 = (Bitmap) SavesActivity.this.thumbs.get(this.it.name);
            if (bitmap2 != null) {
                canvas.drawBitmap(bitmap2, (Rect) null, this.r, this.p);
                this.p.setShader(new RadialGradient(this.r.centerX(), this.r.centerY(), this.r.width() * 0.6f, 0, Integer.MIN_VALUE, Shader.TileMode.CLAMP));
                canvas.drawRect(this.r, this.p);
                this.p.setShader(null);
            } else {
                this.p.setColor(-15396339);
                canvas.drawRect(this.r, this.p);
                this.p.setColor(1439277658);
                this.p.setTextAlign(Paint.Align.CENTER);
                this.p.setTypeface(MpLobby.COND);
                this.p.setTextSize(SavesActivity.this.px(22.0f));
                canvas.drawText(this.it.local == null ? "☁" : "☢", this.r.centerX(), this.r.centerY() + SavesActivity.this.px(8.0f), this.p);
            }
            this.p.setStyle(Paint.Style.STROKE);
            this.p.setStrokeWidth(SavesActivity.this.px(1.4f));
            this.p.setColor(z ? -1002168 : -1060527526);
            canvas.drawRect(this.r, this.p);
            this.p.setStyle(Paint.Style.FILL);
            float px3 = this.r.right + SavesActivity.this.px(10.0f);
            float px4 = (width - px3) - SavesActivity.this.px(12.0f);
            this.p.setTextAlign(Paint.Align.LEFT);
            this.p.setTypeface(MpLobby.COND);
            this.p.setTextSize(SavesActivity.this.px(16.0f));
            this.p.setColor(-1186874);
            canvas.drawText(ellipsize(CloudSaves.baseName(this.it.name), px4), px3, 0.35f * height, this.p);
            String str2 = this.it.info.get("level_name");
            if (str2 == null || str2.isEmpty() || str2.equals(this.it.info.get("level"))) {
                str2 = SavesActivity.kind(this.it).toLowerCase(SocialViews.RU);
            }
            this.p.setTextSize(SavesActivity.this.px(13.0f));
            this.p.setColor(-1002168);
            canvas.drawText(ellipsize(str2, px4), px3, 0.585f * height, this.p);
            this.p.setTypeface(MpLobby.COND_REG);
            this.p.setTextSize(SavesActivity.this.px(12.0f));
            this.p.setColor(-5003122);
            float f2 = height * 0.8f;
            canvas.drawText(ellipsize(SavesActivity.when(this.it.at()), px4 * 0.62f), px3, f2, this.p);
            if (this.it.local == null) {
                str = "ОБЛАКО";
            } else if (this.it.remote != null && this.it.synced()) {
                str = "☁ ✓";
            }
            if (str != null) {
                this.p.setTypeface(MpLobby.COND);
                this.p.setTextSize(SavesActivity.this.px(10.5f));
                this.p.setLetterSpacing(0.12f);
                this.r.set((width - SavesActivity.this.px(12.0f)) - (this.p.measureText(str) + SavesActivity.this.px(10.0f)), f2 - SavesActivity.this.px(11.0f), width - SavesActivity.this.px(12.0f), f2 + SavesActivity.this.px(3.0f));
                this.p.setColor(this.it.local == null ? -869643674 : -869381590);
                canvas.drawRoundRect(this.r, SavesActivity.this.px(3.0f), SavesActivity.this.px(3.0f), this.p);
                this.p.setColor(this.it.local == null ? -4201729 : -3280958);
                this.p.setTextAlign(Paint.Align.CENTER);
                canvas.drawText(str, this.r.centerX(), this.r.bottom - SavesActivity.this.px(4.0f), this.p);
                this.p.setLetterSpacing(0.0f);
            }
        }

        private String ellipsize(String str, float f) {
            return TextUtils.ellipsize(str, new TextPaint(this.p), f, TextUtils.TruncateAt.END).toString();
        }
    }

    final class Shot extends View {
        private Bitmap b;
        String hint;
        private Item it;
        private final float k;
        private final Paint p;
        private final RectF r;
        private final Rect src;

        Shot(Context context) {
            super(context);
            this.p = new Paint(3);
            this.r = new RectF();
            this.src = new Rect();
            this.k = DonateActivity.K;
            this.hint = "";
        }

        private int px(float f) {
            return Math.round(CopHome.dp(getContext(), f) * this.k);
        }

        int base() {
            return Math.min(Math.round((getWidth() * 9.0f) / 16.0f), px(170.0f));
        }

        @Override // android.view.View
        protected void onMeasure(int i, int i2) {
            int size = View.MeasureSpec.getSize(i);
            setMeasuredDimension(size, View.MeasureSpec.getMode(i2) == 1073741824 ? View.MeasureSpec.getSize(i2) : Math.min(Math.round((size * 9.0f) / 16.0f), px(170.0f)));
        }

        private float imgTop() {
            return Math.max(0, getHeight() - Math.min(getHeight(), getWidth()));
        }

        void set(Bitmap bitmap, Item item) {
            this.b = bitmap;
            this.it = item;
            invalidate();
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            this.r.set(px(2.0f), imgTop() + px(2.0f), getWidth() - px(2.0f), getHeight() - px(2.0f));
            if (this.b != null) {
                float width = this.r.width() / this.r.height();
                if (width >= 1.7777778f) {
                    int max = Math.max(1, Math.min(this.b.getHeight(), Math.round((this.b.getHeight() * 1.7777778f) / width)));
                    this.src.set(0, (this.b.getHeight() - max) / 2, this.b.getWidth(), (this.b.getHeight() + max) / 2);
                } else {
                    int max2 = Math.max(1, Math.round((this.b.getWidth() * width) / 1.7777778f));
                    this.src.set((this.b.getWidth() - max2) / 2, 0, (this.b.getWidth() + max2) / 2, this.b.getHeight());
                }
                canvas.drawBitmap(this.b, this.src, this.r, this.p);
                this.p.setShader(new RadialGradient(this.r.centerX(), this.r.centerY(), this.r.width() * 0.62f, 0, -1342177280, Shader.TileMode.CLAMP));
                canvas.drawRect(this.r, this.p);
                this.p.setShader(null);
            } else {
                this.p.setShader(new LinearGradient(0.0f, this.r.top, 0.0f, this.r.bottom, -14935790, -15987960, Shader.TileMode.CLAMP));
                canvas.drawRect(this.r, this.p);
                this.p.setShader(null);
                this.p.setColor(1086956122);
                this.p.setTextAlign(Paint.Align.CENTER);
                this.p.setTypeface(MpLobby.COND);
                this.p.setTextSize(px(13.0f));
                Item item = this.it;
                String str = item == null ? this.hint : item.local == null ? "СНИМОК ПОДГРУЖАЕТСЯ ИЗ ОБЛАКА" : "БЕЗ СНИМКА";
                MpLobby.shrink(this.p, str, this.r.width() * 0.9f);
                canvas.drawText(str, this.r.centerX(), this.r.centerY() + px(5.0f), this.p);
            }
            this.p.setStyle(Paint.Style.STROKE);
            this.p.setStrokeWidth(px(1.5f));
            this.p.setColor(-3562918);
            canvas.drawRect(this.r, this.p);
            this.p.setStyle(Paint.Style.FILL);
        }
    }

    private static ExecutorService quietExecutor() {
        return new ThreadPoolExecutor(1, 1, 0L, TimeUnit.MILLISECONDS, new LinkedBlockingQueue(), new ThreadPoolExecutor.DiscardPolicy());
    }
}
