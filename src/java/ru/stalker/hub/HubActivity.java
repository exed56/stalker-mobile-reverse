package ru.stalker.hub;

import android.app.Activity;
import android.app.AlertDialog;
import android.app.Dialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.SharedPreferences;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PorterDuff;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.SweepGradient;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Environment;
import android.os.Handler;
import android.os.Looper;
import android.text.TextUtils;
import android.view.DisplayCutout;
import android.view.MenuItem;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewOutlineProvider;
import android.view.Window;
import android.view.WindowInsets;
import android.view.WindowInsetsController;
import android.view.WindowManager;
import android.widget.FrameLayout;
import android.widget.HorizontalScrollView;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.PopupMenu;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Date;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Set;
import java.util.function.Consumer;
import org.json.JSONArray;
import org.json.JSONObject;
import ru.stalker.hub.HubActivity;
import ru.stalker.hub.HubNews;
import ru.stalker.soc.HubLinks;

/* loaded from: classes.dex */
public class HubActivity extends Activity {
    private static final String DAY_API = "https://stalker-mobile.ru/api/presence";
    private static final long ONLINE_PERIOD_MS = 60000;
    private static final String PREF_GAME = "hub_game";
    private static final String PREF_PROMO = "hub_promo";
    private static final String PRIZES_API = "https://stalker-mobile.ru/api/social/prizes";
    private static final String PROMO_API = "https://stalker-mobile.ru/api/promo";
    private static final String ZONE_API = "https://stalker-mobile.ru/api/social/zone?lv=2";
    private final List<Intent> afterImport;
    private int builtH;
    private int builtW;
    private View community;
    private View content;
    private int cutL;
    private int cutR;
    private float density;
    private TextView desc;
    private JSONObject gammaEnglish;
    private Pill google;
    private long helpAt;
    private JSONObject helpNow;
    private final Set<Integer> helpSkipped;
    private final Runnable helpTick;
    private ImageView hero;
    private boolean importing;
    private JSONObject legendDay;
    private JSONObject legendNow;
    private View links;
    private View logLink;
    private final View[] menu;
    private final PromoSlot[] menuSlots;
    private SignalBars netIcon;
    private TextView netState;
    private long newsAt;
    private HubNews.Item newsBanner;
    private Dialog newsDialog;
    private final Runnable newsRotate;
    private boolean newsTurn;
    private int online;
    private TextView onlineCap;
    private TextView onlineDay;
    private TextView onlineNum;
    private final Runnable onlineTick;
    private PlayButton play;
    private final int[] playing;
    private int prizeFund;
    private PromoBadge promoBadge;
    private long promoEnds;
    private JSONObject promoGames;
    private View promoLine;
    private String promoPlace;
    private boolean promoSoon;
    private TextView promoText;
    private final Runnable promoTick;
    private TextView promoTimer;
    private Radar radar;
    private View reservePanel;
    private FrameLayout root;
    private int sel;
    private Shade shade;
    private PromoBadge socialBadge;
    private TextView status;
    private TextView tagline;
    private TextView textTitle;
    private final Tile[] tiles;
    private ImageView title;
    private int today;
    private final Handler ui;
    private TextView updatePill;
    static final Game[] GAMES = {new Game("soc", "ТЕНЬ ЧЕРНОБЫЛЯ", Skin.accent("soc"), "ЗДЕСЬ НАЧИНАЕТСЯ ВСЁ", "Зона не прощает ошибок.\nНо всегда даёт второй шанс.", ru.stalker.soc.R.drawable.hub_hero_soc, ru.stalker.soc.R.drawable.hub_tile_soc, ru.stalker.soc.R.drawable.hub_title_soc, "launcher", true, true, true), new Game("cop", "ЗОВ ПРИПЯТИ", Skin.accent("cop"), "ВЫБРОС БЛИЗКО", "Затон, Юпитер, Припять.\nНайти, что случилось с вертолётами.", ru.stalker.soc.R.drawable.hub_hero_cop, ru.stalker.soc.R.drawable.hub_tile_cop, ru.stalker.soc.R.drawable.hub_title_cop, "launcher_cop", true, true, true), new Game("cs", "ЧИСТОЕ НЕБО", Skin.accent("cs"), "ВСЁ НАЧАЛОСЬ ЗДЕСЬ", "Болота, «Чистое небо»\nи погоня за тем, кто дошёл до центра.", ru.stalker.soc.R.drawable.hub_hero_cs, ru.stalker.soc.R.drawable.hub_tile_cs, ru.stalker.soc.R.drawable.hub_title_cs, "launcher_cs", false, true, true), new Game("anomaly", "ANOMALY", Skin.accent("anomaly"), "ВСЯ ЗОНА В ОДНОЙ ИГРЕ", "Свободная игра по всей Зоне.\nВыживание без поблажек.", ru.stalker.soc.R.drawable.hub_hero_anomaly, ru.stalker.soc.R.drawable.hub_tile_anomaly, ru.stalker.soc.R.drawable.hub_title_anomaly, "launcher_anomaly", true, false, false), new Game("ns", "НАРОДНАЯ СОЛЯНКА", Skin.accent("ns"), "ЗОНА БЕЗ КРАЁВ", "Тридцать восемь локаций и сотни заданий.\nЛегендарный мод на «Тень Чернобыля».", ru.stalker.soc.R.drawable.hub_hero_ns, ru.stalker.soc.R.drawable.hub_tile_ns, ru.stalker.soc.R.drawable.hub_title_ns, "launcher_ns", false, true, false), new Game("ts", "TRUE STALKER", Skin.accent("ts"), "ЗА КОРДОН", "Новый сюжет после «Зова Припяти».\nТринадцать локаций, озвучка и катсцены.", ru.stalker.soc.R.drawable.hub_hero_ts, ru.stalker.soc.R.drawable.hub_tile_ts, ru.stalker.soc.R.drawable.hub_title_ts, "launcher_ts", false, true, false)};
    private static final String[] MENU_PLACES = {"mp", "shop", "mods", "saves", null, "settings", "donate"};
    private static final Typeface COND = Typeface.create("sans-serif-condensed", 1);
    private static final Typeface COND_REG = Typeface.create("sans-serif-condensed", 0);
    private float k = 1.0f;
    private int googleState = 0;

    public HubActivity() {
        Game[] gameArr = GAMES;
        this.tiles = new Tile[gameArr.length];
        this.menu = new View[7];
        this.menuSlots = new PromoSlot[7];
        this.promoTick = new Runnable() { // from class: ru.stalker.hub.HubActivity.1
            @Override // java.lang.Runnable
            public void run() {
                String timeLeft;
                if (HubActivity.this.promoTimer == null) {
                    return;
                }
                long currentTimeMillis = HubActivity.this.promoEnds - System.currentTimeMillis();
                if (!HubActivity.this.promoSoon) {
                    timeLeft = HubActivity.timeLeft(currentTimeMillis);
                } else if (currentTimeMillis > 0) {
                    timeLeft = "через " + HubActivity.timeLeft(currentTimeMillis).substring(9);
                } else {
                    timeLeft = "";
                }
                HubActivity.this.promoTimer.setText(timeLeft);
                HubActivity.this.promoTimer.setVisibility(timeLeft.isEmpty() ? 8 : 0);
                if (timeLeft.isEmpty()) {
                    return;
                }
                HubActivity.this.ui.postDelayed(this, 1000L);
            }
        };
        this.online = -1;
        this.today = -1;
        this.prizeFund = -1;
        this.playing = filled(gameArr.length, -1);
        this.ui = new Handler(Looper.getMainLooper());
        this.newsRotate = new Runnable() { // from class: ru.stalker.hub.HubActivity.2
            @Override // java.lang.Runnable
            public void run() {
                HubActivity.this.newsTurn = !r0.newsTurn;
                HubActivity.this.applyPromo();
                HubActivity.this.ui.postDelayed(this, 8000L);
            }
        };
        this.afterImport = new ArrayList();
        this.helpSkipped = new HashSet();
        this.helpTick = new AnonymousClass3();
        this.onlineTick = new Runnable() { // from class: ru.stalker.hub.HubActivity.4
            @Override // java.lang.Runnable
            public void run() {
                HubActivity.this.fetchOnline();
                HubActivity.this.ui.postDelayed(this, HubActivity.ONLINE_PERIOD_MS);
            }
        };
    }

    static final class Game {
        final int accent;
        final String desc;
        final boolean donate;
        final int hero;
        final String id;
        final int logo;
        final boolean mods;
        final String prefs;
        final boolean saves;
        final String tagline;
        final int tile;
        final String title;

        Game(String str, String str2, int i, String str3, String str4, int i2, int i3, int i4, String str5, boolean z, boolean z2, boolean z3) {
            this.id = str;
            this.title = str2;
            this.accent = i;
            this.tagline = str3;
            this.desc = str4;
            this.hero = i2;
            this.tile = i3;
            this.logo = i4;
            this.prefs = str5;
            this.mods = z;
            this.saves = z2;
            this.donate = z3;
        }

        boolean localOnly() {
            return "gamma".equals(this.id);
        }
    }

    private static int[] filled(int i, int i2) {
        int[] iArr = new int[i];
        Arrays.fill(iArr, i2);
        return iArr;
    }

    /* renamed from: ru.stalker.hub.HubActivity$3, reason: invalid class name */
    class AnonymousClass3 implements Runnable {
        AnonymousClass3() {
        }

        @Override // java.lang.Runnable
        public void run() {
            final Context applicationContext = HubActivity.this.getApplicationContext();
            new Thread(new Runnable() { // from class: ru.stalker.hub.HubActivity$3$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    HubActivity.AnonymousClass3.this.m5714lambda$run$1$rustalkerhubHubActivity$3(applicationContext);
                }
            }, "hub-help").start();
            HubActivity.this.ui.postDelayed(this, 20000L);
        }

        /* renamed from: lambda$run$1$ru-stalker-hub-HubActivity$3, reason: not valid java name */
        /* synthetic */ void m5714lambda$run$1$rustalkerhubHubActivity$3(Context context) {
            JSONArray helpCalls = HubLinks.helpCalls(context);
            final JSONObject jSONObject = null;
            for (int i = 0; i < helpCalls.length() && jSONObject == null; i++) {
                JSONObject optJSONObject = helpCalls.optJSONObject(i);
                if (optJSONObject != null && !HubActivity.this.helpSkipped.contains(Integer.valueOf(optJSONObject.optInt("id"))) && optJSONObject.optString("game").matches("soc|cop|cs")) {
                    jSONObject = optJSONObject;
                }
            }
            HubActivity.this.ui.post(new Runnable() { // from class: ru.stalker.hub.HubActivity$3$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    HubActivity.AnonymousClass3.this.m5713lambda$run$0$rustalkerhubHubActivity$3(jSONObject);
                }
            });
        }

        /* renamed from: lambda$run$0$ru-stalker-hub-HubActivity$3, reason: not valid java name */
        /* synthetic */ void m5713lambda$run$0$rustalkerhubHubActivity$3(JSONObject jSONObject) {
            boolean z = HubActivity.this.helpNow != null;
            HubActivity.this.helpNow = jSONObject;
            HubActivity.this.helpAt = System.currentTimeMillis();
            if (z || jSONObject != null) {
                HubActivity.this.applyPromo();
            }
        }
    }

    @Override // android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        this.density = getResources().getDisplayMetrics().density;
        this.sel = indexOf(App.common().getString(PREF_GAME, "soc"));
        try {
            this.promoGames = new JSONObject(App.common().getString(PREF_PROMO, "{}")).optJSONObject("games");
        } catch (Exception unused) {
        }
        setContentView(buildRoot());
        immersive();
        HubLinks.refresh(this);
        HubLinks.sendCrash(this);
        startImport();
        HubLinks.checkUpdates(this, new Runnable() { // from class: ru.stalker.hub.HubActivity$$ExternalSyntheticLambda17
            @Override // java.lang.Runnable
            public final void run() {
                HubActivity.this.applyUpdate();
            }
        });
        if (bundle == null && getIntent().getBooleanExtra("show_update", false)) {
            this.ui.post(new Runnable() { // from class: ru.stalker.hub.HubActivity$$ExternalSyntheticLambda18
                @Override // java.lang.Runnable
                public final void run() {
                    HubActivity.this.showUpdateDialog();
                }
            });
        }
        if (bundle == null) {
            openNewsExtra(getIntent());
        }
        askNotifications();
        String stringExtra = getIntent().getStringExtra("game");
        if (stringExtra == null || bundle != null) {
            return;
        }
        Intent gameIntent = gameIntent(stringExtra);
        if (getIntent().getExtras() != null) {
            gameIntent.putExtras(getIntent().getExtras());
        }
        launch(gameIntent);
    }

    @Override // android.app.Activity
    public void onBackPressed() {
        if (this.reservePanel != null) {
            closeReserve();
        } else {
            super.onBackPressed();
        }
    }

    @Override // android.app.Activity
    protected void onResume() {
        super.onResume();
        App.common();
        immersive();
        TextView textView = this.status;
        if (textView != null) {
            textView.setText(statusText(GAMES[this.sel]));
        }
        applyReserve();
        this.ui.removeCallbacks(this.onlineTick);
        this.ui.post(this.onlineTick);
        this.ui.removeCallbacks(this.helpTick);
        this.ui.postDelayed(this.helpTick, 1500L);
        fetchGoogle();
        if (System.currentTimeMillis() - this.newsAt > 600000) {
            fetchNews();
        }
        if (this.newsBanner != null) {
            this.ui.removeCallbacks(this.newsRotate);
            this.ui.postDelayed(this.newsRotate, 8000L);
        }
    }

    @Override // android.app.Activity
    protected void onNewIntent(Intent intent) {
        super.onNewIntent(intent);
        setIntent(intent);
        int indexOf = indexOf(App.common().getString(PREF_GAME, GAMES[this.sel].id));
        if (indexOf != this.sel && this.content != null) {
            select(indexOf, true);
        }
        openNewsExtra(intent);
    }

    @Override // android.app.Activity
    protected void onPause() {
        super.onPause();
        this.ui.removeCallbacks(this.onlineTick);
        this.ui.removeCallbacks(this.helpTick);
        this.ui.removeCallbacks(this.promoTick);
        this.ui.removeCallbacks(this.newsRotate);
    }

    @Override // android.app.Activity, android.view.Window.Callback
    public void onWindowFocusChanged(boolean z) {
        super.onWindowFocusChanged(z);
        if (z) {
            immersive();
        }
    }

    private Intent gameIntent(String str) {
        return new Intent().setClassName(this, "ru.stalker." + str + ".LauncherActivity").putExtra("hub", true);
    }

    private void open(String str) {
        open(str, null);
    }

    private void open(String str, String str2) {
        Game game = GAMES[this.sel];
        if (!game.localOnly() || str.matches("controls|buttons|aim|gamepad")) {
            String str3 = ((!"donate".equals(str) || game.donate) && !"google".equals(str)) ? game.id : "soc";
            Intent putExtra = gameIntent(str3).putExtra("page", str).putExtra("no_dir", gameDir(gameOf(str3)) == null);
            if (str2 != null && !str2.isEmpty()) {
                putExtra.putExtra("sub", str2);
            }
            launch(putExtra);
        }
    }

    private void helpClick(String str) {
        String[] split = str.split(":");
        if (split.length == 3 && split[1].matches("soc|cop|cs")) {
            try {
                int parseInt = Integer.parseInt(split[2]);
                if (gameDir(gameOf(split[1])) == null) {
                    Toast.makeText(this, "Сначала установите эту игру — сигнал из неё", 1).show();
                    return;
                }
                this.helpSkipped.add(Integer.valueOf(parseInt));
                this.helpNow = null;
                applyPromo();
                launch(gameIntent(split[1]).putExtra("help_id", parseInt));
            } catch (NumberFormatException unused) {
            }
        }
    }

    private void startImport() {
        if (SettingsImport.pending(this)) {
            this.importing = true;
            final Context applicationContext = getApplicationContext();
            new Thread(new Runnable() { // from class: ru.stalker.hub.HubActivity$$ExternalSyntheticLambda39
                @Override // java.lang.Runnable
                public final void run() {
                    HubActivity.this.m5712lambda$startImport$1$rustalkerhubHubActivity(applicationContext);
                }
            }, "settings-import").start();
        }
    }

    /* renamed from: lambda$startImport$1$ru-stalker-hub-HubActivity, reason: not valid java name */
    /* synthetic */ void m5712lambda$startImport$1$rustalkerhubHubActivity(Context context) {
        final List<String> run = SettingsImport.run(context);
        this.ui.post(new Runnable() { // from class: ru.stalker.hub.HubActivity$$ExternalSyntheticLambda34
            @Override // java.lang.Runnable
            public final void run() {
                HubActivity.this.m5711lambda$startImport$0$rustalkerhubHubActivity(run);
            }
        });
    }

    /* renamed from: lambda$startImport$0$ru-stalker-hub-HubActivity, reason: not valid java name */
    /* synthetic */ void m5711lambda$startImport$0$rustalkerhubHubActivity(List list) {
        this.importing = false;
        if (!list.isEmpty()) {
            Toast.makeText(this, "Перенесено из прежних лаунчеров (" + TextUtils.join(", ", list) + "): папка игры, управление, раскладки и настройки", 1).show();
            TextView textView = this.status;
            if (textView != null) {
                textView.setText(statusText(GAMES[this.sel]));
            }
        }
        Iterator<Intent> it = this.afterImport.iterator();
        while (it.hasNext()) {
            startActivity(it.next());
        }
        this.afterImport.clear();
    }

    private void launch(Intent intent) {
        if (!this.importing) {
            startActivity(intent);
            return;
        }
        this.afterImport.clear();
        this.afterImport.add(intent);
        Toast.makeText(this, "Переносим настройки из прежних лаунчеров…", 0).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void openUrl(String str) {
        try {
            startActivity(new Intent("android.intent.action.VIEW", Uri.parse(str)));
        } catch (Exception unused) {
            Toast.makeText(this, str, 1).show();
        }
    }

    private void controlsMenu(View view) {
        PopupMenu popupMenu = new PopupMenu(this, view);
        String[] strArr = {"Схемы управления", "Редактор кнопок", "Помощь в наведении", "Геймпад"};
        final String[] strArr2 = {"controls", "buttons", "aim", "gamepad"};
        for (int i = 0; i < 4; i++) {
            popupMenu.getMenu().add(0, i, i, strArr[i]);
        }
        popupMenu.setOnMenuItemClickListener(new PopupMenu.OnMenuItemClickListener() { // from class: ru.stalker.hub.HubActivity$$ExternalSyntheticLambda21
            @Override // android.widget.PopupMenu.OnMenuItemClickListener
            public final boolean onMenuItemClick(MenuItem menuItem) {
                return HubActivity.this.m5688lambda$controlsMenu$2$rustalkerhubHubActivity(strArr2, menuItem);
            }
        });
        popupMenu.show();
    }

    /* renamed from: lambda$controlsMenu$2$ru-stalker-hub-HubActivity, reason: not valid java name */
    /* synthetic */ boolean m5688lambda$controlsMenu$2$rustalkerhubHubActivity(String[] strArr, MenuItem menuItem) {
        open(strArr[menuItem.getItemId()]);
        return true;
    }

    private void fetchGoogle() {
        new Thread(new Runnable() { // from class: ru.stalker.hub.HubActivity$$ExternalSyntheticLambda2
            @Override // java.lang.Runnable
            public final void run() {
                HubActivity.this.m5690lambda$fetchGoogle$4$rustalkerhubHubActivity();
            }
        }, "hub-google").start();
    }

    /* renamed from: lambda$fetchGoogle$4$ru-stalker-hub-HubActivity, reason: not valid java name */
    /* synthetic */ void m5690lambda$fetchGoogle$4$rustalkerhubHubActivity() {
        final Object[] google = HubLinks.google(getApplicationContext());
        if (google == null) {
            return;
        }
        this.ui.post(new Runnable() { // from class: ru.stalker.hub.HubActivity$$ExternalSyntheticLambda26
            @Override // java.lang.Runnable
            public final void run() {
                HubActivity.this.m5689lambda$fetchGoogle$3$rustalkerhubHubActivity(google);
            }
        });
    }

    /* renamed from: lambda$fetchGoogle$3$ru-stalker-hub-HubActivity, reason: not valid java name */
    /* synthetic */ void m5689lambda$fetchGoogle$3$rustalkerhubHubActivity(Object[] objArr) {
        this.googleState = ((Integer) objArr[0]).intValue();
        applyGoogle();
    }

    private void applyGoogle() {
        Pill pill = this.google;
        if (pill == null) {
            return;
        }
        pill.setVisibility(this.googleState == 0 ? 8 : 0);
        this.google.setText(this.googleState == 3 ? "ГУГЛ" : "ВОЙТИ");
    }

    private void playGame() {
        launch(gameIntent(GAMES[this.sel].id).putExtra("autoplay", true));
    }

    static Game gameOf(String str) {
        for (Game game : GAMES) {
            if (game.id.equals(str)) {
                return game;
            }
        }
        return GAMES[0];
    }

    private File gameDir(Game game) {
        String string = getSharedPreferences(game.prefs, 4).getString("game_dir", null);
        File file = string == null ? null : new File(string);
        if (file == null || !file.isDirectory()) {
            return null;
        }
        return file;
    }

    private String statusText(Game game) {
        String str;
        if (game.localOnly()) {
            return gammaText("Откройте игру, чтобы подключить файлы ГАММЫ");
        }
        File gameDir = gameDir(game);
        if (game.id.equals("ns")) {
            return nsStatus(gameDir);
        }
        String str2 = "";
        if (game.id.equals("cop")) {
            SharedPreferences sharedPreferences = getSharedPreferences(game.prefs, 4);
            if (!sharedPreferences.getBoolean("coc_mode", false)) {
                str = sharedPreferences.getBoolean("gunslinger_mode", false) ? "Gunslinger · " : "Call of Chernobyl 1.4.22 · ";
            }
            str2 = str;
        }
        if (gameDir == null) {
            return "игра не найдена — «ИГРАТЬ» поможет найти её или скачать";
        }
        return str2 + "игра найдена · " + gameDir.getName();
    }

    private String nsStatus(File file) {
        String str;
        if (file != null && NsGithub.complete(file)) {
            return "игра найдена · " + file.getName();
        }
        if (file != null) {
            long spaceNeeded = NsGithub.spaceNeeded(file);
            if (spaceNeeded > 0 && spaceNeeded < NsGithub.TOTAL) {
                return "скачана не до конца · осталось " + gb(spaceNeeded) + " ГБ — «ИГРАТЬ» → «Скачать» докачает";
            }
            if (spaceNeeded == 0) {
                return "игра найдена · " + file.getName();
            }
        }
        long usable = NsGithub.usable(new File(Environment.getExternalStorageDirectory(), "Download"));
        String gb = gb(37775951872L);
        if (usable > 0) {
            str = " (сейчас " + gb(usable) + ")";
        } else {
            str = "";
        }
        return "игра не найдена · нужно " + gb + " ГБ свободной памяти" + str + " — «ИГРАТЬ» поможет найти её или скачать";
    }

    private static String gb(long j) {
        return String.format(Locale.ROOT, "%.1f", Double.valueOf(j / 1.0E9d)).replace('.', ',');
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String gammaText(String str) {
        if (!"eng".equals(getSharedPreferences(gameOf("gamma").prefs, 4).getString("game_lang", "rus"))) {
            return str;
        }
        if (this.gammaEnglish == null) {
            try {
                InputStream open = getAssets().open("gamma/i18n/hub_en.json");
                try {
                    ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
                    try {
                        byte[] bArr = new byte[1024];
                        while (true) {
                            int read = open.read(bArr);
                            if (read == -1) {
                                break;
                            }
                            byteArrayOutputStream.write(bArr, 0, read);
                        }
                        this.gammaEnglish = new JSONObject(byteArrayOutputStream.toString("UTF-8"));
                        byteArrayOutputStream.close();
                        if (open != null) {
                            open.close();
                        }
                    } finally {
                    }
                } finally {
                }
            } catch (Exception unused) {
                this.gammaEnglish = new JSONObject();
            }
        }
        return this.gammaEnglish.optString(str, str);
    }

    private void select(int i, boolean z) {
        this.sel = i;
        Game game = GAMES[i];
        App.common().edit().putString(PREF_GAME, game.id).apply();
        if (z) {
            this.hero.animate().cancel();
            this.hero.setAlpha(0.35f);
            this.hero.setImageResource(game.hero);
            this.hero.animate().alpha(1.0f).setDuration(280L).start();
        } else {
            this.hero.setImageResource(game.hero);
        }
        boolean equals = "ns".equals(game.id);
        if (equals) {
            this.hero.setColorFilter(1929379840, PorterDuff.Mode.SRC_ATOP);
        } else {
            this.hero.clearColorFilter();
        }
        Shade shade = this.shade;
        if (shade != null) {
            shade.setStrong(equals);
        }
        if (this.content == null) {
            return;
        }
        boolean localOnly = game.localOnly();
        this.title.setImageResource(game.logo);
        this.title.setVisibility(localOnly ? 8 : 0);
        this.textTitle.setVisibility(localOnly ? 0 : 8);
        if (localOnly) {
            this.textTitle.setText(gammaText(game.title));
        }
        TextView textView = this.tagline;
        String str = game.tagline;
        if (localOnly) {
            str = gammaText(str);
        }
        textView.setText(str);
        TextView textView2 = this.desc;
        String str2 = game.desc;
        if (localOnly) {
            str2 = gammaText(str2);
        }
        textView2.setText(str2);
        this.status.setText(statusText(game));
        this.play.setAccent(game.accent);
        this.radar.setAccent(game.accent);
        this.onlineNum.setTextColor(game.accent);
        int i2 = 0;
        while (true) {
            Tile[] tileArr = this.tiles;
            boolean z2 = true;
            if (i2 >= tileArr.length) {
                break;
            }
            Tile tile = tileArr[i2];
            if (i2 != i) {
                z2 = false;
            }
            tile.setSelected(z2, GAMES[i2].accent);
            i2++;
        }
        this.menu[0].setVisibility((localOnly || "ns".equals(game.id) || "ts".equals(game.id)) ? 8 : 0);
        this.menu[1].setVisibility(localOnly ? 8 : 0);
        this.menu[2].setVisibility(game.mods ? 0 : 8);
        this.menu[3].setVisibility(game.saves ? 0 : 8);
        this.menu[5].setVisibility(localOnly ? 8 : 0);
        this.menu[6].setVisibility(localOnly ? 8 : 0);
        this.logLink.setVisibility(localOnly ? 8 : 0);
        this.links.setVisibility(localOnly ? 8 : 0);
        this.community.setVisibility(localOnly ? 8 : 0);
        applyGoogle();
        applyPromo();
    }

    private static String legendName(String str) {
        if (str == null) {
            str = "";
        }
        str.hashCode();
        switch (str) {
            case "burer":
                return "бюрер";
            case "controller":
                return "контролёр";
            case "pseudogiant":
                return "псевдогигант";
            default:
                return "кровосос";
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void fetchOnline() {
        new Thread(new Runnable() { // from class: ru.stalker.hub.HubActivity$$ExternalSyntheticLambda3
            @Override // java.lang.Runnable
            public final void run() {
                HubActivity.this.m5692lambda$fetchOnline$6$rustalkerhubHubActivity();
            }
        }, "hub-online").start();
    }

    /* renamed from: lambda$fetchOnline$6$ru-stalker-hub-HubActivity, reason: not valid java name */
    /* synthetic */ void m5692lambda$fetchOnline$6$rustalkerhubHubActivity() {
        final JSONObject json = getJson(ZONE_API);
        final JSONObject json2 = getJson(DAY_API);
        final JSONObject json3 = getJson(PROMO_API);
        final JSONObject json4 = getJson(PRIZES_API);
        this.ui.post(new Runnable() { // from class: ru.stalker.hub.HubActivity$$ExternalSyntheticLambda24
            @Override // java.lang.Runnable
            public final void run() {
                HubActivity.this.m5691lambda$fetchOnline$5$rustalkerhubHubActivity(json, json2, json4, json3);
            }
        });
    }

    /* renamed from: lambda$fetchOnline$5$ru-stalker-hub-HubActivity, reason: not valid java name */
    /* synthetic */ void m5691lambda$fetchOnline$5$rustalkerhubHubActivity(JSONObject jSONObject, JSONObject jSONObject2, JSONObject jSONObject3, JSONObject jSONObject4) {
        if (jSONObject != null) {
            this.online = jSONObject.optInt("online", -1);
            JSONObject optJSONObject = jSONObject.optJSONObject("playing");
            int i = 0;
            while (true) {
                Game[] gameArr = GAMES;
                if (i >= gameArr.length) {
                    break;
                }
                this.playing[i] = (optJSONObject == null || gameArr[i].localOnly()) ? -1 : optJSONObject.optInt(gameArr[i].id, -1);
                i++;
            }
            this.legendNow = jSONObject.optJSONObject("legend");
            this.legendDay = jSONObject.optJSONObject("legendDay");
        }
        if (jSONObject2 != null) {
            this.today = jSONObject2.optInt("today", -1);
        }
        if (jSONObject3 != null) {
            this.prizeFund = jSONObject3.optInt("fund", -1);
        }
        if (jSONObject4 != null && jSONObject4.optJSONObject("games") != null) {
            this.promoGames = jSONObject4.optJSONObject("games");
            App.common().edit().putString(PREF_PROMO, jSONObject4.toString()).apply();
        }
        applyOnline();
        applyPromo();
    }

    private static JSONObject getJson(String str) {
        Throwable th;
        HttpURLConnection httpURLConnection;
        try {
            httpURLConnection = Channel.open(str);
            try {
                httpURLConnection.setConnectTimeout(8000);
                httpURLConnection.setReadTimeout(10000);
                if (httpURLConnection.getResponseCode() != 200) {
                    if (httpURLConnection != null) {
                        httpURLConnection.disconnect();
                    }
                    return null;
                }
                InputStream inputStream = httpURLConnection.getInputStream();
                try {
                    ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
                    byte[] bArr = new byte[16384];
                    while (true) {
                        int read = inputStream.read(bArr);
                        if (read <= 0) {
                            break;
                        }
                        byteArrayOutputStream.write(bArr, 0, read);
                    }
                    JSONObject jSONObject = new JSONObject(byteArrayOutputStream.toString("UTF-8"));
                    if (inputStream != null) {
                        inputStream.close();
                    }
                    if (httpURLConnection != null) {
                        httpURLConnection.disconnect();
                    }
                    return jSONObject;
                } finally {
                }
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

    private void applyOnline() {
        String str;
        if (this.content == null) {
            return;
        }
        int i = 0;
        int i2 = 0;
        boolean z = false;
        for (int i3 : this.playing) {
            if (i3 >= 0) {
                i2 += i3;
                z = true;
            }
        }
        TextView textView = this.onlineNum;
        int i4 = this.online;
        textView.setText(i4 >= 0 ? group(i4) : "—");
        TextView textView2 = this.onlineCap;
        int i5 = this.online;
        if (i5 >= 0) {
            str = plural(i5, "СТАЛКЕР В СЕТИ", "СТАЛКЕРА В СЕТИ", "СТАЛКЕРОВ В СЕТИ") + (z ? "\n" + group(i2) + " В ИГРЕ" : "");
        } else {
            str = "В ЗОНЕ";
        }
        textView2.setText(str);
        TextView textView3 = this.onlineDay;
        int i6 = this.today;
        textView3.setText(i6 > 0 ? group(i6) + " ЗА СУТКИ  ›" : "СООБЩЕСТВО  ›");
        while (true) {
            Tile[] tileArr = this.tiles;
            if (i >= tileArr.length) {
                return;
            }
            Tile tile = tileArr[i];
            int[] iArr = this.playing;
            tile.setPlaying(i < iArr.length ? iArr[i] : -1);
            i++;
        }
    }

    private static boolean livePromo(JSONObject jSONObject, long j) {
        return jSONObject != null && jSONObject.optLong("ends", Long.MAX_VALUE) > j;
    }

    private JSONObject promoFor(String str, String str2, long j) {
        JSONArray optJSONArray = (this.promoGames == null || gameOf(str).localOnly()) ? null : this.promoGames.optJSONArray(str);
        if (optJSONArray != null && str2 != null) {
            for (int i = 0; i < optJSONArray.length(); i++) {
                JSONObject optJSONObject = optJSONArray.optJSONObject(i);
                if (livePromo(optJSONObject, j) && str2.equals(optJSONObject.optString("place")) && !optJSONObject.optString("text").isEmpty()) {
                    return optJSONObject;
                }
            }
        }
        return null;
    }

    private static int promoColor(JSONObject jSONObject, int i) {
        String optString = jSONObject.optString("color", "");
        try {
            if (optString.matches("#[0-9a-fA-F]{6}")) {
                return Color.parseColor(optString);
            }
        } catch (Exception unused) {
        }
        return i;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void showBadge(PromoBadge promoBadge, JSONObject jSONObject, int i) {
        if (promoBadge == null) {
            return;
        }
        if (jSONObject == null) {
            promoBadge.hide();
        } else {
            promoBadge.set(jSONObject.optString("text"), promoColor(jSONObject, i), PromoBadge.animOf(jSONObject.optString("anim")));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Can't wrap try/catch for region: R(40:35|(1:299)(1:43)|44|(1:46)(1:298)|47|(2:48|(1:1)(3:52|(2:63|64)|62))|(1:296)(1:72)|73|(2:(1:76)|292)(3:293|(1:295)|292)|(1:291)(2:80|(28:87|(1:289)(1:90)|91|(23:271|272|(2:274|275)(6:279|280|281|282|283|284)|276|(1:270)(1:102)|103|(1:105)|106|(1:269)(34:110|111|112|113|114|115|(1:265)|119|120|121|122|123|124|125|126|127|128|129|130|131|(1:133)(1:253)|134|(28:137|138|139|140|141|142|143|144|145|146|147|148|149|150|151|152|153|154|(6:156|157|158|159|(1:161)(1:233)|162)(1:237)|163|(17:166|167|168|169|170|171|172|173|174|175|176|177|(1:179)(1:222)|(2:181|(4:185|(2:189|190)|191|182))|196|(4:201|202|(1:204)(1:207)|205)|(2:210|211)(6:212|(1:214)(1:221)|215|(1:217)(1:220)|218|219))|231|177|(0)(0)|(0)|196|(4:201|202|(0)(0)|205)|(0)(0))|251|246|235|(17:166|167|168|169|170|171|172|173|174|175|176|177|(0)(0)|(0)|196|(0)|(0)(0))|231|177|(0)(0)|(0)|196|(0)|(0)(0))|260|255|(28:137|138|139|140|141|142|143|144|145|146|147|148|149|150|151|152|153|154|(0)(0)|163|(0)|231|177|(0)(0)|(0)|196|(0)|(0)(0))|251|246|235|(0)|231|177|(0)(0)|(0)|196|(0)|(0)(0))|94|95|96|(1:98)|270|103|(0)|106|(1:108)|269|260|255|(0)|251|246|235|(0)|231|177|(0)(0)|(0)|196|(0)|(0)(0)))|290|(0)|289|91|(0)|271|272|(0)(0)|276|(0)|270|103|(0)|106|(0)|269|260|255|(0)|251|246|235|(0)|231|177|(0)(0)|(0)|196|(0)|(0)(0)) */
    /* JADX WARN: Removed duplicated region for block: B:105:0x01fb  */
    /* JADX WARN: Removed duplicated region for block: B:108:0x0224  */
    /* JADX WARN: Removed duplicated region for block: B:136:0x02fa A[ADDED_TO_REGION] */
    /* JADX WARN: Removed duplicated region for block: B:156:0x035a A[Catch: JSONException -> 0x03bd, TRY_LEAVE, TryCatch #8 {JSONException -> 0x03bd, blocks: (B:154:0x033a, B:156:0x035a), top: B:153:0x033a }] */
    /* JADX WARN: Removed duplicated region for block: B:165:0x03e4 A[ADDED_TO_REGION] */
    /* JADX WARN: Removed duplicated region for block: B:179:0x0470  */
    /* JADX WARN: Removed duplicated region for block: B:181:0x047a  */
    /* JADX WARN: Removed duplicated region for block: B:198:0x04a4 A[ADDED_TO_REGION] */
    /* JADX WARN: Removed duplicated region for block: B:204:0x04b2 A[Catch: JSONException -> 0x04e5, TryCatch #3 {JSONException -> 0x04e5, blocks: (B:202:0x04aa, B:204:0x04b2, B:205:0x04c4, B:207:0x04c0), top: B:201:0x04aa }] */
    /* JADX WARN: Removed duplicated region for block: B:207:0x04c0 A[Catch: JSONException -> 0x04e5, TryCatch #3 {JSONException -> 0x04e5, blocks: (B:202:0x04aa, B:204:0x04b2, B:205:0x04c4, B:207:0x04c0), top: B:201:0x04aa }] */
    /* JADX WARN: Removed duplicated region for block: B:210:0x04e7  */
    /* JADX WARN: Removed duplicated region for block: B:212:0x04f6  */
    /* JADX WARN: Removed duplicated region for block: B:222:0x0472  */
    /* JADX WARN: Removed duplicated region for block: B:237:0x03a5  */
    /* JADX WARN: Removed duplicated region for block: B:274:0x0199  */
    /* JADX WARN: Removed duplicated region for block: B:279:0x01a4  */
    /* JADX WARN: Removed duplicated region for block: B:98:0x01ce  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public void applyPromo() {
        /*
            Method dump skipped, instructions count: 1437
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.hub.HubActivity.applyPromo():void");
    }

    private static String hm(long j) {
        return new SimpleDateFormat("HH:mm", Locale.ROOT).format(new Date(j));
    }

    static String timeLeft(long j) {
        if (j <= 0) {
            return "";
        }
        long j2 = j / 1000;
        long j3 = j2 / 3600;
        if (j3 >= 48) {
            return "ещё " + (j3 / 24) + " дн.";
        }
        return String.format(Locale.ROOT, "до конца %d:%02d:%02d", Long.valueOf(j3), Long.valueOf((j2 / 60) % 60), Long.valueOf(j2 % 60));
    }

    private View promoLineView() {
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        linearLayout.setPadding(u(4.0f), 0, u(12.0f), 0);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(-1291186934);
        gradientDrawable.setCornerRadius(u(14.0f));
        gradientDrawable.setStroke(Math.max(1, u(1.0f)), 1442840575);
        linearLayout.setBackground(gradientDrawable);
        PromoBadge promoBadge = new PromoBadge(this, this.density * this.k);
        this.promoBadge = promoBadge;
        linearLayout.addView(promoBadge, new LinearLayout.LayoutParams(-2, -2));
        Typeface typeface = COND;
        TextView text = text(11.5f, -987936, typeface);
        this.promoText = text;
        text.setSingleLine(true);
        this.promoText.setEllipsize(TextUtils.TruncateAt.END);
        this.promoText.setMaxWidth(u(330.0f));
        this.promoText.setLetterSpacing(0.03f);
        linearLayout.addView(this.promoText, wrap(0, u(4.0f)));
        TextView text2 = text(12.0f, -1, typeface);
        this.promoTimer = text2;
        text2.setSingleLine(true);
        this.promoTimer.setLetterSpacing(0.04f);
        this.promoTimer.setVisibility(8);
        linearLayout.addView(this.promoTimer, wrap(0, u(10.0f)));
        linearLayout.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.hub.HubActivity$$ExternalSyntheticLambda19
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                HubActivity.this.m5702lambda$promoLineView$7$rustalkerhubHubActivity(view);
            }
        });
        linearLayout.setVisibility(8);
        this.promoLine = linearLayout;
        return linearLayout;
    }

    /* renamed from: lambda$promoLineView$7$ru-stalker-hub-HubActivity, reason: not valid java name */
    /* synthetic */ void m5702lambda$promoLineView$7$rustalkerhubHubActivity(View view) {
        String str = this.promoPlace;
        if (str != null && str.startsWith("help:")) {
            helpClick(this.promoPlace);
            return;
        }
        if ("news".equals(this.promoPlace)) {
            newsBannerClick();
            return;
        }
        String str2 = this.promoPlace;
        if (str2 == null || !str2.matches("shop|mp|social|donate|saves|settings|mods")) {
            return;
        }
        open(this.promoPlace);
    }

    private void fetchNews() {
        this.newsAt = System.currentTimeMillis();
        HubNews.fetchAsync(this, HubNews.playerGames(this, GAMES[this.sel].id), new Consumer() { // from class: ru.stalker.hub.HubActivity$$ExternalSyntheticLambda23
            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                HubActivity.this.onNews((List) obj);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void onNews(List<HubNews.Item> list) {
        if (isFinishing() || isDestroyed()) {
            return;
        }
        final ArrayList arrayList = new ArrayList();
        HubNews.Item item = null;
        HubNews.Item item2 = null;
        for (HubNews.Item item3 : list) {
            if ("banner".equals(item3.kind) && item == null) {
                item = item3;
            }
            if (HubNews.isWindow(item3) && item2 == null && HubNews.isDue(item3)) {
                item2 = item3;
            }
            if ("notification".equals(item3.kind)) {
                arrayList.add(item3);
            }
        }
        this.newsBanner = item;
        if (item != null && HubNews.isDue(item)) {
            HubNews.markShown(item);
        }
        this.ui.removeCallbacks(this.newsRotate);
        if (item != null) {
            this.ui.postDelayed(this.newsRotate, 8000L);
        }
        applyPromo();
        final boolean z = item2 != null && m5700lambda$openNewsExtra$10$rustalkerhubHubActivity(item2);
        if (arrayList.isEmpty()) {
            return;
        }
        final Context applicationContext = getApplicationContext();
        new Thread(new Runnable() { // from class: ru.stalker.hub.HubActivity$$ExternalSyntheticLambda15
            @Override // java.lang.Runnable
            public final void run() {
                HubActivity.this.m5699lambda$onNews$9$rustalkerhubHubActivity(applicationContext, arrayList, z);
            }
        }, "hub-news-notify").start();
    }

    /* renamed from: lambda$onNews$9$ru-stalker-hub-HubActivity, reason: not valid java name */
    /* synthetic */ void m5699lambda$onNews$9$rustalkerhubHubActivity(Context context, List list, boolean z) {
        final List<HubNews.Item> notifyItems = HubNews.notifyItems(context, list);
        if (notifyItems.isEmpty() || z) {
            return;
        }
        this.ui.post(new Runnable() { // from class: ru.stalker.hub.HubActivity$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                HubActivity.this.m5698lambda$onNews$8$rustalkerhubHubActivity(notifyItems);
            }
        });
    }

    /* renamed from: lambda$onNews$8$ru-stalker-hub-HubActivity, reason: not valid java name */
    /* synthetic */ void m5698lambda$onNews$8$rustalkerhubHubActivity(List list) {
        HubNews.Item item = (HubNews.Item) list.get(0);
        if (m5700lambda$openNewsExtra$10$rustalkerhubHubActivity(item)) {
            HubNews.markNotified(item);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* renamed from: showNews, reason: merged with bridge method [inline-methods] */
    public boolean m5700lambda$openNewsExtra$10$rustalkerhubHubActivity(HubNews.Item item) {
        if (isFinishing() || isDestroyed() || this.importing) {
            return false;
        }
        Dialog dialog = this.newsDialog;
        if (dialog != null && dialog.isShowing()) {
            return false;
        }
        this.newsDialog = HubNews.show(this, item, GAMES[this.sel].accent, this.density * this.k, new HubNews.Actions() { // from class: ru.stalker.hub.HubActivity.5
            @Override // ru.stalker.hub.HubNews.Actions
            public void app(String str) {
                HubActivity.this.newsApp(str);
            }

            @Override // ru.stalker.hub.HubNews.Actions
            public void url(String str) {
                HubActivity hubActivity = HubActivity.this;
                if ("download".equals(str)) {
                    str = HubLinks.downloadUrl(HubActivity.this);
                }
                hubActivity.openUrl(str);
            }
        });
        return true;
    }

    private void newsBannerClick() {
        HubNews.Item item = this.newsBanner;
        if (item == null) {
            return;
        }
        String str = item.buttons.isEmpty() ? "" : item.buttons.get(0).url;
        if (str != null && !str.isEmpty() && item.body.isEmpty()) {
            HubNews.markClicked(item, true);
            if (str.startsWith("app:")) {
                newsApp(str.substring(4));
                return;
            }
            if ("download".equals(str)) {
                str = HubLinks.downloadUrl(this);
            }
            openUrl(str);
            return;
        }
        m5700lambda$openNewsExtra$10$rustalkerhubHubActivity(item);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code restructure failed: missing block: B:62:0x00bd, code lost:
    
        if (r4.equals("social") == false) goto L27;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public void newsApp(java.lang.String r8) {
        /*
            Method dump skipped, instructions count: 278
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.hub.HubActivity.newsApp(java.lang.String):void");
    }

    private void openNewsExtra(Intent intent) {
        String stringExtra = intent == null ? null : intent.getStringExtra("hub_news");
        if (stringExtra == null) {
            return;
        }
        intent.removeExtra("hub_news");
        try {
            final HubNews.Item parse = HubNews.parse(new JSONObject(stringExtra));
            if (parse == null) {
                return;
            }
            HubNews.markClicked(parse, true);
            parse.kind = "dialog";
            new Thread(new Runnable() { // from class: ru.stalker.hub.HubActivity$$ExternalSyntheticLambda9
                @Override // java.lang.Runnable
                public final void run() {
                    HubActivity.this.m5701lambda$openNewsExtra$11$rustalkerhubHubActivity(parse);
                }
            }, "hub-news-open").start();
        } catch (Exception unused) {
        }
    }

    /* renamed from: lambda$openNewsExtra$11$ru-stalker-hub-HubActivity, reason: not valid java name */
    /* synthetic */ void m5701lambda$openNewsExtra$11$rustalkerhubHubActivity(final HubNews.Item item) {
        HubNews.loadImageInto(item);
        this.ui.post(new Runnable() { // from class: ru.stalker.hub.HubActivity$$ExternalSyntheticLambda38
            @Override // java.lang.Runnable
            public final void run() {
                HubActivity.this.m5700lambda$openNewsExtra$10$rustalkerhubHubActivity(item);
            }
        });
    }

    private void askNotifications() {
        if (Build.VERSION.SDK_INT < 33 || App.common().getBoolean("notif_asked", false) || checkSelfPermission("android.permission.POST_NOTIFICATIONS") == 0) {
            return;
        }
        App.common().edit().putBoolean("notif_asked", true).apply();
        this.ui.postDelayed(new Runnable() { // from class: ru.stalker.hub.HubActivity$$ExternalSyntheticLambda40
            @Override // java.lang.Runnable
            public final void run() {
                HubActivity.this.m5680lambda$askNotifications$12$rustalkerhubHubActivity();
            }
        }, 1500L);
    }

    /* renamed from: lambda$askNotifications$12$ru-stalker-hub-HubActivity, reason: not valid java name */
    /* synthetic */ void m5680lambda$askNotifications$12$rustalkerhubHubActivity() {
        if (isFinishing()) {
            return;
        }
        requestPermissions(new String[]{"android.permission.POST_NOTIFICATIONS"}, 51);
    }

    /* renamed from: ru.stalker.hub.HubActivity$6, reason: invalid class name */
    class AnonymousClass6 extends FrameLayout {
        AnonymousClass6(Context context) {
            super(context);
        }

        @Override // android.view.View
        protected void onSizeChanged(int i, int i2, int i3, int i4) {
            super.onSizeChanged(i, i2, i3, i4);
            final HubActivity hubActivity = HubActivity.this;
            post(new Runnable() { // from class: ru.stalker.hub.HubActivity$6$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    HubActivity.this.rebuild();
                }
            });
        }
    }

    private View buildRoot() {
        AnonymousClass6 anonymousClass6 = new AnonymousClass6(this);
        this.root = anonymousClass6;
        anonymousClass6.setBackgroundColor(-16777216);
        ImageView imageView = new ImageView(this);
        this.hero = imageView;
        imageView.setScaleType(ImageView.ScaleType.CENTER_CROP);
        this.root.addView(this.hero, match());
        Shade shade = new Shade(this);
        this.shade = shade;
        this.root.addView(shade, match());
        this.root.setOnApplyWindowInsetsListener(new View.OnApplyWindowInsetsListener() { // from class: ru.stalker.hub.HubActivity$$ExternalSyntheticLambda37
            @Override // android.view.View.OnApplyWindowInsetsListener
            public final WindowInsets onApplyWindowInsets(View view, WindowInsets windowInsets) {
                return HubActivity.this.m5686lambda$buildRoot$13$rustalkerhubHubActivity(view, windowInsets);
            }
        });
        this.hero.setImageResource(GAMES[this.sel].hero);
        return this.root;
    }

    /* renamed from: lambda$buildRoot$13$ru-stalker-hub-HubActivity, reason: not valid java name */
    /* synthetic */ WindowInsets m5686lambda$buildRoot$13$rustalkerhubHubActivity(View view, WindowInsets windowInsets) {
        int i;
        int i2;
        DisplayCutout displayCutout;
        if (Build.VERSION.SDK_INT < 28 || (displayCutout = windowInsets.getDisplayCutout()) == null) {
            i = 0;
            i2 = 0;
        } else {
            i2 = displayCutout.getSafeInsetLeft();
            i = displayCutout.getSafeInsetRight();
        }
        if (i2 == this.cutL && i == this.cutR) {
            return windowInsets;
        }
        this.cutL = i2;
        this.cutR = i;
        this.builtW = 0;
        view.post(new Runnable() { // from class: ru.stalker.hub.HubActivity$$ExternalSyntheticLambda10
            @Override // java.lang.Runnable
            public final void run() {
                HubActivity.this.rebuild();
            }
        });
        return windowInsets;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void rebuild() {
        int width = this.root.getWidth();
        int height = this.root.getHeight();
        if (width == 0 || height == 0) {
            return;
        }
        if (width == this.builtW && height == this.builtH && this.content != null) {
            return;
        }
        this.builtW = width;
        this.builtH = height;
        float f = (width - this.cutL) - this.cutR;
        float f2 = this.density;
        this.k = Math.max(0.68f, Math.min(1.4f, Math.min((height / f2) / 430.0f, (f / f2) / 980.0f)));
        View view = this.content;
        if (view != null) {
            this.root.removeView(view);
        }
        View buildContent = buildContent();
        this.content = buildContent;
        this.root.addView(buildContent, match());
        if (this.reservePanel != null) {
            closeReserve();
            this.ui.post(new Runnable() { // from class: ru.stalker.hub.HubActivity$$ExternalSyntheticLambda20
                @Override // java.lang.Runnable
                public final void run() {
                    HubActivity.this.showReserve();
                }
            });
        }
        select(this.sel, false);
        applyOnline();
        applyPromo();
        applyUpdate();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void applyUpdate() {
        if (this.updatePill == null) {
            return;
        }
        String[] update = HubLinks.update(this);
        this.updatePill.setVisibility(update == null ? 8 : 0);
        if (update != null) {
            this.updatePill.setText("ОБНОВЛЕНИЕ  " + update[0]);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showUpdateDialog() {
        final String[] update = HubLinks.update(this);
        if (update == null || isFinishing()) {
            return;
        }
        HubLinks.cancelUpdateNotice(this);
        String plain = HubNews.plain(update[1]);
        AlertDialog.Builder title = new AlertDialog.Builder(this, android.R.style.Theme.DeviceDefault.Dialog.Alert).setTitle("Доступна версия " + update[0]);
        String str = update[3];
        String str2 = update[0];
        if (plain.isEmpty()) {
            plain = "Список изменений — на сайте.";
        }
        title.setMessage("Установлена " + str + ", вышла " + str2 + ".\n\n" + plain + "\n\nУстановите поверх — настройки, раскладки и сохранения всех четырёх игр останутся.").setPositiveButton("Скачать", new DialogInterface.OnClickListener() { // from class: ru.stalker.hub.HubActivity$$ExternalSyntheticLambda35
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                HubActivity.this.m5709lambda$showUpdateDialog$14$rustalkerhubHubActivity(update, dialogInterface, i);
            }
        }).setNeutralButton("Сайт", new DialogInterface.OnClickListener() { // from class: ru.stalker.hub.HubActivity$$ExternalSyntheticLambda36
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                HubActivity.this.m5710lambda$showUpdateDialog$15$rustalkerhubHubActivity(update, dialogInterface, i);
            }
        }).setNegativeButton("Позже", (DialogInterface.OnClickListener) null).show();
    }

    /* renamed from: lambda$showUpdateDialog$14$ru-stalker-hub-HubActivity, reason: not valid java name */
    /* synthetic */ void m5709lambda$showUpdateDialog$14$rustalkerhubHubActivity(String[] strArr, DialogInterface dialogInterface, int i) {
        if (HubLinks.downloadUpdate(this)) {
            return;
        }
        openUrl(strArr[2]);
    }

    /* renamed from: lambda$showUpdateDialog$15$ru-stalker-hub-HubActivity, reason: not valid java name */
    /* synthetic */ void m5710lambda$showUpdateDialog$15$rustalkerhubHubActivity(String[] strArr, DialogInterface dialogInterface, int i) {
        openUrl(strArr[2]);
    }

    private View buildContent() {
        LinearLayout linearLayout = new LinearLayout(this);
        int i = 1;
        linearLayout.setOrientation(1);
        linearLayout.setPadding(this.cutL + u(22.0f), u(10.0f), this.cutR + u(22.0f), u(12.0f));
        LinearLayout linearLayout2 = new LinearLayout(this);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        ImageView imageView = new ImageView(this);
        imageView.setImageResource(ru.stalker.soc.R.drawable.hub_logo);
        imageView.setAdjustViewBounds(true);
        linearLayout2.addView(imageView, new LinearLayout.LayoutParams(-2, u(34.0f)));
        TextView text = text(10.5f, -15724528, COND);
        this.updatePill = text;
        text.setLetterSpacing(0.06f);
        this.updatePill.setPadding(u(10.0f), u(5.0f), u(10.0f), u(5.0f));
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setCornerRadius(u(12.0f));
        gradientDrawable.setColor(-868018);
        this.updatePill.setBackground(gradientDrawable);
        this.updatePill.setVisibility(8);
        this.updatePill.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.hub.HubActivity$$ExternalSyntheticLambda4
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                HubActivity.this.m5681lambda$buildContent$16$rustalkerhubHubActivity(view);
            }
        });
        linearLayout2.addView(this.updatePill, wrap(0, u(12.0f)));
        HorizontalScrollView horizontalScrollView = new HorizontalScrollView(this);
        horizontalScrollView.setHorizontalScrollBarEnabled(false);
        horizontalScrollView.setFillViewport(true);
        horizontalScrollView.setClipChildren(true);
        horizontalScrollView.setOutlineProvider(ViewOutlineProvider.BOUNDS);
        horizontalScrollView.setClipToOutline(true);
        LinearLayout linearLayout3 = new LinearLayout(this);
        linearLayout3.setOrientation(0);
        linearLayout3.setGravity(8388629);
        linearLayout3.setClipChildren(false);
        horizontalScrollView.addView(linearLayout3, new FrameLayout.LayoutParams(-1, u(40.0f)));
        linearLayout2.addView(horizontalScrollView, new LinearLayout.LayoutParams(0, u(40.0f), 1.0f));
        String[] strArr = {"СЕТЕВАЯ ИГРА", "МАГАЗИН", "МОДЫ", "СОХРАНЕНИЯ", "УПРАВЛЕНИЕ", "НАСТРОЙКИ", "ПОЖЕРТВОВАТЬ"};
        String[] strArr2 = {"mp", "shop", "mods", "saves", null, "settings", "donate"};
        int i2 = 0;
        while (i2 < 7) {
            final String str = strArr2[i2];
            LinearLayout menuItem = menuItem(i2, strArr[i2]);
            PromoSlot promoSlot = new PromoSlot(this, menuItem, (TextView) menuItem.getChildAt(i), this.density * this.k);
            this.menuSlots[i2] = promoSlot;
            promoSlot.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.hub.HubActivity$$ExternalSyntheticLambda5
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    HubActivity.this.m5682lambda$buildContent$17$rustalkerhubHubActivity(str, view);
                }
            });
            this.menu[i2] = promoSlot;
            linearLayout3.addView(promoSlot, new LinearLayout.LayoutParams(-2, u(40.0f)));
            i2++;
            i = 1;
        }
        linearLayout2.setClipChildren(false);
        linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(-1, u(40.0f)));
        FrameLayout frameLayout = new FrameLayout(this);
        LinearLayout linearLayout4 = new LinearLayout(this);
        linearLayout4.setOrientation(1);
        linearLayout4.setClipChildren(false);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, u(28.0f));
        layoutParams.bottomMargin = u(6.0f);
        linearLayout4.addView(promoLineView(), layoutParams);
        ImageView imageView2 = new ImageView(this);
        this.title = imageView2;
        imageView2.setAdjustViewBounds(true);
        this.title.setScaleType(ImageView.ScaleType.FIT_START);
        FrameLayout frameLayout2 = new FrameLayout(this);
        frameLayout2.addView(this.title, match());
        Typeface typeface = COND;
        TextView text2 = text(50.0f, -856350, typeface);
        this.textTitle = text2;
        text2.setGravity(16);
        this.textTitle.setShadowLayer(u(4.0f), 0.0f, 0.0f, -16777216);
        frameLayout2.addView(this.textTitle, match());
        linearLayout4.addView(frameLayout2, new LinearLayout.LayoutParams(u(330.0f), u(56.0f)));
        Typeface typeface2 = COND_REG;
        TextView text3 = text(13.0f, -2566968, typeface2);
        this.tagline = text3;
        text3.setLetterSpacing(0.32f);
        linearLayout4.addView(this.tagline, wrap(u(7.0f), 0));
        TextView text4 = text(14.0f, -1514280, typeface2);
        this.desc = text4;
        text4.setLineSpacing(0.0f, 1.1f);
        linearLayout4.addView(this.desc, wrap(u(9.0f), 0));
        PlayButton playButton = new PlayButton(this);
        this.play = playButton;
        playButton.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.hub.HubActivity$$ExternalSyntheticLambda6
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                HubActivity.this.m5683lambda$buildContent$18$rustalkerhubHubActivity(view);
            }
        });
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(u(220.0f), u(56.0f));
        layoutParams2.topMargin = u(12.0f);
        layoutParams2.leftMargin = -u(7.0f);
        linearLayout4.addView(this.play, layoutParams2);
        LinearLayout linearLayout5 = new LinearLayout(this);
        linearLayout5.setOrientation(0);
        linearLayout5.setGravity(16);
        TextView text5 = text(11.0f, -6514548, typeface2);
        this.status = text5;
        linearLayout5.addView(text5);
        TextView text6 = text(11.0f, -3619656, typeface);
        text6.setText("   ·   ЖУРНАЛ ›");
        text6.setPadding(0, u(4.0f), u(6.0f), u(4.0f));
        text6.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.hub.HubActivity$$ExternalSyntheticLambda7
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                HubActivity.this.m5684lambda$buildContent$19$rustalkerhubHubActivity(view);
            }
        });
        linearLayout5.addView(text6);
        this.logLink = text6;
        linearLayout4.addView(linearLayout5, wrap(u(1.0f), u(2.0f)));
        View linksRow = linksRow();
        this.links = linksRow;
        linearLayout4.addView(linksRow, wrap(u(9.0f), 0));
        FrameLayout.LayoutParams layoutParams3 = new FrameLayout.LayoutParams(-2, -2, 8388627);
        layoutParams3.leftMargin = u(4.0f);
        frameLayout.addView(linearLayout4, layoutParams3);
        FrameLayout frameLayout3 = new FrameLayout(this);
        frameLayout3.setClipChildren(false);
        frameLayout3.addView(communityCard(), match());
        this.socialBadge = new PromoBadge(this, this.density * this.k);
        FrameLayout.LayoutParams layoutParams4 = new FrameLayout.LayoutParams(-2, -2, 8388661);
        layoutParams4.topMargin = -u(10.0f);
        layoutParams4.rightMargin = -u(6.0f);
        frameLayout3.addView(this.socialBadge, layoutParams4);
        frameLayout.setClipChildren(false);
        LinearLayout linearLayout6 = new LinearLayout(this);
        linearLayout6.setOrientation(1);
        linearLayout6.setClipChildren(false);
        linearLayout6.addView(frameLayout3, new LinearLayout.LayoutParams(-1, -2));
        LinearLayout.LayoutParams layoutParams5 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams5.topMargin = u(8.0f);
        linearLayout6.addView(netButton(), layoutParams5);
        frameLayout.addView(linearLayout6, new FrameLayout.LayoutParams(u(156.0f), -2, 8388629));
        this.community = linearLayout6;
        linearLayout.addView(frameLayout, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        LinearLayout linearLayout7 = new LinearLayout(this);
        linearLayout7.setOrientation(0);
        linearLayout7.setClipChildren(false);
        final int i3 = 0;
        while (true) {
            Game[] gameArr = GAMES;
            if (i3 < gameArr.length) {
                Tile tile = new Tile(this, gameArr[i3]);
                tile.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.hub.HubActivity$$ExternalSyntheticLambda8
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        HubActivity.this.m5685lambda$buildContent$20$rustalkerhubHubActivity(i3, view);
                    }
                });
                this.tiles[i3] = tile;
                LinearLayout.LayoutParams layoutParams6 = new LinearLayout.LayoutParams(0, -1, 1.0f);
                layoutParams6.setMargins(i3 == 0 ? 0 : u(7.0f), 0, i3 == gameArr.length + (-1) ? 0 : u(7.0f), 0);
                linearLayout7.addView(tile, layoutParams6);
                i3++;
            } else {
                LinearLayout.LayoutParams layoutParams7 = new LinearLayout.LayoutParams(-1, u(84.0f));
                layoutParams7.topMargin = u(8.0f);
                linearLayout.addView(linearLayout7, layoutParams7);
                linearLayout.setClipChildren(false);
                linearLayout.setClipToPadding(false);
                return linearLayout;
            }
        }
    }

    /* renamed from: lambda$buildContent$16$ru-stalker-hub-HubActivity, reason: not valid java name */
    /* synthetic */ void m5681lambda$buildContent$16$rustalkerhubHubActivity(View view) {
        showUpdateDialog();
    }

    /* renamed from: lambda$buildContent$17$ru-stalker-hub-HubActivity, reason: not valid java name */
    /* synthetic */ void m5682lambda$buildContent$17$rustalkerhubHubActivity(String str, View view) {
        if (str == null) {
            controlsMenu(view);
        } else {
            open(str);
        }
    }

    /* renamed from: lambda$buildContent$18$ru-stalker-hub-HubActivity, reason: not valid java name */
    /* synthetic */ void m5683lambda$buildContent$18$rustalkerhubHubActivity(View view) {
        playGame();
    }

    /* renamed from: lambda$buildContent$19$ru-stalker-hub-HubActivity, reason: not valid java name */
    /* synthetic */ void m5684lambda$buildContent$19$rustalkerhubHubActivity(View view) {
        open("log");
    }

    /* renamed from: lambda$buildContent$20$ru-stalker-hub-HubActivity, reason: not valid java name */
    /* synthetic */ void m5685lambda$buildContent$20$rustalkerhubHubActivity(int i, View view) {
        if (i != this.sel) {
            select(i, true);
        }
    }

    private View linksRow() {
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        Pill pill = new Pill(this, 0, "ВКОНТАКТЕ");
        pill.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.hub.HubActivity$$ExternalSyntheticLambda11
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                HubActivity.this.m5693lambda$linksRow$21$rustalkerhubHubActivity(view);
            }
        });
        linearLayout.addView(pill, new LinearLayout.LayoutParams(-2, u(32.0f)));
        Pill pill2 = new Pill(this, 1, "ТЕЛЕГРАМ");
        pill2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.hub.HubActivity$$ExternalSyntheticLambda12
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                HubActivity.this.m5694lambda$linksRow$22$rustalkerhubHubActivity(view);
            }
        });
        linearLayout.addView(pill2, pillLp());
        Pill pill3 = new Pill(this, 2, "ВОЙТИ");
        this.google = pill3;
        pill3.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.hub.HubActivity$$ExternalSyntheticLambda13
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                HubActivity.this.m5695lambda$linksRow$23$rustalkerhubHubActivity(view);
            }
        });
        linearLayout.addView(this.google, pillLp());
        Pill pill4 = new Pill(this, 3, HubLinks.siteName());
        pill4.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.hub.HubActivity$$ExternalSyntheticLambda14
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                HubActivity.this.m5696lambda$linksRow$24$rustalkerhubHubActivity(view);
            }
        });
        linearLayout.addView(pill4, pillLp());
        applyGoogle();
        return linearLayout;
    }

    /* renamed from: lambda$linksRow$21$ru-stalker-hub-HubActivity, reason: not valid java name */
    /* synthetic */ void m5693lambda$linksRow$21$rustalkerhubHubActivity(View view) {
        openUrl(HubLinks.vk(this));
    }

    /* renamed from: lambda$linksRow$22$ru-stalker-hub-HubActivity, reason: not valid java name */
    /* synthetic */ void m5694lambda$linksRow$22$rustalkerhubHubActivity(View view) {
        openUrl(HubLinks.channel(this));
    }

    /* renamed from: lambda$linksRow$23$ru-stalker-hub-HubActivity, reason: not valid java name */
    /* synthetic */ void m5695lambda$linksRow$23$rustalkerhubHubActivity(View view) {
        open("google");
    }

    /* renamed from: lambda$linksRow$24$ru-stalker-hub-HubActivity, reason: not valid java name */
    /* synthetic */ void m5696lambda$linksRow$24$rustalkerhubHubActivity(View view) {
        openUrl(HubLinks.site());
    }

    private View netButton() {
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        linearLayout.setPadding(u(12.0f), u(8.0f), u(10.0f), u(8.0f));
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(-703852788);
        gradientDrawable.setCornerRadius(u(12.0f));
        gradientDrawable.setStroke(Math.max(1, u(1.0f)), 872415231);
        linearLayout.setBackground(gradientDrawable);
        SignalBars signalBars = new SignalBars(this);
        this.netIcon = signalBars;
        linearLayout.addView(signalBars, new LinearLayout.LayoutParams(u(22.0f), u(20.0f)));
        LinearLayout linearLayout2 = new LinearLayout(this);
        linearLayout2.setOrientation(1);
        Typeface typeface = COND;
        TextView text = text(9.5f, -5725032, typeface);
        text.setText("СВЯЗЬ С СЕРВЕРОМ");
        text.setSingleLine(true);
        linearLayout2.addView(text);
        TextView text2 = text(12.5f, -987936, typeface);
        this.netState = text2;
        text2.setSingleLine(true);
        linearLayout2.addView(this.netState, wrap(u(2.0f), 0));
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, -2, 1.0f);
        layoutParams.leftMargin = u(9.0f);
        linearLayout.addView(linearLayout2, layoutParams);
        TextView text3 = text(13.0f, -5725032, typeface);
        text3.setText("›");
        linearLayout.addView(text3);
        linearLayout.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.hub.HubActivity$$ExternalSyntheticLambda16
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                HubActivity.this.m5697lambda$netButton$25$rustalkerhubHubActivity(view);
            }
        });
        applyReserve();
        return linearLayout;
    }

    /* renamed from: lambda$netButton$25$ru-stalker-hub-HubActivity, reason: not valid java name */
    /* synthetic */ void m5697lambda$netButton$25$rustalkerhubHubActivity(View view) {
        showReserve();
    }

    private void applyReserve() {
        if (this.netState == null) {
            return;
        }
        boolean on = Channel.on();
        this.netState.setText(on ? "ЧЕРЕЗ ЯНДЕКС" : "НАПРЯМУЮ");
        this.netState.setTextColor(on ? -6561670 : -987936);
        SignalBars signalBars = this.netIcon;
        if (signalBars != null) {
            signalBars.setColor(on ? -6561670 : -1514280);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showReserve() {
        if (this.reservePanel != null) {
            return;
        }
        FrameLayout frameLayout = new FrameLayout(this);
        frameLayout.setBackgroundColor(-939524096);
        frameLayout.setClickable(true);
        frameLayout.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.hub.HubActivity$$ExternalSyntheticLambda27
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                HubActivity.this.m5703lambda$showReserve$26$rustalkerhubHubActivity(view);
            }
        });
        ScrollView scrollView = new ScrollView(this);
        scrollView.setVerticalScrollBarEnabled(false);
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(u(22.0f), u(18.0f), u(22.0f), u(18.0f));
        linearLayout.setClickable(true);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(-183495664);
        gradientDrawable.setCornerRadius(u(12.0f));
        gradientDrawable.setStroke(Math.max(1, u(1.0f)), 1441972558);
        linearLayout.setBackground(gradientDrawable);
        LinearLayout linearLayout2 = new LinearLayout(this);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        SignalBars signalBars = new SignalBars(this);
        signalBars.setColor(-868018);
        linearLayout2.addView(signalBars, new LinearLayout.LayoutParams(u(28.0f), u(24.0f)));
        TextView text = text(17.0f, -987936, COND);
        text.setText("СВЯЗЬ С СЕРВЕРОМ");
        text.setLetterSpacing(0.08f);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, -2, 1.0f);
        layoutParams.leftMargin = u(10.0f);
        linearLayout2.addView(text, layoutParams);
        linearLayout.addView(linearLayout2);
        Typeface typeface = COND_REG;
        TextView text2 = text(13.0f, -2040624, typeface);
        text2.setLineSpacing(0.0f, 1.15f);
        text2.setText("Как лаунчер связывается с сервером игры. Если магазин, сообщество или обновления не открываются — выберите «Через Яндекс».");
        linearLayout.addView(text2, wrap(u(10.0f), 0));
        LinearLayout linearLayout3 = new LinearLayout(this);
        linearLayout3.setOrientation(0);
        final View[] viewArr = {netOption("НАПРЯМУЮ", "обычный режим", "Работает всё: магазин, сообщество, обновления, скачивание модов и игр, бои по сети."), netOption("ЧЕРЕЗ ЯНДЕКС", "если напрямую не открывается", "Магазин, сообщество, новости и обновления идут через сеть Яндекса. Моды и игры качаются и бои по сети идут только напрямую.")};
        linearLayout3.addView(viewArr[0], new LinearLayout.LayoutParams(0, -1, 1.0f));
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(0, -1, 1.0f);
        layoutParams2.leftMargin = u(12.0f);
        linearLayout3.addView(viewArr[1], layoutParams2);
        LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams3.topMargin = u(12.0f);
        linearLayout.addView(linearLayout3, layoutParams3);
        TextView text3 = text(11.5f, -6514548, typeface);
        text3.setLineSpacing(0.0f, 1.12f);
        text3.setText("Трафик через Яндекс проект оплачивает сам, поэтому скачивание через него закрыто.");
        linearLayout.addView(text3, wrap(u(10.0f), 0));
        final TextView text4 = text(12.0f, -3619656, typeface);
        text4.setVisibility(8);
        linearLayout.addView(text4, wrap(u(8.0f), 0));
        LinearLayout linearLayout4 = new LinearLayout(this);
        linearLayout4.setOrientation(0);
        linearLayout4.setGravity(16);
        final TextView reserveButton = reserveButton("ПРОВЕРИТЬ СВЯЗЬ", false);
        TextView reserveButton2 = reserveButton("ГОТОВО", true);
        final Runnable runnable = new Runnable() { // from class: ru.stalker.hub.HubActivity$$ExternalSyntheticLambda28
            @Override // java.lang.Runnable
            public final void run() {
                HubActivity.this.m5704lambda$showReserve$27$rustalkerhubHubActivity(viewArr);
            }
        };
        final Runnable runnable2 = new Runnable() { // from class: ru.stalker.hub.HubActivity$$ExternalSyntheticLambda29
            @Override // java.lang.Runnable
            public final void run() {
                HubActivity.this.m5707lambda$showReserve$30$rustalkerhubHubActivity(text4, reserveButton);
            }
        };
        viewArr[0].setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.hub.HubActivity$$ExternalSyntheticLambda30
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                HubActivity.lambda$showReserve$31(runnable, runnable2, view);
            }
        });
        viewArr[1].setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.hub.HubActivity$$ExternalSyntheticLambda31
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                HubActivity.lambda$showReserve$32(runnable, runnable2, view);
            }
        });
        reserveButton.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.hub.HubActivity$$ExternalSyntheticLambda32
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                runnable2.run();
            }
        });
        reserveButton2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.hub.HubActivity$$ExternalSyntheticLambda33
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                HubActivity.this.m5708lambda$showReserve$34$rustalkerhubHubActivity(view);
            }
        });
        linearLayout4.addView(reserveButton, new LinearLayout.LayoutParams(-2, u(38.0f)));
        linearLayout4.addView(new View(this), new LinearLayout.LayoutParams(0, 1, 1.0f));
        linearLayout4.addView(reserveButton2, new LinearLayout.LayoutParams(-2, u(38.0f)));
        LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams4.topMargin = u(14.0f);
        linearLayout.addView(linearLayout4, layoutParams4);
        runnable.run();
        scrollView.addView(linearLayout, new FrameLayout.LayoutParams(-1, -2));
        FrameLayout.LayoutParams layoutParams5 = new FrameLayout.LayoutParams(Math.min(u(680.0f), ((this.root.getWidth() - this.cutL) - this.cutR) - u(32.0f)), -2, 17);
        layoutParams5.topMargin = u(12.0f);
        layoutParams5.bottomMargin = u(12.0f);
        frameLayout.addView(scrollView, layoutParams5);
        this.reservePanel = frameLayout;
        this.root.addView(frameLayout, match());
        frameLayout.setAlpha(0.0f);
        frameLayout.animate().alpha(1.0f).setDuration(160L).start();
    }

    /* renamed from: lambda$showReserve$26$ru-stalker-hub-HubActivity, reason: not valid java name */
    /* synthetic */ void m5703lambda$showReserve$26$rustalkerhubHubActivity(View view) {
        closeReserve();
    }

    /* renamed from: lambda$showReserve$27$ru-stalker-hub-HubActivity, reason: not valid java name */
    /* synthetic */ void m5704lambda$showReserve$27$rustalkerhubHubActivity(View[] viewArr) {
        boolean on = Channel.on();
        markOption(viewArr[0], !on);
        markOption(viewArr[1], on);
        applyReserve();
    }

    /* renamed from: lambda$showReserve$30$ru-stalker-hub-HubActivity, reason: not valid java name */
    /* synthetic */ void m5707lambda$showReserve$30$rustalkerhubHubActivity(final TextView textView, final TextView textView2) {
        textView.setVisibility(0);
        textView.setTextColor(-3619656);
        textView.setText("Проверяю оба пути…");
        textView2.setEnabled(false);
        new Thread(new Runnable() { // from class: ru.stalker.hub.HubActivity$$ExternalSyntheticLambda25
            @Override // java.lang.Runnable
            public final void run() {
                HubActivity.this.m5706lambda$showReserve$29$rustalkerhubHubActivity(textView2, textView);
            }
        }, "net-ping").start();
    }

    /* renamed from: lambda$showReserve$29$ru-stalker-hub-HubActivity, reason: not valid java name */
    /* synthetic */ void m5706lambda$showReserve$29$rustalkerhubHubActivity(final TextView textView, final TextView textView2) {
        final long pingDirect = pingDirect();
        final long ping = Channel.ping();
        this.ui.post(new Runnable() { // from class: ru.stalker.hub.HubActivity$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                HubActivity.this.m5705lambda$showReserve$28$rustalkerhubHubActivity(textView, pingDirect, ping, textView2);
            }
        });
    }

    /* renamed from: lambda$showReserve$28$ru-stalker-hub-HubActivity, reason: not valid java name */
    /* synthetic */ void m5705lambda$showReserve$28$rustalkerhubHubActivity(TextView textView, long j, long j2, TextView textView2) {
        String str;
        String str2;
        String str3;
        boolean z = true;
        textView.setEnabled(true);
        if (this.reservePanel == null) {
            return;
        }
        if (j >= 0) {
            str = "напрямую — " + j + " мс";
        } else {
            str = "напрямую — нет ответа";
        }
        if (j2 >= 0) {
            str2 = "через Яндекс — " + j2 + " мс";
        } else {
            str2 = "через Яндекс — нет ответа";
        }
        boolean on = Channel.on();
        if (!on ? j < 0 : j2 < 0) {
            z = false;
        }
        textView2.setTextColor(z ? -6561670 : -1537430);
        if (z) {
            str3 = "";
        } else {
            str3 = "  ·  проверьте интернет";
            if (!on && j2 >= 0) {
                str3 = "  ·  выберите «Через Яндекс»";
            }
        }
        textView2.setText("Связь: " + str + ", " + str2 + str3);
    }

    static /* synthetic */ void lambda$showReserve$31(Runnable runnable, Runnable runnable2, View view) {
        if (Channel.on()) {
            Channel.set(false);
            runnable.run();
            runnable2.run();
        }
    }

    static /* synthetic */ void lambda$showReserve$32(Runnable runnable, Runnable runnable2, View view) {
        if (Channel.on()) {
            return;
        }
        Channel.set(true);
        runnable.run();
        runnable2.run();
    }

    /* renamed from: lambda$showReserve$34$ru-stalker-hub-HubActivity, reason: not valid java name */
    /* synthetic */ void m5708lambda$showReserve$34$rustalkerhubHubActivity(View view) {
        closeReserve();
    }

    private void closeReserve() {
        View view = this.reservePanel;
        if (view == null) {
            return;
        }
        this.root.removeView(view);
        this.reservePanel = null;
        applyReserve();
    }

    private View netOption(String str, String str2, String str3) {
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(u(14.0f), u(12.0f), u(14.0f), u(12.0f));
        linearLayout.setClickable(true);
        LinearLayout linearLayout2 = new LinearLayout(this);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        View view = new View(this);
        view.setTag("dot");
        linearLayout2.addView(view, new LinearLayout.LayoutParams(u(16.0f), u(16.0f)));
        Typeface typeface = COND;
        TextView text = text(14.0f, -987936, typeface);
        text.setText(str);
        text.setLetterSpacing(0.06f);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        layoutParams.leftMargin = u(9.0f);
        linearLayout2.addView(text, layoutParams);
        linearLayout.addView(linearLayout2);
        TextView text2 = text(11.0f, -868018, typeface);
        text2.setText(str2.toUpperCase(Locale.ROOT));
        text2.setLetterSpacing(0.05f);
        linearLayout.addView(text2, wrap(u(6.0f), 0));
        TextView text3 = text(12.0f, -2566968, COND_REG);
        text3.setLineSpacing(0.0f, 1.12f);
        text3.setText(str3);
        linearLayout.addView(text3, wrap(u(5.0f), 0));
        return linearLayout;
    }

    private void markOption(View view, boolean z) {
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setCornerRadius(u(10.0f));
        gradientDrawable.setColor(z ? 653443406 : 352321535);
        gradientDrawable.setStroke(Math.max(1, u(z ? 2.0f : 1.0f)), z ? -868018 : 872415231);
        view.setBackground(gradientDrawable);
        View findViewWithTag = view.findViewWithTag("dot");
        GradientDrawable gradientDrawable2 = new GradientDrawable();
        gradientDrawable2.setShape(1);
        gradientDrawable2.setColor(z ? -868018 : 0);
        gradientDrawable2.setStroke(Math.max(1, u(2.0f)), z ? -868018 : -2130706433);
        findViewWithTag.setBackground(gradientDrawable2);
    }

    private static long pingDirect() {
        long nanoTime = System.nanoTime();
        HttpURLConnection httpURLConnection = null;
        try {
            HttpURLConnection httpURLConnection2 = (HttpURLConnection) new URL("https://stalker-mobile.ru/api/version?g=soc").openConnection();
            try {
                httpURLConnection2.setConnectTimeout(8000);
                httpURLConnection2.setReadTimeout(10000);
                httpURLConnection2.setUseCaches(false);
                int responseCode = httpURLConnection2.getResponseCode();
                InputStream errorStream = responseCode >= 400 ? httpURLConnection2.getErrorStream() : httpURLConnection2.getInputStream();
                if (errorStream != null) {
                    do {
                        try {
                        } finally {
                        }
                    } while (errorStream.read() >= 0);
                }
                if (errorStream != null) {
                    errorStream.close();
                }
                long nanoTime2 = responseCode == 200 ? (System.nanoTime() - nanoTime) / 1000000 : -1L;
                if (httpURLConnection2 != null) {
                    httpURLConnection2.disconnect();
                }
                return nanoTime2;
            } catch (Throwable unused) {
                httpURLConnection = httpURLConnection2;
                if (httpURLConnection != null) {
                    httpURLConnection.disconnect();
                }
                return -1L;
            }
        } catch (Throwable unused2) {
        }
    }

    final class SignalBars extends View {
        private int color;
        private final Paint p;

        SignalBars(Context context) {
            super(context);
            this.p = new Paint(1);
            this.color = -1514280;
        }

        void setColor(int i) {
            this.color = i;
            invalidate();
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float width = getWidth();
            float height = getHeight();
            float f = 0.08f * width;
            float f2 = (width - (f * 3.0f)) / 4.0f;
            float f3 = 0.3f * f2;
            this.p.setColor(this.color);
            for (int i = 0; i < 4; i++) {
                float f4 = i;
                float f5 = (f2 + f) * f4;
                canvas.drawRoundRect(new RectF(f5, height - ((((f4 * 0.68f) / 3.0f) + 0.32f) * height), f5 + f2, height), f3, f3, this.p);
            }
        }
    }

    private TextView reserveButton(String str, boolean z) {
        TextView text = text(12.5f, z ? -15724528 : -1514280, COND);
        text.setText(str);
        text.setLetterSpacing(0.08f);
        text.setGravity(17);
        text.setSingleLine(true);
        text.setPadding(u(18.0f), 0, u(18.0f), 0);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setCornerRadius(u(19.0f));
        if (z) {
            gradientDrawable.setColor(-868018);
        } else {
            gradientDrawable.setColor(654311423);
            gradientDrawable.setStroke(Math.max(1, u(1.0f)), 1090519039);
        }
        text.setBackground(gradientDrawable);
        return text;
    }

    private LinearLayout.LayoutParams pillLp() {
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, u(32.0f));
        layoutParams.leftMargin = u(8.0f);
        return layoutParams;
    }

    private LinearLayout menuItem(int i, String str) {
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        linearLayout.setPadding(u(8.0f), 0, u(8.0f), 0);
        linearLayout.addView(new Icon(this, i), new LinearLayout.LayoutParams(u(17.0f), u(17.0f)));
        TextView text = text(11.5f, -1514280, COND);
        text.setText(str);
        text.setLetterSpacing(0.04f);
        text.setSingleLine(true);
        text.setShadowLayer(u(3.0f), 0.0f, 0.0f, -872415232);
        linearLayout.addView(text, wrap(0, u(6.0f)));
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setCornerRadius(u(6.0f));
        gradientDrawable.setColor(0);
        linearLayout.setBackground(gradientDrawable);
        return linearLayout;
    }

    private View communityCard() {
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(u(14.0f), u(11.0f), u(14.0f), u(11.0f));
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(-703852788);
        gradientDrawable.setCornerRadius(u(12.0f));
        gradientDrawable.setStroke(Math.max(1, u(1.0f)), 872415231);
        linearLayout.setBackground(gradientDrawable);
        Typeface typeface = COND;
        TextView text = text(16.0f, -987936, typeface);
        text.setText("СТАЛКЕРЫ");
        linearLayout.addView(text);
        TextView text2 = text(30.0f, -7536838, typeface);
        this.onlineNum = text2;
        text2.setText("—");
        linearLayout.addView(this.onlineNum, wrap(u(4.0f), 0));
        TextView text3 = text(10.5f, -4667216, COND_REG);
        this.onlineCap = text3;
        text3.setText("В ЗОНЕ");
        this.onlineCap.setLineSpacing(0.0f, 1.1f);
        linearLayout.addView(this.onlineCap, wrap(u(2.0f), 0));
        this.radar = new Radar(this);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(u(84.0f), u(84.0f));
        layoutParams.gravity = 1;
        layoutParams.topMargin = u(8.0f);
        layoutParams.bottomMargin = u(8.0f);
        linearLayout.addView(this.radar, layoutParams);
        TextView text4 = text(10.0f, -5725032, typeface);
        this.onlineDay = text4;
        text4.setText("СООБЩЕСТВО  ›");
        linearLayout.addView(this.onlineDay);
        linearLayout.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.hub.HubActivity$$ExternalSyntheticLambda22
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                HubActivity.this.m5687lambda$communityCard$35$rustalkerhubHubActivity(view);
            }
        });
        return linearLayout;
    }

    /* renamed from: lambda$communityCard$35$ru-stalker-hub-HubActivity, reason: not valid java name */
    /* synthetic */ void m5687lambda$communityCard$35$rustalkerhubHubActivity(View view) {
        open("social");
    }

    static final class Shade extends View {
        private final Paint p;
        private boolean strong;

        Shade(Context context) {
            super(context);
            this.p = new Paint();
        }

        void setStrong(boolean z) {
            if (this.strong == z) {
                return;
            }
            this.strong = z;
            invalidate();
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            int width = getWidth();
            int height = getHeight();
            float f = width;
            float f2 = f * 0.55f;
            this.p.setShader(new LinearGradient(0.0f, 0.0f, f2, 0.0f, -436207616, 0, Shader.TileMode.CLAMP));
            float f3 = height;
            canvas.drawRect(0.0f, 0.0f, f2, f3, this.p);
            if (this.strong) {
                float f4 = f * 0.68f;
                this.p.setShader(new LinearGradient(0.0f, 0.0f, f4, 0.0f, -872415232, 0, Shader.TileMode.CLAMP));
                canvas.drawRect(0.0f, 0.0f, f4, f3, this.p);
                f3 = f3;
            }
            float f5 = f3 * 0.62f;
            this.p.setShader(new LinearGradient(0.0f, f3, 0.0f, f5, -234881024, 0, Shader.TileMode.CLAMP));
            float f6 = f3;
            canvas.drawRect(0.0f, f5, f, f6, this.p);
            float f7 = f6 * 0.2f;
            this.p.setShader(new LinearGradient(0.0f, 0.0f, 0.0f, f7, -1342177280, 0, Shader.TileMode.CLAMP));
            canvas.drawRect(0.0f, 0.0f, f, f7, this.p);
        }
    }

    final class PlayButton extends View {
        private int accent;
        private boolean down;
        private final Paint fill;
        private final Paint line;
        private final Paint txt;

        PlayButton(Context context) {
            super(context);
            this.fill = new Paint(1);
            Paint paint = new Paint(1);
            this.line = paint;
            Paint paint2 = new Paint(1);
            this.txt = paint2;
            this.accent = -7536838;
            setLayerType(1, null);
            paint.setStyle(Paint.Style.STROKE);
            paint2.setTypeface(HubActivity.COND);
            paint2.setTextAlign(Paint.Align.CENTER);
            setClickable(true);
            setOnTouchListener(new View.OnTouchListener() { // from class: ru.stalker.hub.HubActivity$PlayButton$$ExternalSyntheticLambda0
                @Override // android.view.View.OnTouchListener
                public final boolean onTouch(View view, MotionEvent motionEvent) {
                    return HubActivity.PlayButton.this.m5715lambda$new$0$rustalkerhubHubActivity$PlayButton(view, motionEvent);
                }
            });
        }

        /* renamed from: lambda$new$0$ru-stalker-hub-HubActivity$PlayButton, reason: not valid java name */
        /* synthetic */ boolean m5715lambda$new$0$rustalkerhubHubActivity$PlayButton(View view, MotionEvent motionEvent) {
            int actionMasked = motionEvent.getActionMasked();
            if (actionMasked == 0) {
                this.down = true;
            } else if (actionMasked == 1 || actionMasked == 3) {
                this.down = false;
            }
            invalidate();
            return false;
        }

        void setAccent(int i) {
            this.accent = i;
            invalidate();
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float width = getWidth();
            float height = getHeight();
            float u = HubActivity.this.u(7.0f);
            float u2 = HubActivity.this.u(8.0f);
            float f = height - u;
            RectF rectF = new RectF(u, u, width - u, f);
            int argb = Color.argb(235, Color.red(this.accent) / 5, Color.green(this.accent) / 5, Color.blue(this.accent) / 5);
            this.fill.setShader(new LinearGradient(0.0f, u, 0.0f, f, HubActivity.blend(this.accent, argb, this.down ? 0.55f : 0.7f), argb, Shader.TileMode.CLAMP));
            canvas.drawRoundRect(rectF, u2, u2, this.fill);
            this.line.setStrokeWidth(Math.max(2, HubActivity.this.u(2.0f)));
            this.line.setColor(this.accent);
            this.line.setShadowLayer(HubActivity.this.u(9.0f), 0.0f, 0.0f, this.accent);
            canvas.drawRoundRect(rectF, u2, u2, this.line);
            this.txt.setTextSize(HubActivity.this.u(23.0f));
            this.txt.setColor(HubActivity.blend(this.accent, -1, 0.45f));
            this.txt.setShadowLayer(HubActivity.this.u(6.0f), 0.0f, 0.0f, this.accent);
            canvas.drawText("ИГРАТЬ  ›", width / 2.0f, (height / 2.0f) - ((this.txt.descent() + this.txt.ascent()) / 2.0f), this.txt);
        }
    }

    final class Tile extends FrameLayout {
        private final PromoBadge badge;
        private final View frame;
        private final TextView live;

        Tile(Context context, Game game) {
            super(context);
            ImageView imageView = new ImageView(context);
            imageView.setImageResource(game.tile);
            imageView.setScaleType(ImageView.ScaleType.CENTER_CROP);
            GradientDrawable gradientDrawable = new GradientDrawable();
            gradientDrawable.setCornerRadius(HubActivity.this.u(10.0f));
            imageView.setClipToOutline(true);
            imageView.setBackground(gradientDrawable);
            addView(imageView, HubActivity.match());
            GradientDrawable gradientDrawable2 = new GradientDrawable(GradientDrawable.Orientation.TOP_BOTTOM, new int[]{285212672, -1342177280});
            gradientDrawable2.setCornerRadius(HubActivity.this.u(10.0f));
            View view = new View(context);
            view.setBackground(gradientDrawable2);
            addView(view, HubActivity.match());
            TextView text = HubActivity.this.text(18.0f, -856350, HubActivity.COND);
            text.setText(game.localOnly() ? HubActivity.this.gammaText(game.title) : game.title);
            text.setLetterSpacing(0.06f);
            text.setMaxLines(2);
            text.setGravity(1);
            text.setEllipsize(TextUtils.TruncateAt.END);
            text.setLineSpacing(0.0f, 0.92f);
            if (game.title.length() > 14 && game.title.indexOf(32) > 0) {
                text.setTextSize(0, HubActivity.this.density * 16.0f * HubActivity.this.k);
            }
            text.setShadowLayer(HubActivity.this.u(4.0f), 0.0f, 0.0f, -16777216);
            FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-1, -2, 81);
            int u = HubActivity.this.u(5.0f);
            layoutParams.rightMargin = u;
            layoutParams.leftMargin = u;
            layoutParams.bottomMargin = HubActivity.this.u(9.0f);
            addView(text, layoutParams);
            TextView text2 = HubActivity.this.text(10.0f, -1509920, HubActivity.COND);
            this.live = text2;
            text2.setShadowLayer(HubActivity.this.u(3.0f), 0.0f, 0.0f, -16777216);
            text2.setVisibility(8);
            FrameLayout.LayoutParams layoutParams2 = new FrameLayout.LayoutParams(-2, -2, 8388659);
            layoutParams2.setMargins(HubActivity.this.u(9.0f), HubActivity.this.u(7.0f), 0, 0);
            addView(text2, layoutParams2);
            View view2 = new View(context);
            this.frame = view2;
            addView(view2, HubActivity.match());
            PromoBadge promoBadge = new PromoBadge(context, HubActivity.this.density * HubActivity.this.k);
            this.badge = promoBadge;
            FrameLayout.LayoutParams layoutParams3 = new FrameLayout.LayoutParams(-2, -2, 8388661);
            layoutParams3.setMargins(0, HubActivity.this.u(2.0f), HubActivity.this.u(3.0f), 0);
            addView(promoBadge, layoutParams3);
        }

        void setBadge(JSONObject jSONObject, int i) {
            HubActivity.showBadge(this.badge, jSONObject, i);
        }

        void setPlaying(int i) {
            if (i < 0) {
                this.live.setVisibility(8);
                return;
            }
            this.live.setText("●  " + HubActivity.group(i) + " В ИГРЕ");
            this.live.setVisibility(0);
        }

        void setSelected(boolean z, int i) {
            int u;
            int i2;
            GradientDrawable gradientDrawable = new GradientDrawable();
            gradientDrawable.setCornerRadius(HubActivity.this.u(10.0f));
            HubActivity hubActivity = HubActivity.this;
            if (z) {
                u = hubActivity.u(3.0f);
                i2 = 2;
            } else {
                u = hubActivity.u(1.0f);
                i2 = 1;
            }
            int max = Math.max(i2, u);
            if (!z) {
                i = 1157627903;
            }
            gradientDrawable.setStroke(max, i);
            gradientDrawable.setColor(z ? 0 : 1426063360);
            this.frame.setBackground(gradientDrawable);
            setElevation(z ? HubActivity.this.u(10.0f) : 0.0f);
            animate().translationY(z ? -HubActivity.this.u(4.0f) : 0.0f).setDuration(160L).start();
        }
    }

    final class Pill extends LinearLayout {
        static final int GOOGLE = 2;
        static final int SITE = 3;
        static final int TG = 1;
        static final int VK = 0;
        private final TextView label;

        Pill(Context context, int i, String str) {
            super(context);
            setOrientation(0);
            setGravity(16);
            setPadding(HubActivity.this.u(6.0f), 0, HubActivity.this.u(11.0f), 0);
            GradientDrawable gradientDrawable = new GradientDrawable();
            gradientDrawable.setColor(-1291186934);
            gradientDrawable.setCornerRadius(HubActivity.this.u(16.0f));
            gradientDrawable.setStroke(Math.max(1, HubActivity.this.u(1.0f)), 1090519039);
            setBackground(gradientDrawable);
            addView(HubActivity.this.new Brand(context, i), new LinearLayout.LayoutParams(HubActivity.this.u(21.0f), HubActivity.this.u(21.0f)));
            TextView text = HubActivity.this.text(10.5f, -1514280, HubActivity.COND);
            this.label = text;
            text.setText(str);
            text.setLetterSpacing(0.05f);
            text.setSingleLine(true);
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
            layoutParams.leftMargin = HubActivity.this.u(6.0f);
            addView(text, layoutParams);
        }

        void setText(String str) {
            this.label.setText(str);
        }
    }

    final class Brand extends View {
        private final int kind;
        private final Paint p;

        Brand(Context context, int i) {
            super(context);
            this.p = new Paint(1);
            this.kind = i;
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float width = getWidth();
            float height = getHeight();
            float f = width / 2.0f;
            float f2 = height / 2.0f;
            float min = Math.min(width, height) / 2.0f;
            this.p.setShader(null);
            this.p.setStyle(Paint.Style.FILL);
            int i = this.kind;
            if (i == 0) {
                this.p.setColor(-16746497);
                float f3 = min * 0.6f;
                canvas.drawRoundRect(new RectF(0.0f, 0.0f, width, height), f3, f3, this.p);
                this.p.setColor(-1);
                this.p.setTypeface(HubActivity.COND);
                this.p.setTextAlign(Paint.Align.CENTER);
                this.p.setTextSize(height * 0.5f);
                canvas.drawText("ВК", f, f2 - ((this.p.descent() + this.p.ascent()) / 2.0f), this.p);
                return;
            }
            if (i == 1) {
                this.p.setColor(-13980690);
                canvas.drawCircle(f, f2, min, this.p);
                this.p.setColor(-1);
                Path path = new Path();
                path.moveTo(f - (0.55f * min), f2 - (0.02f * min));
                path.lineTo(f + (0.5f * min), f2 - (0.45f * min));
                path.lineTo(f + (0.3f * min), (0.48f * min) + f2);
                float f4 = 0.2f * min;
                path.lineTo(f - (0.05f * min), f2 + f4);
                float f5 = f - f4;
                path.lineTo(f5, (0.42f * min) + f2);
                path.lineTo(f5, f2 + (min * 0.12f));
                path.close();
                canvas.drawPath(path, this.p);
                return;
            }
            if (i == 2) {
                this.p.setColor(-1);
                canvas.drawCircle(f, f2, min, this.p);
                float f6 = 0.58f * min;
                float f7 = min * 0.26f;
                float f8 = f + f6;
                RectF rectF = new RectF(f - f6, f2 - f6, f8, f6 + f2);
                this.p.setStyle(Paint.Style.STROKE);
                this.p.setStrokeWidth(f7);
                this.p.setColor(-1424587);
                canvas.drawArc(rectF, -150.0f, 105.0f, false, this.p);
                this.p.setColor(-279547);
                canvas.drawArc(rectF, 150.0f, 60.0f, false, this.p);
                this.p.setColor(-13326253);
                canvas.drawArc(rectF, 45.0f, 105.0f, false, this.p);
                this.p.setColor(-12417548);
                canvas.drawArc(rectF, -10.0f, 55.0f, false, this.p);
                this.p.setStyle(Paint.Style.FILL);
                float f9 = f7 / 2.0f;
                canvas.drawRect(f, f2 - f9, f8 + f9, f2 + f9, this.p);
                return;
            }
            this.p.setColor(-13747666);
            canvas.drawCircle(f, f2, min, this.p);
            this.p.setStyle(Paint.Style.STROKE);
            this.p.setStrokeWidth(Math.max(1.2f, 0.12f * min));
            this.p.setColor(-3151680);
            float f10 = min * 0.62f;
            canvas.drawCircle(f, f2, f10, this.p);
            float f11 = 0.45f * f10;
            canvas.drawOval(new RectF(f - f11, f2 - f10, f11 + f, f2 + f10), this.p);
            canvas.drawLine(f - f10, f2, f + f10, f2, this.p);
        }
    }

    final class Radar extends View {
        private int accent;
        private final Paint p;
        private float sweep;

        Radar(Context context) {
            super(context);
            Paint paint = new Paint(1);
            this.p = paint;
            this.accent = -7536838;
            paint.setStyle(Paint.Style.STROKE);
        }

        void setAccent(int i) {
            this.accent = i;
            invalidate();
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float width = getWidth() / 2.0f;
            float height = getHeight() / 2.0f;
            float min = Math.min(width, height) - HubActivity.this.u(2.0f);
            this.p.setStyle(Paint.Style.FILL);
            this.p.setShader(null);
            this.p.setColor(-16117238);
            canvas.drawCircle(width, height, min, this.p);
            this.p.setStyle(Paint.Style.STROKE);
            this.p.setStrokeWidth(Math.max(1, HubActivity.this.u(1.0f)));
            this.p.setColor((this.accent & 16777215) | 1711276032);
            for (int i = 1; i <= 3; i++) {
                canvas.drawCircle(width, height, (i * min) / 3.0f, this.p);
            }
            canvas.drawLine(width - min, height, width + min, height, this.p);
            canvas.drawLine(width, height - min, width, height + min, this.p);
            this.p.setStyle(Paint.Style.FILL);
            this.p.setShader(new SweepGradient(width, height, new int[]{0, (this.accent & 16777215) | (-2013265920)}, new float[]{0.75f, 1.0f}));
            canvas.save();
            canvas.rotate(this.sweep, width, height);
            canvas.drawCircle(width, height, min, this.p);
            canvas.restore();
            this.p.setShader(null);
            this.p.setColor(this.accent);
            canvas.drawCircle((0.35f * min) + width, height - (0.42f * min), HubActivity.this.u(2.5f), this.p);
            canvas.drawCircle(width - (0.18f * min), height - (0.2f * min), HubActivity.this.u(2.0f), this.p);
            canvas.drawCircle((0.1f * min) + width, height + (0.05f * min), HubActivity.this.u(2.0f), this.p);
            canvas.drawCircle(width - (0.45f * min), height + (min * 0.38f), HubActivity.this.u(2.0f), this.p);
            this.sweep = (this.sweep + 2.4f) % 360.0f;
            postInvalidateDelayed(40L);
        }
    }

    final class Icon extends View {
        private final int kind;
        private final Paint p;

        Icon(Context context, int i) {
            super(context);
            Paint paint = new Paint(1);
            this.p = paint;
            this.kind = i;
            paint.setStyle(Paint.Style.STROKE);
            paint.setStrokeWidth(Math.max(1.5f, HubActivity.this.u(1.6f)));
            paint.setStrokeCap(Paint.Cap.ROUND);
            paint.setStrokeJoin(Paint.Join.ROUND);
            paint.setColor(-1514280);
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float width = getWidth();
            float height = getHeight();
            float u = HubActivity.this.u(2.0f);
            float f = width / 2.0f;
            float f2 = height / 2.0f;
            float min = (Math.min(width, height) / 2.0f) - u;
            Path path = new Path();
            int i = this.kind;
            if (i == 0) {
                canvas.drawCircle(f, f2, min, this.p);
                float f3 = min * 0.45f;
                canvas.drawOval(new RectF(f - f3, f2 - min, f + f3, f2 + min), this.p);
                canvas.drawLine(f - min, f2, f + min, f2, this.p);
                return;
            }
            if (i == 1) {
                float f4 = u + (min * 0.2f);
                path.moveTo(u, f4);
                float f5 = min * 0.45f;
                path.lineTo(u + f5, f4);
                float f6 = f2 + f5;
                path.lineTo((0.75f * min) + u, f6);
                float f7 = width - u;
                float f8 = min * 0.1f;
                path.lineTo(f7 - f8, f6);
                float f9 = (min * 0.6f) + u;
                path.lineTo(f7, f9);
                path.lineTo((min * 0.55f) + u, f9);
                canvas.drawPath(path, this.p);
                float f10 = (height - u) - f8;
                canvas.drawCircle((0.9f * min) + u, f10, HubActivity.this.u(1.4f), this.p);
                canvas.drawCircle(f7 - (min * 0.3f), f10, HubActivity.this.u(1.4f), this.p);
                return;
            }
            if (i == 2) {
                float f11 = min * 0.35f;
                float f12 = width - u;
                path.addRoundRect(new RectF(u, u + f11, f12 - f11, height - u), HubActivity.this.u(1.5f), HubActivity.this.u(1.5f), Path.Direction.CW);
                canvas.drawPath(path, this.p);
                float f13 = min * 0.18f;
                float f14 = 0.26f * min;
                canvas.drawCircle(f - f13, u + (0.28f * min), f14, this.p);
                canvas.drawCircle(f12 - (min * 0.2f), f2 + f13, f14, this.p);
                return;
            }
            if (i == 3) {
                float f15 = height - u;
                canvas.drawRoundRect(new RectF(u, u, width - u, f15), HubActivity.this.u(2.0f), HubActivity.this.u(2.0f), this.p);
                canvas.drawRect(f - (min * 0.5f), u, (0.4f * min) + f, (min * 0.6f) + u, this.p);
                float f16 = min * 0.55f;
                canvas.drawRect(f - f16, (min * 0.15f) + f2, f + f16, f15, this.p);
                return;
            }
            if (i == 4) {
                float f17 = min * 0.55f;
                RectF rectF = new RectF(u, f2 - f17, width - u, (min * 0.6f) + f2);
                float f18 = min * 0.5f;
                canvas.drawRoundRect(rectF, f18, f18, this.p);
                canvas.drawLine(f - (min * 0.62f), f2, f - (0.22f * min), f2, this.p);
                float f19 = f - (0.42f * min);
                float f20 = min * 0.2f;
                canvas.drawLine(f19, f2 - f20, f19, f2 + f20, this.p);
                canvas.drawCircle((min * 0.35f) + f, f2 - (0.08f * min), HubActivity.this.u(1.1f), this.p);
                canvas.drawCircle(f + f17, f2 + (min * 0.14f), HubActivity.this.u(1.1f), this.p);
                return;
            }
            if (i == 5) {
                for (int i2 = 0; i2 < 8; i2++) {
                    double d = (i2 * 3.141592653589793d) / 4.0d;
                    canvas.drawLine((((float) Math.cos(d)) * min * 0.7f) + f, f2 + (((float) Math.sin(d)) * min * 0.7f), (((float) Math.cos(d)) * min) + f, f2 + (((float) Math.sin(d)) * min), this.p);
                }
                canvas.drawCircle(f, f2, min * 0.62f, this.p);
                canvas.drawCircle(f, f2, min * 0.25f, this.p);
                return;
            }
            this.p.setStyle(Paint.Style.FILL);
            this.p.setColor(-1754827);
            float f21 = (height - u) - (0.15f * min);
            path.moveTo(f, f21);
            float f22 = 0.2f * min;
            float f23 = u - (min * 0.1f);
            path.cubicTo(u - f22, f2, u + f22, f23, f, u + (0.45f * min));
            float f24 = width - u;
            path.cubicTo(f24 - f22, f23, f24 + f22, f2, f, f21);
            canvas.drawPath(path, this.p);
        }
    }

    private int indexOf(String str) {
        int i = 0;
        while (true) {
            Game[] gameArr = GAMES;
            if (i >= gameArr.length) {
                return 0;
            }
            if (gameArr[i].id.equals(str)) {
                return i;
            }
            i++;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public TextView text(float f, int i, Typeface typeface) {
        TextView textView = new TextView(this);
        textView.setTextSize(0, f * this.density * this.k);
        textView.setTextColor(i);
        textView.setTypeface(typeface);
        textView.setIncludeFontPadding(false);
        return textView;
    }

    private static LinearLayout.LayoutParams wrap(int i, int i2) {
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        layoutParams.topMargin = i;
        layoutParams.leftMargin = i2;
        return layoutParams;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String group(int i) {
        String substring;
        StringBuilder sb;
        String num = Integer.toString(i);
        if (i >= 10000) {
            String substring2 = num.substring(0, num.length() - 3);
            substring = num.substring(num.length() - 3);
            sb = new StringBuilder();
            sb.append(substring2);
        } else {
            if (i < 1000) {
                return num;
            }
            char charAt = num.charAt(0);
            substring = num.substring(1);
            sb = new StringBuilder();
            sb.append(charAt);
        }
        sb.append(" ");
        sb.append(substring);
        return sb.toString();
    }

    private static String plural(int i, String str, String str2, String str3) {
        int i2 = i % 10;
        int i3 = i % 100;
        return (i2 != 1 || i3 == 11) ? (i2 < 2 || i2 > 4 || (i3 >= 12 && i3 <= 14)) ? str3 : str2 : str;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static int blend(int i, int i2, float f) {
        float f2 = 1.0f - f;
        return Color.argb(Color.alpha(i), (int) ((Color.red(i) * f2) + (Color.red(i2) * f)), (int) ((Color.green(i) * f2) + (Color.green(i2) * f)), (int) ((Color.blue(i) * f2) + (Color.blue(i2) * f)));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static FrameLayout.LayoutParams match() {
        return new FrameLayout.LayoutParams(-1, -1);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int u(float f) {
        return Math.round(f * this.density * this.k);
    }

    private void immersive() {
        Window window = getWindow();
        window.addFlags(1024);
        if (Build.VERSION.SDK_INT >= 28) {
            int i = Build.VERSION.SDK_INT >= 30 ? 3 : 1;
            WindowManager.LayoutParams attributes = window.getAttributes();
            if (attributes.layoutInDisplayCutoutMode != i) {
                attributes.layoutInDisplayCutoutMode = i;
                window.setAttributes(attributes);
                window.getDecorView().requestApplyInsets();
            }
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
}
