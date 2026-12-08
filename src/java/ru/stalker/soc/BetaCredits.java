package ru.stalker.soc;

import android.content.Context;
import android.graphics.Typeface;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.TextView;

/* loaded from: classes2.dex */
final class BetaCredits extends FrameLayout {
    private static final int ACCENT = -8789968;
    private static final int ASH = -5726328;
    private static final Typeface COND = Typeface.create("sans-serif-condensed", 1);
    private static final int CREAM = -1252408;
    private static final long HOLD_MS = 7000;
    static final String SITE = "stalker-mobile.ru";
    private boolean gone;

    BetaCredits(Context context, String str, boolean z) {
        super(context);
        String str2;
        long j;
        int i;
        setBackgroundColor(-1291516668);
        setClickable(true);
        setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.soc.BetaCredits$$ExternalSyntheticLambda0
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                BetaCredits.this.m7742lambda$new$0$rustalkersocBetaCredits(view);
            }
        });
        LinearLayout linearLayout = new LinearLayout(context);
        linearLayout.setOrientation(1);
        linearLayout.setGravity(1);
        addView(linearLayout, new FrameLayout.LayoutParams(-2, -2, 17));
        if (z) {
            str2 = "Мы видим все вылеты и сбои и быстро их исправляем";
        } else {
            str2 = "Включите отчёты в настройках лаунчера — тогда мы увидим ваш сбой и исправим его";
        }
        String text = RemoteConfig.text(context, "credits.crash", str2);
        Float valueOf = Float.valueOf(15.0f);
        Integer valueOf2 = Integer.valueOf(ACCENT);
        Float valueOf3 = Float.valueOf(0.42f);
        Typeface typeface = COND;
        int i2 = 6;
        Object[][] objArr = {new Object[]{"credits.brand", "STALKER MOBILE", valueOf, valueOf2, valueOf3, typeface, 0}, new Object[]{"credits.title", "БЕТА-ТЕСТ", Float.valueOf(34.0f), Integer.valueOf(CREAM), Float.valueOf(0.14f), typeface, 6}, new Object[]{"credits.version", "Версия {version} — ранняя сборка: возможны ошибки и вылеты", Float.valueOf(15.0f), Integer.valueOf(ASH), Float.valueOf(0.0f), null, 18}, new Object[]{null, text, Float.valueOf(15.0f), Integer.valueOf(CREAM), Float.valueOf(0.0f), null, 14}, new Object[]{"credits.news", "Обновления выходят постоянно — все новости и версии в Телеграм-канале @stalker_mobile_official", Float.valueOf(15.0f), Integer.valueOf(ASH), Float.valueOf(0.0f), null, 14}, new Object[]{"credits.site", SITE, Float.valueOf(24.0f), Integer.valueOf(ACCENT), Float.valueOf(0.06f), typeface, 4}};
        boolean z2 = true;
        int i3 = 0;
        while (i3 < i2) {
            Object[] objArr2 = objArr[i3];
            Object obj = objArr2[0];
            String text2 = obj == null ? (String) objArr2[1] : RemoteConfig.text(context, (String) obj, (String) objArr2[1]);
            if (RemoteConfig.hidden(text2)) {
                i = i2;
            } else {
                String replace = text2.replace("{version}", str);
                LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
                layoutParams.topMargin = z2 ? 0 : dp(((Integer) objArr2[i2]).intValue());
                i = i2;
                linearLayout.addView(line(context, replace, ((Float) objArr2[2]).floatValue(), ((Integer) objArr2[3]).intValue(), ((Float) objArr2[4]).floatValue(), (Typeface) objArr2[5]), layoutParams);
                z2 = false;
            }
            i3++;
            i2 = i;
        }
        try {
            j = Math.max(1, Math.min(20, Integer.parseInt(RemoteConfig.text(context, "credits.seconds", "7").trim()))) * 1000;
        } catch (NumberFormatException unused) {
            j = HOLD_MS;
        }
        postDelayed(new Runnable() { // from class: ru.stalker.soc.BetaCredits$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                BetaCredits.this.dismiss();
            }
        }, j);
    }

    /* renamed from: lambda$new$0$ru-stalker-soc-BetaCredits, reason: not valid java name */
    /* synthetic */ void m7742lambda$new$0$rustalkersocBetaCredits(View view) {
        dismiss();
    }

    private TextView line(Context context, String str, float f, int i, float f2, Typeface typeface) {
        TextView textView = new TextView(context);
        textView.setText(str);
        textView.setTextSize(f);
        textView.setTextColor(i);
        textView.setGravity(17);
        textView.setLetterSpacing(f2);
        if (typeface != null) {
            textView.setTypeface(typeface);
        }
        textView.setShadowLayer(dp(4.0f), 0.0f, dp(1.0f), -872415232);
        return textView;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void dismiss() {
        if (this.gone) {
            return;
        }
        this.gone = true;
        ViewGroup viewGroup = (ViewGroup) getParent();
        if (viewGroup != null) {
            viewGroup.removeView(this);
        }
    }

    private int dp(float f) {
        return Math.round(f * getResources().getDisplayMetrics().density);
    }
}
