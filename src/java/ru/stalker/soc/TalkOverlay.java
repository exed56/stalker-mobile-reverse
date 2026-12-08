package ru.stalker.soc;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapShader;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.LinearGradient;
import android.graphics.Matrix;
import android.graphics.Paint;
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
import android.util.Log;
import android.util.LruCache;
import android.view.MotionEvent;
import android.view.View;
import android.view.animation.DecelerateInterpolator;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import java.io.File;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import ru.stalker.soc.ShopHome;
import ru.stalker.soc.TalkOverlay;

/* loaded from: classes2.dex */
final class TalkOverlay extends FrameLayout {
    private static final int AMBER = -1527238;
    private static final Typeface COND = SocHome.COND;
    private static final Typeface COND_REG = SocHome.COND_REG;
    private static final int CREAM = -857384;
    private static final int DIM = -8620954;
    private static final int GREY = -5199720;
    static final String PREF = "touch_windows_on";
    private final LinearLayout answers;
    private final ScrollView answersScroll;
    private final AvatarView avatar;
    private final float d;
    private final LinearLayout events;
    private int eventsShown;
    private final TextView faction;
    private final Handler h;
    private final LinearLayout history;
    private final ScrollView historyScroll;
    private final FrameLayout journal;
    private final TextView journalBtn;
    private String lastLineKey;
    private final TextView leave;
    private final TextView line;
    private final ScrollView lineScroll;
    private final List<String[]> lines;
    private final Listener listener;
    private final TextView name;
    private String ourName;
    private final Runnable poll;
    private final TextView prev;
    private boolean running;
    private final Paint shade;
    private boolean shown;
    private String shownQuestions;
    private final LinearLayout subtitle;
    private final LinearLayout topRight;
    private final TextView trade;
    private final TextView upgrade;
    private int version;

    interface Listener {
        void onTalkVisible(boolean z);
    }

    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        return true;
    }

    TalkOverlay(Context context, Listener listener) {
        super(context);
        this.h = new Handler(Looper.getMainLooper());
        this.version = -1;
        this.lines = new ArrayList();
        this.ourName = "";
        this.shownQuestions = "";
        this.lastLineKey = "";
        this.poll = new Runnable() { // from class: ru.stalker.soc.TalkOverlay.3
            @Override // java.lang.Runnable
            public void run() {
                byte[] bArr;
                if (TalkOverlay.this.running) {
                    try {
                        bArr = GameActivity.nativeTalkState(TalkOverlay.this.version);
                    } catch (Throwable unused) {
                        bArr = null;
                    }
                    if (bArr != null) {
                        TalkOverlay.this.apply(new String(bArr, StandardCharsets.UTF_8));
                    }
                    TalkOverlay.this.h.postDelayed(this, TalkOverlay.this.shown ? 60L : 120L);
                }
            }
        };
        this.shade = new Paint();
        this.listener = listener;
        this.d = context.getResources().getDisplayMetrics().density;
        setVisibility(8);
        setWillNotDraw(false);
        setClickable(true);
        LinearLayout linearLayout = new LinearLayout(context);
        this.subtitle = linearLayout;
        linearLayout.setOrientation(1);
        LinearLayout linearLayout2 = new LinearLayout(context);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(80);
        AvatarView avatarView = new AvatarView(context);
        this.avatar = avatarView;
        linearLayout2.addView(avatarView, new LinearLayout.LayoutParams(dp(80.0f), dp(57.0f)));
        LinearLayout linearLayout3 = new LinearLayout(context);
        linearLayout3.setOrientation(1);
        linearLayout3.setPadding(dp(10.0f), 0, 0, dp(1.0f));
        linearLayout2.addView(linearLayout3, new LinearLayout.LayoutParams(0, -2, 1.0f));
        linearLayout.addView(linearLayout2);
        Typeface typeface = COND_REG;
        TextView text = text(context, 11.0f, GREY, typeface);
        this.prev = text;
        text.setMaxLines(2);
        text.setEllipsize(TextUtils.TruncateAt.END);
        linearLayout3.addView(text);
        LinearLayout linearLayout4 = new LinearLayout(context);
        linearLayout4.setOrientation(0);
        linearLayout4.setGravity(16);
        linearLayout4.setPadding(0, dp(2.0f), 0, 0);
        Typeface typeface2 = COND;
        TextView text2 = text(context, 16.0f, AMBER, typeface2);
        this.name = text2;
        text2.setPadding(0, 0, dp(8.0f), 0);
        text2.setShadowLayer(dp(4.0f), 0.0f, dp(1.0f), -872415232);
        linearLayout4.addView(text2);
        TextView text3 = text(context, 9.0f, CREAM, typeface2);
        this.faction = text3;
        text3.setLetterSpacing(0.08f);
        text3.setPadding(dp(7.0f), dp(3.0f), dp(7.0f), dp(3.0f));
        text3.setBackground(round(-1342177280, -1998015942, dp(1.0f), dp(6.0f)));
        linearLayout4.addView(text3);
        linearLayout3.addView(linearLayout4);
        TextView text4 = text(context, 15.0f, CREAM, typeface);
        this.line = text4;
        text4.setLineSpacing(dp(2.0f), 1.0f);
        text4.setShadowLayer(dp(5.0f), 0.0f, dp(1.0f), -301989888);
        ScrollView scrollView = new ScrollView(context) { // from class: ru.stalker.soc.TalkOverlay.1
            @Override // android.widget.ScrollView, android.widget.FrameLayout, android.view.View
            protected void onMeasure(int i, int i2) {
                int height = (int) (TalkOverlay.this.getHeight() * 0.3f);
                if (height > 0) {
                    i2 = View.MeasureSpec.makeMeasureSpec(height, Integer.MIN_VALUE);
                }
                super.onMeasure(i, i2);
            }
        };
        this.lineScroll = scrollView;
        scrollView.setOverScrollMode(2);
        scrollView.setVerticalScrollBarEnabled(false);
        scrollView.addView(text4);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.topMargin = dp(6.0f);
        linearLayout.addView(scrollView, layoutParams);
        addView(linearLayout, new FrameLayout.LayoutParams(0, -2, 8388691));
        LinearLayout linearLayout5 = new LinearLayout(context);
        this.answers = linearLayout5;
        linearLayout5.setOrientation(1);
        ScrollView scrollView2 = new ScrollView(context) { // from class: ru.stalker.soc.TalkOverlay.2
            @Override // android.widget.ScrollView, android.widget.FrameLayout, android.view.View
            protected void onMeasure(int i, int i2) {
                int height = (int) (TalkOverlay.this.getHeight() * 0.66f);
                if (height > 0) {
                    i2 = View.MeasureSpec.makeMeasureSpec(height, Integer.MIN_VALUE);
                }
                super.onMeasure(i, i2);
            }
        };
        this.answersScroll = scrollView2;
        scrollView2.setOverScrollMode(2);
        scrollView2.setVerticalScrollBarEnabled(false);
        scrollView2.addView(linearLayout5);
        addView(scrollView2, new FrameLayout.LayoutParams(0, -2, 8388693));
        LinearLayout linearLayout6 = new LinearLayout(context);
        this.topRight = linearLayout6;
        linearLayout6.setOrientation(0);
        linearLayout6.setGravity(16);
        TextView actionButton = actionButton(context, "ТОРГОВЛЯ", 1, new Runnable() { // from class: ru.stalker.soc.TalkOverlay$$ExternalSyntheticLambda6
            @Override // java.lang.Runnable
            public final void run() {
                TalkOverlay.this.m9361lambda$new$0$rustalkersocTalkOverlay();
            }
        });
        this.trade = actionButton;
        TextView actionButton2 = actionButton(context, "УЛУЧШЕНИЕ", 0, new Runnable() { // from class: ru.stalker.soc.TalkOverlay$$ExternalSyntheticLambda7
            @Override // java.lang.Runnable
            public final void run() {
                TalkOverlay.this.m9362lambda$new$1$rustalkersocTalkOverlay();
            }
        });
        this.upgrade = actionButton2;
        TextView actionButton3 = actionButton(context, "✕", 2, new Runnable() { // from class: ru.stalker.soc.TalkOverlay$$ExternalSyntheticLambda8
            @Override // java.lang.Runnable
            public final void run() {
                TalkOverlay.this.m9363lambda$new$2$rustalkersocTalkOverlay();
            }
        });
        this.leave = actionButton3;
        linearLayout6.addView(actionButton, new LinearLayout.LayoutParams(dp(136.0f), dp(36.0f)));
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(dp(136.0f), dp(36.0f));
        layoutParams2.leftMargin = dp(8.0f);
        linearLayout6.addView(actionButton2, layoutParams2);
        LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(dp(36.0f), dp(36.0f));
        layoutParams3.leftMargin = dp(8.0f);
        linearLayout6.addView(actionButton3, layoutParams3);
        addView(linearLayout6, new FrameLayout.LayoutParams(-2, -2, 8388661));
        LinearLayout linearLayout7 = new LinearLayout(context);
        this.events = linearLayout7;
        linearLayout7.setOrientation(1);
        linearLayout7.setGravity(1);
        addView(linearLayout7, new FrameLayout.LayoutParams(-2, -2, 49));
        TextView actionButton4 = actionButton(context, "ЖУРНАЛ", 0, new Runnable() { // from class: ru.stalker.soc.TalkOverlay$$ExternalSyntheticLambda9
            @Override // java.lang.Runnable
            public final void run() {
                TalkOverlay.this.toggleJournal();
            }
        });
        this.journalBtn = actionButton4;
        addView(actionButton4, new FrameLayout.LayoutParams(dp(104.0f), dp(34.0f), 8388659));
        FrameLayout frameLayout = new FrameLayout(context);
        this.journal = frameLayout;
        frameLayout.setVisibility(8);
        frameLayout.setBackground(new PanelBg(context));
        frameLayout.setClickable(true);
        LinearLayout linearLayout8 = new LinearLayout(context);
        this.history = linearLayout8;
        linearLayout8.setOrientation(1);
        linearLayout8.setPadding(dp(3.0f), dp(3.0f), dp(3.0f), dp(8.0f));
        ScrollView scrollView3 = new ScrollView(context);
        this.historyScroll = scrollView3;
        scrollView3.setOverScrollMode(2);
        scrollView3.setVerticalFadingEdgeEnabled(true);
        scrollView3.setFadingEdgeLength(dp(24.0f));
        scrollView3.addView(linearLayout8);
        FrameLayout.LayoutParams layoutParams4 = new FrameLayout.LayoutParams(-1, -1);
        layoutParams4.setMargins(dp(26.0f), dp(24.0f), dp(26.0f), dp(24.0f));
        frameLayout.addView(scrollView3, layoutParams4);
        addView(frameLayout, new FrameLayout.LayoutParams(0, -1, 8388611));
    }

    /* renamed from: lambda$new$0$ru-stalker-soc-TalkOverlay, reason: not valid java name */
    /* synthetic */ void m9361lambda$new$0$rustalkersocTalkOverlay() {
        act(2, "");
    }

    /* renamed from: lambda$new$1$ru-stalker-soc-TalkOverlay, reason: not valid java name */
    /* synthetic */ void m9362lambda$new$1$rustalkersocTalkOverlay() {
        act(3, "");
    }

    /* renamed from: lambda$new$2$ru-stalker-soc-TalkOverlay, reason: not valid java name */
    /* synthetic */ void m9363lambda$new$2$rustalkersocTalkOverlay() {
        act(4, "");
    }

    void start() {
        if (this.running) {
            return;
        }
        this.running = true;
        try {
            GameActivity.nativeTalkOverlay(true);
            this.h.post(this.poll);
        } catch (Throwable unused) {
            this.running = false;
        }
    }

    boolean showing() {
        return this.shown;
    }

    void stop() {
        this.running = false;
        this.h.removeCallbacks(this.poll);
        try {
            GameActivity.nativeTalkOverlay(false);
        } catch (Throwable unused) {
        }
    }

    void off() {
        stop();
        setShown(false);
    }

    void demo(String str) {
        this.running = false;
        this.h.removeCallbacks(this.poll);
        apply("100000\u001f1\u001f1\u001f1\u001f1\u001fБорода\u001fДегтярёв\u001fstalker\u001f" + (str + "/ui_cache/ui_ui_actor_portrets.dds|0|0|123|87") + "\u001f\u001eL0\u001fБорода\u001fНу, здравствуй, сталкер. На «Скадовске» всегда рады тем, кто с хабаром приходит. Чего хотел?\u001eL1\u001fДегтярёв\u001fЕсть работа для меня?\u001eL2\u001f" + (str + "/shop/ui_icon_equipment.dds|300|700|350|750") + "\u001fПолучен предмет\nАптечка\u001eL0\u001fБорода\u001fРабота есть, как не быть. Мужики в Затоне пропадают, а вертолёты — так вообще загадка. Принесёшь что дельное — не обижу.\u001eQ0\u001fa1\u001fКакую работу ты можешь предложить?\u001eQ0\u001fa2\u001fРасскажи о Затоне.\u001eQ0\u001fa3\u001fЧто слышно про упавшие вертолёты?\u001eQ1\u001fa4\u001fБывай.");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void apply(String str) {
        int i = -1;
        String[] split = str.split("\u001e", -1);
        String[] split2 = split[0].split("\u001f", -1);
        if (split2.length < 9) {
            return;
        }
        try {
            this.version = Integer.parseInt(split2[0]);
            boolean equals = "1".equals(split2[1]);
            ArrayList arrayList = new ArrayList();
            ArrayList<String[]> arrayList2 = new ArrayList();
            int i2 = 1;
            while (i2 < split.length) {
                String str2 = split[i2];
                if (!str2.isEmpty()) {
                    String[] split3 = str2.substring(1).split("\u001f", i);
                    if (str2.charAt(0) == 'L' && split3.length >= 3) {
                        arrayList.add(split3);
                    } else if (str2.charAt(0) == 'Q' && split3.length >= 3) {
                        arrayList2.add(split3);
                    }
                }
                i2++;
                i = -1;
            }
            if (!equals) {
                setShown(false);
                return;
            }
            this.ourName = clean(split2[6]);
            this.name.setText(clean(split2[5]));
            this.faction.setText(factionName(split2[7]).toUpperCase(Locale.ROOT));
            this.avatar.setCommunity(split2[7], clean(split2[5]));
            final String str3 = split2[8];
            if (!str3.equals(this.avatar.spec)) {
                this.avatar.spec = str3;
                this.avatar.setPortrait(null);
                Icons.load(str3, new Icons.Done() { // from class: ru.stalker.soc.TalkOverlay$$ExternalSyntheticLambda2
                    @Override // ru.stalker.soc.TalkOverlay.Icons.Done
                    public final void accept(Bitmap bitmap) {
                        TalkOverlay.this.m9360lambda$apply$3$rustalkersocTalkOverlay(str3, bitmap);
                    }
                });
            }
            this.trade.setVisibility("1".equals(split2[2]) ? 0 : 8);
            this.upgrade.setVisibility("1".equals(split2[3]) ? 0 : 8);
            this.leave.setVisibility("1".equals(split2[4]) ? 0 : 8);
            setLines(arrayList);
            StringBuilder sb = new StringBuilder();
            for (String[] strArr : arrayList2) {
                sb.append(strArr[1]);
                sb.append((char) 1);
                sb.append(strArr[2]);
                sb.append((char) 2);
            }
            if (!sb.toString().equals(this.shownQuestions)) {
                this.shownQuestions = sb.toString();
                this.answers.removeAllViews();
                Iterator it = arrayList2.iterator();
                int i3 = 0;
                while (it.hasNext()) {
                    i3++;
                    addQuestion(i3, (String[]) it.next(), arrayList2.size());
                }
                this.answersScroll.scrollTo(0, 0);
                this.answers.setAlpha(0.0f);
                this.answers.setTranslationX(dp(30.0f));
                this.answers.animate().alpha(1.0f).translationX(0.0f).setDuration(220L).setInterpolator(new DecelerateInterpolator()).start();
            }
            setShown(true);
        } catch (NumberFormatException unused) {
        }
    }

    /* renamed from: lambda$apply$3$ru-stalker-soc-TalkOverlay, reason: not valid java name */
    /* synthetic */ void m9360lambda$apply$3$rustalkersocTalkOverlay(String str, Bitmap bitmap) {
        if (str.equals(this.avatar.spec)) {
            this.avatar.setPortrait(bitmap);
        }
    }

    private void setLines(List<String[]> list) {
        if (list.size() < this.lines.size()) {
            this.lines.clear();
            this.history.removeAllViews();
        }
        for (int size = this.lines.size(); size < list.size(); size++) {
            addHistory(list.get(size));
            if ("2".equals(list.get(size)[0]) && this.shown) {
                showEvent(list.get(size));
            }
        }
        this.lines.clear();
        this.lines.addAll(list);
        String[] strArr = null;
        int i = -1;
        String[] strArr2 = null;
        for (int size2 = list.size() - 1; size2 >= 0 && strArr2 == null; size2--) {
            if ("0".equals(list.get(size2)[0])) {
                strArr2 = list.get(size2);
                i = size2;
            }
        }
        if (i < 0) {
            i = list.size();
        }
        for (int i2 = i - 1; i2 >= 0 && strArr == null; i2--) {
            if (!"1".equals(list.get(i2)[0])) {
                if ("0".equals(list.get(i2)[0])) {
                    break;
                }
            } else {
                strArr = list.get(i2);
            }
        }
        String str = (strArr2 == null ? "" : strArr2[2]) + "\u0001" + (strArr == null ? "" : strArr[2]);
        if (str.equals(this.lastLineKey)) {
            return;
        }
        this.lastLineKey = str;
        this.prev.setText(strArr == null ? "" : "ВЫ:  " + clean(strArr[2]));
        this.prev.setVisibility(strArr == null ? 8 : 0);
        this.line.setText(strArr2 != null ? clean(strArr2[2]) : "");
        this.lineScroll.scrollTo(0, 0);
        this.line.setAlpha(0.0f);
        this.line.setTranslationY(dp(10.0f));
        this.line.animate().alpha(1.0f).translationY(0.0f).setDuration(260L).setInterpolator(new DecelerateInterpolator()).start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void toggleJournal() {
        boolean z = this.journal.getVisibility() != 0;
        this.journal.setVisibility(z ? 0 : 8);
        this.subtitle.setVisibility(z ? 4 : 0);
        this.journalBtn.setText(z ? "НАЗАД" : "ЖУРНАЛ");
        this.journalBtn.bringToFront();
        if (z) {
            this.journal.setAlpha(0.0f);
            this.journal.animate().alpha(1.0f).setDuration(180L).start();
            this.historyScroll.post(new Runnable() { // from class: ru.stalker.soc.TalkOverlay$$ExternalSyntheticLambda11
                @Override // java.lang.Runnable
                public final void run() {
                    TalkOverlay.this.m9366lambda$toggleJournal$4$rustalkersocTalkOverlay();
                }
            });
        }
    }

    /* renamed from: lambda$toggleJournal$4$ru-stalker-soc-TalkOverlay, reason: not valid java name */
    /* synthetic */ void m9366lambda$toggleJournal$4$rustalkersocTalkOverlay() {
        this.historyScroll.scrollTo(0, this.history.getHeight());
    }

    private void setShown(boolean z) {
        if (z == this.shown) {
            return;
        }
        this.shown = z;
        if (z) {
            setVisibility(0);
            setAlpha(0.0f);
            animate().alpha(1.0f).setDuration(200L).start();
        } else {
            animate().cancel();
            setVisibility(8);
            if (this.journal.getVisibility() == 0) {
                toggleJournal();
            }
            this.lines.clear();
            this.history.removeAllViews();
            this.shownQuestions = "";
            this.lastLineKey = "";
        }
        Listener listener = this.listener;
        if (listener != null) {
            listener.onTalkVisible(z);
        }
    }

    private void act(int i, String str) {
        try {
            GameActivity.nativeTalkAction(i, str);
        } catch (Throwable unused) {
        }
        performHapticFeedback(1);
    }

    private void addHistory(String[] strArr) {
        int i;
        int i2;
        int charAt = strArr[0].isEmpty() ? 0 : strArr[0].charAt(0) - '0';
        String clean = clean(strArr[1]);
        String clean2 = clean(strArr[2]);
        if (clean2.isEmpty()) {
            return;
        }
        Context context = getContext();
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        layoutParams.topMargin = dp(10.0f);
        if (charAt == 2) {
            View eventCard = eventCard(strArr, 34, 12);
            layoutParams.gravity = 1;
            this.history.addView(eventCard, layoutParams);
            return;
        }
        boolean z = charAt == 1;
        LinearLayout linearLayout = new LinearLayout(context);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(dp(11.0f), dp(7.0f), dp(11.0f), dp(8.0f));
        int dp = dp(1.0f);
        int dp2 = dp(12.0f);
        if (z) {
            i = -264623086;
            i2 = -7706074;
        } else {
            i = -266330857;
            i2 = -11910606;
        }
        linearLayout.setBackground(round(i, i2, dp, dp2));
        TextView text = text(context, 10.0f, z ? AMBER : -2513855, COND);
        if (z) {
            clean = this.ourName.isEmpty() ? "ВЫ" : this.ourName;
        }
        text.setText(clean.toUpperCase(Locale.ROOT));
        text.setLetterSpacing(0.06f);
        TextView text2 = text(context, 13.0f, CREAM, COND_REG);
        text2.setText(clean2);
        text2.setLineSpacing(dp(2.0f), 1.0f);
        text2.setMaxWidth((int) (journalWidth() * 0.82f));
        linearLayout.addView(text);
        linearLayout.addView(text2);
        layoutParams.gravity = z ? 8388613 : 8388611;
        this.history.addView(linearLayout, layoutParams);
    }

    private View eventCard(String[] strArr, int i, int i2) {
        Context context = getContext();
        LinearLayout linearLayout = new LinearLayout(context);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        linearLayout.setPadding(dp(9.0f), dp(6.0f), dp(14.0f), dp(6.0f));
        linearLayout.setBackground(round(-267054583, -857165254, dp(1.0f), dp(12.0f)));
        final IconView iconView = new IconView(context);
        float f = i;
        linearLayout.addView(iconView, new LinearLayout.LayoutParams(dp(1.5f * f), dp(f)));
        String clean = clean(strArr[2]);
        int indexOf = clean.indexOf(10);
        LinearLayout linearLayout2 = new LinearLayout(context);
        linearLayout2.setOrientation(1);
        linearLayout2.setPadding(dp(9.0f), 0, 0, 0);
        TextView text = text(context, i2 + 1, AMBER, COND);
        text.setText(indexOf < 0 ? clean : clean.substring(0, indexOf));
        linearLayout2.addView(text);
        if (indexOf >= 0) {
            TextView text2 = text(context, i2, CREAM, COND_REG);
            text2.setText(clean.substring(indexOf + 1).trim());
            text2.setMaxWidth((int) (getWidth() * 0.4f));
            linearLayout2.addView(text2);
        }
        linearLayout.addView(linearLayout2);
        String str = strArr[1];
        if (str.isEmpty()) {
            iconView.setVisibility(8);
            return linearLayout;
        }
        Icons.load(str, new Icons.Done() { // from class: ru.stalker.soc.TalkOverlay$$ExternalSyntheticLambda3
            @Override // ru.stalker.soc.TalkOverlay.Icons.Done
            public final void accept(Bitmap bitmap) {
                TalkOverlay.IconView.this.set(bitmap);
            }
        });
        return linearLayout;
    }

    private void showEvent(String[] strArr) {
        final View eventCard = eventCard(strArr, 42, 13);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        layoutParams.topMargin = dp(10.0f);
        this.events.addView(eventCard, layoutParams);
        eventCard.setAlpha(0.0f);
        eventCard.setTranslationY(-dp(40.0f));
        eventCard.animate().alpha(1.0f).translationY(0.0f).setDuration(320L).setInterpolator(new DecelerateInterpolator()).start();
        this.h.postDelayed(new Runnable() { // from class: ru.stalker.soc.TalkOverlay$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                TalkOverlay.this.m9365lambda$showEvent$6$rustalkersocTalkOverlay(eventCard);
            }
        }, 4200L);
    }

    /* renamed from: lambda$showEvent$6$ru-stalker-soc-TalkOverlay, reason: not valid java name */
    /* synthetic */ void m9365lambda$showEvent$6$rustalkersocTalkOverlay(final View view) {
        view.animate().alpha(0.0f).translationY(-dp(20.0f)).setDuration(400L).withEndAction(new Runnable() { // from class: ru.stalker.soc.TalkOverlay$$ExternalSyntheticLambda10
            @Override // java.lang.Runnable
            public final void run() {
                TalkOverlay.this.m9364lambda$showEvent$5$rustalkersocTalkOverlay(view);
            }
        }).start();
    }

    /* renamed from: lambda$showEvent$5$ru-stalker-soc-TalkOverlay, reason: not valid java name */
    /* synthetic */ void m9364lambda$showEvent$5$rustalkersocTalkOverlay(View view) {
        this.events.removeView(view);
    }

    private void addQuestion(int i, String[] strArr, int i2) {
        Context context = getContext();
        boolean equals = "1".equals(strArr[0]);
        final String str = strArr[1];
        LinearLayout linearLayout = new LinearLayout(context);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        linearLayout.setMinimumHeight(dp(i2 > 5 ? 32.0f : 36.0f));
        linearLayout.setPadding(dp(8.0f), dp(5.0f), dp(10.0f), dp(5.0f));
        StateListDrawable stateListDrawable = new StateListDrawable();
        stateListDrawable.addState(new int[]{android.R.attr.state_pressed}, round(-262520040, AMBER, dp(2.0f), dp(10.0f)));
        stateListDrawable.addState(new int[0], round(equals ? -1072689653 : -669510384, equals ? 1719693408 : -865446872, dp(1.0f), dp(10.0f)));
        linearLayout.setBackground(stateListDrawable);
        int i3 = GREY;
        TextView text = text(context, 11.0f, equals ? GREY : -15068150, COND);
        text.setGravity(17);
        text.setText(equals ? "✕" : String.valueOf(i));
        text.setBackground(equals ? round(0, -1434423200, dp(1.0f), dp(6.0f)) : round(AMBER, 0, 0, dp(6.0f)));
        linearLayout.addView(text, new LinearLayout.LayoutParams(dp(21.0f), dp(21.0f)));
        float f = i2 > 5 ? 12.0f : 13.0f;
        if (!equals) {
            i3 = CREAM;
        }
        TextView text2 = text(context, f, i3, COND_REG);
        text2.setText(clean(strArr[2]));
        text2.setPadding(dp(9.0f), 0, 0, 0);
        text2.setMaxLines(3);
        text2.setEllipsize(TextUtils.TruncateAt.END);
        linearLayout.addView(text2, new LinearLayout.LayoutParams(0, -2, 1.0f));
        linearLayout.setClickable(true);
        linearLayout.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.soc.TalkOverlay$$ExternalSyntheticLambda5
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                TalkOverlay.this.m9359lambda$addQuestion$7$rustalkersocTalkOverlay(str, view);
            }
        });
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.topMargin = dp(5.0f);
        this.answers.addView(linearLayout, layoutParams);
    }

    /* renamed from: lambda$addQuestion$7$ru-stalker-soc-TalkOverlay, reason: not valid java name */
    /* synthetic */ void m9359lambda$addQuestion$7$rustalkersocTalkOverlay(String str, View view) {
        this.answers.animate().alpha(0.3f).setDuration(120L).start();
        act(1, str);
    }

    @Override // android.view.View
    protected void onSizeChanged(int i, int i2, int i3, int i4) {
        super.onSizeChanged(i, i2, i3, i4);
        post(new Runnable() { // from class: ru.stalker.soc.TalkOverlay$$ExternalSyntheticLambda4
            @Override // java.lang.Runnable
            public final void run() {
                TalkOverlay.this.place();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void place() {
        int width = getWidth();
        if (width <= 0) {
            return;
        }
        FrameLayout.LayoutParams layoutParams = (FrameLayout.LayoutParams) this.subtitle.getLayoutParams();
        float f = width;
        layoutParams.width = (int) (0.5f * f);
        layoutParams.setMargins(dp(24.0f), 0, 0, dp(16.0f));
        this.subtitle.setLayoutParams(layoutParams);
        FrameLayout.LayoutParams layoutParams2 = (FrameLayout.LayoutParams) this.answersScroll.getLayoutParams();
        layoutParams2.width = (int) Math.min(f * 0.38f, dp(440.0f));
        layoutParams.width = Math.min(layoutParams.width, (((width - layoutParams2.width) - dp(20.0f)) - dp(24.0f)) - dp(30.0f));
        this.subtitle.setLayoutParams(layoutParams);
        layoutParams2.setMargins(0, 0, dp(20.0f), dp(16.0f));
        this.answersScroll.setLayoutParams(layoutParams2);
        FrameLayout.LayoutParams layoutParams3 = (FrameLayout.LayoutParams) this.topRight.getLayoutParams();
        layoutParams3.setMargins(0, dp(12.0f), dp(20.0f), 0);
        this.topRight.setLayoutParams(layoutParams3);
        FrameLayout.LayoutParams layoutParams4 = (FrameLayout.LayoutParams) this.events.getLayoutParams();
        layoutParams4.setMargins(0, dp(56.0f), 0, 0);
        this.events.setLayoutParams(layoutParams4);
        FrameLayout.LayoutParams layoutParams5 = (FrameLayout.LayoutParams) this.journalBtn.getLayoutParams();
        layoutParams5.setMargins(dp(20.0f), dp(12.0f), 0, 0);
        this.journalBtn.setLayoutParams(layoutParams5);
        FrameLayout.LayoutParams layoutParams6 = (FrameLayout.LayoutParams) this.journal.getLayoutParams();
        layoutParams6.width = journalWidth();
        layoutParams6.setMargins(dp(14.0f), dp(54.0f), 0, dp(14.0f));
        this.journal.setLayoutParams(layoutParams6);
    }

    private int journalWidth() {
        return (int) ((getWidth() > 0 ? getWidth() : getResources().getDisplayMetrics().widthPixels) * 0.55f);
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        int width = getWidth();
        float height = getHeight();
        float f = height * 0.38f;
        this.shade.setShader(new LinearGradient(0.0f, f, 0.0f, height, new int[]{0, -1442840576, -436207616}, new float[]{0.0f, 0.55f, 1.0f}, Shader.TileMode.CLAMP));
        float f2 = width;
        canvas.drawRect(0.0f, f, f2, height, this.shade);
        float f3 = height * 0.2f;
        this.shade.setShader(new LinearGradient(0.0f, 0.0f, 0.0f, f3, -2013265920, 0, Shader.TileMode.CLAMP));
        canvas.drawRect(0.0f, 0.0f, f2, f3, this.shade);
        super.onDraw(canvas);
    }

    private TextView actionButton(Context context, String str, int i, final Runnable runnable) {
        TextView text = text(context, i == 2 ? 16.0f : 12.0f, i == 1 ? -15068150 : CREAM, COND);
        text.setText(str);
        text.setGravity(17);
        text.setLetterSpacing(i == 2 ? 0.0f : 0.08f);
        if (i == 1) {
            text.setBackground(new ShopHome.FrameBg(context, ShopHome.BUY, 10.0f));
        } else if (i == 2) {
            text.setBackground(round(-871100148, -1427590598, dp(2.0f), dp(18.0f)));
        } else {
            text.setBackground(round(-871100148, -1712803270, dp(1.0f), dp(8.0f)));
        }
        text.setClickable(true);
        text.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.soc.TalkOverlay$$ExternalSyntheticLambda0
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                TalkOverlay.lambda$actionButton$9(runnable, view);
            }
        });
        return text;
    }

    static /* synthetic */ void lambda$actionButton$9(Runnable runnable, final View view) {
        view.animate().scaleX(0.93f).scaleY(0.93f).setDuration(70L).withEndAction(new Runnable() { // from class: ru.stalker.soc.TalkOverlay$$ExternalSyntheticLambda12
            @Override // java.lang.Runnable
            public final void run() {
                view.animate().scaleX(1.0f).scaleY(1.0f).setDuration(110L).start();
            }
        }).start();
        runnable.run();
    }

    private View divider(Context context) {
        View view = new View(context);
        view.setBackground(new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT, new int[]{15249978, -1427590598, 15249978}));
        return view;
    }

    private TextView text(Context context, float f, int i, Typeface typeface) {
        TextView textView = new TextView(context);
        textView.setTextSize(2, f);
        textView.setTextColor(i);
        textView.setTypeface(typeface);
        textView.setIncludeFontPadding(false);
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

    /* JADX INFO: Access modifiers changed from: private */
    public int dp(float f) {
        return Math.round(f * this.d);
    }

    static String clean(String str) {
        if (str == null) {
            return "";
        }
        return str.replaceAll("%c\\[[^\\]]*\\]", "").replace("\\n", "\n").replace('\r', '\n').replaceAll("[ \\t]+", " ").replaceAll("\\n{3,}", "\n\n").trim();
    }

    static String factionName(String str) {
        if (str == null) {
            str = "";
        }
        str.hashCode();
        switch (str) {
            case "stalker":
                return "Сталкеры";
            case "military":
            case "army":
                return "Военные";
            case "bandit":
                return "Бандиты";
            case "ecolog":
                return "Учёные";
            case "killer":
                return "Наёмники";
            case "trader":
                return "Торговцы";
            case "freedom":
                return "Свобода";
            case "renegade":
                return "Ренегаты";
            case "monolith":
                return "Монолит";
            case "zombied":
                return "Зомбированные";
            case "csky":
                return "Чистое небо";
            case "dolg":
                return "Долг";
            default:
                return "Сталкер";
        }
    }

    private final class AvatarView extends View {
        private Bitmap art;
        private String key;
        private String letter;
        private final Paint p;
        private Bitmap portrait;
        private final Paint ring;
        String spec;
        private final Paint txt;

        AvatarView(Context context) {
            super(context);
            this.spec = "";
            this.key = "";
            this.letter = "";
            this.p = new Paint(3);
            Paint paint = new Paint(1);
            this.ring = paint;
            Paint paint2 = new Paint(1);
            this.txt = paint2;
            paint.setStyle(Paint.Style.STROKE);
            paint.setColor(TalkOverlay.AMBER);
            paint2.setColor(-15068150);
            paint2.setTypeface(TalkOverlay.COND);
            paint2.setTextAlign(Paint.Align.CENTER);
        }

        void setCommunity(String str, String str2) {
            String str3;
            str3 = "";
            if (str == null) {
                str = "";
            }
            str.hashCode();
            switch (str) {
                case "military":
                case "army":
                    str3 = "sh_peace_army";
                    break;
                case "bandit":
                    str3 = "sh_peace_bandit";
                    break;
                case "killer":
                    str3 = "sh_peace_killer";
                    break;
                case "freedom":
                    str3 = "sh_peace_freedom";
                    break;
                case "renegade":
                    str3 = "sh_peace_renegade";
                    break;
                case "dolg":
                    str3 = "sh_peace_dolg";
                    break;
            }
            this.letter = str2.isEmpty() ? "?" : str2.substring(0, 1).toUpperCase(Locale.ROOT);
            if (str3.equals(this.key)) {
                invalidate();
                return;
            }
            this.key = str3;
            this.art = str3.isEmpty() ? null : ShopHome.bmp(getContext(), str3);
            invalidate();
        }

        void setPortrait(Bitmap bitmap) {
            this.portrait = bitmap;
            invalidate();
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            RectF rectF = new RectF(TalkOverlay.this.dp(1.0f), TalkOverlay.this.dp(1.0f), getWidth() - TalkOverlay.this.dp(1.0f), getHeight() - TalkOverlay.this.dp(1.0f));
            float dp = TalkOverlay.this.dp(12.0f);
            this.p.setShader(null);
            this.p.setColor(-535818742);
            canvas.drawRoundRect(rectF, dp, dp, this.p);
            Bitmap bitmap = this.portrait;
            if (bitmap == null) {
                bitmap = this.art;
            }
            if (bitmap != null) {
                BitmapShader bitmapShader = new BitmapShader(bitmap, Shader.TileMode.CLAMP, Shader.TileMode.CLAMP);
                float max = Math.max(rectF.width() / bitmap.getWidth(), rectF.height() / bitmap.getHeight());
                Matrix matrix = new Matrix();
                matrix.setScale(max, max);
                matrix.postTranslate(rectF.centerX() - ((bitmap.getWidth() * max) / 2.0f), rectF.centerY() - ((bitmap.getHeight() * max) / 2.0f));
                bitmapShader.setLocalMatrix(matrix);
                this.p.setShader(bitmapShader);
                canvas.drawRoundRect(rectF, dp, dp, this.p);
                this.p.setShader(new LinearGradient(0.0f, rectF.bottom - (rectF.height() * 0.35f), 0.0f, rectF.bottom, 0, -1442840576, Shader.TileMode.CLAMP));
                canvas.drawRoundRect(rectF, dp, dp, this.p);
            } else {
                this.txt.setTextSize(rectF.width() * 0.5f);
                this.txt.setColor(TalkOverlay.AMBER);
                canvas.drawText(this.letter, rectF.centerX(), rectF.centerY() + (rectF.width() * 0.18f), this.txt);
            }
            this.ring.setStrokeWidth(TalkOverlay.this.dp(2.0f));
            canvas.drawRoundRect(rectF, dp, dp, this.ring);
        }

        private void unusedCircle(Canvas canvas) {
            float width = getWidth();
            float height = getHeight();
            float min = (Math.min(width, height) / 2.0f) - TalkOverlay.this.dp(2.0f);
            if (this.art != null) {
                BitmapShader bitmapShader = new BitmapShader(this.art, Shader.TileMode.CLAMP, Shader.TileMode.CLAMP);
                float min2 = (min * 2.0f) / Math.min(this.art.getWidth(), this.art.getHeight());
                Matrix matrix = new Matrix();
                matrix.setScale(min2, min2);
                float f = width / 2.0f;
                float f2 = height / 2.0f;
                matrix.postTranslate(f - ((this.art.getWidth() * min2) / 2.0f), f2 - ((this.art.getHeight() * min2) / 2.0f));
                bitmapShader.setLocalMatrix(matrix);
                this.p.setShader(bitmapShader);
                canvas.drawCircle(f, f2, min, this.p);
            } else {
                this.p.setShader(null);
                this.p.setColor(TalkOverlay.AMBER);
                float f3 = width / 2.0f;
                float f4 = height / 2.0f;
                canvas.drawCircle(f3, f4, min, this.p);
                this.txt.setTextSize(1.1f * min);
                canvas.drawText(this.letter, f3, f4 + (0.38f * min), this.txt);
            }
            this.ring.setStrokeWidth(TalkOverlay.this.dp(2.0f));
            canvas.drawCircle(width / 2.0f, height / 2.0f, min, this.ring);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    final class IconView extends View {
        private Bitmap b;
        private final Paint p;

        IconView(Context context) {
            super(context);
            this.p = new Paint(3);
        }

        void set(Bitmap bitmap) {
            this.b = bitmap;
            invalidate();
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            if (this.b == null) {
                return;
            }
            float min = Math.min(getWidth() / this.b.getWidth(), getHeight() / this.b.getHeight());
            float width = this.b.getWidth() * min;
            float height = this.b.getHeight() * min;
            canvas.drawBitmap(this.b, (Rect) null, new RectF((getWidth() - width) / 2.0f, (getHeight() - height) / 2.0f, (getWidth() + width) / 2.0f, (getHeight() + height) / 2.0f), this.p);
        }
    }

    static final class Icons {
        private static final ExecutorService io = Executors.newSingleThreadExecutor();
        private static final Handler ui = new Handler(Looper.getMainLooper());
        private static final LruCache<String, Bitmap> atlases = new LruCache<>(2);
        private static final LruCache<String, Bitmap> crops = new LruCache<>(96);

        interface Done {
            void accept(Bitmap bitmap);
        }

        Icons() {
        }

        static void load(final String str, final Done done) {
            if (str == null || str.isEmpty()) {
                return;
            }
            Bitmap bitmap = crops.get(str);
            if (bitmap != null) {
                done.accept(bitmap);
            } else {
                io.execute(new Runnable() { // from class: ru.stalker.soc.TalkOverlay$Icons$$ExternalSyntheticLambda1
                    @Override // java.lang.Runnable
                    public final void run() {
                        TalkOverlay.Icons.lambda$load$1(str, done);
                    }
                });
            }
        }

        static /* synthetic */ void lambda$load$1(String str, final Done done) {
            final Bitmap bitmap = null;
            try {
                String[] split = str.split("\\|");
                Bitmap crop = TalkOverlay.crop(split, 0);
                if (crop != null) {
                    if (split.length >= 12) {
                        crop = crop.copy(Bitmap.Config.ARGB_8888, true);
                        Canvas canvas = new Canvas(crop);
                        int i = 5;
                        while (true) {
                            if (i + 6 >= split.length) {
                                break;
                            }
                            Bitmap crop2 = TalkOverlay.crop(split, i);
                            if (crop2 != null) {
                                canvas.drawBitmap(crop2, Integer.parseInt(split[i + 5]), Integer.parseInt(split[r5]), (Paint) null);
                            }
                            i += 7;
                        }
                    }
                    bitmap = TalkOverlay.trim(crop);
                    crops.put(str, bitmap);
                }
            } catch (Throwable th) {
                Log.w("StalkerIcons", "значок не загружен: " + str, th);
            }
            if (bitmap != null) {
                ui.post(new Runnable() { // from class: ru.stalker.soc.TalkOverlay$Icons$$ExternalSyntheticLambda0
                    @Override // java.lang.Runnable
                    public final void run() {
                        TalkOverlay.Icons.Done.this.accept(bitmap);
                    }
                });
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static Bitmap crop(String[] strArr, int i) throws IOException {
        int i2;
        int i3;
        int i4;
        int i5;
        Bitmap bitmap = (Bitmap) Icons.atlases.get(strArr[i]);
        if (bitmap == null && (bitmap = ShopPage.readDds(Files.readAllBytes(new File(strArr[i]).toPath()), Long.MAX_VALUE)) != null) {
            Icons.atlases.put(strArr[i], bitmap);
        }
        if (bitmap == null) {
            return null;
        }
        if (strArr.length >= i + 5) {
            i3 = Integer.parseInt(strArr[i + 1]);
            i4 = Integer.parseInt(strArr[i + 2]);
            i5 = Integer.parseInt(strArr[i + 3]);
            i2 = Integer.parseInt(strArr[i + 4]);
        } else {
            i2 = 0;
            i3 = 0;
            i4 = 0;
            i5 = 0;
        }
        if (i5 <= i3 || i2 <= i4) {
            i5 = bitmap.getWidth();
            i2 = bitmap.getHeight();
            i3 = 0;
            i4 = 0;
        }
        int max = Math.max(0, Math.min(i3, bitmap.getWidth() - 1));
        int max2 = Math.max(0, Math.min(i4, bitmap.getHeight() - 1));
        return Bitmap.createBitmap(bitmap, max, max2, Math.max(max + 1, Math.min(i5, bitmap.getWidth())) - max, Math.max(max2 + 1, Math.min(i2, bitmap.getHeight())) - max2);
    }

    static Bitmap trim(Bitmap bitmap) {
        int width = bitmap.getWidth();
        int height = bitmap.getHeight();
        if (width < 8 || height < 8 || !bitmap.hasAlpha()) {
            return bitmap;
        }
        int[] iArr = new int[width * height];
        bitmap.getPixels(iArr, 0, width, 0, 0, width, height);
        int i = -1;
        int i2 = -1;
        int i3 = width;
        int i4 = height;
        for (int i5 = 0; i5 < height; i5++) {
            for (int i6 = 0; i6 < width; i6++) {
                if ((iArr[(i5 * width) + i6] >>> 24) > 24) {
                    if (i6 < i3) {
                        i3 = i6;
                    }
                    if (i6 > i) {
                        i = i6;
                    }
                    if (i5 < i4) {
                        i4 = i5;
                    }
                    if (i5 > i2) {
                        i2 = i5;
                    }
                }
            }
        }
        if (i < 0) {
            return bitmap;
        }
        int max = Math.max(1, Math.min(width, height) / 25);
        int max2 = Math.max(0, i3 - max);
        int max3 = Math.max(0, i4 - max);
        int min = Math.min(width - 1, i + max);
        int min2 = Math.min(height - 1, i2 + max);
        int i7 = (min - max2) + 1;
        return (((float) i7) < ((float) width) * 0.94f || ((float) ((min2 - max3) + 1)) < ((float) height) * 0.94f) ? Bitmap.createBitmap(bitmap, max2, max3, i7, (min2 - max3) + 1) : bitmap;
    }

    private static final class PanelBg extends Drawable {
        private final Paint fill;
        private final ShopHome.FrameBg frame;
        private final float inset;
        private final RectF r;

        @Override // android.graphics.drawable.Drawable
        public int getOpacity() {
            return -3;
        }

        @Override // android.graphics.drawable.Drawable
        public void setColorFilter(ColorFilter colorFilter) {
        }

        PanelBg(Context context) {
            Paint paint = new Paint(1);
            this.fill = paint;
            this.r = new RectF();
            this.frame = new ShopHome.FrameBg(context, ShopHome.BANNER, 18.0f);
            this.inset = context.getResources().getDisplayMetrics().density * 8.0f;
            paint.setColor(-233697264);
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

        @Override // android.graphics.drawable.Drawable
        public void setAlpha(int i) {
            this.fill.setAlpha(i);
            this.frame.setAlpha(i);
        }
    }
}
