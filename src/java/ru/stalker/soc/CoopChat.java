package ru.stalker.soc;

import android.content.Context;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.os.Handler;
import android.os.Looper;
import android.text.InputFilter;
import android.text.SpannableStringBuilder;
import android.text.style.ForegroundColorSpan;
import android.view.KeyEvent;
import android.view.View;
import android.view.inputmethod.InputMethodManager;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.HorizontalScrollView;
import android.widget.LinearLayout;
import android.widget.TextView;
import java.nio.charset.StandardCharsets;

/* loaded from: classes2.dex */
final class CoopChat extends FrameLayout {
    private static final int AMBER = -1527238;
    private static final int CREAM = -857384;
    private static final int GREY = -5199720;
    private static final long SHOW_MS = 9000;
    private final float d;
    private final LinearLayout feed;
    private final Gate gate;
    private final Handler h;
    private final SquadHud hud;
    private final EditText input;
    private boolean inputOpen;
    private int known;
    private final LinearLayout panel;
    private final Runnable poll;
    private boolean running;
    private int unread;
    private static final Typeface COND = SocHome.COND;
    private static final Typeface COND_REG = SocHome.COND_REG;
    private static final String[] QUICK = {"Иду", "Жди меня", "Сюда!", "Помогите!", "Вижу врага", "Отходим", "Готов", "Спасибо"};

    interface Gate {
        boolean open();
    }

    CoopChat(Context context, SquadHud squadHud, Gate gate) {
        super(context);
        this.h = new Handler(Looper.getMainLooper());
        this.poll = new Runnable() { // from class: ru.stalker.soc.CoopChat.1
            @Override // java.lang.Runnable
            public void run() {
                CoopChat.this.pull();
                CoopChat.this.setVisibility(CoopChat.this.gate.open() || CoopChat.this.inputOpen ? 0 : 8);
                CoopChat.this.h.postDelayed(this, 400L);
            }
        };
        this.hud = squadHud;
        this.gate = gate;
        this.d = context.getResources().getDisplayMetrics().density;
        LinearLayout linearLayout = new LinearLayout(context);
        this.feed = linearLayout;
        linearLayout.setOrientation(1);
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(dp(300.0f), -2, 8388659);
        layoutParams.leftMargin = dp(76.0f);
        layoutParams.topMargin = dp(122.0f);
        addView(linearLayout, layoutParams);
        LinearLayout linearLayout2 = new LinearLayout(context);
        this.panel = linearLayout2;
        linearLayout2.setOrientation(1);
        linearLayout2.setPadding(dp(8.0f), dp(6.0f), dp(8.0f), dp(8.0f));
        linearLayout2.setBackground(round(-435155445, -1712803270, dp(10.0f)));
        linearLayout2.setClickable(true);
        linearLayout2.setVisibility(8);
        HorizontalScrollView horizontalScrollView = new HorizontalScrollView(context);
        horizontalScrollView.setHorizontalScrollBarEnabled(false);
        LinearLayout linearLayout3 = new LinearLayout(context);
        linearLayout3.setOrientation(0);
        for (final String str : QUICK) {
            TextView text = text(context, 13.0f, CREAM, COND);
            text.setText(str);
            text.setPadding(dp(10.0f), dp(5.0f), dp(10.0f), dp(5.0f));
            text.setBackground(round(-14015462, 1726526010, dp(12.0f)));
            text.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.soc.CoopChat$$ExternalSyntheticLambda1
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    CoopChat.this.m7784lambda$new$0$rustalkersocCoopChat(str, view);
                }
            });
            LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-2, -2);
            layoutParams2.rightMargin = dp(6.0f);
            linearLayout3.addView(text, layoutParams2);
        }
        horizontalScrollView.addView(linearLayout3);
        this.panel.addView(horizontalScrollView);
        LinearLayout linearLayout4 = new LinearLayout(context);
        linearLayout4.setOrientation(0);
        linearLayout4.setGravity(16);
        EditText editText = new EditText(context);
        this.input = editText;
        editText.setSingleLine(true);
        editText.setTextSize(2, 14.0f);
        editText.setTextColor(CREAM);
        editText.setHintTextColor(GREY);
        editText.setHint("Сообщение отряду");
        editText.setTypeface(COND_REG);
        editText.setFilters(new InputFilter[]{new InputFilter.LengthFilter(160)});
        editText.setImeOptions(301989892);
        editText.setBackground(round(-15067374, 1434480736, dp(8.0f)));
        editText.setPadding(dp(10.0f), dp(6.0f), dp(10.0f), dp(6.0f));
        editText.setOnEditorActionListener(new TextView.OnEditorActionListener() { // from class: ru.stalker.soc.CoopChat$$ExternalSyntheticLambda2
            @Override // android.widget.TextView.OnEditorActionListener
            public final boolean onEditorAction(TextView textView, int i, KeyEvent keyEvent) {
                return CoopChat.this.m7785lambda$new$1$rustalkersocCoopChat(textView, i, keyEvent);
            }
        });
        linearLayout4.addView(editText, new LinearLayout.LayoutParams(0, -2, 1.0f));
        Typeface typeface = COND;
        TextView text2 = text(context, 13.0f, -15068150, typeface);
        text2.setText("ОТПРАВИТЬ");
        text2.setPadding(dp(12.0f), dp(8.0f), dp(12.0f), dp(8.0f));
        text2.setBackground(round(AMBER, 0, dp(8.0f)));
        text2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.soc.CoopChat$$ExternalSyntheticLambda3
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                CoopChat.this.m7786lambda$new$2$rustalkersocCoopChat(view);
            }
        });
        LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-2, -2);
        layoutParams3.leftMargin = dp(6.0f);
        linearLayout4.addView(text2, layoutParams3);
        TextView text3 = text(context, 16.0f, GREY, typeface);
        text3.setText("✕");
        text3.setPadding(dp(10.0f), dp(4.0f), dp(6.0f), dp(4.0f));
        text3.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.soc.CoopChat$$ExternalSyntheticLambda4
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                CoopChat.this.m7787lambda$new$3$rustalkersocCoopChat(view);
            }
        });
        linearLayout4.addView(text3);
        LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams4.topMargin = dp(6.0f);
        this.panel.addView(linearLayout4, layoutParams4);
        FrameLayout.LayoutParams layoutParams5 = new FrameLayout.LayoutParams(dp(460.0f), -2, 49);
        layoutParams5.topMargin = dp(46.0f);
        addView(this.panel, layoutParams5);
        if (squadHud != null) {
            squadHud.setOnChat(new Runnable() { // from class: ru.stalker.soc.CoopChat$$ExternalSyntheticLambda5
                @Override // java.lang.Runnable
                public final void run() {
                    CoopChat.this.toggleInput();
                }
            });
        }
    }

    /* renamed from: lambda$new$0$ru-stalker-soc-CoopChat, reason: not valid java name */
    /* synthetic */ void m7784lambda$new$0$rustalkersocCoopChat(String str, View view) {
        send(str);
    }

    /* renamed from: lambda$new$1$ru-stalker-soc-CoopChat, reason: not valid java name */
    /* synthetic */ boolean m7785lambda$new$1$rustalkersocCoopChat(TextView textView, int i, KeyEvent keyEvent) {
        if (i != 4 && (keyEvent == null || keyEvent.getKeyCode() != 66)) {
            return false;
        }
        send(this.input.getText().toString());
        return true;
    }

    /* renamed from: lambda$new$2$ru-stalker-soc-CoopChat, reason: not valid java name */
    /* synthetic */ void m7786lambda$new$2$rustalkersocCoopChat(View view) {
        send(this.input.getText().toString());
    }

    /* renamed from: lambda$new$3$ru-stalker-soc-CoopChat, reason: not valid java name */
    /* synthetic */ void m7787lambda$new$3$rustalkersocCoopChat(View view) {
        closeInput();
    }

    void start() {
        this.running = true;
        this.h.removeCallbacks(this.poll);
        this.h.post(this.poll);
    }

    void stop() {
        this.running = false;
        this.h.removeCallbacksAndMessages(null);
        for (int i = 0; i < this.feed.getChildCount(); i++) {
            this.feed.getChildAt(i).animate().cancel();
        }
    }

    void system(final String str) {
        this.h.post(new Runnable() { // from class: ru.stalker.soc.CoopChat$$ExternalSyntheticLambda6
            @Override // java.lang.Runnable
            public final void run() {
                CoopChat.this.m7789lambda$system$4$rustalkersocCoopChat(str);
            }
        });
    }

    /* renamed from: lambda$system$4$ru-stalker-soc-CoopChat, reason: not valid java name */
    /* synthetic */ void m7789lambda$system$4$rustalkersocCoopChat(String str) {
        if (this.running) {
            add("", str);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void toggleInput() {
        if (this.inputOpen) {
            closeInput();
        } else {
            openInput();
        }
    }

    private void openInput() {
        this.inputOpen = true;
        this.unread = 0;
        SquadHud squadHud = this.hud;
        if (squadHud != null) {
            squadHud.setChatUnread(0);
        }
        this.panel.setVisibility(0);
        for (int i = 0; i < this.feed.getChildCount(); i++) {
            View childAt = this.feed.getChildAt(i);
            childAt.animate().cancel();
            childAt.setAlpha(1.0f);
        }
        this.input.requestFocus();
        InputMethodManager inputMethodManager = (InputMethodManager) getContext().getSystemService("input_method");
        if (inputMethodManager != null) {
            inputMethodManager.showSoftInput(this.input, 1);
        }
    }

    private void closeInput() {
        this.inputOpen = false;
        this.panel.setVisibility(8);
        InputMethodManager inputMethodManager = (InputMethodManager) getContext().getSystemService("input_method");
        if (inputMethodManager != null) {
            inputMethodManager.hideSoftInputFromWindow(this.input.getWindowToken(), 0);
        }
        this.input.clearFocus();
        for (int i = 0; i < this.feed.getChildCount(); i++) {
            schedule(this.feed.getChildAt(i), 4500L);
        }
    }

    private void send(String str) {
        String trim = str == null ? "" : str.trim();
        if (trim.isEmpty()) {
            return;
        }
        try {
            GameActivity.nativeCoopChatSend(trim);
        } catch (Throwable unused) {
        }
        this.input.setText("");
        closeInput();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void pull() {
        try {
            byte[] nativeCoopChat = GameActivity.nativeCoopChat(this.known);
            if (nativeCoopChat == null || nativeCoopChat.length == 0) {
                return;
            }
            for (String str : new String(nativeCoopChat, StandardCharsets.UTF_8).split("\u001e")) {
                String[] split = str.split("\u001f", -1);
                if (split.length >= 3) {
                    try {
                        int parseInt = Integer.parseInt(split[0]);
                        if (parseInt > this.known) {
                            this.known = parseInt;
                            add(split[1], split[2]);
                            boolean z = split.length > 3 && "1".equals(split[3]);
                            if (!this.inputOpen && !z && !split[1].isEmpty()) {
                                this.unread++;
                            }
                        }
                    } catch (NumberFormatException unused) {
                    }
                }
            }
            SquadHud squadHud = this.hud;
            if (squadHud != null) {
                squadHud.setChatUnread(this.unread);
            }
        } catch (Throwable unused2) {
        }
    }

    private void add(String str, String str2) {
        TextView text = text(getContext(), 13.0f, CREAM, COND_REG);
        SpannableStringBuilder spannableStringBuilder = new SpannableStringBuilder();
        if (!str.isEmpty()) {
            spannableStringBuilder.append((CharSequence) TalkOverlay.clean(str)).append((CharSequence) ": ");
            spannableStringBuilder.setSpan(new ForegroundColorSpan(AMBER), 0, spannableStringBuilder.length(), 33);
        } else {
            text.setTextColor(GREY);
        }
        spannableStringBuilder.append((CharSequence) TalkOverlay.clean(str2));
        text.setText(spannableStringBuilder);
        text.setShadowLayer(dp(2.0f), 0.0f, dp(1.0f), -16777216);
        text.setPadding(dp(8.0f), dp(4.0f), dp(8.0f), dp(4.0f));
        text.setBackground(round(-1728053248, 0, dp(6.0f)));
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        layoutParams.topMargin = dp(3.0f);
        this.feed.addView(text, layoutParams);
        while (this.feed.getChildCount() > 6) {
            this.feed.removeViewAt(0);
        }
        if (this.inputOpen) {
            return;
        }
        schedule(text, SHOW_MS);
    }

    private void schedule(final View view, long j) {
        view.animate().cancel();
        view.animate().alpha(0.0f).setStartDelay(j).setDuration(600L).withEndAction(new Runnable() { // from class: ru.stalker.soc.CoopChat$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                CoopChat.this.m7788lambda$schedule$5$rustalkersocCoopChat(view);
            }
        }).start();
    }

    /* renamed from: lambda$schedule$5$ru-stalker-soc-CoopChat, reason: not valid java name */
    /* synthetic */ void m7788lambda$schedule$5$rustalkersocCoopChat(View view) {
        if (this.inputOpen) {
            return;
        }
        this.feed.removeView(view);
    }

    private TextView text(Context context, float f, int i, Typeface typeface) {
        TextView textView = new TextView(context);
        textView.setTextSize(2, f);
        textView.setTextColor(i);
        textView.setTypeface(typeface);
        textView.setIncludeFontPadding(false);
        return textView;
    }

    private GradientDrawable round(int i, int i2, int i3) {
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(i);
        gradientDrawable.setCornerRadius(i3);
        if (i2 != 0) {
            gradientDrawable.setStroke(Math.max(1, dp(1.0f)), i2);
        }
        return gradientDrawable;
    }

    private int dp(float f) {
        return Math.round(f * this.d);
    }
}
