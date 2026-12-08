package ru.stalker.cop;

import android.content.Context;
import android.graphics.drawable.GradientDrawable;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import java.io.BufferedReader;
import java.io.File;
import java.io.InputStreamReader;
import java.nio.charset.StandardCharsets;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import ru.stalker.cop.ModelView;
import ru.stalker.cop.MpLobby;
import ru.stalker.cop.SkinView3D;

/* loaded from: classes.dex */
final class SkinView3D extends FrameLayout {
    private static final Map<String, Integer> ACCENT = new HashMap();
    private static Map<String, String> visuals;
    private final Actions act;
    private final MpLobby.Plate action;
    private final TextView balanceLabel;
    private final ImageView cardImage;
    private final TextView counter;
    private final Context ctx;
    private final TextView descLabel;
    private final TextView hint;
    private int index;
    private final List<Item> items;
    private final FrameLayout loading;
    private final TextView loadingText;
    private final ModelView model;
    private final TextView nameLabel;
    private final MpLobby.Plate pistol;
    private final TextView rankLabel;
    private final MpLobby.Plate rifle;

    interface Actions {
        int balance();

        void buy(Item item, Runnable runnable, Runnable runnable2);

        void close();

        boolean owned(Item item);

        void topup();

        void wear(Item item);

        boolean worn(Item item);
    }

    static final class Item {
        final String desc;
        final String id;
        final String name;
        final int price;
        final String rank;

        Item(String str, String str2, String str3, int i, String str4) {
            this.id = str;
            this.name = str2;
            this.desc = str3;
            this.price = i;
            this.rank = str4;
        }
    }

    static {
        String[] strArr = {"dolg", "c0392b", "freedom", "3fae49", "monolith", "aab6c8", "merc", "3d7fd1", "nebo", "34a7d8", "zombied", "86b23a", "bandit", "a0703f", "military", "7a8a3c", "ecolog", "e07b22", "stalker", "b59a6a", "lukash", "3fae49", "voronin", "c0392b", "mono_boss", "aab6c8", "ucheniy", "4fb8ee", "prizrak", "f2b233", "borov", "a0703f", "izgoy", "8a7a5a", "beret", "7a8a3c", "novice", "6c9a6c", "marked", "f2b233", "degtyarev", "f2b233", "strelok", "f2b233"};
        for (int i = 0; i < 44; i += 2) {
            ACCENT.put(strArr[i], Integer.valueOf(Integer.parseInt(strArr[i + 1], 16) | (-16777216)));
        }
    }

    SkinView3D(Context context, File file, List<Item> list, int i, final Actions actions) {
        super(context);
        this.ctx = context;
        this.items = list;
        this.index = Math.max(0, Math.min(i, list.size() - 1));
        this.act = actions;
        setBackgroundColor(-16448250);
        setClickable(true);
        ModelView modelView = new ModelView(context, file);
        this.model = modelView;
        modelView.pan = 0.38f;
        modelView.fps = 60;
        modelView.setListener(new ModelView.Listener() { // from class: ru.stalker.cop.SkinView3D$$ExternalSyntheticLambda1
            @Override // ru.stalker.cop.ModelView.Listener
            public final void shown(String str) {
                SkinView3D.this.onShown(str);
            }
        });
        addView(modelView, match());
        FrameLayout frameLayout = new FrameLayout(context);
        this.loading = frameLayout;
        frameLayout.setBackgroundColor(-16448250);
        frameLayout.setClickable(false);
        ImageView imageView = new ImageView(context);
        this.cardImage = imageView;
        imageView.setScaleType(ImageView.ScaleType.FIT_CENTER);
        frameLayout.addView(imageView, new FrameLayout.LayoutParams(-1, -1));
        TextView label = CopHome.label(context, "ЗАГРУЖАЕМ 3D-МОДЕЛЬ…", 13.0f, -1511694, MpLobby.COND, 0.12f);
        this.loadingText = label;
        label.setGravity(17);
        label.setShadowLayer(px(4.0f), 0.0f, 0.0f, -16777216);
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-1, -2, 80);
        layoutParams.bottomMargin = px(28.0f);
        frameLayout.addView(label, layoutParams);
        addView(frameLayout, new FrameLayout.LayoutParams(0, -1));
        TextView label2 = CopHome.label(context, "ПОВЕРНИТЕ БОЙЦА ПАЛЬЦЕМ  ·  ДВА ПАЛЬЦА — ПРИБЛИЗИТЬ  ·  ДВОЙНОЕ КАСАНИЕ — КРУПНО", 10.0f, -6641746, MpLobby.COND, 0.1f);
        this.hint = label2;
        label2.setGravity(17);
        FrameLayout.LayoutParams layoutParams2 = new FrameLayout.LayoutParams(0, -2, 80);
        layoutParams2.bottomMargin = px(10.0f);
        addView(label2, layoutParams2);
        TextView label3 = CopHome.label(context, "", 11.0f, -6641746, MpLobby.COND, 0.14f);
        this.counter = label3;
        label3.setGravity(17);
        FrameLayout.LayoutParams layoutParams3 = new FrameLayout.LayoutParams(0, -2, 48);
        layoutParams3.topMargin = px(20.0f);
        addView(label3, layoutParams3);
        TextView arrow = arrow("‹");
        final TextView arrow2 = arrow("›");
        arrow.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.SkinView3D$$ExternalSyntheticLambda2
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SkinView3D.this.m2987lambda$new$0$rustalkercopSkinView3D(view);
            }
        });
        arrow2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.SkinView3D$$ExternalSyntheticLambda3
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SkinView3D.this.m2988lambda$new$1$rustalkercopSkinView3D(view);
            }
        });
        addView(arrow, new FrameLayout.LayoutParams(px(56.0f), px(110.0f), 8388627));
        addView(arrow2, new FrameLayout.LayoutParams(px(56.0f), px(110.0f), 8388627));
        if (list.size() < 2) {
            arrow.setVisibility(8);
            arrow2.setVisibility(8);
        }
        MpLobby.Plate plate = new MpLobby.Plate(context, ru.stalker.soc.R.drawable.cop__lb_small, "‹  СНАРЯЖЕНИЕ");
        plate.textSp = 12.0f;
        plate.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.SkinView3D$$ExternalSyntheticLambda4
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                SkinView3D.Actions.this.close();
            }
        });
        FrameLayout.LayoutParams layoutParams4 = new FrameLayout.LayoutParams(px(150.0f), px(38.0f), 8388659);
        layoutParams4.leftMargin = px(14.0f);
        layoutParams4.topMargin = px(12.0f);
        addView(plate, layoutParams4);
        final LinearLayout linearLayout = new LinearLayout(context);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(px(34.0f), px(22.0f), px(26.0f), px(18.0f));
        linearLayout.setBackground(new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT, new int[]{328966, -939063544, -267974904}));
        TextView fit = MpLobby.fit(CopHome.label(context, "", 11.0f, -871885, MpLobby.COND, 0.2f));
        this.rankLabel = fit;
        linearLayout.addView(fit);
        TextView label4 = CopHome.label(context, "", 28.0f, -1511694, MpLobby.COND, 0.05f);
        this.nameLabel = label4;
        label4.setSingleLine(false);
        label4.setMaxLines(2);
        label4.setLineSpacing(0.0f, 0.9f);
        linearLayout.addView(label4);
        View view = new View(context);
        view.setBackgroundColor(-1754834);
        LinearLayout.LayoutParams layoutParams5 = new LinearLayout.LayoutParams(px(60.0f), px(3.0f));
        layoutParams5.topMargin = px(6.0f);
        layoutParams5.bottomMargin = px(10.0f);
        linearLayout.addView(view, layoutParams5);
        TextView label5 = CopHome.label(context, "", 13.0f, -6641746, MpLobby.COND_REG, 0.02f);
        this.descLabel = label5;
        label5.setSingleLine(false);
        label5.setMaxLines(5);
        linearLayout.addView(label5);
        linearLayout.addView(new View(context), new LinearLayout.LayoutParams(1, 0, 1.0f));
        linearLayout.addView(MpLobby.fit(CopHome.label(context, "ОРУЖИЕ В РУКАХ", 10.0f, -6641746, MpLobby.COND, 0.18f)));
        LinearLayout linearLayout2 = new LinearLayout(context);
        linearLayout2.setOrientation(0);
        MpLobby.Plate plate2 = new MpLobby.Plate(context, ru.stalker.soc.R.drawable.cop__lb_small, "ПИСТОЛЕТ");
        this.pistol = plate2;
        MpLobby.Plate plate3 = new MpLobby.Plate(context, ru.stalker.soc.R.drawable.cop__lb_small, "АВТОМАТ");
        this.rifle = plate3;
        plate3.textSp = 12.0f;
        plate2.textSp = 12.0f;
        plate2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.SkinView3D$$ExternalSyntheticLambda5
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                SkinView3D.this.m2989lambda$new$3$rustalkercopSkinView3D(view2);
            }
        });
        plate3.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.SkinView3D$$ExternalSyntheticLambda6
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                SkinView3D.this.m2990lambda$new$4$rustalkercopSkinView3D(view2);
            }
        });
        LinearLayout.LayoutParams layoutParams6 = new LinearLayout.LayoutParams(0, px(38.0f), 1.0f);
        layoutParams6.rightMargin = px(6.0f);
        linearLayout2.addView(plate2, layoutParams6);
        linearLayout2.addView(plate3, new LinearLayout.LayoutParams(0, px(38.0f), 1.0f));
        LinearLayout.LayoutParams layoutParams7 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams7.topMargin = px(4.0f);
        layoutParams7.bottomMargin = px(12.0f);
        linearLayout.addView(linearLayout2, layoutParams7);
        TextView fit2 = MpLobby.fit(CopHome.label(context, "", 12.0f, -871885, MpLobby.COND, 0.1f));
        this.balanceLabel = fit2;
        linearLayout.addView(fit2);
        MpLobby.Plate plate4 = new MpLobby.Plate(context, ru.stalker.soc.R.drawable.cop__lb_go, "");
        this.action = plate4;
        plate4.textSp = 16.0f;
        plate4.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.SkinView3D$$ExternalSyntheticLambda7
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                SkinView3D.this.m2991lambda$new$5$rustalkercopSkinView3D(view2);
            }
        });
        LinearLayout.LayoutParams layoutParams8 = new LinearLayout.LayoutParams(-1, px(54.0f));
        layoutParams8.topMargin = px(6.0f);
        linearLayout.addView(plate4, layoutParams8);
        addView(linearLayout, new FrameLayout.LayoutParams(0, -1, 8388613));
        addOnLayoutChangeListener(new View.OnLayoutChangeListener() { // from class: ru.stalker.cop.SkinView3D$$ExternalSyntheticLambda8
            @Override // android.view.View.OnLayoutChangeListener
            public final void onLayoutChange(View view2, int i2, int i3, int i4, int i5, int i6, int i7, int i8, int i9) {
                SkinView3D.this.m2992lambda$new$6$rustalkercopSkinView3D(linearLayout, arrow2, view2, i2, i3, i4, i5, i6, i7, i8, i9);
            }
        });
        setWeapon(2);
        show(this.index);
    }

    /* renamed from: lambda$new$0$ru-stalker-cop-SkinView3D, reason: not valid java name */
    /* synthetic */ void m2987lambda$new$0$rustalkercopSkinView3D(View view) {
        show(this.index - 1);
    }

    /* renamed from: lambda$new$1$ru-stalker-cop-SkinView3D, reason: not valid java name */
    /* synthetic */ void m2988lambda$new$1$rustalkercopSkinView3D(View view) {
        show(this.index + 1);
    }

    /* renamed from: lambda$new$3$ru-stalker-cop-SkinView3D, reason: not valid java name */
    /* synthetic */ void m2989lambda$new$3$rustalkercopSkinView3D(View view) {
        setWeapon(2);
    }

    /* renamed from: lambda$new$4$ru-stalker-cop-SkinView3D, reason: not valid java name */
    /* synthetic */ void m2990lambda$new$4$rustalkercopSkinView3D(View view) {
        setWeapon(3);
    }

    /* renamed from: lambda$new$5$ru-stalker-cop-SkinView3D, reason: not valid java name */
    /* synthetic */ void m2991lambda$new$5$rustalkercopSkinView3D(View view) {
        onAction();
    }

    /* renamed from: lambda$new$6$ru-stalker-cop-SkinView3D, reason: not valid java name */
    /* synthetic */ void m2992lambda$new$6$rustalkercopSkinView3D(LinearLayout linearLayout, TextView textView, View view, int i, int i2, int i3, int i4, int i5, int i6, int i7, int i8) {
        int i9 = i3 - i;
        if (i9 <= 0 || i9 == i7 - i5) {
            return;
        }
        float f = i9;
        int round = Math.round(0.62f * f);
        int round2 = Math.round(f * 0.4f);
        setWidth(this.loading, round);
        setWidth(this.hint, round);
        setWidth(this.counter, round);
        setWidth(linearLayout, round2);
        ((FrameLayout.LayoutParams) textView.getLayoutParams()).leftMargin = round - px(56.0f);
        textView.requestLayout();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void onShown(String str) {
        if (str != null) {
            this.loadingText.setText(str);
        } else {
            this.loading.animate().alpha(0.0f).setDuration(380L).withEndAction(new Runnable() { // from class: ru.stalker.cop.SkinView3D$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    SkinView3D.this.m2995lambda$onShown$7$rustalkercopSkinView3D();
                }
            });
        }
    }

    /* renamed from: lambda$onShown$7$ru-stalker-cop-SkinView3D, reason: not valid java name */
    /* synthetic */ void m2995lambda$onShown$7$rustalkercopSkinView3D() {
        this.loading.setVisibility(8);
    }

    boolean back() {
        this.act.close();
        return true;
    }

    void release() {
        this.model.release();
    }

    private void setWidth(View view, int i) {
        ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
        layoutParams.width = i;
        view.setLayoutParams(layoutParams);
    }

    private void setWeapon(int i) {
        this.model.weapon = i;
        this.pistol.setAlpha(i == 2 ? 1.0f : 0.45f);
        this.rifle.setAlpha(i != 3 ? 0.45f : 1.0f);
    }

    /* JADX WARN: Removed duplicated region for block: B:13:0x0105  */
    /* JADX WARN: Removed duplicated region for block: B:15:0x010d  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private void show(int r5) {
        /*
            Method dump skipped, instructions count: 313
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.cop.SkinView3D.show(int):void");
    }

    static String visualOf(Context context, String str) {
        String str2;
        if (str.startsWith("free_")) {
            return str;
        }
        synchronized (SkinView3D.class) {
            if (visuals == null) {
                visuals = new HashMap();
                String[] strArr = {"cop/overlay/configs/mobile_mp_skins.ltx", "cop/overlay/config/mobile_mp_skins.ltx"};
                int i = 0;
                while (true) {
                    if (i >= 2) {
                        break;
                    }
                    try {
                        BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(context.getAssets().open(strArr[i]), StandardCharsets.UTF_8));
                        boolean z = false;
                        while (true) {
                            try {
                                String readLine = bufferedReader.readLine();
                                if (readLine == null) {
                                    break;
                                }
                                int indexOf = readLine.indexOf(59);
                                if (indexOf >= 0) {
                                    readLine = readLine.substring(0, indexOf);
                                }
                                String trim = readLine.trim();
                                if (trim.startsWith("[")) {
                                    z = trim.startsWith("[skins]");
                                } else {
                                    int indexOf2 = trim.indexOf(61);
                                    int indexOf3 = trim.indexOf(44);
                                    if (z && indexOf2 >= 0 && indexOf3 >= indexOf2) {
                                        visuals.put(trim.substring(0, indexOf2).trim(), trim.substring(indexOf3 + 1).trim());
                                    }
                                }
                            } catch (Throwable th) {
                                try {
                                    bufferedReader.close();
                                } catch (Throwable th2) {
                                    th.addSuppressed(th2);
                                }
                                throw th;
                            }
                        }
                        bufferedReader.close();
                    } catch (Exception unused) {
                        i++;
                    }
                }
            }
            str2 = visuals.get(str);
        }
        return str2;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* renamed from: refreshAction, reason: merged with bridge method [inline-methods] */
    public void m2993lambda$onAction$8$rustalkercopSkinView3D() {
        Item item = this.items.get(this.index);
        boolean owned = this.act.owned(item);
        boolean worn = this.act.worn(item);
        int balance = this.act.balance();
        this.balanceLabel.setVisibility((item.price <= 0 || owned) ? 4 : 0);
        TextView textView = this.balanceLabel;
        textView.setText("ЖЕТОНЫ: " + String.valueOf(balance >= 0 ? Integer.valueOf(balance) : "—"));
        if (worn) {
            this.action.title = "НАДЕТА";
        } else if (owned) {
            this.action.title = "НАДЕТЬ";
        } else if (balance >= item.price) {
            this.action.title = "КУПИТЬ ЗА " + item.price;
        } else {
            MpLobby.Plate plate = this.action;
            int i = item.price;
            if (balance >= 0) {
                i -= balance;
            }
            plate.title = "НЕ ХВАТАЕТ " + i + " — ПОПОЛНИТЬ";
        }
        this.action.setEnabled(!worn);
        this.action.setAlpha(worn ? 0.55f : 1.0f);
        this.action.invalidate();
    }

    private void onAction() {
        Item item = this.items.get(this.index);
        if (this.act.worn(item)) {
            return;
        }
        if (this.act.owned(item)) {
            this.act.wear(item);
            m2993lambda$onAction$8$rustalkercopSkinView3D();
        } else {
            if (this.act.balance() < item.price) {
                this.act.topup();
                return;
            }
            this.action.setEnabled(false);
            this.action.setAlpha(0.6f);
            this.act.buy(item, new Runnable() { // from class: ru.stalker.cop.SkinView3D$$ExternalSyntheticLambda9
                @Override // java.lang.Runnable
                public final void run() {
                    SkinView3D.this.m2993lambda$onAction$8$rustalkercopSkinView3D();
                }
            }, new Runnable() { // from class: ru.stalker.cop.SkinView3D$$ExternalSyntheticLambda10
                @Override // java.lang.Runnable
                public final void run() {
                    SkinView3D.this.m2994lambda$onAction$9$rustalkercopSkinView3D();
                }
            });
        }
    }

    /* renamed from: lambda$onAction$9$ru-stalker-cop-SkinView3D, reason: not valid java name */
    /* synthetic */ void m2994lambda$onAction$9$rustalkercopSkinView3D() {
        this.action.setEnabled(true);
        this.action.setAlpha(1.0f);
    }

    static int accentOf(String str, String str2, int i) {
        Integer num = ACCENT.get(str);
        if (num != null) {
            return num.intValue();
        }
        if (i > 0) {
            return rankColor(str2);
        }
        return -9667962;
    }

    static String rankName(String str) {
        str.hashCode();
        switch (str) {
            case "legend":
                return "ЛЕГЕНДАРНАЯ";
            case "base":
                return "ОСОБАЯ";
            case "elite":
                return "ЭЛИТНАЯ";
            default:
                return "ОБЫЧНАЯ";
        }
    }

    static int rankColor(String str) {
        str.hashCode();
        switch (str) {
            case "legend":
                return -871885;
            case "base":
                return -8406824;
            case "elite":
                return -38323;
            default:
                return -6641746;
        }
    }

    private TextView arrow(String str) {
        TextView label = CopHome.label(this.ctx, str, 46.0f, -857149710, MpLobby.COND, 0.0f);
        label.setGravity(17);
        label.setShadowLayer(px(6.0f), 0.0f, 0.0f, -16777216);
        return label;
    }

    private int px(float f) {
        return Math.round(CopHome.dp(this.ctx, f));
    }

    private static FrameLayout.LayoutParams match() {
        return new FrameLayout.LayoutParams(-1, -1);
    }
}
