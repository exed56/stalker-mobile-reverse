package ru.stalker.hub;

import android.app.Activity;
import android.app.Dialog;
import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.pm.PackageInfo;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Outline;
import android.graphics.Typeface;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.net.Uri;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.text.SpannableString;
import android.text.Spanned;
import android.text.method.LinkMovementMethod;
import android.text.style.ClickableSpan;
import android.text.style.URLSpan;
import android.text.util.Linkify;
import android.util.DisplayMetrics;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewOutlineProvider;
import android.view.Window;
import android.view.WindowInsets;
import android.view.WindowInsetsController;
import android.view.WindowManager;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import java.io.File;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Set;
import java.util.function.Consumer;
import org.json.JSONArray;
import org.json.JSONObject;
import ru.stalker.hub.HubActivity;
import ru.stalker.hub.HubNews;
import ru.stalker.hub.Markup;

/* loaded from: classes.dex */
public final class HubNews {
    private static final String CHANNEL = "news";
    static final String EXTRA = "hub_news";
    private static final int NOTIFICATION_BASE = 5100;
    static final String URL_API = "https://stalker-mobile.ru/api/broadcast";
    private static final Typeface COND = Typeface.create("sans-serif-condensed", 1);
    private static final Typeface COND_REG = Typeface.create("sans-serif-condensed", 0);
    private static final Set<Integer> shownThisLaunch = new HashSet();

    interface Actions {
        void app(String str);

        void url(String str);
    }

    static /* synthetic */ void lambda$show$7(View view) {
    }

    static final class Button {
        String text;
        String url;

        Button() {
        }
    }

    static final class Item {
        String body;
        final List<Button> buttons = new ArrayList();
        int id;
        Bitmap image;
        String imageUrl;
        String json;
        String kind;
        String rich;
        String show;
        String title;

        Item() {
        }
    }

    private HubNews() {
    }

    static List<Item> fetch(Context context, List<String> list) {
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        String str = "?v=" + enc(version(context)) + "&dev=" + enc(Build.MANUFACTURER + " " + Build.MODEL) + "&gpu=" + enc(App.common().getString("gpu_renderer", "")) + "&sdk=" + Build.VERSION.SDK_INT;
        Iterator<String> it = list.iterator();
        while (it.hasNext()) {
            String str2 = get(URL_API + str + "&g=" + enc(it.next()));
            if (str2 != null) {
                try {
                    JSONArray optJSONArray = new JSONObject(str2).optJSONArray("items");
                    for (int i = 0; optJSONArray != null && i < optJSONArray.length(); i++) {
                        Item parse = parse(optJSONArray.getJSONObject(i));
                        if (parse != null && !linkedHashMap.containsKey(Integer.valueOf(parse.id))) {
                            linkedHashMap.put(Integer.valueOf(parse.id), parse);
                        }
                    }
                } catch (Exception unused) {
                }
            }
        }
        ArrayList arrayList = new ArrayList(linkedHashMap.values());
        Collections.sort(arrayList, new Comparator() { // from class: ru.stalker.hub.HubNews$$ExternalSyntheticLambda6
            @Override // java.util.Comparator
            public final int compare(Object obj, Object obj2) {
                int compare;
                compare = Integer.compare(((HubNews.Item) obj2).id, ((HubNews.Item) obj).id);
                return compare;
            }
        });
        return arrayList;
    }

    static Item parse(JSONObject jSONObject) {
        Item item = new Item();
        item.id = jSONObject.optInt("id", -1);
        if (item.id < 0) {
            return null;
        }
        item.kind = jSONObject.optString("kind", "dialog");
        item.show = jSONObject.optString("show", "once");
        item.title = jSONObject.optString("title", "");
        item.body = jSONObject.optString("body", "");
        item.rich = jSONObject.optString("rich", "");
        item.imageUrl = jSONObject.optString("image_url", "");
        if ("null".equals(item.imageUrl)) {
            item.imageUrl = "";
        }
        JSONArray optJSONArray = jSONObject.optJSONArray("buttons");
        for (int i = 0; optJSONArray != null && i < optJSONArray.length() && item.buttons.size() < 3; i++) {
            JSONObject optJSONObject = optJSONArray.optJSONObject(i);
            if (optJSONObject != null) {
                Button button = new Button();
                button.text = optJSONObject.optString("text", "");
                button.url = optJSONObject.optString("url", "");
                if (!button.text.isEmpty()) {
                    item.buttons.add(button);
                }
            }
        }
        item.json = jSONObject.toString();
        return item;
    }

    static void fetchAsync(Context context, final List<String> list, final Consumer<List<Item>> consumer) {
        final Context applicationContext = context.getApplicationContext();
        final Handler handler = new Handler(Looper.getMainLooper());
        new Thread(new Runnable() { // from class: ru.stalker.hub.HubNews$$ExternalSyntheticLambda7
            @Override // java.lang.Runnable
            public final void run() {
                HubNews.lambda$fetchAsync$2(applicationContext, list, handler, consumer);
            }
        }, "hub-news").start();
    }

    static /* synthetic */ void lambda$fetchAsync$2(Context context, List list, Handler handler, final Consumer consumer) {
        final List<Item> fetch = fetch(context, list);
        for (Item item : fetch) {
            if (!item.imageUrl.isEmpty() && isWindow(item) && isDue(item)) {
                item.image = loadImage(item.imageUrl);
            }
        }
        handler.post(new Runnable() { // from class: ru.stalker.hub.HubNews$$ExternalSyntheticLambda9
            @Override // java.lang.Runnable
            public final void run() {
                consumer.accept(fetch);
            }
        });
    }

    static void loadImageInto(Item item) {
        if (item.imageUrl.isEmpty() || item.image != null) {
            return;
        }
        item.image = loadImage(item.imageUrl);
    }

    static boolean isWindow(Item item) {
        return "dialog".equals(item.kind) || "important".equals(item.kind);
    }

    private static SharedPreferences prefs() {
        return App.common();
    }

    static boolean isDue(Item item) {
        String str = item.show;
        str.hashCode();
        if (str.equals("every_launch")) {
            return !shownThisLaunch.contains(Integer.valueOf(item.id));
        }
        if (str.equals("until_clicked")) {
            SharedPreferences prefs = prefs();
            int i = item.id;
            StringBuilder sb = new StringBuilder("bc_clicked_");
            sb.append(i);
            return (prefs.getBoolean(sb.toString(), false) || shownThisLaunch.contains(Integer.valueOf(item.id))) ? false : true;
        }
        SharedPreferences prefs2 = prefs();
        int i2 = item.id;
        return !prefs2.getBoolean("bc_seen_" + i2, false);
    }

    static void markShown(Item item) {
        Set<Integer> set = shownThisLaunch;
        boolean contains = set.contains(Integer.valueOf(item.id));
        set.add(Integer.valueOf(item.id));
        prefs().edit().putBoolean("bc_seen_" + item.id, true).apply();
        if (contains) {
            return;
        }
        report(item.id, "shown");
    }

    static void markClicked(Item item, boolean z) {
        prefs().edit().putBoolean("bc_clicked_" + item.id, true).apply();
        if (z) {
            report(item.id, "clicked");
        }
    }

    public static void notifyPending(Context context) {
        notifyItems(context, fetch(context, playerGames(context, null)));
    }

    static List<Item> notifyItems(Context context, List<Item> list) {
        Intent addFlags;
        ArrayList arrayList = new ArrayList();
        NotificationManager notificationManager = (NotificationManager) context.getSystemService("notification");
        for (Item item : list) {
            if ("notification".equals(item.kind)) {
                if (!prefs().getBoolean("bc_notified_" + item.id, false)) {
                    if (notificationManager == null || !notificationManager.areNotificationsEnabled()) {
                        arrayList.add(item);
                    } else {
                        NotificationChannel notificationChannel = new NotificationChannel(CHANNEL, "Новости", 3);
                        notificationChannel.setDescription("Сообщения от разработчика Stalker Mobile");
                        notificationManager.createNotificationChannel(notificationChannel);
                        String str = item.buttons.isEmpty() ? null : item.buttons.get(0).url;
                        if (str != null && (str.startsWith("https://") || str.startsWith("http://"))) {
                            addFlags = new Intent("android.intent.action.VIEW", Uri.parse(str));
                        } else {
                            addFlags = new Intent(context, (Class<?>) HubActivity.class).putExtra(EXTRA, item.json).addFlags(603979776);
                        }
                        addFlags.addFlags(268435456);
                        PendingIntent activity = PendingIntent.getActivity(context, item.id + NOTIFICATION_BASE, addFlags, 201326592);
                        Notification.Builder builder = new Notification.Builder(context, CHANNEL);
                        builder.setSmallIcon(ru.stalker.soc.R.drawable.ic_stat_stalker).setColor(-1531078);
                        Bitmap appIconBitmap = appIconBitmap(context);
                        if (appIconBitmap != null) {
                            builder.setLargeIcon(appIconBitmap);
                        }
                        String plain = plain(item.body);
                        builder.setContentTitle(item.title.isEmpty() ? "S.T.A.L.K.E.R" : plain(item.title)).setContentText(firstLine(plain)).setStyle(new Notification.BigTextStyle().bigText(plain)).setContentIntent(activity).setAutoCancel(true);
                        try {
                            notificationManager.notify(item.id + NOTIFICATION_BASE, builder.build());
                            prefs().edit().putBoolean("bc_notified_" + item.id, true).apply();
                            report(item.id, "shown");
                        } catch (SecurityException unused) {
                            arrayList.add(item);
                        }
                    }
                }
            }
        }
        return arrayList;
    }

    static void markNotified(Item item) {
        prefs().edit().putBoolean("bc_notified_" + item.id, true).apply();
    }

    static List<String> playerGames(Context context, String str) {
        String string;
        ArrayList arrayList = new ArrayList();
        for (HubActivity.Game game : HubActivity.GAMES) {
            if (!game.localOnly() && (string = context.getSharedPreferences(game.prefs, 4).getString("game_dir", null)) != null && new File(string).isDirectory()) {
                arrayList.add(game.id);
            }
        }
        if (str != null && !HubActivity.gameOf(str).localOnly() && !arrayList.contains(str)) {
            arrayList.add(str);
        }
        if (arrayList.isEmpty()) {
            arrayList.add("soc");
        }
        return arrayList;
    }

    static Dialog show(Activity activity, final Item item, int i, final float f, final Actions actions) {
        String str;
        int i2;
        int i3;
        ViewGroup.LayoutParams layoutParams;
        int i4;
        final boolean equals = "important".equals(item.kind);
        final Dialog dialog = new Dialog(activity);
        dialog.requestWindowFeature(1);
        dialog.setCancelable(!equals);
        dialog.setCanceledOnTouchOutside(!equals);
        DisplayMetrics displayMetrics = activity.getResources().getDisplayMetrics();
        boolean z = activity.getResources().getConfiguration().orientation == 2;
        int i5 = displayMetrics.widthPixels;
        int i6 = displayMetrics.heightPixels;
        int min = Math.min(i5 - px(f, 40.0f), px(f, (item.image == null || !z) ? 520.0f : 720.0f));
        float f2 = i6;
        int i7 = (int) (0.9f * f2);
        LinearLayout linearLayout = new LinearLayout(activity);
        linearLayout.setOrientation((!z || item.image == null) ? 1 : 0);
        GradientDrawable gradientDrawable = new GradientDrawable(GradientDrawable.Orientation.TOP_BOTTOM, new int[]{-14803945, -15922166});
        gradientDrawable.setCornerRadius(px(f, 14.0f));
        gradientDrawable.setStroke(Math.max(1, px(f, 1.2f)), (i & 16777215) | (-1442840576));
        linearLayout.setBackground(gradientDrawable);
        linearLayout.setClipToOutline(true);
        linearLayout.setOutlineProvider(new ViewOutlineProvider() { // from class: ru.stalker.hub.HubNews.1
            @Override // android.view.ViewOutlineProvider
            public void getOutline(View view, Outline outline) {
                outline.setRoundRect(0, 0, view.getWidth(), view.getHeight(), HubNews.px(f, 14.0f));
            }
        });
        if (item.image != null) {
            ImageView imageView = new ImageView(activity);
            imageView.setImageBitmap(item.image);
            imageView.setScaleType(ImageView.ScaleType.FIT_CENTER);
            imageView.setAdjustViewBounds(true);
            imageView.setBackgroundColor(-16777216);
            float height = item.image.getHeight() / Math.max(1, item.image.getWidth());
            if (z) {
                int i8 = (int) (min * 0.56f);
                LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(i8, Math.min((int) (i8 * height), i7));
                layoutParams2.gravity = 16;
                linearLayout.addView(imageView, layoutParams2);
            } else {
                linearLayout.addView(imageView, new LinearLayout.LayoutParams(-1, Math.min((int) (min * height), (int) (i7 * 0.45f))));
            }
        }
        LinearLayout linearLayout2 = new LinearLayout(activity);
        linearLayout2.setOrientation(1);
        linearLayout2.setPadding(px(f, 18.0f), px(f, 14.0f), px(f, 18.0f), px(f, 14.0f));
        TextView textView = new TextView(activity);
        if (equals) {
            str = "ВАЖНО";
        } else {
            str = "notification".equals(item.kind) ? "СООБЩЕНИЕ" : "НОВОСТЬ";
        }
        textView.setText(str);
        Typeface typeface = COND;
        textView.setTypeface(typeface);
        textView.setTextSize(0, px(f, 10.5f));
        textView.setLetterSpacing(0.12f);
        textView.setTextColor(equals ? -1 : -15395825);
        textView.setPadding(px(f, 8.0f), px(f, 2.0f), px(f, 8.0f), px(f, 2.0f));
        GradientDrawable gradientDrawable2 = new GradientDrawable();
        gradientDrawable2.setCornerRadius(px(f, 4.0f));
        gradientDrawable2.setColor(equals ? -1748163 : -868018);
        textView.setBackground(gradientDrawable2);
        LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-2, -2);
        layoutParams3.bottomMargin = px(f, 8.0f);
        linearLayout2.addView(textView, layoutParams3);
        if (!item.title.isEmpty()) {
            TextView textView2 = new TextView(activity);
            textView2.setText(item.title);
            textView2.setTypeface(typeface);
            textView2.setTextSize(0, px(f, 21.0f));
            textView2.setTextColor(-792634);
            textView2.setShadowLayer(px(f, 3.0f), 0.0f, px(f, 1.0f), -16777216);
            linearLayout2.addView(textView2, new LinearLayout.LayoutParams(-1, -2));
        }
        if (item.body.isEmpty() && item.rich.isEmpty()) {
            i2 = 0;
        } else {
            TextView textView3 = new TextView(activity);
            CharSequence render = item.rich.isEmpty() ? item.body : Markup.render(item.rich, i, f, new Markup.Link() { // from class: ru.stalker.hub.HubNews$$ExternalSyntheticLambda0
                @Override // ru.stalker.hub.Markup.Link
                public final void open(String str2) {
                    HubNews.lambda$show$3(dialog, item, actions, str2);
                }
            });
            textView3.setTypeface(COND_REG);
            textView3.setTextSize(0, px(f, 14.5f));
            textView3.setTextColor(-2566968);
            textView3.setLineSpacing(0.0f, 1.12f);
            textView3.setLinkTextColor(i);
            SpannableString spannableString = new SpannableString(render);
            Linkify.addLinks(spannableString, 1);
            if (render instanceof Spanned) {
                Spanned spanned = (Spanned) render;
                Object[] spans = spanned.getSpans(0, render.length(), ClickableSpan.class);
                int length = spans.length;
                int i9 = 0;
                while (i9 < length) {
                    Object obj = spans[i9];
                    int i10 = length;
                    Object[] objArr = spans;
                    URLSpan[] uRLSpanArr = (URLSpan[]) spannableString.getSpans(spanned.getSpanStart(obj), spanned.getSpanEnd(obj), URLSpan.class);
                    int length2 = uRLSpanArr.length;
                    int i11 = 0;
                    while (i11 < length2) {
                        URLSpan[] uRLSpanArr2 = uRLSpanArr;
                        spannableString.removeSpan(uRLSpanArr2[i11]);
                        i11++;
                        uRLSpanArr = uRLSpanArr2;
                    }
                    i9++;
                    length = i10;
                    spans = objArr;
                }
            }
            textView3.setText(spannableString);
            textView3.setMovementMethod(LinkMovementMethod.getInstance());
            ScrollView scrollView = new ScrollView(activity);
            i2 = 0;
            scrollView.setVerticalScrollBarEnabled(false);
            scrollView.addView(textView3);
            LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(-1, 0, 1.0f);
            layoutParams4.topMargin = px(f, 8.0f);
            linearLayout2.addView(scrollView, layoutParams4);
        }
        LinearLayout linearLayout3 = new LinearLayout(activity);
        linearLayout3.setOrientation(i2);
        linearLayout3.setGravity(8388629);
        ArrayList arrayList = new ArrayList(item.buttons);
        if (arrayList.isEmpty()) {
            Button button = new Button();
            button.text = equals ? "Понятно" : "Закрыть";
            button.url = "";
            arrayList.add(button);
        }
        int size = arrayList.size() - 1;
        while (size >= 0) {
            final Button button2 = (Button) arrayList.get(size);
            TextView textView4 = new TextView(activity);
            textView4.setText(button2.text.toUpperCase(Locale.ROOT));
            textView4.setTypeface(COND);
            textView4.setTextSize(0, px(f, 13.5f));
            textView4.setLetterSpacing(0.06f);
            textView4.setGravity(17);
            ArrayList arrayList2 = arrayList;
            textView4.setPadding(px(f, 16.0f), 0, px(f, 16.0f), 0);
            textView4.setMinWidth(px(f, 96.0f));
            GradientDrawable gradientDrawable3 = new GradientDrawable();
            gradientDrawable3.setCornerRadius(px(f, 8.0f));
            if (size == 0) {
                gradientDrawable3.setColor(i);
                textView4.setTextColor(-15593203);
            } else {
                gradientDrawable3.setColor(587202559);
                gradientDrawable3.setStroke(Math.max(1, px(f, 1.0f)), 1728053247);
                textView4.setTextColor(-987936);
            }
            textView4.setBackground(gradientDrawable3);
            textView4.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.hub.HubNews$$ExternalSyntheticLambda1
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    HubNews.lambda$show$4(dialog, button2, item, actions, view);
                }
            });
            LinearLayout.LayoutParams layoutParams5 = new LinearLayout.LayoutParams(-2, px(f, 38.0f));
            layoutParams5.leftMargin = px(f, 8.0f);
            linearLayout3.addView(textView4, 0, layoutParams5);
            size--;
            arrayList = arrayList2;
        }
        LinearLayout.LayoutParams layoutParams6 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams6.topMargin = px(f, 12.0f);
        linearLayout2.addView(linearLayout3, layoutParams6);
        boolean z2 = linearLayout.getOrientation() == 0;
        if (z2) {
            linearLayout2.setMinimumHeight(linearLayout.getChildAt(0).getLayoutParams().height);
        }
        if (z2) {
            i3 = -2;
            layoutParams = new LinearLayout.LayoutParams(0, -2, 1.0f);
            i4 = -1;
        } else {
            i3 = -2;
            i4 = -1;
            layoutParams = new LinearLayout.LayoutParams(-1, -2);
        }
        linearLayout.addView(linearLayout2, layoutParams);
        final FrameLayout frameLayout = new FrameLayout(activity);
        frameLayout.addView(linearLayout, new FrameLayout.LayoutParams(i4, i3));
        if (!equals) {
            TextView textView5 = new TextView(activity);
            textView5.setText("✕");
            textView5.setTextSize(0, px(f, 14.0f));
            textView5.setTextColor(-987936);
            textView5.setGravity(17);
            GradientDrawable gradientDrawable4 = new GradientDrawable();
            gradientDrawable4.setShape(1);
            gradientDrawable4.setColor(-872415232);
            gradientDrawable4.setStroke(Math.max(1, px(f, 1.0f)), 1728053247);
            textView5.setBackground(gradientDrawable4);
            textView5.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.hub.HubNews$$ExternalSyntheticLambda2
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    HubNews.lambda$show$5(HubNews.Item.this, dialog, view);
                }
            });
            FrameLayout.LayoutParams layoutParams7 = new FrameLayout.LayoutParams(px(f, 28.0f), px(f, 28.0f), 8388661);
            layoutParams7.topMargin = px(f, 7.0f);
            layoutParams7.rightMargin = px(f, 7.0f);
            frameLayout.addView(textView5, layoutParams7);
        }
        FrameLayout frameLayout2 = new FrameLayout(activity);
        int i12 = (int) (f2 * 0.05f);
        frameLayout2.setPadding(0, i12, 0, i12);
        frameLayout2.addView(frameLayout, new FrameLayout.LayoutParams(min, -2, 17));
        frameLayout2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.hub.HubNews$$ExternalSyntheticLambda3
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                HubNews.lambda$show$6(equals, item, dialog, view);
            }
        });
        frameLayout.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.hub.HubNews$$ExternalSyntheticLambda4
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                HubNews.lambda$show$7(view);
            }
        });
        dialog.setContentView(frameLayout2);
        final Window window = dialog.getWindow();
        if (window != null) {
            window.setBackgroundDrawable(new ColorDrawable(0));
            window.setLayout(-1, -1);
            window.addFlags(2);
            window.setDimAmount(0.72f);
            window.setFlags(8, 8);
        }
        frameLayout.setAlpha(0.0f);
        frameLayout.setScaleX(0.94f);
        frameLayout.setScaleY(0.94f);
        if (window != null) {
            hideBars(window);
        }
        dialog.setOnShowListener(new DialogInterface.OnShowListener() { // from class: ru.stalker.hub.HubNews$$ExternalSyntheticLambda5
            @Override // android.content.DialogInterface.OnShowListener
            public final void onShow(DialogInterface dialogInterface) {
                HubNews.lambda$show$8(window, frameLayout, dialogInterface);
            }
        });
        dialog.show();
        markShown(item);
        return dialog;
    }

    static /* synthetic */ void lambda$show$3(Dialog dialog, Item item, Actions actions, String str) {
        dialog.dismiss();
        markClicked(item, true);
        if (str.startsWith("app:")) {
            actions.app(str.substring(4));
        } else {
            actions.url(str);
        }
    }

    static /* synthetic */ void lambda$show$4(Dialog dialog, Button button, Item item, Actions actions, View view) {
        dialog.dismiss();
        String trim = button.url == null ? "" : button.url.trim();
        boolean isEmpty = trim.isEmpty();
        markClicked(item, !isEmpty);
        if (trim.startsWith("app:")) {
            actions.app(trim.substring(4));
        } else {
            if (isEmpty) {
                return;
            }
            actions.url(trim);
        }
    }

    static /* synthetic */ void lambda$show$5(Item item, Dialog dialog, View view) {
        markClicked(item, false);
        dialog.dismiss();
    }

    static /* synthetic */ void lambda$show$6(boolean z, Item item, Dialog dialog, View view) {
        if (z) {
            return;
        }
        markClicked(item, false);
        dialog.dismiss();
    }

    static /* synthetic */ void lambda$show$8(Window window, FrameLayout frameLayout, DialogInterface dialogInterface) {
        if (window != null) {
            hideBars(window);
            window.clearFlags(8);
        }
        frameLayout.animate().alpha(1.0f).scaleX(1.0f).scaleY(1.0f).setDuration(220L).start();
    }

    private static void hideBars(Window window) {
        window.addFlags(1024);
        if (Build.VERSION.SDK_INT >= 28) {
            WindowManager.LayoutParams attributes = window.getAttributes();
            attributes.layoutInDisplayCutoutMode = Build.VERSION.SDK_INT >= 30 ? 3 : 1;
            window.setAttributes(attributes);
        }
        if (Build.VERSION.SDK_INT >= 30) {
            window.setDecorFitsSystemWindows(false);
            WindowInsetsController insetsController = window.getInsetsController();
            if (insetsController != null) {
                insetsController.hide(WindowInsets.Type.statusBars() | WindowInsets.Type.navigationBars());
                insetsController.setSystemBarsBehavior(2);
                return;
            }
            return;
        }
        window.getDecorView().setSystemUiVisibility(5894);
    }

    static void report(final int i, final String str) {
        new Thread(new Runnable() { // from class: ru.stalker.hub.HubNews$$ExternalSyntheticLambda8
            @Override // java.lang.Runnable
            public final void run() {
                HubNews.lambda$report$9(i, str);
            }
        }, "hub-news-report").start();
    }

    static /* synthetic */ void lambda$report$9(int i, String str) {
        HttpURLConnection httpURLConnection = null;
        try {
            httpURLConnection = Channel.open(URL_API);
            httpURLConnection.setConnectTimeout(8000);
            httpURLConnection.setReadTimeout(8000);
            httpURLConnection.setRequestMethod("POST");
            httpURLConnection.setDoOutput(true);
            httpURLConnection.setRequestProperty("Content-Type", "application/json");
            byte[] bytes = ("{\"id\":" + i + ",\"event\":\"" + str + "\"}").getBytes(StandardCharsets.UTF_8);
            OutputStream outputStream = httpURLConnection.getOutputStream();
            try {
                outputStream.write(bytes);
                if (outputStream != null) {
                    outputStream.close();
                }
                httpURLConnection.getResponseCode();
                if (httpURLConnection != null) {
                    httpURLConnection.disconnect();
                }
            } finally {
            }
        } catch (Exception unused) {
            if (httpURLConnection != null) {
                httpURLConnection.disconnect();
            }
        } catch (Throwable th) {
            if (httpURLConnection != null) {
                httpURLConnection.disconnect();
            }
            throw th;
        }
    }

    private static String version(Context context) {
        try {
            PackageInfo packageInfo = context.getPackageManager().getPackageInfo(context.getPackageName(), 0);
            return packageInfo.versionName == null ? "" : packageInfo.versionName;
        } catch (Exception unused) {
            return "";
        }
    }

    static String plain(String str) {
        if (str == null) {
            return "";
        }
        return str.replace("**", "").replace("__", "").replace("`", "").replaceAll("(?m)^#{1,6}\\s*", "").replaceAll("\\[([^\\]]+)\\]\\([^)]*\\)", "$1").trim();
    }

    private static String firstLine(String str) {
        if (str == null) {
            return "";
        }
        int indexOf = str.indexOf(10);
        return indexOf < 0 ? str : str.substring(0, indexOf);
    }

    private static Bitmap appIconBitmap(Context context) {
        try {
            Drawable applicationIcon = context.getPackageManager().getApplicationIcon(context.getApplicationInfo());
            int round = Math.round(context.getResources().getDisplayMetrics().density * 64.0f);
            Bitmap createBitmap = Bitmap.createBitmap(round, round, Bitmap.Config.ARGB_8888);
            Canvas canvas = new Canvas(createBitmap);
            applicationIcon.setBounds(0, 0, round, round);
            applicationIcon.draw(canvas);
            return createBitmap;
        } catch (Throwable unused) {
            return null;
        }
    }

    private static String get(String str) {
        Throwable th;
        HttpURLConnection httpURLConnection;
        String str2 = null;
        try {
            httpURLConnection = Channel.open(str);
            try {
                httpURLConnection.setConnectTimeout(10000);
                httpURLConnection.setReadTimeout(15000);
                if (httpURLConnection.getResponseCode() != 200) {
                    if (httpURLConnection != null) {
                        httpURLConnection.disconnect();
                    }
                    return null;
                }
                byte[] readBytes = readBytes(httpURLConnection.getInputStream(), 1048576);
                if (readBytes != null) {
                    str2 = new String(readBytes, StandardCharsets.UTF_8);
                }
                if (httpURLConnection != null) {
                    httpURLConnection.disconnect();
                }
                return str2;
            } catch (Exception unused) {
                if (httpURLConnection != null) {
                    httpURLConnection.disconnect();
                }
                return null;
            } catch (Throwable th2) {
                th = th2;
                if (httpURLConnection != null) {
                    httpURLConnection.disconnect();
                }
                throw th;
            }
        } catch (Exception unused2) {
            httpURLConnection = null;
        } catch (Throwable th3) {
            th = th3;
            httpURLConnection = null;
        }
    }

    private static Bitmap loadImage(String str) {
        HttpURLConnection httpURLConnection;
        if (!str.startsWith("https://") && !str.startsWith("http://")) {
            return null;
        }
        try {
            httpURLConnection = Channel.open(str);
            try {
                httpURLConnection.setConnectTimeout(8000);
                httpURLConnection.setReadTimeout(12000);
                if (httpURLConnection.getResponseCode() != 200) {
                    if (httpURLConnection != null) {
                        httpURLConnection.disconnect();
                    }
                    return null;
                }
                byte[] readBytes = readBytes(httpURLConnection.getInputStream(), 6291456);
                if (readBytes == null) {
                    if (httpURLConnection != null) {
                        httpURLConnection.disconnect();
                    }
                    return null;
                }
                BitmapFactory.Options options = new BitmapFactory.Options();
                int i = 1;
                options.inJustDecodeBounds = true;
                BitmapFactory.decodeByteArray(readBytes, 0, readBytes.length, options);
                while (true) {
                    if (options.outWidth / i <= 1600 && options.outHeight / i <= 1600) {
                        break;
                    }
                    i *= 2;
                }
                BitmapFactory.Options options2 = new BitmapFactory.Options();
                options2.inSampleSize = i;
                Bitmap decodeByteArray = BitmapFactory.decodeByteArray(readBytes, 0, readBytes.length, options2);
                if (httpURLConnection != null) {
                    httpURLConnection.disconnect();
                }
                return decodeByteArray;
            } catch (Throwable unused) {
                if (httpURLConnection != null) {
                    httpURLConnection.disconnect();
                }
                return null;
            }
        } catch (Throwable unused2) {
            httpURLConnection = null;
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:19:0x0022, code lost:
    
        r6 = r0.toByteArray();
     */
    /* JADX WARN: Code restructure failed: missing block: B:20:0x0026, code lost:
    
        r0.close();
     */
    /* JADX WARN: Code restructure failed: missing block: B:21:0x0029, code lost:
    
        if (r5 == null) goto L19;
     */
    /* JADX WARN: Code restructure failed: missing block: B:22:0x002b, code lost:
    
        r5.close();
     */
    /* JADX WARN: Code restructure failed: missing block: B:23:0x002e, code lost:
    
        return r6;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private static byte[] readBytes(java.io.InputStream r5, int r6) throws java.io.IOException {
        /*
            java.io.ByteArrayOutputStream r0 = new java.io.ByteArrayOutputStream     // Catch: java.lang.Throwable -> L39
            r0.<init>()     // Catch: java.lang.Throwable -> L39
            r1 = 16384(0x4000, float:2.2959E-41)
            byte[] r1 = new byte[r1]     // Catch: java.lang.Throwable -> L2f
            r2 = 0
            r3 = r2
        Lb:
            int r4 = r5.read(r1)     // Catch: java.lang.Throwable -> L2f
            if (r4 <= 0) goto L22
            int r3 = r3 + r4
            if (r3 <= r6) goto L1e
            r0.close()     // Catch: java.lang.Throwable -> L39
            r6 = 0
            if (r5 == 0) goto L1d
            r5.close()
        L1d:
            return r6
        L1e:
            r0.write(r1, r2, r4)     // Catch: java.lang.Throwable -> L2f
            goto Lb
        L22:
            byte[] r6 = r0.toByteArray()     // Catch: java.lang.Throwable -> L2f
            r0.close()     // Catch: java.lang.Throwable -> L39
            if (r5 == 0) goto L2e
            r5.close()
        L2e:
            return r6
        L2f:
            r6 = move-exception
            r0.close()     // Catch: java.lang.Throwable -> L34
            goto L38
        L34:
            r0 = move-exception
            r6.addSuppressed(r0)     // Catch: java.lang.Throwable -> L39
        L38:
            throw r6     // Catch: java.lang.Throwable -> L39
        L39:
            r6 = move-exception
            if (r5 == 0) goto L44
            r5.close()     // Catch: java.lang.Throwable -> L40
            goto L44
        L40:
            r5 = move-exception
            r6.addSuppressed(r5)
        L44:
            throw r6
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.hub.HubNews.readBytes(java.io.InputStream, int):byte[]");
    }

    private static String enc(String str) {
        if (str == null) {
            str = "";
        }
        try {
            return URLEncoder.encode(str, "UTF-8");
        } catch (Exception unused) {
            return "";
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static int px(float f, float f2) {
        return Math.round(f2 * f);
    }
}
