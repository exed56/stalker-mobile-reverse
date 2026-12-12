package ru.stalker.hub;

import android.animation.LayoutTransition;
import android.graphics.drawable.Drawable;
import android.view.SurfaceView;
import android.view.ViewTreeObserver;
import android.view.animation.DecelerateInterpolator;
import android.view.animation.OvershootInterpolator;
import android.widget.EditText;
import android.widget.SeekBar;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.IdentityHashMap;
import java.util.List;
import android.app.Activity;
import android.app.Application;
import android.content.Context;
import android.content.SharedPreferences;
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
    /** Что въезжает при смене игры, сверху вниз. */
    private final List<View> story = new ArrayList<>();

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
        root.addView(rail(), new LinearLayout.LayoutParams(u(232), -1));

        LinearLayout main = column();
        main.setClipChildren(false);
        main.addView(topBar(), new LinearLayout.LayoutParams(-1, u(46)));
        main.addView(stage(), new LinearLayout.LayoutParams(-1, 0, 1.0f));
        main.addView(dock(), new LinearLayout.LayoutParams(-1, u(60)));
        LinearLayout.LayoutParams mainLp = new LinearLayout.LayoutParams(0, -1, 1.0f);
        mainLp.leftMargin = u(18);
        root.addView(main, mainLp);

        // кнопок соцсетей, Гугла и сайта нет; поле links пустое, потому что select() меняет его видимость
        set("links", new View(hub));
        set("google", null);
        call("applyReserve", new Class<?>[0]);
        HubAnim.entrance(hub, root.getChildAt(0), main.getChildAt(0), story, main.getChildAt(2));
        return root;
    }

    // ------------------------------------------------------------ список игр

    private View rail() {
        LinearLayout rail = column();
        rail.setPadding(u(8), u(10), u(8), u(8));
        rail.setBackground(outlined(HubTheme.CARD, 22));

        // шапка: логотип, подпись «лаунчер» и значок меню
        FrameLayout head = new FrameLayout(hub);
        LinearLayout brand = column();
        ImageView logo = new ImageView(hub);
        logo.setImageResource(ru.stalker.soc.R.drawable.hub_logo);
        logo.setScaleType(ImageView.ScaleType.FIT_START);
        brand.addView(logo, new LinearLayout.LayoutParams(u(150), u(26)));
        TextView sub = text(9.0f, HubTheme.ON_SURFACE_VAR, false);
        sub.setText("—  Л А У Н Ч Е Р  —");
        sub.setSingleLine(true);
        LinearLayout.LayoutParams subLp = new LinearLayout.LayoutParams(-2, -2);
        subLp.leftMargin = u(10);
        subLp.topMargin = u(1);
        brand.addView(sub, subLp);
        FrameLayout.LayoutParams brandLp = new FrameLayout.LayoutParams(-2, -2, 8388627);
        brandLp.leftMargin = u(8);
        head.addView(brand, brandLp);
        ImageView menu = new ImageView(hub);
        menu.setImageDrawable(new HubGlyph(HubGlyph.MENU, HubTheme.PRIMARY, u(1.6f)));
        menu.setPadding(u(5), u(5), u(5), u(5));
        menu.setOnClickListener(v -> open("settings"));
        head.addView(menu, new FrameLayout.LayoutParams(u(30), u(30), 8388629));
        rail.addView(head, new LinearLayout.LayoutParams(-1, u(42)));

        HubTile[] tiles = (HubTile[]) get("tiles");
        for (int i = 0; i < tiles.length; i++) {
            final int index = i;
            HubTile tile = new HubTile(hub, hub, HubActivity.GAMES[i]);
            tile.setOnClickListener(v -> {
                int previous = num("sel");
                if (index != previous) {
                    ImageView hero = (ImageView) get("hero");
                    Drawable old = hero.getDrawable();
                    call("select", new Class<?>[]{int.class, boolean.class}, index, true);
                    HubAnim.gameChanged(hero, old, story, tiles[index], index > previous);
                }
            });
            tiles[i] = tile;
            rail.addView(tile, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        }

        // низ панели: число игр и подпись авторов
        LinearLayout foot = column();
        foot.setPadding(u(8), u(5), u(4), 0);
        LinearLayout total = row();
        View bar = new View(hub);
        bar.setBackgroundColor(HubTheme.PRIMARY);
        total.addView(bar, new LinearLayout.LayoutParams(u(2), u(11)));
        TextView count = text(11.0f, HubTheme.ON_SURFACE_VAR, false);
        count.setText("Всего игр: " + tiles.length);
        total.addView(count, margin(7));
        foot.addView(total, new LinearLayout.LayoutParams(-2, -2));
        TextView credit = text(9.5f, HubTheme.ON_SURFACE_VAR, false);
        credit.setText("build by exed156 and meyson");
        credit.setAlpha(0.8f);
        credit.setSingleLine(true);
        LinearLayout.LayoutParams creditLp = new LinearLayout.LayoutParams(-2, -2);
        creditLp.topMargin = u(3);
        creditLp.leftMargin = u(9);
        foot.addView(credit, creditLp);
        rail.addView(foot, new LinearLayout.LayoutParams(-1, -2));
        return rail;
    }

    // ------------------------------------------------------------ верхняя строка

    private View topBar() {
        LinearLayout bar = row();
        bar.setClipChildren(false);

        bar.addView(new View(hub), new LinearLayout.LayoutParams(0, 1, 1.0f));
        bar.setGravity(16);
        bar.addView(musicPanel(), new LinearLayout.LayoutParams(-2, u(34)));

        // Онлайна в лаунчере нет: плашки создаём, потому что HubActivity пишет в них текст, но на экран не ставим
        FrameLayout community = new FrameLayout(hub);
        community.setClipChildren(false);
        onlineChip();
        PromoBadge social = new PromoBadge(hub, HubBridge.scale(hub));
        set("socialBadge", social);
        FrameLayout.LayoutParams badgeLp = new FrameLayout.LayoutParams(-2, -2, 8388661);
        badgeLp.topMargin = -u(8);
        community.addView(social, badgeLp);
        set("community", community);
        netChip();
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
        stage.setPadding(u(6), 0, 0, u(8));
        stage.setClipChildren(false);

        // панель новостей на экран не ставим; сам вид создаём, потому что HubActivity обновляет его поля
        call("promoLineView", new Class<?>[0]);

        // название игры слева над описанием, как на макете
        FrameLayout name = new FrameLayout(hub);
        ImageView art = new ImageView(hub);
        art.setScaleType(ImageView.ScaleType.FIT_START);
        set("title", art);
        name.addView(art, HubBridge.match());
        TextView plain = text(40.0f, HubTheme.ON_SURFACE, true);
        plain.setGravity(8388627);
        set("textTitle", plain);
        shadow(plain);
        name.addView(plain, HubBridge.match());
        stage.addView(name, new LinearLayout.LayoutParams(u(380), u(78)));
        story.add(name);

        TextView tagline = text(13.0f, HubTheme.ON_SURFACE, false);
        tagline.setLetterSpacing(0.32f);
        tagline.setSingleLine(true);
        set("tagline", tagline);
        shadow(tagline);
        stage.addView(tagline, below(6));
        story.add(tagline);

        TextView desc = text(14.0f, HubTheme.ON_SURFACE, false);
        desc.setLineSpacing(0.0f, 1.15f);
        set("desc", desc);
        shadow(desc);
        stage.addView(desc, below(10));
        story.add(desc);

        // версия, дата и размер: настоящие данные установленной игры
        LinearLayout facts = row();
        final TextView[] values = new TextView[3];
        final int[] glyphs = {HubGlyph.GEAR, HubGlyph.CALENDAR, HubGlyph.DISK};
        for (int i = 0; i < 3; i++) {
            ImageView icon = new ImageView(hub);
            icon.setImageDrawable(new HubGlyph(glyphs[i], HubTheme.ON_SURFACE_VAR, u(1.3f)));
            LinearLayout.LayoutParams iconLp = new LinearLayout.LayoutParams(u(16), u(16));
            iconLp.leftMargin = i == 0 ? 0 : u(22);
            facts.addView(icon, iconLp);
            values[i] = text(12.0f, HubTheme.ON_SURFACE_VAR, false);
            values[i].setSingleLine(true);
            shadow(values[i]);
            facts.addView(values[i], margin(7));
        }
        stage.addView(facts, below(12));
        story.add(facts);

        LinearLayout actions = row();
        HubPlayButton play = new HubPlayButton(hub, hub);
        play.setOnClickListener(v -> call("playGame", new Class<?>[0]));
        set("play", play);
        actions.addView(play, new LinearLayout.LayoutParams(u(214), u(64)));

        TextView log = text(13.5f, HubTheme.ON_SURFACE, true);
        log.setText("Подробнее  ›");
        log.setGravity(17);
        log.setPadding(u(18), 0, u(18), 0);
        log.setBackground(outlined(0x990A0C0B, 16));
        ((GradientDrawable) log.getBackground()).setStroke(Math.max(1, u(1.0f)), 0x59FFFFFF);
        log.setOnClickListener(v -> open("log"));
        HubGlyph sliders = new HubGlyph(HubGlyph.SLIDERS, HubTheme.ON_SURFACE, u(1.3f));
        sliders.setBounds(0, 0, u(17), u(17));
        log.setCompoundDrawablesRelative(sliders, null, null, null);
        log.setCompoundDrawablePadding(u(10));
        set("logLink", log);
        LinearLayout.LayoutParams logLp = new LinearLayout.LayoutParams(-2, u(46));
        logLp.leftMargin = u(2);
        actions.addView(log, logLp);
        LinearLayout.LayoutParams actionsLp = new LinearLayout.LayoutParams(-1, -2);
        actionsLp.topMargin = u(6);
        stage.addView(actions, actionsLp);
        story.add(actions);

        TextView status = text(11.0f, HubTheme.ON_SURFACE_VAR, false);
        status.setMaxLines(2);
        status.setEllipsize(TextUtils.TruncateAt.END);
        set("status", status);
        shadow(status);
        stage.addView(status, below(0));
        // HubActivity пишет в status при каждом выборе игры; по этому же сигналу обновляем строку фактов
        status.addTextChangedListener(new android.text.TextWatcher() {
            @Override public void beforeTextChanged(CharSequence c, int a, int b, int d) { }
            @Override public void onTextChanged(CharSequence c, int a, int b, int d) { }
            @Override public void afterTextChanged(android.text.Editable e) {
                try {
                    HubFacts.show(hub, HubActivity.GAMES[num("sel")], values);
                } catch (Throwable ignored) {
                }
            }
        });
        return stage;
    }

    /** Справа сверху: пауза, громкость и следующий трек. */
    private View musicPanel() {
        LinearLayout controls = row();
        controls.setGravity(16);
        controls.setPadding(u(8), 0, u(10), 0);
        controls.setBackground(outlined(HubTheme.CARD, 18));
        controls.addView(new HubMusicButton(hub, 0), new LinearLayout.LayoutParams(u(26), u(26)));
        SeekBar volume = new SeekBar(hub);
        volume.setMax(100);
        volume.setProgress(Math.round(HubSound.volume() * 100.0f));
        volume.setProgressTintList(android.content.res.ColorStateList.valueOf(HubTheme.PRIMARY));
        volume.setProgressBackgroundTintList(android.content.res.ColorStateList.valueOf(HubTheme.OUTLINE));
        volume.setThumbTintList(android.content.res.ColorStateList.valueOf(HubTheme.PRIMARY));
        volume.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() {
            @Override public void onProgressChanged(SeekBar bar, int progress, boolean fromUser) {
                if (fromUser) {
                    HubSound.setVolume(progress / 100.0f);
                }
            }
            @Override public void onStartTrackingTouch(SeekBar bar) { }
            @Override public void onStopTrackingTouch(SeekBar bar) { HubSound.saveVolume(); }
        });
        LinearLayout.LayoutParams volumeLp = new LinearLayout.LayoutParams(u(100), -2);
        volumeLp.leftMargin = u(2);
        controls.addView(volume, volumeLp);
        ImageView speaker = new ImageView(hub);
        speaker.setImageDrawable(new HubGlyph(HubGlyph.SPEAKER, HubTheme.ON_SURFACE_VAR, u(1.3f)));
        LinearLayout.LayoutParams speakerLp = new LinearLayout.LayoutParams(u(16), u(16));
        speakerLp.rightMargin = u(8);
        controls.addView(speaker, speakerLp);
        controls.addView(new HubMusicButton(hub, 1), new LinearLayout.LayoutParams(u(24), u(24)));
        return controls;
    }

    // ------------------------------------------------------------ нижняя панель

    private View dock() {
        LinearLayout dock = row();
        dock.setPadding(u(4), u(3), u(4), u(3));
        dock.setBackground(outlined(HubTheme.CARD, 22));
        dock.setShowDividers(LinearLayout.SHOW_DIVIDER_MIDDLE);
        GradientDrawable divider = new GradientDrawable();
        divider.setColor(0x33FFFFFF);
        divider.setSize(Math.max(1, u(1.0f)), 1);
        dock.setDividerDrawable(divider);
        dock.setDividerPadding(u(14));
        // пункты меню разных игр отличаются: остальные плавно раздвигаются
        LayoutTransition transition = new LayoutTransition();
        transition.enableTransitionType(LayoutTransition.CHANGING);
        dock.setLayoutTransition(transition);

        String[] names = {"Сетевая игра", "Магазин", "Моды", "Сохранения", "Управление", "Настройки", "Пожертвовать"};
        final String[] places = {"mp", "shop", "mods", "saves", null, "settings", "donate"};
        View[] menu = (View[]) get("menu");
        PromoSlot[] slots = (PromoSlot[]) get("menuSlots");
        for (int i = 0; i < names.length; i++) {
            LinearLayout item = column();
            item.setGravity(17);
            item.addView(new HubIcon(hub, hub, i), new LinearLayout.LayoutParams(u(22), u(22)));
            TextView label = text(11.5f, HubTheme.ON_SURFACE, false);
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
            // «Сетевая игра», «Магазин» и «Пожертвовать» в панель не ставим; сама ячейка нужна HubActivity, он меняет её видимость
            if (!"donate".equals(place) && !"mp".equals(place) && !"shop".equals(place)) {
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

    /** Тёмная панель с тонкой светлой рамкой, как на макете. */
    private GradientDrawable outlined(int color, float radius) {
        GradientDrawable background = panel(color, radius);
        background.setStroke(Math.max(1, u(1.0f)), 0x40FFFFFF);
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
    private static final String[] TRACKS = {"menu.mp3", "menu2.mp3"};
    private static HubSound instance;
    private Context app;
    private SharedPreferences prefs;
    private int track;
    private boolean userPaused;
    private float volume = MUSIC_VOLUME;
    private MediaPlayer music;
    private SoundPool pool;
    private int click;
    private long lastClick;

    static void install(Application app) {
        try {
            HubSound sound = new HubSound();
            sound.load(app);
            instance = sound;
            app.registerActivityLifecycleCallbacks(sound);
            app.registerActivityLifecycleCallbacks(new HubAnim());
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

        app = context.getApplicationContext();
        prefs = app.getSharedPreferences("hubsound", Context.MODE_PRIVATE);
        userPaused = prefs.getBoolean("paused", false);
        volume = prefs.getFloat("volume", MUSIC_VOLUME);
        openTrack(0);
    }

    private void openTrack(int index) throws Exception {
        if (music != null) {
            music.release();
            music = null;
        }
        MediaPlayer player = new MediaPlayer();
        player.setAudioAttributes(new AudioAttributes.Builder()
                .setUsage(AudioAttributes.USAGE_GAME)
                .setContentType(AudioAttributes.CONTENT_TYPE_MUSIC)
                .build());
        player.setDataSource(unpack(app, TRACKS[index]).getPath());
        player.setVolume(volume, volume);
        player.setOnCompletionListener(m -> handler.post(this::advance));
        player.prepare();
        music = player;
        track = index;
    }

    /** Следующий трек по кругу; если музыка на паузе, он только готовится. */
    private void advance() {
        try {
            openTrack((track + 1) % TRACKS.length);
            if (!visible.isEmpty() && !userPaused) {
                music.start();
            }
        } catch (Throwable e) {
            Log.w(TAG, "трек не переключён", e);
        }
    }

    static boolean paused() {
        return instance == null || instance.userPaused;
    }

    static float volume() {
        return instance == null ? MUSIC_VOLUME : instance.volume;
    }

    static void toggle() {
        HubSound s = instance;
        if (s == null || s.music == null) {
            return;
        }
        s.userPaused = !s.userPaused;
        s.prefs.edit().putBoolean("paused", s.userPaused).apply();
        if (s.userPaused) {
            if (s.music.isPlaying()) {
                s.music.pause();
            }
        } else if (!s.visible.isEmpty()) {
            s.music.start();
        }
    }

    static void skip() {
        HubSound s = instance;
        if (s != null && s.music != null) {
            s.handler.post(s::advance);
        }
    }

    static void setVolume(float value) {
        HubSound s = instance;
        if (s != null && s.music != null) {
            s.volume = Math.max(0.0f, Math.min(1.0f, value));
            s.music.setVolume(s.volume, s.volume);
        }
    }

    static void saveVolume() {
        HubSound s = instance;
        if (s != null) {
            s.prefs.edit().putFloat("volume", s.volume).apply();
        }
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
        if (music != null && !userPaused && !music.isPlaying()) {
            music.start();
        }
    }

    @Override
    public void onActivityStopped(Activity activity) {
        if (visible.remove(activity) && visible.isEmpty() && music != null && music.isPlaying()) {
            music.pause();
        }
    }

    @Override
    public void onActivityResumed(Activity activity) {
        activity.setVolumeControlStream(AudioManager.STREAM_MUSIC);
        listen(activity);
    }

    @Override public void onActivityCreated(Activity activity, Bundle state) { }
    @Override public void onActivityPaused(Activity activity) { }
    @Override public void onActivitySaveInstanceState(Activity activity, Bundle state) { }
    @Override public void onActivityDestroyed(Activity activity) { visible.remove(activity); }

    // ------------------------------------------------------------ щелчки на экранах

    private void listen(final Activity activity) {
        Window window = activity.getWindow();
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
                        HubAnim.touch(activity, root, event);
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

/**
 * Все анимации лаунчера. Длительности короткие; если в настройках Android анимации выключены,
 * система сама делает их мгновенными.
 */
final class HubAnim implements Application.ActivityLifecycleCallbacks {
    private static final String OVERLAY = "hub-anim-overlay";
    private static final DecelerateInterpolator EASE = new DecelerateInterpolator(2.2f);

    private static WeakReference<Activity> entered = new WeakReference<>(null);
    private static long enteredAt;

    private static View pressed;
    private static float pressedScaleX;
    private static float pressedScaleY;
    private static float downX;
    private static float downY;

    private final Set<Activity> fresh = Collections.newSetFromMap(new WeakHashMap<Activity, Boolean>());

    private static float dp(View view, float value) {
        return value * view.getResources().getDisplayMetrics().density;
    }

    /** Выезд из смещения на своё место с проявлением. */
    private static void slideIn(View view, float dx, float dy, long delay, long duration) {
        view.animate().cancel();
        view.setAlpha(0.0f);
        view.setTranslationX(dp(view, dx));
        view.setTranslationY(dp(view, dy));
        view.animate().alpha(1.0f).translationX(0.0f).translationY(0.0f)
                .setStartDelay(delay).setDuration(duration).setInterpolator(EASE).start();
    }

    // ------------------------------------------------------------ главный экран

    /** Первое появление хаба: список игр слева, строка сверху, меню снизу, текст по очереди. */
    static void entrance(Activity hub, View rail, View top, List<View> story, View dock) {
        long now = SystemClock.uptimeMillis();
        // хаб перестраивает разметку сразу после запуска — тогда анимация должна начаться заново
        if (entered.get() == hub && now - enteredAt > 700) {
            return;
        }
        if (entered.get() != hub) {
            entered = new WeakReference<>(hub);
            enteredAt = now;
        }
        slideIn(rail, -60, 0, 0, 520);
        slideIn(top, 0, -30, 100, 460);
        slideIn(dock, 0, 50, 160, 520);
        for (int i = 0; i < story.size(); i++) {
            slideIn(story.get(i), -28, 0, 220 + i * 70L, 440);
        }
        if (rail instanceof ViewGroup) {
            ViewGroup list = (ViewGroup) rail;
            for (int i = 0; i < list.getChildCount(); i++) {
                slideIn(list.getChildAt(i), -24, 0, 120 + i * 45L, 380);
            }
        }
    }

    /** Смена игры: старый фон растворяется, новый мягко «отъезжает», текст въезжает по очереди. */
    static void gameChanged(ImageView hero, Drawable old, List<View> story, View tile, boolean down) {
        ViewGroup parent = (ViewGroup) hero.getParent();
        View stale = parent.findViewWithTag(OVERLAY);
        if (stale != null) {
            stale.animate().cancel();
            parent.removeView(stale);
        }
        hero.animate().cancel();
        hero.setAlpha(1.0f);
        if (old != null) {
            final ImageView fade = new ImageView(hero.getContext());
            fade.setTag(OVERLAY);
            fade.setScaleType(ImageView.ScaleType.CENTER_CROP);
            fade.setImageDrawable(old);
            parent.addView(fade, parent.indexOfChild(hero) + 1, HubBridge.match());
            fade.animate().alpha(0.0f).scaleX(1.04f).scaleY(1.04f).setDuration(480)
                    .withEndAction(() -> parent.removeView(fade)).start();
        }
        hero.setScaleX(1.10f);
        hero.setScaleY(1.10f);
        hero.animate().scaleX(1.0f).scaleY(1.0f).setStartDelay(0).setDuration(900).setInterpolator(EASE).start();
        for (int i = 0; i < story.size(); i++) {
            slideIn(story.get(i), 0, down ? 22 : -22, 60 + i * 55L, 380);
        }
        slideIn(tile, -14, 0, 0, 320);
    }

    // ------------------------------------------------------------ переходы между экранами

    @Override
    public void onActivityCreated(Activity activity, Bundle state) {
        fresh.add(activity);
        activity.overridePendingTransition(android.R.anim.fade_in, android.R.anim.fade_out);
    }

    @Override
    public void onActivityResumed(Activity activity) {
        boolean first = fresh.remove(activity);
        String name = activity.getClass().getName();
        // у хаба своё появление; игру не трогаем
        if (name.endsWith("GameActivity") || (first && name.endsWith("HubActivity"))) {
            return;
        }
        View content = activity.findViewById(android.R.id.content);
        if (content != null) {
            content.setScaleX(0.97f);
            content.setScaleY(0.97f);
            content.setAlpha(0.0f);
            content.animate().alpha(1.0f).scaleX(1.0f).scaleY(1.0f).setDuration(300).setInterpolator(EASE).start();
        }
    }

    @Override
    public void onActivityPaused(Activity activity) {
        if (activity.isFinishing()) {
            activity.overridePendingTransition(android.R.anim.fade_in, android.R.anim.fade_out);
        }
    }

    @Override public void onActivityStarted(Activity activity) { }
    @Override public void onActivityStopped(Activity activity) { }
    @Override public void onActivitySaveInstanceState(Activity activity, Bundle state) { }
    @Override public void onActivityDestroyed(Activity activity) { fresh.remove(activity); }

    // ------------------------------------------------------------ нажатия и новые разделы

    static void touch(Activity activity, View root, MotionEvent event) {
        String name = activity.getClass().getName();
        // в редакторе кнопок и настройке геймпада ничего не должно двигаться под пальцем
        if (name.endsWith("ControlsActivity") || name.endsWith("GamepadActivity")) {
            return;
        }
        int action = event.getActionMasked();
        if (action == MotionEvent.ACTION_DOWN) {
            release();
            downX = event.getRawX();
            downY = event.getRawY();
            press(target(root, (int) downX, (int) downY, root));
        } else if (action == MotionEvent.ACTION_UP) {
            float slop = ViewConfiguration.get(root.getContext()).getScaledTouchSlop();
            release();
            if (Math.abs(event.getRawX() - downX) <= slop && Math.abs(event.getRawY() - downY) <= slop) {
                watchSections(root);
            }
        } else if (action == MotionEvent.ACTION_CANCEL || (action == MotionEvent.ACTION_MOVE && pressed != null
                && Math.hypot(event.getRawX() - downX, event.getRawY() - downY) > dp(root, 12))) {
            release();
        }
    }

    /** Кнопка под пальцем. Большие панели и поля ввода не сжимаются. */
    private static View target(View view, int x, int y, View root) {
        if (view.getVisibility() != View.VISIBLE) {
            return null;
        }
        if (view instanceof ViewGroup) {
            ViewGroup group = (ViewGroup) view;
            for (int i = group.getChildCount() - 1; i >= 0; i--) {
                View found = target(group.getChildAt(i), x, y, root);
                if (found != null) {
                    return found;
                }
            }
        }
        int[] at = new int[2];
        view.getLocationOnScreen(at);
        boolean inside = x >= at[0] && y >= at[1] && x < at[0] + view.getWidth() && y < at[1] + view.getHeight();
        boolean small = (long) view.getWidth() * view.getHeight() * 5 < (long) root.getWidth() * root.getHeight();
        return inside && small && view.isClickable() && view.isEnabled()
                && !(view instanceof EditText) && !(view instanceof SeekBar) ? view : null;
    }

    private static void press(View view) {
        if (view == null) {
            return;
        }
        // меняется только масштаб: идущее проявление того же вида не прерывается
        pressed = view;
        pressedScaleX = Math.abs(view.getScaleX() - 1.0f) < 0.08f ? 1.0f : view.getScaleX();
        pressedScaleY = Math.abs(view.getScaleY() - 1.0f) < 0.08f ? 1.0f : view.getScaleY();
        view.animate().scaleX(pressedScaleX * 0.94f).scaleY(pressedScaleY * 0.94f).setStartDelay(0).setDuration(90).setInterpolator(EASE).start();
    }

    private static void release() {
        if (pressed != null) {
            pressed.animate().scaleX(pressedScaleX).scaleY(pressedScaleY).setStartDelay(0).setDuration(260)
                    .setInterpolator(new OvershootInterpolator(2.5f)).start();
            pressed = null;
        }
    }

    /**
     * Нажатие может открыть раздел, вкладку или панель внутри того же экрана. Запоминаем крупные блоки,
     * видимые сейчас, и всё новое, что появится в ближайшие 0,7 с, плавно проявляем ещё до первого кадра.
     */
    private static void watchSections(final View root) {
        final IdentityHashMap<View, Boolean> existed = new IdentityHashMap<>();
        final IdentityHashMap<View, Boolean> shown = new IdentityHashMap<>();
        final Set<String> shapes = new HashSet<>();
        remember(root, existed);
        sections(root, root, shown, shapes, null, 0);
        final ViewTreeObserver.OnPreDrawListener listener = () -> {
            sections(root, root, shown, shapes, existed, 0);
            return true;
        };
        root.getViewTreeObserver().addOnPreDrawListener(listener);
        root.postDelayed(() -> root.getViewTreeObserver().removeOnPreDrawListener(listener), 700);
    }

    private static void remember(View view, IdentityHashMap<View, Boolean> existed) {
        existed.put(view, true);
        if (view instanceof ViewGroup) {
            ViewGroup group = (ViewGroup) view;
            for (int i = 0; i < group.getChildCount(); i++) {
                remember(group.getChildAt(i), existed);
            }
        }
    }

    /** existed == null — только запоминаем то, что видно до нажатия. */
    private static void sections(View view, View root, IdentityHashMap<View, Boolean> shown, Set<String> shapes,
                                 IdentityHashMap<View, Boolean> existed, int depth) {
        if (view.getVisibility() != View.VISIBLE || view instanceof SurfaceView || OVERLAY.equals(view.getTag())
                || (long) view.getWidth() * view.getHeight() * 6 < (long) root.getWidth() * root.getHeight()) {
            return;
        }
        boolean added = shown.put(view, true) == null;
        String shape = view.getClass().getName() + view.getWidth() + "x" + view.getHeight();
        boolean animated = false;
        if (existed == null) {
            shapes.add(shape);
        } else if (added && (existed.containsKey(view) || !shapes.contains(shape))
                && view.getAlpha() == 1.0f && view.getTranslationY() == 0.0f) {
            // заново нарисованный на том же месте блок (например, список после переключателя) не мигает
            slideIn(view, 0, 18, 0, 300);
            animated = true;
        }
        if (view instanceof ViewGroup && depth < 12 && !animated) {
            ViewGroup group = (ViewGroup) view;
            for (int i = 0; i < group.getChildCount(); i++) {
                sections(group.getChildAt(i), root, shown, shapes, existed, depth + 1);
            }
        }
    }
}

/** Строка фактов под описанием: версия лаунчера, дата и размер папки игры. Размер считается в фоне и запоминается. */
final class HubFacts {
    private static final java.util.Map<String, Long> SIZES = new java.util.concurrent.ConcurrentHashMap<>();
    private static final java.util.Set<String> BUSY = java.util.Collections.newSetFromMap(new java.util.concurrent.ConcurrentHashMap<String, Boolean>());

    private HubFacts() {}

    static void show(HubActivity hub, HubActivity.Game game, TextView[] views) {
        String version = "—";
        try {
            version = hub.getPackageManager().getPackageInfo(hub.getPackageName(), 0).versionName;
        } catch (Throwable ignored) {
        }
        views[0].setText("Лаунчер: " + version);
        final File dir = dirOf(hub, game);
        if (dir == null) {
            views[1].setText("Обновлено: —");
            views[2].setText("Размер: —");
            views[2].setTag(null);
            return;
        }
        views[1].setText("Обновлено: " + new java.text.SimpleDateFormat("dd.MM.yyyy", java.util.Locale.getDefault())
                .format(new java.util.Date(dir.lastModified())));
        final String key = dir.getPath();
        Long known = SIZES.get(key);
        views[2].setTag(key);
        if (known != null) {
            views[2].setText("Размер: " + gb(known));
            return;
        }
        views[2].setText("Размер: считаю…");
        if (!BUSY.add(key)) {
            return;
        }
        final TextView target = views[2];
        new Thread(() -> {
            long total = size(dir);
            SIZES.put(key, total);
            BUSY.remove(key);
            target.post(() -> {
                if (key.equals(target.getTag())) {
                    target.setText("Размер: " + gb(total));
                }
            });
        }, "hub-size").start();
    }

    private static File dirOf(HubActivity hub, HubActivity.Game game) {
        try {
            String path = hub.getSharedPreferences(game.prefs, 4).getString("game_dir", null);
            File dir = path == null ? null : new File(path);
            return dir != null && dir.isDirectory() ? dir : null;
        } catch (Throwable e) {
            return null;
        }
    }

    private static long size(File root) {
        long total = 0;
        java.util.ArrayDeque<File> stack = new java.util.ArrayDeque<>();
        stack.push(root);
        while (!stack.isEmpty()) {
            File[] list = stack.pop().listFiles();
            if (list == null) {
                continue;
            }
            for (File f : list) {
                if (f.isDirectory()) {
                    stack.push(f);
                } else {
                    total += f.length();
                }
            }
        }
        return total;
    }

    private static String gb(long bytes) {
        if (bytes >= 1073741824L) {
            return String.format(java.util.Locale.getDefault(), "%.1f ГБ", bytes / 1073741824.0);
        }
        return (bytes / 1048576L) + " МБ";
    }
}
