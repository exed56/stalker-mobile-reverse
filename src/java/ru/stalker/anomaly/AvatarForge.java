package ru.stalker.anomaly;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.ColorMatrix;
import android.graphics.ColorMatrixColorFilter;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.RadialGradient;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.drawable.GradientDrawable;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.text.Editable;
import android.text.InputFilter;
import android.text.TextPaint;
import android.text.TextWatcher;
import android.util.Base64;
import android.view.KeyEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.inputmethod.InputMethodManager;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.HorizontalScrollView;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import java.io.ByteArrayOutputStream;
import java.util.function.Consumer;
import org.json.JSONArray;
import org.json.JSONObject;
import ru.stalker.anomaly.LiveArt;
import ru.stalker.anomaly.ShopApi;

/* loaded from: classes.dex */
final class AvatarForge extends FrameLayout {
    private boolean busy;
    private final StyleChip[] chips;
    private final TextView counter;
    private final float d;
    private final EditText desc;
    private TextView descLabel;
    private final Done done;
    private final LiveArt.Plate draw;
    private final Easel easel;
    private final Handler h;
    private final LinearLayout mine;
    private String photo;
    private LiveArt.Plate photoBtn;
    private View photoClear;
    private TextView photoNote;
    private ImageView photoView;
    private final Consumer<Consumer<Uri>> picker;
    private int price;
    private int shown;
    private final TextView status;
    private String style;
    private int topMine;
    private final LiveArt.Plate wear;
    static final String[] STYLES = {"loner", "duty", "freedom", "clearsky", "mercs", "scientists", "military", "bandits", "monolith", "exo"};
    static final String[] STYLE_NAMES = {"Одиночка", "Долг", "Свобода", "Чистое небо", "Наёмник", "Учёный", "Военный", "Бандит", "Монолит", "Экзоскелет"};
    private static final String[] IDEAS = {"шрам через глаз", "противогаз", "седая борода", "глубокий капюшон", "очки-гогглы", "татуировка «радиация»", "рыжие волосы", "усталая улыбка", "ожоги на щеке", "балаклава", "ушанка", "золотой зуб"};

    interface Done {
        void wear(int i);
    }

    static void open(Context context, ViewGroup viewGroup, String str, Done done) {
        open(context, viewGroup, str, null, done);
    }

    static void open(Context context, ViewGroup viewGroup, String str, Consumer<Consumer<Uri>> consumer, Done done) {
        AvatarForge avatarForge = new AvatarForge(context, str, consumer, done);
        viewGroup.addView(avatarForge, new ViewGroup.LayoutParams(-1, -1));
        avatarForge.setAlpha(0.0f);
        avatarForge.animate().alpha(1.0f).setDuration(220L).start();
        avatarForge.load();
    }

    private AvatarForge(Context context, String str, Consumer<Consumer<Uri>> consumer, Done done) {
        super(context);
        this.h = new Handler(Looper.getMainLooper());
        String[] strArr = STYLES;
        this.chips = new StyleChip[strArr.length];
        this.style = "loner";
        this.price = 150;
        this.done = done;
        this.picker = consumer;
        this.d = context.getResources().getDisplayMetrics().density;
        setClickable(true);
        for (String str2 : strArr) {
            if (str2.equals(str)) {
                this.style = str2;
            }
        }
        addView(new LiveArt.Backdrop(context, "forge_bg"), new FrameLayout.LayoutParams(-1, -1));
        addView(new LiveArt.Embers(context, -26041), new FrameLayout.LayoutParams(-1, -1));
        LinearLayout linearLayout = new LinearLayout(context);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(px(16.0f), px(10.0f), px(16.0f), px(10.0f));
        addView(linearLayout, new FrameLayout.LayoutParams(-1, -1));
        LinearLayout linearLayout2 = new LinearLayout(context);
        linearLayout2.setGravity(16);
        LinearLayout linearLayout3 = new LinearLayout(context);
        linearLayout3.setOrientation(1);
        TextView tv = tv("МАСТЕРСКАЯ ОБЛИКА", 22.0f, -923953, true);
        tv.setLetterSpacing(0.06f);
        tv.setShadowLayer(px(6.0f), 0.0f, 0.0f, -872415232);
        linearLayout3.addView(tv);
        linearLayout3.addView(tv("Нейросеть нарисует твоего сталкера. Такой аватар будет только у тебя", 12.0f, -5792634, false));
        linearLayout2.addView(linearLayout3, new LinearLayout.LayoutParams(0, -2, 1.0f));
        LiveArt.Plate size = new LiveArt.Plate(context, "steel", "НАЗАД").size(13.0f);
        size.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.AvatarForge$$ExternalSyntheticLambda5
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                AvatarForge.this.m70lambda$new$0$rustalkeranomalyAvatarForge(view);
            }
        });
        linearLayout2.addView(size, new LinearLayout.LayoutParams(px(104.0f), px(40.0f)));
        linearLayout.addView(linearLayout2);
        LinearLayout linearLayout4 = new LinearLayout(context);
        linearLayout4.setOrientation(0);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, 0, 1.0f);
        layoutParams.topMargin = px(8.0f);
        linearLayout.addView(linearLayout4, layoutParams);
        LinearLayout linearLayout5 = new LinearLayout(context);
        linearLayout5.setOrientation(1);
        linearLayout5.setGravity(1);
        Easel easel = new Easel(context);
        this.easel = easel;
        linearLayout5.addView(easel, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        TextView tv2 = tv("", 12.0f, -19641, true);
        this.status = tv2;
        tv2.setGravity(17);
        tv2.setMaxLines(2);
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams2.topMargin = px(4.0f);
        linearLayout5.addView(tv2, layoutParams2);
        LiveArt.Plate size2 = new LiveArt.Plate(context, "amber", "НАДЕТЬ").icon("star").size(14.0f);
        this.wear = size2;
        size2.setVisibility(8);
        size2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.AvatarForge$$ExternalSyntheticLambda6
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                AvatarForge.this.m71lambda$new$1$rustalkeranomalyAvatarForge(view);
            }
        });
        LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(px(190.0f), px(46.0f));
        layoutParams3.topMargin = px(4.0f);
        linearLayout5.addView(size2, layoutParams3);
        linearLayout4.addView(linearLayout5, new LinearLayout.LayoutParams(0, -1, 0.42f));
        LinearLayout linearLayout6 = new LinearLayout(context);
        linearLayout6.setOrientation(1);
        linearLayout6.setBackground(new LiveArt.PanelBg(context));
        linearLayout6.setPadding(px(16.0f), px(12.0f), px(16.0f), px(12.0f));
        LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(0, -1, 0.58f);
        layoutParams4.leftMargin = px(12.0f);
        linearLayout4.addView(linearLayout6, layoutParams4);
        ScrollView scrollView = new ScrollView(context);
        scrollView.setFillViewport(true);
        LinearLayout linearLayout7 = new LinearLayout(context);
        linearLayout7.setOrientation(1);
        scrollView.addView(linearLayout7);
        linearLayout6.addView(scrollView, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        if (consumer != null) {
            linearLayout7.addView(label("ПО СВОЕЙ ФОТОГРАФИИ"));
            LinearLayout linearLayout8 = new LinearLayout(context);
            linearLayout8.setGravity(16);
            ImageView imageView = new ImageView(context);
            this.photoView = imageView;
            imageView.setScaleType(ImageView.ScaleType.CENTER_CROP);
            GradientDrawable gradientDrawable = new GradientDrawable();
            gradientDrawable.setColor(-435287289);
            gradientDrawable.setStroke(px(1.0f), -1996514745);
            gradientDrawable.setCornerRadius(px(6.0f));
            this.photoView.setBackground(gradientDrawable);
            this.photoView.setClipToOutline(true);
            this.photoView.setImageResource(android.R.drawable.ic_menu_camera);
            this.photoView.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.AvatarForge$$ExternalSyntheticLambda7
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    AvatarForge.this.m72lambda$new$2$rustalkeranomalyAvatarForge(view);
                }
            });
            linearLayout8.addView(this.photoView, new LinearLayout.LayoutParams(px(58.0f), px(58.0f)));
            LinearLayout linearLayout9 = new LinearLayout(context);
            linearLayout9.setOrientation(1);
            TextView tv3 = tv("Нейросеть нарисует сталкера с твоим лицом. Фото никуда не сохраняется", 11.5f, -5792634, false);
            this.photoNote = tv3;
            tv3.setMaxLines(2);
            linearLayout9.addView(this.photoNote);
            LinearLayout linearLayout10 = new LinearLayout(context);
            LiveArt.Plate size3 = new LiveArt.Plate(context, "steel", "ВЫБРАТЬ ФОТО").size(12.0f);
            this.photoBtn = size3;
            size3.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.AvatarForge$$ExternalSyntheticLambda8
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    AvatarForge.this.m73lambda$new$3$rustalkeranomalyAvatarForge(view);
                }
            });
            LinearLayout.LayoutParams layoutParams5 = new LinearLayout.LayoutParams(px(150.0f), px(36.0f));
            layoutParams5.topMargin = px(4.0f);
            linearLayout10.addView(this.photoBtn, layoutParams5);
            LiveArt.Plate size4 = new LiveArt.Plate(context, "steel", "УБРАТЬ").size(11.0f);
            size4.setVisibility(8);
            size4.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.AvatarForge$$ExternalSyntheticLambda9
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    AvatarForge.this.m74lambda$new$4$rustalkeranomalyAvatarForge(view);
                }
            });
            this.photoClear = size4;
            LinearLayout.LayoutParams layoutParams6 = new LinearLayout.LayoutParams(px(96.0f), px(36.0f));
            layoutParams6.topMargin = px(4.0f);
            layoutParams6.leftMargin = px(6.0f);
            linearLayout10.addView(size4, layoutParams6);
            linearLayout9.addView(linearLayout10);
            LinearLayout.LayoutParams layoutParams7 = new LinearLayout.LayoutParams(0, -2, 1.0f);
            layoutParams7.leftMargin = px(10.0f);
            linearLayout8.addView(linearLayout9, layoutParams7);
            LinearLayout.LayoutParams layoutParams8 = new LinearLayout.LayoutParams(-1, -2);
            layoutParams8.topMargin = px(5.0f);
            layoutParams8.bottomMargin = px(10.0f);
            linearLayout7.addView(linearLayout8, layoutParams8);
        }
        linearLayout7.addView(label("КТО ТЫ В ЗОНЕ"));
        LinearLayout linearLayout11 = new LinearLayout(context);
        linearLayout11.setOrientation(1);
        for (int i = 0; i < 2; i++) {
            LinearLayout linearLayout12 = new LinearLayout(context);
            int i2 = 0;
            while (i2 < 5) {
                int i3 = (i * 5) + i2;
                final StyleChip styleChip = new StyleChip(context, i3);
                this.chips[i3] = styleChip;
                styleChip.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.AvatarForge$$ExternalSyntheticLambda10
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        AvatarForge.this.m75lambda$new$5$rustalkeranomalyAvatarForge(styleChip, view);
                    }
                });
                LinearLayout.LayoutParams layoutParams9 = new LinearLayout.LayoutParams(0, px(50.0f), 1.0f);
                layoutParams9.rightMargin = i2 < 4 ? px(5.0f) : 0;
                linearLayout12.addView(styleChip, layoutParams9);
                i2++;
            }
            LinearLayout.LayoutParams layoutParams10 = new LinearLayout.LayoutParams(-1, -2);
            layoutParams10.topMargin = px(5.0f);
            linearLayout11.addView(linearLayout12, layoutParams10);
        }
        linearLayout7.addView(linearLayout11);
        LinearLayout linearLayout13 = new LinearLayout(context);
        linearLayout13.setGravity(80);
        TextView label = label("ОПИШИ СВОЕГО СТАЛКЕРА");
        this.descLabel = label;
        linearLayout13.addView(label, new LinearLayout.LayoutParams(0, -2, 1.0f));
        TextView tv4 = tv("0/240", 10.0f, -5792634, false);
        this.counter = tv4;
        linearLayout13.addView(tv4);
        LinearLayout.LayoutParams layoutParams11 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams11.topMargin = px(10.0f);
        linearLayout7.addView(linearLayout13, layoutParams11);
        EditText editText = new EditText(context);
        this.desc = editText;
        editText.setHint("Например: седой одиночка со шрамом через глаз, в старом противогазе на шее, усталый взгляд");
        editText.setHintTextColor(2012341967);
        editText.setTextColor(-923953);
        editText.setTextSize(1, 14.0f);
        editText.setTypeface(SocialArt.COND_REG);
        editText.setGravity(8388659);
        editText.setMinLines(3);
        editText.setMaxLines(4);
        editText.setInputType(147457);
        editText.setImeOptions(301989888);
        editText.setFilters(new InputFilter[]{new InputFilter.LengthFilter(240)});
        GradientDrawable gradientDrawable2 = new GradientDrawable();
        gradientDrawable2.setColor(-435287289);
        gradientDrawable2.setStroke(px(1.0f), -1996514745);
        gradientDrawable2.setCornerRadius(px(6.0f));
        editText.setBackground(gradientDrawable2);
        editText.setPadding(px(10.0f), px(8.0f), px(10.0f), px(8.0f));
        editText.addTextChangedListener(new TextWatcher() { // from class: ru.stalker.anomaly.AvatarForge.1
            @Override // android.text.TextWatcher
            public void beforeTextChanged(CharSequence charSequence, int i4, int i5, int i6) {
            }

            @Override // android.text.TextWatcher
            public void onTextChanged(CharSequence charSequence, int i4, int i5, int i6) {
            }

            @Override // android.text.TextWatcher
            public void afterTextChanged(Editable editable) {
                AvatarForge.this.counter.setText(editable.length() + "/240");
            }
        });
        LinearLayout.LayoutParams layoutParams12 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams12.topMargin = px(5.0f);
        linearLayout7.addView(editText, layoutParams12);
        HorizontalScrollView horizontalScrollView = new HorizontalScrollView(context);
        horizontalScrollView.setHorizontalScrollBarEnabled(false);
        LinearLayout linearLayout14 = new LinearLayout(context);
        String[] strArr2 = IDEAS;
        int i4 = 0;
        for (int length = strArr2.length; i4 < length; length = length) {
            final String str3 = strArr2[i4];
            TextView tv5 = tv("+ " + str3, 12.0f, -19641, true);
            tv5.setPadding(px(10.0f), px(5.0f), px(10.0f), px(5.0f));
            GradientDrawable gradientDrawable3 = new GradientDrawable();
            gradientDrawable3.setColor(1140850688);
            gradientDrawable3.setStroke(px(1.0f), 1728027207);
            gradientDrawable3.setCornerRadius(px(14.0f));
            tv5.setBackground(gradientDrawable3);
            tv5.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.AvatarForge$$ExternalSyntheticLambda11
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    AvatarForge.this.m76lambda$new$6$rustalkeranomalyAvatarForge(str3, view);
                }
            });
            LinearLayout.LayoutParams layoutParams13 = new LinearLayout.LayoutParams(-2, -2);
            layoutParams13.rightMargin = px(6.0f);
            linearLayout14.addView(tv5, layoutParams13);
            i4++;
            strArr2 = strArr2;
        }
        horizontalScrollView.addView(linearLayout14);
        LinearLayout.LayoutParams layoutParams14 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams14.topMargin = px(6.0f);
        linearLayout7.addView(horizontalScrollView, layoutParams14);
        View tv6 = tv("Без политики, религии, флагов и символики — описание проверяет сервер. Не нарисовалось — жетоны вернутся", 10.5f, -5792634, false);
        LinearLayout.LayoutParams layoutParams15 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams15.topMargin = px(6.0f);
        linearLayout7.addView(tv6, layoutParams15);
        LinearLayout linearLayout15 = new LinearLayout(context);
        LinearLayout.LayoutParams layoutParams16 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams16.topMargin = px(10.0f);
        linearLayout15.addView(label("МОИ АВАТАРЫ"));
        linearLayout7.addView(linearLayout15, layoutParams16);
        HorizontalScrollView horizontalScrollView2 = new HorizontalScrollView(context);
        horizontalScrollView2.setHorizontalScrollBarEnabled(false);
        LinearLayout linearLayout16 = new LinearLayout(context);
        this.mine = linearLayout16;
        horizontalScrollView2.addView(linearLayout16);
        LinearLayout.LayoutParams layoutParams17 = new LinearLayout.LayoutParams(-1, px(64.0f));
        layoutParams17.topMargin = px(5.0f);
        linearLayout7.addView(horizontalScrollView2, layoutParams17);
        linearLayout16.addView(tv("Пока пусто — нарисуй первого", 12.0f, -5792634, false));
        LiveArt.Plate price = new LiveArt.Plate(context, "amber", "НАРИСОВАТЬ").icon("star").size(17.0f).price(this.price);
        this.draw = price;
        price.pulse = true;
        price.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.AvatarForge$$ExternalSyntheticLambda12
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                AvatarForge.this.m77lambda$new$7$rustalkeranomalyAvatarForge(view);
            }
        });
        LinearLayout.LayoutParams layoutParams18 = new LinearLayout.LayoutParams(-1, px(54.0f));
        layoutParams18.topMargin = px(8.0f);
        linearLayout6.addView(price, layoutParams18);
    }

    /* renamed from: lambda$new$0$ru-stalker-anomaly-AvatarForge, reason: not valid java name */
    /* synthetic */ void m70lambda$new$0$rustalkeranomalyAvatarForge(View view) {
        close();
    }

    /* renamed from: lambda$new$1$ru-stalker-anomaly-AvatarForge, reason: not valid java name */
    /* synthetic */ void m71lambda$new$1$rustalkeranomalyAvatarForge(View view) {
        use(this.shown);
    }

    /* renamed from: lambda$new$2$ru-stalker-anomaly-AvatarForge, reason: not valid java name */
    /* synthetic */ void m72lambda$new$2$rustalkeranomalyAvatarForge(View view) {
        pickPhoto();
    }

    /* renamed from: lambda$new$3$ru-stalker-anomaly-AvatarForge, reason: not valid java name */
    /* synthetic */ void m73lambda$new$3$rustalkeranomalyAvatarForge(View view) {
        pickPhoto();
    }

    /* renamed from: lambda$new$4$ru-stalker-anomaly-AvatarForge, reason: not valid java name */
    /* synthetic */ void m74lambda$new$4$rustalkeranomalyAvatarForge(View view) {
        setPhoto(null, null);
    }

    /* renamed from: lambda$new$5$ru-stalker-anomaly-AvatarForge, reason: not valid java name */
    /* synthetic */ void m75lambda$new$5$rustalkeranomalyAvatarForge(StyleChip styleChip, View view) {
        this.style = STYLES[styleChip.i];
        for (StyleChip styleChip2 : this.chips) {
            styleChip2.invalidate();
        }
        this.easel.invalidate();
    }

    /* renamed from: lambda$new$6$ru-stalker-anomaly-AvatarForge, reason: not valid java name */
    /* synthetic */ void m76lambda$new$6$rustalkeranomalyAvatarForge(String str, View view) {
        String trim = this.desc.getText().toString().trim();
        if (trim.contains(str)) {
            return;
        }
        if (!trim.isEmpty()) {
            str = trim + ", " + str;
        }
        if (str.length() <= 240) {
            this.desc.setText(str);
            this.desc.setSelection(str.length());
        }
    }

    /* renamed from: lambda$new$7$ru-stalker-anomaly-AvatarForge, reason: not valid java name */
    /* synthetic */ void m77lambda$new$7$rustalkeranomalyAvatarForge(View view) {
        generate();
    }

    private void pickPhoto() {
        Consumer<Consumer<Uri>> consumer = this.picker;
        if (consumer == null || this.busy) {
            return;
        }
        consumer.accept(new Consumer() { // from class: ru.stalker.anomaly.AvatarForge$$ExternalSyntheticLambda20
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                AvatarForge.this.m78lambda$pickPhoto$10$rustalkeranomalyAvatarForge((Uri) obj);
            }
        });
    }

    /* renamed from: lambda$pickPhoto$10$ru-stalker-anomaly-AvatarForge, reason: not valid java name */
    /* synthetic */ void m78lambda$pickPhoto$10$rustalkeranomalyAvatarForge(final Uri uri) {
        if (uri == null) {
            return;
        }
        say("Готовлю фото…", true);
        final Context applicationContext = getContext().getApplicationContext();
        new Thread(new Runnable() { // from class: ru.stalker.anomaly.AvatarForge$$ExternalSyntheticLambda4
            @Override // java.lang.Runnable
            public final void run() {
                AvatarForge.this.m80lambda$pickPhoto$9$rustalkeranomalyAvatarForge(applicationContext, uri);
            }
        }).start();
    }

    /* renamed from: lambda$pickPhoto$9$ru-stalker-anomaly-AvatarForge, reason: not valid java name */
    /* synthetic */ void m80lambda$pickPhoto$9$rustalkeranomalyAvatarForge(Context context, Uri uri) {
        String str;
        final Bitmap bitmap;
        Bitmap readPhoto;
        final String str2 = null;
        try {
            readPhoto = readPhoto(context, uri, 1024);
        } catch (Throwable unused) {
            str = null;
        }
        if (readPhoto == null) {
            bitmap = null;
            this.h.post(new Runnable() { // from class: ru.stalker.anomaly.AvatarForge$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    AvatarForge.this.m79lambda$pickPhoto$8$rustalkeranomalyAvatarForge(str2, bitmap);
                }
            });
        }
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        readPhoto.compress(Bitmap.CompressFormat.JPEG, 86, byteArrayOutputStream);
        str = Base64.encodeToString(byteArrayOutputStream.toByteArray(), 2);
        try {
            int min = Math.min(readPhoto.getWidth(), readPhoto.getHeight());
            bitmap = Bitmap.createScaledBitmap(Bitmap.createBitmap(readPhoto, (readPhoto.getWidth() - min) / 2, (readPhoto.getHeight() - min) / 2, min, min), 160, 160, true);
        } catch (Throwable unused2) {
            bitmap = null;
            str2 = str;
            this.h.post(new Runnable() { // from class: ru.stalker.anomaly.AvatarForge$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    AvatarForge.this.m79lambda$pickPhoto$8$rustalkeranomalyAvatarForge(str2, bitmap);
                }
            });
        }
        str2 = str;
        this.h.post(new Runnable() { // from class: ru.stalker.anomaly.AvatarForge$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                AvatarForge.this.m79lambda$pickPhoto$8$rustalkeranomalyAvatarForge(str2, bitmap);
            }
        });
    }

    /* renamed from: lambda$pickPhoto$8$ru-stalker-anomaly-AvatarForge, reason: not valid java name */
    /* synthetic */ void m79lambda$pickPhoto$8$rustalkeranomalyAvatarForge(String str, Bitmap bitmap) {
        if (str == null) {
            say("Не получилось открыть фото — выбери другое", false);
        } else {
            setPhoto(str, bitmap);
            say("Фото готово — жми «Нарисовать». Можно дописать пожелания", true);
        }
    }

    private void setPhoto(String str, Bitmap bitmap) {
        this.photo = str;
        ImageView imageView = this.photoView;
        if (imageView == null) {
            return;
        }
        if (bitmap != null) {
            imageView.setImageBitmap(bitmap);
        } else {
            imageView.setImageResource(android.R.drawable.ic_menu_camera);
        }
        this.photoBtn.label = str != null ? "ДРУГОЕ ФОТО" : "ВЫБРАТЬ ФОТО";
        this.photoBtn.invalidate();
        this.photoClear.setVisibility(str != null ? 0 : 8);
        this.photoNote.setText(str != null ? "Сталкер будет с твоим лицом. Фото никуда не сохраняется" : "Нейросеть нарисует сталкера с твоим лицом. Фото никуда не сохраняется");
        this.descLabel.setText(str != null ? "ЧТО ДОБАВИТЬ (НЕОБЯЗАТЕЛЬНО)" : "ОПИШИ СВОЕГО СТАЛКЕРА");
    }

    /* JADX WARN: Removed duplicated region for block: B:33:0x0070 A[Catch: all -> 0x0082, TRY_ENTER, TRY_LEAVE, TryCatch #0 {all -> 0x0082, blocks: (B:25:0x004b, B:33:0x0070, B:56:0x0081, B:55:0x007e, B:27:0x004f, B:50:0x0078), top: B:24:0x004b, inners: #1, #5 }] */
    /* JADX WARN: Removed duplicated region for block: B:36:0x00a1  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private static android.graphics.Bitmap readPhoto(android.content.Context r11, android.net.Uri r12, int r13) throws java.io.IOException {
        /*
            Method dump skipped, instructions count: 210
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.anomaly.AvatarForge.readPhoto(android.content.Context, android.net.Uri, int):android.graphics.Bitmap");
    }

    private void load() {
        new Thread(new Runnable() { // from class: ru.stalker.anomaly.AvatarForge$$ExternalSyntheticLambda13
            @Override // java.lang.Runnable
            public final void run() {
                AvatarForge.this.m69lambda$load$12$rustalkeranomalyAvatarForge();
            }
        }).start();
    }

    /* renamed from: lambda$load$12$ru-stalker-anomaly-AvatarForge, reason: not valid java name */
    /* synthetic */ void m69lambda$load$12$rustalkeranomalyAvatarForge() {
        final JSONObject jSONObject = null;
        try {
            ShopApi.Reply reply = SocialApi.get("avatar?me=" + SocialApi.id(getContext()));
            if (reply != null && reply.ok()) {
                jSONObject = reply.body;
            }
        } catch (Exception unused) {
        }
        this.h.post(new Runnable() { // from class: ru.stalker.anomaly.AvatarForge$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                AvatarForge.this.m68lambda$load$11$rustalkeranomalyAvatarForge(jSONObject);
            }
        });
    }

    /* renamed from: lambda$load$11$ru-stalker-anomaly-AvatarForge, reason: not valid java name */
    /* synthetic */ void m68lambda$load$11$rustalkeranomalyAvatarForge(JSONObject jSONObject) {
        if (jSONObject == null) {
            return;
        }
        int optInt = jSONObject.optInt("price", this.price);
        this.price = optInt;
        this.draw.price(optInt);
        fillMine(jSONObject.optJSONArray("list"));
    }

    private void recover(final int i) {
        say("Связь оборвалась. Проверяю, успел ли нарисоваться портрет…", true);
        final long uptimeMillis = SystemClock.uptimeMillis() + 180000;
        new Thread(new Runnable() { // from class: ru.stalker.anomaly.AvatarForge$$ExternalSyntheticLambda17
            @Override // java.lang.Runnable
            public final void run() {
                AvatarForge.this.m82lambda$recover$14$rustalkeranomalyAvatarForge(uptimeMillis, i);
            }
        }).start();
    }

    /* renamed from: lambda$recover$14$ru-stalker-anomaly-AvatarForge, reason: not valid java name */
    /* synthetic */ void m82lambda$recover$14$rustalkeranomalyAvatarForge(long j, int i) {
        final int i2 = 0;
        while (i2 == 0 && SystemClock.uptimeMillis() < j) {
            try {
                ShopApi.Reply reply = SocialApi.get("avatar?me=" + SocialApi.id(getContext()));
                JSONObject jSONObject = null;
                JSONArray optJSONArray = (reply == null || !reply.ok()) ? null : reply.body.optJSONArray("list");
                if (optJSONArray != null && optJSONArray.length() > 0) {
                    jSONObject = optJSONArray.optJSONObject(0);
                }
                if (jSONObject != null && jSONObject.optInt("id") > i) {
                    i2 = jSONObject.optInt("portrait");
                    byte[] bytes = SocialApi.bytes("avatar/" + jSONObject.optInt("id"));
                    if (bytes != null) {
                        SocialArt.putCustom(getContext(), jSONObject.optInt("id"), bytes);
                    }
                }
            } catch (Exception unused) {
            }
            if (i2 == 0) {
                SystemClock.sleep(10000L);
            }
        }
        this.h.post(new Runnable() { // from class: ru.stalker.anomaly.AvatarForge$$ExternalSyntheticLambda18
            @Override // java.lang.Runnable
            public final void run() {
                AvatarForge.this.m81lambda$recover$13$rustalkeranomalyAvatarForge(i2);
            }
        });
    }

    /* renamed from: lambda$recover$13$ru-stalker-anomaly-AvatarForge, reason: not valid java name */
    /* synthetic */ void m81lambda$recover$13$rustalkeranomalyAvatarForge(int i) {
        if (i == 0) {
            say("Портрет не пришёл. Если жетоны списались, а аватара нет — они вернутся сами", false);
            return;
        }
        show(i, null);
        say("Готово — уже на тебе", true);
        this.easel.reveal();
        Done done = this.done;
        if (done != null) {
            done.wear(i);
        }
        load();
    }

    private void fillMine(JSONArray jSONArray) {
        this.mine.removeAllViews();
        this.topMine = (jSONArray == null || jSONArray.length() <= 0 || jSONArray.optJSONObject(0) == null) ? 0 : jSONArray.optJSONObject(0).optInt("id");
        if (jSONArray == null || jSONArray.length() == 0) {
            this.mine.addView(tv("Пока пусто — нарисуй первого", 12.0f, -5792634, false));
            return;
        }
        for (int i = 0; i < jSONArray.length(); i++) {
            JSONObject optJSONObject = jSONArray.optJSONObject(i);
            if (optJSONObject != null) {
                final int optInt = optJSONObject.optInt("portrait");
                LiveArt.Portrait portrait = new LiveArt.Portrait(getContext());
                portrait.avatar = optInt;
                portrait.gold = optInt == this.shown;
                portrait.setClickable(true);
                portrait.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.AvatarForge$$ExternalSyntheticLambda19
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        AvatarForge.this.m65lambda$fillMine$15$rustalkeranomalyAvatarForge(optInt, view);
                    }
                });
                LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(px(64.0f), px(64.0f));
                layoutParams.rightMargin = px(6.0f);
                this.mine.addView(portrait, layoutParams);
            }
        }
    }

    /* renamed from: lambda$fillMine$15$ru-stalker-anomaly-AvatarForge, reason: not valid java name */
    /* synthetic */ void m65lambda$fillMine$15$rustalkeranomalyAvatarForge(int i, View view) {
        show(i, "Твой аватар");
        for (int i2 = 0; i2 < this.mine.getChildCount(); i2++) {
            View childAt = this.mine.getChildAt(i2);
            if (childAt instanceof LiveArt.Portrait) {
                LiveArt.Portrait portrait = (LiveArt.Portrait) childAt;
                portrait.gold = portrait.avatar == i;
                childAt.invalidate();
            }
        }
    }

    private void generate() {
        if (this.busy) {
            return;
        }
        final String trim = this.desc.getText().toString().replaceAll("\\s+", " ").trim();
        if (this.photo == null && trim.length() < 3) {
            say(this.picker != null ? "Приложи фото или опиши своего сталкера" : "Опиши своего сталкера — хотя бы пару слов", false);
            this.desc.requestFocus();
            return;
        }
        final String str = this.photo;
        final int i = this.topMine;
        hideKeyboard();
        this.busy = true;
        this.draw.setEnabled(false);
        this.draw.setAlpha(0.6f);
        this.wear.setVisibility(8);
        this.easel.start();
        say(str != null ? "Нейросеть рисует тебя сталкером… обычно около минуты" : "Нейросеть рисует… обычно 15–40 секунд", true);
        new Thread(new Runnable() { // from class: ru.stalker.anomaly.AvatarForge$$ExternalSyntheticLambda16
            @Override // java.lang.Runnable
            public final void run() {
                AvatarForge.this.m67lambda$generate$17$rustalkeranomalyAvatarForge(trim, str, i);
            }
        }).start();
    }

    /* renamed from: lambda$generate$17$ru-stalker-anomaly-AvatarForge, reason: not valid java name */
    /* synthetic */ void m67lambda$generate$17$rustalkeranomalyAvatarForge(String str, String str2, final int i) {
        ShopApi.Reply reply;
        int i2;
        String str3 = null;
        try {
            JSONObject body = SocialApi.body("prompt", str, "style", this.style, "wear", true);
            if (str2 != null) {
                body.put("photo", str2);
            }
            reply = SocialApi.postSlow("avatar", body, 200000);
        } catch (Exception unused) {
            reply = null;
        }
        int i3 = -1;
        if (reply == null || !reply.ok()) {
            i2 = 0;
            str3 = reply == null ? "" : SocialApi.error(reply);
        } else {
            int optInt = reply.body.optInt("id");
            i2 = reply.body.optInt("portrait");
            i3 = reply.body.optInt("balance", -1);
            byte[] bytes = SocialApi.bytes("avatar/" + optInt);
            if (bytes != null) {
                SocialArt.putCustom(getContext(), optInt, bytes);
            }
        }
        final int i4 = i3;
        final String str4 = str3;
        final int i5 = i2;
        this.h.post(new Runnable() { // from class: ru.stalker.anomaly.AvatarForge$$ExternalSyntheticLambda2
            @Override // java.lang.Runnable
            public final void run() {
                AvatarForge.this.m66lambda$generate$16$rustalkeranomalyAvatarForge(str4, i, i5, i4);
            }
        });
    }

    /* renamed from: lambda$generate$16$ru-stalker-anomaly-AvatarForge, reason: not valid java name */
    /* synthetic */ void m66lambda$generate$16$rustalkeranomalyAvatarForge(String str, int i, int i2, int i3) {
        String str2;
        this.busy = false;
        this.draw.setEnabled(true);
        this.draw.setAlpha(1.0f);
        this.easel.stop();
        if (str != null && str.isEmpty()) {
            recover(i);
            return;
        }
        if (str != null) {
            say(str, false);
            return;
        }
        show(i2, null);
        this.wear.setVisibility(8);
        if (i3 >= 0) {
            str2 = " · осталось " + ShopPage.fmt(i3) + " жетонов";
        } else {
            str2 = "";
        }
        say("Готово — уже на тебе" + str2, true);
        this.easel.reveal();
        Done done = this.done;
        if (done != null) {
            done.wear(i2);
        }
        load();
    }

    private void use(final int i) {
        if (i <= 0) {
            return;
        }
        this.wear.setEnabled(false);
        new Thread(new Runnable() { // from class: ru.stalker.anomaly.AvatarForge$$ExternalSyntheticLambda3
            @Override // java.lang.Runnable
            public final void run() {
                AvatarForge.this.m84lambda$use$19$rustalkeranomalyAvatarForge(i);
            }
        }).start();
    }

    /* renamed from: lambda$use$19$ru-stalker-anomaly-AvatarForge, reason: not valid java name */
    /* synthetic */ void m84lambda$use$19$rustalkeranomalyAvatarForge(final int i) {
        final ShopApi.Reply reply;
        try {
            reply = SocialApi.post("avatar", SocialApi.body("use", Integer.valueOf(i)));
        } catch (Exception unused) {
            reply = null;
        }
        this.h.post(new Runnable() { // from class: ru.stalker.anomaly.AvatarForge$$ExternalSyntheticLambda14
            @Override // java.lang.Runnable
            public final void run() {
                AvatarForge.this.m83lambda$use$18$rustalkeranomalyAvatarForge(reply, i);
            }
        });
    }

    /* renamed from: lambda$use$18$ru-stalker-anomaly-AvatarForge, reason: not valid java name */
    /* synthetic */ void m83lambda$use$18$rustalkeranomalyAvatarForge(ShopApi.Reply reply, int i) {
        this.wear.setEnabled(true);
        if (reply != null && reply.ok()) {
            say("Надет", true);
            this.wear.setVisibility(8);
            Done done = this.done;
            if (done != null) {
                done.wear(i);
                return;
            }
            return;
        }
        say(reply == null ? "Нет связи с сервером" : SocialApi.error(reply), false);
    }

    private void show(int i, String str) {
        this.shown = i;
        this.easel.portrait = i;
        this.easel.invalidate();
        this.wear.setVisibility(str != null ? 0 : 8);
        if (str != null) {
            say(str, true);
        }
    }

    private void say(String str, boolean z) {
        this.status.setText(str);
        this.status.setTextColor(z ? -19641 : -42424);
    }

    private void hideKeyboard() {
        InputMethodManager inputMethodManager = (InputMethodManager) getContext().getSystemService("input_method");
        if (inputMethodManager != null) {
            inputMethodManager.hideSoftInputFromWindow(getWindowToken(), 0);
        }
        this.desc.clearFocus();
    }

    void close() {
        hideKeyboard();
        animate().alpha(0.0f).setDuration(180L).withEndAction(new Runnable() { // from class: ru.stalker.anomaly.AvatarForge$$ExternalSyntheticLambda15
            @Override // java.lang.Runnable
            public final void run() {
                AvatarForge.this.m64lambda$close$20$rustalkeranomalyAvatarForge();
            }
        }).start();
    }

    /* renamed from: lambda$close$20$ru-stalker-anomaly-AvatarForge, reason: not valid java name */
    /* synthetic */ void m64lambda$close$20$rustalkeranomalyAvatarForge() {
        ViewGroup viewGroup = (ViewGroup) getParent();
        if (viewGroup != null) {
            viewGroup.removeView(this);
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    public boolean dispatchKeyEvent(KeyEvent keyEvent) {
        if (keyEvent.getKeyCode() == 4) {
            if (keyEvent.getAction() == 1 && !this.busy) {
                close();
            }
            return true;
        }
        return super.dispatchKeyEvent(keyEvent);
    }

    private TextView label(String str) {
        TextView tv = tv(str, 10.0f, -19641, true);
        tv.setLetterSpacing(0.2f);
        return tv;
    }

    private TextView tv(String str, float f, int i, boolean z) {
        TextView textView = new TextView(getContext());
        textView.setText(str);
        textView.setTextSize(1, f);
        textView.setTextColor(i);
        textView.setTypeface(z ? SocialArt.COND : SocialArt.COND_REG);
        return textView;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int px(float f) {
        return Math.round(f * this.d);
    }

    /* JADX INFO: Access modifiers changed from: private */
    final class StyleChip extends View {
        final int i;
        private final Paint p;
        private final TextPaint tp;

        StyleChip(Context context, int i) {
            super(context);
            this.p = new Paint(3);
            TextPaint textPaint = new TextPaint(1);
            this.tp = textPaint;
            this.i = i;
            setClickable(true);
            textPaint.setTypeface(SocialArt.COND);
            textPaint.setTextAlign(Paint.Align.CENTER);
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float f;
            float f2;
            boolean equals = AvatarForge.STYLES[this.i].equals(AvatarForge.this.style);
            float width = getWidth();
            float height = getHeight();
            RectF rectF = new RectF(AvatarForge.this.px(1.0f), AvatarForge.this.px(1.0f), width - AvatarForge.this.px(1.0f), height - AvatarForge.this.px(1.0f));
            this.p.setStyle(Paint.Style.FILL);
            this.p.setShader(new LinearGradient(0.0f, 0.0f, 0.0f, height, equals ? -867555832 : -1726738423, equals ? -300019452 : -871757818, Shader.TileMode.CLAMP));
            canvas.drawRoundRect(rectF, AvatarForge.this.px(6.0f), AvatarForge.this.px(6.0f), this.p);
            this.p.setShader(null);
            this.p.setStyle(Paint.Style.STROKE);
            this.p.setStrokeWidth(AvatarForge.this.px(equals ? 2.0f : 1.0f));
            this.p.setColor(equals ? -26041 : 1442814535);
            canvas.drawRoundRect(rectF, AvatarForge.this.px(6.0f), AvatarForge.this.px(6.0f), this.p);
            this.p.setStyle(Paint.Style.FILL);
            Bitmap bmp = "exo".equals(AvatarForge.STYLES[this.i]) ? LiveArt.bmp(getContext(), "it_armor") : SocialArt.patch(getContext(), AvatarForge.STYLES[this.i]);
            float f3 = height * 0.5f;
            if (bmp != null) {
                this.p.setAlpha(equals ? 255 : 170);
                float f4 = width / 2.0f;
                float f5 = f3 / 2.0f;
                f = 0.5f;
                f2 = 2.0f;
                canvas.drawBitmap(bmp, (Rect) null, new RectF(f4 - f5, AvatarForge.this.px(5.0f), f4 + f5, AvatarForge.this.px(5.0f) + f3), this.p);
                this.p.setAlpha(255);
            } else {
                f = 0.5f;
                f2 = 2.0f;
            }
            float f6 = AvatarForge.this.d * 11.0f;
            this.tp.setTextSize(f6);
            String str = AvatarForge.STYLE_NAMES[this.i];
            while (this.tp.measureText(str) > width - AvatarForge.this.px(6.0f) && f6 > AvatarForge.this.d * 7.0f) {
                f6 -= AvatarForge.this.d * f;
                this.tp.setTextSize(f6);
            }
            this.tp.setColor(equals ? -923953 : -5792634);
            canvas.drawText(str, width / f2, height - AvatarForge.this.px(7.0f), this.tp);
        }
    }

    private final class Easel extends View {
        private final Paint p;
        int portrait;
        private long revealed;
        private long started;
        private final TextPaint tp;

        Easel(Context context) {
            super(context);
            this.p = new Paint(3);
            TextPaint textPaint = new TextPaint(1);
            this.tp = textPaint;
            textPaint.setTypeface(SocialArt.COND);
            textPaint.setTextAlign(Paint.Align.CENTER);
        }

        void start() {
            this.started = SystemClock.uptimeMillis();
            this.revealed = 0L;
            invalidate();
        }

        void stop() {
            this.started = 0L;
            invalidate();
        }

        void reveal() {
            this.revealed = SystemClock.uptimeMillis();
            invalidate();
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            long j;
            float width = getWidth();
            float height = getHeight();
            float min = Math.min(width, height) * 0.96f;
            RectF rectF = new RectF((width - min) / 2.0f, (height - min) / 2.0f, (width + min) / 2.0f, (height + min) / 2.0f);
            long uptimeMillis = SystemClock.uptimeMillis();
            Paint paint = new Paint(1);
            float sin = (float) ((Math.sin(((uptimeMillis % 4000) / 4000.0f) * 3.141592653589793d * 2.0d) * 0.5d) + 0.5d);
            float f = min * 0.75f;
            paint.setShader(new RadialGradient(rectF.centerX(), rectF.centerY(), f, (((int) (((this.started > 0 ? 80 : 30) * sin) + 60.0f)) << 24) | (this.started > 0 ? 16757575 : 15909198), 0, Shader.TileMode.CLAMP));
            canvas.drawCircle(rectF.centerX(), rectF.centerY(), f, paint);
            float f2 = min * 0.07f;
            RectF rectF2 = new RectF(rectF.left + f2, rectF.top + f2, rectF.right - f2, rectF.bottom - f2);
            this.p.setColor(-15922681);
            canvas.drawRect(rectF2, this.p);
            if (this.started > 0) {
                float f3 = (uptimeMillis - r3) / 1000.0f;
                Paint paint2 = new Paint();
                for (int i = 0; i < 5; i++) {
                    float f4 = i;
                    paint2.setShader(new RadialGradient(rectF2.left + (rectF2.width() * ((((float) Math.sin((0.7f * f3) + (1.3f * f4))) * 0.35f) + 0.5f)), rectF2.top + (rectF2.height() * ((((float) Math.cos((f3 * 0.5f) + (f4 * 2.1f))) * 0.35f) + 0.5f)), rectF2.width() * 0.45f, 1090492999, 0, Shader.TileMode.CLAMP));
                    canvas.drawRect(rectF2, paint2);
                }
                j = 900;
                float height2 = rectF2.top + (rectF2.height() * ((f3 * 0.35f) % 1.0f));
                Paint paint3 = new Paint();
                paint3.setShader(new LinearGradient(0.0f, height2 - AvatarForge.this.px(30.0f), 0.0f, height2 + AvatarForge.this.px(4.0f), 16758394, -1426082182, Shader.TileMode.CLAMP));
                canvas.drawRect(rectF2.left, height2 - AvatarForge.this.px(30.0f), rectF2.right, height2 + AvatarForge.this.px(4.0f), paint3);
                this.tp.setColor(-923953);
                this.tp.setTextSize(AvatarForge.this.d * 15.0f);
                canvas.drawText("НЕЙРОСЕТЬ РИСУЕТ", rectF2.centerX(), rectF2.centerY() - AvatarForge.this.px(4.0f), this.tp);
                this.tp.setColor(-19641);
                this.tp.setTextSize(AvatarForge.this.d * 24.0f);
                canvas.drawText(((int) f3) + " с", rectF2.centerX(), rectF2.centerY() + AvatarForge.this.px(26.0f), this.tp);
            } else {
                j = 900;
                if (this.portrait > 0) {
                    Bitmap avatar = SocialArt.avatar(getContext(), this.portrait);
                    if (avatar != null) {
                        LiveArt.cover(canvas, avatar, rectF2, 0.3f, this.p);
                    }
                    long j2 = this.revealed;
                    if (j2 > 0 && uptimeMillis - j2 < 900) {
                        float f5 = 1.0f - ((uptimeMillis - j2) / 900.0f);
                        Paint paint4 = new Paint();
                        paint4.setColor((((int) (f5 * 230.0f)) << 24) | 16774102);
                        canvas.drawRect(rectF2, paint4);
                    }
                } else {
                    Bitmap avatar2 = SocialArt.avatar(getContext(), 3);
                    if (avatar2 != null) {
                        Paint paint5 = new Paint(2);
                        ColorMatrix colorMatrix = new ColorMatrix();
                        colorMatrix.setSaturation(0.0f);
                        paint5.setColorFilter(new ColorMatrixColorFilter(colorMatrix));
                        paint5.setAlpha((int) ((sin * 25.0f) + 45.0f));
                        LiveArt.cover(canvas, avatar2, rectF2, 0.3f, paint5);
                    }
                    Paint paint6 = new Paint();
                    paint6.setShader(new RadialGradient(rectF2.centerX(), rectF2.centerY(), rectF2.width() * 0.75f, 0, -301135353, Shader.TileMode.CLAMP));
                    canvas.drawRect(rectF2, paint6);
                    this.tp.setColor(-923953);
                    this.tp.setTextSize(AvatarForge.this.d * 14.0f);
                    canvas.drawText("Здесь появится", rectF2.centerX(), rectF2.bottom - (rectF2.height() * 0.2f), this.tp);
                    canvas.drawText("твой сталкер", rectF2.centerX(), (rectF2.bottom - (rectF2.height() * 0.2f)) + AvatarForge.this.px(18.0f), this.tp);
                }
            }
            Paint paint7 = new Paint();
            paint7.setShader(new LinearGradient(0.0f, rectF2.top, 0.0f, rectF2.bottom, 0, 1426063360, Shader.TileMode.CLAMP));
            canvas.drawRect(rectF2, paint7);
            Bitmap bmp = LiveArt.bmp(getContext(), "frame_gold");
            if (bmp != null) {
                canvas.drawBitmap(bmp, (Rect) null, rectF, this.p);
            }
            if (this.started <= 0) {
                long j3 = this.revealed;
                if (j3 <= 0 || uptimeMillis - j3 >= j) {
                    if (this.portrait == 0) {
                        postInvalidateDelayed(66L);
                        return;
                    }
                    return;
                }
            }
            postInvalidateDelayed(33L);
        }
    }
}
