package ru.stalker.anomaly;

import android.app.Activity;
import android.app.ActivityManager;
import android.app.AlertDialog;
import android.app.ApplicationExitInfo;
import android.content.ActivityNotFoundException;
import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.pm.PackageInfo;
import android.content.res.ColorStateList;
import android.content.res.Configuration;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.BitmapShader;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Environment;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.text.Editable;
import android.text.InputFilter;
import android.text.TextUtils;
import android.text.TextWatcher;
import android.text.method.LinkMovementMethod;
import android.util.DisplayMetrics;
import android.util.Log;
import android.util.TypedValue;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;
import android.view.WindowInsets;
import android.view.WindowInsetsController;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.HashMap;
import java.util.List;
import java.util.Locale;
import java.util.Objects;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.function.BooleanSupplier;
import java.util.function.Consumer;
import java.util.function.Function;
import java.util.function.IntConsumer;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import org.json.JSONArray;
import org.json.JSONObject;
import ru.stalker.anomaly.ArchiveCheck;
import ru.stalker.anomaly.Broadcasts;
import ru.stalker.anomaly.CopWidgets;
import ru.stalker.anomaly.CrashReporter;
import ru.stalker.anomaly.CsHome;
import ru.stalker.anomaly.DownloadService;
import ru.stalker.anomaly.GameDownload;
import ru.stalker.anomaly.GameFiles;
import ru.stalker.anomaly.GoogleAuth;
import ru.stalker.anomaly.Lang;
import ru.stalker.anomaly.LauncherActivity;
import ru.stalker.anomaly.ModDeps;
import ru.stalker.anomaly.ModsPage;
import ru.stalker.anomaly.MpLobby;
import ru.stalker.anomaly.Presence;
import ru.stalker.anomaly.SettingsPage;
import ru.stalker.anomaly.ShopApi;
import ru.stalker.anomaly.ShopPacks;
import ru.stalker.anomaly.ShopPage;
import ru.stalker.anomaly.SocialPage;
import ru.stalker.anomaly.SocialViews;
import ru.stalker.anomaly.UpdateChecker;
import ru.stalker.anomaly.ZoneBackdrop;
import ru.stalker.hub.App;
import ru.stalker.hub.Skin;

/* loaded from: classes.dex */
public class LauncherActivity extends Activity {
    private static final int ACCENT = -2523081;
    private static final int CREAM = -1449235;
    private static final int DIM = -7497055;
    private static final String DONATE_URL = "https://pay.cloudtips.ru/p/0bc8dba7";
    static final String GAME_ARCHIVE_URL = "https://stalker-mobile.ru/files/anomaly/Anomaly-1.5.3-Full.2.7z";
    private static final int INK = -15066604;
    static final String LINK_NEEDED = "Архив с нашего сервера больше не раздаётся. Вставьте ссылку на свою копию игры: архив .7z или .zip, папку на Яндекс Диске или на своём сервере. Или выберите «От игроков».";
    static final boolean NET = true;
    static final String PREFS = "launcher_anomaly";
    private static final String PREF_DIR_NONE = "dir_none_at";
    static final boolean REPORTS = true;
    private static final int REQ_PICK_ARCHIVE = 4712;
    private static final int REQ_PICK_IMAGE = 4711;
    private static final int REQ_PICK_MUSIC = 4713;
    static final boolean SERVER = false;
    static final boolean SHOP = true;
    static final boolean SOCIAL = true;
    private static final int TEXT = -2300697;
    static final String TG_CHANNEL_URL = "https://t.me/stalker_mobile_official";
    static final String VK_URL = "https://vk.ru/club242532755";
    private static final int WARN = -26006;
    private Bitmap amberBmp;
    private TextView arcWay;
    private Consumer<Uri> archiveCb;
    private boolean autoplay;
    private boolean autoplayIntentUsed;
    private boolean autoplayPosted;
    private ZoneBackdrop backdrop;
    private TextView bannerLine;
    private TextView betaLine;
    private CopWidgets.ChannelBadge channelBadge;
    private Bundle coopExtras;
    private long dirSearchedAt;
    private boolean dirSearching;
    private TextView dirText;
    private ProgressBar dlBar;
    private TextView dlButton;
    private TextView dlDetail;
    private TextView dlError;
    private TextView dlHelp;
    private TextView dlStatus;
    private boolean dlWasRunning;
    private CopWidgets.DonateBadge donateBadge;
    private View downloadPage;
    private boolean forceUpdateDialog;
    private File foundDir;
    private boolean fullerSearched;
    private File gameDir;
    private boolean handedOff;
    private CsHome.Hud home;
    private boolean hubArmed;
    private boolean hubAskedStorage;
    private View hubBackPage;
    private boolean hubMode;
    private String hubPendingPage;
    private TextView hubStatus;
    private String hubSub;
    private boolean hubWatching;
    private boolean importingMusic;
    private TextView infoText;
    private UpdateChecker.Info lastUpdate;
    private AlertDialog launchGuide;
    private EditText linkEdit;
    private View linkRow;
    private View mainExtras;
    private View mainPage;
    private long me404At;
    private Bitmap metalBmp;
    private View modsPage;
    private ModsPage modsUi;
    private View mpPage;
    private MpLobby mpUi;
    private File musicTarget;
    private OnlineBadge onlineBadge;
    private TextView p2pNote;
    private TextView p2pWay;
    private CsHome.Hud pda;
    private TextView permButton;
    private TextView permText;
    private Consumer<Uri> pickCb;
    private Bitmap plateBmp;
    private TextView playButton;
    private boolean playMode;
    private SharedPreferences prefs;
    private View settingsPage;
    private SettingsPage settingsUi;
    private boolean shopBalanceShown;
    private long shopPacksCheckedAt;
    private volatile boolean shopPacksRunning;
    private View shopPage;
    private boolean shopResume;
    private CopWidgets.MenuTile shopTile;
    private ShopPage shopUi;
    private View socialPage;
    private CopWidgets.SocialTile socialTile;
    private SocialPage socialUi;
    private boolean starting;
    private TextView statusText;
    private TextView taglineText;
    private String testArgs;
    private boolean updateDialogShownNow;
    private boolean updateShown;
    private boolean walletTouched;
    private static final int[] HEIGHTS = {720, 900, 1080, 0};
    private static final Typeface COND = Typeface.create("sans-serif-condensed", 1);
    private static final Typeface COND_REG = Typeface.create("sans-serif-condensed", 0);
    private static final int[] RES_STEPS = {360, 400, 432, 480, 540, 600, 648, 720, 768, 810, 900, 960, 1080, 1200, 1440, 1600};
    private final TextView[] menuTiles = new TextView[4];
    private final Handler ticker = new Handler(Looper.getMainLooper());
    private final Runnable poll = new Runnable() { // from class: ru.stalker.anomaly.LauncherActivity.1
        @Override // java.lang.Runnable
        public void run() {
            LauncherActivity.this.updateDownload();
            LauncherActivity.this.updatePda();
            LauncherActivity.this.ticker.postDelayed(this, 500L);
        }
    };
    private final Runnable onlinePoll = new AnonymousClass4();
    private String lastClock = "";

    @Override // android.app.Activity
    protected void onActivityResult(int i, int i2, Intent intent) {
        Consumer<Uri> consumer;
        Consumer<Uri> consumer2;
        super.onActivityResult(i, i2, intent);
        Uri uri = null;
        if (i == REQ_PICK_IMAGE && (consumer2 = this.pickCb) != null) {
            this.pickCb = null;
            consumer2.accept((i2 != -1 || intent == null) ? null : intent.getData());
        }
        if (i == REQ_PICK_MUSIC) {
            File file = this.musicTarget;
            this.musicTarget = null;
            Uri data = (i2 != -1 || intent == null) ? null : intent.getData();
            if (file != null && data != null) {
                copyMusic(file, data);
            }
        }
        if (i != REQ_PICK_ARCHIVE || (consumer = this.archiveCb) == null) {
            return;
        }
        this.archiveCb = null;
        if (i2 == -1 && intent != null) {
            uri = intent.getData();
        }
        consumer.accept(uri);
    }

    @Override // android.app.Activity, android.view.ContextThemeWrapper, android.content.ContextWrapper
    protected void attachBaseContext(Context context) {
        super.attachBaseContext(context);
        Configuration config = Stage.config(context);
        if (config != null) {
            applyOverrideConfiguration(config);
        }
    }

    @Override // android.app.Activity
    protected void onSaveInstanceState(Bundle bundle) {
        super.onSaveInstanceState(bundle);
        bundle.putBoolean("autoplay_intent_used", this.autoplayIntentUsed);
        bundle.putBoolean("hub_armed", this.hubArmed);
        if (this.autoplay) {
            bundle.putBoolean("autoplay_pending", true);
            bundle.putString("autoplay_args", this.testArgs);
            Bundle bundle2 = this.coopExtras;
            if (bundle2 != null) {
                bundle.putBundle("autoplay_coop", bundle2);
            }
        }
    }

    @Override // android.app.Activity
    public void finish() {
        if (isTaskRoot() && !isChangingConfigurations()) {
            try {
                startActivity(new Intent().setClassName(this, "ru.stalker.hub.HubActivity"));
            } catch (Exception unused) {
            }
        }
        super.finish();
    }

    @Override // android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        this.hubMode = true;
        if (getIntent() != null && !getIntent().getBooleanExtra("hub", SERVER)) {
            getIntent().putExtra("hub", true);
            if (bundle == null && getIntent().getStringExtra("page") == null && !getIntent().getBooleanExtra("autoplay", SERVER)) {
                if (getIntent().getStringExtra("coop_ended") == null) {
                    App.common().edit().putString("hub_game", "anomaly").apply();
                    try {
                        startActivity(new Intent().setClassName(this, "ru.stalker.hub.HubActivity").addFlags(872415232));
                    } catch (Exception unused) {
                    }
                    super.finish();
                    return;
                }
                getIntent().putExtra("page", "mp");
            }
        }
        this.autoplayIntentUsed = bundle != null && bundle.getBoolean("autoplay_intent_used");
        if (bundle != null) {
            this.hubArmed = bundle.getBoolean("hub_armed", SERVER);
        }
        if (bundle != null && bundle.getBoolean("autoplay_pending")) {
            this.autoplay = true;
            this.testArgs = bundle.getString("autoplay_args");
            this.coopExtras = bundle.getBundle("autoplay_coop");
        }
        SharedPreferences sharedPreferences = getSharedPreferences(PREFS, 4);
        this.prefs = sharedPreferences;
        GameFiles.migrateFpsUnlimited(sharedPreferences);
        GameFiles.migrateGlStrictOff(this.prefs);
        Lang.init(this);
        setContentView(buildUi());
        Lang.watch(getWindow().getDecorView());
        hideBars();
        CrashReporter.flushPending(this);
        new Thread(new Runnable() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda59
            @Override // java.lang.Runnable
            public final void run() {
                LauncherActivity.this.m405lambda$onCreate$0$rustalkeranomalyLauncherActivity();
            }
        }, "gpu-probe").start();
        if (CrashReporter.consentAsked(this.prefs)) {
            this.mainPage.post(new Runnable() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda61
                @Override // java.lang.Runnable
                public final void run() {
                    LauncherActivity.this.askNotificationsOnce();
                }
            });
        } else {
            this.mainPage.post(new Runnable() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda60
                @Override // java.lang.Runnable
                public final void run() {
                    LauncherActivity.this.askReportsConsent();
                }
            });
        }
        UpdateChecker.schedule(this);
        this.forceUpdateDialog = getIntent() != null && getIntent().getBooleanExtra("show_update", SERVER);
        if (bundle == null) {
            resumeRunningGame();
        }
    }

    /* renamed from: lambda$onCreate$0$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m405lambda$onCreate$0$rustalkeranomalyLauncherActivity() {
        CrashReporter.gpu(this.prefs);
    }

    private void startTestDownload(Intent intent) {
        if (intent == null || intent.getStringExtra("dl_test_link") == null) {
            return;
        }
        String stringExtra = intent.getStringExtra("dl_test_link");
        String stringExtra2 = intent.getStringExtra("dl_test_dir");
        intent.removeExtra("dl_test_link");
        intent.removeExtra("dl_test_dir");
        if (stringExtra2 == null || !stringExtra.startsWith("https://") || DownloadService.state.running) {
            return;
        }
        try {
            File canonicalFile = new File(stringExtra2).getCanonicalFile();
            if (new File(GameFiles.storageRoot(), "Download").getCanonicalFile().equals(canonicalFile.getParentFile()) && canonicalFile.getName().startsWith("CoP_test")) {
                startForegroundService(new Intent(this, (Class<?>) DownloadService.class).setAction("ru.stalker.anomaly.download.START").putExtra("link", stringExtra).putExtra("dir", canonicalFile.getAbsolutePath()));
                Log.i("StalkerDownload", "test download to " + String.valueOf(canonicalFile));
            }
        } catch (IOException unused) {
        }
    }

    private boolean openModArchive(Intent intent) {
        final Uri uri;
        if (intent == null || this.modsUi == null) {
            return SERVER;
        }
        String action = intent.getAction();
        if ("android.intent.action.VIEW".equals(action)) {
            uri = intent.getData();
        } else {
            uri = "android.intent.action.SEND".equals(action) ? (Uri) intent.getParcelableExtra("android.intent.extra.STREAM") : null;
        }
        if (uri == null) {
            return SERVER;
        }
        intent.setAction("android.intent.action.MAIN");
        intent.setData(null);
        getWindow().getDecorView().postDelayed(new Runnable() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                LauncherActivity.this.m414lambda$openModArchive$1$rustalkeranomalyLauncherActivity(uri);
            }
        }, 500L);
        return true;
    }

    /* renamed from: lambda$openModArchive$1$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m414lambda$openModArchive$1$rustalkeranomalyLauncherActivity(Uri uri) {
        showPage(this.modsPage);
        this.modsUi.importArchive(uri);
    }

    @Override // android.app.Activity
    protected void onNewIntent(Intent intent) {
        super.onNewIntent(intent);
        if (intent != null && intent.getStringExtra("coop_ended") != null) {
            final String stringExtra = intent.getStringExtra("coop_ended");
            intent.removeExtra("coop_ended");
            getWindow().getDecorView().postDelayed(new Runnable() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda57
                @Override // java.lang.Runnable
                public final void run() {
                    LauncherActivity.this.m406lambda$onNewIntent$2$rustalkeranomalyLauncherActivity(stringExtra);
                }
            }, 600L);
            return;
        }
        if (intent != null && intent.getBooleanExtra("shop_resume", SERVER)) {
            intent.removeExtra("shop_resume");
            this.shopResume = true;
            this.autoplay = true;
            relaunchAfterGameExit(0);
            return;
        }
        if (openModArchive(intent)) {
            return;
        }
        startTestDownload(intent);
        if (intent != null && intent.getBooleanExtra("show_update", SERVER)) {
            this.forceUpdateDialog = true;
        } else {
            resumeRunningGame();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* renamed from: onUpdateInfo, reason: merged with bridge method [inline-methods] */
    public void m413lambda$onResume$16$rustalkeranomalyLauncherActivity(UpdateChecker.Info info) {
        if (isFinishing() || info == null) {
            return;
        }
        this.lastUpdate = info;
        CsHome.Hud hud = this.home;
        if (hud != null) {
            this.updateShown = true;
            hud.version.setVisibility(8);
            this.home.update.setText("Обновить до " + info.version);
            this.home.update.setVisibility(0);
        }
        if ((!info.version.equals(this.prefs.getString("upd_dialog_shown", null)) || this.forceUpdateDialog) && dialogsReady() && !this.starting) {
            this.forceUpdateDialog = SERVER;
            this.prefs.edit().putString("upd_dialog_shown", info.version).apply();
            this.updateDialogShownNow = true;
            showUpdateDialog(info);
        }
    }

    private boolean dialogsReady() {
        return CrashReporter.consentAsked(this.prefs);
    }

    private void onBroadcasts(List<Broadcasts.Item> list) {
        if (isFinishing() || isDestroyed()) {
            return;
        }
        final Broadcasts.Item item = null;
        Broadcasts.Item item2 = null;
        for (Broadcasts.Item item3 : list) {
            if (item3.kind.equals("banner") && item == null) {
                item = item3;
            }
            if (item3.kind.equals("dialog") || item3.kind.equals("important")) {
                if (item2 == null && Broadcasts.isDue(this, item3)) {
                    item2 = item3;
                }
            }
        }
        TextView textView = this.bannerLine;
        if (textView != null) {
            if (item != null) {
                textView.setText(item.title.isEmpty() ? item.body : item.title);
                this.bannerLine.setVisibility(0);
                this.bannerLine.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda31
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        LauncherActivity.this.m402lambda$onBroadcasts$3$rustalkeranomalyLauncherActivity(item, view);
                    }
                });
                if (Broadcasts.isDue(this, item)) {
                    Broadcasts.markShown(this, item);
                }
            } else {
                textView.setVisibility(8);
            }
        }
        final boolean z = (item2 == null || this.updateDialogShownNow || !dialogsReady() || this.starting) ? false : true;
        if (z) {
            showBroadcastDialog(item2);
        }
        this.updateDialogShownNow = SERVER;
        final ArrayList arrayList = new ArrayList();
        for (Broadcasts.Item item4 : list) {
            if (item4.kind.equals("notification")) {
                arrayList.add(item4);
            }
        }
        if (arrayList.isEmpty()) {
            return;
        }
        final Context applicationContext = getApplicationContext();
        new Thread(new Runnable() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda32
            @Override // java.lang.Runnable
            public final void run() {
                LauncherActivity.this.m404lambda$onBroadcasts$5$rustalkeranomalyLauncherActivity(applicationContext, arrayList, z);
            }
        }, "broadcast-notify").start();
    }

    /* renamed from: lambda$onBroadcasts$3$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m402lambda$onBroadcasts$3$rustalkeranomalyLauncherActivity(Broadcasts.Item item, View view) {
        String resolveUrl = item.buttons.isEmpty() ? null : Broadcasts.resolveUrl(this, item.buttons.get(0).url);
        if (resolveUrl != null) {
            Broadcasts.markClicked(this, item, true);
            openUrl(resolveUrl);
        } else {
            if (item.body.isEmpty()) {
                return;
            }
            showBroadcastDialog(item);
        }
    }

    /* renamed from: lambda$onBroadcasts$5$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m404lambda$onBroadcasts$5$rustalkeranomalyLauncherActivity(Context context, List list, boolean z) {
        final List<Broadcasts.Item> notifyItems = Broadcasts.notifyItems(context, list);
        if (notifyItems.isEmpty() || z) {
            return;
        }
        runOnUiThread(new Runnable() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda27
            @Override // java.lang.Runnable
            public final void run() {
                LauncherActivity.this.m403lambda$onBroadcasts$4$rustalkeranomalyLauncherActivity(notifyItems);
            }
        });
    }

    /* renamed from: lambda$onBroadcasts$4$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m403lambda$onBroadcasts$4$rustalkeranomalyLauncherActivity(List list) {
        if (isFinishing() || isDestroyed() || this.starting) {
            return;
        }
        Broadcasts.Item item = (Broadcasts.Item) list.get(0);
        Broadcasts.markNotified(this, item);
        showBroadcastDialog(item);
    }

    private void showBroadcastDialog(final Broadcasts.Item item) {
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(dp(20.0f), dp(12.0f), dp(20.0f), dp(6.0f));
        if (item.image != null) {
            ImageView imageView = new ImageView(this);
            imageView.setImageBitmap(item.image);
            imageView.setAdjustViewBounds(true);
            imageView.setMaxHeight(dp(220.0f));
            imageView.setScaleType(ImageView.ScaleType.FIT_CENTER);
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
            layoutParams.bottomMargin = dp(10.0f);
            linearLayout.addView(imageView, layoutParams);
        }
        if (!item.body.isEmpty()) {
            TextView text = text(item.body, 14.0f, TEXT);
            text.setAutoLinkMask(1);
            text.setLinksClickable(true);
            text.setMovementMethod(LinkMovementMethod.getInstance());
            linearLayout.addView(text);
        }
        ScrollView scrollView = new ScrollView(this);
        scrollView.addView(linearLayout);
        AlertDialog.Builder view = dialog().setView(scrollView);
        if (!item.title.isEmpty()) {
            view.setTitle(item.title);
        }
        List<Broadcasts.Button> list = item.buttons;
        if (list.isEmpty()) {
            view.setPositiveButton("Закрыть", new DialogInterface.OnClickListener() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda62
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i) {
                    LauncherActivity.this.m446lambda$showBroadcastDialog$6$rustalkeranomalyLauncherActivity(item, dialogInterface, i);
                }
            });
        } else {
            for (int i = 0; i < list.size(); i++) {
                final Broadcasts.Button button = list.get(i);
                DialogInterface.OnClickListener onClickListener = new DialogInterface.OnClickListener() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda63
                    @Override // android.content.DialogInterface.OnClickListener
                    public final void onClick(DialogInterface dialogInterface, int i2) {
                        LauncherActivity.this.m447lambda$showBroadcastDialog$7$rustalkeranomalyLauncherActivity(button, item, dialogInterface, i2);
                    }
                };
                if (i == 0) {
                    view.setPositiveButton(button.text, onClickListener);
                } else if (i == 1) {
                    view.setNegativeButton(button.text, onClickListener);
                } else {
                    view.setNeutralButton(button.text, onClickListener);
                }
            }
        }
        view.setCancelable(true ^ item.kind.equals("important"));
        Broadcasts.markShown(this, item);
        view.show();
    }

    /* renamed from: lambda$showBroadcastDialog$6$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m446lambda$showBroadcastDialog$6$rustalkeranomalyLauncherActivity(Broadcasts.Item item, DialogInterface dialogInterface, int i) {
        Broadcasts.markClicked(this, item, SERVER);
    }

    /* renamed from: lambda$showBroadcastDialog$7$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m447lambda$showBroadcastDialog$7$rustalkeranomalyLauncherActivity(Broadcasts.Button button, Broadcasts.Item item, DialogInterface dialogInterface, int i) {
        String resolveUrl = Broadcasts.resolveUrl(this, button.url);
        Broadcasts.markClicked(this, item, resolveUrl != null ? true : SERVER);
        if (resolveUrl != null) {
            openUrl(resolveUrl);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showUpdateDialog(final UpdateChecker.Info info) {
        UpdateChecker.cancelNotification(this);
        String format = info.size > 0 ? String.format(Locale.ROOT, " · %.1f МБ", Float.valueOf(info.size / 1048576.0f)) : "";
        String releaseNotes = UpdateChecker.releaseNotes(info.changelog);
        String installedVersion = UpdateChecker.installedVersion(this);
        String str = info.version;
        if (releaseNotes.isEmpty()) {
            releaseNotes = "Список изменений — на сайте.";
        }
        CsHome.dialog(this, "Доступна версия " + info.version, "Установлена " + installedVersion + ", вышла " + str + format + ".\n\n" + releaseNotes + "\n\nУстановите поверх текущей версии — настройки, раскладка и сохранения останутся.", "Скачать", new Runnable() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda7
            @Override // java.lang.Runnable
            public final void run() {
                LauncherActivity.this.m456lambda$showUpdateDialog$8$rustalkeranomalyLauncherActivity(info);
            }
        }, "Телеграм", new Runnable() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda8
            @Override // java.lang.Runnable
            public final void run() {
                LauncherActivity.this.m457lambda$showUpdateDialog$9$rustalkeranomalyLauncherActivity();
            }
        }, "Позже");
    }

    /* renamed from: lambda$showUpdateDialog$8$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m456lambda$showUpdateDialog$8$rustalkeranomalyLauncherActivity(UpdateChecker.Info info) {
        openUrl(info.downloadUrl());
    }

    /* renamed from: lambda$showUpdateDialog$9$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m457lambda$showUpdateDialog$9$rustalkeranomalyLauncherActivity() {
        openUrl(RemoteConfig.text(this, "link.channel", TG_CHANNEL_URL));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void askNotificationsOnce() {
        if (Build.VERSION.SDK_INT < 33 || App.common().getBoolean("notif_asked", SERVER)) {
            return;
        }
        App.common().edit().putBoolean("notif_asked", true).apply();
        if (checkSelfPermission("android.permission.POST_NOTIFICATIONS") != 0) {
            requestPermissions(new String[]{"android.permission.POST_NOTIFICATIONS"}, 3);
        }
    }

    private void resumeRunningGame() {
        List<ActivityManager.RunningAppProcessInfo> runningAppProcesses = ((ActivityManager) getSystemService("activity")).getRunningAppProcesses();
        if (runningAppProcesses == null) {
            return;
        }
        for (ActivityManager.RunningAppProcessInfo runningAppProcessInfo : runningAppProcesses) {
            if ((getPackageName() + ":game_anomaly").equals(runningAppProcessInfo.processName)) {
                startActivity(new Intent(this, (Class<?>) GameActivity.class).addFlags(131072));
                return;
            }
        }
    }

    @Override // android.app.Activity
    protected void onResume() {
        super.onResume();
        this.prefs = getSharedPreferences(PREFS, 4);
        UpdateChecker.schedule(this);
        hideBars();
        if (this.handedOff) {
            this.handedOff = SERVER;
            this.starting = SERVER;
            this.statusText.setText("");
            this.statusText.setTextColor(CREAM);
            hubReturn();
        }
        if (getIntent() != null && getIntent().getStringExtra("coop_ended") != null) {
            final String stringExtra = getIntent().getStringExtra("coop_ended");
            getIntent().removeExtra("coop_ended");
            getWindow().getDecorView().postDelayed(new Runnable() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda46
                @Override // java.lang.Runnable
                public final void run() {
                    LauncherActivity.this.m407lambda$onResume$10$rustalkeranomalyLauncherActivity(stringExtra);
                }
            }, 600L);
        }
        openModArchive(getIntent());
        if (getIntent() != null && getIntent().getBooleanExtra("dogon_topup", SERVER)) {
            getIntent().removeExtra("dogon_topup");
            new Handler(Looper.getMainLooper()).postDelayed(new Runnable() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda47
                @Override // java.lang.Runnable
                public final void run() {
                    LauncherActivity.this.m408lambda$onResume$11$rustalkeranomalyLauncherActivity();
                }
            }, 700L);
        }
        if (getIntent() != null && getIntent().getBooleanExtra("open_shop", SERVER) && ShopApi.devDevice()) {
            getIntent().removeExtra("open_shop");
            new Handler(Looper.getMainLooper()).postDelayed(new Runnable() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda48
                @Override // java.lang.Runnable
                public final void run() {
                    LauncherActivity.this.m409lambda$onResume$12$rustalkeranomalyLauncherActivity();
                }
            }, 600L);
        }
        if (getIntent() != null && getIntent().getBooleanExtra("open_settings", SERVER) && ShopApi.devDevice()) {
            final int intExtra = getIntent().getIntExtra("settings_tab", 0);
            getIntent().removeExtra("open_settings");
            new Handler(Looper.getMainLooper()).postDelayed(new Runnable() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda49
                @Override // java.lang.Runnable
                public final void run() {
                    LauncherActivity.this.m410lambda$onResume$13$rustalkeranomalyLauncherActivity(intExtra);
                }
            }, 600L);
        }
        if (!this.hubMode && this.prefs.getBoolean("moved_to_unified", SERVER) && !this.prefs.getBoolean("moved_notice_shown", SERVER)) {
            this.prefs.edit().putBoolean("moved_notice_shown", true).apply();
            getWindow().getDecorView().post(new Runnable() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda50
                @Override // java.lang.Runnable
                public final void run() {
                    LauncherActivity.this.showMovedNotice();
                }
            });
        }
        if (this.hubMode && getIntent().getStringExtra("page") != null) {
            final String stringExtra2 = getIntent().getStringExtra("page");
            getIntent().removeExtra("page");
            this.hubSub = getIntent().getStringExtra("sub");
            getIntent().removeExtra("sub");
            View view = this.mainPage;
            if (view != null) {
                view.setAlpha(0.0f);
            }
            getWindow().getDecorView().post(new Runnable() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda51
                @Override // java.lang.Runnable
                public final void run() {
                    LauncherActivity.this.m411lambda$onResume$14$rustalkeranomalyLauncherActivity(stringExtra2);
                }
            });
        }
        if (getIntent() != null && getIntent().getBooleanExtra("autoplay", SERVER) && !this.autoplayIntentUsed) {
            getIntent().removeExtra("autoplay");
            this.autoplayIntentUsed = true;
            this.autoplay = true;
            boolean booleanExtra = getIntent().getBooleanExtra("shop_resume", SERVER);
            this.shopResume = booleanExtra;
            if (booleanExtra) {
                getWindow().getDecorView().postDelayed(new Runnable() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda52
                    @Override // java.lang.Runnable
                    public final void run() {
                        LauncherActivity.this.m412lambda$onResume$15$rustalkeranomalyLauncherActivity();
                    }
                }, 500L);
            }
            this.testArgs = ShopApi.devDevice() ? getIntent().getStringExtra("args_extra") : null;
            this.coopExtras = getIntent().getStringExtra("coop_role") == null ? null : new Bundle(getIntent().getExtras());
            String stringExtra3 = getIntent().getStringExtra("coop_social");
            if (stringExtra3 != null && ShopApi.devDevice()) {
                getIntent().removeExtra("coop_social");
                this.autoplay = SERVER;
                coopSocialTest(stringExtra3, getIntent().getStringExtra("coop_nick"));
            }
            int intExtra2 = getIntent().getIntExtra("render_height", 0);
            if (intExtra2 > 0) {
                this.prefs.edit().putInt("render_height", intExtra2).apply();
            }
            this.prefs.edit().remove("launched_at").apply();
        }
        if (this.hubMode && this.autoplay && this.hubStatus == null) {
            hubLaunchScreen();
        }
        startTestDownload(getIntent());
        refresh();
        reportLastRun();
        UpdateChecker.checkAsync(this, new UpdateChecker.Result() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda53
            @Override // ru.stalker.anomaly.UpdateChecker.Result
            public final void done(UpdateChecker.Info info) {
                LauncherActivity.this.m413lambda$onResume$16$rustalkeranomalyLauncherActivity(info);
            }
        });
        this.ticker.removeCallbacks(this.poll);
        this.ticker.post(this.poll);
        this.ticker.removeCallbacks(this.onlinePoll);
        this.ticker.post(this.onlinePoll);
        if (this.shopUi != null && this.shopPage.getVisibility() == 0) {
            this.shopUi.onResume();
        }
        View view2 = this.mainPage;
        if (view2 != null && view2.getVisibility() == 0) {
            refreshShopTile();
            checkShopPacks();
        }
        if (this.socialUi != null) {
            SocialApi.init(this, socialHostDir());
            if (this.gameDir != null && SocialApi.statsFile == null) {
                SocialApi.statsFile = new File(new File(new File(GameFiles.ownDir(this.gameDir), "appdata"), "shop"), "stats.json");
            }
            SocialApi.startPresence("launcher", null);
            CoopLog.recover(this, gameProcessAlive());
            if (this.socialPage.getVisibility() == 0) {
                this.socialUi.onShow();
            } else {
                this.socialUi.pollBadge();
            }
        }
        if (this.me404At == 0 || SocialApi.profileChangedAt > this.me404At || SystemClock.uptimeMillis() - this.me404At > 600000) {
            refreshGoogle();
        }
        applyRemoteTexts();
        RemoteConfig.refreshAsync(this, new Runnable() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda54
            @Override // java.lang.Runnable
            public final void run() {
                LauncherActivity.this.applyRemoteTexts();
            }
        });
        if (this.walletTouched) {
            return;
        }
        this.walletTouched = true;
        Log.i("StalkerShop", "wallet " + ShopApi.wallet(this));
    }

    /* renamed from: lambda$onResume$11$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m408lambda$onResume$11$rustalkeranomalyLauncherActivity() {
        View view = this.shopPage;
        if (view == null || this.shopUi == null || this.starting) {
            return;
        }
        showPage(view);
        this.shopUi.showDogonTopup();
    }

    /* renamed from: lambda$onResume$12$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m409lambda$onResume$12$rustalkeranomalyLauncherActivity() {
        View view = this.shopPage;
        if (view != null) {
            showPage(view);
        }
    }

    /* renamed from: lambda$onResume$13$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m410lambda$onResume$13$rustalkeranomalyLauncherActivity(int i) {
        View view = this.settingsPage;
        if (view == null) {
            return;
        }
        showPage(view);
        this.settingsUi.openTab(i);
    }

    /* renamed from: lambda$onResume$15$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m412lambda$onResume$15$rustalkeranomalyLauncherActivity() {
        relaunchAfterGameExit(0);
    }

    @Override // android.app.Activity
    protected void onPause() {
        super.onPause();
        this.ticker.removeCallbacks(this.onlinePoll);
        this.ticker.removeCallbacks(this.poll);
        SocialApi.stopPresence();
        if (this.socialUi == null || this.socialPage.getVisibility() != 0) {
            return;
        }
        this.socialUi.onHide();
    }

    private File socialHostDir() {
        if (this.gameDir == null) {
            return null;
        }
        return new File(new File(GameFiles.ownDir(this.gameDir), "appdata"), "shop");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void backToMain() {
        if (this.hubMode) {
            finish();
        } else {
            showPage(this.mainPage);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showMovedNotice() {
        String str;
        if (isFinishing() || isDestroyed()) {
            return;
        }
        final Intent launchIntentForPackage = getPackageManager().getLaunchIntentForPackage("ru.stalker.soc");
        boolean english = Lang.english();
        AlertDialog.Builder title = new AlertDialog.Builder(this, android.R.style.Theme.DeviceDefault.Dialog.Alert).setTitle(english ? "Everything moved to «S.T.A.L.K.E.R»" : "Всё перешло в «S.T.A.L.K.E.R»");
        if (english) {
            str = "Your game folder, button layout, controls and settings are now in the common «S.T.A.L.K.E.R» launcher — all four games, the shop, the community and multiplayer in one place. Your wallet and tokens are shared. You can remove this launcher.";
        } else {
            str = "Папка игры, раскладка кнопок, управление и настройки перенесены в общий лаунчер «S.T.A.L.K.E.R» — в нём все четыре игры, магазин, сообщество и сетевая игра. Кошелёк и жетоны общие. Этот лаунчер можно удалить.";
        }
        AlertDialog.Builder negativeButton = title.setMessage(str).setNegativeButton(english ? "Later" : "Позже", (DialogInterface.OnClickListener) null);
        if (launchIntentForPackage != null) {
            negativeButton.setPositiveButton(english ? "Open" : "Открыть", new DialogInterface.OnClickListener() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda64
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i) {
                    LauncherActivity.this.m452lambda$showMovedNotice$17$rustalkeranomalyLauncherActivity(launchIntentForPackage, dialogInterface, i);
                }
            });
        }
        negativeButton.show();
    }

    /* renamed from: lambda$showMovedNotice$17$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m452lambda$showMovedNotice$17$rustalkeranomalyLauncherActivity(Intent intent, DialogInterface dialogInterface, int i) {
        startActivity(intent);
    }

    private void hubLaunchScreen() {
        View view = this.mainPage;
        if (view == null || this.statusText == null) {
            return;
        }
        this.hubArmed = this.hubBackPage == null ? true : SERVER;
        view.animate().cancel();
        this.mainPage.setAlpha(0.0f);
        hubWait(this.statusText.length() > 0 ? this.statusText.getText() : "Запуск игры…");
        if (this.hubWatching) {
            return;
        }
        this.hubWatching = true;
        this.statusText.addTextChangedListener(new TextWatcher() { // from class: ru.stalker.anomaly.LauncherActivity.2
            @Override // android.text.TextWatcher
            public void beforeTextChanged(CharSequence charSequence, int i, int i2, int i3) {
            }

            @Override // android.text.TextWatcher
            public void onTextChanged(CharSequence charSequence, int i, int i2, int i3) {
            }

            @Override // android.text.TextWatcher
            public void afterTextChanged(Editable editable) {
                if (editable.length() <= 0 || LauncherActivity.this.hubStatus == null) {
                    return;
                }
                LauncherActivity.this.hubStatus.setText(editable);
            }
        });
    }

    private boolean hubReturn() {
        View view = this.hubBackPage;
        if (view == null) {
            return SERVER;
        }
        this.hubBackPage = null;
        hubWait(null);
        showPage(view);
        return true;
    }

    private void hubWait(CharSequence charSequence) {
        if (charSequence == null) {
            TextView textView = this.hubStatus;
            if (textView != null) {
                textView.setVisibility(8);
                return;
            }
            return;
        }
        if (this.hubStatus == null && this.mainPage != null) {
            TextView textView2 = new TextView(this);
            this.hubStatus = textView2;
            textView2.setGravity(17);
            this.hubStatus.setTypeface(Typeface.create("sans-serif-condensed", 1));
            this.hubStatus.setTextColor(-857389);
            this.hubStatus.setTextSize(17.0f);
            this.hubStatus.setLetterSpacing(0.04f);
            this.hubStatus.setShadowLayer(dp(6.0f), 0.0f, dp(1.0f), -436207616);
            ((FrameLayout) this.mainPage.getParent()).addView(this.hubStatus, new FrameLayout.LayoutParams(-1, -2, 17));
        }
        TextView textView3 = this.hubStatus;
        if (textView3 == null) {
            return;
        }
        textView3.setText(charSequence);
        this.hubStatus.setVisibility(0);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code restructure failed: missing block: B:103:0x00e9, code lost:
    
        if (r11.equals("social") == false) goto L35;
     */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    /* renamed from: openHubPage, reason: merged with bridge method [inline-methods] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public void m411lambda$onResume$14$rustalkeranomalyLauncherActivity(java.lang.String r11) {
        /*
            Method dump skipped, instructions count: 482
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.anomaly.LauncherActivity.m411lambda$onResume$14$rustalkeranomalyLauncherActivity(java.lang.String):void");
    }

    @Override // android.app.Activity, android.view.Window.Callback
    public void onWindowFocusChanged(boolean z) {
        View view;
        super.onWindowFocusChanged(z);
        if (z && this.hubMode && this.hubArmed && (view = this.mainPage) != null && view.getVisibility() == 0 && !this.starting && !this.autoplay) {
            AlertDialog alertDialog = this.launchGuide;
            if (alertDialog == null || !alertDialog.isShowing()) {
                View view2 = this.downloadPage;
                if ((view2 != null && view2.getVisibility() == 0) || this.autoplayPosted || DownloadService.state.running) {
                    return;
                }
                finish();
            }
        }
    }

    @Override // android.app.Activity
    public void onBackPressed() {
        if (this.shopPage.getVisibility() == 0) {
            if (this.shopUi.back()) {
                return;
            }
            closeShop();
            return;
        }
        View view = this.socialPage;
        if (view != null && view.getVisibility() == 0) {
            if (this.socialUi.back()) {
                return;
            }
            backToMain();
            return;
        }
        View view2 = this.mpPage;
        if (view2 != null && view2.getVisibility() == 0) {
            if (this.mpUi.back()) {
                return;
            }
            backToMain();
            return;
        }
        View view3 = this.modsPage;
        if (view3 != null && view3.getVisibility() == 0) {
            if (this.modsUi.back()) {
                return;
            }
            backToMain();
        } else if (this.starting || !hubReturn()) {
            if (this.mainPage.getVisibility() != 0) {
                backToMain();
            } else {
                super.onBackPressed();
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void closeShop() {
        if (this.shopUi.giftMode()) {
            this.shopUi.setGift(null, null);
            showPage(this.socialPage);
        } else {
            backToMain();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void openGiftShop(String str, String str2) {
        this.shopUi.setGift(str2, new ShopPage.GiftSender() { // from class: ru.stalker.anomaly.LauncherActivity.3
            @Override // ru.stalker.anomaly.ShopPage.GiftSender
            public void pick(ShopPage.GiftItem giftItem) {
                LauncherActivity.this.shopUi.setGift(null, null);
                LauncherActivity.this.socialUi.giftPicked(giftItem);
                LauncherActivity launcherActivity = LauncherActivity.this;
                launcherActivity.showPage(launcherActivity.socialPage);
            }

            @Override // ru.stalker.anomaly.ShopPage.GiftSender
            public void finished(boolean z) {
                LauncherActivity.this.shopUi.setGift(null, null);
                LauncherActivity launcherActivity = LauncherActivity.this;
                launcherActivity.showPage(launcherActivity.socialPage);
            }
        });
        showPage(this.shopPage);
    }

    private static boolean hungAtFirstMenu(File file, long j) {
        String readText;
        int lastIndexOf;
        if (file == null || !file.isFile() || file.lastModified() < j - 2000 || file.length() > 1500000 || (readText = GameFiles.readText(file)) == null || !readText.contains("GL thread: on") || (lastIndexOf = readText.lastIndexOf("first menu render frame")) < 0) {
            return SERVER;
        }
        String substring = readText.substring(lastIndexOf);
        if (substring.split("\n").length >= 40 || substring.contains("KERNEL:QUIT") || substring.contains("fast exit") || substring.contains("long frame") || substring.contains("Loading") || substring.contains("memory relief") || substring.contains("FATAL")) {
            return SERVER;
        }
        return true;
    }

    private static boolean hungBeforeMenu(File file, long j) {
        String readText;
        if (file == null || !file.isFile() || file.lastModified() < j - 2000 || file.length() > 3000000 || System.currentTimeMillis() - j < 90000 || (readText = GameFiles.readText(file)) == null || readText.length() < 200 || readText.contains("first menu render frame") || readText.contains("KERNEL:QUIT") || readText.contains("fast exit") || readText.contains("FATAL") || readText.contains("stack trace") || readText.contains("Loading level")) {
            return SERVER;
        }
        return true;
    }

    private boolean dropDriverShaderCache() {
        File[] listFiles = getCacheDir().listFiles();
        if (listFiles == null) {
            return SERVER;
        }
        boolean z = false;
        for (File file : listFiles) {
            if (file.getName().contains("shaders_cache") && file.isFile() && file.delete()) {
                z = true;
            }
        }
        return z;
    }

    private void reportLastRun() {
        String str;
        String str2;
        final long j = this.prefs.getLong("launched_at", 0L);
        if (j == 0 || this.gameDir == null || gameProcessAlive()) {
            return;
        }
        this.prefs.edit().remove("launched_at").apply();
        SharedPreferences sharedPreferences = this.prefs;
        boolean z = SERVER;
        if (!sharedPreferences.getBoolean("menu_seen", SERVER)) {
            final File lastLog = GameFiles.lastLog(this.gameDir);
            new Thread(new Runnable() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda95
                @Override // java.lang.Runnable
                public final void run() {
                    LauncherActivity.this.m433lambda$reportLastRun$18$rustalkeranomalyLauncherActivity(lastLog, j);
                }
            }, "menu-seen").start();
        }
        String tracedNote = GameFiles.tracedNote(this.gameDir, j);
        String lastFailure = GameFiles.lastFailure(this.gameDir, j);
        if (hungAtFirstMenu(GameFiles.lastLog(this.gameDir), j) && !this.prefs.getBoolean("no_gl_thread", SERVER)) {
            this.prefs.edit().putBoolean("no_gl_thread", true).apply();
            this.statusText.setText("Прошлый запуск завис на первом экране. Следующий пойдёт без отдельного потока графики — нажмите «Играть» ещё раз.");
            this.statusText.setTextColor(WARN);
        }
        if (hungBeforeMenu(GameFiles.lastLog(this.gameDir), j) && dropDriverShaderCache()) {
            this.statusText.setText("Прошлый запуск завис до меню. Кэш графики сброшен — нажмите «Играть» ещё раз.");
            this.statusText.setTextColor(WARN);
        }
        healOverlay(this.gameDir, j);
        File file = this.gameDir;
        if (tracedNote == null && lastFailure == null) {
            z = true;
        }
        sendRunReport(file, j, z);
        if (tracedNote != null) {
            this.statusText.setText("Прошлый запуск: игру остановила другая программа на устройстве");
            this.statusText.setTextColor(WARN);
            showText("Игру остановила другая программа", GameFiles.tracedExplanation(tracedNote), CrashReporter.allowed(this.prefs) ? null : new LauncherActivity$$ExternalSyntheticLambda96(this));
            return;
        }
        if (lastFailure == null) {
            return;
        }
        if (isHwuiCrash(lastFailure) && !"sw".equals(uiRender())) {
            this.prefs.edit().putString("ui_render", "sw").putInt("ui_render_ver", versionCode()).apply();
            lastFailure = "Игра вылетела в системной отрисовке интерфейса (драйвер видеочипа). Следующий запуск будет с упрощённой отрисовкой кнопок — просто нажмите «Играть» ещё раз.\n\n" + lastFailure;
        } else if (isAudioCrash(lastFailure)) {
            int min = Math.min(2, audioFallback() + 1);
            this.prefs.edit().putInt("audio_fallback", min).putString("audio_fallback_drivers", lastFailure.contains("libwilhelm") ? "oboe,null" : "opensl,null").putInt("audio_fallback_ver", versionCode()).apply();
            if (min == 1) {
                str2 = "Игра вылетела в звуковой системе телефона. Следующий запуск пойдёт через запасной способ вывода звука — просто нажмите «Играть» ещё раз.\n\n";
            } else {
                str2 = "Звуковая система телефона снова уронила игру. Следующий запуск будет без звука, зато игра запустится. С новой версией лаунчера звук попробуется снова.\n\n";
            }
            lastFailure = str2 + lastFailure;
        } else {
            if (lastFailure.contains("render_r1") && "renderer_r1".equals(GameSettings.current(this, this.gameDir, "renderer", ""))) {
                HashMap hashMap = new HashMap();
                hashMap.put("renderer", "renderer_r3");
                GameSettings.set(this, this.gameDir, hashMap);
                lastFailure = "Игра вылетела в статическом освещении. Следующий запуск будет с динамическим — просто нажмите «Играть» ещё раз. Вернуть статическое: Настройки → Свет и тени → Освещение.\n\n" + lastFailure;
            } else if (lastFailure.contains("No space left on device") || lastFailure.contains("ENOSPC")) {
                lastFailure = "На устройстве кончилось место: игра не смогла записать файл (сохранение, кэш шейдеров или журнал). Сейчас свободно " + (this.gameDir.getUsableSpace() >> 20) + " МБ. Освободите хотя бы 1–2 ГБ — удалите ненужные фото, видео или приложения — и нажмите «Играть» ещё раз.\n\n" + lastFailure;
            } else if (lastFailure.contains("scopedStorage") || lastFailure.contains("/Android/obb/") || lastFailure.contains("\\Android\\obb\\")) {
                lastFailure = "Похоже, лаунчер запущен внутри программы-клонировщика («двойные приложения», «второе пространство»). В ней у игры своя закрытая папка, и файлы игры не находятся. Установите лаунчер обычным способом и запускайте его с рабочего стола.\n\n" + lastFailure;
            } else if (lastFailure.contains("Main menu was not created")) {
                String failedScript = failedScript(lastFailure);
                if (failedScript != null) {
                    str = "Ошибка в сценарии " + failedScript + " (папка openxray/gamedata/scripts). ";
                } else {
                    str = "";
                }
                lastFailure = "Главное меню не открылось: его скрипт из мода упал с ошибкой. " + str + "Чаще всего это моды с меню настроек модов (MCM) или сборки под другую версию «Аномалии»: уберите или обновите мод, который меняет меню, и нажмите «Играть» ещё раз." + (failedScript == null ? " Какой файл мода сломан — видно в журнале игры." : "") + "\n\n" + lastFailure;
            } else if (lastFailure.contains("doesn't correspond to the spawn")) {
                lastFailure = "Это сохранение сделано с другим набором модов или другими файлами игры, с нынешними оно не загружается. Загрузите другое сохранение или начните новую игру. Если ставили или убирали моды — верните тот набор, с которым сохранялись.\n\n" + lastFailure;
            } else if (lastFailure.contains("GpuMemory")) {
                lastFailure = "Система телефона закрыла игру: она заняла больше видеопамяти, чем телефон разрешает одному приложению.\n\nЧто сделать: в «Графике» снизьте качество текстур и дальность прорисовки, уберите тяжёлые моды текстур и нажмите «Играть» ещё раз.\n\n" + lastFailure;
            } else if (lastFailure.contains("Out of memory: can't allocate")) {
                lastFailure = "Игре не хватило памяти телефона. Чаще всего так бывает с тяжёлыми модами или когда качество текстур выше, чем тянет телефон.\n\nЧто сделать: закройте другие приложения, в «Графике» снизьте качество текстур и разрешение, уберите тяжёлые моды и запустите снова.\n\n" + lastFailure;
            } else if (lastFailure.contains("Повреждён архив «Аномалии»") || lastFailure.contains("! Ошибка чтения архива «Аномалии»")) {
                lastFailure = "Игра не смогла прочитать данные из архива. Его имя указано ниже. Штатные архивы можно сверить через «Настройки» → «Прочее» → «Проверить файлы игры».\n\n" + lastFailure;
            } else if (isGameDataError(lastFailure)) {
                lastFailure = "Похоже, дело в файлах игры, а не в приложении: в копии нет нужного раздела или файла либо файл испорчен. Так бывает с модами, «сборками» из интернета и неполными копиями.\n\nЧто сделать: уберите моды и аддоны (папку openxray/gamedata/… с чужими файлами) и скачайте игру заново кнопкой «Скачать игру» (нужна чистая «Аномалия» 1.5.3) — или скопируйте заново папку db. Если копия точно чистая — пришлите этот текст.\n\n" + lastFailure;
            }
        }
        this.statusText.setText("Прошлый запуск завершился с ошибкой");
        this.statusText.setTextColor(WARN);
        showText("Игра вылетела", lastFailure, CrashReporter.allowed(this.prefs) ? null : new LauncherActivity$$ExternalSyntheticLambda96(this));
    }

    /* renamed from: lambda$reportLastRun$18$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m433lambda$reportLastRun$18$rustalkeranomalyLauncherActivity(File file, long j) {
        if (file == null || file.lastModified() < j - 2000 || !CrashReporter.reachedMenu(file)) {
            return;
        }
        this.prefs.edit().putBoolean("menu_seen", true).apply();
    }

    private boolean clonerNotice(File file) {
        if (App.common().getBoolean("cloner_ok", SERVER) || !insideCloner(file)) {
            return SERVER;
        }
        dialog().setTitle("Запуск в программе-клонировщике").setMessage("Похоже, лаунчер запущен внутри программы-клонировщика («двойные приложения», «второе пространство»). У неё своя память вместо памяти телефона: игра не видит своих файлов или видит не те, отсюда вылеты при запуске.\n\nУстановите лаунчер обычным способом, без клонировщика, и запускайте его со стола телефона.").setPositiveButton("Понятно", (DialogInterface.OnClickListener) null).setNegativeButton("Запустить всё равно", new DialogInterface.OnClickListener() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda2
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                LauncherActivity.this.m384lambda$clonerNotice$19$rustalkeranomalyLauncherActivity(dialogInterface, i);
            }
        }).show();
        return true;
    }

    /* renamed from: lambda$clonerNotice$19$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m384lambda$clonerNotice$19$rustalkeranomalyLauncherActivity(DialogInterface dialogInterface, int i) {
        App.common().edit().putBoolean("cloner_ok", true).apply();
        play();
    }

    private boolean insideCloner(File file) {
        String str = getApplicationInfo().dataDir;
        int lastIndexOf = str == null ? -1 : str.lastIndexOf("/" + getPackageName());
        if (lastIndexOf > 0) {
            String[] split = str.substring(0, lastIndexOf).split("/");
            for (String str2 : split) {
                if (str2.indexOf(46) >= 0) {
                    return true;
                }
            }
        }
        if (GameFiles.storageRoot().getAbsolutePath().contains("scopedStorage") || file.getAbsolutePath().contains("scopedStorage")) {
            return true;
        }
        return SERVER;
    }

    private void relaunchAfterGameExit(final int i) {
        if (isFinishing() || isDestroyed()) {
            return;
        }
        if (gameProcessAlive() && i < 40) {
            this.ticker.postDelayed(new Runnable() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda104
                @Override // java.lang.Runnable
                public final void run() {
                    LauncherActivity.this.m432xd844f79(i);
                }
            }, 250L);
            return;
        }
        if (this.autoplay && !this.starting && this.gameDir != null) {
            this.autoplay = SERVER;
            play();
        } else {
            refresh();
        }
    }

    /* renamed from: lambda$relaunchAfterGameExit$20$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m432xd844f79(int i) {
        relaunchAfterGameExit(i + 1);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean gameProcessAlive() {
        List<ActivityManager.RunningAppProcessInfo> runningAppProcesses = ((ActivityManager) getSystemService("activity")).getRunningAppProcesses();
        if (runningAppProcesses == null) {
            return SERVER;
        }
        for (ActivityManager.RunningAppProcessInfo runningAppProcessInfo : runningAppProcesses) {
            if ((getPackageName() + ":game_anomaly").equals(runningAppProcessInfo.processName)) {
                return true;
            }
        }
        return SERVER;
    }

    private static boolean isHwuiCrash(String str) {
        if (str.contains("#00 libhwui")) {
            return true;
        }
        if (!str.contains("libhwui")) {
            return SERVER;
        }
        if (str.contains("eglSwap") || str.contains("libGLES") || str.contains("libEGL")) {
            return true;
        }
        return SERVER;
    }

    private String uiRender() {
        if (this.prefs.getInt("ui_render_ver", 0) == versionCode()) {
            return this.prefs.getString("ui_render", null);
        }
        return null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void askReportsConsent() {
        if (isFinishing() || CrashReporter.consentAsked(this.prefs)) {
            return;
        }
        TextView text = text("Stalker Mobile сейчас на стадии бета-теста. Порт проверен на немногих телефонах, и на других моделях игра может вылетать. Исправить это можно, только увидев, что именно случилось на вашем телефоне.\n\nРазрешите лаунчеру отправлять разработчику отчёт после неудачного запуска:\n• текст ошибки и последние строки журнала движка;\n• модель телефона, видеочип, версию Android и лаунчера, настройки лаунчера;\n• имена и размеры архивов игры.\nИ один раз на каждую версию — короткую отметку, что игра запустилась, чтобы знать, на каких телефонах всё работает.\n\nВ отчётах нет личных данных, контактов, файлов игры и сохранений. Они хранятся на сервере stalker-mobile.ru не дольше 90 дней и нужны только для исправления ошибок. Решение можно изменить в настройках.", 14.0f, TEXT);
        text.setPadding(dp(20.0f), dp(14.0f), dp(20.0f), dp(6.0f));
        ScrollView scrollView = new ScrollView(this);
        scrollView.addView(text);
        dialog().setTitle("Помогите с бета-тестом").setView(scrollView).setCancelable(SERVER).setPositiveButton("Отправлять отчёты", new DialogInterface.OnClickListener() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda91
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                LauncherActivity.this.m374lambda$askReportsConsent$21$rustalkeranomalyLauncherActivity(dialogInterface, i);
            }
        }).setNegativeButton("Не отправлять", new DialogInterface.OnClickListener() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda92
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                LauncherActivity.this.m375lambda$askReportsConsent$22$rustalkeranomalyLauncherActivity(dialogInterface, i);
            }
        }).show();
    }

    /* renamed from: lambda$askReportsConsent$21$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m374lambda$askReportsConsent$21$rustalkeranomalyLauncherActivity(DialogInterface dialogInterface, int i) {
        App.common().edit().putInt("reports", 1).apply();
        SettingsPage settingsPage = this.settingsUi;
        if (settingsPage != null) {
            settingsPage.reload();
        }
        askNotificationsOnce();
    }

    /* renamed from: lambda$askReportsConsent$22$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m375lambda$askReportsConsent$22$rustalkeranomalyLauncherActivity(DialogInterface dialogInterface, int i) {
        App.common().edit().putInt("reports", 0).apply();
        SettingsPage settingsPage = this.settingsUi;
        if (settingsPage != null) {
            settingsPage.reload();
        }
        askNotificationsOnce();
    }

    private void sendRunReport(final File file, final long j, final boolean z) {
        final boolean allowed = CrashReporter.allowed(this.prefs);
        if (allowed || (z && Build.VERSION.SDK_INT >= 30)) {
            new Thread(new Runnable() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda105
                @Override // java.lang.Runnable
                public final void run() {
                    LauncherActivity.this.m444lambda$sendRunReport$28$rustalkeranomalyLauncherActivity(j, allowed, z, file);
                }
            }, "run-report").start();
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:127:0x0228, code lost:
    
        if (endedStalled(r29) == false) goto L115;
     */
    /* JADX WARN: Code restructure failed: missing block: B:71:0x0211, code lost:
    
        if (r4 < 20) goto L115;
     */
    /* JADX WARN: Code restructure failed: missing block: B:72:0x0214, code lost:
    
        r7 = r17;
     */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Removed duplicated region for block: B:12:0x00eb  */
    /* JADX WARN: Removed duplicated region for block: B:17:0x00f6 A[ADDED_TO_REGION] */
    /* JADX WARN: Removed duplicated region for block: B:20:0x00fe  */
    /* JADX WARN: Removed duplicated region for block: B:22:0x0108 A[RETURN] */
    /* JADX WARN: Removed duplicated region for block: B:24:0x0109  */
    /* JADX WARN: Removed duplicated region for block: B:70:0x020f  */
    /* JADX WARN: Removed duplicated region for block: B:7:0x00dd  */
    /* JADX WARN: Type inference failed for: r17v13 */
    /* JADX WARN: Type inference failed for: r17v14 */
    /* JADX WARN: Type inference failed for: r17v6 */
    /* renamed from: lambda$sendRunReport$28$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    /* synthetic */ void m444lambda$sendRunReport$28$rustalkeranomalyLauncherActivity(long r26, boolean r28, boolean r29, java.io.File r30) {
        /*
            Method dump skipped, instructions count: 709
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.anomaly.LauncherActivity.m444lambda$sendRunReport$28$rustalkeranomalyLauncherActivity(long, boolean, boolean, java.io.File):void");
    }

    /* renamed from: lambda$sendRunReport$23$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m439lambda$sendRunReport$23$rustalkeranomalyLauncherActivity() {
        if (this.starting) {
            return;
        }
        this.statusText.setText("Андроид закрыл игру из-за нехватки оперативной памяти. Закройте другие приложения или снизьте качество текстур.");
        this.statusText.setTextColor(WARN);
    }

    /* renamed from: lambda$sendRunReport$24$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m440lambda$sendRunReport$24$rustalkeranomalyLauncherActivity() {
        Lang.toast(this, "Система закрыла игру: видеопамяти занято больше, чем разрешает телефон. Качество текстур на этом телефоне снижено на ступень.", 1).show();
    }

    /* renamed from: lambda$sendRunReport$25$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m441lambda$sendRunReport$25$rustalkeranomalyLauncherActivity() {
        Lang.toast(this, "Система дважды подряд закрыла игру из-за нехватки памяти — качество текстур вернулось к пределу для этого телефона. Поднять его снова можно в настройках.", 1).show();
    }

    /* renamed from: lambda$sendRunReport$27$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m443lambda$sendRunReport$27$rustalkeranomalyLauncherActivity(String str, final boolean z, final int i) {
        if (i <= 0 || str.equals("ok")) {
            return;
        }
        runOnUiThread(new Runnable() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda55
            @Override // java.lang.Runnable
            public final void run() {
                LauncherActivity.this.m442lambda$sendRunReport$26$rustalkeranomalyLauncherActivity(z, i);
            }
        });
    }

    /* renamed from: lambda$sendRunReport$26$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m442lambda$sendRunReport$26$rustalkeranomalyLauncherActivity(boolean z, int i) {
        if (this.starting) {
            return;
        }
        this.statusText.setText((z ? "Андроид закрыл игру из-за нехватки оперативной памяти. Закройте другие приложения или снизьте качество текстур." : "Прошлый запуск завершился с ошибкой") + " · отчёт №" + i + " отправлен разработчику");
    }

    static boolean endedStalled(String str) {
        int lastIndexOf;
        if (str != null && (lastIndexOf = str.lastIndexOf("OpenXRay STALL: no frame progress")) >= 0 && lastIndexOf > str.lastIndexOf("OpenXRay STALL ended")) {
            return true;
        }
        return SERVER;
    }

    private void healOverlay(File file, long j) {
        String readLimited;
        boolean z;
        try {
            File lastLog = GameFiles.lastLog(file);
            if (lastLog != null && lastLog.lastModified() >= j - 2000 && (readLimited = CrashReporter.readLimited(lastLog, 409600)) != null) {
                boolean z2 = true;
                if (!readLimited.contains("shader include is empty or damaged") && !readLimited.contains("Can't open shader") && !readLimited.contains(": load_includes")) {
                    z = false;
                    if (readLimited.contains("failed to compile") || this.prefs.getInt("overlay_heal_ver", 0) == versionCode()) {
                        z2 = false;
                    }
                    if (!z || z2) {
                        this.prefs.edit().putInt("overlay_heal_ver", versionCode()).apply();
                        new File(GameFiles.ownDir(file), ".overlay_stamp").delete();
                    }
                    return;
                }
                z = true;
                if (readLimited.contains("failed to compile")) {
                }
                z2 = false;
                if (z) {
                }
                this.prefs.edit().putInt("overlay_heal_ver", versionCode()).apply();
                new File(GameFiles.ownDir(file), ".overlay_stamp").delete();
            }
        } catch (Exception unused) {
        }
    }

    private static String tombstoneText(ApplicationExitInfo applicationExitInfo) {
        try {
            InputStream traceInputStream = applicationExitInfo.getTraceInputStream();
            if (traceInputStream == null) {
                if (traceInputStream != null) {
                    traceInputStream.close();
                }
                return null;
            }
            try {
                ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
                byte[] bArr = new byte[16384];
                while (true) {
                    int read = traceInputStream.read(bArr);
                    if (read <= 0 || byteArrayOutputStream.size() >= 2097152) {
                        break;
                    }
                    byteArrayOutputStream.write(bArr, 0, read);
                }
                byte[] byteArray = byteArrayOutputStream.toByteArray();
                StringBuilder sb = new StringBuilder();
                int i = -1;
                int i2 = 0;
                while (i2 <= byteArray.length && sb.length() < 24576) {
                    int i3 = i2 < byteArray.length ? byteArray[i2] & 255 : 0;
                    if ((i3 < 32 || i3 >= 127) && i3 < 128) {
                        if (i >= 0) {
                            int i4 = i2 - i;
                            if (i4 >= 6) {
                                sb.append(new String(byteArray, i, i4, StandardCharsets.UTF_8));
                                sb.append('\n');
                            }
                            i = -1;
                        }
                    } else if (i < 0) {
                        i = i2;
                    }
                    i2++;
                }
                String sb2 = sb.length() > 0 ? sb.toString() : null;
                if (traceInputStream != null) {
                    traceInputStream.close();
                }
                return sb2;
            } finally {
            }
        } catch (Throwable unused) {
            return null;
        }
    }

    private static void attachSideLogs(JSONObject jSONObject, File file, long j) {
        File parentFile = GameFiles.crashFile(file).getParentFile();
        try {
            File file2 = new File(parentFile, "early.txt");
            if (file2.exists() && file2.lastModified() >= j - 2000) {
                jSONObject.put("early_log", CrashReporter.readLimited(file2, 61440));
            }
            File file3 = new File(parentFile, "openal.txt");
            if (file3.exists() && file3.length() > 0 && file3.lastModified() >= j - 2000) {
                jSONObject.put("openal_log", CrashReporter.readLimited(file3, 16384));
            }
            File file4 = new File(parentFile, "activity.txt");
            if (file4.exists() && file4.lastModified() >= j - 2000) {
                jSONObject.put("activity", CrashReporter.readLimited(file4, 20480));
            }
            File file5 = new File(parentFile, "frame_trace.txt");
            File file6 = new File(parentFile, "hang.txt");
            String readLimited = (!file6.exists() || file6.lastModified() < j - 2000) ? null : CrashReporter.readLimited(file6, 4096);
            if (file5.exists() && file5.lastModified() >= j - 2000) {
                jSONObject.put("frame_trace", (readLimited != null ? readLimited + "\n" : "") + CrashReporter.readHeadTail(file5, 24576, 16384));
            } else if (readLimited != null) {
                jSONObject.put("frame_trace", readLimited);
            }
            File file7 = new File(parentFile, "signals.txt");
            if (file7.exists() && file7.lastModified() >= j - 2000) {
                jSONObject.put("signals", CrashReporter.readLimited(file7, 24576));
            }
            File file8 = new File(parentFile, "stages.txt");
            if (file8.exists() && file8.lastModified() >= j - 2000) {
                jSONObject.put("stages", CrashReporter.readHeadTail(file8, 16384, 16384));
            }
            File file9 = new File(parentFile, "perf.txt");
            if (file9.exists() && file9.lastModified() >= j - 2000) {
                jSONObject.put("perf", CrashReporter.readPerf(file9, 49152));
            }
            File file10 = new File(parentFile, "telemetry.txt");
            if (file10.exists() && file10.lastModified() >= j - 2000) {
                jSONObject.put("telemetry", CrashReporter.readHeadTail(file10, 1024, 32768));
            }
            File file11 = new File(new File(GameFiles.ownDir(file), "appdata"), "user.ltx");
            String readLimited2 = file11.exists() ? CrashReporter.readLimited(file11, 65536) : null;
            if (readLimited2 != null) {
                StringBuilder sb = new StringBuilder();
                for (String str : readLimited2.split("\n")) {
                    String trim = str.trim();
                    if (trim.startsWith("r1_") || trim.startsWith("r2_") || trim.startsWith("r3_") || trim.startsWith("r4_") || trim.startsWith("r__") || trim.startsWith("rs_") || trim.startsWith("vid_") || trim.startsWith("snd_") || trim.startsWith("renderer") || trim.startsWith("texture_lod") || trim.startsWith("g_") || trim.startsWith("mouse_") || trim.startsWith("ai_") || trim.startsWith("hud_") || trim.startsWith("cl_") || trim.startsWith("fov") || trim.startsWith("_preset")) {
                        sb.append(trim);
                        sb.append('\n');
                    }
                }
                jSONObject.put("user_ltx", sb.toString());
            }
        } catch (Exception unused) {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void sendManual() {
        if (this.gameDir == null) {
            sendManual(null);
            return;
        }
        final EditText editText = new EditText(this);
        editText.setHint(Lang.t("Что случилось? Например: вылет при переходе на Янтарь"));
        editText.setMinLines(2);
        editText.setMaxLines(5);
        editText.setFilters(new InputFilter[]{new InputFilter.LengthFilter(500)});
        int round = Math.round(getResources().getDisplayMetrics().density * 16.0f);
        FrameLayout frameLayout = new FrameLayout(this);
        frameLayout.setPadding(round, round / 2, round, 0);
        frameLayout.addView(editText);
        new AlertDialog.Builder(this).setTitle(Lang.t("Отправить разработчику")).setView(frameLayout).setPositiveButton(Lang.t("Отправить"), new DialogInterface.OnClickListener() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda33
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                LauncherActivity.this.m434lambda$sendManual$29$rustalkeranomalyLauncherActivity(editText, dialogInterface, i);
            }
        }).setNeutralButton(Lang.t("Снимок в поддержку"), new DialogInterface.OnClickListener() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda34
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                LauncherActivity.this.m435lambda$sendManual$30$rustalkeranomalyLauncherActivity(dialogInterface, i);
            }
        }).setNegativeButton(Lang.t("Отмена"), (DialogInterface.OnClickListener) null).show();
    }

    /* renamed from: lambda$sendManual$29$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m434lambda$sendManual$29$rustalkeranomalyLauncherActivity(EditText editText, DialogInterface dialogInterface, int i) {
        sendManual(editText.getText().toString().trim());
    }

    /* renamed from: lambda$sendManual$30$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m435lambda$sendManual$30$rustalkeranomalyLauncherActivity(DialogInterface dialogInterface, int i) {
        openUrl("https://stalker-mobile.ru/?support=crash");
    }

    private void sendManual(final String str) {
        final File file = this.gameDir;
        if (file == null) {
            Lang.toast(this, "Папка игры не выбрана — отправлять нечего.", 1).show();
        } else {
            Lang.toast(this, "Отправляю журнал…", 0).show();
            new Thread(new Runnable() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda37
                @Override // java.lang.Runnable
                public final void run() {
                    LauncherActivity.this.m438lambda$sendManual$33$rustalkeranomalyLauncherActivity(file, str);
                }
            }, "manual-report").start();
        }
    }

    /* renamed from: lambda$sendManual$33$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m438lambda$sendManual$33$rustalkeranomalyLauncherActivity(File file, String str) {
        JSONObject base = CrashReporter.base(this, this.prefs, "manual", file);
        if (str != null) {
            try {
                if (!str.isEmpty()) {
                    base.put("user_text", str);
                }
            } catch (Exception unused) {
            }
        }
        File crashFile = GameFiles.crashFile(file);
        File lastLog = GameFiles.lastLog(file);
        if (crashFile.exists()) {
            base.put("crash_mtime", crashFile.lastModified());
            if (lastLog != null && crashFile.lastModified() < lastLog.lastModified() - 60000) {
                base.put("crash_stale", true);
            }
            String readLimited = CrashReporter.readLimited(crashFile, 32768);
            if (readLimited != null) {
                base.put("crash", readLimited);
            }
        }
        String readLimited2 = CrashReporter.readLimited(lastLog, 204800);
        if (readLimited2 != null) {
            base.put("log_tail", readLimited2);
        }
        attachSideLogs(base, file, 0L);
        CrashReporter.send(this, base, new CrashReporter.Result() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda40
            @Override // ru.stalker.anomaly.CrashReporter.Result
            public final void done(int i) {
                LauncherActivity.this.m437lambda$sendManual$32$rustalkeranomalyLauncherActivity(i);
            }
        });
    }

    /* renamed from: lambda$sendManual$32$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m437lambda$sendManual$32$rustalkeranomalyLauncherActivity(final int i) {
        runOnUiThread(new Runnable() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda97
            @Override // java.lang.Runnable
            public final void run() {
                LauncherActivity.this.m436lambda$sendManual$31$rustalkeranomalyLauncherActivity(i);
            }
        });
    }

    /* renamed from: lambda$sendManual$31$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m436lambda$sendManual$31$rustalkeranomalyLauncherActivity(int i) {
        String str;
        if (i > 0) {
            str = "Отчёт №" + i + " отправлен. Если пишете о проблеме на форуме, укажите этот номер.";
        } else {
            str = "Не удалось отправить — нет интернета? Отчёт уйдёт при следующем запуске лаунчера.";
        }
        Lang.toast(this, str, 1).show();
    }

    static boolean closedByUser(String str) {
        String lowerCase = str.toLowerCase(Locale.ROOT);
        if (lowerCase.contains("swipe") || lowerCase.contains("remove task") || lowerCase.contains("recentsclean") || lowerCase.contains("force stop")) {
            return true;
        }
        return SERVER;
    }

    static String failedScript(String str) {
        int indexOf = str.indexOf("Main menu was not created");
        Pattern compile = Pattern.compile("([A-Za-z0-9_.\\-]+\\.script):(\\d+):");
        if (indexOf >= 0) {
            str = str.substring(indexOf);
        }
        Matcher matcher = compile.matcher(str);
        if (!matcher.find()) {
            return null;
        }
        return matcher.group(1) + ", строка " + matcher.group(2);
    }

    private static boolean isGameDataError(String str) {
        if (str.contains("Can't open section") || str.contains("Can't find variable") || str.contains("Can't find model file") || str.contains("Error reading end tag") || str.contains("all.spawn") || str.contains("FS.exist(fn") || str.contains("XML node not found") || str.contains("Spawn doesn't correspond to the graph") || str.contains("Duplicate section") || str.contains("Cannot find THM chunk") || str.contains("LoadImmunities") || str.contains("Shader folder not found") || str.contains("failed to get start game callback")) {
            return true;
        }
        if (str.contains("Game material") && str.contains("not found")) {
            return true;
        }
        if ((str.contains("item not found, id") && str.contains("GetById")) || str.contains("Can't find specified xml file") || str.contains("Shader file doesnt exist") || str.contains("cross_table doesn't correspond")) {
            return true;
        }
        return SERVER;
    }

    private static boolean isAudioCrash(String str) {
        if (str.contains("libwilhelm") || str.contains("libaudioclient") || str.contains("libaaudio") || str.contains("alcCreateContext") || str.contains("alcOpenDevice") || str.contains("libopenal.so")) {
            return true;
        }
        return SERVER;
    }

    private int versionCode() {
        try {
            PackageInfo packageInfo = getPackageManager().getPackageInfo(getPackageName(), 0);
            return Build.VERSION.SDK_INT >= 28 ? (int) packageInfo.getLongVersionCode() : packageInfo.versionCode;
        } catch (Exception unused) {
            return 0;
        }
    }

    private int audioFallback() {
        if (this.prefs.getInt("audio_fallback_ver", 0) != versionCode()) {
            return 0;
        }
        return this.prefs.getInt("audio_fallback", 0);
    }

    private String audioDrivers() {
        int audioFallback = audioFallback();
        if (audioFallback == 1) {
            return this.prefs.getString("audio_fallback_drivers", "opensl,null");
        }
        if (audioFallback == 2) {
            return "null";
        }
        if (this.prefs.getBoolean("audio_safe", SERVER)) {
            return "opensl,oboe,null";
        }
        return null;
    }

    private void hideBars() {
        if (Build.VERSION.SDK_INT >= 30) {
            getWindow().setDecorFitsSystemWindows(SERVER);
            WindowInsetsController insetsController = getWindow().getInsetsController();
            if (insetsController != null) {
                insetsController.hide(WindowInsets.Type.systemBars());
                insetsController.setSystemBarsBehavior(2);
            }
        }
    }

    private boolean hasStorage() {
        if (Build.VERSION.SDK_INT >= 30) {
            return Environment.isExternalStorageManager();
        }
        if (checkSelfPermission("android.permission.WRITE_EXTERNAL_STORAGE") == 0) {
            return true;
        }
        return SERVER;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void askStorage() {
        if (Build.VERSION.SDK_INT >= 30) {
            try {
                try {
                    startActivity(new Intent("android.settings.MANAGE_APP_ALL_FILES_ACCESS_PERMISSION", Uri.parse("package:" + getPackageName())));
                    return;
                } catch (Exception unused) {
                    startActivity(new Intent("android.settings.MANAGE_ALL_FILES_ACCESS_PERMISSION"));
                    return;
                }
            } catch (Exception unused2) {
                startActivity(new Intent("android.settings.APPLICATION_DETAILS_SETTINGS", Uri.parse("package:" + getPackageName())));
                return;
            }
        }
        if (App.common().getBoolean("storage_asked", SERVER) && !shouldShowRequestPermissionRationale("android.permission.WRITE_EXTERNAL_STORAGE")) {
            try {
                startActivity(new Intent("android.settings.APPLICATION_DETAILS_SETTINGS", Uri.parse("package:" + getPackageName())));
                return;
            } catch (Exception unused3) {
                return;
            }
        }
        App.common().edit().putBoolean("storage_asked", true).apply();
        requestPermissions(new String[]{"android.permission.WRITE_EXTERNAL_STORAGE", "android.permission.READ_EXTERNAL_STORAGE"}, 1);
    }

    @Override // android.app.Activity
    public void onRequestPermissionsResult(int i, String[] strArr, int[] iArr) {
        refresh();
    }

    private void refresh() {
        String str;
        String str2;
        boolean hasStorage = hasStorage();
        TextView textView = this.permText;
        boolean z = SERVER;
        textView.setVisibility(hasStorage ? 8 : 0);
        this.permButton.setVisibility(hasStorage ? 8 : 0);
        this.playButton.setVisibility(hasStorage ? 0 : 8);
        this.gameDir = null;
        if (hasStorage) {
            String string = this.prefs.getString("game_dir", null);
            File normalizeDir = string != null ? GameFiles.normalizeDir(string) : null;
            if (normalizeDir != null && !normalizeDir.getAbsolutePath().equals(string) && GameFiles.archiveCount(normalizeDir) > 0) {
                string = normalizeDir.getAbsolutePath();
                this.prefs.edit().putString("game_dir", string).apply();
            }
            if (normalizeDir != null) {
                GameFiles.fixArchivePlacement(normalizeDir);
            }
            if (normalizeDir != null && GameFiles.archiveCount(normalizeDir) > 0) {
                this.gameDir = normalizeDir;
            }
            File file = this.gameDir;
            int archiveCount = file != null ? GameFiles.archiveCount(file) : 0;
            File file2 = this.foundDir;
            if (file2 != null && GameFiles.archiveCount(file2) > archiveCount) {
                this.gameDir = this.foundDir;
            }
            File file3 = this.gameDir;
            if (file3 != null && !file3.getAbsolutePath().equals(string) && GameFiles.archiveCount(this.gameDir) >= GameFiles.FULL_ARCHIVES) {
                this.prefs.edit().putString("game_dir", this.gameDir.getAbsolutePath()).apply();
                if (string != null && archiveCount > 0) {
                    Lang.toast(this, "Нашли полную копию игры: " + this.gameDir.getAbsolutePath(), 1).show();
                }
            }
            File file4 = this.gameDir;
            if (file4 == null) {
                startDirSearch();
            } else if (!this.fullerSearched && GameFiles.archiveCount(file4) < GameFiles.FULL_ARCHIVES) {
                this.fullerSearched = true;
                startDirSearch();
            }
        }
        File file5 = this.gameDir;
        if (file5 != null) {
            GameSettings.undoForcedFx(this, file5);
        }
        File file6 = this.gameDir;
        if (file6 != null && GameSettings.migrateStaticLight(this, file6, this.prefs.getString("gpu_renderer", ""))) {
            showStaticLightNotice();
        }
        File file7 = this.gameDir;
        int archiveCount2 = file7 != null ? GameFiles.archiveCount(file7) : 0;
        File file8 = this.gameDir;
        if (file8 == null && this.dirSearching) {
            this.dirText.setText("ищу…");
            this.infoText.setText("Ищу папку с игрой…");
        } else if (file8 != null) {
            TextView textView2 = this.dirText;
            if (archiveCount2 < GameFiles.FULL_ARCHIVES) {
                str = " из " + GameFiles.FULL_ARCHIVES;
            } else {
                str = "";
            }
            textView2.setText("найдена  ·  архивов: " + archiveCount2 + str + "\n" + this.gameDir.getAbsolutePath());
            TextView textView3 = this.infoText;
            if (archiveCount2 < GameFiles.FULL_ARCHIVES) {
                str2 = "Архивов игры " + archiveCount2 + " из " + GameFiles.FULL_ARCHIVES + " (" + GameFiles.lackSummary(this.gameDir) + ") — докачайте игру кнопкой «Скачать игру» или скопируйте папку db целиком";
            } else {
                str2 = "";
            }
            textView3.setText(str2);
        } else {
            this.dirText.setText(hasStorage ? "не найдена — нужна папка db из «Аномалии» 1.5.3" : "нет доступа к памяти телефона");
            this.infoText.setText(hasStorage ? "Игры ещё нет — нажмите «Скачать игру» или скопируйте папку db с компьютера" : "");
        }
        if (DownloadService.state.running) {
            this.infoText.setText("");
        }
        TextView textView4 = this.infoText;
        textView4.setVisibility(textView4.length() != 0 ? 0 : 8);
        boolean z2 = archiveCount2 >= GameFiles.FULL_ARCHIVES && !DownloadService.state.running;
        this.playMode = z2;
        if (this.autoplay && !this.autoplayPosted && z2 && this.gameDir != null && !this.starting && (!this.shopResume || !gameProcessAlive())) {
            this.autoplayPosted = true;
            this.ticker.post(new Runnable() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda106
                @Override // java.lang.Runnable
                public final void run() {
                    LauncherActivity.this.m427lambda$refresh$34$rustalkeranomalyLauncherActivity();
                }
            });
        }
        if (this.hubStatus != null && this.autoplay && !this.autoplayPosted && !this.starting) {
            if (!hasStorage) {
                hubWait("Без доступа к файлам игру не найти — разрешите доступ и нажмите «ИГРАТЬ» ещё раз");
                if (!this.hubAskedStorage) {
                    this.hubAskedStorage = true;
                    askStorage();
                }
            } else if (this.dirSearching) {
                hubWait("Ищем папку игры…");
            } else if (!this.playMode && !DownloadService.state.running) {
                this.autoplay = SERVER;
                if (!showFirstLaunchGuide()) {
                    m411lambda$onResume$14$rustalkeranomalyLauncherActivity("download");
                }
            }
        }
        updateMainButton();
        fillPda(archiveCount2);
        if (hasStorage && ((!this.playMode || this.gameDir != null) && !this.starting)) {
            z = true;
        }
        this.playButton.setEnabled(z);
        this.playButton.setAlpha(z ? 1.0f : 0.45f);
        if (this.settingsUi == null || this.settingsPage.getVisibility() != 0) {
            return;
        }
        this.settingsUi.reload();
    }

    /* renamed from: lambda$refresh$34$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m427lambda$refresh$34$rustalkeranomalyLauncherActivity() {
        this.autoplayPosted = SERVER;
        if (!this.autoplay || isFinishing() || isDestroyed()) {
            return;
        }
        this.autoplay = SERVER;
        play();
    }

    /* renamed from: ru.stalker.anomaly.LauncherActivity$4, reason: invalid class name */
    class AnonymousClass4 implements Runnable {
        AnonymousClass4() {
        }

        @Override // java.lang.Runnable
        public void run() {
            Presence.fetch(new Presence.Result() { // from class: ru.stalker.anomaly.LauncherActivity$4$$ExternalSyntheticLambda0
                @Override // ru.stalker.anomaly.Presence.Result
                public final void done(int i, int i2) {
                    LauncherActivity.AnonymousClass4.this.m465lambda$run$0$rustalkeranomalyLauncherActivity$4(i, i2);
                }
            });
            LauncherActivity.this.ticker.postDelayed(this, 30000L);
        }

        /* renamed from: lambda$run$0$ru-stalker-anomaly-LauncherActivity$4, reason: not valid java name */
        /* synthetic */ void m465lambda$run$0$rustalkeranomalyLauncherActivity$4(int i, int i2) {
            if (LauncherActivity.this.onlineBadge == null || LauncherActivity.this.isFinishing() || LauncherActivity.this.isDestroyed()) {
                return;
            }
            LauncherActivity.this.onlineBadge.set(i, i2);
            if (LauncherActivity.this.mainPage.getVisibility() != 0) {
                LauncherActivity.this.onlineBadge.setAlpha(0.0f);
            }
        }
    }

    private void startDirSearch() {
        if (this.dirSearching) {
            return;
        }
        long elapsedRealtime = SystemClock.elapsedRealtime();
        long j = this.dirSearchedAt;
        if (elapsedRealtime - j >= 15000 || j == 0) {
            final boolean z = (!this.hubMode || System.currentTimeMillis() - this.prefs.getLong(PREF_DIR_NONE, 0L) >= 21600000) ? SERVER : true;
            this.dirSearching = true;
            new Thread(new Runnable() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda36
                @Override // java.lang.Runnable
                public final void run() {
                    LauncherActivity.this.m459lambda$startDirSearch$36$rustalkeranomalyLauncherActivity(z);
                }
            }, "find-game-dir").start();
        }
    }

    /* renamed from: lambda$startDirSearch$36$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m459lambda$startDirSearch$36$rustalkeranomalyLauncherActivity(final boolean z) {
        final File file;
        try {
            file = GameFiles.findGameDir(this, z);
        } catch (Throwable unused) {
            file = null;
        }
        runOnUiThread(new Runnable() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda29
            @Override // java.lang.Runnable
            public final void run() {
                LauncherActivity.this.m458lambda$startDirSearch$35$rustalkeranomalyLauncherActivity(z, file);
            }
        });
    }

    /* renamed from: lambda$startDirSearch$35$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m458lambda$startDirSearch$35$rustalkeranomalyLauncherActivity(boolean z, File file) {
        this.dirSearching = SERVER;
        this.dirSearchedAt = SystemClock.elapsedRealtime();
        if (this.hubMode && (!z || file != null)) {
            this.prefs.edit().putLong(PREF_DIR_NONE, file == null ? System.currentTimeMillis() : 0L).apply();
        }
        this.foundDir = file;
        if (file != null && GameFiles.archiveCount(file) >= GameFiles.FULL_ARCHIVES) {
            this.prefs.edit().putString("game_dir", file.getAbsolutePath()).apply();
        }
        if (!isFinishing() && !isDestroyed()) {
            refresh();
        }
        if (file != null && this.shopUi != null && this.shopPage.getVisibility() == 0 && !isFinishing() && !isDestroyed()) {
            this.shopUi.onShow();
        }
        if (this.hubPendingPage == null || isFinishing() || isDestroyed()) {
            return;
        }
        String str = this.hubPendingPage;
        this.hubPendingPage = null;
        m411lambda$onResume$14$rustalkeranomalyLauncherActivity(str);
    }

    private int dp(float f) {
        return Math.round(TypedValue.applyDimension(1, f, getResources().getDisplayMetrics()));
    }

    private TextView text(String str, float f, int i) {
        TextView textView = new TextView(this);
        textView.setText(str);
        textView.setTextSize(f);
        textView.setTextColor(i);
        textView.setTypeface(COND_REG);
        return textView;
    }

    private Bitmap res(int i) {
        BitmapFactory.Options options = new BitmapFactory.Options();
        options.inScaled = SERVER;
        return BitmapFactory.decodeResource(getResources(), i, options);
    }

    private PlateDrawable plate(boolean z) {
        if (this.plateBmp == null) {
            this.plateBmp = res(ru.stalker.soc.R.drawable.anomaly__plate);
            this.amberBmp = res(ru.stalker.soc.R.drawable.anomaly__plate_amber);
        }
        return z ? new PlateDrawable(this.amberBmp, 0.135f) : new PlateDrawable(this.plateBmp, 0.085f);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public TextView slat(String str, boolean z, float f) {
        TextView textView = new TextView(this);
        textView.setText(str);
        textView.setAllCaps(true);
        textView.setGravity(17);
        textView.setTypeface(COND);
        textView.setTextSize(z ? 22.0f : 16.0f);
        textView.setLetterSpacing(z ? 0.16f : 0.12f);
        Skin.styleButton(textView, z, "anomaly");
        textView.setClickable(true);
        textView.setFocusable(true);
        textView.setMinHeight(dp(f));
        textView.setPadding(dp(28.0f), dp(4.0f), dp(28.0f), dp(6.0f));
        return textView;
    }

    static TextView makeSlat(Context context, String str, boolean z, float f) {
        float f2 = context.getResources().getDisplayMetrics().density;
        new BitmapFactory.Options().inScaled = SERVER;
        TextView textView = new TextView(context);
        textView.setText(str);
        textView.setAllCaps(true);
        textView.setGravity(17);
        textView.setTypeface(COND);
        textView.setTextSize(z ? 22.0f : 16.0f);
        textView.setLetterSpacing(z ? 0.16f : 0.12f);
        Skin.styleButton(textView, z, "anomaly");
        textView.setClickable(true);
        textView.setFocusable(true);
        textView.setMinHeight(Math.round(f * f2));
        float f3 = 28.0f * f2;
        textView.setPadding(Math.round(f3), Math.round(4.0f * f2), Math.round(f3), Math.round(f2 * 6.0f));
        return textView;
    }

    private LinearLayout.LayoutParams lp(int i) {
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.topMargin = dp(i);
        return layoutParams;
    }

    private LinearLayout section(LinearLayout linearLayout, String str) {
        LinearLayout linearLayout2 = new LinearLayout(this);
        linearLayout2.setOrientation(1);
        if (this.metalBmp == null) {
            this.metalBmp = res(ru.stalker.soc.R.drawable.anomaly__metal);
        }
        linearLayout2.setBackground(new MetalPanel(this.metalBmp, dp(4.0f), dp(1.0f)));
        linearLayout2.setPadding(dp(14.0f), dp(9.0f), dp(14.0f), dp(10.0f));
        TextView text = text(str, 12.0f, ACCENT);
        text.setTypeface(COND);
        text.setAllCaps(true);
        text.setLetterSpacing(0.22f);
        linearLayout2.addView(text);
        linearLayout.addView(linearLayout2, lp(linearLayout.getChildCount() == 0 ? 0 : 8));
        return linearLayout2;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setLanguage(String str) {
        this.prefs.edit().putString("game_lang", str).commit();
        Lang.init(this);
        Toast.makeText(this, "eng".equals(str) ? "Language: English (launcher and game)" : "Язык: русский (лаунчер и игра)", 0).show();
        if (this.hubMode) {
            getIntent().putExtra("page", "settings");
        }
        recreate();
    }

    private SettingsPage.Host settingsHost() {
        return new SettingsPage.Host() { // from class: ru.stalker.anomaly.LauncherActivity.5
            @Override // ru.stalker.anomaly.SettingsPage.Host
            public SharedPreferences prefs() {
                return LauncherActivity.this.prefs;
            }

            @Override // ru.stalker.anomaly.SettingsPage.Host
            public File gameDir() {
                return LauncherActivity.this.gameDir;
            }

            @Override // ru.stalker.anomaly.SettingsPage.Host
            public int[] screenSize() {
                return LauncherActivity.this.screenSize();
            }

            @Override // ru.stalker.anomaly.SettingsPage.Host
            public int renderHeight() {
                return LauncherActivity.this.renderHeight();
            }

            @Override // ru.stalker.anomaly.SettingsPage.Host
            public int[] renderSize(int i) {
                return LauncherActivity.this.renderSize(i);
            }

            @Override // ru.stalker.anomaly.SettingsPage.Host
            public int[] resSteps() {
                return LauncherActivity.RES_STEPS;
            }

            @Override // ru.stalker.anomaly.SettingsPage.Host
            public boolean busy() {
                return LauncherActivity.this.starting;
            }

            @Override // ru.stalker.anomaly.SettingsPage.Host
            public boolean gameRunning() {
                return LauncherActivity.this.gameProcessAlive();
            }

            @Override // ru.stalker.anomaly.SettingsPage.Host
            public void back() {
                LauncherActivity.this.backToMain();
            }

            @Override // ru.stalker.anomaly.SettingsPage.Host
            public void askDir() {
                LauncherActivity.this.askDir();
            }

            @Override // ru.stalker.anomaly.SettingsPage.Host
            public void openDownload() {
                LauncherActivity launcherActivity = LauncherActivity.this;
                launcherActivity.showPage(launcherActivity.downloadPage);
            }

            @Override // ru.stalker.anomaly.SettingsPage.Host
            public void verifyArchives() {
                LauncherActivity.this.verifyArchives();
            }

            @Override // ru.stalker.anomaly.SettingsPage.Host
            public void importMusic() {
                LauncherActivity.this.pickMusic();
            }

            @Override // ru.stalker.anomaly.SettingsPage.Host
            public void openControls() {
                LauncherActivity.this.startActivity(new Intent(LauncherActivity.this, (Class<?>) ControlsActivity.class));
            }

            @Override // ru.stalker.anomaly.SettingsPage.Host
            public void openButtons() {
                LauncherActivity.this.startActivity(new Intent(LauncherActivity.this, (Class<?>) ControlsActivity.class).putExtra("sheet", true));
            }

            @Override // ru.stalker.anomaly.SettingsPage.Host
            public void openAim() {
                LauncherActivity.this.startActivity(new Intent(LauncherActivity.this, (Class<?>) ControlsActivity.class).putExtra("tab", 1));
            }

            @Override // ru.stalker.anomaly.SettingsPage.Host
            public void openGamepad() {
                LauncherActivity.this.startActivity(new Intent(LauncherActivity.this, (Class<?>) GamepadActivity.class));
            }

            @Override // ru.stalker.anomaly.SettingsPage.Host
            public void showLog() {
                LauncherActivity.this.showLog();
            }

            @Override // ru.stalker.anomaly.SettingsPage.Host
            public void setLanguage(String str) {
                LauncherActivity.this.setLanguage(str);
            }

            @Override // ru.stalker.anomaly.SettingsPage.Host
            public String version() {
                try {
                    return LauncherActivity.this.getPackageManager().getPackageInfo(LauncherActivity.this.getPackageName(), 0).versionName;
                } catch (Exception unused) {
                    return "";
                }
            }

            @Override // ru.stalker.anomaly.SettingsPage.Host
            public TextView slat(String str, boolean z, float f) {
                return LauncherActivity.this.slat(str, z, f);
            }
        };
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void verifyArchives() {
        final File file = this.gameDir;
        if (file == null) {
            Lang.toast(this, "Сначала укажите папку игры.", 0).show();
            return;
        }
        if (DownloadService.state.running) {
            Lang.toast(this, "Дождитесь окончания скачивания и запустите проверку.", 0).show();
            return;
        }
        final AtomicBoolean atomicBoolean = new AtomicBoolean();
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(dp(20.0f), dp(8.0f), dp(20.0f), dp(4.0f));
        final TextView text = text("Читаю список файлов «Аномалии» 1.5.3…", 13.0f, TEXT);
        linearLayout.addView(text);
        final ProgressBar progressBar = new ProgressBar(this, null, android.R.attr.progressBarStyleHorizontal);
        progressBar.setIndeterminate(true);
        linearLayout.addView(progressBar, lp(12));
        final AlertDialog create = dialog().setTitle("Проверка файлов игры").setView(linearLayout).setNegativeButton("Отменить", (DialogInterface.OnClickListener) null).create();
        create.setOnDismissListener(new DialogInterface.OnDismissListener() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda25
            @Override // android.content.DialogInterface.OnDismissListener
            public final void onDismiss(DialogInterface dialogInterface) {
                atomicBoolean.set(true);
            }
        });
        create.show();
        new Thread(new Runnable() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda26
            @Override // java.lang.Runnable
            public final void run() {
                LauncherActivity.this.m463lambda$verifyArchives$43$rustalkeranomalyLauncherActivity(file, atomicBoolean, create, progressBar, text);
            }
        }, "verify-anomaly-archives").start();
    }

    /* renamed from: lambda$verifyArchives$43$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m463lambda$verifyArchives$43$rustalkeranomalyLauncherActivity(final File file, final AtomicBoolean atomicBoolean, AlertDialog alertDialog, final ProgressBar progressBar, final TextView textView) {
        final AtomicBoolean atomicBoolean2;
        final AlertDialog alertDialog2;
        InputStream open;
        Function function;
        try {
            open = getAssets().open("anomaly/anomaly-1.5.3.toc.tsv");
            function = new Function() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda10
                @Override // java.util.function.Function
                public final Object apply(Object obj) {
                    File findBaseArchive;
                    findBaseArchive = GameFiles.findBaseArchive(file, (String) obj);
                    return findBaseArchive;
                }
            };
            Objects.requireNonNull(atomicBoolean);
            atomicBoolean2 = atomicBoolean;
            alertDialog2 = alertDialog;
        } catch (IOException | SecurityException e) {
            e = e;
            atomicBoolean2 = atomicBoolean;
            alertDialog2 = alertDialog;
        }
        try {
            final ArchiveCheck.Result verify = ArchiveCheck.verify(open, function, new BooleanSupplier() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda11
                @Override // java.util.function.BooleanSupplier
                public final boolean getAsBoolean() {
                    return atomicBoolean.get();
                }
            }, new ArchiveCheck.Progress() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda12
                @Override // ru.stalker.anomaly.ArchiveCheck.Progress
                public final void checking(String str, int i, int i2) {
                    LauncherActivity.this.m460lambda$verifyArchives$40$rustalkeranomalyLauncherActivity(atomicBoolean2, alertDialog2, progressBar, textView, str, i, i2);
                }
            });
            runOnUiThread(new Runnable() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda13
                @Override // java.lang.Runnable
                public final void run() {
                    LauncherActivity.this.m461lambda$verifyArchives$41$rustalkeranomalyLauncherActivity(atomicBoolean2, verify, alertDialog2);
                }
            });
        } catch (IOException e2) {
            e = e2;
            final Exception exc = e;
            runOnUiThread(new Runnable() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda14
                @Override // java.lang.Runnable
                public final void run() {
                    LauncherActivity.this.m462lambda$verifyArchives$42$rustalkeranomalyLauncherActivity(atomicBoolean2, alertDialog2, exc);
                }
            });
        } catch (SecurityException e3) {
            e = e3;
            final Exception exc2 = e;
            runOnUiThread(new Runnable() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda14
                @Override // java.lang.Runnable
                public final void run() {
                    LauncherActivity.this.m462lambda$verifyArchives$42$rustalkeranomalyLauncherActivity(atomicBoolean2, alertDialog2, exc2);
                }
            });
        }
    }

    /* renamed from: lambda$verifyArchives$40$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m460lambda$verifyArchives$40$rustalkeranomalyLauncherActivity(final AtomicBoolean atomicBoolean, final AlertDialog alertDialog, final ProgressBar progressBar, final TextView textView, final String str, final int i, final int i2) {
        runOnUiThread(new Runnable() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda90
            @Override // java.lang.Runnable
            public final void run() {
                LauncherActivity.lambda$verifyArchives$39(atomicBoolean, alertDialog, progressBar, i2, i, textView, str);
            }
        });
    }

    static /* synthetic */ void lambda$verifyArchives$39(AtomicBoolean atomicBoolean, AlertDialog alertDialog, ProgressBar progressBar, int i, int i2, TextView textView, String str) {
        if (atomicBoolean.get() || !alertDialog.isShowing()) {
            return;
        }
        progressBar.setIndeterminate(SERVER);
        progressBar.setMax(i);
        progressBar.setProgress(i2);
        textView.setText("Проверено " + i2 + " из " + i + "\n" + str);
    }

    /* renamed from: lambda$verifyArchives$41$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m461lambda$verifyArchives$41$rustalkeranomalyLauncherActivity(AtomicBoolean atomicBoolean, ArchiveCheck.Result result, AlertDialog alertDialog) {
        if (atomicBoolean.get() || isFinishing() || isDestroyed() || result == null) {
            return;
        }
        alertDialog.dismiss();
        if (result.problems.isEmpty()) {
            showText("Файлы игры в порядке", "Все " + result.total + " архивов совпадают с «Аномалией» 1.5.3.");
            return;
        }
        showText("Проверьте эти архивы", "Список сравнивается с оригинальной «Аномалией» 1.5.3. Отличающиеся файлы можно восстановить из оригинальной копии игры.\n\n" + String.join("\n", result.problems));
    }

    /* renamed from: lambda$verifyArchives$42$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m462lambda$verifyArchives$42$rustalkeranomalyLauncherActivity(AtomicBoolean atomicBoolean, AlertDialog alertDialog, Exception exc) {
        if (atomicBoolean.get() || isFinishing() || isDestroyed()) {
            return;
        }
        alertDialog.dismiss();
        showText("Проверка файлов прервалась", exc.getMessage());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void pickMusic() {
        if (this.importingMusic || this.musicTarget != null) {
            return;
        }
        if (this.gameDir == null || gameProcessAlive()) {
            Lang.toast(this, this.gameDir == null ? "Сначала укажите папку игры." : "Закройте игру перед добавлением записи.", 0).show();
            return;
        }
        this.musicTarget = this.gameDir;
        try {
            startActivityForResult(new Intent("android.intent.action.OPEN_DOCUMENT").addCategory("android.intent.category.OPENABLE").setType("*/*"), REQ_PICK_MUSIC);
        } catch (ActivityNotFoundException unused) {
            this.musicTarget = null;
            Lang.toast(this, "Выбор файлов недоступен.", 0).show();
        }
    }

    private void copyMusic(final File file, final Uri uri) {
        if (this.starting || gameProcessAlive() || !file.equals(this.gameDir)) {
            Lang.toast(this, "Закройте игру и снова выберите запись из её настроек.", 1).show();
        } else {
            this.importingMusic = true;
            new Thread(new Runnable() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda43
                @Override // java.lang.Runnable
                public final void run() {
                    LauncherActivity.this.m388lambda$copyMusic$45$rustalkeranomalyLauncherActivity(file, uri);
                }
            }, "import-anomaly-music").start();
        }
    }

    /* renamed from: lambda$copyMusic$45$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m388lambda$copyMusic$45$rustalkeranomalyLauncherActivity(File file, Uri uri) {
        final String str;
        try {
            str = "Добавлено в первый плейлист КПК: " + RadioMusic.importTrack(getApplicationContext(), file, uri);
        } catch (IOException | SecurityException e) {
            str = "Не удалось добавить запись: " + e.getMessage();
        }
        runOnUiThread(new Runnable() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda38
            @Override // java.lang.Runnable
            public final void run() {
                LauncherActivity.this.m387lambda$copyMusic$44$rustalkeranomalyLauncherActivity(str);
            }
        });
    }

    /* renamed from: lambda$copyMusic$44$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m387lambda$copyMusic$44$rustalkeranomalyLauncherActivity(String str) {
        this.importingMusic = SERVER;
        if (isFinishing() || isDestroyed()) {
            return;
        }
        Lang.toast(this, str, 1).show();
    }

    private View buildUi() {
        String str;
        FrameLayout frameLayout = new FrameLayout(this);
        frameLayout.setBackgroundColor(-16316406);
        this.backdrop = new ZoneBackdrop(this);
        frameLayout.addView(Skin.backdrop(this, "anomaly"), new FrameLayout.LayoutParams(-1, -1));
        DisplayMetrics displayMetrics = getResources().getDisplayMetrics();
        float max = Math.max(displayMetrics.widthPixels, displayMetrics.heightPixels);
        Math.max(dp(330.0f), Math.min(dp(470.0f), Math.round(0.42f * max)));
        int max2 = Math.max(dp(460.0f), Math.min(dp(780.0f), Math.round(max * 0.72f)));
        View buildMainPage = buildMainPage();
        this.mainPage = buildMainPage;
        frameLayout.addView(buildMainPage, new FrameLayout.LayoutParams(-1, -1));
        this.backdrop.setListener(new ZoneBackdrop.Listener() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda67
            @Override // ru.stalker.anomaly.ZoneBackdrop.Listener
            public final void onScene(int i) {
                LauncherActivity.this.showPlace(i);
            }
        });
        SettingsPage settingsPage = new SettingsPage(this, settingsHost());
        this.settingsUi = settingsPage;
        this.dirText = settingsPage.dirText;
        View view = this.settingsUi.view();
        this.settingsPage = view;
        view.setVisibility(8);
        frameLayout.addView(this.settingsPage, new FrameLayout.LayoutParams(-1, -1));
        ModsPage modsPage = new ModsPage(this, new ModsPage.Host() { // from class: ru.stalker.anomaly.LauncherActivity.6
            @Override // ru.stalker.anomaly.ModsPage.Host
            public SharedPreferences prefs() {
                return LauncherActivity.this.prefs;
            }

            @Override // ru.stalker.anomaly.ModsPage.Host
            public File gameDir() {
                return LauncherActivity.this.gameDir;
            }

            @Override // ru.stalker.anomaly.ModsPage.Host
            public File downloadDir() {
                return LauncherActivity.this.downloadDir();
            }

            @Override // ru.stalker.anomaly.ModsPage.Host
            public File shopDir() {
                if (LauncherActivity.this.gameDir == null) {
                    return null;
                }
                return new File(new File(GameFiles.ownDir(LauncherActivity.this.gameDir), "appdata"), "shop");
            }

            @Override // ru.stalker.anomaly.ModsPage.Host
            public void back() {
                LauncherActivity.this.backToMain();
            }

            @Override // ru.stalker.anomaly.ModsPage.Host
            public TextView slat(String str2, boolean z, float f) {
                return LauncherActivity.this.slat(str2, z, f);
            }

            @Override // ru.stalker.anomaly.ModsPage.Host
            public void startModDownload(String str2, String str3) {
                LauncherActivity.this.startModDownload(str2, str3);
            }

            @Override // ru.stalker.anomaly.ModsPage.Host
            public void stopDownload() {
                LauncherActivity.this.stopDownload();
            }

            @Override // ru.stalker.anomaly.ModsPage.Host
            public void toast(String str2) {
                Lang.toast(LauncherActivity.this, str2, 1).show();
            }

            @Override // ru.stalker.anomaly.ModsPage.Host
            public void openUrl(String str2) {
                LauncherActivity.this.openUrl(str2);
            }

            @Override // ru.stalker.anomaly.ModsPage.Host
            public void pickArchive(Consumer<Uri> consumer) {
                LauncherActivity.this.archiveCb = consumer;
                try {
                    LauncherActivity.this.startActivityForResult(new Intent("android.intent.action.OPEN_DOCUMENT").addCategory("android.intent.category.OPENABLE").setType("*/*"), LauncherActivity.REQ_PICK_ARCHIVE);
                } catch (Exception e) {
                    LauncherActivity.this.archiveCb = null;
                    Lang.toast(LauncherActivity.this, "Не открылся выбор файлов: " + e.getMessage(), 1).show();
                }
            }
        });
        this.modsUi = modsPage;
        View view2 = modsPage.view();
        this.modsPage = view2;
        view2.setVisibility(8);
        frameLayout.addView(this.modsPage, new FrameLayout.LayoutParams(-1, -1));
        ShopPage shopPage = new ShopPage(this, new ShopPage.Host() { // from class: ru.stalker.anomaly.LauncherActivity.7
            @Override // ru.stalker.anomaly.ShopPage.Host
            public void bought(String str2, String str3, int i) {
            }

            @Override // ru.stalker.anomaly.ShopPage.Host
            public boolean inGame() {
                return LauncherActivity.SERVER;
            }

            @Override // ru.stalker.anomaly.ShopPage.Host
            public File gameDir() {
                return LauncherActivity.this.gameDir;
            }

            @Override // ru.stalker.anomaly.ShopPage.Host
            public File shopDir() {
                if (LauncherActivity.this.gameDir == null) {
                    return null;
                }
                return new File(new File(GameFiles.ownDir(LauncherActivity.this.gameDir), "appdata"), "shop");
            }

            @Override // ru.stalker.anomaly.ShopPage.Host
            public void close() {
                LauncherActivity.this.closeShop();
            }

            @Override // ru.stalker.anomaly.ShopPage.Host
            public TextView slat(String str2, boolean z, float f) {
                return LauncherActivity.this.slat(str2, z, f);
            }

            @Override // ru.stalker.anomaly.ShopPage.Host
            public String wallet() {
                return ShopApi.wallet(LauncherActivity.this);
            }

            @Override // ru.stalker.anomaly.ShopPage.Host
            public void openPay(String str2, String str3) {
                LauncherActivity.this.startActivity(new Intent(LauncherActivity.this, (Class<?>) PayActivity.class).putExtra("url", str2).putExtra("title", str3));
            }
        });
        this.shopUi = shopPage;
        View view3 = shopPage.view();
        this.shopPage = view3;
        view3.setVisibility(8);
        frameLayout.addView(this.shopPage, new FrameLayout.LayoutParams(-1, -1));
        SocialPage socialPage = new SocialPage(this, new SocialPage.Host() { // from class: ru.stalker.anomaly.LauncherActivity.8
            @Override // ru.stalker.anomaly.SocialPage.Host
            public File shopDir() {
                if (LauncherActivity.this.gameDir == null) {
                    return null;
                }
                return new File(new File(GameFiles.ownDir(LauncherActivity.this.gameDir), "appdata"), "shop");
            }

            @Override // ru.stalker.anomaly.SocialPage.Host
            public void openBattles() {
                if (LauncherActivity.this.starting || LauncherActivity.this.mpUi == null) {
                    return;
                }
                LauncherActivity launcherActivity = LauncherActivity.this;
                launcherActivity.showPage(launcherActivity.mpPage);
            }

            @Override // ru.stalker.anomaly.SocialPage.Host
            public void close() {
                LauncherActivity.this.backToMain();
            }

            @Override // ru.stalker.anomaly.SocialPage.Host
            public void openGiftShop(String str2, String str3) {
                LauncherActivity.this.openGiftShop(str2, str3);
            }

            @Override // ru.stalker.anomaly.SocialPage.Host
            public void badge(int i) {
                if (LauncherActivity.this.home != null) {
                    LauncherActivity.this.home.community.setBadge(i);
                }
            }

            @Override // ru.stalker.anomaly.SocialPage.Host
            public void online(int i) {
                if (LauncherActivity.this.home == null || i < 0) {
                    return;
                }
                LauncherActivity.this.home.community.setOnline(i);
            }

            @Override // ru.stalker.anomaly.SocialPage.Host
            public String startCoop(JSONObject jSONObject, String str2) {
                return LauncherActivity.this.startCoop(jSONObject, str2);
            }

            @Override // ru.stalker.anomaly.SocialPage.Host
            public String coopMode() {
                return "";
            }

            @Override // ru.stalker.anomaly.SocialPage.Host
            public void pickImage(Consumer<Uri> consumer) {
                LauncherActivity.this.pickCb = consumer;
                try {
                    LauncherActivity.this.startActivityForResult(new Intent("android.intent.action.GET_CONTENT").setType("image/*").addCategory("android.intent.category.OPENABLE"), LauncherActivity.REQ_PICK_IMAGE);
                } catch (Exception unused) {
                    LauncherActivity.this.pickCb = null;
                    consumer.accept(null);
                }
            }
        });
        this.socialUi = socialPage;
        View view4 = socialPage.view();
        this.socialPage = view4;
        view4.setVisibility(8);
        frameLayout.addView(this.socialPage, new FrameLayout.LayoutParams(-1, -1));
        MpLobby mpLobby = new MpLobby(this, new MpLobby.Host() { // from class: ru.stalker.anomaly.LauncherActivity.9
            @Override // ru.stalker.anomaly.MpLobby.Host
            public void startMpDownload(List<String> list) {
            }

            @Override // ru.stalker.anomaly.MpLobby.Host
            public File shopDir() {
                if (LauncherActivity.this.gameDir == null) {
                    return null;
                }
                return new File(new File(GameFiles.ownDir(LauncherActivity.this.gameDir), "appdata"), "shop");
            }

            @Override // ru.stalker.anomaly.MpLobby.Host
            public File gameDir() {
                return LauncherActivity.this.gameDir;
            }

            @Override // ru.stalker.anomaly.MpLobby.Host
            public String startCoop(JSONObject jSONObject, String str2) {
                return LauncherActivity.this.startCoop(jSONObject, str2);
            }

            @Override // ru.stalker.anomaly.MpLobby.Host
            public void back() {
                LauncherActivity.this.backToMain();
            }

            @Override // ru.stalker.anomaly.MpLobby.Host
            public void openSettings() {
                LauncherActivity launcherActivity = LauncherActivity.this;
                launcherActivity.showPage(launcherActivity.settingsPage);
            }

            @Override // ru.stalker.anomaly.MpLobby.Host
            public void openSocial() {
                LauncherActivity launcherActivity = LauncherActivity.this;
                launcherActivity.showPage(launcherActivity.socialPage);
                LauncherActivity.this.socialUi.openCoop();
            }
        }, this.prefs);
        this.mpUi = mpLobby;
        View view5 = mpLobby.view();
        this.mpPage = view5;
        view5.setVisibility(8);
        frameLayout.addView(this.mpPage, new FrameLayout.LayoutParams(-1, -1));
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(0);
        View view6 = new View(this);
        view6.setBackground(new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT, new int[]{723720, -1727329528, -536147192}));
        linearLayout.addView(view6, new LinearLayout.LayoutParams(dp(56.0f), -1));
        linearLayout.addView(buildDownloadPage(), new LinearLayout.LayoutParams(0, -1, 1.0f));
        this.downloadPage = linearLayout;
        linearLayout.setVisibility(8);
        frameLayout.addView(this.downloadPage, new FrameLayout.LayoutParams(max2 + dp(56.0f), -1, 8388613));
        this.onlineBadge = new OnlineBadge(this);
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-2, -2, 8388659);
        layoutParams.leftMargin = dp(26.0f);
        layoutParams.topMargin = dp(18.0f);
        try {
            str = getPackageManager().getPackageInfo(getPackageName(), 0).versionName;
        } catch (Exception unused) {
            str = "";
        }
        this.betaLine.setText("Версия " + str + " · бета");
        return frameLayout;
    }

    private boolean isInstalled(String str) {
        if ("ru.stalker.soc".equals(str) || "ru.stalker.cop".equals(str) || "ru.stalker.cs".equals(str)) {
            return true;
        }
        try {
            getPackageManager().getPackageInfo(str, 0);
            return true;
        } catch (Exception unused) {
            return SERVER;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void openOtherGame(String str) {
        String str2;
        String str3 = "ru.stalker.soc".equals(str) ? "soc" : "ru.stalker.cop".equals(str) ? "cop" : "ru.stalker.cs".equals(str) ? "cs" : null;
        if (str3 != null) {
            App.common().edit().putString("hub_game", str3).apply();
            try {
                startActivity(new Intent().setClassName(this, "ru.stalker.hub.HubActivity").addFlags(603979776));
                return;
            } catch (Exception unused) {
            }
        }
        Intent launchIntentForPackage = getPackageManager().getLaunchIntentForPackage(str);
        if (launchIntentForPackage != null) {
            try {
                startActivity(launchIntentForPackage);
                return;
            } catch (Exception unused2) {
            }
        }
        if ("ru.stalker.soc".equals(str)) {
            str2 = "https://stalker-mobile.ru/skachat";
        } else {
            str2 = "ru.stalker.cs".equals(str) ? "https://stalker-mobile.ru/skachat/chistoe-nebo" : "https://stalker-mobile.ru/skachat/zov-pripyati";
        }
        openUrl(str2);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void openUrl(String str) {
        try {
            startActivity(new Intent("android.intent.action.VIEW", Uri.parse(str)));
        } catch (Exception unused) {
            Lang.toast(this, str, 1).show();
        }
    }

    private void refreshGoogle() {
        CsHome.Hud hud = this.home;
        if (hud == null || hud.google == null) {
            return;
        }
        new Thread(new Runnable() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda101
            @Override // java.lang.Runnable
            public final void run() {
                LauncherActivity.this.m429lambda$refreshGoogle$47$rustalkeranomalyLauncherActivity();
            }
        }, "google-state").start();
    }

    /* renamed from: lambda$refreshGoogle$47$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m429lambda$refreshGoogle$47$rustalkeranomalyLauncherActivity() {
        final ShopApi.Reply reply;
        try {
            reply = SocialApi.get("me?id=" + SocialApi.id(this));
        } catch (Exception unused) {
            reply = null;
        }
        runOnUiThread(new Runnable() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda66
            @Override // java.lang.Runnable
            public final void run() {
                LauncherActivity.this.m428lambda$refreshGoogle$46$rustalkeranomalyLauncherActivity(reply);
            }
        });
    }

    /* renamed from: lambda$refreshGoogle$46$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m428lambda$refreshGoogle$46$rustalkeranomalyLauncherActivity(ShopApi.Reply reply) {
        if (reply == null || this.home == null) {
            return;
        }
        this.me404At = reply.code == 404 ? SystemClock.uptimeMillis() : 0L;
        if (reply.code == 404) {
            String optString = reply.body.optString("moved", "");
            if (!optString.matches("[0-9a-f]{40}") || optString.equals(SocialApi.id(this))) {
                this.home.google.set(reply.body.optBoolean("gon") ? 2 : 0, null);
                return;
            } else {
                SocialApi.useProfile(this, optString);
                refreshGoogle();
                return;
            }
        }
        if (reply.ok()) {
            JSONObject optJSONObject = reply.body.optJSONObject("google");
            if (optJSONObject == null || !optJSONObject.optBoolean("on")) {
                this.home.google.set(0, null);
            } else {
                this.home.google.set(optJSONObject.optBoolean("linked") ? 3 : 1, optJSONObject.isNull("email") ? null : optJSONObject.optString("email"));
            }
        }
    }

    private void startFailToast() {
        TextView textView;
        if (!this.hubMode || (textView = this.statusText) == null) {
            return;
        }
        Toast.makeText(this, textView.getText(), 1).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void googleSignIn() {
        CsHome.Hud hud = this.home;
        if (hud == null || hud.google == null || this.starting) {
            return;
        }
        int state = this.home.google.state();
        if (state == 3 || state == 1 || state == 2) {
            googleMenu();
        }
    }

    private void googleMenu() {
        String str;
        final boolean z = this.home.google.state() == 3;
        boolean borrowed = SocialApi.borrowed(this);
        String email = this.home.google.email();
        ArrayList arrayList = new ArrayList();
        final ArrayList arrayList2 = new ArrayList();
        if (z) {
            arrayList.add("Сменить аккаунт");
            arrayList2.add(new Runnable() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda83
                @Override // java.lang.Runnable
                public final void run() {
                    LauncherActivity.this.m392lambda$googleMenu$48$rustalkeranomalyLauncherActivity();
                }
            });
            arrayList.add("Отвязать аккаунт");
            arrayList2.add(new Runnable() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda84
                @Override // java.lang.Runnable
                public final void run() {
                    LauncherActivity.this.googleUnlink();
                }
            });
        } else if (this.home.google.state() == 2) {
            arrayList.add("Вернуть профиль через Гугл");
            arrayList2.add(new Runnable() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda85
                @Override // java.lang.Runnable
                public final void run() {
                    LauncherActivity.this.m393lambda$googleMenu$49$rustalkeranomalyLauncherActivity();
                }
            });
        } else {
            arrayList.add("Привязать аккаунт");
            arrayList2.add(new Runnable() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda86
                @Override // java.lang.Runnable
                public final void run() {
                    LauncherActivity.this.m394lambda$googleMenu$50$rustalkeranomalyLauncherActivity();
                }
            });
        }
        if (borrowed) {
            arrayList.add("Профиль этого телефона");
            arrayList2.add(new Runnable() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda87
                @Override // java.lang.Runnable
                public final void run() {
                    LauncherActivity.this.googleOwnProfile();
                }
            });
        }
        arrayList.add("Начать с нуля");
        final boolean z2 = this.home.google.state() == 2;
        arrayList2.add(new Runnable() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda88
            @Override // java.lang.Runnable
            public final void run() {
                LauncherActivity.this.m395lambda$googleMenu$51$rustalkeranomalyLauncherActivity(z, z2);
            }
        });
        arrayList.add("Закрыть");
        if (z) {
            if (email.isEmpty()) {
                email = "Гугл";
            }
            str = "Профиль привязан к аккаунту " + email + ". «Сменить аккаунт» — выбрать другой аккаунт Гугл и перейти в его профиль.";
        } else {
            str = this.home.google.state() == 2 ? "Профиля на этом телефоне ещё нет: верните прежний через Гугл или начните с нуля." : "Аккаунт Гугл к этому профилю не привязан.";
        }
        CsHome.menu(this, "Аккаунт Гугл", str, (String[]) arrayList.toArray(new String[0]), new IntConsumer() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda89
            @Override // java.util.function.IntConsumer
            public final void accept(int i) {
                ((Runnable) arrayList2.get(i)).run();
            }
        });
    }

    /* renamed from: lambda$googleMenu$48$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m392lambda$googleMenu$48$rustalkeranomalyLauncherActivity() {
        googleRun("restore", true);
    }

    /* renamed from: lambda$googleMenu$49$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m393lambda$googleMenu$49$rustalkeranomalyLauncherActivity() {
        googleRun("restore", SERVER);
    }

    /* renamed from: lambda$googleMenu$50$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m394lambda$googleMenu$50$rustalkeranomalyLauncherActivity() {
        googleRun("link", SERVER);
    }

    private void googleRun(String str, final boolean z) {
        CsHome.Hud hud = this.home;
        if (hud == null || hud.google == null) {
            return;
        }
        final String id = SocialApi.id(this);
        final String email = this.home.google.email();
        final boolean z2 = this.home.google.state() == 1 && !SocialApi.borrowed(this);
        this.home.google.setBusy(true);
        GoogleAuth.start(this, str, new GoogleAuth.Done() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda24
            @Override // ru.stalker.anomaly.GoogleAuth.Done
            public final void done(String str2, String str3, String str4, String str5) {
                LauncherActivity.this.m398lambda$googleRun$55$rustalkeranomalyLauncherActivity(id, z2, z, email, str2, str3, str4, str5);
            }
        });
    }

    /* renamed from: lambda$googleRun$55$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m398lambda$googleRun$55$rustalkeranomalyLauncherActivity(String str, boolean z, boolean z2, String str2, String str3, String str4, String str5, String str6) {
        String str7;
        CsHome.Hud hud = this.home;
        if (hud != null) {
            hud.google.setBusy(SERVER);
        }
        String str8 = (str4 == null || str4.isEmpty()) ? "Гугл" : str4;
        if ("restored".equals(str3) && str5 != null) {
            if (str5.equals(str)) {
                Lang.toast(this, "Аккаунт " + str8 + " и так привязан к этому профилю", 1).show();
            } else {
                googleSwitch(str5);
                Lang.toast(this, "Открыт профиль аккаунта " + str8, 1).show();
            }
        } else {
            str7 = "";
            if ("taken".equals(str3)) {
                CsHome.dialog(this, "Аккаунт уже занят", "Аккаунт " + str8 + " привязан к другому профилю. Перейти в тот профиль?" + (z ? "\n\nНынешний профиль этого телефона не пропадёт: вернуться к нему — кнопка «Гугл» → «Профиль этого телефона»." : ""), "Перейти", new Runnable() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda81
                    @Override // java.lang.Runnable
                    public final void run() {
                        LauncherActivity.this.m396lambda$googleRun$53$rustalkeranomalyLauncherActivity();
                    }
                }, null, null, "Отмена");
            } else if ("none".equals(str3) && z2) {
                if (!str2.isEmpty()) {
                    str7 = " вместо " + str2;
                }
                CsHome.dialog(this, "Профиля нет", "К аккаунту " + str8 + " профиль не привязан. Привязать этот аккаунт к текущему профилю" + str7 + "? Гугл попросит выбрать аккаунт ещё раз.", "Привязать", new Runnable() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda82
                    @Override // java.lang.Runnable
                    public final void run() {
                        LauncherActivity.this.m397lambda$googleRun$54$rustalkeranomalyLauncherActivity();
                    }
                }, null, null, "Отмена");
            } else {
                String message = GoogleAuth.message(str3, str6);
                if (message != null) {
                    Lang.toast(this, message, 1).show();
                }
            }
        }
        refreshGoogle();
    }

    /* renamed from: lambda$googleRun$53$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m396lambda$googleRun$53$rustalkeranomalyLauncherActivity() {
        googleRun("restore", SERVER);
    }

    /* renamed from: lambda$googleRun$54$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m397lambda$googleRun$54$rustalkeranomalyLauncherActivity() {
        googleRun("link", SERVER);
    }

    private void googleSwitch(String str) {
        SocialApi.useProfile(this, str);
        SocialApi.pokePresence();
        SocialPage socialPage = this.socialUi;
        if (socialPage != null) {
            socialPage.profileChanged();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* renamed from: profileStartFresh, reason: merged with bridge method [inline-methods] */
    public void m395lambda$googleMenu$51$rustalkeranomalyLauncherActivity(boolean z, boolean z2) {
        String str;
        if (z2) {
            str = "Если раньше вы играли под другим профилем, его можно вернуть и потом — «Войти» → «Вернуть профиль через Гугл».";
        } else if (z) {
            str = "Нынешний профиль с его жетонами сохранится: вернуть его — «Гугл» → «Сменить аккаунт».";
        } else {
            str = "Нынешний профиль не привязан к Гугл — ни его, ни его жетоны потом не вернуть. Если он нужен, сначала привяжите аккаунт.";
        }
        CsHome.dialog(this, "Начать с нуля?", "На этом телефоне откроется новый пустой профиль: ник, уровень, друзья, клан и жетоны магазина — с нуля. Сохранения игр остаются на телефоне.\n\n".concat(str), "Начать с нуля", new Runnable() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda100
            @Override // java.lang.Runnable
            public final void run() {
                LauncherActivity.this.m426lambda$profileStartFresh$56$rustalkeranomalyLauncherActivity();
            }
        }, null, null, "Отмена");
    }

    /* renamed from: lambda$profileStartFresh$56$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m426lambda$profileStartFresh$56$rustalkeranomalyLauncherActivity() {
        SocialApi.startFresh(this);
        googleOwnProfile();
        Toast.makeText(this, "Новый профиль: задайте ник в «Сталкерах»", 1).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void googleOwnProfile() {
        SocialApi.useOwnProfile(this);
        SocialApi.pokePresence();
        SocialPage socialPage = this.socialUi;
        if (socialPage != null) {
            socialPage.profileChanged();
        }
        Lang.toast(this, "Открыт профиль этого телефона", 1).show();
        refreshGoogle();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void googleUnlink() {
        CsHome.dialog(this, "Отвязать аккаунт?", "Аккаунт " + (this.home.google.email().isEmpty() ? "Гугл" : this.home.google.email()) + " отвяжется от профиля. Вернуть профиль на новом телефоне будет нельзя, пока не привяжете аккаунт снова.", "Отвязать", new Runnable() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda98
            @Override // java.lang.Runnable
            public final void run() {
                LauncherActivity.this.m401lambda$googleUnlink$59$rustalkeranomalyLauncherActivity();
            }
        }, null, null, "Отмена");
    }

    /* renamed from: lambda$googleUnlink$59$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m401lambda$googleUnlink$59$rustalkeranomalyLauncherActivity() {
        new Thread(new Runnable() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda107
            @Override // java.lang.Runnable
            public final void run() {
                LauncherActivity.this.m400lambda$googleUnlink$58$rustalkeranomalyLauncherActivity();
            }
        }, "google-unlink").start();
    }

    /* renamed from: lambda$googleUnlink$58$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m400lambda$googleUnlink$58$rustalkeranomalyLauncherActivity() {
        final ShopApi.Reply reply;
        try {
            reply = SocialApi.post("google/unlink", SocialApi.body(new Object[0]));
        } catch (Exception unused) {
            reply = null;
        }
        runOnUiThread(new Runnable() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda35
            @Override // java.lang.Runnable
            public final void run() {
                LauncherActivity.this.m399lambda$googleUnlink$57$rustalkeranomalyLauncherActivity(reply);
            }
        });
    }

    /* renamed from: lambda$googleUnlink$57$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m399lambda$googleUnlink$57$rustalkeranomalyLauncherActivity(ShopApi.Reply reply) {
        if (reply == null) {
            Lang.toast(this, "Нет связи с сервером", 1).show();
        } else if (reply.ok()) {
            Lang.toast(this, "Аккаунт Гугл отвязан", 1).show();
        } else {
            Lang.toast(this, SocialApi.error(reply), 1).show();
        }
        refreshGoogle();
    }

    private View buildMainPage() {
        CsHome.Hud hud = new CsHome.Hud();
        FrameLayout build = CsHome.build(this, hud, new CsHome.Actions() { // from class: ru.stalker.anomaly.LauncherActivity.10
            @Override // ru.stalker.anomaly.CsHome.Actions
            public void play() {
                if (LauncherActivity.this.starting) {
                    return;
                }
                if (LauncherActivity.this.playMode && !DownloadService.state.running) {
                    LauncherActivity.this.play();
                    return;
                }
                if (DownloadService.state.running && DownloadService.state.mod != null) {
                    LauncherActivity launcherActivity = LauncherActivity.this;
                    launcherActivity.showPage(launcherActivity.modsPage);
                } else {
                    if (LauncherActivity.this.showFirstLaunchGuide()) {
                        return;
                    }
                    LauncherActivity launcherActivity2 = LauncherActivity.this;
                    launcherActivity2.showPage(launcherActivity2.downloadPage);
                }
            }

            @Override // ru.stalker.anomaly.CsHome.Actions
            public void perm() {
                LauncherActivity.this.askStorage();
            }

            @Override // ru.stalker.anomaly.CsHome.Actions
            public void menu(int i) {
                if (LauncherActivity.this.starting) {
                    return;
                }
                if (i == 0) {
                    LauncherActivity launcherActivity = LauncherActivity.this;
                    launcherActivity.showPage(launcherActivity.settingsPage);
                    return;
                }
                if (i == 1) {
                    LauncherActivity.this.startActivity(new Intent(LauncherActivity.this, (Class<?>) ControlsActivity.class));
                    return;
                }
                if (i == 2) {
                    LauncherActivity.this.startActivity(new Intent(LauncherActivity.this, (Class<?>) GamepadActivity.class));
                } else if (i == 4) {
                    LauncherActivity launcherActivity2 = LauncherActivity.this;
                    launcherActivity2.showPage(launcherActivity2.modsPage);
                } else {
                    LauncherActivity.this.showLog();
                }
            }

            @Override // ru.stalker.anomaly.CsHome.Actions
            public void mp() {
                if (LauncherActivity.this.starting || LauncherActivity.this.mpUi == null) {
                    return;
                }
                LauncherActivity launcherActivity = LauncherActivity.this;
                launcherActivity.showPage(launcherActivity.mpPage);
            }

            @Override // ru.stalker.anomaly.CsHome.Actions
            public void shop() {
                if (LauncherActivity.this.starting) {
                    return;
                }
                LauncherActivity launcherActivity = LauncherActivity.this;
                launcherActivity.showPage(launcherActivity.shopPage);
            }

            @Override // ru.stalker.anomaly.CsHome.Actions
            public void donate() {
                LauncherActivity launcherActivity = LauncherActivity.this;
                launcherActivity.openUrl(RemoteConfig.text(launcherActivity, "link.donate", LauncherActivity.DONATE_URL));
            }

            @Override // ru.stalker.anomaly.CsHome.Actions
            public void social() {
                if (LauncherActivity.this.starting) {
                    return;
                }
                LauncherActivity launcherActivity = LauncherActivity.this;
                launcherActivity.showPage(launcherActivity.socialPage);
            }

            @Override // ru.stalker.anomaly.CsHome.Actions
            public void game(String str) {
                LauncherActivity.this.openOtherGame(str);
            }

            @Override // ru.stalker.anomaly.CsHome.Actions
            public void news() {
                LauncherActivity launcherActivity = LauncherActivity.this;
                launcherActivity.openUrl(RemoteConfig.text(launcherActivity, "link.channel", LauncherActivity.TG_CHANNEL_URL));
            }

            @Override // ru.stalker.anomaly.CsHome.Actions
            public void vk() {
                LauncherActivity launcherActivity = LauncherActivity.this;
                launcherActivity.openUrl(RemoteConfig.text(launcherActivity, "link.vk", LauncherActivity.VK_URL));
            }

            @Override // ru.stalker.anomaly.CsHome.Actions
            public void google() {
                LauncherActivity.this.googleSignIn();
            }

            @Override // ru.stalker.anomaly.CsHome.Actions
            public void site() {
                LauncherActivity.this.openUrl("https://stalker-mobile.ru");
            }

            @Override // ru.stalker.anomaly.CsHome.Actions
            public void update() {
                if (LauncherActivity.this.lastUpdate != null) {
                    LauncherActivity launcherActivity = LauncherActivity.this;
                    launcherActivity.showUpdateDialog(launcherActivity.lastUpdate);
                }
            }

            @Override // ru.stalker.anomaly.CsHome.Actions
            public void language(String str) {
                LauncherActivity.this.setLanguage(str);
            }
        }, "Тень Чернобыля", ru.stalker.soc.R.drawable.anomaly__cs_card_soc, "ru.stalker.soc", "Зов Припяти", ru.stalker.soc.R.drawable.anomaly__cs_card_cop, "ru.stalker.cop");
        this.home = hud;
        this.pda = hud;
        hud.lang.setLang(this.prefs.getString("game_lang", "rus"));
        hud.soc.setNote(isInstalled("ru.stalker.soc") ? "Играть" : "Скачать");
        hud.cop.setNote(isInstalled("ru.stalker.cop") ? "Играть" : "Скачать");
        this.playButton = hud.play;
        this.permButton = hud.permButton;
        this.permText = hud.perm;
        this.statusText = hud.status;
        this.infoText = hud.info;
        this.taglineText = hud.tagline;
        this.bannerLine = hud.banner;
        this.betaLine = hud.beta;
        TextView[] textViewArr = hud.menu;
        TextView[] textViewArr2 = this.menuTiles;
        System.arraycopy(textViewArr, 0, textViewArr2, 0, textViewArr2.length);
        this.statusText.addTextChangedListener(new TextWatcher() { // from class: ru.stalker.anomaly.LauncherActivity.11
            @Override // android.text.TextWatcher
            public void beforeTextChanged(CharSequence charSequence, int i, int i2, int i3) {
            }

            @Override // android.text.TextWatcher
            public void onTextChanged(CharSequence charSequence, int i, int i2, int i3) {
            }

            @Override // android.text.TextWatcher
            public void afterTextChanged(Editable editable) {
                LauncherActivity.this.statusText.setVisibility(editable.length() == 0 ? 8 : 0);
            }
        });
        return build;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showPlace(int i) {
        if (this.pda == null || i < 0 || i >= ZoneBackdrop.PLACES.length) {
            return;
        }
        final String[] strArr = ZoneBackdrop.PLACES[i];
        this.pda.place.animate().cancel();
        this.pda.place.animate().alpha(0.0f).setDuration(220L).withEndAction(new Runnable() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda41
            @Override // java.lang.Runnable
            public final void run() {
                LauncherActivity.this.m454lambda$showPlace$60$rustalkeranomalyLauncherActivity(strArr);
            }
        }).start();
    }

    /* renamed from: lambda$showPlace$60$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m454lambda$showPlace$60$rustalkeranomalyLauncherActivity(String[] strArr) {
        this.pda.place.setText(strArr[0]);
        this.pda.sub.setText(strArr[1]);
        this.pda.place.animate().alpha(1.0f).setDuration(380L).start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void updatePda() {
        if (this.pda == null) {
            return;
        }
        String format = new SimpleDateFormat("HH:mm", Locale.ROOT).format(new Date());
        if (format.equals(this.lastClock)) {
            return;
        }
        this.lastClock = format;
        this.pda.clock.setText(format);
    }

    private void fillPda(int i) {
        String str;
        if (this.pda == null) {
            return;
        }
        String shortGpu = shortGpu(this.prefs.getString("gpu_renderer", ""));
        if (shortGpu.isEmpty()) {
            shortGpu = "определится при запуске";
        }
        ActivityManager.MemoryInfo memoryInfo = new ActivityManager.MemoryInfo();
        ((ActivityManager) getSystemService("activity")).getMemoryInfo(memoryInfo);
        boolean z = memoryInfo.totalMem < 3460300800L;
        String str2 = marketedRam(memoryInfo.totalMem) + " ГБ" + (z ? " · мало, игра может закрываться" : "");
        if (this.gameDir == null) {
            str = "не найдена";
        } else if (i >= GameFiles.FULL_ARCHIVES) {
            str = "найдена · " + i + " из " + GameFiles.FULL_ARCHIVES + " архивов";
        } else {
            str = "неполная · " + i + " из " + GameFiles.FULL_ARCHIVES;
        }
        String str3 = (this.gameDir == null || i < GameFiles.FULL_ARCHIVES) ? "FFFF6A55" : "FF8BE07A";
        CsHome.Hud hud = this.pda;
        String[] strArr = {"ИГРА", str, str3};
        String[] strArr2 = {"ВИДЕОЧИП", shortGpu};
        String[] strArr3 = z ? new String[]{"ПАМЯТЬ", str2, "FFFF6A55"} : new String[]{"ПАМЯТЬ", str2};
        hud.setRows(new String[][]{strArr, strArr2, strArr3, new String[]{"ПОРТ", "версия " + UpdateChecker.installedVersion(this)}});
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void applyRemoteTexts() {
        String str;
        try {
            str = getPackageManager().getPackageInfo(getPackageName(), 0).versionName;
        } catch (Exception unused) {
            str = "";
        }
        TextView textView = this.taglineText;
        if (textView != null) {
            textView.setText(RemoteConfig.text(this, "main.tagline", "Родной порт для Андроида").toUpperCase(Locale.ROOT));
        }
        if (this.playButton != null && this.playMode && !this.starting && !DownloadService.state.running) {
            this.playButton.setText(RemoteConfig.text(this, "main.play", "Играть"));
        }
        CopWidgets.MenuTile menuTile = this.shopTile;
        if (menuTile != null) {
            menuTile.setLabel(RemoteConfig.text(this, "main.shop", "Магазин"));
            if (!this.shopBalanceShown) {
                this.shopTile.setNote(RemoteConfig.text(this, "main.shop.note", "Оружие · броня"));
            }
        }
        String[][] strArr = {new String[]{"main.settings", "Настройки"}, new String[]{"main.mods", "Моды"}, new String[]{"main.gamepad", "Геймпад"}, new String[]{"main.log", "Журнал"}};
        int i = 0;
        while (true) {
            TextView[] textViewArr = this.menuTiles;
            if (i >= textViewArr.length) {
                break;
            }
            TextView textView2 = textViewArr[i];
            if (textView2 != null) {
                String[] strArr2 = strArr[i];
                textView2.setText(RemoteConfig.text(this, strArr2[0], strArr2[1]));
            }
            i++;
        }
        CopWidgets.DonateBadge donateBadge = this.donateBadge;
        if (donateBadge != null) {
            donateBadge.setLines(RemoteConfig.text(this, "main.donate.title", "Поддержать проект"), RemoteConfig.text(this, "main.donate.sub", "на обновления и новые порты"));
        }
        CopWidgets.ChannelBadge channelBadge = this.channelBadge;
        if (channelBadge != null) {
            channelBadge.setLines(RemoteConfig.text(this, "main.channel.title", "Новости и версии"), RemoteConfig.text(this, "main.channel.sub", "канал в Телеграме"));
        }
        CsHome.Hud hud = this.pda;
        if (hud != null) {
            hud.tag.setText(RemoteConfig.text(this, "main.pda.tag", "КПК · связь с Зоной").toUpperCase(Locale.ROOT));
        }
        TextView textView3 = this.betaLine;
        if (textView3 == null || this.updateShown) {
            return;
        }
        textView3.setText(RemoteConfig.text(this, "main.beta", "Версия {version} · бета").replace("{version}", str));
    }

    static String shortGpu(String str) {
        if (str == null) {
            return "";
        }
        String trim = str.trim();
        int indexOf = trim.indexOf(124);
        if (indexOf > 0) {
            trim = trim.substring(0, indexOf).trim();
        }
        String trim2 = trim.replace("(TM)", "").replace("(R)", "").replaceAll("\\s+", " ").trim();
        String[][] strArr = {new String[]{"Mali", "Мали"}, new String[]{"Immortalis", "Имморталис"}, new String[]{"Adreno", "Адрено"}, new String[]{"PowerVR", "ПауэрВР"}, new String[]{"Xclipse", "Экслипс"}, new String[]{"Maleoon", "Малеун"}};
        for (int i = 0; i < 6; i++) {
            String[] strArr2 = strArr[i];
            if (trim2.startsWith(strArr2[0])) {
                return strArr2[1] + trim2.substring(strArr2[0].length());
            }
        }
        return trim2;
    }

    private void refreshShopTile() {
        if (this.shopTile == null) {
            return;
        }
        final File file = this.gameDir == null ? null : new File(new File(GameFiles.ownDir(this.gameDir), "appdata"), "shop");
        final String wallet = ShopApi.wallet(this);
        new Thread(new Runnable() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda5
            @Override // java.lang.Runnable
            public final void run() {
                LauncherActivity.this.m431lambda$refreshShopTile$62$rustalkeranomalyLauncherActivity(file, wallet);
            }
        }, "shop-balance").start();
    }

    /* renamed from: lambda$refreshShopTile$62$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m431lambda$refreshShopTile$62$rustalkeranomalyLauncherActivity(File file, String str) {
        try {
            ShopApi.Reply reply = ShopApi.get(file, "wallet?w=" + str);
            if (reply.ok()) {
                final long optLong = reply.body.optLong("balance", -1L);
                final int optInt = reply.body.optInt("welcome", 0);
                if (optLong < 0) {
                    return;
                }
                runOnUiThread(new Runnable() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda28
                    @Override // java.lang.Runnable
                    public final void run() {
                        LauncherActivity.this.m430lambda$refreshShopTile$61$rustalkeranomalyLauncherActivity(optInt, optLong);
                    }
                });
            }
        } catch (Exception unused) {
        }
    }

    /* renamed from: lambda$refreshShopTile$61$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m430lambda$refreshShopTile$61$rustalkeranomalyLauncherActivity(int i, long j) {
        if (i > 0) {
            this.shopTile.setNote("Подарок: " + i + " жетонов");
            Lang.toast(this, "Добро пожаловать в Зону! В магазине вас ждут " + i + " жетонов в подарок", 1).show();
        } else {
            this.shopTile.setNote(ShopPage.fmt(j) + " " + ShopPage.plural(j, "жетон", "жетона", "жетонов"));
        }
        this.shopBalanceShown = true;
    }

    private void checkShopPacks() {
        if (this.gameDir == null || this.shopPacksRunning) {
            return;
        }
        long elapsedRealtime = SystemClock.elapsedRealtime();
        long j = this.shopPacksCheckedAt;
        if (j == 0 || elapsedRealtime - j >= 300000) {
            this.shopPacksCheckedAt = elapsedRealtime;
            final File file = new File(new File(GameFiles.ownDir(this.gameDir), "appdata"), "shop");
            final String wallet = ShopApi.wallet(this);
            new Thread(new Runnable() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda65
                @Override // java.lang.Runnable
                public final void run() {
                    LauncherActivity.this.m383lambda$checkShopPacks$63$rustalkeranomalyLauncherActivity(file, wallet);
                }
            }, "shop-packs").start();
        }
    }

    /* renamed from: lambda$checkShopPacks$63$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m383lambda$checkShopPacks$63$rustalkeranomalyLauncherActivity(File file, String str) {
        try {
            ShopApi.Reply reply = ShopApi.get(file, "wallet?w=" + str);
            if (reply.ok() && "anomaly".equals(reply.body.optString("game"))) {
                fetchShopPacks(file, reply.body.optJSONArray("orders"));
            }
        } catch (Exception unused) {
        }
    }

    private void shopPacksBeforeStart(final File file) {
        ArrayList<ShopPacks.Pack> arrayList;
        final File file2 = new File(new File(GameFiles.ownDir(file), "appdata"), "shop");
        final String wallet = ShopApi.wallet(this);
        final ArrayList arrayList2 = new ArrayList();
        Thread thread = new Thread(new Runnable() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda79
            @Override // java.lang.Runnable
            public final void run() {
                LauncherActivity.lambda$shopPacksBeforeStart$64(file2, wallet, file, arrayList2);
            }
        }, "shop-packs-ask");
        thread.start();
        try {
            thread.join(3000L);
            synchronized (arrayList2) {
                arrayList = new ArrayList(arrayList2);
            }
            for (final ShopPacks.Pack pack : arrayList) {
                runOnUiThread(new Runnable() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda80
                    @Override // java.lang.Runnable
                    public final void run() {
                        LauncherActivity.this.m445x831aa907(pack);
                    }
                });
                try {
                    ShopPacks.ensure(this, file, pack, new AnonymousClass12(pack), new AtomicBoolean());
                } catch (IOException unused) {
                }
            }
        } catch (InterruptedException unused2) {
        }
    }

    static /* synthetic */ void lambda$shopPacksBeforeStart$64(File file, String str, File file2, List list) {
        try {
            List<ShopPacks.Pack> known = ShopPacks.known(file);
            if (known.isEmpty()) {
                return;
            }
            ShopApi.Reply reply = ShopApi.get(file, "wallet?w=" + str);
            if (reply.ok() && "anomaly".equals(reply.body.optString("game"))) {
                List<ShopPacks.Pack> needed = ShopPacks.needed(file2, known, reply.body.optJSONArray("orders"));
                synchronized (list) {
                    list.addAll(needed);
                }
            }
        } catch (Exception unused) {
        }
    }

    /* renamed from: lambda$shopPacksBeforeStart$65$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m445x831aa907(ShopPacks.Pack pack) {
        this.statusText.setText("Загрузка покупки: " + pack.title + "…");
    }

    /* renamed from: ru.stalker.anomaly.LauncherActivity$12, reason: invalid class name */
    class AnonymousClass12 implements GameDownload.Listener {
        final /* synthetic */ ShopPacks.Pack val$p;

        @Override // ru.stalker.anomaly.GameDownload.Listener
        public void onStatus(String str) {
        }

        AnonymousClass12(ShopPacks.Pack pack) {
            this.val$p = pack;
        }

        @Override // ru.stalker.anomaly.GameDownload.Listener
        public void onProgress(String str, long j, long j2) {
            final int min = j2 > 0 ? (int) Math.min(99L, (j * 100) / j2) : 0;
            LauncherActivity launcherActivity = LauncherActivity.this;
            final ShopPacks.Pack pack = this.val$p;
            launcherActivity.runOnUiThread(new Runnable() { // from class: ru.stalker.anomaly.LauncherActivity$12$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    LauncherActivity.AnonymousClass12.this.m464lambda$onProgress$0$rustalkeranomalyLauncherActivity$12(pack, min);
                }
            });
        }

        /* renamed from: lambda$onProgress$0$ru-stalker-anomaly-LauncherActivity$12, reason: not valid java name */
        /* synthetic */ void m464lambda$onProgress$0$rustalkeranomalyLauncherActivity$12(ShopPacks.Pack pack, int i) {
            LauncherActivity.this.statusText.setText("Загрузка покупки: " + pack.title + " · " + i + " %");
        }
    }

    private void fetchShopPacks(File file, JSONArray jSONArray) {
        File file2 = this.gameDir;
        if (this.shopPacksRunning || file2 == null) {
            return;
        }
        List<ShopPacks.Pack> needed = ShopPacks.needed(file2, ShopPacks.known(file), jSONArray);
        if (needed.isEmpty()) {
            return;
        }
        this.shopPacksRunning = true;
        try {
            for (final ShopPacks.Pack pack : needed) {
                runOnUiThread(new Runnable() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda44
                    @Override // java.lang.Runnable
                    public final void run() {
                        LauncherActivity.this.m389lambda$fetchShopPacks$66$rustalkeranomalyLauncherActivity(pack);
                    }
                });
                try {
                    ShopPacks.ensure(this, file2, pack, new GameDownload.Listener() { // from class: ru.stalker.anomaly.LauncherActivity.13
                        @Override // ru.stalker.anomaly.GameDownload.Listener
                        public void onProgress(String str, long j, long j2) {
                        }

                        @Override // ru.stalker.anomaly.GameDownload.Listener
                        public void onStatus(String str) {
                        }
                    }, new AtomicBoolean());
                    runOnUiThread(new Runnable() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda45
                        @Override // java.lang.Runnable
                        public final void run() {
                            LauncherActivity.this.m390lambda$fetchShopPacks$67$rustalkeranomalyLauncherActivity(pack);
                        }
                    });
                } catch (IOException unused) {
                }
            }
        } finally {
            this.shopPacksRunning = SERVER;
        }
    }

    /* renamed from: lambda$fetchShopPacks$66$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m389lambda$fetchShopPacks$66$rustalkeranomalyLauncherActivity(ShopPacks.Pack pack) {
        Lang.toast(this, "Скачиваю модель для покупки: «" + pack.title + "» (" + ShopPacks.mb(pack.gz()) + ")", 1).show();
    }

    /* renamed from: lambda$fetchShopPacks$67$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m390lambda$fetchShopPacks$67$rustalkeranomalyLauncherActivity(ShopPacks.Pack pack) {
        Lang.toast(this, "Модель скачана: «" + pack.title + "». Покупка придёт в рюкзак в игре", 1).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showPage(View view) {
        SettingsPage settingsPage;
        if (view == this.mainPage) {
            refreshShopTile();
            checkShopPacks();
        }
        if (view == this.downloadPage) {
            updateDownload();
        }
        if (view == this.settingsPage && (settingsPage = this.settingsUi) != null) {
            settingsPage.reload();
        }
        ModsPage modsPage = this.modsUi;
        if (modsPage != null) {
            if (view == this.modsPage) {
                modsPage.onShow();
            } else {
                modsPage.onHide();
            }
        }
        ShopPage shopPage = this.shopUi;
        if (shopPage != null) {
            if (view == this.shopPage) {
                shopPage.onShow();
            } else {
                shopPage.onHide();
            }
        }
        SocialPage socialPage = this.socialUi;
        if (socialPage != null) {
            View view2 = this.socialPage;
            if (view == view2) {
                socialPage.onShow();
            } else if (view2.getVisibility() == 0) {
                this.socialUi.onHide();
            }
            if (view == this.mainPage) {
                this.socialUi.pollBadge();
            }
        }
        MpLobby mpLobby = this.mpUi;
        if (mpLobby != null) {
            View view3 = this.mpPage;
            if (view == view3) {
                mpLobby.onShow();
            } else if (view3.getVisibility() == 0) {
                this.mpUi.onHide();
            }
        }
        View view4 = this.mainExtras;
        if (view4 != null) {
            view4.animate().cancel();
            if (view == this.mainPage) {
                this.mainExtras.setVisibility(0);
                this.mainExtras.animate().alpha(1.0f).setDuration(160L).start();
            } else {
                this.mainExtras.animate().alpha(0.0f).setDuration(120L).withEndAction(new Runnable() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda15
                    @Override // java.lang.Runnable
                    public final void run() {
                        LauncherActivity.this.m453lambda$showPage$68$rustalkeranomalyLauncherActivity();
                    }
                }).start();
            }
        }
        OnlineBadge onlineBadge = this.onlineBadge;
        if (onlineBadge != null && onlineBadge.getVisibility() == 0) {
            this.onlineBadge.animate().alpha(view == this.mainPage ? 1.0f : 0.0f).setDuration(view == this.mainPage ? 160L : 120L).start();
        }
        View[] viewArr = {this.mainPage, this.settingsPage, this.downloadPage, this.shopPage, this.socialPage, this.modsPage, this.mpPage};
        for (int i = 0; i < 7; i++) {
            final View view5 = viewArr[i];
            if (view5 != null && view5 != view && view5.getVisibility() == 0) {
                view5.animate().alpha(0.0f).setDuration(120L).withEndAction(new Runnable() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda16
                    @Override // java.lang.Runnable
                    public final void run() {
                        view5.setVisibility(8);
                    }
                }).start();
            }
        }
        if (view.getVisibility() == 0 && view.getAlpha() == 1.0f) {
            return;
        }
        view.animate().cancel();
        view.setAlpha(0.0f);
        view.setVisibility(0);
        view.animate().alpha(1.0f).setDuration(160L).start();
    }

    /* renamed from: lambda$showPage$68$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m453lambda$showPage$68$rustalkeranomalyLauncherActivity() {
        this.mainExtras.setVisibility(8);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public File downloadDir() {
        File file = this.gameDir;
        return file != null ? file : new File(GameFiles.storageRoot(), "Download/S.T.A.L.K.E.R. Anomaly");
    }

    private View buildDownloadPage() {
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(1);
        linearLayout.setBackgroundColor(-938800376);
        linearLayout.setPadding(dp(20.0f), dp(8.0f), dp(30.0f), dp(6.0f));
        LinearLayout linearLayout2 = new LinearLayout(this);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        TextView text = text("ЗАГРУЗКА ИГРЫ", 24.0f, CREAM);
        text.setTypeface(COND);
        text.setLetterSpacing(0.14f);
        linearLayout2.addView(text, new LinearLayout.LayoutParams(0, -2, 1.0f));
        TextView slat = slat("С компьютера", SERVER, 38.0f);
        slat.setTextSize(14.0f);
        slat.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda72
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                LauncherActivity.this.m376lambda$buildDownloadPage$70$rustalkeranomalyLauncherActivity(view);
            }
        });
        linearLayout2.addView(slat, new LinearLayout.LayoutParams(dp(170.0f), -2));
        TextView slat2 = slat("Назад", SERVER, 38.0f);
        slat2.setTextSize(14.0f);
        slat2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda73
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                LauncherActivity.this.m377lambda$buildDownloadPage$71$rustalkeranomalyLauncherActivity(view);
            }
        });
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(dp(150.0f), -2);
        layoutParams.leftMargin = dp(8.0f);
        linearLayout2.addView(slat2, layoutParams);
        linearLayout.addView(linearLayout2);
        LinearLayout linearLayout3 = new LinearLayout(this);
        linearLayout3.setOrientation(1);
        linearLayout3.setPadding(0, dp(8.0f), 0, 0);
        SocialViews.Scroll scroll = new SocialViews.Scroll(this);
        scroll.setVerticalScrollBarEnabled(SERVER);
        scroll.addView(linearLayout3);
        linearLayout.addView(scroll, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        LinearLayout section = section(linearLayout3, "Откуда скачать игру");
        LinearLayout linearLayout4 = new LinearLayout(this);
        linearLayout4.setOrientation(0);
        linearLayout4.setGravity(16);
        TextView slat3 = slat("От игроков", SERVER, 40.0f);
        this.p2pWay = slat3;
        slat3.setTextSize(14.0f);
        this.p2pWay.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda74
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                LauncherActivity.this.m378lambda$buildDownloadPage$72$rustalkeranomalyLauncherActivity(view);
            }
        });
        linearLayout4.addView(this.p2pWay, new LinearLayout.LayoutParams(0, -2, 1.0f));
        TextView slat4 = slat("Своя ссылка", SERVER, 40.0f);
        this.arcWay = slat4;
        slat4.setTextSize(14.0f);
        this.arcWay.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda75
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                LauncherActivity.this.m379lambda$buildDownloadPage$73$rustalkeranomalyLauncherActivity(view);
            }
        });
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(0, -2, 1.0f);
        layoutParams2.leftMargin = dp(8.0f);
        linearLayout4.addView(this.arcWay, layoutParams2);
        section.addView(linearLayout4, lp(6));
        TextView text2 = text("", 12.5f, CREAM);
        this.p2pNote = text2;
        text2.setLineSpacing(0.0f, 1.1f);
        section.addView(this.p2pNote, lp(6));
        LinearLayout linearLayout5 = new LinearLayout(this);
        this.linkRow = linearLayout5;
        linearLayout5.setOrientation(0);
        linearLayout5.setGravity(16);
        EditText editText = new EditText(this);
        this.linkEdit = editText;
        editText.setSingleLine(true);
        this.linkEdit.setInputType(17);
        this.linkEdit.setImeOptions(268435458);
        this.linkEdit.setOnEditorActionListener(new TextView.OnEditorActionListener() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda76
            @Override // android.widget.TextView.OnEditorActionListener
            public final boolean onEditorAction(TextView textView, int i, KeyEvent keyEvent) {
                return LauncherActivity.this.m380lambda$buildDownloadPage$74$rustalkeranomalyLauncherActivity(textView, i, keyEvent);
            }
        });
        String string = this.prefs.getString("dl_link", "");
        EditText editText2 = this.linkEdit;
        if (GAME_ARCHIVE_URL.equals(string)) {
            string = "";
        }
        editText2.setText(string);
        this.linkEdit.setHint("Ссылка на копию игры: .7z, .zip, Яндекс Диск");
        this.linkEdit.setTextColor(TEXT);
        this.linkEdit.setHintTextColor(DIM);
        this.linkEdit.setTypeface(COND_REG);
        this.linkEdit.setTextSize(15.0f);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(-871691512);
        gradientDrawable.setStroke(dp(1.0f), -10856376);
        gradientDrawable.setCornerRadius(dp(4.0f));
        this.linkEdit.setBackground(gradientDrawable);
        this.linkEdit.setPadding(dp(10.0f), dp(6.0f), dp(10.0f), dp(6.0f));
        linearLayout5.addView(this.linkEdit, new LinearLayout.LayoutParams(0, dp(42.0f), 1.0f));
        TextView slat5 = slat("Вставить", SERVER, 40.0f);
        slat5.setTextSize(14.0f);
        slat5.setPadding(dp(14.0f), dp(4.0f), dp(14.0f), dp(6.0f));
        slat5.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda77
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                LauncherActivity.this.m381lambda$buildDownloadPage$75$rustalkeranomalyLauncherActivity(view);
            }
        });
        LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-2, -2);
        layoutParams3.leftMargin = dp(8.0f);
        linearLayout5.addView(slat5, layoutParams3);
        section.addView(linearLayout5, lp(6));
        LinearLayout linearLayout6 = new LinearLayout(this);
        linearLayout6.setOrientation(0);
        linearLayout6.setGravity(16);
        TextView slat6 = slat("Скачать", true, 46.0f);
        this.dlButton = slat6;
        slat6.setTextSize(18.0f);
        this.dlButton.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda78
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                LauncherActivity.this.m382lambda$buildDownloadPage$76$rustalkeranomalyLauncherActivity(view);
            }
        });
        linearLayout6.addView(this.dlButton, new LinearLayout.LayoutParams(dp(220.0f), -2));
        LinearLayout linearLayout7 = new LinearLayout(this);
        linearLayout7.setOrientation(1);
        ProgressBar progressBar = new ProgressBar(this, null, android.R.attr.progressBarStyleHorizontal);
        this.dlBar = progressBar;
        progressBar.setMax(1000);
        this.dlBar.setProgressTintList(ColorStateList.valueOf(ACCENT));
        this.dlBar.setIndeterminateTintList(ColorStateList.valueOf(ACCENT));
        this.dlBar.setProgressBackgroundTintList(ColorStateList.valueOf(-10856376));
        linearLayout7.addView(this.dlBar, new LinearLayout.LayoutParams(-1, dp(10.0f)));
        TextView text3 = text("", 13.0f, CREAM);
        this.dlStatus = text3;
        text3.setMaxLines(2);
        this.dlStatus.setEllipsize(TextUtils.TruncateAt.END);
        linearLayout7.addView(this.dlStatus, lp(2));
        TextView text4 = text("", 12.0f, TEXT);
        this.dlDetail = text4;
        text4.setMaxLines(1);
        this.dlDetail.setEllipsize(TextUtils.TruncateAt.END);
        linearLayout7.addView(this.dlDetail, lp(0));
        LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(0, -2, 1.0f);
        layoutParams4.leftMargin = dp(14.0f);
        linearLayout6.addView(linearLayout7, layoutParams4);
        section.addView(linearLayout6, lp(8));
        TextView text5 = text("", 13.0f, WARN);
        this.dlError = text5;
        text5.setVisibility(8);
        section.addView(this.dlError, lp(6));
        TextView text6 = text("", 12.0f, DIM);
        this.dlHelp = text6;
        text6.setShadowLayer(dp(2.0f), 0.0f, dp(1.0f), -16777216);
        linearLayout3.addView(this.dlHelp, lp(8));
        applyP2pWay();
        this.dlDetail.setMaxLines(2);
        return linearLayout;
    }

    /* renamed from: lambda$buildDownloadPage$70$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m376lambda$buildDownloadPage$70$rustalkeranomalyLauncherActivity(View view) {
        showCopyHelp();
    }

    /* renamed from: lambda$buildDownloadPage$71$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m377lambda$buildDownloadPage$71$rustalkeranomalyLauncherActivity(View view) {
        backToMain();
    }

    /* renamed from: lambda$buildDownloadPage$72$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m378lambda$buildDownloadPage$72$rustalkeranomalyLauncherActivity(View view) {
        if (DownloadService.state.running) {
            return;
        }
        setP2pWay(true);
    }

    /* renamed from: lambda$buildDownloadPage$73$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m379lambda$buildDownloadPage$73$rustalkeranomalyLauncherActivity(View view) {
        if (DownloadService.state.running) {
            return;
        }
        setP2pWay(SERVER);
    }

    /* renamed from: lambda$buildDownloadPage$74$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /* synthetic */ boolean m380lambda$buildDownloadPage$74$rustalkeranomalyLauncherActivity(TextView textView, int i, KeyEvent keyEvent) {
        startDownload();
        return true;
    }

    /* renamed from: lambda$buildDownloadPage$75$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m381lambda$buildDownloadPage$75$rustalkeranomalyLauncherActivity(View view) {
        pasteLink();
    }

    /* renamed from: lambda$buildDownloadPage$76$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m382lambda$buildDownloadPage$76$rustalkeranomalyLauncherActivity(View view) {
        if (DownloadService.state.running) {
            stopDownload();
        } else {
            startDownload();
        }
    }

    private boolean p2pWay() {
        return !this.prefs.getBoolean("dl_own_link", SERVER);
    }

    private void setP2pWay(boolean z) {
        this.prefs.edit().putBoolean("dl_own_link", !z).apply();
        DownloadService.state.error = null;
        applyP2pWay();
        updateDownload();
    }

    private void applyP2pWay() {
        String str;
        if (this.p2pWay == null) {
            return;
        }
        boolean p2pWay = p2pWay();
        TextView[] textViewArr = {this.p2pWay, this.arcWay};
        for (int i = 0; i < 2; i++) {
            TextView textView = textViewArr[i];
            boolean z = (textView == this.p2pWay) == p2pWay;
            textView.setBackground(plate(z));
            textView.setTextColor(z ? INK : CREAM);
            textView.setShadowLayer(z ? dp(1.0f) : dp(2.0f), 0.0f, dp(1.0f), z ? 1726596092 : -16777216);
        }
        this.linkRow.setVisibility(p2pWay ? 8 : 0);
        TextView textView2 = this.p2pNote;
        if (p2pWay) {
            str = "Игра качается сразу от других игроков и с нашего сервера: чем больше игроков рядом, тем быстрее. 17,1 ГБ — папка db «Аномалии» 1.5.3 уже распакованной (архив на ModDB весит 9,7 ГБ — он сжат, это та же игра), каждый кусок сверяется с контрольной суммой. После загрузки ваш телефон тоже помогает другим (по Wi-Fi, пока открыт лаунчер; меняется в настройках).";
        } else {
            str = "Архив с нашего сервера больше не раздаётся: тысячи загрузок по 9,7 ГБ забивали канал, и у многих переставал открываться сайт. Игру раздают сами игроки — «От игроков». Сюда — ссылка на свою копию: архив .7z или .zip, папка на Яндекс Диске или на своём сервере.";
        }
        textView2.setText(str);
    }

    private void pasteLink() {
        CharSequence coerceToText;
        ClipboardManager clipboardManager = (ClipboardManager) getSystemService("clipboard");
        if (clipboardManager == null || !clipboardManager.hasPrimaryClip() || clipboardManager.getPrimaryClip().getItemCount() <= 0 || (coerceToText = clipboardManager.getPrimaryClip().getItemAt(0).coerceToText(this)) == null) {
            return;
        }
        this.linkEdit.setText(coerceToText.toString().trim());
    }

    private void startDownload() {
        if (DownloadService.state.running) {
            return;
        }
        if (!hasStorage()) {
            askStorage();
            return;
        }
        String trim = this.linkEdit.getText().toString().trim();
        if (!p2pWay() && (trim.isEmpty() || trim.equals(GAME_ARCHIVE_URL))) {
            this.linkEdit.setText("");
            DownloadService.state.error = LINK_NEEDED;
            updateDownload();
            return;
        }
        this.prefs.edit().putString("dl_link", trim).apply();
        if (Build.VERSION.SDK_INT >= 33 && checkSelfPermission("android.permission.POST_NOTIFICATIONS") != 0) {
            requestPermissions(new String[]{"android.permission.POST_NOTIFICATIONS"}, 2);
        }
        boolean p2pWay = p2pWay();
        if (p2pWay) {
            trim = GAME_ARCHIVE_URL;
        }
        Intent putExtra = new Intent(this, (Class<?>) DownloadService.class).setAction("ru.stalker.anomaly.download.START").putExtra("link", trim).putExtra("p2p", p2pWay).putExtra("dir", downloadDir().getAbsolutePath());
        DownloadService.state.running = true;
        DownloadService.state.mod = null;
        DownloadService.state.error = null;
        DownloadService.state.finished = SERVER;
        DownloadService.state.status = p2pWay ? "Ищу других игроков…" : "Проверяю ссылку…";
        DownloadService.state.p2p = p2pWay;
        startForegroundService(putExtra);
        updateDownload();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void startModDownload(String str, String str2) {
        if (this.gameDir == null || DownloadService.state.running) {
            return;
        }
        if (Build.VERSION.SDK_INT >= 33 && checkSelfPermission("android.permission.POST_NOTIFICATIONS") != 0) {
            requestPermissions(new String[]{"android.permission.POST_NOTIFICATIONS"}, 2);
        }
        Intent putExtra = new Intent(this, (Class<?>) DownloadService.class).setAction("ru.stalker.anomaly.download.START").putExtra("dir", this.gameDir.getAbsolutePath()).putExtra("mod", str).putExtra("parts", str2);
        DownloadService.state.running = true;
        DownloadService.state.mod = str;
        DownloadService.state.error = null;
        DownloadService.state.finished = SERVER;
        DownloadService.State state = DownloadService.state;
        DownloadService.state.total = 0L;
        state.done = 0L;
        DownloadService.state.status = "Получаю список файлов мода…";
        startForegroundService(putExtra);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void stopDownload() {
        startService(new Intent(this, (Class<?>) DownloadService.class).setAction("ru.stalker.anomaly.download.STOP"));
        DownloadService.state.status = "Останавливаю…";
    }

    private void updateMainButton() {
        String str;
        DownloadService.State state = DownloadService.state;
        long j = state.done;
        long j2 = state.total;
        if (state.running) {
            boolean z = state.mod != null ? true : SERVER;
            TextView textView = this.playButton;
            if (j2 > 0) {
                String str2 = z ? "Мод " : "Загрузка ";
                str = str2 + Math.min(100L, (j * 100) / j2) + "%";
            } else {
                str = z ? "Загрузка мода…" : "Загрузка…";
            }
            textView.setText(str);
            return;
        }
        this.playButton.setText(this.playMode ? RemoteConfig.text(this, "main.play", "Играть") : "Скачать игру");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void updateDownload() {
        DownloadService.State state = DownloadService.state;
        boolean z = state.running;
        if (this.dlWasRunning && !z) {
            refresh();
        }
        this.dlWasRunning = z;
        updateMainButton();
        TextView textView = this.dlButton;
        if (textView == null) {
            return;
        }
        textView.setText(z ? "Остановить" : "Скачать");
        this.linkEdit.setEnabled(!z);
        TextView textView2 = this.p2pWay;
        if (textView2 != null) {
            textView2.setAlpha((!z || p2pWay()) ? 1.0f : 0.45f);
            this.arcWay.setAlpha((z && p2pWay()) ? 0.45f : 1.0f);
        }
        if (state.finished) {
            this.dlBar.setIndeterminate(SERVER);
            this.dlBar.setProgress(1000);
            this.dlBar.setVisibility(0);
        } else if (state.total > 0) {
            long j = state.done;
            long j2 = state.total;
            this.dlBar.setIndeterminate(SERVER);
            this.dlBar.setProgress(j2 > 0 ? (int) Math.min(1000L, (j * 1000) / j2) : 0);
            this.dlBar.setVisibility(0);
        } else {
            this.dlBar.setIndeterminate(z);
            this.dlBar.setVisibility(z ? 0 : 4);
        }
        this.dlStatus.setText(state.status);
        this.dlDetail.setText((!z || state.total <= 0) ? "" : DownloadService.describe(state));
        this.dlError.setText(state.error != null ? state.error : "");
        this.dlError.setVisibility(state.error == null ? 8 : 0);
        if (p2pWay()) {
            this.dlHelp.setText("Нужно около 21 ГБ свободного места: 17 ГБ займёт игра (это распакованные файлы — поэтому больше, чем архив 9,7 ГБ на ModDB) и ещё около 4 ГБ — кэш уровней при первых запусках. Загрузка идёт в фоне и после обрыва продолжается с того же места. На мобильной сети ваш телефон почти ничего не отдаёт (если не разрешить в настройках), а если оператор урежет обмен, игра докачается с нашего сервера. Файлы сохраняются в " + downloadDir().getAbsolutePath() + ".");
            return;
        }
        this.dlHelp.setText("Архив игры с нашего сервера больше не раздаётся: тысячи загрузок по 9,7 ГБ забивали канал, и у многих переставал открываться сайт. Вставьте ссылку на свою копию «S.T.A.L.K.E.R. Anomaly» 1.5.3: архив .7z или .zip, папку на Яндекс Диске или на своём сервере. Лаунчер распаковывает архив прямо во время скачивания и берёт только папку db. Нужно около 21 ГБ свободного места: 17 ГБ займёт игра после распаковки (архив на ModDB весит около 9,7 ГБ — он сжат, это та же игра) и ещё около 4 ГБ — кэш уровней при первых запусках. Лучше по Wi-Fi. Загрузка идёт в фоне и после обрыва продолжается. Или выберите «От игроков» — игру раздают сами игроки. Файлы сохраняются в " + downloadDir().getAbsolutePath() + ".");
    }

    private void showCopyHelp() {
        showText("Перенос с компьютера", "Порту нужна «S.T.A.L.K.E.R. Anomaly» версии 1.5.3 — бесплатная самостоятельная игра.\n\nАрхив с нашего сервера больше не раздаётся. На странице загрузки можно вставить ссылку на свою копию игры (архив .7z или .zip, папка на Яндекс Диске) — лаунчер скачает её и сам распакует. Или выберите там «От игроков» — игру раздают сами игроки.\n\nЕсли игра уже есть на компьютере — скопируйте папку db целиком (около 16 ГБ) — внутри configs, levels, meshes, sounds, textures и файл files.db0. Остальные папки (bin, appdata, tools, gamedata) не нужны.\n\nНапример: " + GameFiles.storageRoot().getAbsolutePath() + "/Download/S.T.A.L.K.E.R. Anomaly\n\nСвободного места нужно около 21 ГБ: 16 ГБ займёт папка db и ещё около 4 ГБ — кэш уровней при первых запусках.\n\nЛаунчер найдёт папку сам, или укажите её в настройках. Русский язык в «Аномалии» уже есть.", null);
    }

    private AlertDialog.Builder dialog() {
        return new Lang.Builder(this, android.R.style.Theme.DeviceDefault.Dialog.Alert);
    }

    private void showStaticLightNotice() {
        final File file = this.gameDir;
        dialog().setTitle("Освещение — статическое").setMessage("Чтобы игра шла быстрее, освещение переключено на статическое: по отчётам игроков на таких видеочипах это в полтора–два раза больше кадров в секунду.\n\nЕсли вам дороже динамические тени и свет фонаря — верните прежнее. Переключить можно и позже: Настройки → Свет и тени → Освещение.").setPositiveButton("Хорошо", (DialogInterface.OnClickListener) null).setNegativeButton("Вернуть динамическое", new DialogInterface.OnClickListener() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda6
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                LauncherActivity.this.m455xfdc615de(file, dialogInterface, i);
            }
        }).show();
    }

    /* renamed from: lambda$showStaticLightNotice$77$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m455xfdc615de(File file, DialogInterface dialogInterface, int i) {
        HashMap hashMap = new HashMap();
        hashMap.put("renderer", "renderer_r3");
        GameSettings.set(this, file, hashMap);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void askDir() {
        String str;
        final EditText editText = new EditText(this);
        File file = this.gameDir;
        if (file != null) {
            str = file.getAbsolutePath();
        } else {
            str = GameFiles.storageRoot().getAbsolutePath() + "/Download/S.T.A.L.K.E.R. Anomaly";
        }
        editText.setText(str);
        dialog().setTitle("Папка с «Аномалией»").setView(editText).setPositiveButton("OK", new DialogInterface.OnClickListener() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda42
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                LauncherActivity.this.m373lambda$askDir$78$rustalkeranomalyLauncherActivity(editText, dialogInterface, i);
            }
        }).setNegativeButton("Отмена", (DialogInterface.OnClickListener) null).show();
    }

    /* renamed from: lambda$askDir$78$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m373lambda$askDir$78$rustalkeranomalyLauncherActivity(EditText editText, DialogInterface dialogInterface, int i) {
        File normalizeDir = GameFiles.normalizeDir(editText.getText().toString());
        GameFiles.fixArchivePlacement(normalizeDir);
        if (GameFiles.archiveCount(normalizeDir) > 0) {
            this.prefs.edit().putString("game_dir", normalizeDir.getAbsolutePath()).apply();
        } else {
            Lang.toast(this, "В " + String.valueOf(normalizeDir) + " нет файлов «Аномалии» (db/configs/configs.db0)", 1).show();
        }
        refresh();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showLog() {
        File file = this.gameDir;
        showText("Журнал запуска", file == null ? "Папка игры не выбрана." : GameFiles.tail(GameFiles.lastLog(file), 120), this.gameDir == null ? null : new LauncherActivity$$ExternalSyntheticLambda96(this));
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* renamed from: showCoopEnded, reason: merged with bridge method [inline-methods] and merged with bridge method [inline-methods] */
    public void m407lambda$onResume$10$rustalkeranomalyLauncherActivity(String str) {
        if (isFinishing() || isDestroyed()) {
            return;
        }
        dialog().setTitle("Отряд распущен").setMessage(str).setPositiveButton("К отрядам", new DialogInterface.OnClickListener() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda0
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                LauncherActivity.this.m448lambda$showCoopEnded$79$rustalkeranomalyLauncherActivity(dialogInterface, i);
            }
        }).setNegativeButton("Закрыть", (DialogInterface.OnClickListener) null).show();
    }

    /* renamed from: lambda$showCoopEnded$79$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m448lambda$showCoopEnded$79$rustalkeranomalyLauncherActivity(DialogInterface dialogInterface, int i) {
        if (this.socialUi != null) {
            showPage(this.socialPage);
            this.socialUi.openCoop();
        }
    }

    private void showText(String str, String str2) {
        showText(str, str2, null);
    }

    private void showText(String str, String str2, final Runnable runnable) {
        TextView textView = new TextView(this) { // from class: ru.stalker.anomaly.LauncherActivity.14
            @Override // android.widget.TextView, android.view.View
            public boolean onTouchEvent(MotionEvent motionEvent) {
                try {
                    return super.onTouchEvent(motionEvent);
                } catch (IndexOutOfBoundsException unused) {
                    return true;
                }
            }
        };
        textView.setText(str2);
        textView.setTextSize(11.0f);
        textView.setTextColor(TEXT);
        textView.setTypeface(Typeface.MONOSPACE);
        textView.setTextIsSelectable(true);
        textView.setPadding(dp(12.0f), dp(12.0f), dp(12.0f), dp(12.0f));
        final ScrollView scrollView = new ScrollView(this);
        scrollView.addView(textView);
        scrollView.post(new Runnable() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda102
            @Override // java.lang.Runnable
            public final void run() {
                scrollView.fullScroll(130);
            }
        });
        AlertDialog.Builder positiveButton = dialog().setTitle(str).setView(scrollView).setPositiveButton("Закрыть", (DialogInterface.OnClickListener) null);
        if (runnable != null) {
            positiveButton.setNeutralButton("Отправить разработчику", new DialogInterface.OnClickListener() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda103
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i) {
                    runnable.run();
                }
            });
        }
        positiveButton.show();
    }

    private /* synthetic */ void lambda$showText$81(String str, String str2, DialogInterface dialogInterface, int i) {
        ClipboardManager clipboardManager = (ClipboardManager) getSystemService("clipboard");
        if (clipboardManager != null) {
            clipboardManager.setPrimaryClip(ClipData.newPlainText(str, str2));
        }
        Lang.toast(this, "Скопировано — вставьте в сообщение нам в Телеграм", 1).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int[] screenSize() {
        DisplayMetrics displayMetrics = new DisplayMetrics();
        getWindowManager().getDefaultDisplay().getRealMetrics(displayMetrics);
        return new int[]{Math.max(displayMetrics.widthPixels, displayMetrics.heightPixels), Math.min(displayMetrics.widthPixels, displayMetrics.heightPixels)};
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int renderHeight() {
        if (this.prefs.contains("render_height")) {
            return this.prefs.getInt("render_height", 0);
        }
        if (!this.prefs.contains("height_idx")) {
            long round = Math.round(GameFiles.totalRam(this) / 1.073741824E9d);
            if (round >= 12) {
                return 1080;
            }
            return round >= 8 ? 900 : 720;
        }
        return HEIGHTS[Math.max(0, Math.min(r0.length - 1, this.prefs.getInt("height_idx", 0)))];
    }

    private int[] renderSize() {
        return renderSize(renderHeight());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int[] renderSize(int i) {
        int[] screenSize = screenSize();
        int i2 = screenSize[0];
        int i3 = screenSize[1];
        if (i == 0 || i >= i3) {
            return new int[]{i2, i3, 0};
        }
        return new int[]{Math.round((i * i2) / i3) & (-2), i, 1};
    }

    private static final class MetalPanel extends Drawable {
        private final Paint dark;
        private final Paint edge;
        private final Paint hi;
        private final float r;
        private final RectF rect;
        private final Paint tex;

        @Override // android.graphics.drawable.Drawable
        public int getOpacity() {
            return -3;
        }

        @Override // android.graphics.drawable.Drawable
        public void setColorFilter(ColorFilter colorFilter) {
        }

        MetalPanel(Bitmap bitmap, float f, float f2) {
            Paint paint = new Paint(3);
            this.tex = paint;
            Paint paint2 = new Paint(1);
            this.dark = paint2;
            Paint paint3 = new Paint(1);
            this.edge = paint3;
            Paint paint4 = new Paint(1);
            this.hi = paint4;
            this.rect = new RectF();
            this.r = f;
            BitmapShader bitmapShader = new BitmapShader(bitmap, Shader.TileMode.MIRROR, Shader.TileMode.MIRROR);
            Matrix matrix = new Matrix();
            matrix.setScale(0.6f, 0.6f);
            bitmapShader.setLocalMatrix(matrix);
            paint.setShader(bitmapShader);
            paint2.setColor(1929379840);
            paint3.setStyle(Paint.Style.STROKE);
            paint3.setStrokeWidth(f2);
            paint3.setColor(-11909318);
            paint4.setColor(587202559);
        }

        @Override // android.graphics.drawable.Drawable
        public void draw(Canvas canvas) {
            this.rect.set(getBounds());
            RectF rectF = this.rect;
            float f = this.r;
            canvas.drawRoundRect(rectF, f, f, this.tex);
            RectF rectF2 = this.rect;
            float f2 = this.r;
            canvas.drawRoundRect(rectF2, f2, f2, this.dark);
            canvas.drawRect(this.rect.left + this.r, this.rect.top + this.edge.getStrokeWidth(), this.rect.right - this.r, this.rect.top + (this.edge.getStrokeWidth() * 2.0f), this.hi);
            this.rect.inset(this.edge.getStrokeWidth() / 2.0f, this.edge.getStrokeWidth() / 2.0f);
            RectF rectF3 = this.rect;
            float f3 = this.r;
            canvas.drawRoundRect(rectF3, f3, f3, this.edge);
        }

        @Override // android.graphics.drawable.Drawable
        public void setAlpha(int i) {
            this.tex.setAlpha(i);
        }
    }

    private void coopSocialTest(final String str, final String str2) {
        new Thread(new Runnable() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda9
            @Override // java.lang.Runnable
            public final void run() {
                LauncherActivity.this.m386lambda$coopSocialTest$84$rustalkeranomalyLauncherActivity(str2, str);
            }
        }, "coop-social-test").start();
    }

    /* JADX WARN: Code restructure failed: missing block: B:63:0x0142, code lost:
    
        if (r10.optBoolean("ready") == false) goto L51;
     */
    /* JADX WARN: Code restructure failed: missing block: B:64:0x0144, code lost:
    
        r2 = true;
     */
    /* renamed from: lambda$coopSocialTest$84$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    /* synthetic */ void m386lambda$coopSocialTest$84$rustalkeranomalyLauncherActivity(final java.lang.String r19, java.lang.String r20) {
        /*
            Method dump skipped, instructions count: 417
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.anomaly.LauncherActivity.m386lambda$coopSocialTest$84$rustalkeranomalyLauncherActivity(java.lang.String, java.lang.String):void");
    }

    /* renamed from: lambda$coopSocialTest$83$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m385lambda$coopSocialTest$83$rustalkeranomalyLauncherActivity(JSONObject jSONObject, String str) {
        String startCoop = jSONObject == null ? "нет отряда" : startCoop(jSONObject, str);
        if (startCoop != null) {
            Log.w("StalkerCoop", "test: " + startCoop);
        }
    }

    private boolean isArenaLaunch() {
        Bundle bundle = this.coopExtras;
        if (bundle != null && CoopApi.mpMode(bundle.getString("coop_mode")) != null) {
            return true;
        }
        Pattern compile = Pattern.compile("server\\(([a-z0-9_]+)/(dm|tdm)/");
        String str = this.testArgs;
        if (str == null) {
            str = "";
        }
        Matcher matcher = compile.matcher(str);
        if (matcher.find() && GameFiles.isSpArena(matcher.group(1))) {
            return true;
        }
        return SERVER;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String startCoop(JSONObject jSONObject, String str) {
        View view;
        if (this.gameDir == null) {
            return "Сначала установите игру";
        }
        if (this.starting) {
            return "Игра уже запускается";
        }
        if ("gs".equals(jSONObject.optString("mode"))) {
            return "Этот отряд играет с модом, которого нет в «Чистом небе»";
        }
        Bundle bundle = new Bundle();
        bundle.putString("coop_role", "host".equals(jSONObject.optString("role")) ? "host" : "guest");
        bundle.putString("coop_room", jSONObject.optString("id"));
        bundle.putString("coop_key", jSONObject.optString("key"));
        String optString = jSONObject.optString("relay", "stalker-mobile.ru:5450");
        File file = new File(new File(GameFiles.ownDir(this.gameDir), "appdata"), "shop");
        if (ShopApi.devDevice() && !ShopApi.base(file).equals("https://stalker-mobile.ru/api/shop/")) {
            optString = "10.0.2.2:5450";
        }
        bundle.putString("coop_relay", optString);
        bundle.putString("coop_nick", str);
        String optString2 = jSONObject.optString("mode");
        if (CoopApi.mpMode(optString2) != null) {
            bundle.putString("coop_mode", optString2);
        }
        JSONObject optJSONObject = jSONObject.optJSONObject("battle");
        if (optJSONObject != null) {
            String optString3 = optJSONObject.optString("variant");
            if (optString3.matches("[a-z]{3,16}")) {
                bundle.putString("arena_variant", optString3);
            }
            int optInt = optJSONObject.optInt("side");
            if (optInt == 1 || optInt == 2) {
                bundle.putString("arena_side", String.valueOf(optInt));
            }
            JSONObject optJSONObject2 = optJSONObject.optJSONObject("a");
            JSONObject optJSONObject3 = optJSONObject.optJSONObject("b");
            if (optJSONObject2 != null) {
                bundle.putString("arena_t1", optJSONObject2.optString("name"));
                if (optJSONObject2.has("emblem")) {
                    bundle.putString("arena_e1", String.valueOf(optJSONObject2.optInt("emblem")));
                    bundle.putString("arena_c1", String.valueOf(optJSONObject2.optInt("color")));
                }
            }
            if (optJSONObject3 != null) {
                bundle.putString("arena_t2", optJSONObject3.optString("name"));
                if (optJSONObject3.has("emblem")) {
                    bundle.putString("arena_e2", String.valueOf(optJSONObject3.optInt("emblem")));
                    bundle.putString("arena_c2", String.valueOf(optJSONObject3.optInt("color")));
                }
            }
        }
        this.coopExtras = bundle;
        if (this.hubMode) {
            View view2 = this.mpPage;
            if (view2 == null || view2.getVisibility() != 0) {
                View view3 = this.socialPage;
                view = (view3 == null || view3.getVisibility() != 0) ? null : this.socialPage;
            } else {
                view = this.mpPage;
            }
            this.hubBackPage = view;
        }
        showPage(this.mainPage);
        if (this.hubMode) {
            hubLaunchScreen();
        }
        play();
        return null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean showFirstLaunchGuide() {
        boolean isFinishing = isFinishing();
        boolean z = SERVER;
        if (!isFinishing && !isDestroyed() && !this.prefs.getBoolean("setup_guide_seen", SERVER) && !DownloadService.state.running && hasStorage()) {
            AlertDialog alertDialog = this.launchGuide;
            z = true;
            if (alertDialog != null && alertDialog.isShowing()) {
                return true;
            }
            File file = this.gameDir;
            if (file == null) {
                file = GameFiles.storageRoot();
            }
            long usableSpace = file.getUsableSpace();
            String format = usableSpace > 0 ? String.format(new Locale("ru"), " Свободно сейчас %.1f ГБ.", Double.valueOf(usableSpace / 1.073741824E9d)) : "";
            hubWait(null);
            this.launchGuide = dialog().setTitle("Первый запуск · Anomaly").setMessage("1. Папку db можно целиком скопировать из игры на компьютере или скачать. Для игры и кэша нужно около 21 ГБ." + format + "\n\n2. Откройте способы установки или укажите папку с уже скопированной игрой.\n\n3. Вернитесь к кнопке «Играть». Лаунчер проверит файлы и запустит игру.").setPositiveButton("Способы установки", new DialogInterface.OnClickListener() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda93
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i) {
                    LauncherActivity.this.m449xfe20346e(dialogInterface, i);
                }
            }).setNeutralButton("Указать папку", new DialogInterface.OnClickListener() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda94
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i) {
                    LauncherActivity.this.m450x11c807ef(dialogInterface, i);
                }
            }).setNegativeButton("Позже", (DialogInterface.OnClickListener) null).show();
        }
        return z;
    }

    /* renamed from: lambda$showFirstLaunchGuide$85$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m449xfe20346e(DialogInterface dialogInterface, int i) {
        this.prefs.edit().putBoolean("setup_guide_seen", true).apply();
        showPage(this.downloadPage);
    }

    /* renamed from: lambda$showFirstLaunchGuide$86$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m450x11c807ef(DialogInterface dialogInterface, int i) {
        this.prefs.edit().putBoolean("setup_guide_seen", true).apply();
        showPage(this.downloadPage);
        askDir();
    }

    private boolean showLowRamGuide() {
        if (this.coopExtras != null || this.testArgs != null || this.prefs.getBoolean("low_ram_guide_seen", SERVER)) {
            return SERVER;
        }
        AlertDialog alertDialog = this.launchGuide;
        if (alertDialog != null && alertDialog.isShowing()) {
            return true;
        }
        if (!limitedRam()) {
            return SERVER;
        }
        this.launchGuide = dialog().setTitle("Мало оперативной памяти").setMessage(lowRamMessage()).setPositiveButton("Играть", new DialogInterface.OnClickListener() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda58
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                LauncherActivity.this.m451lambda$showLowRamGuide$87$rustalkeranomalyLauncherActivity(dialogInterface, i);
            }
        }).setNegativeButton("Позже", (DialogInterface.OnClickListener) null).show();
        return true;
    }

    /* renamed from: lambda$showLowRamGuide$87$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m451lambda$showLowRamGuide$87$rustalkeranomalyLauncherActivity(DialogInterface dialogInterface, int i) {
        this.prefs.edit().putBoolean("low_ram_guide_seen", true).apply();
        play();
    }

    private boolean limitedRam() {
        long j = GameFiles.totalRam(this);
        if (j <= 0 || j > 4294967296L) {
            return SERVER;
        }
        return true;
    }

    private static String lowRamMessage() {
        return "На этом устройстве Андроид может закрыть игру, особенно после сворачивания. Закройте лишние приложения. Если игра продолжает закрываться, снизьте качество текстур в настройках графики.";
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void play() {
        if (this.starting || this.gameDir == null || isFinishing() || isDestroyed()) {
            return;
        }
        if (this.importingMusic) {
            Lang.toast(this, "Подождите, пока запись добавится в КПК.", 0).show();
            return;
        }
        if (clonerNotice(this.gameDir)) {
            return;
        }
        if (this.coopExtras == null && (firstStartNotice() || showLowRamGuide())) {
            return;
        }
        this.starting = true;
        this.playButton.setEnabled(SERVER);
        this.playButton.setAlpha(0.45f);
        final File file = this.gameDir;
        final int[] renderSize = renderSize();
        this.statusText.setTextColor(CREAM);
        this.statusText.setText("Подготовка…");
        new Thread(new Runnable() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda30
            @Override // java.lang.Runnable
            public final void run() {
                LauncherActivity.this.m425lambda$play$98$rustalkeranomalyLauncherActivity(file, renderSize);
            }
        }, "prepare").start();
    }

    /* renamed from: lambda$play$98$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m425lambda$play$98$rustalkeranomalyLauncherActivity(final File file, final int[] iArr) {
        final boolean[] zArr = {SERVER};
        final String checkMixed = GameFiles.checkMixed(file, zArr);
        int hashCode = (file.getAbsolutePath() + checkMixed).hashCode();
        StringBuilder sb = new StringBuilder("mixed_ok_");
        sb.append(hashCode);
        final String sb2 = sb.toString();
        if (checkMixed != null && (zArr[0] || !this.prefs.getBoolean(sb2, SERVER))) {
            runOnUiThread(new Runnable() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda18
                @Override // java.lang.Runnable
                public final void run() {
                    LauncherActivity.this.m416lambda$play$89$rustalkeranomalyLauncherActivity(zArr, checkMixed, sb2);
                }
            });
            return;
        }
        final String checkArchives = GameFiles.checkArchives(file);
        if (checkArchives != null) {
            runOnUiThread(new Runnable() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda19
                @Override // java.lang.Runnable
                public final void run() {
                    LauncherActivity.this.m417lambda$play$90$rustalkeranomalyLauncherActivity(checkArchives);
                }
            });
            return;
        }
        final List<String> missingArchives = GameFiles.missingArchives(file);
        int hashCode2 = (file.getAbsolutePath() + String.valueOf(missingArchives)).hashCode();
        StringBuilder sb3 = new StringBuilder("lack_ok_");
        sb3.append(hashCode2);
        final String sb4 = sb3.toString();
        if (!missingArchives.isEmpty() && !this.prefs.getBoolean(sb4, SERVER)) {
            runOnUiThread(new Runnable() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda20
                @Override // java.lang.Runnable
                public final void run() {
                    LauncherActivity.this.m420lambda$play$93$rustalkeranomalyLauncherActivity(missingArchives, sb4);
                }
            });
            return;
        }
        boolean isArenaLaunch = isArenaLaunch();
        GameFiles.arenaLaunch = isArenaLaunch;
        try {
            GameFiles.prepare(this, file, iArr[0], iArr[1], new GameFiles.Progress() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda21
                @Override // ru.stalker.anomaly.GameFiles.Progress
                public final void onProgress(String str) {
                    LauncherActivity.this.m422lambda$play$95$rustalkeranomalyLauncherActivity(str);
                }
            });
            if (!isArenaLaunch) {
                shopPacksBeforeStart(file);
            }
            final ModDeps.Result result = isArenaLaunch ? new ModDeps.Result() : ModDeps.fix(this, file);
            final boolean z = !isArenaLaunch && CrashReporter.hasMods(this, file);
            if (!isArenaLaunch) {
                ModTrust.heal(this, file, new ModLibrary(file).root);
            }
            final boolean z2 = !isArenaLaunch && ModTrust.onlyCatalog(this, new ModLibrary(file).root);
            runOnUiThread(new Runnable() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda23
                @Override // java.lang.Runnable
                public final void run() {
                    LauncherActivity.this.m424lambda$play$97$rustalkeranomalyLauncherActivity(result, z, z2, file, iArr);
                }
            });
        } catch (Exception e) {
            runOnUiThread(new Runnable() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda22
                @Override // java.lang.Runnable
                public final void run() {
                    LauncherActivity.this.m423lambda$play$96$rustalkeranomalyLauncherActivity(e);
                }
            });
        }
    }

    /* renamed from: lambda$play$89$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m416lambda$play$89$rustalkeranomalyLauncherActivity(boolean[] zArr, String str, final String str2) {
        this.starting = SERVER;
        refresh();
        this.statusText.setText(zArr[0] ? "Выбрана папка другой игры — запуск отменён" : "В папке игры лишние архивы — запуск отменён");
        this.statusText.setTextColor(WARN);
        startFailToast();
        AlertDialog.Builder positiveButton = dialog().setTitle(zArr[0] ? "Папка другой игры" : "Лишние файлы в папке игры").setMessage(str).setPositiveButton("Понятно", (DialogInterface.OnClickListener) null);
        if (!zArr[0]) {
            positiveButton.setNegativeButton("Запустить всё равно", new DialogInterface.OnClickListener() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda99
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i) {
                    LauncherActivity.this.m415lambda$play$88$rustalkeranomalyLauncherActivity(str2, dialogInterface, i);
                }
            });
        }
        positiveButton.show();
    }

    /* renamed from: lambda$play$88$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m415lambda$play$88$rustalkeranomalyLauncherActivity(String str, DialogInterface dialogInterface, int i) {
        this.prefs.edit().putBoolean(str, true).apply();
        play();
    }

    /* renamed from: lambda$play$90$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m417lambda$play$90$rustalkeranomalyLauncherActivity(String str) {
        this.starting = SERVER;
        refresh();
        this.statusText.setText("Файлы игры повреждены — запуск отменён");
        this.statusText.setTextColor(WARN);
        showText("Файлы игры повреждены", str);
    }

    /* renamed from: lambda$play$93$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m420lambda$play$93$rustalkeranomalyLauncherActivity(List list, final String str) {
        String str2;
        this.starting = SERVER;
        refresh();
        this.statusText.setText("Игра скачана не полностью — запуск отменён");
        this.statusText.setTextColor(WARN);
        startFailToast();
        if (list.size() <= 6) {
            str2 = String.join(", ", list);
        } else {
            str2 = String.join(", ", list.subList(0, 6)) + " и ещё " + (list.size() - 6);
        }
        dialog().setTitle("Игра скачана не полностью").setMessage("Не хватает архивов игры: " + list.size() + " (" + str2 + ").\n\nБез них игра вылетит на первой же карте. «Докачать» продолжит загрузку в эту же папку с места остановки.").setPositiveButton("Докачать", new DialogInterface.OnClickListener() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda3
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                LauncherActivity.this.m418lambda$play$91$rustalkeranomalyLauncherActivity(dialogInterface, i);
            }
        }).setNegativeButton("Запустить всё равно", new DialogInterface.OnClickListener() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda4
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                LauncherActivity.this.m419lambda$play$92$rustalkeranomalyLauncherActivity(str, dialogInterface, i);
            }
        }).show();
    }

    /* renamed from: lambda$play$91$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m418lambda$play$91$rustalkeranomalyLauncherActivity(DialogInterface dialogInterface, int i) {
        showPage(this.downloadPage);
        startDownload();
    }

    /* renamed from: lambda$play$92$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m419lambda$play$92$rustalkeranomalyLauncherActivity(String str, DialogInterface dialogInterface, int i) {
        this.prefs.edit().putBoolean(str, true).apply();
        play();
    }

    /* renamed from: lambda$play$94$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m421lambda$play$94$rustalkeranomalyLauncherActivity(String str) {
        this.statusText.setText(str);
    }

    /* renamed from: lambda$play$95$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m422lambda$play$95$rustalkeranomalyLauncherActivity(final String str) {
        runOnUiThread(new Runnable() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda17
            @Override // java.lang.Runnable
            public final void run() {
                LauncherActivity.this.m421lambda$play$94$rustalkeranomalyLauncherActivity(str);
            }
        });
    }

    /* renamed from: lambda$play$96$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m423lambda$play$96$rustalkeranomalyLauncherActivity(Exception exc) {
        this.statusText.setText("Ошибка подготовки: " + exc.getMessage());
        this.statusText.setTextColor(WARN);
        startFailToast();
        this.starting = SERVER;
        refresh();
    }

    /* renamed from: lambda$play$97$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m424lambda$play$97$rustalkeranomalyLauncherActivity(ModDeps.Result result, boolean z, boolean z2, File file, int[] iArr) {
        if (!result.empty()) {
            Toast.makeText(this, result.text(), 1).show();
        }
        this.statusText.setText("Запуск движка…");
        StringBuilder sb = new StringBuilder("-anomaly -lack_of_shaders -nosplash -force_flushlog");
        if (this.prefs.getBoolean("no_gl_thread", SERVER) || "ayn".equalsIgnoreCase(Build.MANUFACTURER)) {
            sb.append(" -no_gl_thread");
        }
        if (this.prefs.getBoolean("nointro", true)) {
            sb.append(" -nointro");
        }
        if (this.prefs.getBoolean("gl_strict", SERVER)) {
            sb.append(" -gl_strict");
        }
        sb.append(" -sid ");
        sb.append(SocialApi.id(this));
        if (this.prefs.getBoolean("third_person", SERVER)) {
            sb.append(" -third_person");
        }
        if (z) {
            sb.append(" -modded");
        }
        if (z2) {
            sb.append(" -catalog_mods");
        }
        if (this.shopResume) {
            sb.append(" -shop_resume");
        }
        this.shopResume = SERVER;
        Bundle bundle = this.coopExtras;
        if (bundle != null && bundle.getString("coop_role") != null) {
            sb.append(CoopApi.engineArgs(this, this.coopExtras.getString("coop_role"), this.coopExtras.getString("coop_nick"), this.coopExtras.getString("coop_mode")));
        }
        Bundle bundle2 = this.coopExtras;
        if (bundle2 != null && bundle2.getString("arena_variant") != null) {
            sb.append(" -arena_mode:");
            sb.append(this.coopExtras.getString("arena_variant"));
        }
        Bundle bundle3 = this.coopExtras;
        if (bundle3 != null && bundle3.getString("arena_side") != null) {
            sb.append(" -arena_team:");
            sb.append(this.coopExtras.getString("arena_side"));
        }
        if (this.testArgs != null) {
            sb.append(' ');
            sb.append(this.testArgs);
        }
        Intent intent = new Intent(this, (Class<?>) GameActivity.class);
        intent.putExtra("fsltx", new File(GameFiles.ownDir(file), "fsgame.ltx").getAbsolutePath());
        intent.putExtra("ovlm", GameFiles.overlayManifestPath(this, file));
        intent.putExtra("args", sb.toString());
        if (this.coopExtras != null) {
            String[] strArr = {"coop_role", "coop_room", "coop_key", "coop_relay", "coop_nick", "coop_mode", "arena_variant", "arena_side", "arena_t1", "arena_t2", "arena_e1", "arena_c1", "arena_e2", "arena_c2"};
            for (int i = 0; i < 14; i++) {
                String str = strArr[i];
                if (this.coopExtras.getString(str) != null) {
                    intent.putExtra(str, this.coopExtras.getString(str));
                }
            }
            this.coopExtras = null;
        }
        intent.putExtra("look_sens", this.prefs.getInt("look_sens", 100) / 100.0f);
        if (CrashReporter.allowed(this.prefs)) {
            intent.putExtra("install_id", CrashReporter.installId(this.prefs));
        }
        intent.putExtra("btn_scale", this.prefs.getInt("btn_scale", 100) / 100.0f);
        intent.putExtra("btn_alpha", this.prefs.getInt("btn_alpha", 55) / 100.0f);
        intent.putExtra("width", iArr[2] != 0 ? iArr[0] : 0);
        intent.putExtra("height", iArr[2] != 0 ? iArr[1] : 0);
        intent.putExtra("crash_file", GameFiles.crashFile(file).getAbsolutePath());
        intent.putExtra("shop_dir", new File(new File(GameFiles.ownDir(file), "appdata"), "shop").getAbsolutePath());
        String audioDrivers = audioDrivers();
        if (audioDrivers != null) {
            intent.putExtra("audio_drivers", audioDrivers);
        }
        String uiRender = uiRender();
        if (uiRender != null) {
            intent.putExtra("ui_render", uiRender);
        }
        intent.putExtra("gpu", this.prefs.getString("gpu_renderer", ""));
        if (isFinishing() || isDestroyed()) {
            this.starting = SERVER;
            return;
        }
        this.prefs.edit().putLong("launched_at", System.currentTimeMillis()).putString("launched_ver", UpdateChecker.installedVersion(this)).apply();
        Lang.toast(this, "Anomaly загружается 1–3 минуты, первый раз — до 10 минут. Экран может быть тёмным или стоять на месте — это нормально, не закрывайте и не сворачивайте игру.", 1).show();
        this.handedOff = true;
        startActivity(intent);
    }

    private boolean firstStartNotice() {
        String str;
        SharedPreferences sharedPreferences = this.prefs;
        final boolean z = SERVER;
        if (sharedPreferences.getBoolean("menu_seen", SERVER) || this.prefs.getBoolean("first_start_notice", SERVER)) {
            return SERVER;
        }
        String[] list = new File(new File(GameFiles.ownDir(this.gameDir), "appdata"), "savedgames").list();
        if (list != null && list.length > 0) {
            this.prefs.edit().putBoolean("menu_seen", true).apply();
            return SERVER;
        }
        AlertDialog alertDialog = this.launchGuide;
        if (alertDialog != null && alertDialog.isShowing()) {
            return true;
        }
        if (limitedRam() && !this.prefs.getBoolean("low_ram_guide_seen", SERVER)) {
            z = true;
        }
        AlertDialog.Builder title = new AlertDialog.Builder(this).setTitle(Lang.t("Первый запуск"));
        String t = Lang.t("Первый запуск «Аномалии» долгий: игра готовит текстуры и данные уровней — на некоторых телефонах 3–10 минут. Экран в это время может быть тёмным или стоять на месте — это нормально, не закрывайте и не сворачивайте игру. Следующие запуски будут быстрыми.");
        if (z) {
            str = "\n\n" + lowRamMessage();
        } else {
            str = "";
        }
        this.launchGuide = title.setMessage(t + str).setPositiveButton(Lang.t("Понятно, запускать"), new DialogInterface.OnClickListener() { // from class: ru.stalker.anomaly.LauncherActivity$$ExternalSyntheticLambda39
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                LauncherActivity.this.m391lambda$firstStartNotice$99$rustalkeranomalyLauncherActivity(z, dialogInterface, i);
            }
        }).setNegativeButton(Lang.t("Отмена"), (DialogInterface.OnClickListener) null).show();
        return true;
    }

    /* renamed from: lambda$firstStartNotice$99$ru-stalker-anomaly-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m391lambda$firstStartNotice$99$rustalkeranomalyLauncherActivity(boolean z, DialogInterface dialogInterface, int i) {
        SharedPreferences.Editor putBoolean = this.prefs.edit().putBoolean("first_start_notice", true);
        if (z) {
            putBoolean.putBoolean("low_ram_guide_seen", true);
        }
        putBoolean.apply();
        play();
    }

    static String marketedRam(long j) {
        double d = j / 1.073741824E9d;
        double[] dArr = {1.0d, 1.5d, 2.0d, 3.0d, 4.0d, 6.0d, 8.0d, 10.0d, 12.0d, 16.0d, 18.0d, 20.0d, 24.0d, 32.0d, 48.0d, 64.0d};
        for (int i = 0; i < 16; i++) {
            double d2 = dArr[i];
            if (d <= 0.05d + d2) {
                return d2 == Math.floor(d2) ? Long.toString((long) d2) : String.valueOf(d2).replace('.', ',');
            }
        }
        return Long.toString(Math.round(d));
    }
}
