package ru.stalker.anomaly;

import android.animation.ValueAnimator;
import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.ColorMatrix;
import android.graphics.ColorMatrixColorFilter;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RadialGradient;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.RippleDrawable;
import android.os.Handler;
import android.os.Looper;
import android.text.Layout;
import android.text.SpannableStringBuilder;
import android.text.StaticLayout;
import android.text.TextPaint;
import android.text.TextUtils;
import android.util.TypedValue;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.DecelerateInterpolator;
import android.view.animation.OvershootInterpolator;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import java.io.File;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import org.json.JSONArray;
import org.json.JSONObject;
import ru.stalker.anomaly.MercPanel;
import ru.stalker.anomaly.ShopApi;
import ru.stalker.anomaly.ShopPage;
import ru.stalker.anomaly.SocialViews;

/* loaded from: classes.dex */
final class MercPanel extends LinearLayout {
    private static final int RED = -2604242;
    private static final int RED_DEEP = -10873844;
    private static Bitmap bannerArt;
    private final List<Weapon> allWeapons;
    private final ValueAnimator anim;
    private final Banner banner;
    private boolean busy;
    private final Path clip;
    private final TextView countText;
    private final TextView hireButton;
    private final Host host;
    private final ExecutorService io;
    private int maxAlive;
    private int maxQty;
    private final Paint paint;
    private float phase;
    private int qty;
    private final RectF rf;
    private final ScrollView scroll;
    private int squad;
    private final Runnable squadPoll;
    private final TextView squadText;
    private final TextView summary;
    private final List<TypeCard> typeCards;
    private final TextView typeDesc;
    private final LinearLayout typeRow;
    private int typeSel;
    private final List<Type> types;
    private final Handler ui;
    private final Tiles weaponGrid;
    private int weaponSel;
    private final List<WeaponTile> weaponTiles;
    private final List<Weapon> weapons;
    private static final int[] TYPE_ART = {ru.stalker.soc.R.drawable.anomaly__merc_rookie, ru.stalker.soc.R.drawable.anomaly__merc_fighter, ru.stalker.soc.R.drawable.anomaly__merc_veteran, ru.stalker.soc.R.drawable.anomaly__merc_master};
    private static final String[] TYPE_IDS = {"rookie", "fighter", "veteran", "master"};
    private static final Bitmap[] typeArt = new Bitmap[4];
    private static final String[] TYPE_VISUAL = {"actors\\stalker_merc\\stalker_merc_sun1", "actors\\stalker_merc\\stalker_merc_2", "actors\\stalker_merc\\stalker_merc_4", "actors\\stalker_merc\\stalker_mercexo_4"};

    interface Host {
        long balance();

        void balanceChanged(long j, long j2);

        void bought(String str, String str2, int i);

        boolean inGame();

        ShopPage.Item item(String str);

        File shopDir();

        void toast(String str, boolean z);

        void topup();

        String wallet();
    }

    static final class Type {
        int aim;
        String desc;
        int hp;
        String id;
        String name;
        int price;

        Type() {
        }
    }

    static final class Weapon {
        int dmg;
        String id;
        String name;
        int price;
        int range;
        String section;

        Weapon() {
        }
    }

    MercPanel(Context context, Host host) {
        super(context);
        this.ui = new Handler(Looper.getMainLooper());
        this.io = Executors.newSingleThreadExecutor();
        this.paint = new Paint(3);
        this.rf = new RectF();
        this.clip = new Path();
        this.types = new ArrayList();
        this.allWeapons = new ArrayList();
        this.weapons = new ArrayList();
        this.typeCards = new ArrayList();
        this.weaponTiles = new ArrayList();
        this.maxAlive = 6;
        this.maxQty = 4;
        this.typeSel = 1;
        this.weaponSel = 3;
        this.qty = 1;
        this.squad = -1;
        this.squadPoll = new Runnable() { // from class: ru.stalker.anomaly.MercPanel.1
            @Override // java.lang.Runnable
            public void run() {
                if (MercPanel.this.isShown()) {
                    int mercSquad = MercPanel.this.host.inGame() ? GameActivity.mercSquad() : -1;
                    int i = mercSquad >= 0 ? mercSquad & 255 : -1;
                    if (mercSquad >= 0) {
                        MercPanel.this.maxAlive = Math.max(1, (mercSquad >> 8) & 255);
                    }
                    if (i != MercPanel.this.squad) {
                        MercPanel.this.squad = i;
                        MercPanel.this.updateSummary();
                        MercPanel.this.banner.invalidate();
                    }
                    MercPanel.this.ui.postDelayed(this, 1000L);
                }
            }
        };
        this.host = host;
        setOrientation(1);
        SocialViews.Scroll scroll = new SocialViews.Scroll(context);
        this.scroll = scroll;
        scroll.setVerticalScrollBarEnabled(false);
        scroll.setClipToPadding(false);
        scroll.setPadding(0, px(8.0f), 0, px(12.0f));
        LinearLayout linearLayout = new LinearLayout(context);
        linearLayout.setOrientation(1);
        scroll.addView(linearLayout, new ViewGroup.LayoutParams(-1, -2));
        addView(scroll, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        Banner banner = new Banner(context);
        this.banner = banner;
        linearLayout.addView(banner, new LinearLayout.LayoutParams(-1, px(124.0f)));
        linearLayout.addView(header("ТИП БОЙЦА"), headerParams());
        LinearLayout linearLayout2 = new LinearLayout(context);
        this.typeRow = linearLayout2;
        linearLayout2.setOrientation(0);
        linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(-1, px(182.0f)));
        TextView text = text("", 12.5f, -2300697, false);
        this.typeDesc = text;
        text.setLineSpacing(0.0f, 1.1f);
        text.setMaxLines(3);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.topMargin = px(8.0f);
        linearLayout.addView(text, layoutParams);
        linearLayout.addView(header("ОРУЖИЕ"), headerParams());
        Tiles tiles = new Tiles(context);
        this.weaponGrid = tiles;
        linearLayout.addView(tiles, new LinearLayout.LayoutParams(-1, -2));
        TextView text2 = text("Наёмники идут за вами, сами вступают в бой с вашими врагами и переходят с вами на другие уровни. Погибший боец не возвращается. В отряде одновременно — не больше " + this.maxAlive + ", остальные ждут, пока освободится место.", 11.5f, -7497055, false);
        text2.setLineSpacing(0.0f, 1.1f);
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams2.topMargin = px(12.0f);
        linearLayout.addView(text2, layoutParams2);
        LinearLayout linearLayout3 = new LinearLayout(context);
        linearLayout3.setOrientation(0);
        linearLayout3.setGravity(16);
        linearLayout3.setPadding(0, px(6.0f), 0, px(8.0f));
        linearLayout3.setBackground(new Drawable() { // from class: ru.stalker.anomaly.MercPanel.2
            final Paint p = new Paint(1);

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

            @Override // android.graphics.drawable.Drawable
            public void draw(Canvas canvas) {
                Rect bounds = getBounds();
                this.p.setShader(new LinearGradient(bounds.left, 0.0f, bounds.right, 0.0f, new int[]{14712624, -1713340624, 14712624}, (float[]) null, Shader.TileMode.CLAMP));
                canvas.drawRect(bounds.left, bounds.top, bounds.right, bounds.top + MercPanel.this.px(1.0f), this.p);
            }
        });
        LinearLayout linearLayout4 = new LinearLayout(context);
        linearLayout4.setOrientation(0);
        linearLayout4.setGravity(16);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setCornerRadius(px(20.0f));
        gradientDrawable.setColor(-15395825);
        gradientDrawable.setStroke(px(1.0f), -12961748);
        linearLayout4.setBackground(gradientDrawable);
        TextView stepButton = stepButton("−");
        stepButton.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.MercPanel$$ExternalSyntheticLambda0
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MercPanel.this.m639lambda$new$0$rustalkeranomalyMercPanel(view);
            }
        });
        linearLayout4.addView(stepButton, new LinearLayout.LayoutParams(px(38.0f), px(38.0f)));
        TextView text3 = text("1", 18.0f, -1449235, true);
        this.countText = text3;
        text3.setGravity(17);
        linearLayout4.addView(text3, new LinearLayout.LayoutParams(px(34.0f), px(38.0f)));
        TextView stepButton2 = stepButton("+");
        stepButton2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.MercPanel$$ExternalSyntheticLambda1
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MercPanel.this.m640lambda$new$1$rustalkeranomalyMercPanel(view);
            }
        });
        linearLayout4.addView(stepButton2, new LinearLayout.LayoutParams(px(38.0f), px(38.0f)));
        linearLayout3.addView(linearLayout4, new LinearLayout.LayoutParams(-2, px(38.0f)));
        LinearLayout linearLayout5 = new LinearLayout(context);
        linearLayout5.setOrientation(1);
        TextView text4 = text("", 13.5f, -1449235, true);
        this.summary = text4;
        text4.setMaxLines(1);
        text4.setEllipsize(TextUtils.TruncateAt.END);
        linearLayout5.addView(text4);
        TextView text5 = text("", 11.5f, -7497055, false);
        this.squadText = text5;
        text5.setMaxLines(1);
        text5.setEllipsize(TextUtils.TruncateAt.END);
        linearLayout5.addView(text5);
        LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(0, -2, 1.0f);
        layoutParams3.leftMargin = px(12.0f);
        layoutParams3.rightMargin = px(10.0f);
        linearLayout3.addView(linearLayout5, layoutParams3);
        TextView text6 = text("", 16.0f, -15722724, true);
        this.hireButton = text6;
        text6.setLetterSpacing(0.08f);
        text6.setGravity(17);
        text6.setPadding(px(18.0f), 0, px(18.0f), 0);
        text6.setMinWidth(px(150.0f));
        text6.setBackground(new HireBg());
        text6.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.MercPanel$$ExternalSyntheticLambda2
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                MercPanel.this.m641lambda$new$2$rustalkeranomalyMercPanel(view);
            }
        });
        linearLayout3.addView(text6, new LinearLayout.LayoutParams(-2, px(42.0f)));
        addView(linearLayout3, new LinearLayout.LayoutParams(-1, -2));
        ValueAnimator ofFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
        this.anim = ofFloat;
        ofFloat.setDuration(14000L);
        ofFloat.setRepeatCount(-1);
        ofFloat.setInterpolator(null);
        ofFloat.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: ru.stalker.anomaly.MercPanel$$ExternalSyntheticLambda3
            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                MercPanel.this.m642lambda$new$3$rustalkeranomalyMercPanel(valueAnimator);
            }
        });
        loadArt(context);
    }

    /* renamed from: lambda$new$0$ru-stalker-anomaly-MercPanel, reason: not valid java name */
    /* synthetic */ void m639lambda$new$0$rustalkeranomalyMercPanel(View view) {
        setQty(this.qty - 1);
    }

    /* renamed from: lambda$new$1$ru-stalker-anomaly-MercPanel, reason: not valid java name */
    /* synthetic */ void m640lambda$new$1$rustalkeranomalyMercPanel(View view) {
        setQty(this.qty + 1);
    }

    /* renamed from: lambda$new$2$ru-stalker-anomaly-MercPanel, reason: not valid java name */
    /* synthetic */ void m641lambda$new$2$rustalkeranomalyMercPanel(View view) {
        hire();
    }

    /* renamed from: lambda$new$3$ru-stalker-anomaly-MercPanel, reason: not valid java name */
    /* synthetic */ void m642lambda$new$3$rustalkeranomalyMercPanel(ValueAnimator valueAnimator) {
        this.phase = ((Float) valueAnimator.getAnimatedValue()).floatValue();
        this.banner.invalidate();
        this.hireButton.invalidate();
        int i = this.typeSel;
        if (i < 0 || i >= this.typeCards.size()) {
            return;
        }
        this.typeCards.get(this.typeSel).invalidate();
    }

    boolean setCatalog(JSONObject jSONObject) {
        if (jSONObject == null) {
            return false;
        }
        this.types.clear();
        this.allWeapons.clear();
        this.maxAlive = jSONObject.optInt("max", 6);
        this.maxQty = Math.max(1, jSONObject.optInt("q", 4));
        JSONArray optJSONArray = jSONObject.optJSONArray("types");
        JSONArray optJSONArray2 = jSONObject.optJSONArray("weapons");
        if (optJSONArray != null && optJSONArray2 != null) {
            for (int i = 0; i < optJSONArray.length(); i++) {
                JSONObject optJSONObject = optJSONArray.optJSONObject(i);
                if (optJSONObject != null) {
                    Type type = new Type();
                    type.id = optJSONObject.optString("id");
                    type.name = optJSONObject.optString("n");
                    type.desc = optJSONObject.optString("d");
                    type.price = optJSONObject.optInt("p");
                    type.aim = optJSONObject.optInt("aim", 3);
                    type.hp = optJSONObject.optInt("hp", 3);
                    this.types.add(type);
                }
            }
            for (int i2 = 0; i2 < optJSONArray2.length(); i2++) {
                JSONObject optJSONObject2 = optJSONArray2.optJSONObject(i2);
                if (optJSONObject2 != null) {
                    Weapon weapon = new Weapon();
                    weapon.id = optJSONObject2.optString("id");
                    weapon.name = optJSONObject2.optString("n");
                    weapon.section = optJSONObject2.optString("s");
                    weapon.price = optJSONObject2.optInt("p");
                    weapon.dmg = optJSONObject2.optInt("dmg", 3);
                    weapon.range = optJSONObject2.optInt("range", 3);
                    this.allWeapons.add(weapon);
                }
            }
            if (!this.types.isEmpty() && !this.allWeapons.isEmpty()) {
                filterWeapons();
                this.typeSel = Math.min(this.typeSel, this.types.size() - 1);
                this.weaponSel = Math.min(this.weaponSel, this.weapons.size() - 1);
                this.qty = Math.min(this.qty, this.maxQty);
                build();
                return true;
            }
        }
        return false;
    }

    boolean ready() {
        return (this.types.isEmpty() || this.weapons.isEmpty()) ? false : true;
    }

    List<Type> typeList() {
        return this.types;
    }

    List<Weapon> weaponList() {
        return this.weapons;
    }

    int maxQty() {
        return this.maxQty;
    }

    int maxAlive() {
        return this.maxAlive;
    }

    int defaultWeapon() {
        return this.weaponSel;
    }

    String weaponLabel(Weapon weapon) {
        return weaponName(weapon);
    }

    static String visualFor(String str) {
        int i = 0;
        while (true) {
            String[] strArr = TYPE_IDS;
            if (i >= strArr.length) {
                return null;
            }
            if (strArr[i].equals(str)) {
                return TYPE_VISUAL[i];
            }
            i++;
        }
    }

    static int artIndex(String str) {
        int i = 0;
        while (true) {
            String[] strArr = TYPE_IDS;
            if (i >= strArr.length) {
                return 1;
            }
            if (strArr[i].equals(str)) {
                return i;
            }
            i++;
        }
    }

    private void filterWeapons() {
        int i = this.weaponSel;
        String str = (i < 0 || i >= this.weapons.size()) ? null : this.weapons.get(this.weaponSel).id;
        this.weapons.clear();
        Iterator<Weapon> it = this.allWeapons.iterator();
        boolean z = false;
        while (true) {
            boolean z2 = true;
            if (!it.hasNext()) {
                break;
            }
            if (this.host.item(it.next().section) == null) {
                z2 = false;
            }
            z |= z2;
        }
        for (Weapon weapon : this.allWeapons) {
            if (!z || this.host.item(weapon.section) != null) {
                this.weapons.add(weapon);
            }
        }
        if (this.weapons.isEmpty()) {
            this.weapons.addAll(this.allWeapons);
        }
        this.weaponSel = Math.min(Math.max(0, this.weaponSel), this.weapons.size() - 1);
        if (str != null) {
            for (int i2 = 0; i2 < this.weapons.size(); i2++) {
                if (this.weapons.get(i2).id.equals(str)) {
                    this.weaponSel = i2;
                }
            }
        }
    }

    void itemsChanged() {
        if (this.allWeapons.isEmpty()) {
            return;
        }
        int size = this.weapons.size();
        filterWeapons();
        if (this.weapons.size() != size || this.weaponTiles.size() != this.weapons.size()) {
            build();
            return;
        }
        Iterator<WeaponTile> it = this.weaponTiles.iterator();
        while (it.hasNext()) {
            it.next().invalidate();
        }
        updateSummary();
    }

    void onShow() {
        if (!this.anim.isStarted()) {
            this.anim.start();
        }
        this.ui.removeCallbacks(this.squadPoll);
        if (this.host.inGame()) {
            this.ui.post(this.squadPoll);
        }
        updateSummary();
        Iterator<WeaponTile> it = this.weaponTiles.iterator();
        while (it.hasNext()) {
            it.next().invalidate();
        }
        for (int i = 0; i < this.typeCards.size(); i++) {
            TypeCard typeCard = this.typeCards.get(i);
            typeCard.setAlpha(0.0f);
            typeCard.setTranslationY(px(18.0f));
            typeCard.animate().alpha(1.0f).translationY(0.0f).setStartDelay((i * 55) + 60).setDuration(320L).setInterpolator(new DecelerateInterpolator(1.6f)).start();
        }
        this.scroll.scrollTo(0, 0);
    }

    void onHide() {
        this.anim.cancel();
        this.ui.removeCallbacks(this.squadPoll);
    }

    void balanceUpdated() {
        updateSummary();
    }

    private void build() {
        this.typeRow.removeAllViews();
        this.typeCards.clear();
        for (final int i = 0; i < this.types.size(); i++) {
            TypeCard typeCard = new TypeCard(getContext(), i);
            typeCard.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.MercPanel$$ExternalSyntheticLambda6
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    MercPanel.this.m635lambda$build$4$rustalkeranomalyMercPanel(i, view);
                }
            });
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, -1, 1.0f);
            if (i > 0) {
                layoutParams.leftMargin = px(8.0f);
            }
            this.typeRow.addView(typeCard, layoutParams);
            this.typeCards.add(typeCard);
        }
        this.weaponGrid.removeAllViews();
        this.weaponTiles.clear();
        for (final int i2 = 0; i2 < this.weapons.size(); i2++) {
            WeaponTile weaponTile = new WeaponTile(getContext(), i2);
            weaponTile.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.MercPanel$$ExternalSyntheticLambda7
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    MercPanel.this.m636lambda$build$5$rustalkeranomalyMercPanel(i2, view);
                }
            });
            this.weaponGrid.addView(weaponTile);
            this.weaponTiles.add(weaponTile);
        }
        selectType(this.typeSel);
        selectWeapon(this.weaponSel);
    }

    /* renamed from: lambda$build$4$ru-stalker-anomaly-MercPanel, reason: not valid java name */
    /* synthetic */ void m635lambda$build$4$rustalkeranomalyMercPanel(int i, View view) {
        selectType(i);
    }

    /* renamed from: lambda$build$5$ru-stalker-anomaly-MercPanel, reason: not valid java name */
    /* synthetic */ void m636lambda$build$5$rustalkeranomalyMercPanel(int i, View view) {
        selectWeapon(i);
    }

    private void selectType(int i) {
        this.typeSel = i;
        for (TypeCard typeCard : this.typeCards) {
            typeCard.setSel(typeCard.idx == i);
        }
        this.typeDesc.setText(this.types.get(i).desc);
        updateSummary();
    }

    private void selectWeapon(int i) {
        this.weaponSel = i;
        for (WeaponTile weaponTile : this.weaponTiles) {
            weaponTile.setSel(weaponTile.idx == i);
        }
        updateSummary();
    }

    private void setQty(int i) {
        int max = Math.max(1, Math.min(this.maxQty, i));
        if (max == this.qty) {
            return;
        }
        this.qty = max;
        this.countText.setText(String.valueOf(max));
        this.countText.setScaleX(1.25f);
        this.countText.setScaleY(1.25f);
        this.countText.animate().scaleX(1.0f).scaleY(1.0f).setDuration(220L).setInterpolator(new OvershootInterpolator(2.0f)).start();
        updateSummary();
    }

    private int unitPrice() {
        if (ready()) {
            return this.types.get(this.typeSel).price + this.weapons.get(this.weaponSel).price;
        }
        return 0;
    }

    private String section() {
        return "merc:" + this.types.get(this.typeSel).id + ":" + this.weapons.get(this.weaponSel).id;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String weaponName(Weapon weapon) {
        ShopPage.Item item = this.host.item(weapon.section);
        return (item == null || item.name == null || item.name.isEmpty()) ? weapon.name : item.name;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void updateSummary() {
        String str;
        if (ready()) {
            this.countText.setText(String.valueOf(this.qty));
            Type type = this.types.get(this.typeSel);
            Weapon weapon = this.weapons.get(this.weaponSel);
            TextView textView = this.summary;
            String str2 = type.name;
            String weaponName = weaponName(weapon);
            int i = this.qty;
            if (i > 1) {
                str = " ×" + i;
            } else {
                str = "";
            }
            textView.setText(str2 + " · " + weaponName + str);
            int i2 = this.squad;
            if (i2 >= 0) {
                TextView textView2 = this.squadText;
                int i3 = this.maxAlive;
                textView2.setText("В отряде сейчас " + i2 + " из " + i3 + (this.qty + i2 > i3 ? " — новые придут, когда освободится место" : " — прибудут через пару секунд"));
            } else {
                this.squadText.setText(this.host.inGame() ? "Прибудут к вам через пару секунд" : "Прибудут к вам, как только вы войдёте в игру");
            }
            long unitPrice = unitPrice() * this.qty;
            long balance = this.host.balance();
            SpannableStringBuilder spannableStringBuilder = new SpannableStringBuilder(this.busy ? "НАНИМАЕМ…" : (balance < 0 || unitPrice <= balance) ? "НАНЯТЬ  " : "ПОПОЛНИТЬ  ");
            if (!this.busy) {
                int length = spannableStringBuilder.length();
                spannableStringBuilder.append((CharSequence) "●");
                ShopPage.TokenDrawable tokenDrawable = new ShopPage.TokenDrawable();
                int round = Math.round(this.hireButton.getTextSize() * 0.95f);
                tokenDrawable.setBounds(0, 0, round, round);
                spannableStringBuilder.setSpan(new ShopPage.CenteredImageSpan(tokenDrawable), length, length + 1, 33);
                spannableStringBuilder.append((CharSequence) " ").append((CharSequence) ShopPage.fmt(unitPrice));
            }
            this.hireButton.setText(spannableStringBuilder);
        }
    }

    private void hire() {
        if (this.busy || !ready()) {
            return;
        }
        final int unitPrice = unitPrice();
        final int i = this.qty;
        final long j = unitPrice * i;
        long balance = this.host.balance();
        if (balance < 0) {
            this.host.toast("Нет связи с магазином. Проверьте интернет и откройте магазин ещё раз", false);
            return;
        }
        if (j > balance) {
            this.host.topup();
            return;
        }
        final String section = section();
        final String str = this.types.get(this.typeSel).name + " · " + weaponName(this.weapons.get(this.weaponSel));
        this.busy = true;
        this.hireButton.setAlpha(0.75f);
        updateSummary();
        final File shopDir = this.host.shopDir();
        final String wallet = this.host.wallet();
        this.io.execute(new Runnable() { // from class: ru.stalker.anomaly.MercPanel$$ExternalSyntheticLambda9
            @Override // java.lang.Runnable
            public final void run() {
                MercPanel.this.m638lambda$hire$7$rustalkeranomalyMercPanel(wallet, section, i, unitPrice, shopDir, j, str);
            }
        });
    }

    /* renamed from: lambda$hire$7$ru-stalker-anomaly-MercPanel, reason: not valid java name */
    /* synthetic */ void m638lambda$hire$7$rustalkeranomalyMercPanel(String str, final String str2, final int i, int i2, File file, final long j, final String str3) {
        ShopApi.Reply reply;
        try {
            JSONObject jSONObject = new JSONObject();
            jSONObject.put("w", str);
            jSONObject.put("s", str2);
            jSONObject.put("n", i);
            jSONObject.put("p", i2);
            reply = ShopApi.post(file, "buy", jSONObject);
        } catch (Exception unused) {
            reply = null;
        }
        final ShopApi.Reply reply2 = reply;
        this.ui.post(new Runnable() { // from class: ru.stalker.anomaly.MercPanel$$ExternalSyntheticLambda8
            @Override // java.lang.Runnable
            public final void run() {
                MercPanel.this.m637lambda$hire$6$rustalkeranomalyMercPanel(reply2, j, i, str3, str2);
            }
        });
    }

    /* renamed from: lambda$hire$6$ru-stalker-anomaly-MercPanel, reason: not valid java name */
    /* synthetic */ void m637lambda$hire$6$rustalkeranomalyMercPanel(ShopApi.Reply reply, long j, int i, String str, String str2) {
        StringBuilder sb;
        this.busy = false;
        this.hireButton.setAlpha(1.0f);
        if (reply == null) {
            updateSummary();
            this.host.toast("Нет связи с магазином — жетоны не списаны", false);
            return;
        }
        if (!reply.ok()) {
            if (reply.code == 402) {
                long optLong = reply.body.optLong("balance", this.host.balance());
                Host host = this.host;
                host.balanceChanged(host.balance(), optLong);
                updateSummary();
                this.host.topup();
                return;
            }
            if (reply.code == 403) {
                updateSummary();
                this.host.toast("Кошелёк привязан к другому устройству — напишите в поддержку", false);
                return;
            } else if (reply.code == 429) {
                updateSummary();
                this.host.toast("Слишком часто — подождите минуту", false);
                return;
            } else {
                updateSummary();
                this.host.toast("Наёмники сейчас недоступны — обновите лаунчер или попробуйте позже", false);
                return;
            }
        }
        JSONObject optJSONObject = reply.body.optJSONObject("order");
        long balance = this.host.balance();
        this.host.balanceChanged(balance, reply.body.optLong("balance", balance - j));
        updateSummary();
        if (i > 1) {
            sb = new StringBuilder("Отряд нанят: ");
            sb.append(str);
            sb.append(" ×");
            sb.append(i);
        } else {
            sb = new StringBuilder("Нанят: ");
            sb.append(str);
        }
        String sb2 = sb.toString();
        Host host2 = this.host;
        host2.toast(sb2 + (host2.inGame() ? " — уже в пути" : " — встретит вас в игре"), true);
        if (optJSONObject != null) {
            this.host.bought(optJSONObject.optString("id"), optJSONObject.optString("s", str2), optJSONObject.optInt("n", i));
        }
        celebrate();
    }

    private void celebrate() {
        int i = this.typeSel;
        if (i < 0 || i >= this.typeCards.size()) {
            return;
        }
        final TypeCard typeCard = this.typeCards.get(this.typeSel);
        ValueAnimator ofFloat = ValueAnimator.ofFloat(1.0f, 0.0f);
        ofFloat.setDuration(900L);
        ofFloat.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: ru.stalker.anomaly.MercPanel$$ExternalSyntheticLambda4
            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                MercPanel.lambda$celebrate$8(MercPanel.TypeCard.this, valueAnimator);
            }
        });
        ofFloat.start();
        typeCard.animate().scaleX(1.06f).scaleY(1.06f).setDuration(140L).withEndAction(new Runnable() { // from class: ru.stalker.anomaly.MercPanel$$ExternalSyntheticLambda5
            @Override // java.lang.Runnable
            public final void run() {
                MercPanel.TypeCard.this.animate().scaleX(1.0f).scaleY(1.0f).setDuration(260L).setInterpolator(new OvershootInterpolator(2.0f)).start();
            }
        }).start();
    }

    static /* synthetic */ void lambda$celebrate$8(TypeCard typeCard, ValueAnimator valueAnimator) {
        typeCard.flash = ((Float) valueAnimator.getAnimatedValue()).floatValue();
        typeCard.invalidate();
    }

    private static void loadArt(Context context) {
        if (bannerArt != null) {
            return;
        }
        BitmapFactory.Options options = new BitmapFactory.Options();
        options.inPreferredConfig = Bitmap.Config.ARGB_8888;
        try {
            bannerArt = BitmapFactory.decodeResource(context.getResources(), ru.stalker.soc.R.drawable.anomaly__merc_banner, options);
            int i = 0;
            while (true) {
                Bitmap[] bitmapArr = typeArt;
                if (i >= bitmapArr.length) {
                    return;
                }
                bitmapArr[i] = BitmapFactory.decodeResource(context.getResources(), TYPE_ART[i], options);
                i++;
            }
        } catch (Throwable unused) {
        }
    }

    static Bitmap portrait(Context context, int i) {
        loadArt(context);
        return typeArt[Math.max(0, Math.min(r1.length - 1, i))];
    }

    /* JADX INFO: Access modifiers changed from: private */
    public Bitmap artFor(Type type) {
        int i = 0;
        while (true) {
            String[] strArr = TYPE_IDS;
            if (i >= strArr.length) {
                return typeArt[Math.min(r0.length - 1, this.types.indexOf(type))];
            }
            if (strArr[i].equals(type.id)) {
                return typeArt[i];
            }
            i++;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void drawCover(Canvas canvas, Bitmap bitmap, RectF rectF, float f, float f2, float f3) {
        if (bitmap == null) {
            return;
        }
        float width = bitmap.getWidth();
        float height = bitmap.getHeight();
        float max = Math.max(rectF.width() / width, rectF.height() / height) * f2;
        float width2 = rectF.width() / max;
        float height2 = rectF.height() / max;
        float f4 = width - width2;
        float f5 = height - height2;
        float max2 = Math.max(0.0f, Math.min(f4, (f3 + 0.5f) * f4));
        float max3 = Math.max(0.0f, Math.min(f5, f * f5));
        canvas.drawBitmap(bitmap, new Rect(Math.round(max2), Math.round(max3), Math.round(max2 + width2), Math.round(max3 + height2)), rectF, this.paint);
    }

    private final class Banner extends View {
        private final TextPaint badge;
        private final TextPaint big;
        private final TextPaint pill;
        private final String[] pills;
        private final TextPaint small;

        Banner(Context context) {
            super(context);
            TextPaint textPaint = new TextPaint(1);
            this.big = textPaint;
            TextPaint textPaint2 = new TextPaint(1);
            this.small = textPaint2;
            TextPaint textPaint3 = new TextPaint(1);
            this.pill = textPaint3;
            TextPaint textPaint4 = new TextPaint(1);
            this.badge = textPaint4;
            this.pills = new String[]{"Идут за вами", "Бьют ваших врагов", "Переходят между уровнями"};
            textPaint.setTypeface(SettingsWidgets.COND);
            textPaint.setTextSize(MercPanel.this.sp(26.0f));
            textPaint.setColor(-1449235);
            textPaint.setLetterSpacing(0.16f);
            textPaint2.setTypeface(SettingsWidgets.COND_REG);
            textPaint2.setTextSize(MercPanel.this.sp(12.5f));
            textPaint2.setColor(-2568008);
            textPaint3.setTypeface(SettingsWidgets.COND);
            textPaint3.setTextSize(MercPanel.this.sp(11.5f));
            textPaint3.setColor(-1449235);
            textPaint4.setTypeface(SettingsWidgets.COND);
            textPaint4.setTextSize(MercPanel.this.sp(12.0f));
            textPaint4.setTextAlign(Paint.Align.CENTER);
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            String str;
            float width = getWidth();
            float height = getHeight();
            float px = MercPanel.this.px(10.0f);
            MercPanel.this.rf.set(0.0f, 0.0f, width, height);
            canvas.save();
            MercPanel.this.clip.reset();
            MercPanel.this.clip.addRoundRect(MercPanel.this.rf, px, px, Path.Direction.CW);
            canvas.clipPath(MercPanel.this.clip);
            MercPanel.this.paint.setColor(-15593974);
            canvas.drawRect(MercPanel.this.rf, MercPanel.this.paint);
            float cos = (float) (0.5d - (Math.cos((MercPanel.this.phase * 3.141592653589793d) * 2.0d) * 0.5d));
            MercPanel.this.drawCover(canvas, MercPanel.bannerArt, MercPanel.this.rf, 0.42f, (0.04f * cos) + 1.06f, 0.18f * (cos - 0.5f));
            MercPanel.this.paint.setShader(new LinearGradient(0.0f, 0.0f, width, 0.0f, new int[]{-267712249, -1073018617, 806029575, 0}, new float[]{0.0f, 0.34f, 0.7f, 1.0f}, Shader.TileMode.CLAMP));
            canvas.drawRect(MercPanel.this.rf, MercPanel.this.paint);
            float f = 10.0f;
            MercPanel.this.paint.setShader(new LinearGradient(0.0f, height * 0.55f, 0.0f, height, 0, -1342177280, Shader.TileMode.CLAMP));
            canvas.drawRect(MercPanel.this.rf, MercPanel.this.paint);
            MercPanel.this.paint.setShader(null);
            MercPanel.this.paint.setShader(new RadialGradient(MercPanel.this.px(60.0f), height * 0.35f, height * 1.1f, new int[]{SettingsWidgets.alpha(MercPanel.RED, 0.3f), 0}, (float[]) null, Shader.TileMode.CLAMP));
            canvas.drawRect(MercPanel.this.rf, MercPanel.this.paint);
            MercPanel.this.paint.setShader(null);
            float px2 = MercPanel.this.px(16.0f);
            canvas.drawText(Lang.t("СВОЙ ОТРЯД"), px2, MercPanel.this.px(38.0f), this.big);
            canvas.drawText(Lang.t(TextUtils.ellipsize("Выберите бойцов и оружие — они придут к вам в игре и прикроют в любой заварушке", this.small, (width - px2) - MercPanel.this.px(112.0f), TextUtils.TruncateAt.END).toString()), px2, MercPanel.this.px(58.0f), this.small);
            float px3 = MercPanel.this.px(76.0f);
            float px4 = MercPanel.this.px(24.0f);
            String[] strArr = this.pills;
            int length = strArr.length;
            int i = 0;
            while (i < length) {
                String str2 = strArr[i];
                float measureText = this.pill.measureText(str2) + MercPanel.this.px(30.0f);
                float f2 = px2 + measureText;
                if (f2 > width - MercPanel.this.px(f)) {
                    break;
                }
                MercPanel.this.rf.set(px2, px3, f2, px3 + px4);
                MercPanel.this.paint.setColor(-1609429238);
                float f3 = px4 / 2.0f;
                canvas.drawRoundRect(MercPanel.this.rf, f3, f3, MercPanel.this.paint);
                MercPanel.this.paint.setStyle(Paint.Style.STROKE);
                float f4 = px2;
                MercPanel.this.paint.setStrokeWidth(MercPanel.this.px(1.0f));
                MercPanel.this.paint.setColor(SettingsWidgets.alpha(-2523081, 0.55f));
                canvas.drawRoundRect(MercPanel.this.rf, f3, f3, MercPanel.this.paint);
                MercPanel.this.paint.setStyle(Paint.Style.FILL);
                MercPanel.this.paint.setColor(-1270178);
                float f5 = f3 + px3;
                canvas.drawCircle(f4 + MercPanel.this.px(12.0f), f5, MercPanel.this.px(3.0f), MercPanel.this.paint);
                canvas.drawText(Lang.t(str2), f4 + MercPanel.this.px(21.0f), f5 - ((this.pill.descent() + this.pill.ascent()) / 2.0f), this.pill);
                px2 = f4 + measureText + MercPanel.this.px(6.0f);
                i++;
                f = 10.0f;
            }
            if (MercPanel.this.squad >= 0) {
                str = MercPanel.this.squad + " / " + MercPanel.this.maxAlive;
            } else {
                str = "ДО " + MercPanel.this.maxAlive;
            }
            String str3 = MercPanel.this.squad >= 0 ? "В ОТРЯДЕ" : "БОЙЦОВ СРАЗУ";
            float px5 = MercPanel.this.px(86.0f);
            float px6 = MercPanel.this.px(46.0f);
            float px7 = (width - px5) - MercPanel.this.px(12.0f);
            float px8 = MercPanel.this.px(12.0f);
            MercPanel.this.rf.set(px7, px8, px7 + px5, px6 + px8);
            MercPanel.this.paint.setColor(-1072689911);
            canvas.drawRoundRect(MercPanel.this.rf, MercPanel.this.px(8.0f), MercPanel.this.px(8.0f), MercPanel.this.paint);
            MercPanel.this.paint.setStyle(Paint.Style.STROKE);
            MercPanel.this.paint.setStrokeWidth(MercPanel.this.px(1.2f));
            MercPanel.this.paint.setColor(SettingsWidgets.alpha(MercPanel.RED, 0.8f));
            canvas.drawRoundRect(MercPanel.this.rf, MercPanel.this.px(8.0f), MercPanel.this.px(8.0f), MercPanel.this.paint);
            MercPanel.this.paint.setStyle(Paint.Style.FILL);
            this.badge.setTextSize(MercPanel.this.sp(18.0f));
            this.badge.setColor(-1449235);
            float f6 = px7 + (px5 / 2.0f);
            canvas.drawText(Lang.t(str), f6, MercPanel.this.px(23.0f) + px8, this.badge);
            this.badge.setTextSize(MercPanel.this.sp(9.5f));
            this.badge.setColor(SettingsWidgets.alpha(MercPanel.RED, 1.0f));
            this.badge.setLetterSpacing(0.12f);
            canvas.drawText(Lang.t(str3), f6, px8 + MercPanel.this.px(38.0f), this.badge);
            this.badge.setLetterSpacing(0.0f);
            canvas.restore();
            MercPanel.this.paint.setStyle(Paint.Style.STROKE);
            MercPanel.this.paint.setStrokeWidth(MercPanel.this.px(1.0f));
            MercPanel.this.paint.setColor(-12965604);
            MercPanel.this.rf.set(MercPanel.this.px(0.5f), MercPanel.this.px(0.5f), width - MercPanel.this.px(0.5f), height - MercPanel.this.px(0.5f));
            canvas.drawRoundRect(MercPanel.this.rf, px, px, MercPanel.this.paint);
            MercPanel.this.paint.setStyle(Paint.Style.FILL);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    final class TypeCard extends View {
        private final Paint art;
        private final ColorMatrix cm;
        float flash;
        final int idx;
        private final TextPaint lab;
        private final TextPaint name;
        private final TextPaint price;
        float selT;

        TypeCard(Context context, int i) {
            super(context);
            TextPaint textPaint = new TextPaint(1);
            this.name = textPaint;
            TextPaint textPaint2 = new TextPaint(1);
            this.price = textPaint2;
            TextPaint textPaint3 = new TextPaint(1);
            this.lab = textPaint3;
            this.art = new Paint(3);
            this.cm = new ColorMatrix();
            this.idx = i;
            setClickable(true);
            textPaint.setTypeface(SettingsWidgets.COND);
            textPaint.setTextSize(MercPanel.this.sp(15.0f));
            textPaint.setColor(-1449235);
            textPaint.setLetterSpacing(0.06f);
            textPaint2.setTypeface(SettingsWidgets.COND);
            textPaint2.setTextSize(MercPanel.this.sp(14.0f));
            textPaint2.setColor(-1270178);
            textPaint3.setTypeface(SettingsWidgets.COND_REG);
            textPaint3.setTextSize(MercPanel.this.sp(9.5f));
            textPaint3.setColor(-4673382);
        }

        void setSel(boolean z) {
            float f = z ? 1.0f : 0.0f;
            float f2 = this.selT;
            if (f2 == f) {
                return;
            }
            ValueAnimator ofFloat = ValueAnimator.ofFloat(f2, f);
            ofFloat.setDuration(200L);
            ofFloat.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: ru.stalker.anomaly.MercPanel$TypeCard$$ExternalSyntheticLambda0
                @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                    MercPanel.TypeCard.this.m643lambda$setSel$0$rustalkeranomalyMercPanel$TypeCard(valueAnimator);
                }
            });
            ofFloat.start();
        }

        /* renamed from: lambda$setSel$0$ru-stalker-anomaly-MercPanel$TypeCard, reason: not valid java name */
        /* synthetic */ void m643lambda$setSel$0$rustalkeranomalyMercPanel$TypeCard(ValueAnimator valueAnimator) {
            this.selT = ((Float) valueAnimator.getAnimatedValue()).floatValue();
            invalidate();
        }

        @Override // android.view.View
        public void setPressed(boolean z) {
            super.setPressed(z);
            animate().scaleX(z ? 0.96f : 1.0f).scaleY(z ? 0.96f : 1.0f).setDuration(z ? 70L : 160L).start();
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float f;
            int i;
            Canvas canvas2 = canvas;
            if (this.idx >= MercPanel.this.types.size()) {
                return;
            }
            Type type = (Type) MercPanel.this.types.get(this.idx);
            float width = getWidth();
            float height = getHeight();
            float px = MercPanel.this.px(9.0f);
            MercPanel.this.rf.set(0.0f, 0.0f, width, height);
            canvas2.save();
            MercPanel.this.clip.reset();
            MercPanel.this.clip.addRoundRect(MercPanel.this.rf, px, px, Path.Direction.CW);
            canvas2.clipPath(MercPanel.this.clip);
            MercPanel.this.paint.setColor(-15396339);
            canvas2.drawRect(MercPanel.this.rf, MercPanel.this.paint);
            this.cm.setSaturation((this.selT * 0.65f) + 0.35f);
            this.art.setColorFilter(new ColorMatrixColorFilter(this.cm));
            this.art.setAlpha(Math.round(((this.selT * 0.38f) + 0.62f) * 255.0f));
            Bitmap artFor = MercPanel.this.artFor(type);
            if (artFor != null) {
                float width2 = artFor.getWidth();
                float height2 = artFor.getHeight();
                float max = Math.max(width / width2, height / height2) * ((this.selT * 0.04f) + 1.04f);
                float f2 = width / max;
                float f3 = height / max;
                float f4 = (width2 - f2) / 2.0f;
                float f5 = (height2 - f3) * 0.18f;
                f = 0.0f;
                canvas2.drawBitmap(artFor, new Rect(Math.round(f4), Math.round(f5), Math.round(f4 + f2), Math.round(f5 + f3)), MercPanel.this.rf, this.art);
            } else {
                f = 0.0f;
            }
            float f6 = 2.0f;
            MercPanel.this.paint.setShader(new LinearGradient(0.0f, 0.42f * height, 0.0f, height, 0, -234355196, Shader.TileMode.CLAMP));
            canvas2.drawRect(MercPanel.this.rf, MercPanel.this.paint);
            MercPanel.this.paint.setShader(null);
            if (this.selT > f) {
                i = 0;
                MercPanel.this.paint.setShader(new RadialGradient(width / 2.0f, height, 0.9f * height, new int[]{SettingsWidgets.alpha(-2523081, ((((((float) Math.sin(MercPanel.this.phase * 3.141592653589793d * 8.0d)) * 0.5f) + 0.5f) * 0.08f) + 0.18f) * this.selT), 0}, (float[]) null, Shader.TileMode.CLAMP));
                canvas2.drawRect(MercPanel.this.rf, MercPanel.this.paint);
                MercPanel.this.paint.setShader(null);
            } else {
                i = 0;
            }
            if (this.flash > f) {
                MercPanel.this.paint.setColor(SettingsWidgets.alpha(-13408, this.flash * 0.45f));
                canvas2.drawRect(MercPanel.this.rf, MercPanel.this.paint);
            }
            float px2 = MercPanel.this.px(10.0f);
            float px3 = MercPanel.this.px(12.0f);
            MercPanel.this.paint.setStyle(Paint.Style.STROKE);
            MercPanel.this.paint.setStrokeWidth(MercPanel.this.px(2.0f));
            MercPanel.this.paint.setStrokeCap(Paint.Cap.ROUND);
            MercPanel.this.paint.setColor(SettingsWidgets.mix(-6646140, -1270178, this.selT));
            int i2 = i;
            while (i2 <= this.idx) {
                float px4 = (MercPanel.this.px(5.0f) * i2) + px3;
                float f7 = px;
                float f8 = px2;
                canvas2.drawLine(f8, px4, MercPanel.this.px(6.0f) + px2, MercPanel.this.px(4.0f) + px4, MercPanel.this.paint);
                canvas2 = canvas;
                canvas2.drawLine(f8 + MercPanel.this.px(6.0f), px4 + MercPanel.this.px(4.0f), f8 + MercPanel.this.px(12.0f), px4, MercPanel.this.paint);
                i2++;
                px = f7;
                px2 = f8;
                f6 = 2.0f;
            }
            float f9 = px;
            MercPanel.this.paint.setStyle(Paint.Style.FILL);
            float px5 = height - MercPanel.this.px(58.0f);
            canvas2.drawText(Lang.t(type.name), MercPanel.this.px(10.0f), px5, this.name);
            bars(canvas2, "МЕТКОСТЬ", type.aim, MercPanel.this.px(10.0f), px5 + MercPanel.this.px(8.0f), width - MercPanel.this.px(20.0f));
            bars(canvas, "ЖИВУЧЕСТЬ", type.hp, MercPanel.this.px(10.0f), px5 + MercPanel.this.px(20.0f), width - MercPanel.this.px(20.0f));
            float px6 = MercPanel.this.px(7.0f);
            float px7 = height - MercPanel.this.px(9.0f);
            MercPanel.this.paint.setColor(-1);
            ShopPage.drawToken(canvas, MercPanel.this.paint, MercPanel.this.px(10.0f) + px6, px7 - (this.price.getTextSize() * 0.36f), px6);
            canvas.drawText(Lang.t(ShopPage.fmt(type.price)), MercPanel.this.px(10.0f) + (px6 * f6) + MercPanel.this.px(4.0f), px7, this.price);
            canvas.restore();
            MercPanel.this.paint.setStyle(Paint.Style.STROKE);
            MercPanel.this.paint.setStrokeWidth(MercPanel.this.px((this.selT * 1.2f) + 1.0f));
            Paint paint = MercPanel.this.paint;
            float f10 = this.selT;
            paint.setColor(f10 > f ? SettingsWidgets.alpha(-1270178, (f10 * 0.65f) + 0.35f) : -13751518);
            MercPanel.this.rf.set(MercPanel.this.px(0.75f), MercPanel.this.px(0.75f), width - MercPanel.this.px(0.75f), height - MercPanel.this.px(0.75f));
            canvas.drawRoundRect(MercPanel.this.rf, f9, f9, MercPanel.this.paint);
            MercPanel.this.paint.setStyle(Paint.Style.FILL);
        }

        private void bars(Canvas canvas, String str, int i, float f, float f2, float f3) {
            float min = Math.min(MercPanel.this.px(62.0f), 0.48f * f3);
            Canvas canvas2 = canvas;
            canvas2.drawText(Lang.t(str), f, f2 + MercPanel.this.px(6.0f), this.lab);
            float px = MercPanel.this.px(2.0f);
            float f4 = ((f3 - min) - (px * 4.0f)) / 5.0f;
            float px2 = MercPanel.this.px(4.0f);
            int i2 = 0;
            while (true) {
                float f5 = i2;
                if (f5 >= 5.0f) {
                    return;
                }
                float f6 = (f5 * (f4 + px)) + f + min;
                MercPanel.this.paint.setColor(i2 < i ? SettingsWidgets.mix(-3570870, -1270178, this.selT) : 1090519039);
                canvas2.drawRect(f6, f2 + MercPanel.this.px(1.5f), f6 + f4, f2 + MercPanel.this.px(1.5f) + px2, MercPanel.this.paint);
                i2++;
                canvas2 = canvas;
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    final class WeaponTile extends View {
        final int idx;
        private final TextPaint kind;
        private final TextPaint name;
        private final TextPaint price;
        float selT;

        WeaponTile(Context context, int i) {
            super(context);
            TextPaint textPaint = new TextPaint(1);
            this.name = textPaint;
            TextPaint textPaint2 = new TextPaint(1);
            this.kind = textPaint2;
            TextPaint textPaint3 = new TextPaint(1);
            this.price = textPaint3;
            this.idx = i;
            setClickable(true);
            textPaint.setTypeface(SettingsWidgets.COND);
            textPaint.setTextSize(MercPanel.this.sp(13.0f));
            textPaint.setColor(-1449235);
            textPaint2.setTypeface(SettingsWidgets.COND_REG);
            textPaint2.setTextSize(MercPanel.this.sp(10.5f));
            textPaint2.setColor(-7497055);
            textPaint3.setTypeface(SettingsWidgets.COND);
            textPaint3.setTextSize(MercPanel.this.sp(12.5f));
            textPaint3.setColor(-1270178);
            textPaint3.setTextAlign(Paint.Align.RIGHT);
        }

        void setSel(boolean z) {
            float f = z ? 1.0f : 0.0f;
            float f2 = this.selT;
            if (f2 == f) {
                return;
            }
            ValueAnimator ofFloat = ValueAnimator.ofFloat(f2, f);
            ofFloat.setDuration(180L);
            ofFloat.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: ru.stalker.anomaly.MercPanel$WeaponTile$$ExternalSyntheticLambda0
                @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                    MercPanel.WeaponTile.this.m644lambda$setSel$0$rustalkeranomalyMercPanel$WeaponTile(valueAnimator);
                }
            });
            ofFloat.start();
        }

        /* renamed from: lambda$setSel$0$ru-stalker-anomaly-MercPanel$WeaponTile, reason: not valid java name */
        /* synthetic */ void m644lambda$setSel$0$rustalkeranomalyMercPanel$WeaponTile(ValueAnimator valueAnimator) {
            this.selT = ((Float) valueAnimator.getAnimatedValue()).floatValue();
            invalidate();
        }

        @Override // android.view.View
        public void setPressed(boolean z) {
            super.setPressed(z);
            animate().scaleX(z ? 0.965f : 1.0f).scaleY(z ? 0.965f : 1.0f).setDuration(z ? 70L : 160L).start();
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float f;
            float f2;
            float f3;
            float f4;
            String str;
            if (this.idx >= MercPanel.this.weapons.size()) {
                return;
            }
            Weapon weapon = (Weapon) MercPanel.this.weapons.get(this.idx);
            float width = getWidth();
            float height = getHeight();
            float px = MercPanel.this.px(8.0f);
            MercPanel.this.rf.set(0.0f, 0.0f, width, height);
            MercPanel.this.paint.setShader(new LinearGradient(0.0f, 0.0f, 0.0f, height, SettingsWidgets.mix(-14737897, -13426929, this.selT), -15790582, Shader.TileMode.CLAMP));
            canvas.drawRoundRect(MercPanel.this.rf, px, px, MercPanel.this.paint);
            MercPanel.this.paint.setShader(null);
            ShopPage.Item item = MercPanel.this.host.item(weapon.section);
            float f5 = 0.46f * width;
            if (item == null || item.icon == null) {
                f = px;
                f2 = height;
                f3 = 0.7f;
                f4 = 2.0f;
            } else {
                float width2 = item.icon.getWidth();
                float height2 = item.icon.getHeight();
                f3 = 0.7f;
                float px2 = f5 - MercPanel.this.px(14.0f);
                f4 = 2.0f;
                float px3 = height - MercPanel.this.px(30.0f);
                float min = Math.min(px2 / width2, px3 / height2);
                float f6 = width2 * min;
                float f7 = height2 * min;
                float px4 = MercPanel.this.px(8.0f) + ((px2 - f6) / 2.0f);
                float px5 = ((px3 - f7) / 2.0f) + MercPanel.this.px(8.0f);
                if (this.selT > 0.0f) {
                    MercPanel.this.paint.setShader(new RadialGradient(px4 + (f6 / 2.0f), px5 + (f7 / 2.0f), Math.max(f6, f7) * 0.7f, new int[]{SettingsWidgets.alpha(-2523081, this.selT * 0.22f), 0}, (float[]) null, Shader.TileMode.CLAMP));
                    f = px;
                    canvas.drawRect(0.0f, 0.0f, f5, height, MercPanel.this.paint);
                    f2 = height;
                    MercPanel.this.paint.setShader(null);
                } else {
                    f = px;
                    f2 = height;
                }
                MercPanel.this.paint.setAlpha(Math.round(((this.selT * 0.25f) + 0.75f) * 255.0f));
                canvas.drawBitmap(item.icon, (Rect) null, new RectF(px4, px5, f6 + px4, f7 + px5), MercPanel.this.paint);
                MercPanel.this.paint.setAlpha(255);
            }
            float px6 = f5 + MercPanel.this.px(f4);
            float px7 = (width - px6) - MercPanel.this.px(10.0f);
            canvas.drawText(Lang.t(TextUtils.ellipsize(weapon.name, this.kind, px7, TextUtils.TruncateAt.END).toString()), px6, MercPanel.this.px(18.0f), this.kind);
            String weaponName = MercPanel.this.weaponName(weapon);
            StaticLayout build = StaticLayout.Builder.obtain(weaponName, 0, weaponName.length(), this.name, Math.max(1, Math.round(px7))).setMaxLines(2).setEllipsize(TextUtils.TruncateAt.END).setIncludePad(false).setLineSpacing(0.0f, 0.9f).setAlignment(Layout.Alignment.ALIGN_NORMAL).build();
            canvas.save();
            canvas.translate(px6, MercPanel.this.px(22.0f));
            build.draw(canvas);
            canvas.restore();
            float px8 = f2 - MercPanel.this.px(11.0f);
            dots(canvas, weapon.dmg, MercPanel.this.px(10.0f), px8, -1744822);
            dots(canvas, weapon.range, MercPanel.this.px(10.0f) + MercPanel.this.px(48.0f), px8, -1074862);
            if (weapon.price == 0) {
                str = "входит";
            } else {
                str = "+" + ShopPage.fmt(weapon.price);
            }
            if (weapon.price == 0) {
                this.price.setColor(-7943846);
                canvas.drawText(Lang.t(str), width - MercPanel.this.px(10.0f), f2 - MercPanel.this.px(8.0f), this.price);
                this.price.setColor(-1270178);
            } else {
                float measureText = this.price.measureText(str);
                float px9 = MercPanel.this.px(6.0f);
                canvas.drawText(Lang.t(str), width - MercPanel.this.px(10.0f), f2 - MercPanel.this.px(8.0f), this.price);
                MercPanel.this.paint.setColor(-1);
                ShopPage.drawToken(canvas, MercPanel.this.paint, (((width - MercPanel.this.px(10.0f)) - measureText) - MercPanel.this.px(4.0f)) - px9, (f2 - MercPanel.this.px(8.0f)) - (this.price.getTextSize() * 0.36f), px9);
            }
            MercPanel.this.paint.setStyle(Paint.Style.STROKE);
            MercPanel.this.paint.setStrokeWidth(MercPanel.this.px((this.selT * 1.0f) + 1.0f));
            Paint paint = MercPanel.this.paint;
            float f8 = this.selT;
            paint.setColor(f8 > 0.0f ? SettingsWidgets.alpha(-1270178, (f8 * f3) + 0.3f) : -13817055);
            MercPanel.this.rf.set(MercPanel.this.px(0.5f), MercPanel.this.px(0.5f), width - MercPanel.this.px(0.5f), f2 - MercPanel.this.px(0.5f));
            canvas.drawRoundRect(MercPanel.this.rf, f, f, MercPanel.this.paint);
            MercPanel.this.paint.setStyle(Paint.Style.FILL);
        }

        private void dots(Canvas canvas, int i, float f, float f2, int i2) {
            int i3 = 0;
            while (i3 < 5) {
                MercPanel.this.paint.setColor(i3 < i ? i2 : 822083583);
                canvas.drawCircle((MercPanel.this.px(8.0f) * i3) + f, f2, MercPanel.this.px(2.6f), MercPanel.this.paint);
                i3++;
            }
        }
    }

    private final class Tiles extends ViewGroup {
        final int cellH;
        final int gap;
        final int minCell;

        Tiles(Context context) {
            super(context);
            this.gap = MercPanel.this.px(8.0f);
            this.cellH = MercPanel.this.px(78.0f);
            this.minCell = MercPanel.this.px(170.0f);
        }

        private int cols(int i) {
            int i2 = this.gap;
            return Math.max(2, (i + i2) / (this.minCell + i2));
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

    private final class HireBg extends Drawable {
        final Paint p;

        @Override // android.graphics.drawable.Drawable
        public int getOpacity() {
            return -3;
        }

        @Override // android.graphics.drawable.Drawable
        public boolean isStateful() {
            return true;
        }

        @Override // android.graphics.drawable.Drawable
        public void setAlpha(int i) {
        }

        @Override // android.graphics.drawable.Drawable
        public void setColorFilter(ColorFilter colorFilter) {
        }

        private HireBg() {
            this.p = new Paint(1);
        }

        @Override // android.graphics.drawable.Drawable
        public void draw(Canvas canvas) {
            float height = r0.height() / 2.0f;
            RectF rectF = new RectF(getBounds());
            boolean isPressed = MercPanel.this.hireButton.isPressed();
            this.p.setShader(new LinearGradient(0.0f, r0.top, 0.0f, r0.bottom, isPressed ? -2589648 : -1270178, isPressed ? -5744102 : -3642850, Shader.TileMode.CLAMP));
            canvas.drawRoundRect(rectF, height, height, this.p);
            float width = (r0.left - (r0.width() * 0.5f)) + (((MercPanel.this.phase * 3.0f) % 1.0f) * r0.width() * 2.0f);
            this.p.setShader(new LinearGradient(width, 0.0f, width + (r0.width() * 0.35f), 0.0f, new int[]{16777215, 1442840575, 16777215}, (float[]) null, Shader.TileMode.CLAMP));
            canvas.save();
            Path path = new Path();
            path.addRoundRect(rectF, height, height, Path.Direction.CW);
            canvas.clipPath(path);
            canvas.drawRect(rectF, this.p);
            canvas.restore();
            this.p.setShader(null);
        }

        @Override // android.graphics.drawable.Drawable
        protected boolean onStateChange(int[] iArr) {
            invalidateSelf();
            return true;
        }
    }

    private TextView header(String str) {
        TextView text = text(str, 12.0f, -2523081, true);
        text.setLetterSpacing(0.22f);
        return text;
    }

    private LinearLayout.LayoutParams headerParams() {
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        layoutParams.topMargin = px(12.0f);
        layoutParams.bottomMargin = px(6.0f);
        return layoutParams;
    }

    private TextView stepButton(String str) {
        TextView text = text(str, 20.0f, -1270178, true);
        text.setGravity(17);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setShape(1);
        gradientDrawable.setColor(-1);
        text.setBackground(new RippleDrawable(ColorStateList.valueOf(1088454448), null, gradientDrawable));
        return text;
    }

    private TextView text(String str, float f, int i, boolean z) {
        TextView textView = new TextView(getContext());
        textView.setText(str);
        textView.setTextSize(f);
        textView.setTextColor(i);
        textView.setTypeface(z ? SettingsWidgets.COND : SettingsWidgets.COND_REG);
        return textView;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int px(float f) {
        return Math.round(TypedValue.applyDimension(1, f, getResources().getDisplayMetrics()));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public float sp(float f) {
        return TypedValue.applyDimension(2, f, getResources().getDisplayMetrics());
    }
}
