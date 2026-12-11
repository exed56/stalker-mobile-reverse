package ru.stalker.hub;

import android.app.Activity;
import android.app.Application;
import android.content.Context;
import android.media.AudioAttributes;
import android.media.AudioManager;
import android.media.MediaPlayer;
import android.media.SoundPool;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.util.Log;
import android.view.MotionEvent;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import android.view.Window;
import android.view.accessibility.AccessibilityEvent;
import android.view.inspector.WindowInspector;
import android.widget.AdapterView;
import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Proxy;
import java.util.Collections;
import java.util.HashSet;
import java.util.Set;
import java.util.WeakHashMap;
import android.graphics.drawable.GradientDrawable;
import android.text.TextUtils;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import java.lang.reflect.Field;
import java.lang.reflect.Method;

/**
 * Новая раскладка главного хаба. Заменяет HubActivity.buildContent() (см. patch_hub_smali.py).
 *
 *   ┌──────────┬──────────────────────────────────────────┐
 *   │ логотип  │                         онлайн     связь │
 *   │ игра 1   │                                          │
 *   │ игра 2   │                                          │
 *   │ …        │ название, описание                       │
 *   │ игра 6   │ [ Играть ]  статус · журнал              │
 *   │          │ [ сеть | магазин | моды | … настройки ]  │
 *   └──────────┴──────────────────────────────────────────┘
 *
 * Логика (выбор игры, онлайн) осталась в HubActivity: она ждёт свои поля,
 * поэтому здесь все они заполняются заново.
 */
final class HubScreen {
    private final HubActivity hub;

    private HubScreen(HubActivity hub) {
        this.hub = hub;
    }

    static View build(HubActivity hub) {
        return new HubScreen(hub).root();
    }

    private View root() {
        LinearLayout root = row();
        root.setGravity(48);
        root.setPadding(num("cutL") + u(12), u(12), num("cutR") + u(14), u(12));
        root.setClipChildren(false);
        root.setClipToPadding(false);
        root.addView(rail(), new LinearLayout.LayoutParams(u(214), -1));

        LinearLayout main = column();
        main.setClipChildren(false);
        main.addView(topBar(), new LinearLayout.LayoutParams(-1, u(46)));
        main.addView(stage(), new LinearLayout.LayoutParams(-1, 0, 1.0f));
        main.addView(dock(), new LinearLayout.LayoutParams(-1, u(64)));
        LinearLayout.LayoutParams mainLp = new LinearLayout.LayoutParams(0, -1, 1.0f);
        mainLp.leftMargin = u(18);
        root.addView(main, mainLp);

        // кнопок соцсетей, Гугла и сайта нет; поле links пустое, потому что select() меняет его видимость
        set("links", new View(hub));
        set("google", null);
        call("applyReserve", new Class<?>[0]);
        return root;
    }

    // ------------------------------------------------------------ список игр

    private View rail() {
        LinearLayout rail = column();
        rail.setPadding(u(7), u(10), u(7), u(7));
        rail.setBackground(panel(HubTheme.CARD, 20));

        ImageView logo = new ImageView(hub);
        logo.setImageResource(ru.stalker.soc.R.drawable.hub_logo);
        logo.setScaleType(ImageView.ScaleType.FIT_START);
        LinearLayout.LayoutParams logoLp = new LinearLayout.LayoutParams(-1, u(28));
        logoLp.leftMargin = u(8);
        logoLp.bottomMargin = u(8);
        rail.addView(logo, logoLp);

        HubTile[] tiles = (HubTile[]) get("tiles");
        for (int i = 0; i < tiles.length; i++) {
            final int index = i;
            HubTile tile = new HubTile(hub, hub, HubActivity.GAMES[i]);
            tile.setOnClickListener(v -> {
                if (index != num("sel")) {
                    call("select", new Class<?>[]{int.class, boolean.class}, index, true);
                }
            });
            tiles[i] = tile;
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(-1, 0, 1.0f);
            lp.topMargin = i == 0 ? 0 : u(3);
            rail.addView(tile, lp);
        }
        return rail;
    }

    // ------------------------------------------------------------ верхняя строка

    private View topBar() {
        LinearLayout bar = row();
        bar.setClipChildren(false);

        bar.addView(new View(hub), new LinearLayout.LayoutParams(0, 1, 1.0f));

        FrameLayout community = new FrameLayout(hub);
        community.setClipChildren(false);
        community.addView(onlineChip(), new FrameLayout.LayoutParams(-2, -1));
        PromoBadge social = new PromoBadge(hub, HubBridge.scale(hub));
        set("socialBadge", social);
        FrameLayout.LayoutParams badgeLp = new FrameLayout.LayoutParams(-2, -2, 8388661);
        badgeLp.topMargin = -u(8);
        community.addView(social, badgeLp);
        set("community", community);
        bar.addView(community, new LinearLayout.LayoutParams(-2, -1));

        LinearLayout.LayoutParams netLp = new LinearLayout.LayoutParams(-2, -1);
        netLp.leftMargin = u(8);
        bar.addView(netChip(), netLp);
        return bar;
    }

    private View onlineChip() {
        LinearLayout chip = row();
        chip.setPadding(u(8), 0, u(14), 0);
        chip.setBackground(panel(HubTheme.CARD, 23));

        HubRadar radar = new HubRadar(hub, hub);
        set("radar", radar);
        chip.addView(radar, new LinearLayout.LayoutParams(u(32), u(32)));

        TextView number = text(19.0f, HubTheme.PRIMARY, true);
        number.setText("—");
        set("onlineNum", number);
        chip.addView(number, margin(9));

        TextView caption = text(10.5f, HubTheme.ON_SURFACE_VAR, false);
        caption.setMaxLines(2);
        set("onlineCap", caption);
        chip.addView(caption, margin(7));

        TextView day = text(10.5f, HubTheme.ON_SURFACE, true);
        day.setSingleLine(true);
        set("onlineDay", day);
        chip.addView(day, margin(12));

        chip.setOnClickListener(v -> open("social"));
        return chip;
    }

    private View netChip() {
        LinearLayout chip = row();
        chip.setPadding(u(14), 0, u(14), 0);
        chip.setBackground(panel(HubTheme.CARD, 23));

        HubSignalBars bars = new HubSignalBars(hub, hub);
        set("netIcon", bars);
        chip.addView(bars, new LinearLayout.LayoutParams(u(18), u(16)));

        TextView state = text(11.5f, HubTheme.ON_SURFACE, true);
        state.setSingleLine(true);
        set("netState", state);
        chip.addView(state, margin(8));

        chip.setOnClickListener(v -> call("showReserve", new Class<?>[0]));
        return chip;
    }

    // ------------------------------------------------------------ выбранная игра

    private View stage() {
        LinearLayout stage = column();
        stage.setGravity(80);
        stage.setPadding(u(4), 0, 0, u(10));
        stage.setClipChildren(false);

        // панель новостей на экран не ставим; сам вид создаём, потому что HubActivity обновляет его поля
        call("promoLineView", new Class<?>[0]);

        FrameLayout name = new FrameLayout(hub);
        ImageView art = new ImageView(hub);
        art.setScaleType(ImageView.ScaleType.FIT_START);
        set("title", art);
        name.addView(art, HubBridge.match());
        TextView plain = text(44.0f, HubTheme.ON_SURFACE, true);
        plain.setGravity(16);
        set("textTitle", plain);
        shadow(plain);
        name.addView(plain, HubBridge.match());
        stage.addView(name, new LinearLayout.LayoutParams(u(340), u(58)));

        TextView tagline = text(13.0f, HubTheme.PRIMARY, true);
        set("tagline", tagline);
        shadow(tagline);
        stage.addView(tagline, below(8));

        TextView desc = text(14.0f, HubTheme.ON_SURFACE, false);
        desc.setLineSpacing(0.0f, 1.15f);
        set("desc", desc);
        shadow(desc);
        stage.addView(desc, below(7));

        LinearLayout actions = row();
        HubPlayButton play = new HubPlayButton(hub, hub);
        play.setOnClickListener(v -> call("playGame", new Class<?>[0]));
        set("play", play);
        actions.addView(play, new LinearLayout.LayoutParams(u(190), u(52)));

        LinearLayout info = column();
        TextView status = text(11.5f, HubTheme.ON_SURFACE_VAR, false);
        status.setMaxLines(3);
        status.setEllipsize(TextUtils.TruncateAt.END);
        set("status", status);
        shadow(status);
        info.addView(status);
        TextView log = text(11.5f, HubTheme.ON_SURFACE, true);
        log.setText("Журнал  ›");
        log.setPadding(0, u(5), u(12), u(3));
        log.setOnClickListener(v -> open("log"));
        set("logLink", log);
        shadow(log);
        info.addView(log, new LinearLayout.LayoutParams(-2, -2));
        LinearLayout.LayoutParams infoLp = new LinearLayout.LayoutParams(0, -2, 1.0f);
        infoLp.leftMargin = u(16);
        actions.addView(info, infoLp);
        LinearLayout.LayoutParams actionsLp = new LinearLayout.LayoutParams(-1, -2);
        actionsLp.topMargin = u(14);
        stage.addView(actions, actionsLp);
        return stage;
    }

    // ------------------------------------------------------------ нижняя панель

    private View dock() {
        LinearLayout dock = row();
        dock.setPadding(u(4), u(3), u(4), u(3));
        dock.setBackground(panel(HubTheme.CARD, 20));

        String[] names = {"Сетевая игра", "Магазин", "Моды", "Сохранения", "Управление", "Настройки", "Пожертвовать"};
        final String[] places = {"mp", "shop", "mods", "saves", null, "settings", "donate"};
        View[] menu = (View[]) get("menu");
        PromoSlot[] slots = (PromoSlot[]) get("menuSlots");
        for (int i = 0; i < names.length; i++) {
            LinearLayout item = column();
            item.setGravity(17);
            item.addView(new HubIcon(hub, hub, i), new LinearLayout.LayoutParams(u(20), u(20)));
            TextView label = text(10.5f, HubTheme.ON_SURFACE, true);
            label.setText(names[i]);
            label.setSingleLine(true);
            label.setGravity(17);
            item.addView(label, below(5));

            // PromoSlot ждёт подпись и сам дописывает в item плашку акции
            PromoSlot slot = new PromoSlot(hub, item, label, HubBridge.scale(hub));
            item.setLayoutParams(new FrameLayout.LayoutParams(-1, -1));
            final String place = places[i];
            slot.setOnClickListener(v -> {
                if (place == null) {
                    call("controlsMenu", new Class<?>[]{View.class}, v);
                } else {
                    open(place);
                }
            });
            slots[i] = slot;
            menu[i] = slot;
            // «Пожертвовать» в панель не ставим; сама ячейка нужна HubActivity, он меняет её видимость
            if (!"donate".equals(place)) {
                dock.addView(slot, new LinearLayout.LayoutParams(0, -1, 1.0f));
            }
        }
        return dock;
    }

    // ------------------------------------------------------------ мелочи

    private int u(float value) {
        return HubBridge.u(hub, value);
    }

    /** Тень вместо затемнения фона: на светлом небе текст остаётся читаемым. */
    private void shadow(TextView view) {
        view.setShadowLayer(u(5), 0.0f, u(1), 0xE6000000);
    }

    private TextView text(float size, int color, boolean medium) {
        return HubBridge.text(hub, size, color, medium ? HubTheme.MEDIUM : HubTheme.REGULAR);
    }

    private LinearLayout row() {
        LinearLayout layout = new LinearLayout(hub);
        layout.setOrientation(LinearLayout.HORIZONTAL);
        layout.setGravity(16);
        return layout;
    }

    private LinearLayout column() {
        LinearLayout layout = new LinearLayout(hub);
        layout.setOrientation(LinearLayout.VERTICAL);
        return layout;
    }

    private GradientDrawable panel(int color, float radius) {
        GradientDrawable background = new GradientDrawable();
        background.setColor(color);
        background.setCornerRadius(u(radius));
        return background;
    }

    private LinearLayout.LayoutParams margin(float left) {
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(-2, -2);
        lp.leftMargin = u(left);
        return lp;
    }

    private LinearLayout.LayoutParams below(float top) {
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(-2, -2);
        lp.topMargin = u(top);
        return lp;
    }

    // ------------------------------------------------------------ доступ к закрытым членам HubActivity

    private void open(String place) {
        call("open", new Class<?>[]{String.class}, place);
    }

    private static Field field(String name) throws NoSuchFieldException {
        Field field = HubActivity.class.getDeclaredField(name);
        field.setAccessible(true);
        return field;
    }

    private Object get(String name) {
        try {
            return field(name).get(hub);
        } catch (ReflectiveOperationException e) {
            throw new IllegalStateException("HubActivity." + name, e);
        }
    }

    private int num(String name) {
        return (Integer) get(name);
    }

    private void set(String name, Object value) {
        try {
            field(name).set(hub, value);
        } catch (ReflectiveOperationException e) {
            throw new IllegalStateException("HubActivity." + name, e);
        }
    }

    private Object call(String name, Class<?>[] types, Object... args) {
        try {
            Method method = HubActivity.class.getDeclaredMethod(name, types);
            method.setAccessible(true);
            return method.invoke(hub, args);
        } catch (ReflectiveOperationException e) {
            throw new IllegalStateException("HubActivity." + name, e);
        }
    }
}

/**
 * Музыка и щелчки лаунчера. Подключается из App.onCreate() (см. patch_launcher_smali.py),
 * только в процессе лаунчера: в самой игре ни музыки, ни щелчков нет.
 */
final class HubSound implements Application.ActivityLifecycleCallbacks {
    private static final float MUSIC_VOLUME = 0.40f;
    private static final float CLICK_VOLUME = 0.50f;
    private static final String TAG = "HubSound";

    private final Set<Activity> visible = new HashSet<>();
    private final Set<View> activityRoots = Collections.newSetFromMap(new WeakHashMap<View, Boolean>());
    private final Handler handler = new Handler(Looper.getMainLooper());
    private MediaPlayer music;
    private SoundPool pool;
    private int click;
    private long lastClick;

    static void install(Application app) {
        try {
            HubSound sound = new HubSound();
            sound.load(app);
            app.registerActivityLifecycleCallbacks(sound);
        } catch (Throwable e) {
            Log.w(TAG, "звук не подключён", e);
        }
    }

    private void load(Context context) throws Exception {
        AudioAttributes effects = new AudioAttributes.Builder()
                .setUsage(AudioAttributes.USAGE_GAME)
                .setContentType(AudioAttributes.CONTENT_TYPE_SONIFICATION)
                .build();
        pool = new SoundPool.Builder().setMaxStreams(3).setAudioAttributes(effects).build();
        click = pool.load(unpack(context, "click.wav").getPath(), 1);

        music = new MediaPlayer();
        music.setAudioAttributes(new AudioAttributes.Builder()
                .setUsage(AudioAttributes.USAGE_GAME)
                .setContentType(AudioAttributes.CONTENT_TYPE_MUSIC)
                .build());
        music.setDataSource(unpack(context, "menu.mp3").getPath());
        music.setLooping(true);
        music.setVolume(MUSIC_VOLUME, MUSIC_VOLUME);
        music.prepare();
    }

    private static File unpack(Context context, String name) throws Exception {
        File file = new File(context.getCacheDir(), "hubsound_" + name);
        try (InputStream in = context.getAssets().open("hubsound/" + name);
             OutputStream out = new FileOutputStream(file)) {
            byte[] buffer = new byte[16384];
            for (int n = in.read(buffer); n > 0; n = in.read(buffer)) {
                out.write(buffer, 0, n);
            }
        }
        return file;
    }

    private void playClick() {
        long now = SystemClock.uptimeMillis();
        if (now - lastClick > 60) {
            lastClick = now;
            pool.play(click, CLICK_VOLUME, CLICK_VOLUME, 1, 0, 1.0f);
        }
    }

    // ------------------------------------------------------------ музыка: пока на экране лаунчер

    @Override
    public void onActivityStarted(Activity activity) {
        if (activity.getClass().getName().endsWith("GameActivity")) {
            return;
        }
        visible.add(activity);
        if (!music.isPlaying()) {
            music.start();
        }
    }

    @Override
    public void onActivityStopped(Activity activity) {
        if (visible.remove(activity) && visible.isEmpty() && music.isPlaying()) {
            music.pause();
        }
    }

    @Override
    public void onActivityResumed(Activity activity) {
        activity.setVolumeControlStream(AudioManager.STREAM_MUSIC);
        listen(activity.getWindow());
    }

    @Override public void onActivityCreated(Activity activity, Bundle state) { }
    @Override public void onActivityPaused(Activity activity) { }
    @Override public void onActivitySaveInstanceState(Activity activity, Bundle state) { }
    @Override public void onActivityDestroyed(Activity activity) { visible.remove(activity); }

    // ------------------------------------------------------------ щелчки на экранах

    private void listen(Window window) {
        final View root = window.getDecorView();
        if (!activityRoots.add(root)) {
            return;
        }
        final Window.Callback original = window.getCallback();
        final int slop = ViewConfiguration.get(root.getContext()).getScaledTouchSlop();
        final float[] down = new float[2];
        final boolean[] tap = new boolean[1];
        window.setCallback((Window.Callback) Proxy.newProxyInstance(Window.Callback.class.getClassLoader(),
                new Class<?>[]{Window.Callback.class}, (proxy, method, args) -> {
                    if ("dispatchTouchEvent".equals(method.getName())) {
                        MotionEvent event = (MotionEvent) args[0];
                        int action = event.getActionMasked();
                        if (action == MotionEvent.ACTION_DOWN) {
                            down[0] = event.getRawX();
                            down[1] = event.getRawY();
                            tap[0] = true;
                        } else if (Math.abs(event.getRawX() - down[0]) > slop
                                || Math.abs(event.getRawY() - down[1]) > slop) {
                            tap[0] = false;
                        } else if (action == MotionEvent.ACTION_UP && tap[0]
                                && pressable(root, (int) down[0], (int) down[1], root)) {
                            playClick();
                        }
                    } else if ("onWindowFocusChanged".equals(method.getName()) && !(Boolean) args[0]) {
                        scanDialogs();
                    }
                    try {
                        return method.invoke(original, args);
                    } catch (InvocationTargetException e) {
                        throw e.getCause();
                    }
                }));
    }

    /** Есть ли под пальцем кнопка. Пустой фон не щёлкает. */
    private static boolean pressable(View view, int x, int y, View root) {
        if (view.getVisibility() != View.VISIBLE) {
            return false;
        }
        int[] at = new int[2];
        view.getLocationOnScreen(at);
        boolean inside = x >= at[0] && y >= at[1] && x < at[0] + view.getWidth() && y < at[1] + view.getHeight();
        if (view instanceof ViewGroup) {
            ViewGroup group = (ViewGroup) view;
            for (int i = group.getChildCount() - 1; i >= 0; i--) {
                if (pressable(group.getChildAt(i), x, y, root)) {
                    return true;
                }
            }
        }
        if (!inside || !view.isEnabled()) {
            return false;
        }
        if (view.isClickable() || view.getParent() instanceof AdapterView) {
            return true;
        }
        // свои нарисованные кнопки без признака «нажимаемая»; фоны на весь экран не считаются
        return !(view instanceof ViewGroup) && !view.getClass().getName().startsWith("android.")
                && (long) view.getWidth() * view.getHeight() * 8 < (long) root.getWidth() * root.getHeight();
    }

    // ------------------------------------------------------------ щелчки в окошках и выпадающих меню (Android 10+)

    private void scanDialogs() {
        if (Build.VERSION.SDK_INT < 29) {
            return;
        }
        Runnable scan = () -> {
            for (View root : WindowInspector.getGlobalWindowViews()) {
                if (!activityRoots.contains(root)) {
                    hook(root);
                }
            }
        };
        handler.postDelayed(scan, 100);
        handler.postDelayed(scan, 500);
    }

    private void hook(View view) {
        if (Build.VERSION.SDK_INT >= 29 && (view.isClickable() || view.getParent() instanceof AdapterView)
                && view.getAccessibilityDelegate() == null) {
            view.setAccessibilityDelegate(new View.AccessibilityDelegate() {
                @Override
                public void sendAccessibilityEvent(View host, int type) {
                    if (type == AccessibilityEvent.TYPE_VIEW_CLICKED) {
                        playClick();
                        scanDialogs();
                    }
                    super.sendAccessibilityEvent(host, type);
                }
            });
        }
        if (view instanceof ViewGroup) {
            ViewGroup group = (ViewGroup) view;
            for (int i = 0; i < group.getChildCount(); i++) {
                hook(group.getChildAt(i));
            }
        }
    }
}
