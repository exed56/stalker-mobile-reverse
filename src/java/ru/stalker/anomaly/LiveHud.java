package ru.stalker.anomaly;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.drawable.GradientDrawable;
import android.os.Handler;
import android.os.Looper;
import android.text.InputFilter;
import android.text.TextPaint;
import android.view.KeyEvent;
import android.view.View;
import android.view.inputmethod.InputMethodManager;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.TextView;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.function.Supplier;
import org.json.JSONArray;
import org.json.JSONObject;
import ru.stalker.anomaly.LiveArt;

/* loaded from: classes.dex */
final class LiveHud extends FrameLayout {
    private String banner;
    private String banner2;
    private int bannerColor;
    private boolean bannerDrawn;
    private long bannerUntil;
    Supplier<LegendBanner> big;
    private LinearLayout chat;
    private final Bitmap coin;
    private final float d;
    private final Engine engine;
    private final Handler h;
    private final ExecutorService io;
    private final Map<Integer, Integer> lastState;
    private final Runnable loop;
    private Runnable onEvent;
    private final Paint p;
    private final Bitmap plate;
    private final List<int[]> rows;
    private boolean running;
    private int said;
    private int talkGen;
    private int talkMeet;
    private final TextPaint tp;

    interface Engine {
        boolean inWorld();

        String status();

        String talkPoll();

        void talkPush(int i, byte[] bArr, byte[] bArr2, byte[] bArr3);
    }

    LiveHud(Context context, Engine engine) {
        super(context);
        this.h = new Handler(Looper.getMainLooper());
        this.p = new Paint(3);
        TextPaint textPaint = new TextPaint(1);
        this.tp = textPaint;
        this.rows = new ArrayList();
        this.lastState = new HashMap();
        this.loop = new Runnable() { // from class: ru.stalker.anomaly.LiveHud.1
            @Override // java.lang.Runnable
            public void run() {
                if (LiveHud.this.running) {
                    LiveHud.this.tick();
                    LiveHud.this.h.postDelayed(this, 80L);
                }
            }
        };
        this.io = Executors.newSingleThreadExecutor();
        this.engine = engine;
        setWillNotDraw(false);
        this.d = context.getResources().getDisplayMetrics().density * SocialApi.plaqueScale(context);
        this.plate = LiveArt.bmp(context, "nameplate");
        this.coin = LiveArt.bmp(context, "coin");
        textPaint.setTypeface(SocialArt.COND);
    }

    void onEvent(Runnable runnable) {
        this.onEvent = runnable;
    }

    void start() {
        if (this.running) {
            return;
        }
        this.running = true;
        this.h.post(this.loop);
    }

    void stop() {
        this.running = false;
        this.h.removeCallbacks(this.loop);
    }

    boolean chatOpen() {
        return this.chat != null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void tick() {
        String str;
        String str2;
        try {
            str = this.engine.status();
        } catch (Throwable unused) {
            str = "";
        }
        this.rows.clear();
        boolean z = false;
        for (String str3 : (str != null ? str : "").split("\n")) {
            String[] split = str3.split("\\|");
            if (split.length >= 7) {
                try {
                    int[] iArr = {Integer.parseInt(split[0]), Integer.parseInt(split[1]), Integer.parseInt(split[2]), Integer.parseInt(split[3]), Integer.parseInt(split[4]), Integer.parseInt(split[5]), split[6].isEmpty() ? 'n' : split[6].charAt(0)};
                    this.rows.add(iArr);
                    Integer put = this.lastState.put(Integer.valueOf(iArr[0]), Integer.valueOf(iArr[1]));
                    if (put == null || put.intValue() != iArr[1]) {
                        changed(iArr, put == null ? 0 : put.intValue());
                    }
                } catch (NumberFormatException unused2) {
                }
            }
        }
        for (int i = 0; i < 8; i++) {
            try {
                str2 = this.engine.talkPoll();
            } catch (Throwable unused3) {
                str2 = null;
            }
            if (str2 == null || str2.isEmpty()) {
                break;
            }
            talkEvent(str2);
        }
        if (this.banner != null && System.currentTimeMillis() < this.bannerUntil) {
            z = true;
        }
        if (z || this.bannerDrawn) {
            invalidate();
        }
        this.bannerDrawn = z;
    }

    private void changed(int[] iArr, int i) {
        String optString;
        LiveHud liveHud;
        String str;
        int i2;
        JSONObject meet = LiveSync.meet(iArr[0]);
        String optString2 = meet == null ? "Сталкер" : meet.optString("nick");
        String str2 = "";
        String optString3 = meet == null ? "" : meet.optString("tag", "");
        if (!optString3.isEmpty() && !"null".equals(optString3)) {
            optString2 = optString2 + " [" + optString3 + "]";
        }
        String str3 = optString2;
        if (meet == null) {
            optString = "";
        } else {
            optString = meet.optString("kind");
        }
        boolean equals = "hunt".equals(optString);
        int i3 = iArr[1];
        if (i3 == 1 && i == 0) {
            if ("hire".equals(optString)) {
                say(str3, "Напарник рядом — клон живого игрока идёт с тобой", -19641, meet, false);
                return;
            }
            if (equals) {
                say(str3, "Охотник за твоей головой. Убьёт — заберёт награду", -42424, meet, true);
                return;
            }
            if (iArr[6] == 104) {
                JSONArray optJSONArray = meet == null ? null : meet.optJSONArray("feud");
                int optInt = optJSONArray != null ? optJSONArray.optInt(0) : 0;
                if (optInt > 0) {
                    int i4 = optInt % 10;
                    if (i4 >= 2 && i4 <= 4 && ((i2 = optInt % 100) < 12 || i2 > 14)) {
                        str2 = "а";
                    }
                    str = "Кровник в твоей Зоне — убивал тебя " + optInt + " раз" + str2;
                } else {
                    str = "В твоей Зоне — живой игрок. Он опасен";
                }
                say(str3, str, -42424, meet, true);
                return;
            }
            say(str3, "Живой сталкер рядом — двойник настоящего игрока", -19641, meet, false);
            return;
        }
        if (i3 == 2) {
            say(str3 + " убит", equals ? "Охотник отбит. Пока награда за тебя открыта — придут ещё" : "Его хозяин узнает, кто это сделал", -868018, meet, false);
            Runnable runnable = this.onEvent;
            if (runnable != null) {
                runnable.run();
                return;
            }
            return;
        }
        if (i3 == 3) {
            if (equals) {
                say(str3 + " забрал твою голову", "Награда ушла его хозяину. Отомсти — «Сообщество» → «Живые сталкеры»", -42424, meet, true);
                liveHud = this;
            } else {
                liveHud = this;
                liveHud.say("Тебя убил " + str3, "Отомсти — «Сообщество» → «Живые сталкеры»", -42424, meet, true);
            }
            Runnable runnable2 = liveHud.onEvent;
            if (runnable2 != null) {
                runnable2.run();
            }
        }
    }

    private void say(String str, String str2, int i, JSONObject jSONObject, boolean z) {
        if (z || !SocialApi.quiet(getContext())) {
            Supplier<LegendBanner> supplier = this.big;
            Bitmap bitmap = null;
            LegendBanner legendBanner = supplier == null ? null : supplier.get();
            if (legendBanner != null) {
                try {
                    Context context = getContext();
                    int i2 = 1;
                    if (jSONObject != null) {
                        i2 = jSONObject.optInt("portrait", 1);
                    }
                    bitmap = SocialArt.avatar(context, i2);
                } catch (Throwable unused) {
                }
                legendBanner.live(str.toUpperCase(), str2, bitmap, z);
                return;
            }
            show(str.toUpperCase(), str2, i);
        }
    }

    private void show(String str, String str2, int i) {
        this.banner = str;
        this.banner2 = str2;
        this.bannerColor = i;
        this.bannerUntil = System.currentTimeMillis() + 5500;
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        if (this.engine.inWorld()) {
            float width = getWidth();
            getHeight();
            if (this.banner != null) {
                if (System.currentTimeMillis() < this.bannerUntil) {
                    float min = Math.min(1.0f, (r3 - System.currentTimeMillis()) / 600.0f);
                    this.tp.setTextAlign(Paint.Align.CENTER);
                    this.tp.setTextSize(this.d * 22.0f);
                    float f = width / 2.0f;
                    float max = (Math.max(this.tp.measureText(this.banner), 0.0f) + (this.d * 60.0f)) / 2.0f;
                    float f2 = this.d;
                    RectF rectF = new RectF(f - max, 14.0f * f2, max + f, f2 * 74.0f);
                    Paint paint = new Paint(1);
                    paint.setColor(-535819770);
                    paint.setAlpha((int) (224.0f * min));
                    float f3 = this.d;
                    canvas.drawRoundRect(rectF, f3 * 8.0f, f3 * 8.0f, paint);
                    paint.setStyle(Paint.Style.STROKE);
                    paint.setStrokeWidth(this.d * 1.5f);
                    paint.setColor(this.bannerColor);
                    paint.setAlpha((int) (200.0f * min));
                    float f4 = this.d;
                    canvas.drawRoundRect(rectF, f4 * 8.0f, f4 * 8.0f, paint);
                    this.tp.setColor(this.bannerColor);
                    int i = (int) (min * 255.0f);
                    this.tp.setAlpha(i);
                    TextPaint textPaint = this.tp;
                    float f5 = this.d;
                    textPaint.setShadowLayer(3.0f * f5, 0.0f, f5, -16777216);
                    canvas.drawText(this.banner, f, rectF.top + (this.d * 30.0f), this.tp);
                    if (this.banner2 != null) {
                        this.tp.setTextSize(this.d * 12.5f);
                        this.tp.setColor(-923953);
                        this.tp.setAlpha(i);
                        canvas.drawText(this.banner2, f, rectF.top + (this.d * 50.0f), this.tp);
                    }
                }
            }
        }
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code restructure failed: missing block: B:34:0x0033, code lost:
    
        if (r5.equals("input") == false) goto L13;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private void talkEvent(java.lang.String r10) {
        /*
            r9 = this;
            java.lang.String r0 = "\t"
            r1 = 3
            java.lang.String[] r10 = r10.split(r0, r1)
            int r0 = r10.length
            r2 = 2
            if (r0 >= r2) goto Ld
            goto L8c
        Ld:
            r0 = 0
            r3 = r10[r0]     // Catch: java.lang.NumberFormatException -> L8c
            int r3 = java.lang.Integer.parseInt(r3)     // Catch: java.lang.NumberFormatException -> L8c
            r4 = 1
            r5 = r10[r4]
            int r6 = r10.length
            java.lang.String r7 = ""
            if (r6 <= r2) goto L1f
            r10 = r10[r2]
            goto L20
        L1f:
            r10 = r7
        L20:
            r5.hashCode()
            int r6 = r5.hashCode()
            r8 = -1
            switch(r6) {
                case 113643: goto L4c;
                case 3417674: goto L41;
                case 94756344: goto L36;
                case 100358090: goto L2d;
                default: goto L2b;
            }
        L2b:
            r1 = r8
            goto L56
        L2d:
            java.lang.String r2 = "input"
            boolean r2 = r5.equals(r2)
            if (r2 != 0) goto L56
            goto L2b
        L36:
            java.lang.String r1 = "close"
            boolean r1 = r5.equals(r1)
            if (r1 != 0) goto L3f
            goto L2b
        L3f:
            r1 = r2
            goto L56
        L41:
            java.lang.String r1 = "open"
            boolean r1 = r5.equals(r1)
            if (r1 != 0) goto L4a
            goto L2b
        L4a:
            r1 = r4
            goto L56
        L4c:
            java.lang.String r1 = "say"
            boolean r1 = r5.equals(r1)
            if (r1 != 0) goto L55
            goto L2b
        L55:
            r1 = r0
        L56:
            r2 = 0
            switch(r1) {
                case 0: goto L82;
                case 1: goto L72;
                case 2: goto L63;
                case 3: goto L5b;
                default: goto L5a;
            }
        L5a:
            goto L8c
        L5b:
            int r10 = r9.talkMeet
            if (r3 != r10) goto L8c
            r9.openInput(r3)
            return
        L63:
            int r10 = r9.talkMeet
            if (r3 != r10) goto L8c
            r9.talkMeet = r0
            int r10 = r9.talkGen
            int r10 = r10 + r4
            r9.talkGen = r10
            r9.closeChat()
            return
        L72:
            r9.closeChat()
            r9.talkMeet = r3
            r9.said = r0
            int r10 = r9.talkGen
            int r10 = r10 + r4
            r9.talkGen = r10
            r9.ask(r3, r10, r2, r7)
            return
        L82:
            int r0 = r9.talkMeet
            if (r3 == r0) goto L87
            goto L8c
        L87:
            int r0 = r9.talkGen
            r9.ask(r3, r0, r2, r10)
        L8c:
            return
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.anomaly.LiveHud.talkEvent(java.lang.String):void");
    }

    private void ask(final int i, final int i2, String str, final String str2) {
        if (str != null) {
            push(i, str, "", new String[0]);
        }
        JSONObject meet = LiveSync.meet(i);
        final String optString = meet == null ? null : meet.optString("style");
        final String optString2 = meet != null ? meet.optString("phrase", "") : "";
        final int i3 = this.said;
        this.said = i3 + 1;
        this.io.execute(new Runnable() { // from class: ru.stalker.anomaly.LiveHud$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                LiveHud.this.m471lambda$ask$1$rustalkeranomalyLiveHud(i, str2, optString2, optString, i3, i2);
            }
        });
    }

    /* JADX WARN: Removed duplicated region for block: B:34:0x00b3  */
    /* JADX WARN: Removed duplicated region for block: B:41:0x00c9  */
    /* renamed from: lambda$ask$1$ru-stalker-anomaly-LiveHud, reason: not valid java name */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    /* synthetic */ void m471lambda$ask$1$rustalkeranomalyLiveHud(final int r13, java.lang.String r14, java.lang.String r15, java.lang.String r16, int r17, final int r18) {
        /*
            Method dump skipped, instructions count: 231
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.anomaly.LiveHud.m471lambda$ask$1$rustalkeranomalyLiveHud(int, java.lang.String, java.lang.String, java.lang.String, int, int):void");
    }

    /* renamed from: lambda$ask$0$ru-stalker-anomaly-LiveHud, reason: not valid java name */
    /* synthetic */ void m470lambda$ask$0$rustalkeranomalyLiveHud(int i, int i2, String str, String[] strArr) {
        if (i == this.talkGen && i2 == this.talkMeet) {
            push(i2, "", str, strArr);
        }
    }

    private void push(int i, String str, String str2, String[] strArr) {
        StringBuilder sb = new StringBuilder();
        for (String str3 : strArr) {
            if (str3 != null && !str3.trim().isEmpty()) {
                if (sb.length() > 0) {
                    sb.append('\n');
                }
                sb.append(str3.replace('\n', ' ').trim());
            }
        }
        try {
            this.engine.talkPush(i, utf8(str), utf8(str2), utf8(sb.toString()));
        } catch (Throwable unused) {
        }
    }

    private static byte[] utf8(String str) {
        if (str == null) {
            str = "";
        }
        return str.getBytes(StandardCharsets.UTF_8);
    }

    private void openInput(final int i) {
        closeChat();
        final int i2 = this.talkGen;
        LinearLayout linearLayout = new LinearLayout(getContext());
        this.chat = linearLayout;
        linearLayout.setOrientation(0);
        this.chat.setGravity(16);
        this.chat.setBackground(new LiveArt.PanelBg(getContext()));
        this.chat.setPadding(px(12.0f), px(8.0f), px(12.0f), px(8.0f));
        this.chat.setClickable(true);
        final EditText editText = new EditText(getContext());
        editText.setHint("Скажи своё…");
        editText.setHintTextColor(-1997412657);
        editText.setTextColor(-923953);
        editText.setTextSize(1, 15.0f);
        editText.setSingleLine(true);
        editText.setInputType(16385);
        editText.setImeOptions(301989892);
        editText.setFilters(new InputFilter[]{new InputFilter.LengthFilter(200)});
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(-15856889);
        gradientDrawable.setStroke(px(1.0f), -1996514745);
        gradientDrawable.setCornerRadius(px(6.0f));
        editText.setBackground(gradientDrawable);
        editText.setPadding(px(10.0f), 0, px(10.0f), 0);
        final Runnable runnable = new Runnable() { // from class: ru.stalker.anomaly.LiveHud$$ExternalSyntheticLambda2
            @Override // java.lang.Runnable
            public final void run() {
                LiveHud.this.m472lambda$openInput$2$rustalkeranomalyLiveHud(editText, i2, i);
            }
        };
        editText.setOnEditorActionListener(new TextView.OnEditorActionListener() { // from class: ru.stalker.anomaly.LiveHud$$ExternalSyntheticLambda3
            @Override // android.widget.TextView.OnEditorActionListener
            public final boolean onEditorAction(TextView textView, int i3, KeyEvent keyEvent) {
                return LiveHud.lambda$openInput$3(runnable, textView, i3, keyEvent);
            }
        });
        this.chat.addView(editText, new LinearLayout.LayoutParams(0, px(44.0f), 1.0f));
        LiveArt.Plate size = new LiveArt.Plate(getContext(), "amber", "СКАЗАТЬ").size(13.0f);
        size.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LiveHud$$ExternalSyntheticLambda4
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                runnable.run();
            }
        });
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(px(110.0f), px(44.0f));
        layoutParams.leftMargin = px(8.0f);
        this.chat.addView(size, layoutParams);
        LiveArt.Plate size2 = new LiveArt.Plate(getContext(), "steel", "✕").size(13.0f);
        size2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LiveHud$$ExternalSyntheticLambda5
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                LiveHud.this.m473lambda$openInput$5$rustalkeranomalyLiveHud(view);
            }
        });
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(px(48.0f), px(44.0f));
        layoutParams2.leftMargin = px(6.0f);
        this.chat.addView(size2, layoutParams2);
        FrameLayout.LayoutParams layoutParams3 = new FrameLayout.LayoutParams(Math.min(px(640.0f), (int) (getResources().getDisplayMetrics().widthPixels * 0.7f)), -2, 49);
        layoutParams3.topMargin = px(10.0f);
        addView(this.chat, layoutParams3);
        bringToFront();
        editText.requestFocus();
        editText.postDelayed(new Runnable() { // from class: ru.stalker.anomaly.LiveHud$$ExternalSyntheticLambda6
            @Override // java.lang.Runnable
            public final void run() {
                LiveHud.this.m474lambda$openInput$6$rustalkeranomalyLiveHud(editText);
            }
        }, 120L);
    }

    /* renamed from: lambda$openInput$2$ru-stalker-anomaly-LiveHud, reason: not valid java name */
    /* synthetic */ void m472lambda$openInput$2$rustalkeranomalyLiveHud(EditText editText, int i, int i2) {
        String trim = editText.getText().toString().replaceAll("\\s+", " ").trim();
        closeChat();
        if (!trim.isEmpty() && i == this.talkGen && i2 == this.talkMeet) {
            ask(i2, i, trim, trim);
        }
    }

    static /* synthetic */ boolean lambda$openInput$3(Runnable runnable, TextView textView, int i, KeyEvent keyEvent) {
        runnable.run();
        return true;
    }

    /* renamed from: lambda$openInput$5$ru-stalker-anomaly-LiveHud, reason: not valid java name */
    /* synthetic */ void m473lambda$openInput$5$rustalkeranomalyLiveHud(View view) {
        closeChat();
    }

    /* renamed from: lambda$openInput$6$ru-stalker-anomaly-LiveHud, reason: not valid java name */
    /* synthetic */ void m474lambda$openInput$6$rustalkeranomalyLiveHud(EditText editText) {
        InputMethodManager inputMethodManager = (InputMethodManager) getContext().getSystemService("input_method");
        if (inputMethodManager != null) {
            inputMethodManager.showSoftInput(editText, 1);
        }
    }

    void closeChat() {
        if (this.chat == null) {
            return;
        }
        InputMethodManager inputMethodManager = (InputMethodManager) getContext().getSystemService("input_method");
        if (inputMethodManager != null) {
            inputMethodManager.hideSoftInputFromWindow(getWindowToken(), 0);
        }
        removeView(this.chat);
        this.chat = null;
    }

    private TextView tv(String str, float f, int i, boolean z) {
        TextView textView = new TextView(getContext());
        textView.setText(str);
        textView.setTextSize(1, f);
        textView.setTextColor(i);
        textView.setTypeface(z ? SocialArt.COND : SocialArt.COND_REG);
        return textView;
    }

    private int px(float f) {
        return Math.round(f * this.d);
    }
}
