package ru.stalker.cop;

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
import java.util.HashSet;
import java.util.List;
import java.util.Locale;
import java.util.Set;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.function.BooleanSupplier;
import java.util.function.Consumer;
import java.util.function.IntConsumer;
import org.json.JSONArray;
import org.json.JSONObject;
import ru.stalker.cop.Broadcasts;
import ru.stalker.cop.CloudSaves;
import ru.stalker.cop.CopHome;
import ru.stalker.cop.CopWidgets;
import ru.stalker.cop.CrashReporter;
import ru.stalker.cop.DownloadService;
import ru.stalker.cop.GameDownload;
import ru.stalker.cop.GameFiles;
import ru.stalker.cop.GoogleAuth;
import ru.stalker.cop.LauncherActivity;
import ru.stalker.cop.ModsPage;
import ru.stalker.cop.MpLobby;
import ru.stalker.cop.Presence;
import ru.stalker.cop.SettingsPage;
import ru.stalker.cop.ShopApi;
import ru.stalker.cop.ShopPacks;
import ru.stalker.cop.ShopPage;
import ru.stalker.cop.SocialPage;
import ru.stalker.cop.SocialViews;
import ru.stalker.cop.UpdateChecker;
import ru.stalker.cop.ZoneBackdrop;
import ru.stalker.hub.App;
import ru.stalker.hub.Skin;

/* loaded from: classes.dex */
public class LauncherActivity extends Activity {
    private static final int ACCENT = -2082512;
    private static final int CREAM = -1252408;
    private static final int DIM = -6646140;
    private static final int INK = -15066604;
    static final boolean NET = true;
    static final String PREFS = "launcher_cop";
    private static final String PREF_DIR_NONE = "dir_none_at";
    static final boolean REPORTS = true;
    private static final int REQ_MOD_ZIP = 4713;
    private static final int REQ_PICK_IMAGE = 4711;
    private static final int REQ_SAVES = 4712;
    static final boolean SERVER = false;
    static final boolean SHOP = true;
    static final boolean SOCIAL = true;
    private static final int TEXT = -1514280;
    static final String TG_CHANNEL_URL = "https://t.me/stalker_mobile_official";
    static final String VK_URL = "https://vk.ru/club242532755";
    private static final int WARN = -26006;
    private Bitmap amberBmp;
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
    private TextView dlFound;
    private TextView dlHelp;
    private TextView dlStatus;
    private boolean dlWasRunning;
    private CopWidgets.DonateBadge donateBadge;
    private View downloadPage;
    private int fileCheckNumber;
    private boolean forceUpdateDialog;
    private File foundDir;
    private boolean fullerSearched;
    private File gameDir;
    private boolean handedOff;
    private int helpTries;
    private CopHome.Hud home;
    private boolean hubArmed;
    private boolean hubAskedStorage;
    private View hubBackPage;
    private boolean hubMode;
    private String hubPendingPage;
    private TextView hubStatus;
    private String hubSub;
    private boolean hubWatching;
    private boolean importingMod;
    private TextView infoText;
    private UpdateChecker.Info lastUpdate;
    private AlertDialog launchGuide;
    private EditText linkEdit;
    private View mainExtras;
    private View mainPage;
    private long me404At;
    private Bitmap metalBmp;
    private View modsPage;
    private ModsPage modsUi;
    private View mpPage;
    private MpLobby mpUi;
    private OnlineBadge onlineBadge;
    private CopHome.Hud pda;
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
    static final String[] OTHER_PORT_FILES = {"scripts/arm.script", "scripts/libcallbacks.script", "scripts/radial_quickslots_core.script", "scripts/radial_quickslots_mcm.script", "shaders/gl/accum_volumetric_sun_normal.ps", "shaders/gl/fsr_easu.ps", "shaders/gl/fsr_rcas.ps", "shaders/gl/fsr_sgsr.ps", "shaders/gl/sgsr2_upscale.ps", "shaders/gl/sgsr2_convert.ps", "shaders/gl/shared/fsr", "configs/ui/ui_radial_menu.xml", "configs/ui/ui_radial_menu_16.xml", "configs/ui/textures_descr/ui_rq_slot_icons.xml", "configs/ui/textures_descr/ui_arm_gui.xml", "configs/ui/textures_descr/ui_touch.xml", "textures/ui/touch", "textures/ui/rq_slot_icons.dds", "textures/ui/arm_radial_menu.dds"};
    private static final Set<String> levelsChecked = new HashSet();
    private final TextView[] menuTiles = new TextView[4];
    private final Handler ticker = new Handler(Looper.getMainLooper());
    private final Runnable poll = new Runnable() { // from class: ru.stalker.cop.LauncherActivity.1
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
        super.onActivityResult(i, i2, intent);
        if (i == REQ_MOD_ZIP) {
            if (i2 != -1 || intent == null || intent.getData() == null) {
                return;
            }
            installModZip(intent.getData());
            return;
        }
        if (i == REQ_PICK_IMAGE && (consumer = this.pickCb) != null) {
            Uri uri = null;
            this.pickCb = null;
            if (i2 == -1 && intent != null) {
                uri = intent.getData();
            }
            consumer.accept(uri);
        }
        if (i == REQ_SAVES) {
            if (i2 == -1 && intent != null && intent.getStringExtra("load") != null && this.gameDir != null) {
                this.hubArmed = SERVER;
                this.testArgs = "-start server(" + intent.getStringExtra("load") + "/single/alife/load) client(localhost)";
                play();
                return;
            }
            if (this.hubMode) {
                finish();
            }
        }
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
                    App.common().edit().putString("hub_game", "cop").apply();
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
        this.prefs = getSharedPreferences(PREFS, 4);
        CloudSaves.attach(this, new CloudSaves.Dialogs() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda67
            @Override // ru.stalker.cop.CloudSaves.Dialogs
            public final void show(String str, CharSequence charSequence, String str2, Runnable runnable, String str3, Runnable runnable2, String str4) {
                LauncherActivity.this.m2303lambda$onCreate$0$rustalkercopLauncherActivity(str, charSequence, str2, runnable, str3, runnable2, str4);
            }
        }, new BooleanSupplier() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda68
            @Override // java.util.function.BooleanSupplier
            public final boolean getAsBoolean() {
                boolean gameProcessAlive;
                gameProcessAlive = LauncherActivity.this.gameProcessAlive();
                return gameProcessAlive;
            }
        });
        GameFiles.migrateFpsUnlimited(this.prefs);
        GameFiles.migrateGlStrictOff(this.prefs);
        restoreOwnGunslinger();
        GameFiles.gunslingerChosen = this.prefs.getBoolean("gunslinger_mode", SERVER);
        CocFiles.chosen = this.prefs.getBoolean("coc_mode", SERVER);
        setContentView(buildUi());
        hideBars();
        CrashReporter.flushPending(this);
        new Thread(new Runnable() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda69
            @Override // java.lang.Runnable
            public final void run() {
                LauncherActivity.this.m2304lambda$onCreate$1$rustalkercopLauncherActivity();
            }
        }, "gpu-probe").start();
        if (CrashReporter.consentAsked(this.prefs)) {
            this.mainPage.post(new Runnable() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda71
                @Override // java.lang.Runnable
                public final void run() {
                    LauncherActivity.this.askNotificationsOnce();
                }
            });
        } else {
            this.mainPage.post(new Runnable() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda70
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

    /* renamed from: lambda$onCreate$0$ru-stalker-cop-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m2303lambda$onCreate$0$rustalkercopLauncherActivity(String str, CharSequence charSequence, String str2, Runnable runnable, String str3, Runnable runnable2, String str4) {
        CopHome.dialog(this, str, charSequence, str2, runnable, str3, runnable2, str4);
    }

    /* renamed from: lambda$onCreate$1$ru-stalker-cop-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m2304lambda$onCreate$1$rustalkercopLauncherActivity() {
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
                startForegroundService(new Intent(this, (Class<?>) DownloadService.class).setAction("ru.stalker.cop.download.START").putExtra("link", stringExtra).putExtra("dir", canonicalFile.getAbsolutePath()));
                Log.i("StalkerDownload", "test download to " + String.valueOf(canonicalFile));
            }
        } catch (IOException unused) {
        }
    }

    @Override // android.app.Activity
    protected void onNewIntent(Intent intent) {
        super.onNewIntent(intent);
        if (intent != null && intent.getIntExtra("help_id", 0) > 0) {
            int intExtra = intent.getIntExtra("help_id", 0);
            intent.removeExtra("help_id");
            answerHelp(intExtra);
            return;
        }
        if (intent != null && intent.getStringExtra("help_room") != null) {
            final String stringExtra = intent.getStringExtra("help_room");
            intent.removeExtra("help_room");
            this.autoplay = SERVER;
            this.coopExtras = null;
            this.testArgs = null;
            getWindow().getDecorView().postDelayed(new Runnable() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda101
                @Override // java.lang.Runnable
                public final void run() {
                    LauncherActivity.this.m2305lambda$onNewIntent$2$rustalkercopLauncherActivity(stringExtra);
                }
            }, 900L);
            return;
        }
        if (intent != null && intent.getStringExtra("coop_ended") != null) {
            final String stringExtra2 = intent.getStringExtra("coop_ended");
            intent.removeExtra("coop_ended");
            getWindow().getDecorView().postDelayed(new Runnable() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda102
                @Override // java.lang.Runnable
                public final void run() {
                    LauncherActivity.this.m2306lambda$onNewIntent$3$rustalkercopLauncherActivity(stringExtra2);
                }
            }, 600L);
        } else {
            startTestDownload(intent);
            if (intent != null && intent.getBooleanExtra("show_update", SERVER)) {
                this.forceUpdateDialog = true;
            } else {
                resumeRunningGame();
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* renamed from: onUpdateInfo, reason: merged with bridge method [inline-methods] */
    public void m2312lambda$onResume$16$rustalkercopLauncherActivity(UpdateChecker.Info info) {
        if (isFinishing() || info == null) {
            return;
        }
        this.lastUpdate = info;
        CopHome.Hud hud = this.home;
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
                this.bannerLine.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda61
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        LauncherActivity.this.m2300lambda$onBroadcasts$4$rustalkercopLauncherActivity(item, view);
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
        new Thread(new Runnable() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda62
            @Override // java.lang.Runnable
            public final void run() {
                LauncherActivity.this.m2302lambda$onBroadcasts$6$rustalkercopLauncherActivity(applicationContext, arrayList, z);
            }
        }, "broadcast-notify").start();
    }

    /* renamed from: lambda$onBroadcasts$4$ru-stalker-cop-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m2300lambda$onBroadcasts$4$rustalkercopLauncherActivity(Broadcasts.Item item, View view) {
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

    /* renamed from: lambda$onBroadcasts$6$ru-stalker-cop-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m2302lambda$onBroadcasts$6$rustalkercopLauncherActivity(Context context, List list, boolean z) {
        final List<Broadcasts.Item> notifyItems = Broadcasts.notifyItems(context, list);
        if (notifyItems.isEmpty() || z) {
            return;
        }
        runOnUiThread(new Runnable() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda90
            @Override // java.lang.Runnable
            public final void run() {
                LauncherActivity.this.m2301lambda$onBroadcasts$5$rustalkercopLauncherActivity(notifyItems);
            }
        });
    }

    /* renamed from: lambda$onBroadcasts$5$ru-stalker-cop-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m2301lambda$onBroadcasts$5$rustalkercopLauncherActivity(List list) {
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
            view.setPositiveButton("Закрыть", new DialogInterface.OnClickListener() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda10
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i) {
                    LauncherActivity.this.m2338lambda$showBroadcastDialog$7$rustalkercopLauncherActivity(item, dialogInterface, i);
                }
            });
        } else {
            for (int i = 0; i < list.size(); i++) {
                final Broadcasts.Button button = list.get(i);
                DialogInterface.OnClickListener onClickListener = new DialogInterface.OnClickListener() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda11
                    @Override // android.content.DialogInterface.OnClickListener
                    public final void onClick(DialogInterface dialogInterface, int i2) {
                        LauncherActivity.this.m2339lambda$showBroadcastDialog$8$rustalkercopLauncherActivity(button, item, dialogInterface, i2);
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

    /* renamed from: lambda$showBroadcastDialog$7$ru-stalker-cop-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m2338lambda$showBroadcastDialog$7$rustalkercopLauncherActivity(Broadcasts.Item item, DialogInterface dialogInterface, int i) {
        Broadcasts.markClicked(this, item, SERVER);
    }

    /* renamed from: lambda$showBroadcastDialog$8$ru-stalker-cop-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m2339lambda$showBroadcastDialog$8$rustalkercopLauncherActivity(Broadcasts.Button button, Broadcasts.Item item, DialogInterface dialogInterface, int i) {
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
        CopHome.dialog(this, "Доступна версия " + info.version, "Установлена " + installedVersion + ", вышла " + str + format + ".\n\n" + releaseNotes + "\n\nУстановите поверх текущей версии — настройки, раскладка и сохранения останутся.", "Скачать", new Runnable() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda59
            @Override // java.lang.Runnable
            public final void run() {
                LauncherActivity.this.m2349lambda$showUpdateDialog$9$rustalkercopLauncherActivity(info);
            }
        }, "Телеграм", new Runnable() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda60
            @Override // java.lang.Runnable
            public final void run() {
                LauncherActivity.this.m2348lambda$showUpdateDialog$10$rustalkercopLauncherActivity();
            }
        }, "Позже");
    }

    /* renamed from: lambda$showUpdateDialog$9$ru-stalker-cop-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m2349lambda$showUpdateDialog$9$rustalkercopLauncherActivity(UpdateChecker.Info info) {
        openUrl(info.downloadUrl());
    }

    /* renamed from: lambda$showUpdateDialog$10$ru-stalker-cop-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m2348lambda$showUpdateDialog$10$rustalkercopLauncherActivity() {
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
            if ((getPackageName() + ":game_cop").equals(runningAppProcessInfo.processName)) {
                startActivity(new Intent(this, (Class<?>) GameActivity.class).addFlags(131072));
                return;
            }
        }
    }

    @Override // android.app.Activity
    protected void onResume() {
        super.onResume();
        View view = this.mainPage;
        if (view != null && view.getVisibility() == 0) {
            checkShopPacks();
        }
        this.prefs = getSharedPreferences(PREFS, 4);
        UpdateChecker.schedule(this);
        hideBars();
        if (this.handedOff) {
            this.handedOff = SERVER;
            this.starting = SERVER;
            restoreOwnGunslinger();
            this.statusText.setText("");
            this.statusText.setTextColor(CREAM);
            hubReturn();
        }
        if (getIntent() != null && getIntent().getStringExtra("help_room") != null) {
            final String stringExtra = getIntent().getStringExtra("help_room");
            getIntent().removeExtra("help_room");
            this.autoplay = SERVER;
            this.coopExtras = null;
            this.testArgs = null;
            getWindow().getDecorView().postDelayed(new Runnable() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda45
                @Override // java.lang.Runnable
                public final void run() {
                    LauncherActivity.this.m2307lambda$onResume$11$rustalkercopLauncherActivity(stringExtra);
                }
            }, 900L);
        }
        if (getIntent() != null && getIntent().getStringExtra("coop_ended") != null) {
            final String stringExtra2 = getIntent().getStringExtra("coop_ended");
            getIntent().removeExtra("coop_ended");
            getWindow().getDecorView().postDelayed(new Runnable() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda46
                @Override // java.lang.Runnable
                public final void run() {
                    LauncherActivity.this.m2308lambda$onResume$12$rustalkercopLauncherActivity(stringExtra2);
                }
            }, 600L);
        }
        if (getIntent() != null && getIntent().getBooleanExtra("dogon_topup", SERVER)) {
            getIntent().removeExtra("dogon_topup");
            new Handler(Looper.getMainLooper()).postDelayed(new Runnable() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda47
                @Override // java.lang.Runnable
                public final void run() {
                    LauncherActivity.this.m2309lambda$onResume$13$rustalkercopLauncherActivity();
                }
            }, 700L);
        }
        if (getIntent() != null && getIntent().getBooleanExtra("open_shop", SERVER) && ShopApi.devDevice()) {
            getIntent().removeExtra("open_shop");
            new Handler(Looper.getMainLooper()).postDelayed(new Runnable() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda48
                @Override // java.lang.Runnable
                public final void run() {
                    LauncherActivity.this.m2310lambda$onResume$14$rustalkercopLauncherActivity();
                }
            }, 600L);
        }
        if (!this.hubMode && this.prefs.getBoolean("moved_to_unified", SERVER) && !this.prefs.getBoolean("moved_notice_shown", SERVER)) {
            this.prefs.edit().putBoolean("moved_notice_shown", true).apply();
            getWindow().getDecorView().post(new Runnable() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda49
                @Override // java.lang.Runnable
                public final void run() {
                    LauncherActivity.this.showMovedNotice();
                }
            });
        }
        if (this.hubMode && getIntent().getStringExtra("page") != null) {
            final String stringExtra3 = getIntent().getStringExtra("page");
            getIntent().removeExtra("page");
            this.hubSub = getIntent().getStringExtra("sub");
            getIntent().removeExtra("sub");
            View view2 = this.mainPage;
            if (view2 != null) {
                view2.setAlpha(0.0f);
            }
            getWindow().getDecorView().post(new Runnable() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda50
                @Override // java.lang.Runnable
                public final void run() {
                    LauncherActivity.this.m2311lambda$onResume$15$rustalkercopLauncherActivity(stringExtra3);
                }
            });
        }
        if (getIntent() != null && getIntent().getIntExtra("help_id", 0) > 0) {
            int intExtra = getIntent().getIntExtra("help_id", 0);
            getIntent().removeExtra("help_id");
            answerHelp(intExtra);
        }
        if (getIntent() != null && getIntent().getBooleanExtra("autoplay", SERVER) && !this.autoplayIntentUsed) {
            getIntent().removeExtra("autoplay");
            this.autoplayIntentUsed = true;
            this.autoplay = true;
            this.testArgs = ShopApi.devDevice() ? getIntent().getStringExtra("args_extra") : null;
            this.coopExtras = getIntent().getStringExtra("coop_role") == null ? null : new Bundle(getIntent().getExtras());
            String stringExtra4 = getIntent().getStringExtra("coop_social");
            if (stringExtra4 != null && ShopApi.devDevice()) {
                getIntent().removeExtra("coop_social");
                this.autoplay = SERVER;
                coopSocialTest(stringExtra4, getIntent().getStringExtra("coop_nick"));
            }
            if (getIntent().hasExtra("gunslinger")) {
                GameFiles.gunslingerChosen = getIntent().getBooleanExtra("gunslinger", SERVER);
                if (GameFiles.gunslingerChosen) {
                    CocFiles.choose(this.prefs, SERVER);
                }
                this.prefs.edit().putBoolean("gunslinger_mode", GameFiles.gunslingerChosen).apply();
            }
            if (getIntent().hasExtra("coc")) {
                CocFiles.choose(this.prefs, getIntent().getBooleanExtra("coc", SERVER));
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
        UpdateChecker.checkAsync(this, new UpdateChecker.Result() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda51
            @Override // ru.stalker.cop.UpdateChecker.Result
            public final void done(UpdateChecker.Info info) {
                LauncherActivity.this.m2312lambda$onResume$16$rustalkercopLauncherActivity(info);
            }
        });
        this.ticker.removeCallbacks(this.poll);
        this.ticker.post(this.poll);
        this.ticker.removeCallbacks(this.onlinePoll);
        this.ticker.post(this.onlinePoll);
        if (this.shopUi != null && this.shopPage.getVisibility() == 0) {
            this.shopUi.onResume();
        }
        View view3 = this.mainPage;
        if (view3 != null && view3.getVisibility() == 0) {
            refreshShopTile();
        }
        if (this.socialUi != null) {
            SocialApi.init(this, socialHostDir());
            if (this.gameDir != null && SocialApi.statsFile == null) {
                SocialApi.statsFile = new File(new File(GameFiles.appdata(this.gameDir), "shop"), "stats.json");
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
        RemoteConfig.refreshAsync(this, new Runnable() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda52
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

    /* renamed from: lambda$onResume$13$ru-stalker-cop-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m2309lambda$onResume$13$rustalkercopLauncherActivity() {
        View view = this.shopPage;
        if (view == null || this.shopUi == null || this.starting) {
            return;
        }
        showPage(view);
        this.shopUi.showDogonTopup();
    }

    /* renamed from: lambda$onResume$14$ru-stalker-cop-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m2310lambda$onResume$14$rustalkercopLauncherActivity() {
        View view = this.shopPage;
        if (view != null) {
            showPage(view);
        }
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
        return new File(GameFiles.appdata(this.gameDir), "shop");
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
        if (isFinishing() || isDestroyed()) {
            return;
        }
        final Intent launchIntentForPackage = getPackageManager().getLaunchIntentForPackage("ru.stalker.soc");
        AlertDialog.Builder negativeButton = dialog().setTitle("Всё перешло в «S.T.A.L.K.E.R»").setMessage("Папка игры, раскладка кнопок, управление и настройки перенесены в общий лаунчер «S.T.A.L.K.E.R» — в нём все четыре игры, магазин, сообщество и сетевая игра. Кошелёк и жетоны общие. Этот лаунчер можно удалить.").setNegativeButton("Позже", (DialogInterface.OnClickListener) null);
        if (launchIntentForPackage != null) {
            negativeButton.setPositiveButton("Открыть", new DialogInterface.OnClickListener() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda58
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i) {
                    LauncherActivity.this.m2344lambda$showMovedNotice$17$rustalkercopLauncherActivity(launchIntentForPackage, dialogInterface, i);
                }
            });
        }
        negativeButton.show();
    }

    /* renamed from: lambda$showMovedNotice$17$ru-stalker-cop-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m2344lambda$showMovedNotice$17$rustalkercopLauncherActivity(Intent intent, DialogInterface dialogInterface, int i) {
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
        this.statusText.addTextChangedListener(new TextWatcher() { // from class: ru.stalker.cop.LauncherActivity.2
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
    /* renamed from: openHubPage, reason: merged with bridge method [inline-methods] */
    public void m2311lambda$onResume$15$rustalkercopLauncherActivity(String str) {
        SocialPage socialPage;
        ShopPage shopPage;
        if (isFinishing() || isDestroyed()) {
            return;
        }
        boolean z = (getIntent().getBooleanExtra("no_dir", SERVER) && !str.equals("shop")) || str.equals("download") || str.equals("controls") || str.equals("gamepad") || str.equals("buttons") || str.equals("aim") || str.equals("google");
        if (this.gameDir == null && this.dirSearching && !z) {
            this.hubPendingPage = str;
            hubWait("Ищем папку игры…");
            return;
        }
        hubWait(null);
        str.hashCode();
        switch (str) {
            case "donate":
                this.hubArmed = true;
                startActivity(DonateActivity.intent(this, this.gameDir != null ? new File(GameFiles.appdata(this.gameDir), "shop") : null));
                return;
            case "social":
                if (this.socialPage != null) {
                    String str2 = this.hubSub;
                    if (str2 != null && (socialPage = this.socialUi) != null) {
                        socialPage.openSection(str2);
                    }
                    showPage(this.socialPage);
                    return;
                }
                break;
            case "controls":
                this.hubArmed = true;
                startActivity(new Intent(this, (Class<?>) ControlsActivity.class));
                return;
            case "gamepad":
                this.hubArmed = true;
                startActivity(new Intent(this, (Class<?>) GamepadActivity.class));
                return;
            case "mp":
                View view = this.mpPage;
                if (view != null && this.mpUi != null) {
                    showPage(view);
                    String str3 = this.hubSub;
                    if (str3 != null) {
                        this.mpUi.openSection(str3);
                        return;
                    }
                    return;
                }
                break;
            case "aim":
                this.hubArmed = true;
                startActivity(new Intent(this, (Class<?>) ControlsActivity.class).putExtra("tab", 1));
                return;
            case "log":
                this.hubArmed = true;
                showLog();
                return;
            case "mods":
                View view2 = this.modsPage;
                if (view2 != null) {
                    showPage(view2);
                    return;
                }
                break;
            case "shop":
                showPage(this.shopPage);
                String str4 = this.hubSub;
                if (str4 == null || (shopPage = this.shopUi) == null) {
                    return;
                }
                shopPage.openSection(str4);
                return;
            case "saves":
                File file = this.gameDir;
                if (file != null) {
                    this.hubArmed = SERVER;
                    startActivityForResult(SavesActivity.intent(this, file), REQ_SAVES);
                    return;
                }
                break;
            case "buttons":
                this.hubArmed = true;
                startActivity(new Intent(this, (Class<?>) ControlsActivity.class).putExtra("sheet", true));
                return;
            case "download":
                showPage(this.downloadPage);
                return;
            case "settings":
                showPage(this.settingsPage);
                return;
        }
        Toast.makeText(this, this.gameDir == null ? "Сначала найдите или скачайте игру — «ИГРАТЬ»" : "Сейчас недоступно", 1).show();
        finish();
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
        this.shopUi.setGift(str2, new ShopPage.GiftSender() { // from class: ru.stalker.cop.LauncherActivity.3
            @Override // ru.stalker.cop.ShopPage.GiftSender
            public void pick(ShopPage.GiftItem giftItem) {
                LauncherActivity.this.shopUi.setGift(null, null);
                LauncherActivity.this.socialUi.giftPicked(giftItem);
                LauncherActivity launcherActivity = LauncherActivity.this;
                launcherActivity.showPage(launcherActivity.socialPage);
            }

            @Override // ru.stalker.cop.ShopPage.GiftSender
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
        long j = this.prefs.getLong("launched_at", 0L);
        if (j == 0 || this.gameDir == null || gameProcessAlive()) {
            return;
        }
        this.prefs.edit().remove("launched_at").apply();
        String tracedNote = GameFiles.tracedNote(this.gameDir, j);
        String lastFailure = GameFiles.lastFailure(this.gameDir, j);
        boolean hungAtFirstMenu = hungAtFirstMenu(GameFiles.lastLog(this.gameDir), j);
        boolean z = SERVER;
        if (hungAtFirstMenu && !this.prefs.getBoolean("no_gl_thread", SERVER)) {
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
            showText("Игру остановила другая программа", GameFiles.tracedExplanation(tracedNote), CrashReporter.allowed(this.prefs) ? null : new LauncherActivity$$ExternalSyntheticLambda28(this));
            return;
        }
        if (lastFailure == null) {
            if (checkOtherPort(this.gameDir)) {
                return;
            }
            checkGameLanguage(this.gameDir);
            return;
        }
        if (isHwuiCrash(lastFailure) && !"sw".equals(uiRender())) {
            this.prefs.edit().putString("ui_render", "sw").putInt("ui_render_ver", versionCode()).apply();
            lastFailure = "Игра вылетела в системной отрисовке интерфейса (драйвер видеочипа). Следующий запуск будет с упрощённой отрисовкой кнопок — просто нажмите «Играть» ещё раз.\n\n" + lastFailure;
        } else if (isAudioCrash(lastFailure)) {
            int min = Math.min(2, audioFallback() + 1);
            this.prefs.edit().putInt("audio_fallback", min).putString("audio_fallback_drivers", lastFailure.contains("libwilhelm") ? "oboe,null" : "opensl,null").putInt("audio_fallback_ver", versionCode()).apply();
            if (min == 1) {
                str = "Игра вылетела в звуковой системе телефона. Следующий запуск пойдёт через запасной способ вывода звука — просто нажмите «Играть» ещё раз.\n\n";
            } else {
                str = "Звуковая система телефона снова уронила игру. Следующий запуск будет без звука, зато игра запустится. С новой версией лаунчера звук попробуется снова.\n\n";
            }
            lastFailure = str + lastFailure;
        } else if (lastFailure.contains("render_r1") && "renderer_r1".equals(GameSettings.current(this, this.gameDir, "renderer", ""))) {
            HashMap hashMap = new HashMap();
            hashMap.put("renderer", "renderer_r3");
            GameSettings.set(this, this.gameDir, hashMap);
            lastFailure = "Игра вылетела в статическом освещении. Следующий запуск будет с динамическим — просто нажмите «Играть» ещё раз. Вернуть статическое: Настройки → Свет и тени → Освещение.\n\n" + lastFailure;
        } else if (lastFailure.contains("No space left on device") || lastFailure.contains("ENOSPC")) {
            lastFailure = "На устройстве кончилось место: игра не смогла записать файл (сохранение, кэш шейдеров или журнал). Сейчас свободно " + (this.gameDir.getUsableSpace() >> 20) + " МБ. Освободите хотя бы 1–2 ГБ — удалите ненужные фото, видео или приложения — и нажмите «Играть» ещё раз.\n\n" + lastFailure;
        } else if (lastFailure.contains("scopedStorage") || lastFailure.contains("/Android/obb/") || lastFailure.contains("\\Android\\obb\\")) {
            lastFailure = "Похоже, лаунчер запущен внутри программы-клонировщика («двойные приложения», «второе пространство»). В ней у игры своя закрытая папка, и файлы игры не находятся. Установите лаунчер обычным способом и запускайте его с рабочего стола.\n\n" + lastFailure;
        } else if (lastFailure.contains("Main menu was not created")) {
            lastFailure = "Главное меню не открылось: его скрипт из мода упал с ошибкой. Уберите или обновите мод, который меняет меню, и нажмите «Играть» ещё раз. Какой файл мода сломан — видно в журнале игры.\n\n" + lastFailure;
        } else if (lastFailure.contains("doesn't correspond to the spawn")) {
            lastFailure = "Это сохранение сделано с другим набором модов или другими файлами игры, с нынешними оно не загружается. Загрузите другое сохранение или начните новую игру. Если ставили или убирали моды — верните тот набор, с которым сохранялись.\n\n" + lastFailure;
        } else if (lastFailure.contains("GpuMemory")) {
            lastFailure = "Система телефона закрыла игру: она заняла больше видеопамяти, чем телефон разрешает одному приложению.\n\nЧто сделать: в «Графике» снизьте качество текстур и дальность прорисовки, уберите тяжёлые моды текстур и нажмите «Играть» ещё раз.\n\n" + lastFailure;
        } else if (lastFailure.contains("Out of memory: can't allocate")) {
            lastFailure = "Игре не хватило памяти телефона. Чаще всего так бывает с тяжёлыми модами или когда качество текстур выше, чем тянет телефон.\n\nЧто сделать: закройте другие приложения, в «Графике» снизьте качество текстур и разрешение, уберите тяжёлые моды и запустите снова.\n\n" + lastFailure;
        } else if (isGameDataError(lastFailure)) {
            lastFailure = "Похоже, дело в файлах игры, а не в приложении: в копии нет нужного раздела или файла либо файл испорчен. Так бывает с модами, «сборками» из интернета и неполными копиями.\n\nЧто сделать: уберите моды, возьмите свою чистую копию игры версии 1.6.02 и скопируйте заново папки resources, levels, localization и patches. Если копия точно чистая — пришлите этот текст.\n\n" + lastFailure;
        }
        this.statusText.setText("Прошлый запуск завершился с ошибкой");
        this.statusText.setTextColor(WARN);
        showText("Игра вылетела", lastFailure, CrashReporter.allowed(this.prefs) ? null : new LauncherActivity$$ExternalSyntheticLambda28(this));
    }

    private boolean checkOtherPort(final File file) {
        final File file2 = new File(file, "gamedata");
        if (!new File(file2, "scripts/radial_quickslots_core.script").isFile() || !new File(file2, "scripts/arm.script").isFile()) {
            return SERVER;
        }
        String str = "other_port_asked_" + file.getAbsolutePath().hashCode();
        if (this.prefs.getBoolean(str, SERVER)) {
            return SERVER;
        }
        this.prefs.edit().putBoolean(str, true).apply();
        dialog().setTitle("В папке игры файлы другого порта").setMessage("В gamedata остались файлы другого порта «Зова» (его сценарии, кнопки и шейдеры). Игра их загружает: поэтому она считается игрой с модами и не идёт в рейтинг, а чужие шейдеры могут портить картинку.\n\nУбрать их? Файлы не удалятся — переедут в папку «gamedata_другой_порт» рядом с игрой. Ваши моды и сохранения не тронем.").setPositiveButton("Убрать", new DialogInterface.OnClickListener() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda14
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                LauncherActivity.this.m2279lambda$checkOtherPort$20$rustalkercopLauncherActivity(file, file2, dialogInterface, i);
            }
        }).setNegativeButton("Оставить", (DialogInterface.OnClickListener) null).show();
        return true;
    }

    /* renamed from: lambda$checkOtherPort$20$ru-stalker-cop-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m2279lambda$checkOtherPort$20$rustalkercopLauncherActivity(final File file, final File file2, DialogInterface dialogInterface, int i) {
        new Thread(new Runnable() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda44
            @Override // java.lang.Runnable
            public final void run() {
                LauncherActivity.this.m2278lambda$checkOtherPort$19$rustalkercopLauncherActivity(file, file2);
            }
        }).start();
    }

    /* renamed from: lambda$checkOtherPort$19$ru-stalker-cop-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m2278lambda$checkOtherPort$19$rustalkercopLauncherActivity(File file, File file2) {
        File file3 = new File(file, "gamedata_другой_порт");
        final int i = 0;
        for (String str : OTHER_PORT_FILES) {
            File file4 = new File(file2, str);
            if (file4.exists()) {
                File file5 = new File(file3, str);
                File parentFile = file5.getParentFile();
                if (parentFile != null) {
                    parentFile.mkdirs();
                }
                if (file4.renameTo(file5)) {
                    i++;
                }
            }
        }
        runOnUiThread(new Runnable() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda25
            @Override // java.lang.Runnable
            public final void run() {
                LauncherActivity.this.m2277lambda$checkOtherPort$18$rustalkercopLauncherActivity(i);
            }
        });
    }

    /* renamed from: lambda$checkOtherPort$18$ru-stalker-cop-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m2277lambda$checkOtherPort$18$rustalkercopLauncherActivity(int i) {
        Toast.makeText(this, i > 0 ? "Файлы другого порта убраны в «gamedata_другой_порт»" : "Не удалось перенести файлы", 1).show();
    }

    /* JADX WARN: Code restructure failed: missing block: B:17:0x0030, code lost:
    
        r0 = r3.indexOf("language [", r5);
     */
    /* JADX WARN: Code restructure failed: missing block: B:18:0x0036, code lost:
    
        if (r0 >= 0) goto L17;
     */
    /* JADX WARN: Code restructure failed: missing block: B:19:0x0038, code lost:
    
        r5 = -1;
     */
    /* JADX WARN: Code restructure failed: missing block: B:20:0x0040, code lost:
    
        if (r0 < 0) goto L28;
     */
    /* JADX WARN: Code restructure failed: missing block: B:21:0x0042, code lost:
    
        if (r5 <= r0) goto L28;
     */
    /* JADX WARN: Code restructure failed: missing block: B:22:0x0044, code lost:
    
        r0 = r3.substring(r0 + 10, r5).trim().toLowerCase(java.util.Locale.ROOT);
     */
    /* JADX WARN: Code restructure failed: missing block: B:39:0x003a, code lost:
    
        r5 = r3.indexOf(93, r0);
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private boolean checkGameLanguage(java.io.File r7) {
        /*
            r6 = this;
            java.io.File r0 = ru.stalker.cop.GameFiles.lastLog(r7)
            r1 = 0
            if (r0 != 0) goto L8
            return r1
        L8:
            java.io.BufferedReader r2 = new java.io.BufferedReader     // Catch: java.lang.Exception -> Ldc
            java.io.InputStreamReader r3 = new java.io.InputStreamReader     // Catch: java.lang.Exception -> Ldc
            java.io.FileInputStream r4 = new java.io.FileInputStream     // Catch: java.lang.Exception -> Ldc
            r4.<init>(r0)     // Catch: java.lang.Exception -> Ldc
            java.lang.String r0 = "UTF-8"
            r3.<init>(r4, r0)     // Catch: java.lang.Exception -> Ldc
            r2.<init>(r3)     // Catch: java.lang.Exception -> Ldc
            r0 = r1
        L1a:
            r3 = 3000(0xbb8, float:4.204E-42)
            r4 = 0
            if (r0 >= r3) goto L5f
            java.lang.String r3 = r2.readLine()     // Catch: java.lang.Throwable -> L55
            if (r3 == 0) goto L5f
            java.lang.String r5 = "StringTable: loaded"
            int r5 = r3.indexOf(r5)     // Catch: java.lang.Throwable -> L55
            if (r5 >= 0) goto L30
            int r0 = r0 + 1
            goto L1a
        L30:
            java.lang.String r0 = "language ["
            int r0 = r3.indexOf(r0, r5)     // Catch: java.lang.Throwable -> L55
            if (r0 >= 0) goto L3a
            r5 = -1
            goto L40
        L3a:
            r5 = 93
            int r5 = r3.indexOf(r5, r0)     // Catch: java.lang.Throwable -> L55
        L40:
            if (r0 < 0) goto L5f
            if (r5 <= r0) goto L5f
            int r0 = r0 + 10
            java.lang.String r0 = r3.substring(r0, r5)     // Catch: java.lang.Throwable -> L55
            java.lang.String r0 = r0.trim()     // Catch: java.lang.Throwable -> L55
            java.util.Locale r3 = java.util.Locale.ROOT     // Catch: java.lang.Throwable -> L55
            java.lang.String r0 = r0.toLowerCase(r3)     // Catch: java.lang.Throwable -> L55
            goto L60
        L55:
            r7 = move-exception
            r2.close()     // Catch: java.lang.Throwable -> L5a
            goto L5e
        L5a:
            r0 = move-exception
            r7.addSuppressed(r0)     // Catch: java.lang.Exception -> Ldc
        L5e:
            throw r7     // Catch: java.lang.Exception -> Ldc
        L5f:
            r0 = r4
        L60:
            r2.close()     // Catch: java.lang.Exception -> Ldc
            if (r0 == 0) goto Ldc
            boolean r2 = r0.isEmpty()
            if (r2 != 0) goto Ldc
            java.lang.String r2 = "rus"
            boolean r2 = r0.equals(r2)
            if (r2 != 0) goto Ldc
            java.lang.String r2 = "ukr"
            boolean r2 = r0.equals(r2)
            if (r2 == 0) goto L7c
            goto Ldc
        L7c:
            java.lang.String r7 = r7.getAbsolutePath()
            int r7 = r7.hashCode()
            java.lang.StringBuilder r2 = new java.lang.StringBuilder
            java.lang.String r3 = "lang_notice_"
            r2.<init>(r3)
            r2.append(r0)
            java.lang.String r3 = "_"
            r2.append(r3)
            r2.append(r7)
            java.lang.String r7 = r2.toString()
            android.content.SharedPreferences r2 = r6.prefs
            boolean r2 = r2.getBoolean(r7, r1)
            if (r2 == 0) goto La3
            return r1
        La3:
            android.content.SharedPreferences r1 = r6.prefs
            android.content.SharedPreferences$Editor r1 = r1.edit()
            r2 = 1
            android.content.SharedPreferences$Editor r7 = r1.putBoolean(r7, r2)
            r7.apply()
            android.app.AlertDialog$Builder r7 = r6.dialog()
            java.lang.String r1 = "Игра на английском"
            android.app.AlertDialog$Builder r7 = r7.setTitle(r1)
            java.lang.StringBuilder r1 = new java.lang.StringBuilder
            java.lang.String r3 = "Ваша копия игры — английская (язык файлов: "
            r1.<init>(r3)
            r1.append(r0)
            java.lang.String r0 = "). Текст и озвучку игра берёт из своих файлов, лаунчер их не переводит.\n\nЧтобы играть на русском, нужны файлы русского издания игры — скопируйте их вместо нынешних (сохранения и настройки не пропадут)."
            r1.append(r0)
            java.lang.String r0 = r1.toString()
            android.app.AlertDialog$Builder r7 = r7.setMessage(r0)
            java.lang.String r0 = "Понятно"
            android.app.AlertDialog$Builder r7 = r7.setPositiveButton(r0, r4)
            r7.show()
            return r2
        Ldc:
            return r1
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.cop.LauncherActivity.checkGameLanguage(java.io.File):boolean");
    }

    private boolean clonerNotice(File file) {
        if (App.common().getBoolean("cloner_ok", SERVER) || !insideCloner(file)) {
            return SERVER;
        }
        dialog().setTitle("Запуск в программе-клонировщике").setMessage("Похоже, лаунчер запущен внутри программы-клонировщика («двойные приложения», «второе пространство»). У неё своя память вместо памяти телефона: игра не видит своих файлов или видит не те, отсюда вылеты при запуске.\n\nУстановите лаунчер обычным способом, без клонировщика, и запускайте его со стола телефона.").setPositiveButton("Понятно", (DialogInterface.OnClickListener) null).setNegativeButton("Запустить всё равно", new DialogInterface.OnClickListener() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda3
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                LauncherActivity.this.m2284lambda$clonerNotice$21$rustalkercopLauncherActivity(dialogInterface, i);
            }
        }).show();
        return true;
    }

    /* renamed from: lambda$clonerNotice$21$ru-stalker-cop-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m2284lambda$clonerNotice$21$rustalkercopLauncherActivity(DialogInterface dialogInterface, int i) {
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

    /* JADX INFO: Access modifiers changed from: private */
    public boolean gameProcessAlive() {
        List<ActivityManager.RunningAppProcessInfo> runningAppProcesses = ((ActivityManager) getSystemService("activity")).getRunningAppProcesses();
        if (runningAppProcesses == null) {
            return SERVER;
        }
        for (ActivityManager.RunningAppProcessInfo runningAppProcessInfo : runningAppProcesses) {
            if ((getPackageName() + ":game_cop").equals(runningAppProcessInfo.processName)) {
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
        dialog().setTitle("Помогите с бета-тестом").setView(scrollView).setCancelable(SERVER).setPositiveButton("Отправлять отчёты", new DialogInterface.OnClickListener() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda40
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                LauncherActivity.this.m2269lambda$askReportsConsent$22$rustalkercopLauncherActivity(dialogInterface, i);
            }
        }).setNegativeButton("Не отправлять", new DialogInterface.OnClickListener() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda41
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                LauncherActivity.this.m2270lambda$askReportsConsent$23$rustalkercopLauncherActivity(dialogInterface, i);
            }
        }).show();
    }

    /* renamed from: lambda$askReportsConsent$22$ru-stalker-cop-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m2269lambda$askReportsConsent$22$rustalkercopLauncherActivity(DialogInterface dialogInterface, int i) {
        App.common().edit().putInt("reports", 1).apply();
        SettingsPage settingsPage = this.settingsUi;
        if (settingsPage != null) {
            settingsPage.reload();
        }
        askNotificationsOnce();
    }

    /* renamed from: lambda$askReportsConsent$23$ru-stalker-cop-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m2270lambda$askReportsConsent$23$rustalkercopLauncherActivity(DialogInterface dialogInterface, int i) {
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
            new Thread(new Runnable() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    LauncherActivity.this.m2336lambda$sendRunReport$27$rustalkercopLauncherActivity(j, allowed, z, file);
                }
            }, "run-report").start();
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:121:0x0228, code lost:
    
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
    /* renamed from: lambda$sendRunReport$27$ru-stalker-cop-LauncherActivity, reason: not valid java name */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    /* synthetic */ void m2336lambda$sendRunReport$27$rustalkercopLauncherActivity(long r26, boolean r28, boolean r29, java.io.File r30) {
        /*
            Method dump skipped, instructions count: 681
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.cop.LauncherActivity.m2336lambda$sendRunReport$27$rustalkercopLauncherActivity(long, boolean, boolean, java.io.File):void");
    }

    /* renamed from: lambda$sendRunReport$24$ru-stalker-cop-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m2333lambda$sendRunReport$24$rustalkercopLauncherActivity() {
        if (this.starting) {
            return;
        }
        this.statusText.setText("Андроид закрыл игру из-за нехватки оперативной памяти. Закройте другие приложения или снизьте качество текстур.");
        this.statusText.setTextColor(WARN);
    }

    /* renamed from: lambda$sendRunReport$26$ru-stalker-cop-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m2335lambda$sendRunReport$26$rustalkercopLauncherActivity(String str, final boolean z, final int i) {
        if (i <= 0 || str.equals("ok")) {
            return;
        }
        runOnUiThread(new Runnable() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda13
            @Override // java.lang.Runnable
            public final void run() {
                LauncherActivity.this.m2334lambda$sendRunReport$25$rustalkercopLauncherActivity(z, i);
            }
        });
    }

    /* renamed from: lambda$sendRunReport$25$ru-stalker-cop-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m2334lambda$sendRunReport$25$rustalkercopLauncherActivity(boolean z, int i) {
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
            File file11 = new File(GameFiles.appdata(file), "user.ltx");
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
        editText.setHint("Что случилось? Например: вылет при переходе на Янтарь");
        editText.setMinLines(2);
        editText.setMaxLines(5);
        editText.setFilters(new InputFilter[]{new InputFilter.LengthFilter(500)});
        int round = Math.round(getResources().getDisplayMetrics().density * 16.0f);
        FrameLayout frameLayout = new FrameLayout(this);
        frameLayout.setPadding(round, round / 2, round, 0);
        frameLayout.addView(editText);
        new AlertDialog.Builder(this).setTitle("Отправить разработчику").setView(frameLayout).setPositiveButton("Отправить", new DialogInterface.OnClickListener() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda54
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                LauncherActivity.this.m2328lambda$sendManual$28$rustalkercopLauncherActivity(editText, dialogInterface, i);
            }
        }).setNeutralButton("Снимок в поддержку", new DialogInterface.OnClickListener() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda55
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                LauncherActivity.this.m2329lambda$sendManual$29$rustalkercopLauncherActivity(dialogInterface, i);
            }
        }).setNegativeButton("Отмена", (DialogInterface.OnClickListener) null).show();
    }

    /* renamed from: lambda$sendManual$28$ru-stalker-cop-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m2328lambda$sendManual$28$rustalkercopLauncherActivity(EditText editText, DialogInterface dialogInterface, int i) {
        sendManual(editText.getText().toString().trim());
    }

    /* renamed from: lambda$sendManual$29$ru-stalker-cop-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m2329lambda$sendManual$29$rustalkercopLauncherActivity(DialogInterface dialogInterface, int i) {
        openUrl("https://stalker-mobile.ru/?support=crash");
    }

    private void sendManual(final String str) {
        final File file = this.gameDir;
        if (file == null) {
            Toast.makeText(this, "Папка игры не выбрана — отправлять нечего.", 1).show();
        } else {
            Toast.makeText(this, "Отправляю журнал…", 0).show();
            new Thread(new Runnable() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda79
                @Override // java.lang.Runnable
                public final void run() {
                    LauncherActivity.this.m2332lambda$sendManual$32$rustalkercopLauncherActivity(file, str);
                }
            }, "manual-report").start();
        }
    }

    /* renamed from: lambda$sendManual$32$ru-stalker-cop-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m2332lambda$sendManual$32$rustalkercopLauncherActivity(File file, String str) {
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
        CrashReporter.send(this, base, new CrashReporter.Result() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda8
            @Override // ru.stalker.cop.CrashReporter.Result
            public final void done(int i) {
                LauncherActivity.this.m2331lambda$sendManual$31$rustalkercopLauncherActivity(i);
            }
        });
    }

    /* renamed from: lambda$sendManual$31$ru-stalker-cop-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m2331lambda$sendManual$31$rustalkercopLauncherActivity(final int i) {
        runOnUiThread(new Runnable() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda7
            @Override // java.lang.Runnable
            public final void run() {
                LauncherActivity.this.m2330lambda$sendManual$30$rustalkercopLauncherActivity(i);
            }
        });
    }

    /* renamed from: lambda$sendManual$30$ru-stalker-cop-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m2330lambda$sendManual$30$rustalkercopLauncherActivity(int i) {
        String str;
        if (i > 0) {
            str = "Отчёт №" + i + " отправлен. Если пишете о проблеме на форуме, укажите этот номер.";
        } else {
            str = "Не удалось отправить — нет интернета? Отчёт уйдёт при следующем запуске лаунчера.";
        }
        Toast.makeText(this, str, 1).show();
    }

    static boolean closedByUser(String str) {
        String lowerCase = str.toLowerCase(Locale.ROOT);
        if (lowerCase.contains("swipe") || lowerCase.contains("remove task") || lowerCase.contains("recentsclean") || lowerCase.contains("force stop")) {
            return true;
        }
        return SERVER;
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
        String restoreLevelsDb0;
        boolean hasStorage = hasStorage();
        TextView textView = this.permText;
        boolean z = SERVER;
        textView.setVisibility(hasStorage ? 8 : 0);
        this.permButton.setVisibility(hasStorage ? 8 : 0);
        this.playButton.setVisibility(hasStorage ? 0 : 8);
        this.gameDir = null;
        if (hasStorage) {
            String string = this.prefs.getString("game_dir", null);
            File normalizeDir = string == null ? null : GameFiles.normalizeDir(string);
            if (normalizeDir != null && !normalizeDir.getAbsolutePath().equals(string) && GameFiles.archiveCount(normalizeDir) > 0) {
                string = normalizeDir.getAbsolutePath();
                this.prefs.edit().putString("game_dir", string).apply();
            }
            if (normalizeDir != null && levelsChecked.add(normalizeDir.getAbsolutePath()) && (restoreLevelsDb0 = GameFiles.restoreLevelsDb0(normalizeDir)) != null) {
                Toast.makeText(this, restoreLevelsDb0, 1).show();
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
                    Toast.makeText(this, "Нашли полную копию игры: " + this.gameDir.getAbsolutePath(), 1).show();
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
            if (archiveCount2 >= GameFiles.FULL_ARCHIVES) {
                str2 = "";
            } else if (GameFiles.hasForeign(this.gameDir)) {
                str2 = "Похоже, это папка «Чистого неба» — нужны файлы «Зова Припяти»";
            } else {
                str2 = "Архивов игры " + archiveCount2 + " из " + GameFiles.FULL_ARCHIVES + " (" + GameFiles.lackSummary(this.gameDir) + ") — скопируйте игру целиком или укажите папку в настройках";
            }
            textView3.setText(str2);
        } else {
            this.dirText.setText(hasStorage ? "не найдена — нужны папки resources, levels и localization" : "нет доступа к памяти телефона");
            this.infoText.setText(hasStorage ? "Папка с игрой не найдена — скопируйте «Зов Припяти» в память телефона или укажите папку в настройках" : "");
        }
        if (DownloadService.state.running) {
            this.infoText.setText("");
        }
        TextView textView4 = this.infoText;
        textView4.setVisibility(textView4.length() != 0 ? 0 : 8);
        boolean z2 = archiveCount2 >= GameFiles.FULL_ARCHIVES && !DownloadService.state.running;
        this.playMode = z2;
        if (this.autoplay && !this.autoplayPosted && z2 && this.gameDir != null && !this.starting) {
            this.autoplayPosted = true;
            this.ticker.post(new Runnable() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda53
                @Override // java.lang.Runnable
                public final void run() {
                    LauncherActivity.this.m2323lambda$refresh$33$rustalkercopLauncherActivity();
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
                    m2311lambda$onResume$15$rustalkercopLauncherActivity("download");
                }
            }
        }
        updateMainButton();
        fillPda(archiveCount2);
        CloudSaves.poke(this.playMode ? this.gameDir : null);
        if (hasStorage && ((!this.playMode || this.gameDir != null) && !this.starting)) {
            z = true;
        }
        this.playButton.setEnabled(z);
        this.playButton.setAlpha(z ? 1.0f : 0.45f);
        if (this.settingsUi != null && this.settingsPage.getVisibility() == 0) {
            this.settingsUi.reload();
        }
        refreshModeLabel();
    }

    /* renamed from: lambda$refresh$33$ru-stalker-cop-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m2323lambda$refresh$33$rustalkercopLauncherActivity() {
        this.autoplayPosted = SERVER;
        if (!this.autoplay || isFinishing() || isDestroyed()) {
            return;
        }
        this.autoplay = SERVER;
        play();
    }

    /* renamed from: ru.stalker.cop.LauncherActivity$4, reason: invalid class name */
    class AnonymousClass4 implements Runnable {
        AnonymousClass4() {
        }

        @Override // java.lang.Runnable
        public void run() {
            Presence.fetch(new Presence.Result() { // from class: ru.stalker.cop.LauncherActivity$4$$ExternalSyntheticLambda0
                @Override // ru.stalker.cop.Presence.Result
                public final void done(int i, int i2) {
                    LauncherActivity.AnonymousClass4.this.m2356lambda$run$0$rustalkercopLauncherActivity$4(i, i2);
                }
            });
            LauncherActivity.this.ticker.postDelayed(this, 30000L);
        }

        /* renamed from: lambda$run$0$ru-stalker-cop-LauncherActivity$4, reason: not valid java name */
        /* synthetic */ void m2356lambda$run$0$rustalkercopLauncherActivity$4(int i, int i2) {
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
            new Thread(new Runnable() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda56
                @Override // java.lang.Runnable
                public final void run() {
                    LauncherActivity.this.m2351lambda$startDirSearch$35$rustalkercopLauncherActivity(z);
                }
            }, "find-game-dir").start();
        }
    }

    /* renamed from: lambda$startDirSearch$35$ru-stalker-cop-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m2351lambda$startDirSearch$35$rustalkercopLauncherActivity(final boolean z) {
        final File file;
        try {
            file = GameFiles.findGameDir(this, z);
        } catch (Throwable unused) {
            file = null;
        }
        runOnUiThread(new Runnable() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda76
            @Override // java.lang.Runnable
            public final void run() {
                LauncherActivity.this.m2350lambda$startDirSearch$34$rustalkercopLauncherActivity(z, file);
            }
        });
    }

    /* renamed from: lambda$startDirSearch$34$ru-stalker-cop-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m2350lambda$startDirSearch$34$rustalkercopLauncherActivity(boolean z, File file) {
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
        m2311lambda$onResume$15$rustalkercopLauncherActivity(str);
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
            this.plateBmp = res(ru.stalker.soc.R.drawable.cop__plate);
            this.amberBmp = res(ru.stalker.soc.R.drawable.cop__plate_amber);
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
        Skin.styleButton(textView, z, "cop");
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
        Skin.styleButton(textView, z, "cop");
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
            this.metalBmp = res(ru.stalker.soc.R.drawable.cop__metal);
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

    private SettingsPage.Host settingsHost() {
        return new SettingsPage.Host() { // from class: ru.stalker.cop.LauncherActivity.5
            @Override // ru.stalker.cop.SettingsPage.Host
            public SharedPreferences prefs() {
                return LauncherActivity.this.prefs;
            }

            @Override // ru.stalker.cop.SettingsPage.Host
            public File gameDir() {
                return LauncherActivity.this.gameDir;
            }

            @Override // ru.stalker.cop.SettingsPage.Host
            public int[] screenSize() {
                return LauncherActivity.this.screenSize();
            }

            @Override // ru.stalker.cop.SettingsPage.Host
            public int renderHeight() {
                return LauncherActivity.this.renderHeight();
            }

            @Override // ru.stalker.cop.SettingsPage.Host
            public int[] renderSize(int i) {
                return LauncherActivity.this.renderSize(i);
            }

            @Override // ru.stalker.cop.SettingsPage.Host
            public int[] resSteps() {
                return LauncherActivity.RES_STEPS;
            }

            @Override // ru.stalker.cop.SettingsPage.Host
            public boolean busy() {
                return LauncherActivity.this.starting;
            }

            @Override // ru.stalker.cop.SettingsPage.Host
            public boolean gameRunning() {
                return LauncherActivity.this.gameProcessAlive();
            }

            @Override // ru.stalker.cop.SettingsPage.Host
            public void back() {
                LauncherActivity.this.backToMain();
            }

            @Override // ru.stalker.cop.SettingsPage.Host
            public void askDir() {
                LauncherActivity.this.askDir();
            }

            @Override // ru.stalker.cop.SettingsPage.Host
            public void openDownload() {
                LauncherActivity.this.showCopyHelp();
            }

            @Override // ru.stalker.cop.SettingsPage.Host
            public void openControls() {
                LauncherActivity.this.startActivity(new Intent(LauncherActivity.this, (Class<?>) ControlsActivity.class));
            }

            @Override // ru.stalker.cop.SettingsPage.Host
            public void openButtons() {
                LauncherActivity.this.startActivity(new Intent(LauncherActivity.this, (Class<?>) ControlsActivity.class).putExtra("sheet", true));
            }

            @Override // ru.stalker.cop.SettingsPage.Host
            public void openAim() {
                LauncherActivity.this.startActivity(new Intent(LauncherActivity.this, (Class<?>) ControlsActivity.class).putExtra("tab", 1));
            }

            @Override // ru.stalker.cop.SettingsPage.Host
            public void openGamepad() {
                LauncherActivity.this.startActivity(new Intent(LauncherActivity.this, (Class<?>) GamepadActivity.class));
            }

            @Override // ru.stalker.cop.SettingsPage.Host
            public void showLog() {
                LauncherActivity.this.showLog();
            }

            @Override // ru.stalker.cop.SettingsPage.Host
            public String version() {
                try {
                    return LauncherActivity.this.getPackageManager().getPackageInfo(LauncherActivity.this.getPackageName(), 0).versionName;
                } catch (Exception unused) {
                    return "";
                }
            }

            @Override // ru.stalker.cop.SettingsPage.Host
            public TextView slat(String str, boolean z, float f) {
                return LauncherActivity.this.slat(str, z, f);
            }
        };
    }

    private View buildUi() {
        String str;
        FrameLayout frameLayout = new FrameLayout(this);
        frameLayout.setBackgroundColor(-16316406);
        this.backdrop = new ZoneBackdrop(this);
        frameLayout.addView(Skin.backdrop(this, "cop"), new FrameLayout.LayoutParams(-1, -1));
        DisplayMetrics displayMetrics = getResources().getDisplayMetrics();
        float max = Math.max(displayMetrics.widthPixels, displayMetrics.heightPixels);
        Math.max(dp(330.0f), Math.min(dp(470.0f), Math.round(0.42f * max)));
        int max2 = Math.max(dp(460.0f), Math.min(dp(780.0f), Math.round(max * 0.72f)));
        View buildMainPage = buildMainPage();
        this.mainPage = buildMainPage;
        frameLayout.addView(buildMainPage, new FrameLayout.LayoutParams(-1, -1));
        this.backdrop.setListener(new ZoneBackdrop.Listener() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda0
            @Override // ru.stalker.cop.ZoneBackdrop.Listener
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
        ModsPage modsPage = new ModsPage(this, new ModsPage.Host() { // from class: ru.stalker.cop.LauncherActivity.6
            @Override // ru.stalker.cop.ModsPage.Host
            public SharedPreferences prefs() {
                return LauncherActivity.this.prefs;
            }

            @Override // ru.stalker.cop.ModsPage.Host
            public File gameDir() {
                return LauncherActivity.this.gameDir;
            }

            @Override // ru.stalker.cop.ModsPage.Host
            public File downloadDir() {
                return LauncherActivity.this.downloadDir();
            }

            @Override // ru.stalker.cop.ModsPage.Host
            public File shopDir() {
                if (LauncherActivity.this.gameDir == null) {
                    return null;
                }
                return new File(GameFiles.appdata(LauncherActivity.this.gameDir), "shop");
            }

            @Override // ru.stalker.cop.ModsPage.Host
            public void back() {
                LauncherActivity.this.backToMain();
            }

            @Override // ru.stalker.cop.ModsPage.Host
            public TextView slat(String str2, boolean z, float f) {
                return LauncherActivity.this.slat(str2, z, f);
            }

            @Override // ru.stalker.cop.ModsPage.Host
            public void startModDownload(String str2, String str3) {
                LauncherActivity.this.startModDownload(str2, str3);
            }

            @Override // ru.stalker.cop.ModsPage.Host
            public void stopDownload() {
                LauncherActivity.this.stopDownload();
            }

            @Override // ru.stalker.cop.ModsPage.Host
            public void modeChanged() {
                LauncherActivity.this.onModeChanged();
            }

            @Override // ru.stalker.cop.ModsPage.Host
            public void toast(String str2) {
                Toast.makeText(LauncherActivity.this, str2, 1).show();
            }

            @Override // ru.stalker.cop.ModsPage.Host
            public void openUrl(String str2) {
                try {
                    LauncherActivity.this.startActivity(new Intent("android.intent.action.VIEW", Uri.parse(str2)));
                } catch (Exception unused) {
                    Toast.makeText(LauncherActivity.this, str2, 1).show();
                }
            }

            @Override // ru.stalker.cop.ModsPage.Host
            public void pickZip() {
                LauncherActivity.this.chooseModZip();
            }
        });
        this.modsUi = modsPage;
        View view2 = modsPage.view();
        this.modsPage = view2;
        view2.setVisibility(8);
        frameLayout.addView(this.modsPage, new FrameLayout.LayoutParams(-1, -1));
        ShopPage shopPage = new ShopPage(this, new ShopPage.Host() { // from class: ru.stalker.cop.LauncherActivity.7
            @Override // ru.stalker.cop.ShopPage.Host
            public void bought(String str2, String str3, int i) {
            }

            @Override // ru.stalker.cop.ShopPage.Host
            public boolean inGame() {
                return LauncherActivity.SERVER;
            }

            @Override // ru.stalker.cop.ShopPage.Host
            public File gameDir() {
                return LauncherActivity.this.gameDir;
            }

            @Override // ru.stalker.cop.ShopPage.Host
            public File shopDir() {
                if (LauncherActivity.this.gameDir == null) {
                    return null;
                }
                return new File(GameFiles.appdata(LauncherActivity.this.gameDir), "shop");
            }

            @Override // ru.stalker.cop.ShopPage.Host
            public void close() {
                LauncherActivity.this.closeShop();
            }

            @Override // ru.stalker.cop.ShopPage.Host
            public TextView slat(String str2, boolean z, float f) {
                return LauncherActivity.this.slat(str2, z, f);
            }

            @Override // ru.stalker.cop.ShopPage.Host
            public String wallet() {
                return ShopApi.wallet(LauncherActivity.this);
            }

            @Override // ru.stalker.cop.ShopPage.Host
            public void openPay(String str2, String str3) {
                LauncherActivity.this.startActivity(new Intent(LauncherActivity.this, (Class<?>) PayActivity.class).putExtra("url", str2).putExtra("title", str3));
            }
        });
        this.shopUi = shopPage;
        View view3 = shopPage.view();
        this.shopPage = view3;
        view3.setVisibility(8);
        frameLayout.addView(this.shopPage, new FrameLayout.LayoutParams(-1, -1));
        SocialPage socialPage = new SocialPage(this, new SocialPage.Host() { // from class: ru.stalker.cop.LauncherActivity.8
            @Override // ru.stalker.cop.SocialPage.Host
            public File shopDir() {
                if (LauncherActivity.this.gameDir == null) {
                    return null;
                }
                return new File(GameFiles.appdata(LauncherActivity.this.gameDir), "shop");
            }

            @Override // ru.stalker.cop.SocialPage.Host
            public void close() {
                LauncherActivity.this.backToMain();
            }

            @Override // ru.stalker.cop.SocialPage.Host
            public void openGiftShop(String str2, String str3) {
                LauncherActivity.this.openGiftShop(str2, str3);
            }

            @Override // ru.stalker.cop.SocialPage.Host
            public void badge(int i) {
                if (LauncherActivity.this.home != null) {
                    LauncherActivity.this.home.community.setBadge(i);
                }
            }

            @Override // ru.stalker.cop.SocialPage.Host
            public void online(int i) {
                if (LauncherActivity.this.home == null || i < 0) {
                    return;
                }
                LauncherActivity.this.home.community.setOnline(i);
            }

            @Override // ru.stalker.cop.SocialPage.Host
            public String startCoop(JSONObject jSONObject, String str2) {
                return LauncherActivity.this.startCoop(jSONObject, str2);
            }

            @Override // ru.stalker.cop.SocialPage.Host
            public String coopMode() {
                return GameFiles.coopMode(LauncherActivity.this.gameDir);
            }

            @Override // ru.stalker.cop.SocialPage.Host
            public String dmMap() {
                return GameFiles.dmMapAvailable(LauncherActivity.this.gameDir);
            }

            @Override // ru.stalker.cop.SocialPage.Host
            public List<String> mpMaps(String str2) {
                return GameFiles.mpMapsFor(LauncherActivity.this.gameDir, str2);
            }

            @Override // ru.stalker.cop.SocialPage.Host
            public File gameDir() {
                return LauncherActivity.this.gameDir;
            }

            @Override // ru.stalker.cop.SocialPage.Host
            public void startMpDownload(List<String> list) {
                LauncherActivity.this.startMpDownload(list);
            }

            @Override // ru.stalker.cop.SocialPage.Host
            public void openBattles() {
                if (LauncherActivity.this.starting || LauncherActivity.this.mpUi == null) {
                    return;
                }
                LauncherActivity launcherActivity = LauncherActivity.this;
                launcherActivity.showPage(launcherActivity.mpPage);
            }

            @Override // ru.stalker.cop.SocialPage.Host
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
        MpLobby mpLobby = new MpLobby(this, new MpLobby.Host() { // from class: ru.stalker.cop.LauncherActivity.9
            @Override // ru.stalker.cop.MpLobby.Host
            public File shopDir() {
                if (LauncherActivity.this.gameDir == null) {
                    return null;
                }
                return new File(GameFiles.appdata(LauncherActivity.this.gameDir), "shop");
            }

            @Override // ru.stalker.cop.MpLobby.Host
            public File gameDir() {
                return LauncherActivity.this.gameDir;
            }

            @Override // ru.stalker.cop.MpLobby.Host
            public String startCoop(JSONObject jSONObject, String str2) {
                return LauncherActivity.this.startCoop(jSONObject, str2);
            }

            @Override // ru.stalker.cop.MpLobby.Host
            public void startMpDownload(List<String> list) {
                LauncherActivity.this.startMpDownload(list);
            }

            @Override // ru.stalker.cop.MpLobby.Host
            public void back() {
                LauncherActivity.this.backToMain();
            }

            @Override // ru.stalker.cop.MpLobby.Host
            public void openSettings() {
                LauncherActivity launcherActivity = LauncherActivity.this;
                launcherActivity.showPage(launcherActivity.settingsPage);
            }

            @Override // ru.stalker.cop.MpLobby.Host
            public void openSocial() {
                LauncherActivity launcherActivity = LauncherActivity.this;
                launcherActivity.showPage(launcherActivity.socialPage);
                LauncherActivity.this.socialUi.openCoop();
            }

            @Override // ru.stalker.cop.MpLobby.Host
            public void openTopup() {
                if (LauncherActivity.this.starting) {
                    return;
                }
                LauncherActivity launcherActivity = LauncherActivity.this;
                launcherActivity.showPage(launcherActivity.shopPage);
                LauncherActivity.this.shopUi.showTopup();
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
        this.betaLine.setText("Версия " + str);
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
        String str2 = "ru.stalker.soc".equals(str) ? "soc" : "ru.stalker.cop".equals(str) ? "cop" : "ru.stalker.cs".equals(str) ? "cs" : null;
        if (str2 != null) {
            App.common().edit().putString("hub_game", str2).apply();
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
        if ("ru.stalker.cs".equals(str)) {
            openUrl("https://stalker-mobile.ru/skachat/chistoe-nebo");
        } else {
            openUrl("https://stalker-mobile.ru/skachat");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void openUrl(String str) {
        try {
            startActivity(new Intent("android.intent.action.VIEW", Uri.parse(str)));
        } catch (Exception unused) {
            Toast.makeText(this, str, 1).show();
        }
    }

    private void refreshGoogle() {
        CopHome.Hud hud = this.home;
        if (hud == null || hud.google == null) {
            return;
        }
        new Thread(new Runnable() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda39
            @Override // java.lang.Runnable
            public final void run() {
                LauncherActivity.this.m2325lambda$refreshGoogle$37$rustalkercopLauncherActivity();
            }
        }, "google-state").start();
    }

    /* renamed from: lambda$refreshGoogle$37$ru-stalker-cop-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m2325lambda$refreshGoogle$37$rustalkercopLauncherActivity() {
        final ShopApi.Reply reply;
        try {
            reply = SocialApi.get("me?id=" + SocialApi.id(this));
        } catch (Exception unused) {
            reply = null;
        }
        runOnUiThread(new Runnable() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda75
            @Override // java.lang.Runnable
            public final void run() {
                LauncherActivity.this.m2324lambda$refreshGoogle$36$rustalkercopLauncherActivity(reply);
            }
        });
    }

    /* renamed from: lambda$refreshGoogle$36$ru-stalker-cop-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m2324lambda$refreshGoogle$36$rustalkercopLauncherActivity(ShopApi.Reply reply) {
        if (reply == null || this.home == null) {
            return;
        }
        this.me404At = reply.code == 404 ? SystemClock.uptimeMillis() : 0L;
        if (reply.code == 404) {
            String optString = reply.body.optString("moved", "");
            if (!optString.matches("[0-9a-f]{40}") || optString.equals(SocialApi.id(this))) {
                this.home.google.set(reply.body.optBoolean("gon") ? 2 : 0, null);
                return;
            }
            SocialApi.useProfile(this, optString);
            CloudSaves.profileChanged();
            refreshGoogle();
            return;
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
        CopHome.Hud hud = this.home;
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
            arrayList2.add(new Runnable() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda92
                @Override // java.lang.Runnable
                public final void run() {
                    LauncherActivity.this.m2288lambda$googleMenu$38$rustalkercopLauncherActivity();
                }
            });
            arrayList.add("Отвязать аккаунт");
            arrayList2.add(new Runnable() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda93
                @Override // java.lang.Runnable
                public final void run() {
                    LauncherActivity.this.googleUnlink();
                }
            });
        } else if (this.home.google.state() == 2) {
            arrayList.add("Вернуть профиль через Гугл");
            arrayList2.add(new Runnable() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda94
                @Override // java.lang.Runnable
                public final void run() {
                    LauncherActivity.this.m2289lambda$googleMenu$39$rustalkercopLauncherActivity();
                }
            });
        } else {
            arrayList.add("Привязать аккаунт");
            arrayList2.add(new Runnable() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda95
                @Override // java.lang.Runnable
                public final void run() {
                    LauncherActivity.this.m2290lambda$googleMenu$40$rustalkercopLauncherActivity();
                }
            });
        }
        if (borrowed) {
            arrayList.add("Профиль этого телефона");
            arrayList2.add(new Runnable() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda96
                @Override // java.lang.Runnable
                public final void run() {
                    LauncherActivity.this.googleOwnProfile();
                }
            });
        }
        arrayList.add("Начать с нуля");
        final boolean z2 = this.home.google.state() == 2;
        arrayList2.add(new Runnable() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda97
            @Override // java.lang.Runnable
            public final void run() {
                LauncherActivity.this.m2291lambda$googleMenu$41$rustalkercopLauncherActivity(z, z2);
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
        CopHome.menu(this, "Аккаунт Гугл", str, (String[]) arrayList.toArray(new String[0]), new IntConsumer() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda98
            @Override // java.util.function.IntConsumer
            public final void accept(int i) {
                ((Runnable) arrayList2.get(i)).run();
            }
        });
    }

    /* renamed from: lambda$googleMenu$38$ru-stalker-cop-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m2288lambda$googleMenu$38$rustalkercopLauncherActivity() {
        googleRun("restore", true);
    }

    /* renamed from: lambda$googleMenu$39$ru-stalker-cop-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m2289lambda$googleMenu$39$rustalkercopLauncherActivity() {
        googleRun("restore", SERVER);
    }

    /* renamed from: lambda$googleMenu$40$ru-stalker-cop-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m2290lambda$googleMenu$40$rustalkercopLauncherActivity() {
        googleRun("link", SERVER);
    }

    private void googleRun(String str, final boolean z) {
        CopHome.Hud hud = this.home;
        if (hud == null || hud.google == null) {
            return;
        }
        final String id = SocialApi.id(this);
        final String email = this.home.google.email();
        final boolean z2 = this.home.google.state() == 1 && !SocialApi.borrowed(this);
        this.home.google.setBusy(true);
        GoogleAuth.start(this, str, new GoogleAuth.Done() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda9
            @Override // ru.stalker.cop.GoogleAuth.Done
            public final void done(String str2, String str3, String str4, String str5) {
                LauncherActivity.this.m2294lambda$googleRun$45$rustalkercopLauncherActivity(id, z2, z, email, str2, str3, str4, str5);
            }
        });
    }

    /* renamed from: lambda$googleRun$45$ru-stalker-cop-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m2294lambda$googleRun$45$rustalkercopLauncherActivity(String str, boolean z, boolean z2, String str2, String str3, String str4, String str5, String str6) {
        String str7;
        CopHome.Hud hud = this.home;
        if (hud != null) {
            hud.google.setBusy(SERVER);
        }
        String str8 = (str4 == null || str4.isEmpty()) ? "Гугл" : str4;
        if ("restored".equals(str3) && str5 != null) {
            if (str5.equals(str)) {
                Toast.makeText(this, "Аккаунт " + str8 + " и так привязан к этому профилю", 1).show();
            } else {
                googleSwitch(str5);
                Toast.makeText(this, "Открыт профиль аккаунта " + str8, 1).show();
            }
        } else {
            str7 = "";
            if ("taken".equals(str3)) {
                CopHome.dialog(this, "Аккаунт уже занят", "Аккаунт " + str8 + " привязан к другому профилю. Перейти в тот профиль?" + (z ? "\n\nНынешний профиль этого телефона не пропадёт: вернуться к нему — кнопка «Гугл» → «Профиль этого телефона»." : ""), "Перейти", new Runnable() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda15
                    @Override // java.lang.Runnable
                    public final void run() {
                        LauncherActivity.this.m2292lambda$googleRun$43$rustalkercopLauncherActivity();
                    }
                }, null, null, "Отмена");
            } else if ("none".equals(str3) && z2) {
                if (!str2.isEmpty()) {
                    str7 = " вместо " + str2;
                }
                CopHome.dialog(this, "Профиля нет", "К аккаунту " + str8 + " профиль не привязан. Привязать этот аккаунт к текущему профилю" + str7 + "? Гугл попросит выбрать аккаунт ещё раз.", "Привязать", new Runnable() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda16
                    @Override // java.lang.Runnable
                    public final void run() {
                        LauncherActivity.this.m2293lambda$googleRun$44$rustalkercopLauncherActivity();
                    }
                }, null, null, "Отмена");
            } else {
                String message = GoogleAuth.message(str3, str6);
                if (message != null) {
                    Toast.makeText(this, message, 1).show();
                }
            }
        }
        refreshGoogle();
    }

    /* renamed from: lambda$googleRun$43$ru-stalker-cop-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m2292lambda$googleRun$43$rustalkercopLauncherActivity() {
        googleRun("restore", SERVER);
    }

    /* renamed from: lambda$googleRun$44$ru-stalker-cop-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m2293lambda$googleRun$44$rustalkercopLauncherActivity() {
        googleRun("link", SERVER);
    }

    private void googleSwitch(String str) {
        SocialApi.useProfile(this, str);
        CloudSaves.profileChanged();
        SocialApi.pokePresence();
        SocialPage socialPage = this.socialUi;
        if (socialPage != null) {
            socialPage.profileChanged();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* renamed from: profileStartFresh, reason: merged with bridge method [inline-methods] */
    public void m2291lambda$googleMenu$41$rustalkercopLauncherActivity(boolean z, boolean z2) {
        String str;
        if (z2) {
            str = "Если раньше вы играли под другим профилем, его можно вернуть и потом — «Войти» → «Вернуть профиль через Гугл».";
        } else if (z) {
            str = "Нынешний профиль с его жетонами сохранится: вернуть его — «Гугл» → «Сменить аккаунт».";
        } else {
            str = "Нынешний профиль не привязан к Гугл — ни его, ни его жетоны потом не вернуть. Если он нужен, сначала привяжите аккаунт.";
        }
        CopHome.dialog(this, "Начать с нуля?", "На этом телефоне откроется новый пустой профиль: ник, уровень, друзья, клан и жетоны магазина — с нуля. Сохранения игр остаются на телефоне.\n\n".concat(str), "Начать с нуля", new Runnable() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda89
            @Override // java.lang.Runnable
            public final void run() {
                LauncherActivity.this.m2322lambda$profileStartFresh$46$rustalkercopLauncherActivity();
            }
        }, null, null, "Отмена");
    }

    /* renamed from: lambda$profileStartFresh$46$ru-stalker-cop-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m2322lambda$profileStartFresh$46$rustalkercopLauncherActivity() {
        SocialApi.startFresh(this);
        googleOwnProfile();
        Toast.makeText(this, "Новый профиль: задайте ник в «Сталкерах»", 1).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void googleOwnProfile() {
        SocialApi.useOwnProfile(this);
        CloudSaves.profileChanged();
        SocialApi.pokePresence();
        SocialPage socialPage = this.socialUi;
        if (socialPage != null) {
            socialPage.profileChanged();
        }
        Toast.makeText(this, "Открыт профиль этого телефона", 1).show();
        refreshGoogle();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void googleUnlink() {
        CopHome.dialog(this, "Отвязать аккаунт?", "Аккаунт " + (this.home.google.email().isEmpty() ? "Гугл" : this.home.google.email()) + " отвяжется от профиля. Вернуть профиль на новом телефоне будет нельзя, пока не привяжете аккаунт снова.", "Отвязать", new Runnable() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda91
            @Override // java.lang.Runnable
            public final void run() {
                LauncherActivity.this.m2297lambda$googleUnlink$49$rustalkercopLauncherActivity();
            }
        }, null, null, "Отмена");
    }

    /* renamed from: lambda$googleUnlink$49$ru-stalker-cop-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m2297lambda$googleUnlink$49$rustalkercopLauncherActivity() {
        new Thread(new Runnable() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda30
            @Override // java.lang.Runnable
            public final void run() {
                LauncherActivity.this.m2296lambda$googleUnlink$48$rustalkercopLauncherActivity();
            }
        }, "google-unlink").start();
    }

    /* renamed from: lambda$googleUnlink$48$ru-stalker-cop-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m2296lambda$googleUnlink$48$rustalkercopLauncherActivity() {
        final ShopApi.Reply reply;
        try {
            reply = SocialApi.post("google/unlink", SocialApi.body(new Object[0]));
        } catch (Exception unused) {
            reply = null;
        }
        runOnUiThread(new Runnable() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda74
            @Override // java.lang.Runnable
            public final void run() {
                LauncherActivity.this.m2295lambda$googleUnlink$47$rustalkercopLauncherActivity(reply);
            }
        });
    }

    /* renamed from: lambda$googleUnlink$47$ru-stalker-cop-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m2295lambda$googleUnlink$47$rustalkercopLauncherActivity(ShopApi.Reply reply) {
        if (reply == null) {
            Toast.makeText(this, "Нет связи с сервером", 1).show();
        } else if (reply.ok()) {
            Toast.makeText(this, "Аккаунт Гугл отвязан", 1).show();
        } else {
            Toast.makeText(this, SocialApi.error(reply), 1).show();
        }
        refreshGoogle();
    }

    private View buildMainPage() {
        CopHome.Hud hud = new CopHome.Hud();
        FrameLayout build = CopHome.build(this, hud, new CopHome.Actions() { // from class: ru.stalker.cop.LauncherActivity.10
            @Override // ru.stalker.cop.CopHome.Actions
            public void play() {
                if (LauncherActivity.this.starting) {
                    return;
                }
                if (LauncherActivity.this.playMode && !DownloadService.state.running) {
                    LauncherActivity.this.play();
                    return;
                }
                if (DownloadService.state.running && "mp".equals(DownloadService.state.mod)) {
                    LauncherActivity launcherActivity = LauncherActivity.this;
                    launcherActivity.showPage(launcherActivity.socialPage);
                } else if (DownloadService.state.running && DownloadService.state.mod != null) {
                    LauncherActivity launcherActivity2 = LauncherActivity.this;
                    launcherActivity2.showPage(launcherActivity2.modsPage);
                } else {
                    if (LauncherActivity.this.showFirstLaunchGuide()) {
                        return;
                    }
                    LauncherActivity.this.showCopyHelp();
                }
            }

            @Override // ru.stalker.cop.CopHome.Actions
            public void perm() {
                LauncherActivity.this.askStorage();
            }

            @Override // ru.stalker.cop.CopHome.Actions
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
                    return;
                }
                if (i == 4) {
                    LauncherActivity launcherActivity2 = LauncherActivity.this;
                    launcherActivity2.showPage(launcherActivity2.modsPage);
                } else if (i == 5) {
                    LauncherActivity launcherActivity3 = LauncherActivity.this;
                    launcherActivity3.startActivityForResult(SavesActivity.intent(launcherActivity3, launcherActivity3.gameDir), LauncherActivity.REQ_SAVES);
                } else {
                    LauncherActivity.this.showLog();
                }
            }

            @Override // ru.stalker.cop.CopHome.Actions
            public void mp() {
                if (LauncherActivity.this.starting || LauncherActivity.this.mpUi == null) {
                    return;
                }
                LauncherActivity launcherActivity = LauncherActivity.this;
                launcherActivity.showPage(launcherActivity.mpPage);
            }

            @Override // ru.stalker.cop.CopHome.Actions
            public void shop() {
                if (LauncherActivity.this.starting) {
                    return;
                }
                LauncherActivity launcherActivity = LauncherActivity.this;
                launcherActivity.showPage(launcherActivity.shopPage);
            }

            @Override // ru.stalker.cop.CopHome.Actions
            public void donate() {
                LauncherActivity launcherActivity = LauncherActivity.this;
                launcherActivity.startActivity(DonateActivity.intent(launcherActivity, launcherActivity.gameDir == null ? null : new File(GameFiles.appdata(LauncherActivity.this.gameDir), "shop")));
            }

            @Override // ru.stalker.cop.CopHome.Actions
            public void social() {
                if (LauncherActivity.this.starting) {
                    return;
                }
                LauncherActivity launcherActivity = LauncherActivity.this;
                launcherActivity.showPage(launcherActivity.socialPage);
            }

            @Override // ru.stalker.cop.CopHome.Actions
            public void game(String str) {
                LauncherActivity.this.openOtherGame(str);
            }

            @Override // ru.stalker.cop.CopHome.Actions
            public void news() {
                LauncherActivity launcherActivity = LauncherActivity.this;
                launcherActivity.openUrl(RemoteConfig.text(launcherActivity, "link.channel", LauncherActivity.TG_CHANNEL_URL));
            }

            @Override // ru.stalker.cop.CopHome.Actions
            public void vk() {
                LauncherActivity launcherActivity = LauncherActivity.this;
                launcherActivity.openUrl(RemoteConfig.text(launcherActivity, "link.vk", LauncherActivity.VK_URL));
            }

            @Override // ru.stalker.cop.CopHome.Actions
            public void site() {
                LauncherActivity.this.openUrl("https://stalker-mobile.ru");
            }

            @Override // ru.stalker.cop.CopHome.Actions
            public void update() {
                if (LauncherActivity.this.lastUpdate != null) {
                    LauncherActivity launcherActivity = LauncherActivity.this;
                    launcherActivity.showUpdateDialog(launcherActivity.lastUpdate);
                }
            }

            @Override // ru.stalker.cop.CopHome.Actions
            public void google() {
                LauncherActivity.this.googleSignIn();
            }
        }, "Тень Чернобыля", ru.stalker.soc.R.drawable.cop__h_card_soc, "ru.stalker.soc", "Чистое небо", ru.stalker.soc.R.drawable.cop__h_card_cs, "ru.stalker.cs");
        this.home = hud;
        this.pda = hud;
        hud.soc.setNote(isInstalled("ru.stalker.soc") ? "Играть" : "Скачать");
        hud.cop.setNote(isInstalled("ru.stalker.cs") ? "Играть" : "Скачать");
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
        this.statusText.addTextChangedListener(new TextWatcher() { // from class: ru.stalker.cop.LauncherActivity.11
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
        this.pda.place.animate().alpha(0.0f).setDuration(220L).withEndAction(new Runnable() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda64
            @Override // java.lang.Runnable
            public final void run() {
                LauncherActivity.this.m2346lambda$showPlace$50$rustalkercopLauncherActivity(strArr);
            }
        }).start();
    }

    /* renamed from: lambda$showPlace$50$ru-stalker-cop-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m2346lambda$showPlace$50$rustalkercopLauncherActivity(String[] strArr) {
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
        String str2 = marketedRam(memoryInfo.totalMem) + " ГБ";
        if (this.gameDir == null) {
            str = "не найдена";
        } else if (i >= GameFiles.FULL_ARCHIVES) {
            str = "найдена · " + i + " из " + GameFiles.FULL_ARCHIVES + " архивов";
        } else {
            str = "неполная · " + i + " из " + GameFiles.FULL_ARCHIVES;
        }
        String str3 = (this.gameDir == null || i < GameFiles.FULL_ARCHIVES) ? "FFFF6A55" : "FF8BE07A";
        this.pda.setRows(new String[][]{new String[]{"ИГРА", str, str3}, new String[]{"ВИДЕОЧИП", shortGpu}, new String[]{"ПАМЯТЬ", str2}, new String[]{"ПОРТ", "версия " + UpdateChecker.installedVersion(this)}});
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
        String[][] strArr = {new String[]{"main.settings", "Настройки"}, new String[]{"main.controls", "Управление"}, new String[]{"main.gamepad", "Геймпад"}, new String[]{"main.log", "Журнал"}};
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
        CopHome.Hud hud = this.pda;
        if (hud != null) {
            hud.tag.setText(RemoteConfig.text(this, "main.pda.tag", "КПК · связь с Зоной").toUpperCase(Locale.ROOT));
        }
        TextView textView3 = this.betaLine;
        if (textView3 == null || this.updateShown) {
            return;
        }
        textView3.setText(RemoteConfig.text(this, "main.beta", "Версия {version}").replace("{version}", str));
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
        final File file = this.gameDir == null ? null : new File(GameFiles.appdata(this.gameDir), "shop");
        final String wallet = ShopApi.wallet(this);
        new Thread(new Runnable() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda85
            @Override // java.lang.Runnable
            public final void run() {
                LauncherActivity.this.m2327lambda$refreshShopTile$52$rustalkercopLauncherActivity(file, wallet);
            }
        }, "shop-balance").start();
    }

    /* renamed from: lambda$refreshShopTile$52$ru-stalker-cop-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m2327lambda$refreshShopTile$52$rustalkercopLauncherActivity(File file, String str) {
        try {
            ShopApi.Reply reply = ShopApi.get(file, "wallet?w=" + str);
            if (reply.ok()) {
                final long optLong = reply.body.optLong("balance", -1L);
                final int optInt = reply.body.optInt("welcome", 0);
                if (optLong < 0) {
                    return;
                }
                runOnUiThread(new Runnable() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda100
                    @Override // java.lang.Runnable
                    public final void run() {
                        LauncherActivity.this.m2326lambda$refreshShopTile$51$rustalkercopLauncherActivity(optInt, optLong);
                    }
                });
            }
        } catch (Exception unused) {
        }
    }

    /* renamed from: lambda$refreshShopTile$51$ru-stalker-cop-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m2326lambda$refreshShopTile$51$rustalkercopLauncherActivity(int i, long j) {
        if (i > 0) {
            CopWidgets.MenuTile menuTile = this.shopTile;
            if (menuTile != null) {
                menuTile.setNote("Подарок: " + i + " жетонов");
            }
            Toast.makeText(this, "Добро пожаловать в Зону! В магазине вас ждут " + i + " жетонов в подарок", 1).show();
        } else {
            CopWidgets.MenuTile menuTile2 = this.shopTile;
            if (menuTile2 != null) {
                menuTile2.setNote(ShopPage.fmt(j) + " " + ShopPage.plural(j, "жетон", "жетона", "жетонов"));
            }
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
            final File file = this.gameDir;
            final File file2 = new File(GameFiles.appdata(file), "shop");
            final String wallet = ShopApi.wallet(this);
            new Thread(new Runnable() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda80
                @Override // java.lang.Runnable
                public final void run() {
                    LauncherActivity.this.m2282lambda$checkShopPacks$55$rustalkercopLauncherActivity(file2, wallet, file);
                }
            }, "shop-packs").start();
        }
    }

    /* renamed from: lambda$checkShopPacks$55$ru-stalker-cop-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m2282lambda$checkShopPacks$55$rustalkercopLauncherActivity(File file, String str, File file2) {
        try {
            List<ShopPacks.Pack> known = ShopPacks.known(file);
            if (known.isEmpty()) {
                return;
            }
            ShopApi.Reply reply = ShopApi.get(file, "wallet?w=" + str);
            if (reply.ok() && "cop".equals(reply.body.optString("game"))) {
                List<ShopPacks.Pack> needed = ShopPacks.needed(file2, known, reply.body.optJSONArray("orders"));
                if (!needed.isEmpty() && !this.shopPacksRunning) {
                    this.shopPacksRunning = true;
                    try {
                        for (final ShopPacks.Pack pack : needed) {
                            runOnUiThread(new Runnable() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda26
                                @Override // java.lang.Runnable
                                public final void run() {
                                    LauncherActivity.this.m2280lambda$checkShopPacks$53$rustalkercopLauncherActivity(pack);
                                }
                            });
                            try {
                                ShopPacks.ensure(this, file2, pack, new GameDownload.Listener() { // from class: ru.stalker.cop.LauncherActivity.12
                                    @Override // ru.stalker.cop.GameDownload.Listener
                                    public void onProgress(String str2, long j, long j2) {
                                    }

                                    @Override // ru.stalker.cop.GameDownload.Listener
                                    public void onStatus(String str2) {
                                    }
                                }, new AtomicBoolean());
                                runOnUiThread(new Runnable() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda27
                                    @Override // java.lang.Runnable
                                    public final void run() {
                                        LauncherActivity.this.m2281lambda$checkShopPacks$54$rustalkercopLauncherActivity(pack);
                                    }
                                });
                            } catch (IOException unused) {
                            }
                        }
                        this.shopPacksRunning = SERVER;
                    } catch (Throwable th) {
                        this.shopPacksRunning = SERVER;
                        throw th;
                    }
                }
            }
        } catch (Exception unused2) {
        }
    }

    /* renamed from: lambda$checkShopPacks$53$ru-stalker-cop-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m2280lambda$checkShopPacks$53$rustalkercopLauncherActivity(ShopPacks.Pack pack) {
        Toast.makeText(this, "Скачиваю модель для покупки: «" + pack.title + "» (" + ShopPacks.mb(pack.gz()) + ")", 1).show();
    }

    /* renamed from: lambda$checkShopPacks$54$ru-stalker-cop-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m2281lambda$checkShopPacks$54$rustalkercopLauncherActivity(ShopPacks.Pack pack) {
        Toast.makeText(this, "Модель скачана: «" + pack.title + "». Покупка придёт в рюкзак в игре", 1).show();
    }

    private void shopPacksBeforeStart(final File file) {
        ArrayList<ShopPacks.Pack> arrayList;
        final File file2 = new File(GameFiles.appdata(file), "shop");
        final String wallet = ShopApi.wallet(this);
        final ArrayList arrayList2 = new ArrayList();
        Thread thread = new Thread(new Runnable() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda72
            @Override // java.lang.Runnable
            public final void run() {
                LauncherActivity.lambda$shopPacksBeforeStart$56(file2, wallet, file, arrayList2);
            }
        }, "shop-packs-ask");
        thread.start();
        try {
            thread.join(3000L);
            synchronized (arrayList2) {
                arrayList = new ArrayList(arrayList2);
            }
            for (final ShopPacks.Pack pack : arrayList) {
                runOnUiThread(new Runnable() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda73
                    @Override // java.lang.Runnable
                    public final void run() {
                        LauncherActivity.this.m2337lambda$shopPacksBeforeStart$57$rustalkercopLauncherActivity(pack);
                    }
                });
                try {
                    ShopPacks.ensure(this, file, pack, new AnonymousClass13(pack), new AtomicBoolean());
                } catch (IOException unused) {
                }
            }
        } catch (InterruptedException unused2) {
        }
    }

    static /* synthetic */ void lambda$shopPacksBeforeStart$56(File file, String str, File file2, List list) {
        try {
            List<ShopPacks.Pack> known = ShopPacks.known(file);
            if (known.isEmpty()) {
                return;
            }
            ShopApi.Reply reply = ShopApi.get(file, "wallet?w=" + str);
            if (reply.ok() && "cop".equals(reply.body.optString("game"))) {
                List<ShopPacks.Pack> needed = ShopPacks.needed(file2, known, reply.body.optJSONArray("orders"));
                synchronized (list) {
                    list.addAll(needed);
                }
            }
        } catch (Exception unused) {
        }
    }

    /* renamed from: lambda$shopPacksBeforeStart$57$ru-stalker-cop-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m2337lambda$shopPacksBeforeStart$57$rustalkercopLauncherActivity(ShopPacks.Pack pack) {
        this.statusText.setText("Загрузка покупки: " + pack.title + "…");
    }

    /* renamed from: ru.stalker.cop.LauncherActivity$13, reason: invalid class name */
    class AnonymousClass13 implements GameDownload.Listener {
        final /* synthetic */ ShopPacks.Pack val$p;

        @Override // ru.stalker.cop.GameDownload.Listener
        public void onStatus(String str) {
        }

        AnonymousClass13(ShopPacks.Pack pack) {
            this.val$p = pack;
        }

        @Override // ru.stalker.cop.GameDownload.Listener
        public void onProgress(String str, long j, long j2) {
            final int min = j2 > 0 ? (int) Math.min(99L, (j * 100) / j2) : 0;
            LauncherActivity launcherActivity = LauncherActivity.this;
            final ShopPacks.Pack pack = this.val$p;
            launcherActivity.runOnUiThread(new Runnable() { // from class: ru.stalker.cop.LauncherActivity$13$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    LauncherActivity.AnonymousClass13.this.m2355lambda$onProgress$0$rustalkercopLauncherActivity$13(pack, min);
                }
            });
        }

        /* renamed from: lambda$onProgress$0$ru-stalker-cop-LauncherActivity$13, reason: not valid java name */
        /* synthetic */ void m2355lambda$onProgress$0$rustalkercopLauncherActivity$13(ShopPacks.Pack pack, int i) {
            LauncherActivity.this.statusText.setText("Загрузка покупки: " + pack.title + " · " + i + " %");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showPage(View view) {
        SettingsPage settingsPage;
        if (view == this.mainPage) {
            checkShopPacks();
        }
        if (view == this.mainPage) {
            refreshShopTile();
        }
        if (view == this.downloadPage) {
            updateDownload();
            updateFound();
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
                this.mainExtras.animate().alpha(0.0f).setDuration(120L).withEndAction(new Runnable() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda77
                    @Override // java.lang.Runnable
                    public final void run() {
                        LauncherActivity.this.m2345lambda$showPage$58$rustalkercopLauncherActivity();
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
                view5.animate().alpha(0.0f).setDuration(120L).withEndAction(new Runnable() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda78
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

    /* renamed from: lambda$showPage$58$ru-stalker-cop-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m2345lambda$showPage$58$rustalkercopLauncherActivity() {
        this.mainExtras.setVisibility(8);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public File downloadDir() {
        File file = this.gameDir;
        return file != null ? file : new File(GameFiles.storageRoot(), "Download/S.T.A.L.K.E.R. Call of Pripyat");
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
        TextView slat = slat("Назад", SERVER, 38.0f);
        slat.setTextSize(14.0f);
        slat.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda17
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                LauncherActivity.this.m2271lambda$buildDownloadPage$60$rustalkercopLauncherActivity(view);
            }
        });
        linearLayout2.addView(slat, new LinearLayout.LayoutParams(dp(150.0f), -2));
        linearLayout.addView(linearLayout2);
        LinearLayout linearLayout3 = new LinearLayout(this);
        linearLayout3.setOrientation(1);
        linearLayout3.setPadding(0, dp(8.0f), 0, 0);
        SocialViews.Scroll scroll = new SocialViews.Scroll(this);
        scroll.setVerticalScrollBarEnabled(SERVER);
        scroll.addView(linearLayout3);
        linearLayout.addView(scroll, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        LinearLayout section = section(linearLayout3, "Уже скопировали игру?");
        TextView text2 = text("", 13.0f, CREAM);
        this.dlFound = text2;
        section.addView(text2, lp(4));
        LinearLayout linearLayout4 = new LinearLayout(this);
        linearLayout4.setOrientation(0);
        TextView slat2 = slat("Указать папку", SERVER, 40.0f);
        slat2.setTextSize(14.0f);
        slat2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda18
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                LauncherActivity.this.m2272lambda$buildDownloadPage$61$rustalkercopLauncherActivity(view);
            }
        });
        linearLayout4.addView(slat2, new LinearLayout.LayoutParams(dp(200.0f), -2));
        TextView slat3 = slat("Искать снова", SERVER, 40.0f);
        slat3.setTextSize(14.0f);
        slat3.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda19
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                LauncherActivity.this.m2273lambda$buildDownloadPage$62$rustalkercopLauncherActivity(view);
            }
        });
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(dp(200.0f), -2);
        layoutParams.leftMargin = dp(8.0f);
        linearLayout4.addView(slat3, layoutParams);
        section.addView(linearLayout4, lp(6));
        LinearLayout section2 = section(linearLayout3, "Или скачайте свою копию по ссылке (Яндекс Диск, Гугл Диск)");
        section2.addView(text("Это ссылка на вашу собственную копию игры, загруженную на облачный диск. Как её получить:\n1. На компьютере откройте папку установленной игры (где лежат её файлы и папки).\n2. Загрузите эту папку целиком на Яндекс Диск или Гугл Диск.\n3. На диске нажмите «Поделиться» → «Скопировать ссылку».\n4. Вставьте ссылку сюда и нажмите «Скачать». Без компьютера: можно скопировать папку игры с другого телефона или флешки и указать её выше кнопкой «Указать папку».", 12.0f, DIM), lp(2));
        LinearLayout linearLayout5 = new LinearLayout(this);
        linearLayout5.setOrientation(0);
        linearLayout5.setGravity(16);
        EditText editText = new EditText(this);
        this.linkEdit = editText;
        editText.setSingleLine(true);
        this.linkEdit.setInputType(17);
        this.linkEdit.setImeOptions(268435458);
        this.linkEdit.setOnEditorActionListener(new TextView.OnEditorActionListener() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda20
            @Override // android.widget.TextView.OnEditorActionListener
            public final boolean onEditorAction(TextView textView, int i, KeyEvent keyEvent) {
                return LauncherActivity.this.m2274lambda$buildDownloadPage$63$rustalkercopLauncherActivity(textView, i, keyEvent);
            }
        });
        this.linkEdit.setText(this.prefs.getString("dl_link", ""));
        this.linkEdit.setHint("https://disk.yandex.ru/d/…");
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
        TextView slat4 = slat("Вставить", SERVER, 40.0f);
        slat4.setTextSize(14.0f);
        slat4.setPadding(dp(14.0f), dp(4.0f), dp(14.0f), dp(6.0f));
        slat4.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda21
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                LauncherActivity.this.m2275lambda$buildDownloadPage$64$rustalkercopLauncherActivity(view);
            }
        });
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-2, -2);
        layoutParams2.leftMargin = dp(8.0f);
        linearLayout5.addView(slat4, layoutParams2);
        section2.addView(linearLayout5, lp(6));
        LinearLayout linearLayout6 = new LinearLayout(this);
        linearLayout6.setOrientation(0);
        linearLayout6.setGravity(16);
        TextView slat5 = slat("Скачать", true, 46.0f);
        this.dlButton = slat5;
        slat5.setTextSize(18.0f);
        this.dlButton.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda22
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                LauncherActivity.this.m2276lambda$buildDownloadPage$65$rustalkercopLauncherActivity(view);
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
        LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(0, -2, 1.0f);
        layoutParams3.leftMargin = dp(14.0f);
        linearLayout6.addView(linearLayout7, layoutParams3);
        section2.addView(linearLayout6, lp(8));
        TextView text5 = text("", 13.0f, WARN);
        this.dlError = text5;
        text5.setVisibility(8);
        section2.addView(this.dlError, lp(6));
        TextView text6 = text("", 12.0f, DIM);
        this.dlHelp = text6;
        text6.setShadowLayer(dp(2.0f), 0.0f, dp(1.0f), -16777216);
        linearLayout3.addView(this.dlHelp, lp(8));
        return linearLayout;
    }

    /* renamed from: lambda$buildDownloadPage$60$ru-stalker-cop-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m2271lambda$buildDownloadPage$60$rustalkercopLauncherActivity(View view) {
        backToMain();
    }

    /* renamed from: lambda$buildDownloadPage$61$ru-stalker-cop-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m2272lambda$buildDownloadPage$61$rustalkercopLauncherActivity(View view) {
        askDir();
    }

    /* renamed from: lambda$buildDownloadPage$62$ru-stalker-cop-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m2273lambda$buildDownloadPage$62$rustalkercopLauncherActivity(View view) {
        refresh();
        updateFound();
    }

    /* renamed from: lambda$buildDownloadPage$63$ru-stalker-cop-LauncherActivity, reason: not valid java name */
    /* synthetic */ boolean m2274lambda$buildDownloadPage$63$rustalkercopLauncherActivity(TextView textView, int i, KeyEvent keyEvent) {
        startDownload();
        return true;
    }

    /* renamed from: lambda$buildDownloadPage$64$ru-stalker-cop-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m2275lambda$buildDownloadPage$64$rustalkercopLauncherActivity(View view) {
        pasteLink();
    }

    /* renamed from: lambda$buildDownloadPage$65$ru-stalker-cop-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m2276lambda$buildDownloadPage$65$rustalkercopLauncherActivity(View view) {
        if (DownloadService.state.running) {
            stopDownload();
        } else {
            startDownload();
        }
    }

    private void updateFound() {
        String str;
        final TextView textView = this.dlFound;
        if (textView == null) {
            return;
        }
        final File file = this.gameDir;
        final int i = this.fileCheckNumber + 1;
        this.fileCheckNumber = i;
        if (file != null) {
            str = "Проверяю папку " + file.getAbsolutePath() + " и ищу полную копию игры…";
        } else {
            str = "Ищу файлы игры в памяти телефона…";
        }
        textView.setText(str);
        new Thread(new Runnable() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda86
            @Override // java.lang.Runnable
            public final void run() {
                LauncherActivity.this.m2354lambda$updateFound$67$rustalkercopLauncherActivity(file, i, textView);
            }
        }, "find-game").start();
    }

    /* renamed from: lambda$updateFound$67$ru-stalker-cop-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m2354lambda$updateFound$67$rustalkercopLauncherActivity(File file, final int i, final TextView textView) {
        boolean z = file != null && GameFiles.archiveCount(file) >= GameFiles.FULL_ARCHIVES && GameFiles.checkArchives(file) == null;
        File findGameDir = z ? file : GameFiles.findGameDir(this, SERVER);
        final File file2 = (file == null || GameFiles.archiveCount(file) <= GameFiles.archiveCount(findGameDir)) ? findGameDir : file;
        String str = null;
        final String restoreLevelsDb0 = file2 == null ? null : GameFiles.restoreLevelsDb0(file2);
        boolean z2 = file2 != null && GameFiles.archiveCount(file2) >= GameFiles.FULL_ARCHIVES;
        if (z2 && !z) {
            str = GameFiles.checkArchives(file2);
        }
        boolean z3 = z2 && str == null;
        if (file2 == null) {
            str = "Файлов «Зова Припяти» в памяти не нашли. Если вы их уже скопировали — нужны папки resources, levels, localization и patches в одной папке, например " + GameFiles.storageRoot().getAbsolutePath() + "/Download/" + downloadDir().getName() + ". Переименовывать папки внутри не нужно. Если скопировали в другое место — нажмите «Указать папку».";
        } else if (z3) {
            str = "Игра найдена: " + file2.getAbsolutePath() + ". Ссылка не нужна — вернитесь назад и нажмите «Играть».";
        } else if (str == null) {
            str = "Нашли папку " + file2.getAbsolutePath() + ", но игра скопирована не полностью: " + GameFiles.lackSummary(file2) + " (найдено " + GameFiles.archiveCount(file2) + " из " + GameFiles.FULL_ARCHIVES + "). Докопируйте недостающее с компьютера целиком (не по одному файлу) — ссылка не нужна. Если полная копия лежит в другом месте — нажмите «Указать папку».";
        }
        final String str2 = str;
        final boolean z4 = z3;
        runOnUiThread(new Runnable() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda32
            @Override // java.lang.Runnable
            public final void run() {
                LauncherActivity.this.m2353lambda$updateFound$66$rustalkercopLauncherActivity(i, textView, z4, file2, restoreLevelsDb0, str2);
            }
        });
    }

    /* renamed from: lambda$updateFound$66$ru-stalker-cop-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m2353lambda$updateFound$66$rustalkercopLauncherActivity(int i, TextView textView, boolean z, File file, String str, String str2) {
        if (isFinishing() || isDestroyed() || i != this.fileCheckNumber || this.dlFound != textView) {
            return;
        }
        if (z && !file.getAbsolutePath().equals(this.prefs.getString("game_dir", null))) {
            this.prefs.edit().putString("game_dir", file.getAbsolutePath()).apply();
            if (!isFinishing() && !isDestroyed()) {
                refresh();
            }
        }
        TextView textView2 = this.dlFound;
        if (textView2 != null) {
            if (str != null) {
                str2 = str + "\n\n" + str2;
            }
            textView2.setText(str2);
        }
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
        if (trim.isEmpty()) {
            this.dlError.setText("Вставьте ссылку на свою копию игры.");
            this.dlError.setVisibility(0);
            return;
        }
        this.prefs.edit().putString("dl_link", trim).apply();
        if (Build.VERSION.SDK_INT >= 33 && checkSelfPermission("android.permission.POST_NOTIFICATIONS") != 0) {
            requestPermissions(new String[]{"android.permission.POST_NOTIFICATIONS"}, 2);
        }
        Intent putExtra = new Intent(this, (Class<?>) DownloadService.class).setAction("ru.stalker.cop.download.START").putExtra("link", trim).putExtra("dir", downloadDir().getAbsolutePath());
        DownloadService.state.running = true;
        DownloadService.state.error = null;
        DownloadService.state.finished = SERVER;
        DownloadService.state.status = "Проверяю ссылку…";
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
        Intent putExtra = new Intent(this, (Class<?>) DownloadService.class).setAction("ru.stalker.cop.download.START").putExtra("dir", this.gameDir.getAbsolutePath()).putExtra("mod", str).putExtra("parts", str2);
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
    public void startMpDownload(List<String> list) {
        if (this.gameDir == null || DownloadService.state.running || list.isEmpty()) {
            return;
        }
        if (Build.VERSION.SDK_INT >= 33 && checkSelfPermission("android.permission.POST_NOTIFICATIONS") != 0) {
            requestPermissions(new String[]{"android.permission.POST_NOTIFICATIONS"}, 2);
        }
        Intent putExtra = new Intent(this, (Class<?>) DownloadService.class).setAction("ru.stalker.cop.download.START").putExtra("dir", this.gameDir.getAbsolutePath()).putExtra("maps", String.join(",", list));
        DownloadService.state.running = true;
        DownloadService.state.mod = "mp";
        DownloadService.state.error = null;
        DownloadService.state.finished = SERVER;
        DownloadService.State state = DownloadService.state;
        DownloadService.state.total = 0L;
        state.done = 0L;
        DownloadService.state.status = "Получаю список карт…";
        startForegroundService(putExtra);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void onModeChanged() {
        ShopPage shopPage = this.shopUi;
        if (shopPage != null) {
            shopPage.modeChanged();
        }
        SettingsPage settingsPage = this.settingsUi;
        if (settingsPage != null) {
            settingsPage.reload();
        }
        refreshModeLabel();
        refresh();
    }

    private void refreshModeLabel() {
        CopHome.Hud hud = this.home;
        if (hud == null || hud.mode == null) {
            return;
        }
        boolean gunslinger = GameFiles.gunslinger(this.gameDir);
        boolean z = this.home.update != null && this.home.update.getVisibility() == 0;
        boolean active = CocFiles.active(this.gameDir);
        this.home.mode.setText(active ? "·  CALL OF CHERNOBYL 1.4.22" : gunslinger ? "·  С МОДОМ «ГАНСЛИНГЕР»" : "");
        this.home.mode.setVisibility((!(gunslinger || active) || z) ? 8 : 0);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void stopDownload() {
        startService(new Intent(this, (Class<?>) DownloadService.class).setAction("ru.stalker.cop.download.STOP"));
        DownloadService.state.status = "Останавливаю…";
    }

    private void updateMainButton() {
        String str;
        String str2;
        DownloadService.State state = DownloadService.state;
        long j = state.done;
        long j2 = state.total;
        if (state.running) {
            boolean equals = "mp".equals(state.mod);
            if (equals) {
                str = "Карты ";
            } else {
                str = state.mod != null ? "Мод " : "Загрузка ";
            }
            TextView textView = this.playButton;
            if (j2 > 0) {
                str2 = str + Math.min(100L, (j * 100) / j2) + "%";
            } else {
                str2 = equals ? "Загрузка карт…" : state.mod != null ? "Загрузка мода…" : "Загрузка…";
            }
            textView.setText(str2);
            return;
        }
        this.playButton.setText(this.playMode ? RemoteConfig.text(this, "main.play", "Играть") : "Как установить");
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
        this.dlHelp.setText("Подходят: папка или zip-архив на Яндекс Диске; zip-архив на Гугл Диске с доступом по ссылке; прямая ссылка на zip или на папку на своём сервере. Нужны папки resources, levels, localization и patches из вашей копии «Зова Припяти» 1.6.02 — около 4,5 ГБ (папки bin и mp не нужны, их загрузка пропустит). Загрузка идёт в фоне и после обрыва продолжается. Файлы сохраняются в " + downloadDir().getAbsolutePath() + ".");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showCopyHelp() {
        showText("Как установить игру", "Порту нужна ваша копия «S.T.A.L.K.E.R.: Зов Припяти» версии 1.6.02 (Стим, ГОГ или диск).\n\nСкопируйте из папки игры на компьютере в одну папку в памяти телефона четыре папки: resources, levels, localization и patches (около 4,5 ГБ). Папки bin и mp не нужны.\n\nНапример: " + GameFiles.storageRoot().getAbsolutePath() + "/Download/S.T.A.L.K.E.R. Call of Pripyat\n\nЛаунчер найдёт папку сам, или укажите её в настройках.\n\nФайлы игры мы не раздаём. Нет компьютера — попросите того, у кого он есть: эти папки берутся только из установленной игры. Перенести можно по проводу или через облако (Яндекс Диск: загрузить на компьютере, скачать в приложении Диска на телефон). Русская озвучка и текст — только из русского издания.", null);
    }

    private AlertDialog.Builder dialog() {
        return new AlertDialog.Builder(this, android.R.style.Theme.DeviceDefault.Dialog.Alert);
    }

    private void showStaticLightNotice() {
        final File file = this.gameDir;
        dialog().setTitle("Освещение — статическое").setMessage("Чтобы игра шла быстрее, освещение переключено на статическое: по отчётам игроков на таких видеочипах это в полтора–два раза больше кадров в секунду.\n\nЕсли вам дороже динамические тени и свет фонаря — верните прежнее. Переключить можно и позже: Настройки → Свет и тени → Освещение.").setPositiveButton("Хорошо", (DialogInterface.OnClickListener) null).setNegativeButton("Вернуть динамическое", new DialogInterface.OnClickListener() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda6
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                LauncherActivity.this.m2347lambda$showStaticLightNotice$68$rustalkercopLauncherActivity(file, dialogInterface, i);
            }
        }).show();
    }

    /* renamed from: lambda$showStaticLightNotice$68$ru-stalker-cop-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m2347lambda$showStaticLightNotice$68$rustalkercopLauncherActivity(File file, DialogInterface dialogInterface, int i) {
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
            str = GameFiles.storageRoot().getAbsolutePath() + "/Download/S.T.A.L.K.E.R. Call of Pripyat";
        }
        editText.setText(str);
        dialog().setTitle("Папка с «Зовом Припяти»").setView(editText).setPositiveButton("OK", new DialogInterface.OnClickListener() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda63
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                LauncherActivity.this.m2268lambda$askDir$69$rustalkercopLauncherActivity(editText, dialogInterface, i);
            }
        }).setNegativeButton("Отмена", (DialogInterface.OnClickListener) null).show();
    }

    /* renamed from: lambda$askDir$69$ru-stalker-cop-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m2268lambda$askDir$69$rustalkercopLauncherActivity(EditText editText, DialogInterface dialogInterface, int i) {
        File normalizeDir = GameFiles.normalizeDir(editText.getText().toString());
        if (GameFiles.archiveCount(normalizeDir) > 0) {
            this.prefs.edit().putString("game_dir", normalizeDir.getAbsolutePath()).apply();
        } else {
            Toast.makeText(this, "В " + String.valueOf(normalizeDir) + " нет файлов «Зова Припяти» (resources/configs.db)", 1).show();
        }
        refresh();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showLog() {
        File file = this.gameDir;
        showText("Журнал запуска", file == null ? "Папка игры не выбрана." : GameFiles.tail(GameFiles.lastLog(file), 120), this.gameDir == null ? null : new LauncherActivity$$ExternalSyntheticLambda28(this));
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* renamed from: showCoopEnded, reason: merged with bridge method [inline-methods] and merged with bridge method [inline-methods] */
    public void m2308lambda$onResume$12$rustalkercopLauncherActivity(String str) {
        if (isFinishing() || isDestroyed()) {
            return;
        }
        dialog().setTitle("Отряд распущен").setMessage(str).setPositiveButton("К отрядам", new DialogInterface.OnClickListener() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda57
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                LauncherActivity.this.m2340lambda$showCoopEnded$70$rustalkercopLauncherActivity(dialogInterface, i);
            }
        }).setNegativeButton("Закрыть", (DialogInterface.OnClickListener) null).show();
    }

    /* renamed from: lambda$showCoopEnded$70$ru-stalker-cop-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m2340lambda$showCoopEnded$70$rustalkercopLauncherActivity(DialogInterface dialogInterface, int i) {
        if (this.socialUi != null) {
            showPage(this.socialPage);
            this.socialUi.openCoop();
        }
    }

    private void showText(String str, String str2) {
        showText(str, str2, null);
    }

    private void showText(String str, String str2, final Runnable runnable) {
        TextView textView = new TextView(this) { // from class: ru.stalker.cop.LauncherActivity.14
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
        scrollView.post(new Runnable() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda65
            @Override // java.lang.Runnable
            public final void run() {
                scrollView.fullScroll(130);
            }
        });
        AlertDialog.Builder positiveButton = dialog().setTitle(str).setView(scrollView).setPositiveButton("Закрыть", (DialogInterface.OnClickListener) null);
        if (runnable != null) {
            positiveButton.setNeutralButton("Отправить разработчику", new DialogInterface.OnClickListener() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda66
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i) {
                    runnable.run();
                }
            });
        }
        positiveButton.show();
    }

    private /* synthetic */ void lambda$showText$72(String str, String str2, DialogInterface dialogInterface, int i) {
        ClipboardManager clipboardManager = (ClipboardManager) getSystemService("clipboard");
        if (clipboardManager != null) {
            clipboardManager.setPrimaryClip(ClipData.newPlainText(str, str2));
        }
        Toast.makeText(this, "Скопировано — вставьте в сообщение нам в Телеграм", 1).show();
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
        new Thread(new Runnable() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda29
            @Override // java.lang.Runnable
            public final void run() {
                LauncherActivity.this.m2287lambda$coopSocialTest$76$rustalkercopLauncherActivity(str2, str);
            }
        }, "coop-social-test").start();
    }

    /* JADX WARN: Code restructure failed: missing block: B:70:0x015d, code lost:
    
        if (r10.optBoolean("ready") == false) goto L59;
     */
    /* JADX WARN: Code restructure failed: missing block: B:71:0x015f, code lost:
    
        r2 = true;
     */
    /* renamed from: lambda$coopSocialTest$76$ru-stalker-cop-LauncherActivity, reason: not valid java name */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    /* synthetic */ void m2287lambda$coopSocialTest$76$rustalkercopLauncherActivity(final java.lang.String r19, java.lang.String r20) {
        /*
            Method dump skipped, instructions count: 444
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.cop.LauncherActivity.m2287lambda$coopSocialTest$76$rustalkercopLauncherActivity(java.lang.String, java.lang.String):void");
    }

    /* renamed from: lambda$coopSocialTest$74$ru-stalker-cop-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m2285lambda$coopSocialTest$74$rustalkercopLauncherActivity() {
        this.autoplay = true;
        refresh();
    }

    /* renamed from: lambda$coopSocialTest$75$ru-stalker-cop-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m2286lambda$coopSocialTest$75$rustalkercopLauncherActivity(JSONObject jSONObject, String str) {
        String startCoop = jSONObject == null ? "нет отряда" : startCoop(jSONObject, str);
        if (startCoop != null) {
            Log.w("StalkerCoop", "test: " + startCoop);
        }
    }

    static String coopOtherGame(JSONObject jSONObject) {
        String optString = jSONObject.optString("game", "");
        if (optString.isEmpty() || "cop".equals(optString)) {
            return null;
        }
        return "Этот отряд собран в " + SocialPage.gameIn(optString) + " — войти в него можно только из лаунчера " + SocialPage.gameOf(optString) + ". Здесь соберите свой отряд или вступите в отряд " + SocialPage.gameOf("cop");
    }

    private void restoreOwnGunslinger() {
        if (this.prefs.contains("gunslinger_mode_own")) {
            boolean z = this.prefs.getBoolean("gunslinger_mode_own", SERVER);
            this.prefs.edit().putBoolean("gunslinger_mode", z).remove("gunslinger_mode_own").apply();
            GameFiles.gunslingerChosen = z;
        }
    }

    private void answerHelp(final int i) {
        Toast.makeText(this, "Идём на помощь — вступаем в отряд…", 0).show();
        new Thread(new Runnable() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda31
            @Override // java.lang.Runnable
            public final void run() {
                LauncherActivity.this.m2267lambda$answerHelp$78$rustalkercopLauncherActivity(i);
            }
        }, "help-answer").start();
    }

    /* renamed from: lambda$answerHelp$78$ru-stalker-cop-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m2267lambda$answerHelp$78$rustalkercopLauncherActivity(int i) {
        final String str;
        String str2;
        final JSONObject jSONObject;
        int i2 = 0;
        while (true) {
            str = null;
            if (i2 >= 60) {
                break;
            }
            try {
                if (this.gameDir != null) {
                    break;
                }
                Thread.sleep(500L);
                i2++;
            } catch (Exception unused) {
                str2 = "Нет связи с сервером";
            }
        }
        SocialApi.init(this, this.gameDir == null ? null : new File(new File(GameFiles.ownDir(this.gameDir), "appdata"), "shop"));
        ShopApi.Reply post = SocialApi.post("help", SocialApi.body("action", "answer", "help", Integer.valueOf(i)));
        if (post == null || !post.ok()) {
            str2 = HelpCall.errorText(post);
            str = str2;
            jSONObject = null;
            runOnUiThread(new Runnable() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda84
                @Override // java.lang.Runnable
                public final void run() {
                    LauncherActivity.this.m2266lambda$answerHelp$77$rustalkercopLauncherActivity(jSONObject, str);
                }
            });
        }
        jSONObject = post.body.optJSONObject("room");
        runOnUiThread(new Runnable() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda84
            @Override // java.lang.Runnable
            public final void run() {
                LauncherActivity.this.m2266lambda$answerHelp$77$rustalkercopLauncherActivity(jSONObject, str);
            }
        });
    }

    /* renamed from: lambda$answerHelp$77$ru-stalker-cop-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m2266lambda$answerHelp$77$rustalkercopLauncherActivity(JSONObject jSONObject, String str) {
        if (jSONObject != null) {
            m2352lambda$startHelp$79$rustalkercopLauncherActivity(jSONObject.toString());
            return;
        }
        if (str == null) {
            str = "Отряд уже распущен";
        }
        Toast.makeText(this, str, 1).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* renamed from: startHelp, reason: merged with bridge method [inline-methods] and merged with bridge method [inline-methods] and merged with bridge method [inline-methods] */
    public void m2352lambda$startHelp$79$rustalkercopLauncherActivity(final String str) {
        if (this.gameDir == null) {
            int i = this.helpTries;
            this.helpTries = i + 1;
            if (i < 60) {
                getWindow().getDecorView().postDelayed(new Runnable() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda5
                    @Override // java.lang.Runnable
                    public final void run() {
                        LauncherActivity.this.m2352lambda$startHelp$79$rustalkercopLauncherActivity(str);
                    }
                }, 500L);
                return;
            }
        }
        this.helpTries = 0;
        try {
            JSONObject jSONObject = new JSONObject(str);
            String str2 = "";
            JSONArray optJSONArray = jSONObject.optJSONArray("members");
            String id = SocialApi.id(this);
            for (int i2 = 0; optJSONArray != null && i2 < optJSONArray.length(); i2++) {
                if (id.equals(optJSONArray.optJSONObject(i2).optString("id"))) {
                    str2 = optJSONArray.optJSONObject(i2).optString("nick");
                }
            }
            String startCoop = startCoop(jSONObject, str2);
            if (startCoop != null) {
                Toast.makeText(this, startCoop, 1).show();
            }
        } catch (Exception unused) {
            Toast.makeText(this, "Не удалось войти в отряд", 1).show();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String startCoop(JSONObject jSONObject, String str) {
        View view;
        if (CocFiles.chosen) {
            return "Для сетевого боя или отряда выключите Call of Chernobyl в разделе «Моды»";
        }
        String coopOtherGame = coopOtherGame(jSONObject);
        if (coopOtherGame != null) {
            return coopOtherGame;
        }
        if (this.gameDir == null) {
            return "Сначала установите игру";
        }
        if (this.starting) {
            return "Игра уже запускается";
        }
        String optString = jSONObject.optString("mode");
        String dmMap = CoopApi.dmMap(optString);
        if (dmMap != null && !GameFiles.dmMapExists(this.gameDir, dmMap)) {
            return "Нет сетевой карты «" + GameFiles.dmMapName(dmMap) + "» — скачайте её в окне «Сетевая игра»";
        }
        boolean coopModeGs = GameFiles.coopModeGs(optString);
        if (coopModeGs && GameFiles.gunslingerStatus(this.gameDir) != 1) {
            return "Отряд играет с модом «Ганслингер» — установите его в разделе «Моды»";
        }
        if (coopModeGs) {
            String substring = optString.length() > 3 ? optString.substring(3) : "";
            String gunslingerAddons = GameFiles.gunslingerAddons(this.gameDir);
            if (!substring.equals(gunslingerAddons)) {
                return "Дополнения «Ганслингера» должны быть как у командира: " + GameFiles.gunslingerAddonNames(substring) + ". У вас: " + GameFiles.gunslingerAddonNames(gunslingerAddons) + ". Настройте их в разделе «Моды»";
            }
        }
        if (GameFiles.gunslingerChosen != coopModeGs) {
            if (!this.prefs.contains("gunslinger_mode_own")) {
                this.prefs.edit().putBoolean("gunslinger_mode_own", GameFiles.gunslingerChosen).apply();
            }
            GameFiles.gunslingerChosen = coopModeGs;
            this.prefs.edit().putBoolean("gunslinger_mode", coopModeGs).apply();
        }
        Bundle bundle = new Bundle();
        bundle.putString("coop_role", "host".equals(jSONObject.optString("role")) ? "host" : "guest");
        bundle.putString("coop_room", jSONObject.optString("id"));
        bundle.putString("coop_key", jSONObject.optString("key"));
        String optString2 = jSONObject.optString("relay", "stalker-mobile.ru:5450");
        File file = new File(GameFiles.appdata(this.gameDir), "shop");
        if (ShopApi.devDevice() && !ShopApi.base(file).equals("https://stalker-mobile.ru/api/shop/")) {
            optString2 = "10.0.2.2:5450";
        }
        bundle.putString("coop_relay", optString2);
        bundle.putString("coop_nick", str);
        bundle.putString("coop_mode", optString);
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
            this.launchGuide = dialog().setTitle("Первый запуск · Зов Припяти").setMessage("1. Нужны папки resources, levels, localization и patches из вашей копии 1.6.02. Они занимают около 4,5 ГБ." + format + "\n\n2. Откройте способы установки или укажите папку с уже скопированной игрой.\n\n3. Вернитесь к кнопке «Играть». Лаунчер проверит файлы и запустит игру.").setPositiveButton("Способы установки", new DialogInterface.OnClickListener() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda23
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i) {
                    LauncherActivity.this.m2341lambda$showFirstLaunchGuide$80$rustalkercopLauncherActivity(dialogInterface, i);
                }
            }).setNeutralButton("Указать папку", new DialogInterface.OnClickListener() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda24
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i) {
                    LauncherActivity.this.m2342lambda$showFirstLaunchGuide$81$rustalkercopLauncherActivity(dialogInterface, i);
                }
            }).setNegativeButton("Позже", (DialogInterface.OnClickListener) null).show();
        }
        return z;
    }

    /* renamed from: lambda$showFirstLaunchGuide$80$ru-stalker-cop-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m2341lambda$showFirstLaunchGuide$80$rustalkercopLauncherActivity(DialogInterface dialogInterface, int i) {
        this.prefs.edit().putBoolean("setup_guide_seen", true).apply();
        showPage(this.downloadPage);
    }

    /* renamed from: lambda$showFirstLaunchGuide$81$ru-stalker-cop-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m2342lambda$showFirstLaunchGuide$81$rustalkercopLauncherActivity(DialogInterface dialogInterface, int i) {
        this.prefs.edit().putBoolean("setup_guide_seen", true).apply();
        showPage(this.downloadPage);
        askDir();
    }

    private boolean showLowRamGuide() {
        if (this.coopExtras == null && this.testArgs == null && !this.prefs.getBoolean("low_ram_guide_seen", SERVER)) {
            AlertDialog alertDialog = this.launchGuide;
            if (alertDialog != null && alertDialog.isShowing()) {
                return true;
            }
            long j = GameFiles.totalRam(this);
            if (j > 0 && j <= 4294967296L) {
                this.launchGuide = dialog().setTitle("Мало оперативной памяти").setMessage("На этом устройстве Андроид может закрыть игру, особенно после сворачивания. Закройте лишние приложения. Если игра продолжает закрываться, снизьте качество текстур в настройках графики.").setPositiveButton("Играть", new DialogInterface.OnClickListener() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda42
                    @Override // android.content.DialogInterface.OnClickListener
                    public final void onClick(DialogInterface dialogInterface, int i) {
                        LauncherActivity.this.m2343lambda$showLowRamGuide$82$rustalkercopLauncherActivity(dialogInterface, i);
                    }
                }).setNegativeButton("Позже", (DialogInterface.OnClickListener) null).show();
                return true;
            }
        }
        return SERVER;
    }

    /* renamed from: lambda$showLowRamGuide$82$ru-stalker-cop-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m2343lambda$showLowRamGuide$82$rustalkercopLauncherActivity(DialogInterface dialogInterface, int i) {
        this.prefs.edit().putBoolean("low_ram_guide_seen", true).apply();
        play();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void chooseModZip() {
        if (this.gameDir == null) {
            Toast.makeText(this, "Сначала укажите папку игры", 1).show();
            return;
        }
        if (this.importingMod || this.starting || gameProcessAlive() || DownloadService.state.running) {
            Toast.makeText(this, "Закройте игру и дождитесь текущей загрузки", 1).show();
        } else {
            dialog().setTitle("Добавить мод из ZIP").setMessage("Выберите ZIP с папкой gamedata для обычной игры. Сторонние моды могут отключить рейтинг. Уже установленные и служебные файлы порта сохранятся.").setPositiveButton("Выбрать ZIP", new DialogInterface.OnClickListener() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda99
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i) {
                    LauncherActivity.this.m2283lambda$chooseModZip$83$rustalkercopLauncherActivity(dialogInterface, i);
                }
            }).setNegativeButton("Отмена", (DialogInterface.OnClickListener) null).show();
        }
    }

    /* renamed from: lambda$chooseModZip$83$ru-stalker-cop-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m2283lambda$chooseModZip$83$rustalkercopLauncherActivity(DialogInterface dialogInterface, int i) {
        try {
            startActivityForResult(new Intent("android.intent.action.OPEN_DOCUMENT").setType("application/zip").addCategory("android.intent.category.OPENABLE"), REQ_MOD_ZIP);
        } catch (ActivityNotFoundException unused) {
            Toast.makeText(this, "На телефоне нет приложения для выбора файла", 1).show();
        }
    }

    private void installModZip(final Uri uri) {
        final File file = this.gameDir;
        if (file == null || this.importingMod || this.starting || gameProcessAlive() || DownloadService.state.running) {
            Toast.makeText(this, "Проверьте папку игры и завершите текущие операции", 1).show();
            return;
        }
        this.importingMod = true;
        Toast.makeText(this, "Проверяем архив и устанавливаем мод…", 1).show();
        new Thread(new Runnable() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda81
            @Override // java.lang.Runnable
            public final void run() {
                LauncherActivity.this.m2299lambda$installModZip$85$rustalkercopLauncherActivity(uri, file);
            }
        }, "game-zip-mod").start();
    }

    /* renamed from: lambda$installModZip$85$ru-stalker-cop-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m2299lambda$installModZip$85$rustalkercopLauncherActivity(Uri uri, File file) {
        final String str;
        final boolean z;
        InputStream openInputStream;
        try {
            openInputStream = getContentResolver().openInputStream(uri);
            try {
            } finally {
            }
        } catch (IOException | RuntimeException e) {
            str = "Проверьте формат ZIP, свободное место и файлы игры. " + (e.getMessage() == null ? "" : e.getMessage());
            z = SERVER;
        }
        if (openInputStream == null) {
            throw new IOException("Не удалось открыть ZIP");
        }
        str = "Файлов добавлено: " + LooseZipImport.install(openInputStream, new File(file, "openxray"), getAssets()) + ". Папка: " + new File(file, "openxray/gamedata").getAbsolutePath();
        if (openInputStream != null) {
            openInputStream.close();
        }
        z = true;
        runOnUiThread(new Runnable() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda12
            @Override // java.lang.Runnable
            public final void run() {
                LauncherActivity.this.m2298lambda$installModZip$84$rustalkercopLauncherActivity(z, str);
            }
        });
    }

    /* renamed from: lambda$installModZip$84$ru-stalker-cop-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m2298lambda$installModZip$84$rustalkercopLauncherActivity(boolean z, String str) {
        this.importingMod = SERVER;
        if (isFinishing() || isDestroyed()) {
            return;
        }
        showText(z ? "Мод установлен" : "Не удалось установить мод", str);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void play() {
        if (this.importingMod) {
            Toast.makeText(this, "Дождитесь установки мода", 1).show();
            return;
        }
        if (this.starting || this.gameDir == null || isFinishing() || isDestroyed() || clonerNotice(this.gameDir) || showLowRamGuide()) {
            return;
        }
        this.starting = true;
        this.playButton.setEnabled(SERVER);
        this.playButton.setAlpha(0.45f);
        final File file = this.gameDir;
        final int[] renderSize = renderSize();
        this.statusText.setTextColor(CREAM);
        this.statusText.setText("Подготовка…");
        new Thread(new Runnable() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda2
            @Override // java.lang.Runnable
            public final void run() {
                LauncherActivity.this.m2321lambda$play$94$rustalkercopLauncherActivity(file, renderSize);
            }
        }, "prepare").start();
    }

    /* renamed from: lambda$play$94$ru-stalker-cop-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m2321lambda$play$94$rustalkercopLauncherActivity(final File file, final int[] iArr) {
        final boolean[] zArr = {SERVER};
        final String checkMixed = GameFiles.checkMixed(file, zArr);
        int hashCode = (file.getAbsolutePath() + checkMixed).hashCode();
        StringBuilder sb = new StringBuilder("mixed_ok_");
        sb.append(hashCode);
        final String sb2 = sb.toString();
        if (checkMixed != null && (zArr[0] || !this.prefs.getBoolean(sb2, SERVER))) {
            runOnUiThread(new Runnable() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda33
                @Override // java.lang.Runnable
                public final void run() {
                    LauncherActivity.this.m2314lambda$play$87$rustalkercopLauncherActivity(zArr, checkMixed, sb2);
                }
            });
            return;
        }
        final String checkArchives = GameFiles.checkArchives(file);
        if (checkArchives != null) {
            runOnUiThread(new Runnable() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda34
                @Override // java.lang.Runnable
                public final void run() {
                    LauncherActivity.this.m2315lambda$play$88$rustalkercopLauncherActivity(checkArchives);
                }
            });
            return;
        }
        try {
            LooseZipImport.finishPending(new File(file, "openxray"), getAssets());
            shopPacksBeforeStart(file);
            try {
                GameFiles.prepare(this, file, iArr[0], iArr[1], new GameFiles.Progress() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda36
                    @Override // ru.stalker.cop.GameFiles.Progress
                    public final void onProgress(String str) {
                        LauncherActivity.this.m2318lambda$play$91$rustalkercopLauncherActivity(str);
                    }
                });
                final boolean hasMods = CrashReporter.hasMods(this, file);
                runOnUiThread(new Runnable() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda38
                    @Override // java.lang.Runnable
                    public final void run() {
                        LauncherActivity.this.m2320lambda$play$93$rustalkercopLauncherActivity(file, hasMods, iArr);
                    }
                });
            } catch (Exception e) {
                runOnUiThread(new Runnable() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda37
                    @Override // java.lang.Runnable
                    public final void run() {
                        LauncherActivity.this.m2319lambda$play$92$rustalkercopLauncherActivity(e);
                    }
                });
            }
        } catch (IOException e2) {
            runOnUiThread(new Runnable() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda35
                @Override // java.lang.Runnable
                public final void run() {
                    LauncherActivity.this.m2316lambda$play$89$rustalkercopLauncherActivity(e2);
                }
            });
        }
    }

    /* renamed from: lambda$play$87$ru-stalker-cop-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m2314lambda$play$87$rustalkercopLauncherActivity(boolean[] zArr, String str, final String str2) {
        this.starting = SERVER;
        refresh();
        this.statusText.setText(zArr[0] ? "Выбрана папка другой игры — запуск отменён" : "В папке игры лишние архивы — запуск отменён");
        this.statusText.setTextColor(WARN);
        startFailToast();
        AlertDialog.Builder positiveButton = dialog().setTitle(zArr[0] ? "Папка другой игры" : "Лишние файлы в папке игры").setMessage(str).setPositiveButton("Понятно", (DialogInterface.OnClickListener) null);
        if (!zArr[0]) {
            positiveButton.setNegativeButton("Запустить всё равно", new DialogInterface.OnClickListener() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda4
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i) {
                    LauncherActivity.this.m2313lambda$play$86$rustalkercopLauncherActivity(str2, dialogInterface, i);
                }
            });
        }
        positiveButton.show();
    }

    /* renamed from: lambda$play$86$ru-stalker-cop-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m2313lambda$play$86$rustalkercopLauncherActivity(String str, DialogInterface dialogInterface, int i) {
        this.prefs.edit().putBoolean(str, true).apply();
        play();
    }

    /* renamed from: lambda$play$88$ru-stalker-cop-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m2315lambda$play$88$rustalkercopLauncherActivity(String str) {
        this.starting = SERVER;
        refresh();
        this.statusText.setText("Файлы игры повреждены — запуск отменён");
        this.statusText.setTextColor(WARN);
        showText("Файлы игры повреждены", str);
    }

    /* renamed from: lambda$play$89$ru-stalker-cop-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m2316lambda$play$89$rustalkercopLauncherActivity(IOException iOException) {
        this.starting = SERVER;
        refresh();
        if (isFinishing() || isDestroyed()) {
            return;
        }
        showText("Установка мода прервана", iOException.getMessage());
    }

    /* renamed from: lambda$play$90$ru-stalker-cop-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m2317lambda$play$90$rustalkercopLauncherActivity(String str) {
        this.statusText.setText(str);
    }

    /* renamed from: lambda$play$91$ru-stalker-cop-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m2318lambda$play$91$rustalkercopLauncherActivity(final String str) {
        runOnUiThread(new Runnable() { // from class: ru.stalker.cop.LauncherActivity$$ExternalSyntheticLambda43
            @Override // java.lang.Runnable
            public final void run() {
                LauncherActivity.this.m2317lambda$play$90$rustalkercopLauncherActivity(str);
            }
        });
    }

    /* renamed from: lambda$play$92$ru-stalker-cop-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m2319lambda$play$92$rustalkercopLauncherActivity(Exception exc) {
        this.statusText.setText("Ошибка подготовки: " + exc.getMessage());
        this.statusText.setTextColor(WARN);
        startFailToast();
        this.starting = SERVER;
        refresh();
    }

    /* renamed from: lambda$play$93$ru-stalker-cop-LauncherActivity, reason: not valid java name */
    /* synthetic */ void m2320lambda$play$93$rustalkercopLauncherActivity(File file, boolean z, int[] iArr) {
        this.statusText.setText("Запуск движка…");
        StringBuilder sb = new StringBuilder("-nosplash -force_flushlog");
        if (this.prefs.getBoolean("no_gl_thread", SERVER)) {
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
        boolean gunslinger = GameFiles.gunslinger(file);
        if (CocFiles.active(file)) {
            sb.append(" -coc -unlock_game_mode");
        }
        if (gunslinger) {
            sb.append(" -gunslinger");
        }
        if (gunslinger && this.prefs.getBoolean("gs_hardcore", SERVER)) {
            sb.append(" -gs_hardcore");
        }
        if (z) {
            sb.append(" -modded");
        }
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
        this.testArgs = null;
        Intent intent = new Intent(this, (Class<?>) GameActivity.class);
        intent.putExtra("fsltx", GameFiles.fsgameFile(file).getAbsolutePath());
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
        if (getIntent().hasExtra("talk_demo")) {
            intent.putExtra("talk_demo", getIntent().getStringExtra("talk_demo"));
        }
        if (CrashReporter.allowed(this.prefs)) {
            intent.putExtra("install_id", CrashReporter.installId(this.prefs));
        }
        intent.putExtra("btn_scale", this.prefs.getInt("btn_scale", 100) / 100.0f);
        intent.putExtra("btn_alpha", this.prefs.getInt("btn_alpha", 55) / 100.0f);
        intent.putExtra("width", iArr[2] != 0 ? iArr[0] : 0);
        intent.putExtra("height", iArr[2] != 0 ? iArr[1] : 0);
        intent.putExtra("crash_file", GameFiles.crashFile(file).getAbsolutePath());
        intent.putExtra("shop_dir", new File(GameFiles.appdata(file), "shop").getAbsolutePath());
        String audioDrivers = audioDrivers();
        if (audioDrivers != null) {
            intent.putExtra("audio_drivers", audioDrivers);
        }
        String uiRender = uiRender();
        if (uiRender != null) {
            intent.putExtra("ui_render", uiRender);
        }
        intent.putExtra("gpu", this.prefs.getString("gpu_renderer", ""));
        intent.putExtra("help_off", CocFiles.chosen);
        intent.putExtra("help_mode", GameFiles.coopMode(file));
        if (isFinishing() || isDestroyed()) {
            this.starting = SERVER;
            return;
        }
        this.prefs.edit().putLong("launched_at", System.currentTimeMillis()).putString("launched_ver", UpdateChecker.installedVersion(this)).apply();
        Toast.makeText(this, "«Зов Припяти» загружается 1–2 минуты, первый раз после обновления — дольше. Экран может быть тёмным или стоять на месте — это нормально, не закрывайте и не сворачивайте игру.", 1).show();
        this.handedOff = true;
        startActivity(intent);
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
