package ru.stalker.soc;

import android.animation.ValueAnimator;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Outline;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.media.AudioDeviceCallback;
import android.media.AudioDeviceInfo;
import android.media.AudioManager;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.PowerManager;
import android.os.Process;
import android.os.SystemClock;
import android.system.Os;
import android.text.SpannableStringBuilder;
import android.view.Display;
import android.view.InputDevice;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.PixelCopy;
import android.view.SurfaceHolder;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewOutlineProvider;
import android.view.WindowInsets;
import android.view.WindowInsetsController;
import android.view.WindowManager;
import android.view.animation.DecelerateInterpolator;
import android.view.animation.LinearInterpolator;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import android.widget.TextView;
import android.widget.Toast;
import java.io.File;
import java.io.FileOutputStream;
import java.io.FileWriter;
import java.io.PrintWriter;
import java.lang.Thread;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Collections;
import java.util.HashSet;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.function.BooleanSupplier;
import java.util.function.Supplier;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import org.json.JSONArray;
import org.json.JSONObject;
import org.libsdl.app.SDLActivity;
import org.libsdl.app.SDLControllerManager;
import org.libsdl.app.SDLSurface;
import ru.stalker.soc.ArenaHud;
import ru.stalker.soc.ControlsPanel;
import ru.stalker.soc.CoopChat;
import ru.stalker.soc.CoopTunnel;
import ru.stalker.soc.FallenPlaque;
import ru.stalker.soc.GameActivity;
import ru.stalker.soc.HelpCall;
import ru.stalker.soc.InvOverlay;
import ru.stalker.soc.LiveHud;
import ru.stalker.soc.ShopApi;
import ru.stalker.soc.ShopMini;
import ru.stalker.soc.ShopPage;
import ru.stalker.soc.SocialApi;
import ru.stalker.soc.SquadHud;
import ru.stalker.soc.TalkOverlay;
import ru.stalker.soc.WarHud;

/* loaded from: classes2.dex */
public class GameActivity extends SDLActivity {
    private static final long COOP_AWAY_MS = 180000;
    private static final String COOP_HOST_CLOSED = "Командир свернул игру и не вернулся (или её закрыла система) — отряд распущен. Когда командир снова будет в Зоне, вступите заново из лобби «Сталкеров».";
    private static final String GAME_TITLE = "ТЕНЬ ЧЕРНОБЫЛЯ";
    private static File activityLog;
    static volatile int coopGuests;
    static final Map<String, Integer> coopPortraits = new ConcurrentHashMap();
    static volatile String coopState = "";
    private static final long t0 = SystemClock.uptimeMillis();
    private boolean acking;
    private ArenaHud arenaHud;
    private long audioRouteSince;
    private TouchControls controls;
    private CoopTunnel coop;
    private CoopChat coopChat;
    private volatile boolean coopEnding;
    private volatile boolean coopHostAway;
    private volatile long coopNoRelaySince;
    private volatile boolean coopNoRelayTold;
    private volatile boolean coopRelayOpen;
    private volatile Thread coopSocial;
    private volatile boolean coopSocialStop;
    private volatile long coopStoppedAt;
    private ControlsPanel ctrlPanel;
    private boolean dmSwitchWatched;
    private FallenPlaque fallen;
    private boolean fetching;
    private Haptics haptics;
    private HelpCall helpCall;
    private InvOverlay inv;
    private boolean invShown;
    private Bitmap lastFrame;
    private LinearLayout layoutChip;
    private LegendBanner legendBanner;
    private File legendFile;
    private int legendN;
    private LiveHud liveHud;
    private int liveN;
    private boolean loadHidControls;
    private MedalToast medalToast;
    private int paceHz;
    private MotionEvent padLastMotion;
    private int padWheelKey;
    private boolean padWheelOpened;
    private File perfFile;
    private int resumeCount;
    private ShopPage shop;
    private TextView shopBalance;
    private ShopPage shopCache;
    private File shopDir;
    private View shopPill;
    private ValueAnimator shopPillAnim;
    private View shopPlate;
    private ShopMini.Teaser shopTeaser;
    private View shopView;
    private View shotCatcher;
    private TextView skipBtn;
    private SquadHud squadHud;
    private TalkOverlay talk;
    private boolean talkShown;
    private long thermalAt;
    private boolean thermalHot;
    private int vibroTick;
    private WarHud warHud;
    private final Handler layoutTick = new Handler(Looper.getMainLooper());
    private final Handler skipTick = new Handler(Looper.getMainLooper());
    private final Runnable skipLoop = new Runnable() { // from class: ru.stalker.soc.GameActivity.2
        @Override // java.lang.Runnable
        public void run() {
            try {
                boolean nativeVideoSkippable = GameActivity.nativeVideoSkippable();
                if (nativeVideoSkippable != (GameActivity.this.skipBtn.getVisibility() == 0)) {
                    GameActivity.this.skipBtn.animate().cancel();
                    if (nativeVideoSkippable) {
                        GameActivity.this.skipBtn.bringToFront();
                        GameActivity.this.skipBtn.setVisibility(0);
                        GameActivity.this.skipBtn.setAlpha(0.0f);
                        GameActivity.this.skipBtn.animate().alpha(1.0f).setDuration(220L).start();
                    } else {
                        GameActivity.this.skipBtn.setVisibility(8);
                    }
                }
                GameActivity.this.skipTick.postDelayed(this, 300L);
            } catch (Throwable unused) {
            }
        }
    };
    private final Runnable layoutLoop = new Runnable() { // from class: ru.stalker.soc.GameActivity.3
        @Override // java.lang.Runnable
        public void run() {
            try {
                int nativeMenuState = GameActivity.nativeMenuState();
                if (GameActivity.this.controls != null) {
                    if ((nativeMenuState & 64) != 0) {
                        if (!GameActivity.this.loadHidControls && GameActivity.this.controls.getVisibility() == 0) {
                            GameActivity.this.loadHidControls = true;
                            GameActivity.this.controls.releaseAll();
                            GameActivity.this.controls.setVisibility(4);
                        }
                    } else if (GameActivity.this.loadHidControls) {
                        GameActivity.this.loadHidControls = false;
                        if (GameActivity.this.controls.getVisibility() == 4) {
                            GameActivity.this.controls.setVisibility(0);
                        }
                    }
                }
                boolean z = (nativeMenuState & 3) == 3 && GameActivity.this.ctrlPanel == null && GameActivity.this.shopView == null && !GameActivity.this.talkShown && !GameActivity.this.invShown && (GameActivity.this.controls == null || !GameActivity.this.controls.isEditing());
                if (z != (GameActivity.this.layoutChip.getVisibility() == 0)) {
                    GameActivity.this.layoutChip.animate().cancel();
                    if (z) {
                        GameActivity.this.layoutChip.setVisibility(0);
                        GameActivity.this.layoutChip.setAlpha(0.0f);
                        GameActivity.this.layoutChip.animate().alpha(1.0f).setDuration(260L).start();
                    } else {
                        GameActivity.this.layoutChip.setVisibility(8);
                    }
                }
                if (z) {
                    GameActivity.this.alignChip();
                }
                GameActivity.this.layoutTick.postDelayed(this, 400L);
            } catch (Throwable unused) {
            }
        }
    };
    private final Runnable startShot = new Runnable() { // from class: ru.stalker.soc.GameActivity$$ExternalSyntheticLambda3
        @Override // java.lang.Runnable
        public final void run() {
            GameActivity.this.hideUiForShot();
        }
    };
    private final List<View> shotHidden = new ArrayList();
    private final Runnable shotKeep = new Runnable() { // from class: ru.stalker.soc.GameActivity.4
        @Override // java.lang.Runnable
        public void run() {
            if (GameActivity.this.shotCatcher == null || GameActivity.mLayout == null) {
                return;
            }
            for (int i = 0; i < GameActivity.mLayout.getChildCount(); i++) {
                View childAt = GameActivity.mLayout.getChildAt(i);
                if (childAt != GameActivity.this.shotCatcher && childAt != GameActivity.mSurface && childAt.getVisibility() == 0) {
                    childAt.setVisibility(4);
                    if (!GameActivity.this.shotHidden.contains(childAt)) {
                        GameActivity.this.shotHidden.add(childAt);
                    }
                }
            }
            if (GameActivity.mLayout.getChildAt(GameActivity.mLayout.getChildCount() - 1) != GameActivity.this.shotCatcher) {
                GameActivity.this.shotCatcher.bringToFront();
            }
            GameActivity.this.layoutTick.postDelayed(this, 250L);
        }
    };
    private final ControlsPanel.Host panelHost = new AnonymousClass6();
    private int talkHiddenControls = -1;
    private final Set<String> delivered = new HashSet();
    private final List<String> toAck = new ArrayList();
    private final ExecutorService shopIo = Executors.newSingleThreadExecutor();
    private final Handler shopTick = new Handler(Looper.getMainLooper());
    private long lastFetch = -100000;
    private final Runnable shopLoop = new Runnable() { // from class: ru.stalker.soc.GameActivity.11
        @Override // java.lang.Runnable
        public void run() {
            try {
                int nativeMenuState = GameActivity.nativeMenuState();
                String nativeShopDone = GameActivity.nativeShopDone();
                GameActivity gameActivity = GameActivity.this;
                gameActivity.setPill(gameActivity.shopView == null && GameActivity.this.ctrlPanel == null && (GameActivity.this.controls == null || !GameActivity.this.controls.isEditing()) && (nativeMenuState & 3) == 3 && (nativeMenuState & 16) != 0);
                if (nativeShopDone != null && !nativeShopDone.isEmpty()) {
                    StringBuilder sb = new StringBuilder();
                    for (String str : nativeShopDone.split("\n")) {
                        if (!str.isEmpty() && GameActivity.this.delivered.add(str)) {
                            sb.append(str);
                            sb.append('\n');
                            GameActivity.this.toAck.add(str);
                        }
                    }
                    if (sb.length() > 0) {
                        try {
                            FileWriter fileWriter = new FileWriter(new File(GameActivity.this.shopDir, "delivered.txt"), true);
                            try {
                                fileWriter.write(sb.toString());
                                fileWriter.close();
                            } finally {
                            }
                        } catch (Exception unused) {
                        }
                    }
                }
                if (!GameActivity.this.toAck.isEmpty() && !GameActivity.this.acking) {
                    GameActivity.this.ack();
                }
                if ((nativeMenuState & 2) != 0 && !GameActivity.this.fetching && SystemClock.uptimeMillis() - GameActivity.this.lastFetch > 20000) {
                    GameActivity.this.fetchOrders();
                }
                GameActivity.this.shopTick.postDelayed(this, 700L);
            } catch (Throwable unused2) {
            }
        }
    };
    private final Handler paceTick = new Handler(Looper.getMainLooper());
    private final Runnable paceLoop = new Runnable() { // from class: ru.stalker.soc.GameActivity.14
        @Override // java.lang.Runnable
        public void run() {
            try {
                int nativeWantRefresh = GameActivity.nativeWantRefresh();
                if (nativeWantRefresh > 60 && GameActivity.this.thermalHot()) {
                    nativeWantRefresh = 60;
                }
                if (nativeWantRefresh > 0 && nativeWantRefresh != GameActivity.this.paceHz) {
                    Display.Mode modeFor = GameActivity.this.modeFor(nativeWantRefresh);
                    if (modeFor != null) {
                        WindowManager.LayoutParams attributes = GameActivity.this.getWindow().getAttributes();
                        attributes.preferredDisplayModeId = modeFor.getModeId();
                        GameActivity.this.getWindow().setAttributes(attributes);
                        GameActivity.note("display pace " + nativeWantRefresh + " Hz");
                    }
                    GameActivity.this.paceHz = nativeWantRefresh;
                }
                GameActivity.this.paceTick.postDelayed(this, 500L);
            } catch (Throwable unused) {
            }
        }
    };
    private String legendLine = "";
    private final ExecutorService liveIo = Executors.newSingleThreadExecutor();
    private final Runnable liveLoop = new AnonymousClass18();
    private final Runnable legendLoop = new Runnable() { // from class: ru.stalker.soc.GameActivity.19
        /* JADX WARN: Can't wrap try/catch for region: R(18:5|(1:7)|8|9|(13:11|12|(4:14|15|16|(18:18|(2:20|21)(1:77)|22|23|24|(5:30|(1:32)|33|(1:35)|36)|37|(1:39)|(1:45)|47|(2:49|(4:52|(2:54|55)(1:57)|56|50))|58|59|60|(1:62)|72|70|71))|79|47|(0)|58|59|60|(0)|72|70|71)|81|12|(0)|79|47|(0)|58|59|60|(0)|72|70|71) */
        /* JADX WARN: Code restructure failed: missing block: B:63:0x0169, code lost:
        
            if ((r1 & 1) == 0) goto L62;
         */
        /* JADX WARN: Code restructure failed: missing block: B:69:0x0181, code lost:
        
            if (r19.this$0.shopView == null) goto L69;
         */
        /* JADX WARN: Removed duplicated region for block: B:14:0x0065  */
        /* JADX WARN: Removed duplicated region for block: B:49:0x0145  */
        /* JADX WARN: Removed duplicated region for block: B:62:0x0168  */
        @Override // java.lang.Runnable
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public void run() {
            /*
                Method dump skipped, instructions count: 403
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: ru.stalker.soc.GameActivity.AnonymousClass19.run():void");
        }
    };
    private final ExecutorService medalIo = Executors.newSingleThreadExecutor();
    private boolean vibro = true;
    private final Runnable hapticLoop = new Runnable() { // from class: ru.stalker.soc.GameActivity.20
        @Override // java.lang.Runnable
        public void run() {
            int[] iArr;
            try {
                iArr = GameActivity.nativeHaptics();
            } catch (Throwable unused) {
                iArr = null;
            }
            if (iArr != null && GameActivity.this.haptics != null && GameActivity.this.vibroOn()) {
                for (int i : iArr) {
                    GameActivity.this.haptics.event(i);
                }
            }
            GameActivity gameActivity = GameActivity.this;
            int i2 = gameActivity.vibroTick + 1;
            gameActivity.vibroTick = i2;
            if (i2 >= 120) {
                GameActivity.this.vibroTick = 0;
                GameActivity.this.readVibro();
            }
            GameActivity.this.paceTick.postDelayed(this, 16L);
        }
    };
    private final Runnable medalLoop = new AnonymousClass21();
    private final Runnable padWheelHold = new Runnable() { // from class: ru.stalker.soc.GameActivity$$ExternalSyntheticLambda4
        @Override // java.lang.Runnable
        public final void run() {
            GameActivity.this.m7929lambda$new$35$rustalkersocGameActivity();
        }
    };

    public static native String nativeArenaPoll();

    static native void nativeAudioRouteChanged();

    static native void nativeCarCommand(int i);

    static native byte[] nativeCoopChat(int i);

    static native void nativeCoopChatSend(String str);

    static native void nativeCoopHostLive(byte[] bArr);

    static native String nativeCoopStatus();

    static native boolean nativeCursorVisible();

    static native int nativeFly(int i);

    static native int[] nativeHaptics();

    static native String nativeHudState();

    static native void nativeInspectWeapon();

    static native void nativeInvAction(int i, int i2, int i3);

    static native void nativeInvOverlay(boolean z);

    static native byte[] nativeInvState(int i);

    static native int[] nativeItemCounts();

    static native String nativeLiveSnap();

    static native String nativeLiveStatus();

    public static native String nativeLiveTalkPoll();

    public static native void nativeLiveTalkPush(int i, byte[] bArr, byte[] bArr2, byte[] bArr3);

    static native int nativeMenuState();

    static native void nativeMercCommand(int i);

    static native int nativeMercSquad();

    static native String nativeMercStatus();

    static native void nativeSetAimAssist(float f);

    static native void nativeSetItemLists(String str);

    static native void nativeSetLookSmooth(float f);

    static native void nativeSetRefreshModes(int[] iArr);

    static native void nativeSetShotHudHidden(boolean z);

    static native void nativeSetSprint(boolean z);

    static native void nativeSetView(int i);

    static native void nativeShopDeliver(String str, String str2, int i);

    static native String nativeShopDone();

    static native void nativeSkipVideo();

    static native String nativeSlotInfo();

    static native int nativeSprintState();

    static native void nativeTalkAction(int i, String str);

    static native void nativeTalkOverlay(boolean z);

    static native byte[] nativeTalkState(int i);

    static native void nativeTouchCursor(float f, float f2);

    static native void nativeTouchMods(int i);

    static native void nativeUseItem(String str);

    static native boolean nativeVideoSkippable();

    static native int nativeWantRefresh();

    public static native void nativeWarKit(int i);

    static native int nativeWeaponGL();

    static native int nativeWeaponZoom();

    private static boolean shopRight() {
        return false;
    }

    @Override // org.libsdl.app.SDLActivity
    public void setOrientationBis(int i, int i2, boolean z, String str) {
    }

    static String coopStatus() {
        try {
            return nativeCoopStatus();
        } catch (Throwable unused) {
            return "";
        }
    }

    static String mercStatus() {
        try {
            return nativeMercStatus();
        } catch (Throwable unused) {
            return "";
        }
    }

    static void mercCommand(int i) {
        try {
            nativeMercCommand(i);
        } catch (Throwable unused) {
        }
    }

    static int mercSquad() {
        try {
            return nativeMercSquad();
        } catch (Throwable unused) {
            return -1;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void makeControls() {
        int i;
        TouchControls touchControls = this.controls;
        if (touchControls != null) {
            i = touchControls.getVisibility();
            this.controls.releaseAll();
            mLayout.removeView(this.controls);
        } else {
            i = 0;
        }
        Intent intent = getIntent();
        TouchControls touchControls2 = new TouchControls(this, intent.getFloatExtra("look_sens", 1.0f), intent.getFloatExtra("btn_scale", 1.0f), intent.getFloatExtra("btn_alpha", 0.55f), true);
        this.controls = touchControls2;
        touchControls2.setOnSchemeChange(new Runnable() { // from class: ru.stalker.soc.GameActivity$$ExternalSyntheticLambda12
            @Override // java.lang.Runnable
            public final void run() {
                GameActivity.this.makeControls();
            }
        });
        this.controls.setOnMenuTap(new Runnable() { // from class: ru.stalker.soc.GameActivity$$ExternalSyntheticLambda13
            @Override // java.lang.Runnable
            public final void run() {
                GameActivity.this.captureFrame();
            }
        });
        this.controls.setOnOpenPanel(new Runnable() { // from class: ru.stalker.soc.GameActivity$$ExternalSyntheticLambda14
            @Override // java.lang.Runnable
            public final void run() {
                GameActivity.this.openControlsPanel();
            }
        });
        this.controls.setVisibility(i);
        mLayout.addView(this.controls, new ViewGroup.LayoutParams(-1, -1));
        SquadHud squadHud = this.squadHud;
        if (squadHud != null) {
            squadHud.bringToFront();
        }
        FallenPlaque fallenPlaque = this.fallen;
        if (fallenPlaque != null) {
            fallenPlaque.bringToFront();
        }
        HelpCall helpCall = this.helpCall;
        if (helpCall != null) {
            helpCall.bringToFront();
        }
        InvOverlay invOverlay = this.inv;
        if (invOverlay != null) {
            invOverlay.bringToFront();
        }
        TalkOverlay talkOverlay = this.talk;
        if (talkOverlay != null) {
            talkOverlay.bringToFront();
        }
        View view = this.shopPill;
        if (view != null) {
            view.bringToFront();
        }
        ShopMini.Teaser teaser = this.shopTeaser;
        if (teaser != null) {
            teaser.bringToFront();
        }
        LinearLayout linearLayout = this.layoutChip;
        if (linearLayout != null) {
            linearLayout.bringToFront();
        }
        ControlsPanel controlsPanel = this.ctrlPanel;
        if (controlsPanel != null) {
            controlsPanel.bringToFront();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void captureFrame() {
        if (mSurface == null || mSurface.getWidth() <= 0 || mSurface.getHeight() <= 0) {
            return;
        }
        try {
            final Bitmap createBitmap = Bitmap.createBitmap(Math.max(1, mSurface.getWidth() / 2), Math.max(1, mSurface.getHeight() / 2), Bitmap.Config.ARGB_8888);
            PixelCopy.request(mSurface, createBitmap, new PixelCopy.OnPixelCopyFinishedListener() { // from class: ru.stalker.soc.GameActivity$$ExternalSyntheticLambda30
                @Override // android.view.PixelCopy.OnPixelCopyFinishedListener
                public final void onPixelCopyFinished(int i) {
                    GameActivity.this.m7915lambda$captureFrame$1$rustalkersocGameActivity(createBitmap, i);
                }
            }, this.layoutTick);
        } catch (Throwable unused) {
        }
    }

    /* renamed from: lambda$captureFrame$1$ru-stalker-soc-GameActivity, reason: not valid java name */
    /* synthetic */ void m7915lambda$captureFrame$1$rustalkersocGameActivity(final Bitmap bitmap, int i) {
        if (i != 0) {
            return;
        }
        this.lastFrame = bitmap;
        new Thread(new Runnable() { // from class: ru.stalker.soc.GameActivity$$ExternalSyntheticLambda16
            @Override // java.lang.Runnable
            public final void run() {
                GameActivity.this.m7914lambda$captureFrame$0$rustalkersocGameActivity(bitmap);
            }
        }).start();
    }

    /* renamed from: lambda$captureFrame$0$ru-stalker-soc-GameActivity, reason: not valid java name */
    /* synthetic */ void m7914lambda$captureFrame$0$rustalkersocGameActivity(Bitmap bitmap) {
        File frameFile = ControlsPanel.frameFile(this);
        File file = new File(frameFile.getPath() + ".tmp");
        try {
            FileOutputStream fileOutputStream = new FileOutputStream(file);
            try {
                bitmap.compress(Bitmap.CompressFormat.JPEG, 86, fileOutputStream);
                fileOutputStream.close();
                file.renameTo(frameFile);
            } finally {
            }
        } catch (Exception unused) {
        }
    }

    private void setupLayoutChip() {
        final float f = getResources().getDisplayMetrics().density;
        int round = Math.round(52.0f * f);
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setGravity(17);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setShape(1);
        gradientDrawable.setColor(-536081656);
        gradientDrawable.setStroke(Math.round(1.6f * f), -4792262);
        linearLayout.setBackground(gradientDrawable);
        linearLayout.setElevation(4.0f * f);
        linearLayout.setContentDescription("Раскладка и настройки управления");
        linearLayout.addView(new View(this) { // from class: ru.stalker.soc.GameActivity.1
            private final Paint p = new Paint(1);
            private final Path body = new Path();

            @Override // android.view.View
            protected void onDraw(Canvas canvas) {
                float width = getWidth();
                float height = getHeight();
                float f2 = f * 1.7f;
                this.body.reset();
                float f3 = width * 0.27f;
                float f4 = height * 0.22f;
                this.body.moveTo(f3, f4);
                this.body.lineTo(0.73f * width, f4);
                float f5 = height * 0.62f;
                float f6 = height * 0.82f;
                this.body.cubicTo(width * 0.93f, f4, width * 1.0f, f5, width * 0.95f, f6);
                float f7 = height * 0.98f;
                float f8 = height * 0.95f;
                float f9 = height * 0.76f;
                this.body.cubicTo(width * 0.9f, f7, width * 0.76f, f8, width * 0.68f, f9);
                this.body.lineTo(0.32f * width, f9);
                this.body.cubicTo(width * 0.24f, f8, 0.1f * width, f7, width * 0.05f, f6);
                this.body.cubicTo(width * 0.0f, f5, width * 0.07f, f4, f3, f4);
                this.body.close();
                this.p.setStyle(Paint.Style.STROKE);
                this.p.setStrokeWidth(f2);
                this.p.setStrokeJoin(Paint.Join.ROUND);
                this.p.setColor(-1251366);
                canvas.drawPath(this.body, this.p);
                float f10 = width * 0.29f;
                float f11 = height * 0.47f;
                float f12 = width * 0.09f;
                this.p.setColor(-4792262);
                canvas.drawLine(f10 - f12, f11, f10 + f12, f11, this.p);
                canvas.drawLine(f10, f11 - f12, f10, f11 + f12, this.p);
                this.p.setStyle(Paint.Style.FILL);
                float f13 = 0.7f * width;
                float f14 = 0.045f * width;
                canvas.drawCircle(f13, 0.4f * height, f14, this.p);
                float f15 = 0.53f * height;
                canvas.drawCircle(0.79f * width, f15, f14, this.p);
                this.p.setColor(-1251366);
                canvas.drawCircle(width * 0.61f, f15, f14, this.p);
                canvas.drawCircle(f13, height * 0.66f, f14, this.p);
            }
        }, new LinearLayout.LayoutParams(Math.round(30.0f * f), Math.round(24.0f * f)));
        linearLayout.setClickable(true);
        linearLayout.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.soc.GameActivity$$ExternalSyntheticLambda5
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                GameActivity.this.m7932lambda$setupLayoutChip$2$rustalkersocGameActivity(view);
            }
        });
        RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(round, round);
        layoutParams.addRule(12);
        layoutParams.addRule(11);
        float f2 = f * 14.0f;
        layoutParams.bottomMargin = Math.round(f2);
        layoutParams.rightMargin = Math.round(f2);
        linearLayout.setVisibility(8);
        mLayout.addView(linearLayout, layoutParams);
        this.layoutChip = linearLayout;
        this.layoutTick.postDelayed(this.layoutLoop, 1500L);
    }

    /* renamed from: lambda$setupLayoutChip$2$ru-stalker-soc-GameActivity, reason: not valid java name */
    /* synthetic */ void m7932lambda$setupLayoutChip$2$rustalkersocGameActivity(View view) {
        openControlsPanel();
    }

    private void setupSkipButton() {
        float f = getResources().getDisplayMetrics().density;
        TextView textView = new TextView(this);
        textView.setText("Пропустить  ›");
        textView.setTextColor(-1251366);
        textView.setTextSize(2, 16.0f);
        textView.setTypeface(Typeface.DEFAULT_BOLD);
        textView.setLetterSpacing(0.04f);
        textView.setGravity(17);
        float f2 = 18.0f * f;
        textView.setPadding(Math.round(20.0f * f), 0, Math.round(f2), 0);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setCornerRadius(24.0f * f);
        gradientDrawable.setColor(-670299384);
        gradientDrawable.setStroke(Math.round(1.6f * f), -4792262);
        textView.setBackground(gradientDrawable);
        textView.setElevation(6.0f * f);
        textView.setClickable(true);
        textView.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.soc.GameActivity$$ExternalSyntheticLambda42
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                GameActivity.lambda$setupSkipButton$3(view);
            }
        });
        RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(-2, Math.round(48.0f * f));
        layoutParams.addRule(10);
        layoutParams.addRule(11);
        layoutParams.topMargin = Math.round(f2);
        layoutParams.rightMargin = Math.round(f * 100.0f);
        textView.setVisibility(8);
        mLayout.addView(textView, layoutParams);
        this.skipBtn = textView;
        this.skipTick.postDelayed(this.skipLoop, 1000L);
    }

    static /* synthetic */ void lambda$setupSkipButton$3(View view) {
        try {
            nativeSkipVideo();
        } catch (Throwable unused) {
        }
        view.setVisibility(8);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void alignChip() {
        float f;
        float f2;
        View view;
        ShopMini.Teaser teaser;
        LinearLayout linearLayout = this.layoutChip;
        if (linearLayout == null || linearLayout.getWidth() == 0) {
            return;
        }
        if (this.shopPlate == null || (view = this.shopPill) == null || view.getVisibility() != 0 || this.shopPlate.getHeight() <= 0) {
            f = 0.0f;
            f2 = 0.0f;
        } else {
            View view2 = this.shopPlate;
            View childAt = (!(view2 instanceof ViewGroup) || ((ViewGroup) view2).getChildCount() <= 0) ? this.shopPlate : ((ViewGroup) this.shopPlate).getChildAt(0);
            this.shopPlate.getLocationOnScreen(new int[2]);
            childAt.getLocationOnScreen(new int[2]);
            this.layoutChip.getLocationOnScreen(new int[2]);
            float translationX = r5[0] - this.layoutChip.getTranslationX();
            float translationY = r5[1] - this.layoutChip.getTranslationY();
            float f3 = getResources().getDisplayMetrics().density * 12.0f;
            f2 = ((r3[0] - f3) - this.layoutChip.getWidth()) - translationX;
            if ((r3[0] - f3) - this.layoutChip.getWidth() < f3) {
                f2 = ((r4[0] + childAt.getWidth()) + f3) - translationX;
            }
            f = ((r4[1] + (childAt.getHeight() / 2.0f)) - (this.layoutChip.getHeight() / 2.0f)) - translationY;
            if (shopRight()) {
                f2 = r4[0] - translationX;
                f = ((r4[1] - f3) - this.layoutChip.getHeight()) - translationY;
            }
            if (shopRight() && (teaser = this.shopTeaser) != null && teaser.getVisibility() == 0 && this.shopTeaser.getHeight() > 0) {
                this.shopTeaser.getLocationOnScreen(new int[2]);
                f2 = (r0[0] - this.shopTeaser.getTranslationX()) - translationX;
                f = (((r0[1] - this.shopTeaser.getTranslationY()) - f3) - this.layoutChip.getHeight()) - translationY;
            }
        }
        if (Math.abs(this.layoutChip.getTranslationX() - f2) > 1.0f || Math.abs(this.layoutChip.getTranslationY() - f) > 1.0f) {
            this.layoutChip.setTranslationX(f2);
            this.layoutChip.setTranslationY(f);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void openControlsPanel() {
        if (this.ctrlPanel != null || mLayout == null) {
            return;
        }
        TouchControls touchControls = this.controls;
        if (touchControls != null) {
            touchControls.releaseAll();
            this.controls.setOnEditEnd(null);
            this.controls.setEditBackdrop(null);
        }
        this.ctrlPanel = new ControlsPanel(this, this.panelHost, this.lastFrame, GAME_TITLE, true);
        mLayout.addView(this.ctrlPanel, new RelativeLayout.LayoutParams(-1, -1));
        LinearLayout linearLayout = this.layoutChip;
        if (linearLayout != null) {
            linearLayout.setVisibility(8);
        }
        this.ctrlPanel.setAlpha(0.0f);
        this.ctrlPanel.animate().alpha(1.0f).setDuration(180L).start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void hideUiForShot() {
        if (this.shotCatcher != null || mLayout == null || isFinishing() || isDestroyed()) {
            return;
        }
        TouchControls touchControls = this.controls;
        if (touchControls != null) {
            touchControls.releaseAll();
        }
        final float f = getResources().getDisplayMetrics().density;
        final long uptimeMillis = SystemClock.uptimeMillis();
        View view = new View(this) { // from class: ru.stalker.soc.GameActivity.5
            private final Paint p = new Paint(1);

            @Override // android.view.View
            protected void onDraw(Canvas canvas) {
                long uptimeMillis2 = SystemClock.uptimeMillis() - uptimeMillis;
                if (uptimeMillis2 > 2000) {
                    return;
                }
                float f2 = uptimeMillis2 >= 1500 ? 1.0f - ((uptimeMillis2 - 1500) / 500.0f) : 1.0f;
                this.p.setTextSize(f * 14.0f);
                this.p.setTypeface(Typeface.DEFAULT_BOLD);
                this.p.setTextAlign(Paint.Align.CENTER);
                float measureText = this.p.measureText("Интерфейс скрыт. Коснитесь экрана, чтобы вернуть") + (f * 36.0f);
                float width = getWidth() / 2.0f;
                float f3 = f * 30.0f;
                this.p.setColor((Math.round(216.0f * f2) << 24) | 789256);
                float f4 = measureText / 2.0f;
                float f5 = f;
                canvas.drawRoundRect(width - f4, f3 - (22.0f * f5), width + f4, f3 + (12.0f * f5), f5 * 17.0f, f5 * 17.0f, this.p);
                this.p.setColor((Math.round(f2 * 255.0f) << 24) | 15525850);
                canvas.drawText("Интерфейс скрыт. Коснитесь экрана, чтобы вернуть", width, f3, this.p);
                postInvalidateOnAnimation();
            }
        };
        view.setOnTouchListener(new View.OnTouchListener() { // from class: ru.stalker.soc.GameActivity$$ExternalSyntheticLambda28
            @Override // android.view.View.OnTouchListener
            public final boolean onTouch(View view2, MotionEvent motionEvent) {
                return GameActivity.this.m7920lambda$hideUiForShot$4$rustalkersocGameActivity(view2, motionEvent);
            }
        });
        this.shotCatcher = view;
        mLayout.addView(view, new ViewGroup.LayoutParams(-1, -1));
        nativeSetShotHudHidden(true);
        this.shotKeep.run();
    }

    /* renamed from: lambda$hideUiForShot$4$ru-stalker-soc-GameActivity, reason: not valid java name */
    /* synthetic */ boolean m7920lambda$hideUiForShot$4$rustalkersocGameActivity(View view, MotionEvent motionEvent) {
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 1 || actionMasked == 3) {
            view.post(new Runnable() { // from class: ru.stalker.soc.GameActivity$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    GameActivity.this.showUiAfterShot();
                }
            });
        }
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showUiAfterShot() {
        this.layoutTick.removeCallbacks(this.startShot);
        if (this.shotCatcher == null) {
            return;
        }
        nativeSetShotHudHidden(false);
        this.layoutTick.removeCallbacks(this.shotKeep);
        if (mLayout != null) {
            mLayout.removeView(this.shotCatcher);
        }
        this.shotCatcher = null;
        for (View view : this.shotHidden) {
            if (view.getParent() == mLayout && view.getVisibility() == 4) {
                view.setVisibility(0);
            }
        }
        this.shotHidden.clear();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void closeControlsPanel() {
        final ControlsPanel controlsPanel = this.ctrlPanel;
        if (controlsPanel == null) {
            return;
        }
        this.ctrlPanel = null;
        controlsPanel.animate().alpha(0.0f).setDuration(140L).withEndAction(new Runnable() { // from class: ru.stalker.soc.GameActivity$$ExternalSyntheticLambda6
            @Override // java.lang.Runnable
            public final void run() {
                GameActivity.mLayout.removeView(controlsPanel);
            }
        }).start();
    }

    /* renamed from: ru.stalker.soc.GameActivity$6, reason: invalid class name */
    class AnonymousClass6 implements ControlsPanel.Host {
        AnonymousClass6() {
        }

        @Override // ru.stalker.soc.ControlsPanel.Host
        public void schemeChanged() {
            GameActivity.this.makeControls();
        }

        @Override // ru.stalker.soc.ControlsPanel.Host
        public void settingsChanged() {
            SharedPreferences sharedPreferences = GameActivity.this.getSharedPreferences("launcher", 4);
            Intent intent = GameActivity.this.getIntent();
            intent.putExtra("look_sens", sharedPreferences.getInt("look_sens", 100) / 100.0f);
            intent.putExtra("btn_scale", sharedPreferences.getInt("btn_scale", 100) / 100.0f);
            intent.putExtra("btn_alpha", sharedPreferences.getInt("btn_alpha", 55) / 100.0f);
            try {
                GameActivity.nativeSetLookSmooth((GameFiles.lookSmooth(GameActivity.this) / 100.0f) * 0.8f);
            } catch (Throwable unused) {
            }
            try {
                GameActivity.nativeSetView(sharedPreferences.getBoolean("third_person", false) ? 1 : 0);
            } catch (Throwable unused2) {
            }
            GameActivity.this.makeControls();
        }

        @Override // ru.stalker.soc.ControlsPanel.Host
        public void editLayout(boolean z) {
            GameActivity.this.closeControlsPanel();
            if (GameActivity.this.controls == null) {
                return;
            }
            GameActivity.this.controls.setEditBackdrop(GameActivity.this.lastFrame);
            TouchControls touchControls = GameActivity.this.controls;
            final GameActivity gameActivity = GameActivity.this;
            touchControls.setOnEditEnd(new Runnable() { // from class: ru.stalker.soc.GameActivity$6$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    GameActivity.this.openControlsPanel();
                }
            });
            GameActivity.this.controls.startEdit();
            if (z) {
                GameActivity.this.controls.openSheet(true);
            }
        }

        @Override // ru.stalker.soc.ControlsPanel.Host
        public void close(boolean z) {
            GameActivity.this.closeControlsPanel();
            if (!z || GameActivity.this.controls == null) {
                return;
            }
            GameActivity.this.controls.tapEscape();
        }

        @Override // ru.stalker.soc.ControlsPanel.Host
        public void hideUi() {
            close(true);
            GameActivity.this.layoutTick.removeCallbacks(GameActivity.this.startShot);
            GameActivity.this.layoutTick.postDelayed(GameActivity.this.startShot, 450L);
        }

        @Override // ru.stalker.soc.ControlsPanel.Host
        public void gamepad() {
            GameActivity.this.startActivity(new Intent(GameActivity.this, (Class<?>) GamepadActivity.class));
        }
    }

    private void overlayShown() {
        TouchControls touchControls = this.controls;
        if (touchControls == null) {
            return;
        }
        if (this.talkShown || this.invShown) {
            if (this.talkHiddenControls < 0) {
                this.talkHiddenControls = touchControls.getVisibility();
            }
            this.controls.setVisibility(4);
            SquadHud squadHud = this.squadHud;
            if (squadHud != null) {
                squadHud.setVisibility(4);
                return;
            }
            return;
        }
        int i = this.talkHiddenControls;
        if (i >= 0) {
            touchControls.setVisibility(i);
        }
        this.talkHiddenControls = -1;
        SquadHud squadHud2 = this.squadHud;
        if (squadHud2 != null) {
            squadHud2.setVisibility(0);
        }
    }

    void classicWindows() {
        getSharedPreferences("launcher", 4).edit().putBoolean("touch_windows_on", false).apply();
        InvOverlay invOverlay = this.inv;
        if (invOverlay != null) {
            invOverlay.off();
        }
        TalkOverlay talkOverlay = this.talk;
        if (talkOverlay != null) {
            talkOverlay.off();
        }
        Toast.makeText(this, "Окна как в оригинале. Вернуть: настройки → «Окна игры под телефон»", 1).show();
    }

    private void makeTalk() {
        this.inv = new InvOverlay(this, new InvOverlay.Listener() { // from class: ru.stalker.soc.GameActivity$$ExternalSyntheticLambda37
            @Override // ru.stalker.soc.InvOverlay.Listener
            public final void onInvVisible(boolean z) {
                GameActivity.this.m7925lambda$makeTalk$6$rustalkersocGameActivity(z);
            }
        });
        mLayout.addView(this.inv, new ViewGroup.LayoutParams(-1, -1));
        this.inv.start();
        this.talk = new TalkOverlay(this, new TalkOverlay.Listener() { // from class: ru.stalker.soc.GameActivity$$ExternalSyntheticLambda38
            @Override // ru.stalker.soc.TalkOverlay.Listener
            public final void onTalkVisible(boolean z) {
                GameActivity.this.m7926lambda$makeTalk$7$rustalkersocGameActivity(z);
            }
        });
        mLayout.addView(this.talk, new ViewGroup.LayoutParams(-1, -1));
        this.talk.start();
        this.haptics = new Haptics(this);
        MedalToast medalToast = new MedalToast(this);
        this.medalToast = medalToast;
        medalToast.setOnShow(new Runnable() { // from class: ru.stalker.soc.GameActivity$$ExternalSyntheticLambda39
            @Override // java.lang.Runnable
            public final void run() {
                GameActivity.this.m7927lambda$makeTalk$8$rustalkersocGameActivity();
            }
        });
        mLayout.addView(this.medalToast, new ViewGroup.LayoutParams(-1, -1));
    }

    /* renamed from: lambda$makeTalk$6$ru-stalker-soc-GameActivity, reason: not valid java name */
    /* synthetic */ void m7925lambda$makeTalk$6$rustalkersocGameActivity(boolean z) {
        this.invShown = z;
        overlayShown();
    }

    /* renamed from: lambda$makeTalk$7$ru-stalker-soc-GameActivity, reason: not valid java name */
    /* synthetic */ void m7926lambda$makeTalk$7$rustalkersocGameActivity(boolean z) {
        this.talkShown = z;
        overlayShown();
    }

    /* renamed from: lambda$makeTalk$8$ru-stalker-soc-GameActivity, reason: not valid java name */
    /* synthetic */ void m7927lambda$makeTalk$8$rustalkersocGameActivity() {
        if (vibroOn()) {
            this.haptics.play(8, 1.0f);
        }
    }

    @Override // org.libsdl.app.SDLActivity
    protected String[] getLibraries() {
        return new String[]{"c++_shared", "SDL2", "xrsoc"};
    }

    private boolean fpsCounterOn() {
        String str;
        try {
            String stringExtra = getIntent().getStringExtra("fsltx");
            if (stringExtra == null || (str = GameSettings.read(new File(GameFiles.ownDir(new File(stringExtra).getParentFile()), "appdata/user.ltx")).get("rs_fps")) == null) {
                return false;
            }
            if (!str.equalsIgnoreCase("on")) {
                if (!str.equals("1")) {
                    return false;
                }
            }
            return true;
        } catch (Exception unused) {
            return false;
        }
    }

    @Override // org.libsdl.app.SDLActivity
    protected String[] getArguments() {
        Intent intent = getIntent();
        ArrayList arrayList = new ArrayList();
        String stringExtra = intent.getStringExtra("args");
        if (stringExtra != null) {
            for (String str : stringExtra.trim().split("\\s+")) {
                if (!str.isEmpty()) {
                    arrayList.add(str);
                }
            }
        }
        return (String[]) arrayList.toArray(new String[0]);
    }

    @Override // org.libsdl.app.SDLActivity
    protected SDLSurface createSDLSurface(Context context) {
        SDLSurface createSDLSurface = super.createSDLSurface(context);
        int intExtra = getIntent().getIntExtra("width", 0);
        int intExtra2 = getIntent().getIntExtra("height", 0);
        if (intExtra > 0 && intExtra2 > 0) {
            createSDLSurface.getHolder().setFixedSize(intExtra, intExtra2);
        }
        return createSDLSurface;
    }

    static boolean isAdreno() {
        String str;
        if (new File("/dev/kgsl-3d0").exists() || new File("/sys/class/kgsl/kgsl-3d0").exists()) {
            return true;
        }
        if (Build.VERSION.SDK_INT >= 31 && (str = Build.SOC_MANUFACTURER) != null && (str.equalsIgnoreCase("QTI") || str.toLowerCase().contains("qualcomm"))) {
            return true;
        }
        return (Build.HARDWARE + " " + Build.BOARD).toLowerCase().contains("qcom");
    }

    private void watchAudioRoute() {
        try {
            AudioManager audioManager = (AudioManager) getSystemService("audio");
            if (audioManager == null) {
                return;
            }
            this.audioRouteSince = SystemClock.uptimeMillis();
            audioManager.registerAudioDeviceCallback(new AudioDeviceCallback() { // from class: ru.stalker.soc.GameActivity.7
                private void changed() {
                    if (SystemClock.uptimeMillis() - GameActivity.this.audioRouteSince < 2000) {
                        return;
                    }
                    try {
                        GameActivity.nativeAudioRouteChanged();
                    } catch (Throwable unused) {
                    }
                }

                @Override // android.media.AudioDeviceCallback
                public void onAudioDevicesAdded(AudioDeviceInfo[] audioDeviceInfoArr) {
                    changed();
                }

                @Override // android.media.AudioDeviceCallback
                public void onAudioDevicesRemoved(AudioDeviceInfo[] audioDeviceInfoArr) {
                    changed();
                }
            }, new Handler(Looper.getMainLooper()));
        } catch (Throwable unused) {
        }
    }

    @Override // org.libsdl.app.SDLActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        String str;
        String stringExtra = getIntent().getStringExtra("ui_render");
        String stringExtra2 = getIntent().getStringExtra("gpu");
        boolean z = "sw".equals(stringExtra) || (!"hw".equals(stringExtra) && ((stringExtra2 != null && stringExtra2.contains("Adreno")) || isAdreno()));
        if (!z) {
            getWindow().setFlags(16777216, 16777216);
        }
        String stringExtra3 = getIntent().getStringExtra("crash_file");
        if (stringExtra3 != null) {
            File parentFile = new File(stringExtra3).getParentFile();
            File file = new File(parentFile, "activity.txt");
            activityLog = file;
            file.delete();
            new File(stringExtra3).delete();
            installJavaCrashHandler(stringExtra3);
            try {
                Os.setenv("XRAY_EARLY_LOG", new File(parentFile, "early.txt").getAbsolutePath(), true);
                Os.setenv("XRAY_TEX_CACHE", new File(getCacheDir(), "textures").getAbsolutePath(), true);
                Os.setenv("XRAY_FRAME_TRACE", new File(parentFile, "frame_trace.txt").getAbsolutePath(), true);
                File file2 = new File(parentFile, "status.txt");
                file2.delete();
                Os.setenv("XRAY_STATUS_FILE", file2.getAbsolutePath(), true);
                File file3 = new File(parentFile, "hang.txt");
                file3.delete();
                Os.setenv("XRAY_HANG_FILE", file3.getAbsolutePath(), true);
                File file4 = new File(parentFile, "signals.txt");
                file4.delete();
                Os.setenv("XRAY_SIGNAL_LOG", file4.getAbsolutePath(), true);
                File file5 = new File(parentFile, "stages.txt");
                file5.delete();
                Os.setenv("XRAY_STAGES_FILE", file5.getAbsolutePath(), true);
                File file6 = new File(parentFile, "perf.txt");
                file6.delete();
                Os.setenv("XRAY_PERF_FILE", file6.getAbsolutePath(), true);
                this.perfFile = file6;
                Telemetry.start(this, parentFile);
            } catch (Exception unused) {
            }
            note("create, software ui=" + z + ", gpu=" + stringExtra2);
        }
        int intExtra = getIntent().getIntExtra("width", 0);
        int intExtra2 = getIntent().getIntExtra("height", 0);
        if (stringExtra3 != null) {
            try {
                Os.setenv("XRAY_CRASH_FILE", stringExtra3, true);
            } catch (Exception unused2) {
            }
        }
        if (stringExtra3 != null) {
            Os.setenv("ALSOFT_LOGFILE", new File(new File(stringExtra3).getParentFile(), "openal.txt").getAbsolutePath(), true);
            Os.setenv("ALSOFT_LOGLEVEL", "3", true);
        }
        String stringExtra4 = getIntent().getStringExtra("fsltx");
        if (stringExtra4 != null) {
            Os.setenv("XRAY_FSLTX", stringExtra4, true);
        }
        String stringExtra5 = getIntent().getStringExtra("ovlm");
        if (stringExtra5 != null) {
            Os.setenv("XRAY_OVLM", stringExtra5, true);
        }
        Os.setenv("SDL_JOYSTICK_HIDAPI", "0", true);
        Os.setenv("SDL_ANDROID_BUFFER_WIDTH", Integer.toString(intExtra), true);
        Os.setenv("SDL_ANDROID_BUFFER_HEIGHT", Integer.toString(intExtra2), true);
        String stringExtra6 = getIntent().getStringExtra("audio_drivers");
        if (stringExtra6 != null) {
            Os.setenv("ALSOFT_DRIVERS", stringExtra6, true);
        }
        SDLSurface.sReportSurfaceAsDevice = intExtra > 0 && intExtra2 > 0;
        getWindow().addFlags(1152);
        if (Build.VERSION.SDK_INT >= 28) {
            WindowManager.LayoutParams attributes = getWindow().getAttributes();
            attributes.layoutInDisplayCutoutMode = Build.VERSION.SDK_INT >= 30 ? 3 : 1;
            getWindow().setAttributes(attributes);
        }
        super.onCreate(bundle);
        if (Build.VERSION.SDK_INT >= 30) {
            WindowManager.LayoutParams attributes2 = getWindow().getAttributes();
            attributes2.layoutInDisplayCutoutMode = 3;
            getWindow().setAttributes(attributes2);
        }
        hideBars();
        if (mBrokenLibraries || mLayout == null) {
            return;
        }
        watchAudioRoute();
        mSurface.setLayoutParams(new RelativeLayout.LayoutParams(-1, -1));
        makeControls();
        if (getSharedPreferences("launcher", 4).getBoolean("squad_hud", true)) {
            this.squadHud = new SquadHud(this, new SquadHud.Gate() { // from class: ru.stalker.soc.GameActivity$$ExternalSyntheticLambda23
                @Override // ru.stalker.soc.SquadHud.Gate
                public final boolean open() {
                    return GameActivity.this.m7931lambda$onCreate$9$rustalkersocGameActivity();
                }
            });
            mLayout.addView(this.squadHud, new ViewGroup.LayoutParams(-2, -2));
            this.squadHud.setFpsCounter(fpsCounterOn());
            this.squadHud.start();
            CoopChat coopChat = new CoopChat(this, this.squadHud, new CoopChat.Gate() { // from class: ru.stalker.soc.GameActivity$$ExternalSyntheticLambda24
                @Override // ru.stalker.soc.CoopChat.Gate
                public final boolean open() {
                    return GameActivity.this.m7930lambda$onCreate$10$rustalkersocGameActivity();
                }
            });
            mLayout.addView(coopChat, new ViewGroup.LayoutParams(-1, -1));
            coopChat.start();
            this.coopChat = coopChat;
        }
        if (getSharedPreferences("launcher", 4).getBoolean("touch_windows_on", false) && !getIntent().getBooleanExtra("foto", false)) {
            makeTalk();
        }
        makeLegend();
        makeLive();
        makeFallen();
        makeArena();
        makeHelp();
        mSurface.getHolder().addCallback(new SurfaceHolder.Callback() { // from class: ru.stalker.soc.GameActivity.8
            @Override // android.view.SurfaceHolder.Callback
            public void surfaceCreated(SurfaceHolder surfaceHolder) {
                GameActivity.note("surfaceCreated");
            }

            @Override // android.view.SurfaceHolder.Callback
            public void surfaceChanged(SurfaceHolder surfaceHolder, int i, int i2, int i3) {
                GameActivity.note("surfaceChanged " + i2 + "x" + i3 + " format " + i);
            }

            @Override // android.view.SurfaceHolder.Callback
            public void surfaceDestroyed(SurfaceHolder surfaceHolder) {
                GameActivity.note("surfaceDestroyed");
            }
        });
        this.controls.setVisibility(8);
        final TextView textView = new TextView(this);
        textView.setText("Загрузка… Первый запуск может занять несколько минут — не закрывайте игру");
        textView.setTextColor(-857154368);
        textView.setTextSize(2, 13.0f);
        textView.setGravity(17);
        textView.setShadowLayer(4.0f, 0.0f, 1.0f, -16777216);
        RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(-1, -2);
        layoutParams.addRule(12);
        layoutParams.bottomMargin = Math.round(getResources().getDisplayMetrics().density * 18.0f);
        try {
            mLayout.addView(textView, layoutParams);
        } catch (Throwable unused3) {
        }
        final long uptimeMillis = SystemClock.uptimeMillis();
        final Handler handler = new Handler(Looper.getMainLooper());
        handler.postDelayed(new Runnable() { // from class: ru.stalker.soc.GameActivity.9
            /* JADX WARN: Code restructure failed: missing block: B:6:0x000c, code lost:
            
                if ((ru.stalker.soc.GameActivity.nativeMenuState() & 2) != 0) goto L27;
             */
            /* JADX WARN: Removed duplicated region for block: B:16:0x0025 A[Catch: all -> 0x0032, TRY_LEAVE, TryCatch #0 {all -> 0x0032, blocks: (B:14:0x001d, B:16:0x0025), top: B:13:0x001d }] */
            @Override // java.lang.Runnable
            /*
                Code decompiled incorrectly, please refer to instructions dump.
                To view partially-correct add '--show-bad-code' argument
            */
            public void run() {
                /*
                    r4 = this;
                    boolean r0 = ru.stalker.soc.GameActivity.nativeCursorVisible()     // Catch: java.lang.Throwable -> Lf
                    if (r0 != 0) goto L1d
                    int r0 = ru.stalker.soc.GameActivity.nativeMenuState()     // Catch: java.lang.Throwable -> Lf
                    r0 = r0 & 2
                    if (r0 == 0) goto Lf
                    goto L1d
                Lf:
                    long r0 = android.os.SystemClock.uptimeMillis()
                    long r2 = r2
                    long r0 = r0 - r2
                    r2 = 60000(0xea60, double:2.9644E-319)
                    int r0 = (r0 > r2 ? 1 : (r0 == r2 ? 0 : -1))
                    if (r0 <= 0) goto L6b
                L1d:
                    android.widget.TextView r0 = r4     // Catch: java.lang.Throwable -> L32
                    android.view.ViewParent r0 = r0.getParent()     // Catch: java.lang.Throwable -> L32
                    if (r0 == 0) goto L32
                    android.widget.TextView r0 = r4     // Catch: java.lang.Throwable -> L32
                    android.view.ViewParent r0 = r0.getParent()     // Catch: java.lang.Throwable -> L32
                    android.view.ViewGroup r0 = (android.view.ViewGroup) r0     // Catch: java.lang.Throwable -> L32
                    android.widget.TextView r1 = r4     // Catch: java.lang.Throwable -> L32
                    r0.removeView(r1)     // Catch: java.lang.Throwable -> L32
                L32:
                    ru.stalker.soc.GameActivity r0 = ru.stalker.soc.GameActivity.this
                    ru.stalker.soc.TalkOverlay r0 = ru.stalker.soc.GameActivity.m7886$$Nest$fgettalk(r0)
                    r1 = 0
                    if (r0 == 0) goto L47
                    ru.stalker.soc.GameActivity r0 = ru.stalker.soc.GameActivity.this
                    ru.stalker.soc.TalkOverlay r0 = ru.stalker.soc.GameActivity.m7886$$Nest$fgettalk(r0)
                    boolean r0 = r0.showing()
                    if (r0 != 0) goto L5b
                L47:
                    ru.stalker.soc.GameActivity r0 = ru.stalker.soc.GameActivity.this
                    ru.stalker.soc.InvOverlay r0 = ru.stalker.soc.GameActivity.m7859$$Nest$fgetinv(r0)
                    if (r0 == 0) goto L61
                    ru.stalker.soc.GameActivity r0 = ru.stalker.soc.GameActivity.this
                    ru.stalker.soc.InvOverlay r0 = ru.stalker.soc.GameActivity.m7859$$Nest$fgetinv(r0)
                    boolean r0 = r0.showing()
                    if (r0 == 0) goto L61
                L5b:
                    ru.stalker.soc.GameActivity r0 = ru.stalker.soc.GameActivity.this
                    ru.stalker.soc.GameActivity.m7895$$Nest$fputtalkHiddenControls(r0, r1)
                    goto L72
                L61:
                    ru.stalker.soc.GameActivity r0 = ru.stalker.soc.GameActivity.this
                    ru.stalker.soc.TouchControls r0 = ru.stalker.soc.GameActivity.m7854$$Nest$fgetcontrols(r0)
                    r0.setVisibility(r1)
                    goto L72
                L6b:
                    android.os.Handler r0 = r5
                    r1 = 500(0x1f4, double:2.47E-321)
                    r0.postDelayed(r4, r1)
                L72:
                    return
                */
                throw new UnsupportedOperationException("Method not decompiled: ru.stalker.soc.GameActivity.AnonymousClass9.run():void");
            }
        }, 1500L);
        try {
            str = getPackageManager().getPackageInfo(getPackageName(), 0).versionName;
        } catch (Exception unused4) {
            str = "";
        }
        mLayout.addView(new BetaCredits(this, str, getSharedPreferences("launcher", 4).getInt("reports", 0) == 1), new ViewGroup.LayoutParams(-1, -1));
        setupShop();
        setupLayoutChip();
        setupSkipButton();
        startCoop();
    }

    /* renamed from: lambda$onCreate$9$ru-stalker-soc-GameActivity, reason: not valid java name */
    /* synthetic */ boolean m7931lambda$onCreate$9$rustalkersocGameActivity() {
        TouchControls touchControls = this.controls;
        return touchControls != null && touchControls.getVisibility() == 0 && this.shopView == null && !this.controls.isEditing();
    }

    /* renamed from: lambda$onCreate$10$ru-stalker-soc-GameActivity, reason: not valid java name */
    /* synthetic */ boolean m7930lambda$onCreate$10$rustalkersocGameActivity() {
        TouchControls touchControls = this.controls;
        return touchControls != null && touchControls.getVisibility() == 0 && this.shopView == null && !this.controls.isEditing();
    }

    @Override // org.libsdl.app.SDLActivity, android.app.Activity
    protected void onStart() {
        if (getIntent().getStringExtra("coop_role") != null) {
            mHasFocus = true;
        }
        super.onStart();
        coopHostBack();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean coopAwayLong() {
        long j = this.coopStoppedAt;
        return j != 0 && SystemClock.elapsedRealtime() - j >= COOP_AWAY_MS;
    }

    private void coopHostStopped() {
        if (this.coop == null || this.coopSocial == null || !"host".equals(getIntent().getStringExtra("coop_role"))) {
            return;
        }
        this.coopStoppedAt = SystemClock.elapsedRealtime();
        CoopLog.ev("командир свернул игру");
        this.coopSocial.interrupt();
    }

    private void coopHostBack() {
        long j = this.coopStoppedAt;
        if (j == 0) {
            return;
        }
        this.coopStoppedAt = 0L;
        CoopLog.ev("командир вернулся в игру через " + ((SystemClock.elapsedRealtime() - j) / 1000) + " с");
        Thread thread = this.coopSocial;
        if (thread != null) {
            thread.interrupt();
        }
    }

    private void coopHostAwaySeen(boolean z) {
        if (z == this.coopHostAway) {
            return;
        }
        this.coopHostAway = z;
        coopNotice(z ? "Командир свернул игру — мир отряда на паузе. Ждём, когда он вернётся." : "Командир вернулся — игра продолжается.");
    }

    private void coopNotice(final String str) {
        CoopLog.ev("в игре: " + str);
        CoopChat coopChat = this.coopChat;
        if (coopChat != null) {
            coopChat.system(str);
        } else {
            runOnUiThread(new Runnable() { // from class: ru.stalker.soc.GameActivity$$ExternalSyntheticLambda11
                @Override // java.lang.Runnable
                public final void run() {
                    GameActivity.this.m7917lambda$coopNotice$11$rustalkersocGameActivity(str);
                }
            });
        }
    }

    /* renamed from: lambda$coopNotice$11$ru-stalker-soc-GameActivity, reason: not valid java name */
    /* synthetic */ void m7917lambda$coopNotice$11$rustalkersocGameActivity(String str) {
        Toast.makeText(this, str, 1).show();
    }

    /* renamed from: ru.stalker.soc.GameActivity$10, reason: invalid class name */
    class AnonymousClass10 implements HelpCall.Host {
        AnonymousClass10() {
        }

        @Override // ru.stalker.soc.HelpCall.Host
        public boolean visibleNow() {
            if (GameActivity.this.controls != null && GameActivity.this.controls.getVisibility() == 0 && GameActivity.this.shopView == null && !GameActivity.this.controls.isEditing() && !GameActivity.this.controls.isUiMode()) {
                try {
                    int nativeMenuState = GameActivity.nativeMenuState();
                    if ((nativeMenuState & 2) != 0 && (nativeMenuState & 1) == 0 && (nativeMenuState & 16) == 0) {
                        return true;
                    }
                } catch (Throwable unused) {
                }
            }
            return false;
        }

        @Override // ru.stalker.soc.HelpCall.Host
        public int coopMode() {
            String stringExtra = GameActivity.this.getIntent().getStringExtra("coop_role");
            if (stringExtra == null) {
                return 0;
            }
            if (CoopApi.mpMode(GameActivity.this.getIntent().getStringExtra("coop_mode")) != null) {
                return 3;
            }
            return "host".equals(stringExtra) ? 1 : 2;
        }

        @Override // ru.stalker.soc.HelpCall.Host
        public int guests() {
            return GameActivity.coopGuests;
        }

        @Override // ru.stalker.soc.HelpCall.Host
        public String roomId() {
            return GameActivity.this.getIntent().getStringExtra("coop_room");
        }

        @Override // ru.stalker.soc.HelpCall.Host
        public boolean allowed() {
            return !GameActivity.this.getIntent().getBooleanExtra("help_off", false);
        }

        @Override // ru.stalker.soc.HelpCall.Host
        public String squadMode() {
            String stringExtra = GameActivity.this.getIntent().getStringExtra("help_mode");
            return stringExtra == null ? "" : stringExtra;
        }

        @Override // ru.stalker.soc.HelpCall.Host
        public String level() {
            return GameActivity.levelFromPerf(GameActivity.this.perfFile);
        }

        @Override // ru.stalker.soc.HelpCall.Host
        public void openSquad(JSONObject jSONObject) {
            GameActivity.this.openSquadLive(jSONObject);
        }

        @Override // ru.stalker.soc.HelpCall.Host
        public void quickSave() {
            SDLActivity.onNativeKeyDown(KeyBinds.down(136));
            new Handler(Looper.getMainLooper()).postDelayed(new Runnable() { // from class: ru.stalker.soc.GameActivity$10$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    SDLActivity.onNativeKeyUp(KeyBinds.up(136));
                }
            }, 90L);
        }

        @Override // ru.stalker.soc.HelpCall.Host
        public void goHelp(JSONObject jSONObject) {
            Intent intent = new Intent(GameActivity.this, (Class<?>) LauncherActivity.class);
            intent.addFlags(872415232);
            intent.putExtra("help_room", jSONObject.toString());
            GameActivity.this.startActivity(intent);
            GameActivity.this.finish();
        }
    }

    private void makeHelp() {
        if (HelpCall.enabled(this)) {
            this.helpCall = new HelpCall(this, new AnonymousClass10());
            mLayout.addView(this.helpCall, new ViewGroup.LayoutParams(-1, -1));
            this.helpCall.start();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void openSquadLive(JSONObject jSONObject) {
        if (this.coop != null || jSONObject == null) {
            return;
        }
        Intent intent = getIntent();
        JSONObject optJSONObject = jSONObject.optJSONObject("host");
        String optString = optJSONObject != null ? optJSONObject.optString("nick", "") : "";
        intent.putExtra("coop_role", "host");
        intent.putExtra("coop_room", jSONObject.optString("id"));
        intent.putExtra("coop_key", jSONObject.optString("key"));
        String optString2 = jSONObject.optString("relay", "stalker-mobile.ru:5450");
        String stringExtra = intent.getStringExtra("shop_dir");
        if (ShopApi.devDevice() && stringExtra != null && !ShopApi.base(new File(stringExtra)).equals("https://stalker-mobile.ru/api/shop/")) {
            optString2 = "10.0.2.2:5450";
        }
        intent.putExtra("coop_relay", optString2);
        intent.putExtra("coop_nick", optString);
        intent.putExtra("coop_mode", jSONObject.optString("mode", ""));
        byte[] bArr = new byte[0];
        try {
            String trim = optString.trim();
            if (trim.length() > 24) {
                trim = trim.substring(0, 24);
            }
            bArr = trim.getBytes("windows-1251");
        } catch (Exception unused) {
        }
        try {
            nativeCoopHostLive(bArr);
            note("coop: отряд открыт на ходу (подмога) " + jSONObject.optString("id"));
            startCoop();
        } catch (Throwable th) {
            note("coop: движок без отряда на ходу: " + String.valueOf(th));
        }
    }

    private void startCoop() {
        final boolean z;
        String str;
        String str2;
        int i;
        String str3;
        final GameActivity gameActivity;
        Intent intent = getIntent();
        String stringExtra = intent.getStringExtra("coop_role");
        final String stringExtra2 = intent.getStringExtra("coop_room");
        if (stringExtra == null || stringExtra2 == null) {
            return;
        }
        note("coop: " + stringExtra + " room " + stringExtra2);
        String stringExtra3 = intent.getStringExtra("coop_relay");
        if (stringExtra3 == null) {
            stringExtra3 = "stalker-mobile.ru:5450";
        }
        String str4 = stringExtra3;
        int lastIndexOf = str4.lastIndexOf(58);
        String substring = lastIndexOf > 0 ? str4.substring(0, lastIndexOf) : str4;
        int parseInt = lastIndexOf > 0 ? Integer.parseInt(str4.substring(lastIndexOf + 1)) : 5450;
        boolean equals = "host".equals(stringExtra);
        boolean z2 = !equals;
        if (intent.getStringExtra("coop_key") == null) {
            z = z2;
            str = stringExtra;
            str2 = "shop_dir";
            i = parseInt;
            str3 = "coop_key";
            gameActivity = this;
        } else {
            String stringExtra4 = intent.getStringExtra("shop_dir");
            File file = stringExtra4 == null ? null : new File(stringExtra4);
            File file2 = activityLog;
            str2 = "shop_dir";
            i = parseInt;
            str3 = "coop_key";
            File file3 = file;
            z = z2;
            CoopLog.start(this, file3, file2 == null ? null : file2.getParentFile(), intent.getStringExtra("crash_file"), stringExtra2, stringExtra, str4);
            gameActivity = this;
            str = stringExtra;
            CoopKeepAlive.start(gameActivity, equals);
        }
        final String str5 = str;
        CoopTunnel coopTunnel = new CoopTunnel(gameActivity, "host".equals(str), substring, i, stringExtra2, intent.getStringExtra(str3), new CoopTunnel.Listener() { // from class: ru.stalker.soc.GameActivity$$ExternalSyntheticLambda17
            @Override // ru.stalker.soc.CoopTunnel.Listener
            public final void onState(String str6, int i2) {
                GameActivity.this.m7937lambda$startCoop$14$rustalkersocGameActivity(z, str6, i2);
            }
        });
        gameActivity.coop = coopTunnel;
        coopTunnel.ready = new BooleanSupplier() { // from class: ru.stalker.soc.GameActivity$$ExternalSyntheticLambda18
            @Override // java.util.function.BooleanSupplier
            public final boolean getAsBoolean() {
                return GameActivity.lambda$startCoop$15();
            }
        };
        gameActivity.coop.away = new BooleanSupplier() { // from class: ru.stalker.soc.GameActivity$$ExternalSyntheticLambda19
            @Override // java.util.function.BooleanSupplier
            public final boolean getAsBoolean() {
                boolean coopAwayLong;
                coopAwayLong = GameActivity.this.coopAwayLong();
                return coopAwayLong;
            }
        };
        gameActivity.coop.player = SocialApi.id(gameActivity);
        final CoopTunnel coopTunnel2 = gameActivity.coop;
        CoopLog.status = new Supplier() { // from class: ru.stalker.soc.GameActivity$$ExternalSyntheticLambda20
            @Override // java.util.function.Supplier
            public final Object get() {
                return GameActivity.lambda$startCoop$16(str5, coopTunnel2);
            }
        };
        gameActivity.coop.start();
        if (intent.getStringExtra(str3) == null) {
            return;
        }
        final String stringExtra5 = intent.getStringExtra(str2);
        final boolean z3 = CoopApi.mpMode(intent.getStringExtra("coop_mode")) != null;
        final File file4 = stringExtra5 == null ? null : new File(stringExtra5);
        if (z3) {
            SocialApi.resetMp(file4);
        }
        if (z3) {
            VoiceChat.start(intent.getStringExtra("coop_relay"), intent.getStringExtra("coop_room"), intent.getStringExtra(str3), intent.getStringExtra("coop_nick"), file4, intent.getStringExtra("coop_mode"));
        }
        gameActivity.coopSocial = new Thread(new Runnable() { // from class: ru.stalker.soc.GameActivity$$ExternalSyntheticLambda21
            @Override // java.lang.Runnable
            public final void run() {
                GameActivity.this.m7938lambda$startCoop$17$rustalkersocGameActivity(stringExtra5, str5, stringExtra2, z3, file4, coopTunnel2);
            }
        }, "coop-social");
        gameActivity.coopSocial.setDaemon(true);
        gameActivity.coopSocial.start();
    }

    /* renamed from: lambda$startCoop$14$ru-stalker-soc-GameActivity, reason: not valid java name */
    /* synthetic */ void m7937lambda$startCoop$14$rustalkersocGameActivity(boolean z, String str, int i) {
        String str2;
        boolean z2 = false;
        boolean z3 = (str.equals(coopState) && i == coopGuests) ? false : true;
        coopState = str;
        coopGuests = i;
        if (!z && (str.startsWith("Отряд открыт") || str.startsWith("Боец") || i > 0)) {
            z2 = true;
        }
        if (!z && z2 != this.coopRelayOpen) {
            this.coopRelayOpen = z2;
            Thread thread = this.coopSocial;
            if (thread != null) {
                thread.interrupt();
            }
        }
        if (z3) {
            note("coop: " + str + " (" + i + ")");
            CoopLog.ev("состояние: " + str + " (бойцов " + i + ")");
        }
        if (str.startsWith("Нет связи с сервером отряда") && (z || i == 0)) {
            long elapsedRealtime = SystemClock.elapsedRealtime();
            if (this.coopNoRelaySince == 0) {
                this.coopNoRelaySince = elapsedRealtime;
            } else if (!this.coopNoRelayTold && elapsedRealtime - this.coopNoRelaySince > 20000) {
                this.coopNoRelayTold = true;
                if (z) {
                    str2 = "Отряд: нет связи с сервером отряда — к командиру не войти. ";
                } else {
                    str2 = "Отряд: нет связи с сервером отряда — бойцы не смогут войти. ";
                }
                final String concat = str2.concat("Отряд идёт напрямую, «Через Яндекс» ему не помогает: попробуйте другую сеть или ВПН.");
                runOnUiThread(new Runnable() { // from class: ru.stalker.soc.GameActivity$$ExternalSyntheticLambda35
                    @Override // java.lang.Runnable
                    public final void run() {
                        GameActivity.this.m7935lambda$startCoop$12$rustalkersocGameActivity(concat);
                    }
                });
            }
        } else if (str.startsWith("Отряд открыт") || str.startsWith("В отряде") || i > 0) {
            this.coopNoRelaySince = 0L;
        }
        String str3 = null;
        if (z) {
            if ("Связь с отрядом потеряна".equals(str)) {
                if (!this.coopHostAway) {
                    str3 = "Командир вышел из игры или пропала связь — отряд распущен.";
                }
                str3 = COOP_HOST_CLOSED;
            } else if ("Отряд закрыт".equals(str)) {
                if (!this.coopHostAway) {
                    str3 = "Командира нет в Зоне уже три минуты — отряд не дождался его. Вступите заново из лобби «Сталкеров», когда командир загрузит игру.";
                }
                str3 = COOP_HOST_CLOSED;
            } else if ("Отряд уже полный".equals(str)) {
                str3 = "В отряде уже три сталкера — мест нет.";
            } else if ("Нет доступа к отряду".equals(str)) {
                if (!this.coopHostAway) {
                    str3 = "Командир закрыл этот отряд: вышел из игры, распустил его или собрал новый. Вступите заново из лобби «Сталкеров» («Отряд» — открытые отряды) или по новому приглашению командира.";
                }
                str3 = COOP_HOST_CLOSED;
            }
        }
        if ("Связь с отрядом потеряна".equals(str) && z) {
            new Thread(new Runnable() { // from class: ru.stalker.soc.GameActivity$$ExternalSyntheticLambda36
                @Override // java.lang.Runnable
                public final void run() {
                    GameActivity.this.m7936lambda$startCoop$13$rustalkersocGameActivity();
                }
            }, "coop-follow").start();
        } else if (str3 != null) {
            coopEnded(str3);
        }
    }

    /* renamed from: lambda$startCoop$12$ru-stalker-soc-GameActivity, reason: not valid java name */
    /* synthetic */ void m7935lambda$startCoop$12$rustalkersocGameActivity(String str) {
        Toast.makeText(this, str, 1).show();
    }

    /* renamed from: lambda$startCoop$13$ru-stalker-soc-GameActivity, reason: not valid java name */
    /* synthetic */ void m7936lambda$startCoop$13$rustalkersocGameActivity() {
        long currentTimeMillis = System.currentTimeMillis() + 15000;
        while (!coopFollowing() && !coopHostQuit() && System.currentTimeMillis() < currentTimeMillis) {
            try {
                Thread.sleep(500L);
            } catch (InterruptedException unused) {
                return;
            }
        }
        boolean coopFollowing = coopFollowing();
        String str = COOP_HOST_CLOSED;
        if (!coopFollowing) {
            if (coopHostQuit()) {
                str = "Командир вышел из игры — отряд распущен.";
            } else if (!this.coopHostAway) {
                str = "Командир вышел из игры или пропала связь — отряд распущен.";
            }
            coopEnded(str);
            return;
        }
        long currentTimeMillis2 = System.currentTimeMillis();
        while (!this.coopEnding && System.currentTimeMillis() - currentTimeMillis2 < 240000) {
            Thread.sleep(2000L);
            if (!coopFollowing()) {
                return;
            }
        }
        if (coopFollowing()) {
            if (!this.coopHostAway) {
                str = "Не удалось вернуться к командиру — отряд распущен.";
            }
            coopEnded(str);
        }
    }

    static /* synthetic */ boolean lambda$startCoop$15() {
        try {
            return (nativeMenuState() & 2) != 0;
        } catch (Throwable unused) {
            return false;
        }
    }

    static /* synthetic */ String lambda$startCoop$16(String str, CoopTunnel coopTunnel) {
        int i;
        try {
            i = nativeMenuState();
        } catch (Throwable unused) {
            i = -1;
        }
        return "роль: " + str + ", состояние: " + coopState + ", бойцов: " + coopGuests + ", меню движка: " + i + "\nтуннель: " + coopTunnel.stats() + "\nотряд в игре:\n" + coopStatus();
    }

    /* JADX WARN: Unreachable blocks removed: 1, instructions: 2 */
    /* JADX WARN: Unreachable blocks removed: 1, instructions: 3 */
    /* renamed from: lambda$startCoop$17$ru-stalker-soc-GameActivity, reason: not valid java name */
    /* synthetic */ void m7938lambda$startCoop$17$rustalkersocGameActivity(String str, String str2, String str3, boolean z, File file, CoopTunnel coopTunnel) {
        String str4;
        boolean z2;
        int i;
        boolean z3;
        SocialApi.init(this, str == null ? null : new File(str));
        boolean equals = "host".equals(str2);
        while (!this.coopSocialStop) {
            boolean coopAwayLong = coopAwayLong();
            boolean z4 = this.coopRelayOpen;
            if (equals) {
                try {
                    try {
                        z2 = z4;
                        i = 0;
                        str4 = str3;
                        try {
                            SocialApi.post("coop", SocialApi.body("action", "beat", "room", str4, "ready", Boolean.valueOf(this.coopRelayOpen && !coopAwayLong), "away", Boolean.valueOf(this.coopStoppedAt != 0)));
                        } catch (Exception unused) {
                        }
                    } catch (Exception unused2) {
                        str4 = str3;
                        z2 = z4;
                        i = 0;
                    }
                } catch (Exception unused3) {
                    i = 0;
                    z2 = z4;
                    str4 = str3;
                }
            } else {
                str4 = str3;
                z2 = z4;
                i = 0;
            }
            try {
                ShopApi.Reply reply = SocialApi.get("coop?me=" + SocialApi.id(this) + "&g=soc");
                JSONObject optJSONObject = (reply == null || !reply.ok()) ? null : reply.body.optJSONObject("mine");
                if (optJSONObject != null && z) {
                    writeMpRanks(optJSONObject, file);
                }
                if (optJSONObject != null) {
                    JSONObject optJSONObject2 = optJSONObject.optJSONObject("host");
                    if (optJSONObject2 != null) {
                        coopPortraits.put(optJSONObject2.optString("nick"), Integer.valueOf(optJSONObject2.optInt("portrait", 1)));
                    }
                    JSONArray optJSONArray = optJSONObject.optJSONArray("members");
                    if (optJSONArray != null) {
                        for (int i2 = i; i2 < optJSONArray.length(); i2++) {
                            coopPortraits.put(optJSONArray.optJSONObject(i2).optString("nick"), Integer.valueOf(optJSONArray.optJSONObject(i2).optInt("portrait", 1)));
                        }
                    }
                }
                if (!equals && reply != null && reply.ok()) {
                    boolean z5 = optJSONObject != null && str4.equals(optJSONObject.optString("id"));
                    boolean z6 = z5 && optJSONObject.optBoolean("hostAway");
                    long quietMs = coopTunnel.quietMs();
                    if (z6 && (quietMs <= 0 || quietMs >= 3000)) {
                        coopHostAwaySeen(true);
                    } else if (z5 && !z6) {
                        coopHostAwaySeen(false);
                    }
                }
            } catch (Exception unused4) {
            }
            int i3 = 0;
            while (i3 < 60 && !this.coopSocialStop) {
                try {
                    Thread.sleep(1000L);
                    if (z && i3 % 5 == 4) {
                        mpCredited(SocialApi.sendMp(str4, file, false));
                    }
                    if (!equals) {
                        z3 = z2;
                        long quietMs2 = coopTunnel.quietMs();
                        if (this.coopHostAway && quietMs2 > 0 && quietMs2 < 2000) {
                            coopHostAwaySeen(false);
                        }
                        if (i3 < 9) {
                            continue;
                        } else if (!this.coopHostAway && quietMs2 <= 6000) {
                        }
                    } else if (coopAwayLong() == coopAwayLong && this.coopRelayOpen == (z3 = z2)) {
                    }
                    i3++;
                    z2 = z3;
                } catch (InterruptedException unused5) {
                }
            }
        }
        if (z) {
            SocialApi.sendMp(str3, file, true);
        }
        try {
            SocialApi.post("coop", SocialApi.body("action", "leave", "room", str3));
        } catch (Exception unused6) {
        }
    }

    private static void writeMpRanks(JSONObject jSONObject, File file) {
        if (file == null) {
            return;
        }
        StringBuilder sb = new StringBuilder();
        JSONObject optJSONObject = jSONObject.optJSONObject("host");
        if (optJSONObject != null && optJSONObject.has("mp")) {
            sb.append(CoopApi.latinName(optJSONObject.optString("nick")));
            sb.append('=');
            sb.append(optJSONObject.optInt("mp"));
            sb.append('\n');
        }
        JSONArray optJSONArray = jSONObject.optJSONArray("members");
        for (int i = 0; optJSONArray != null && i < optJSONArray.length(); i++) {
            JSONObject optJSONObject2 = optJSONArray.optJSONObject(i);
            if (optJSONObject2 != null && optJSONObject2.has("mp")) {
                sb.append(CoopApi.latinName(optJSONObject2.optString("nick")));
                sb.append('=');
                sb.append(optJSONObject2.optInt("mp"));
                sb.append('\n');
            }
        }
        if (sb.length() == 0) {
            return;
        }
        try {
            FileOutputStream fileOutputStream = new FileOutputStream(new File(file, "mp_ranks.txt"));
            try {
                fileOutputStream.write(sb.toString().getBytes(StandardCharsets.UTF_8));
                fileOutputStream.close();
            } finally {
            }
        } catch (Exception unused) {
        }
    }

    private void mpCredited(JSONObject jSONObject) {
        if (jSONObject == null) {
            return;
        }
        int optInt = jSONObject.optInt("points");
        int optInt2 = jSONObject.optInt("xp");
        int optInt3 = jSONObject.optInt("place");
        int optInt4 = jSONObject.optInt("players");
        StringBuilder sb = new StringBuilder("Бой засчитан");
        if (optInt3 > 0 && optInt4 > 1) {
            sb.append(" · ");
            sb.append(optInt3);
            sb.append(" место из ");
            sb.append(optInt4);
        }
        if (jSONObject.optBoolean("won")) {
            sb.append(" · ПОБЕДА");
        }
        if (optInt > 0) {
            sb.append(" · +");
            sb.append(optInt);
            sb.append(" очк. рейтинга");
        }
        if (optInt2 > 0) {
            sb.append(" · +");
            sb.append(optInt2);
            sb.append(" опыта");
        }
        if ("first_win".equals(jSONObject.optString("bonus"))) {
            sb.append("\nПервая победа дня: +100 опыта!");
        } else if ("first_match".equals(jSONObject.optString("bonus"))) {
            sb.append("\nПервый бой дня: +50 опыта");
        }
        if (jSONObject.optBoolean("rankUp")) {
            sb.append("\nНовое боевое звание: ");
            sb.append(jSONObject.optString("rankTitle"));
            sb.append("!");
        }
        final String sb2 = sb.toString();
        runOnUiThread(new Runnable() { // from class: ru.stalker.soc.GameActivity$$ExternalSyntheticLambda10
            @Override // java.lang.Runnable
            public final void run() {
                GameActivity.this.m7928lambda$mpCredited$18$rustalkersocGameActivity(sb2);
            }
        });
    }

    /* renamed from: lambda$mpCredited$18$ru-stalker-soc-GameActivity, reason: not valid java name */
    /* synthetic */ void m7928lambda$mpCredited$18$rustalkersocGameActivity(String str) {
        Toast.makeText(this, str, 1).show();
    }

    private static boolean coopHostQuit() {
        try {
            return (nativeMenuState() & 8) != 0;
        } catch (Throwable unused) {
            return false;
        }
    }

    private static boolean coopFollowing() {
        try {
            return (nativeMenuState() & 4) != 0;
        } catch (Throwable unused) {
            return false;
        }
    }

    private void coopEnded(final String str) {
        runOnUiThread(new Runnable() { // from class: ru.stalker.soc.GameActivity$$ExternalSyntheticLambda27
            @Override // java.lang.Runnable
            public final void run() {
                GameActivity.this.m7916lambda$coopEnded$19$rustalkersocGameActivity(str);
            }
        });
    }

    /* renamed from: lambda$coopEnded$19$ru-stalker-soc-GameActivity, reason: not valid java name */
    /* synthetic */ void m7916lambda$coopEnded$19$rustalkersocGameActivity(String str) {
        if (this.coopEnding || isFinishing() || isDestroyed()) {
            return;
        }
        this.coopEnding = true;
        CoopLog.ev("отряд распущен: " + str);
        Intent intent = new Intent(this, (Class<?>) LauncherActivity.class);
        intent.addFlags(872415232);
        intent.putExtra("coop_ended", str);
        startActivity(intent);
        finish();
    }

    private void setupShop() {
        String stringExtra = getIntent().getStringExtra("shop_dir");
        if (stringExtra == null) {
            return;
        }
        String stringExtra2 = getIntent().getStringExtra("coop_mode");
        if (stringExtra2 == null || !stringExtra2.matches("(dm|tdm|ah|cta):.*")) {
            this.shopDir = new File(stringExtra);
            File file = new File(this.shopDir, "delivered.txt");
            if (file.isFile()) {
                try {
                    for (String str : new String(Files.readAllBytes(file.toPath()), "UTF-8").split("\n")) {
                        if (!str.trim().isEmpty()) {
                            this.delivered.add(str.trim());
                        }
                    }
                } catch (Exception unused) {
                }
            }
            this.shopTick.postDelayed(this.shopLoop, 3000L);
            if (getSharedPreferences("launcher", 4).getBoolean("pause_shop", true)) {
                View makeShopButton = makeShopButton();
                this.shopPill = makeShopButton;
                makeShopButton.setVisibility(8);
                float f = getResources().getDisplayMetrics().density;
                RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(Math.round(250.0f * f), Math.round(125.0f * f));
                layoutParams.addRule(12);
                if (shopRight()) {
                    layoutParams.addRule(11);
                    layoutParams.rightMargin = Math.round((-8.0f) * f);
                } else {
                    layoutParams.addRule(9);
                    layoutParams.leftMargin = Math.round((-8.0f) * f);
                }
                layoutParams.bottomMargin = Math.round((-6.0f) * f);
                mLayout.addView(this.shopPill, layoutParams);
                this.shopTeaser = new ShopMini.Teaser(this, new ShopMini.Teaser.Source() { // from class: ru.stalker.soc.GameActivity$$ExternalSyntheticLambda7
                    @Override // ru.stalker.soc.ShopMini.Teaser.Source
                    public final ShopMini.Host host() {
                        return GameActivity.this.m7933lambda$setupShop$20$rustalkersocGameActivity();
                    }
                }, new ShopMini.Teaser.OnPick() { // from class: ru.stalker.soc.GameActivity$$ExternalSyntheticLambda8
                    @Override // ru.stalker.soc.ShopMini.Teaser.OnPick
                    public final void open(ShopMini.Pick pick) {
                        GameActivity.this.m7934lambda$setupShop$21$rustalkersocGameActivity(pick);
                    }
                });
                RelativeLayout.LayoutParams layoutParams2 = new RelativeLayout.LayoutParams(Math.round(236.0f * f), Math.round(84.0f * f));
                layoutParams2.addRule(12);
                layoutParams2.addRule(shopRight() ? 11 : 9);
                float f2 = 2.0f * f;
                if (shopRight()) {
                    layoutParams2.rightMargin = Math.round(f2);
                } else {
                    layoutParams2.leftMargin = Math.round(f2);
                }
                layoutParams2.bottomMargin = Math.round(f * 124.0f);
                mLayout.addView(this.shopTeaser, layoutParams2);
            }
        }
    }

    /* renamed from: lambda$setupShop$20$ru-stalker-soc-GameActivity, reason: not valid java name */
    /* synthetic */ ShopMini.Host m7933lambda$setupShop$20$rustalkersocGameActivity() {
        ShopPage shopPage = this.shopCache;
        if (shopPage == null) {
            return null;
        }
        return shopPage.miniHost();
    }

    /* renamed from: lambda$setupShop$21$ru-stalker-soc-GameActivity, reason: not valid java name */
    /* synthetic */ void m7934lambda$setupShop$21$rustalkersocGameActivity(ShopMini.Pick pick) {
        openShop();
        ShopPage shopPage = this.shop;
        if (shopPage != null) {
            shopPage.openPick(pick);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setPill(boolean z) {
        View view = this.shopPill;
        if (view == null) {
            return;
        }
        if (z == (view.getVisibility() == 0)) {
            return;
        }
        if (this.shopTeaser != null) {
            if (z) {
                ensureShop().prefetch();
            }
            this.shopTeaser.setRunning(z);
        }
        this.shopPill.animate().cancel();
        if (z) {
            this.shopPill.setVisibility(0);
            this.shopPill.setAlpha(0.0f);
            this.shopPill.setTranslationX((shopRight() ? 60 : -60) * getResources().getDisplayMetrics().density);
            this.shopPill.animate().alpha(1.0f).translationX(0.0f).setDuration(320L).setInterpolator(new DecelerateInterpolator(2.0f)).start();
            ValueAnimator valueAnimator = this.shopPillAnim;
            if (valueAnimator != null && !valueAnimator.isStarted()) {
                this.shopPillAnim.start();
            }
            this.lastFetch = -100000L;
            return;
        }
        this.shopPill.setVisibility(8);
        ValueAnimator valueAnimator2 = this.shopPillAnim;
        if (valueAnimator2 != null) {
            valueAnimator2.cancel();
        }
    }

    private View makeShopButton() {
        final float f = getResources().getDisplayMetrics().density;
        FrameLayout frameLayout = new FrameLayout(this);
        frameLayout.setClipChildren(false);
        frameLayout.setClipToPadding(false);
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(1);
        linearLayout.setGravity(8388613);
        linearLayout.setClipChildren(false);
        linearLayout.setClipToPadding(false);
        TextView textView = new TextView(this);
        this.shopBalance = textView;
        textView.setTypeface(SettingsWidgets.COND);
        this.shopBalance.setTextSize(13.0f);
        this.shopBalance.setTextColor(-865448);
        this.shopBalance.setLetterSpacing(0.04f);
        GradientDrawable gradientDrawable = new GradientDrawable();
        float f2 = 10.0f * f;
        gradientDrawable.setCornerRadius(f2);
        gradientDrawable.setColor(-267251447);
        gradientDrawable.setStroke(Math.max(1, Math.round(f)), -857690064);
        this.shopBalance.setBackground(gradientDrawable);
        final float f3 = 3.0f * f;
        this.shopBalance.setPadding(Math.round(9.0f * f), Math.round(2.0f * f), Math.round(f2), Math.round(f3));
        this.shopBalance.setRotation(-4.0f);
        this.shopBalance.setVisibility(4);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        layoutParams.rightMargin = Math.round(f * 18.0f);
        layoutParams.bottomMargin = Math.round((-9.0f) * f);
        this.shopBalance.setElevation(6.0f * f);
        linearLayout.addView(this.shopBalance, layoutParams);
        final FrameLayout frameLayout2 = new FrameLayout(this);
        this.shopPlate = frameLayout2;
        TextView makeSlat = LauncherActivity.makeSlat(this, "", true, 54.0f);
        makeSlat.setAllCaps(false);
        ShopPage.TokenDrawable tokenDrawable = new ShopPage.TokenDrawable();
        int round = Math.round(24.0f * f);
        tokenDrawable.setBounds(0, 0, round, round);
        SpannableStringBuilder spannableStringBuilder = new SpannableStringBuilder("●  МАГАЗИН");
        spannableStringBuilder.setSpan(new ShopPage.CenteredImageSpan(tokenDrawable), 0, 1, 33);
        makeSlat.setText(spannableStringBuilder);
        makeSlat.setTextSize(16.0f);
        float f4 = 26.0f * f;
        makeSlat.setPadding(Math.round(f4), Math.round(f3), Math.round(f4), Math.round(5.0f * f));
        makeSlat.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.soc.GameActivity$$ExternalSyntheticLambda40
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                GameActivity.this.m7924lambda$makeShopButton$22$rustalkersocGameActivity(view);
            }
        });
        frameLayout2.addView(makeSlat, new FrameLayout.LayoutParams(-2, -2));
        final View view = new View(this);
        view.setBackground(new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT, new int[]{16777215, -1996488705, 16777215}));
        view.setRotation(18.0f);
        view.setTranslationX((-90.0f) * f);
        frameLayout2.addView(view, new FrameLayout.LayoutParams(Math.round(36.0f * f), Math.round(90.0f * f), 16));
        frameLayout2.setOutlineProvider(new ViewOutlineProvider() { // from class: ru.stalker.soc.GameActivity.12
            @Override // android.view.ViewOutlineProvider
            public void getOutline(View view2, Outline outline) {
                outline.setRoundRect(Math.round(f3), Math.round(f3), Math.round(view2.getWidth() - f3), Math.round(view2.getHeight() - f3), f * 6.0f);
            }
        });
        frameLayout2.setClipToOutline(true);
        frameLayout2.setElevation(4.0f * f);
        linearLayout.addView(frameLayout2, new LinearLayout.LayoutParams(-2, -2));
        frameLayout.addView(linearLayout, new FrameLayout.LayoutParams(-2, -2, 17));
        ValueAnimator ofFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
        this.shopPillAnim = ofFloat;
        ofFloat.setDuration(4000L);
        this.shopPillAnim.setRepeatCount(-1);
        this.shopPillAnim.setInterpolator(new LinearInterpolator());
        this.shopPillAnim.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: ru.stalker.soc.GameActivity$$ExternalSyntheticLambda41
            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                GameActivity.lambda$makeShopButton$23(view, f, frameLayout2, valueAnimator);
            }
        });
        return frameLayout;
    }

    /* renamed from: lambda$makeShopButton$22$ru-stalker-soc-GameActivity, reason: not valid java name */
    /* synthetic */ void m7924lambda$makeShopButton$22$rustalkersocGameActivity(View view) {
        openShop();
    }

    static /* synthetic */ void lambda$makeShopButton$23(View view, float f, FrameLayout frameLayout, ValueAnimator valueAnimator) {
        float floatValue = ((Float) valueAnimator.getAnimatedValue()).floatValue();
        float min = Math.min(1.0f, floatValue / 0.25f);
        view.setTranslationX(((-90.0f) * f) + (min * min * (3.0f - (min * 2.0f)) * (frameLayout.getWidth() + (f * 180.0f))));
        float sin = (((float) Math.sin(floatValue * 3.141592653589793d * 2.0d)) * 0.02f) + 1.0f;
        frameLayout.setScaleX(sin);
        frameLayout.setScaleY(sin);
    }

    private void setShopBalance(long j) {
        if (this.shopBalance == null || j < 0) {
            return;
        }
        ShopPage.TokenDrawable tokenDrawable = new ShopPage.TokenDrawable();
        int round = Math.round(getResources().getDisplayMetrics().density * 14.0f);
        tokenDrawable.setBounds(0, 0, round, round);
        SpannableStringBuilder spannableStringBuilder = new SpannableStringBuilder("● " + ShopPage.fmt(j));
        spannableStringBuilder.setSpan(new ShopPage.CenteredImageSpan(tokenDrawable), 0, 1, 33);
        this.shopBalance.setText(spannableStringBuilder);
        this.shopBalance.setVisibility(0);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void fetchOrders() {
        this.fetching = true;
        this.lastFetch = SystemClock.uptimeMillis();
        final String wallet = ShopApi.wallet(this);
        this.shopIo.execute(new Runnable() { // from class: ru.stalker.soc.GameActivity$$ExternalSyntheticLambda15
            @Override // java.lang.Runnable
            public final void run() {
                GameActivity.this.m7919lambda$fetchOrders$25$rustalkersocGameActivity(wallet);
            }
        });
    }

    /* renamed from: lambda$fetchOrders$25$ru-stalker-soc-GameActivity, reason: not valid java name */
    /* synthetic */ void m7919lambda$fetchOrders$25$rustalkersocGameActivity(String str) {
        final JSONArray jSONArray = null;
        final long j = -1;
        try {
            ShopApi.Reply reply = ShopApi.get(this.shopDir, "wallet?w=" + str);
            if (reply.ok()) {
                jSONArray = reply.body.optJSONArray("orders");
                j = reply.body.optLong("balance", -1L);
            }
        } catch (Exception unused) {
        }
        runOnUiThread(new Runnable() { // from class: ru.stalker.soc.GameActivity$$ExternalSyntheticLambda2
            @Override // java.lang.Runnable
            public final void run() {
                GameActivity.this.m7918lambda$fetchOrders$24$rustalkersocGameActivity(j, jSONArray);
            }
        });
    }

    /* renamed from: lambda$fetchOrders$24$ru-stalker-soc-GameActivity, reason: not valid java name */
    /* synthetic */ void m7918lambda$fetchOrders$24$rustalkersocGameActivity(long j, JSONArray jSONArray) {
        this.fetching = false;
        setShopBalance(j);
        if (jSONArray == null) {
            return;
        }
        for (int i = 0; i < jSONArray.length(); i++) {
            JSONObject optJSONObject = jSONArray.optJSONObject(i);
            if (optJSONObject != null) {
                String optString = optJSONObject.optString("id");
                if (!optString.isEmpty()) {
                    if (!this.delivered.contains(optString)) {
                        nativeShopDeliver(optString, optJSONObject.optString("s"), optJSONObject.optInt("n", 1));
                    } else if (!this.toAck.contains(optString)) {
                        this.toAck.add(optString);
                    }
                }
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void ack() {
        this.acking = true;
        final ArrayList arrayList = new ArrayList(this.toAck);
        final String wallet = ShopApi.wallet(this);
        this.shopIo.execute(new Runnable() { // from class: ru.stalker.soc.GameActivity$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                GameActivity.this.m7913lambda$ack$27$rustalkersocGameActivity(wallet, arrayList);
            }
        });
    }

    /* renamed from: lambda$ack$27$ru-stalker-soc-GameActivity, reason: not valid java name */
    /* synthetic */ void m7913lambda$ack$27$rustalkersocGameActivity(String str, final List list) {
        final boolean z;
        try {
            JSONObject jSONObject = new JSONObject();
            jSONObject.put("w", str);
            jSONObject.put("ids", new JSONArray((Collection) list));
            z = ShopApi.post(this.shopDir, "ack", jSONObject).ok();
        } catch (Exception unused) {
            z = false;
        }
        runOnUiThread(new Runnable() { // from class: ru.stalker.soc.GameActivity$$ExternalSyntheticLambda29
            @Override // java.lang.Runnable
            public final void run() {
                GameActivity.this.m7912lambda$ack$26$rustalkersocGameActivity(z, list);
            }
        });
    }

    /* renamed from: lambda$ack$26$ru-stalker-soc-GameActivity, reason: not valid java name */
    /* synthetic */ void m7912lambda$ack$26$rustalkersocGameActivity(boolean z, List list) {
        this.acking = false;
        if (z) {
            this.toAck.removeAll(list);
        }
    }

    private ShopPage ensureShop() {
        if (this.shopCache == null) {
            this.shopCache = new ShopPage(this, new ShopPage.Host() { // from class: ru.stalker.soc.GameActivity.13
                @Override // ru.stalker.soc.ShopPage.Host
                public boolean inGame() {
                    return true;
                }

                @Override // ru.stalker.soc.ShopPage.Host
                public File gameDir() {
                    File file = GameActivity.this.shopDir;
                    for (int i = 0; i < 3 && file != null; i++) {
                        file = file.getParentFile();
                    }
                    return file;
                }

                @Override // ru.stalker.soc.ShopPage.Host
                public File shopDir() {
                    return GameActivity.this.shopDir;
                }

                @Override // ru.stalker.soc.ShopPage.Host
                public void close() {
                    GameActivity.this.closeShop();
                }

                @Override // ru.stalker.soc.ShopPage.Host
                public TextView slat(String str, boolean z, float f) {
                    return LauncherActivity.makeSlat(GameActivity.this, str, z, f);
                }

                @Override // ru.stalker.soc.ShopPage.Host
                public String wallet() {
                    return ShopApi.wallet(GameActivity.this);
                }

                @Override // ru.stalker.soc.ShopPage.Host
                public void bought(String str, String str2, int i) {
                    GameActivity.nativeShopDeliver(str, str2, i);
                }

                @Override // ru.stalker.soc.ShopPage.Host
                public void openPay(String str, String str2) {
                    GameActivity.this.startActivity(new Intent(GameActivity.this, (Class<?>) PayActivity.class).putExtra("url", str).putExtra("title", str2));
                }
            });
        }
        return this.shopCache;
    }

    private void openShop() {
        if (this.shopView != null || this.shopDir == null) {
            return;
        }
        TouchControls touchControls = this.controls;
        if (touchControls != null) {
            touchControls.releaseAll();
        }
        ShopPage ensureShop = ensureShop();
        this.shop = ensureShop;
        View view = ensureShop.view();
        this.shopView = view;
        view.animate().cancel();
        if (this.shopView.getParent() instanceof ViewGroup) {
            ((ViewGroup) this.shopView.getParent()).removeView(this.shopView);
        }
        mLayout.addView(this.shopView, new RelativeLayout.LayoutParams(-1, -1));
        setPill(false);
        this.shop.onShow();
        this.shopView.setAlpha(0.0f);
        this.shopView.animate().alpha(1.0f).setDuration(180L).start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void closeShop() {
        final View view = this.shopView;
        if (view == null) {
            return;
        }
        this.shop.onHide();
        this.shopView = null;
        this.shop = null;
        view.animate().alpha(0.0f).setDuration(150L).withEndAction(new Runnable() { // from class: ru.stalker.soc.GameActivity$$ExternalSyntheticLambda26
            @Override // java.lang.Runnable
            public final void run() {
                GameActivity.mLayout.removeView(view);
            }
        }).start();
        this.lastFetch = -100000L;
    }

    static synchronized void note(String str) {
        synchronized (GameActivity.class) {
            if (activityLog == null) {
                return;
            }
            try {
                FileWriter fileWriter = new FileWriter(activityLog, true);
                try {
                    fileWriter.write(String.format(Locale.ROOT, "%7.2f %s\n", Float.valueOf((SystemClock.uptimeMillis() - t0) / 1000.0f), str));
                    fileWriter.close();
                } catch (Throwable th) {
                    try {
                        fileWriter.close();
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                    }
                    throw th;
                }
            } catch (Exception unused) {
            }
        }
    }

    private void preferMaxRefresh() {
        if (GameFiles.fpsLimit(this) >= 500 || GameFiles.fpsVSync(this)) {
            try {
                Display defaultDisplay = getWindowManager().getDefaultDisplay();
                Display.Mode mode = defaultDisplay.getMode();
                ArrayList arrayList = new ArrayList();
                Display.Mode mode2 = mode;
                for (Display.Mode mode3 : defaultDisplay.getSupportedModes()) {
                    if (mode3.getPhysicalWidth() == mode.getPhysicalWidth() && mode3.getPhysicalHeight() == mode.getPhysicalHeight()) {
                        arrayList.add(Integer.valueOf(Math.round(mode3.getRefreshRate())));
                        if (mode3.getRefreshRate() > mode2.getRefreshRate() + 0.5f) {
                            mode2 = mode3;
                        }
                    }
                }
                if (GameFiles.fpsAuto(this)) {
                    int size = arrayList.size();
                    int[] iArr = new int[size];
                    for (int i = 0; i < size; i++) {
                        iArr[i] = ((Integer) arrayList.get(i)).intValue();
                    }
                    try {
                        nativeSetRefreshModes(iArr);
                    } catch (Throwable unused) {
                    }
                    int i2 = this.paceHz;
                    Display.Mode modeFor = i2 > 0 ? modeFor(i2) : null;
                    if (modeFor != null) {
                        mode2 = modeFor;
                    }
                }
                WindowManager.LayoutParams attributes = getWindow().getAttributes();
                if (attributes.preferredDisplayModeId == 0 && mode2.getModeId() == mode.getModeId()) {
                    return;
                }
                SharedPreferences sharedPreferences = getSharedPreferences("launcher", 4);
                if (!this.dmSwitchWatched && sharedPreferences.getBoolean("dm_switch_pending", false)) {
                    sharedPreferences.edit().putBoolean("dm_switch_pending", false).putBoolean("dm_switch_hang", true).commit();
                    note("display mode: previous launch hung after mode switch, switching off");
                }
                if (sharedPreferences.getBoolean("dm_switch_hang", false) || attributes.preferredDisplayModeId == mode2.getModeId()) {
                    return;
                }
                if (!this.dmSwitchWatched) {
                    this.dmSwitchWatched = true;
                    sharedPreferences.edit().putBoolean("dm_switch_pending", true).commit();
                    watchDisplaySwitch(sharedPreferences, 0);
                }
                attributes.preferredDisplayModeId = mode2.getModeId();
                getWindow().setAttributes(attributes);
                note("display mode " + Math.round(mode2.getRefreshRate()) + " Hz (was " + Math.round(mode.getRefreshRate()) + ")");
            } catch (Throwable th) {
                note("display mode: " + String.valueOf(th));
            }
        }
    }

    private void watchDisplaySwitch(final SharedPreferences sharedPreferences, final int i) {
        getWindow().getDecorView().postDelayed(new Runnable() { // from class: ru.stalker.soc.GameActivity$$ExternalSyntheticLambda22
            @Override // java.lang.Runnable
            public final void run() {
                GameActivity.this.m7939lambda$watchDisplaySwitch$29$rustalkersocGameActivity(i, sharedPreferences);
            }
        }, 1000L);
    }

    /* renamed from: lambda$watchDisplaySwitch$29$ru-stalker-soc-GameActivity, reason: not valid java name */
    /* synthetic */ void m7939lambda$watchDisplaySwitch$29$rustalkersocGameActivity(int i, SharedPreferences sharedPreferences) {
        int i2;
        try {
            i2 = nativeMenuState();
        } catch (Throwable unused) {
            i2 = 0;
        }
        if (i2 != 0 || ((isFinishing() || isDestroyed()) && i < 25)) {
            sharedPreferences.edit().putBoolean("dm_switch_pending", false).apply();
        } else {
            if (isFinishing() || isDestroyed() || i >= 600) {
                return;
            }
            watchDisplaySwitch(sharedPreferences, i + 1);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public Display.Mode modeFor(int i) {
        Display defaultDisplay = getWindowManager().getDefaultDisplay();
        Display.Mode mode = defaultDisplay.getMode();
        for (Display.Mode mode2 : defaultDisplay.getSupportedModes()) {
            if (mode2.getPhysicalWidth() == mode.getPhysicalWidth() && mode2.getPhysicalHeight() == mode.getPhysicalHeight() && Math.abs(mode2.getRefreshRate() - i) < 1.0f) {
                return mode2;
            }
        }
        return null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean thermalHot() {
        long uptimeMillis = SystemClock.uptimeMillis();
        if (uptimeMillis - this.thermalAt < 5000) {
            return this.thermalHot;
        }
        this.thermalAt = uptimeMillis;
        try {
            PowerManager powerManager = (PowerManager) getSystemService("power");
            boolean z = this.thermalHot;
            if (Build.VERSION.SDK_INT >= 30) {
                float thermalHeadroom = powerManager.getThermalHeadroom(10);
                if (Float.isNaN(thermalHeadroom)) {
                    this.thermalHot = powerManager.getCurrentThermalStatus() >= 2;
                } else {
                    if (thermalHeadroom >= 0.85f || (this.thermalHot && thermalHeadroom >= 0.7f)) {
                        r5 = true;
                    }
                    this.thermalHot = r5;
                }
            } else if (Build.VERSION.SDK_INT >= 29) {
                int currentThermalStatus = powerManager.getCurrentThermalStatus();
                if (currentThermalStatus >= 2 || (this.thermalHot && currentThermalStatus >= 1)) {
                    r5 = true;
                }
                this.thermalHot = r5;
            }
            boolean z2 = this.thermalHot;
            if (z != z2) {
                note(z2 ? "thermal: hot, refresh capped at 60 Hz" : "thermal: cool, refresh cap lifted");
            }
        } catch (Throwable unused) {
        }
        return this.thermalHot;
    }

    @Override // org.libsdl.app.SDLActivity, android.app.Activity
    protected void onResume() {
        String str;
        note("onResume");
        super.onResume();
        int i = this.resumeCount;
        this.resumeCount = i + 1;
        if (i > 0) {
            try {
                nativeAudioRouteChanged();
            } catch (Throwable unused) {
            }
        }
        preferMaxRefresh();
        this.paceTick.removeCallbacks(this.paceLoop);
        if (GameFiles.fpsAuto(this)) {
            this.paceTick.postDelayed(this.paceLoop, 1000L);
        }
        readVibro();
        this.paceTick.removeCallbacks(this.hapticLoop);
        this.paceTick.post(this.hapticLoop);
        this.paceTick.removeCallbacks(this.medalLoop);
        this.paceTick.postDelayed(this.medalLoop, 90000L);
        ShopPage shopPage = this.shop;
        if (shopPage != null) {
            shopPage.onResume();
        }
        try {
            str = getPackageManager().getPackageInfo(getPackageName(), 0).versionName;
        } catch (Exception unused2) {
            str = "";
        }
        Presence.start(getIntent() != null ? getIntent().getStringExtra("install_id") : null, str);
        String stringExtra = getIntent() != null ? getIntent().getStringExtra("shop_dir") : null;
        SocialApi.init(this, stringExtra != null ? new File(stringExtra) : null);
        if (stringExtra != null) {
            SocialApi.statsFile = new File(stringExtra, "stats.json");
        }
        final File file = this.perfFile;
        SocialApi.startPresence("game", new SocialApi.LevelSource() { // from class: ru.stalker.soc.GameActivity$$ExternalSyntheticLambda34
            @Override // ru.stalker.soc.SocialApi.LevelSource
            public final String level() {
                String levelFromPerf;
                levelFromPerf = GameActivity.levelFromPerf(file);
                return levelFromPerf;
            }
        });
        this.paceTick.removeCallbacks(this.legendLoop);
        if (this.legendBanner != null) {
            this.paceTick.post(this.legendLoop);
        }
        this.paceTick.removeCallbacks(this.liveLoop);
        LiveHud liveHud = this.liveHud;
        if (liveHud != null) {
            liveHud.start();
            this.paceTick.post(this.liveLoop);
        }
        ArenaHud arenaHud = this.arenaHud;
        if (arenaHud != null) {
            arenaHud.start();
        }
        WarHud warHud = this.warHud;
        if (warHud != null) {
            warHud.start();
        }
    }

    private void makeFallen() {
        String stringExtra = getIntent().getStringExtra("shop_dir");
        if (stringExtra == null) {
            return;
        }
        this.fallen = new FallenPlaque(this, new FallenPlaque.Gate() { // from class: ru.stalker.soc.GameActivity$$ExternalSyntheticLambda25
            @Override // ru.stalker.soc.FallenPlaque.Gate
            public final boolean open() {
                return GameActivity.this.m7921lambda$makeFallen$31$rustalkersocGameActivity();
            }
        }, new File(stringExtra));
        mLayout.addView(this.fallen, new ViewGroup.LayoutParams(-1, -1));
        this.fallen.start();
    }

    /* renamed from: lambda$makeFallen$31$ru-stalker-soc-GameActivity, reason: not valid java name */
    /* synthetic */ boolean m7921lambda$makeFallen$31$rustalkersocGameActivity() {
        TouchControls touchControls = this.controls;
        if (touchControls != null && touchControls.getVisibility() == 0 && this.shopView == null && !this.controls.isEditing()) {
            try {
                int nativeMenuState = nativeMenuState();
                if ((nativeMenuState & 2) != 0 && (nativeMenuState & 1) == 0 && (nativeMenuState & 16) == 0) {
                    return true;
                }
            } catch (Throwable unused) {
            }
        }
        return false;
    }

    private static int intExtra(Intent intent, String str) {
        try {
            String stringExtra = intent.getStringExtra(str);
            if (stringExtra == null) {
                return -1;
            }
            return Integer.parseInt(stringExtra);
        } catch (NumberFormatException unused) {
            return -1;
        }
    }

    private void makeArena() {
        String str;
        String stringExtra = getIntent().getStringExtra("coop_mode");
        String stringExtra2 = getIntent().getStringExtra("args");
        if (stringExtra != null && stringExtra.matches("(dm|tdm):[a-z0-9_]+") && GameFiles.isSpArena(stringExtra.substring(stringExtra.indexOf(58) + 1))) {
            str = stringExtra.substring(stringExtra.indexOf(58) + 1);
        } else {
            if (stringExtra2 != null) {
                Matcher matcher = Pattern.compile("server\\(([a-z0-9_]+)/(dm|tdm)/").matcher(stringExtra2);
                if (matcher.find() && GameFiles.isSpArena(matcher.group(1))) {
                    str = matcher.group(1);
                }
            }
            str = null;
        }
        if (str == null) {
            return;
        }
        Intent intent = getIntent();
        String modeOf = WarHud.modeOf(stringExtra2);
        if (modeOf != null) {
            this.warHud = new WarHud(this, modeOf, intent.getStringExtra("arena_t1"), intent.getStringExtra("arena_t2"), intExtra(intent, "arena_e1"), intExtra(intent, "arena_c1"), intExtra(intent, "arena_e2"), intExtra(intent, "arena_c2"), new WarHud.Engine() { // from class: ru.stalker.soc.GameActivity.15
                @Override // ru.stalker.soc.WarHud.Engine
                public List<RectF> occupied() {
                    return GameActivity.this.controls != null ? GameActivity.this.controls.occupied() : Collections.EMPTY_LIST;
                }

                @Override // ru.stalker.soc.WarHud.Engine
                public String poll() {
                    try {
                        return GameActivity.nativeArenaPoll();
                    } catch (Throwable unused) {
                        return "";
                    }
                }

                @Override // ru.stalker.soc.WarHud.Engine
                public void kit(int i) {
                    try {
                        GameActivity.nativeWarKit(i);
                    } catch (Throwable unused) {
                    }
                }

                @Override // ru.stalker.soc.WarHud.Engine
                public boolean inWorld() {
                    if (GameActivity.this.shopView == null && GameActivity.this.ctrlPanel == null) {
                        try {
                            int nativeMenuState = GameActivity.nativeMenuState();
                            if ((nativeMenuState & 2) != 0 && (nativeMenuState & 1) == 0) {
                                return true;
                            }
                        } catch (Throwable unused) {
                        }
                    }
                    return false;
                }
            });
            mLayout.addView(this.warHud, new ViewGroup.LayoutParams(-1, -1));
            this.warHud.start();
        } else {
            this.arenaHud = new ArenaHud(this, str, intent.getStringExtra("arena_t1"), intent.getStringExtra("arena_t2"), intExtra(intent, "arena_e1"), intExtra(intent, "arena_c1"), intExtra(intent, "arena_e2"), intExtra(intent, "arena_c2"), new ArenaHud.Engine() { // from class: ru.stalker.soc.GameActivity.16
                @Override // ru.stalker.soc.ArenaHud.Engine
                public List<RectF> occupied() {
                    return GameActivity.this.controls != null ? GameActivity.this.controls.occupied() : Collections.EMPTY_LIST;
                }

                @Override // ru.stalker.soc.ArenaHud.Engine
                public String poll() {
                    try {
                        return GameActivity.nativeArenaPoll();
                    } catch (Throwable unused) {
                        return "";
                    }
                }

                @Override // ru.stalker.soc.ArenaHud.Engine
                public boolean inWorld() {
                    if (GameActivity.this.shopView == null && GameActivity.this.ctrlPanel == null) {
                        try {
                            int nativeMenuState = GameActivity.nativeMenuState();
                            if ((nativeMenuState & 2) != 0 && (nativeMenuState & 1) == 0) {
                                return true;
                            }
                        } catch (Throwable unused) {
                        }
                    }
                    return false;
                }
            });
            mLayout.addView(this.arenaHud, new ViewGroup.LayoutParams(-1, -1));
            this.arenaHud.start();
        }
    }

    private void makeLive() {
        String stringExtra = getIntent().getStringExtra("shop_dir");
        String stringExtra2 = getIntent().getStringExtra("coop_mode");
        if (stringExtra != null) {
            if (stringExtra2 == null || !stringExtra2.matches("(dm|tdm|ah|cta):.*")) {
                final File file = new File(stringExtra);
                LiveHud liveHud = new LiveHud(this, new LiveHud.Engine() { // from class: ru.stalker.soc.GameActivity.17
                    @Override // ru.stalker.soc.LiveHud.Engine
                    public String status() {
                        try {
                            return GameActivity.nativeLiveStatus();
                        } catch (Throwable unused) {
                            return "";
                        }
                    }

                    @Override // ru.stalker.soc.LiveHud.Engine
                    public String talkPoll() {
                        try {
                            return GameActivity.nativeLiveTalkPoll();
                        } catch (Throwable unused) {
                            return "";
                        }
                    }

                    @Override // ru.stalker.soc.LiveHud.Engine
                    public void talkPush(int i, byte[] bArr, byte[] bArr2, byte[] bArr3) {
                        try {
                            GameActivity.nativeLiveTalkPush(i, bArr, bArr2, bArr3);
                        } catch (Throwable unused) {
                        }
                    }

                    @Override // ru.stalker.soc.LiveHud.Engine
                    public boolean inWorld() {
                        if (!GameActivity.this.talkShown && !GameActivity.this.invShown && GameActivity.this.shopView == null && GameActivity.this.ctrlPanel == null) {
                            try {
                                int nativeMenuState = GameActivity.nativeMenuState();
                                if ((nativeMenuState & 2) != 0 && (nativeMenuState & 1) == 0) {
                                    return true;
                                }
                            } catch (Throwable unused) {
                            }
                        }
                        return false;
                    }
                });
                this.liveHud = liveHud;
                liveHud.onEvent(new Runnable() { // from class: ru.stalker.soc.GameActivity$$ExternalSyntheticLambda31
                    @Override // java.lang.Runnable
                    public final void run() {
                        SocialApi.statsNow();
                    }
                });
                this.liveHud.big = new Supplier() { // from class: ru.stalker.soc.GameActivity$$ExternalSyntheticLambda32
                    @Override // java.util.function.Supplier
                    public final Object get() {
                        return GameActivity.this.m7922lambda$makeLive$32$rustalkersocGameActivity();
                    }
                };
                mLayout.addView(this.liveHud, new ViewGroup.LayoutParams(-1, -1));
                this.liveIo.execute(new Runnable() { // from class: ru.stalker.soc.GameActivity$$ExternalSyntheticLambda33
                    @Override // java.lang.Runnable
                    public final void run() {
                        GameActivity.this.m7923lambda$makeLive$33$rustalkersocGameActivity(file);
                    }
                });
            }
        }
    }

    /* renamed from: lambda$makeLive$32$ru-stalker-soc-GameActivity, reason: not valid java name */
    /* synthetic */ LegendBanner m7922lambda$makeLive$32$rustalkersocGameActivity() {
        return this.legendBanner;
    }

    /* renamed from: lambda$makeLive$33$ru-stalker-soc-GameActivity, reason: not valid java name */
    /* synthetic */ void m7923lambda$makeLive$33$rustalkersocGameActivity(File file) {
        LiveSync.fetch(this, file);
    }

    /* renamed from: ru.stalker.soc.GameActivity$18, reason: invalid class name */
    class AnonymousClass18 implements Runnable {
        AnonymousClass18() {
        }

        @Override // java.lang.Runnable
        public void run() {
            final String str;
            if (GameActivity.this.liveHud == null) {
                return;
            }
            String stringExtra = GameActivity.this.getIntent().getStringExtra("shop_dir");
            final File file = stringExtra == null ? null : new File(stringExtra);
            GameActivity gameActivity = GameActivity.this;
            int i = gameActivity.liveN;
            gameActivity.liveN = i + 1;
            if (i % 6 == 0 && file != null) {
                GameActivity.this.liveIo.execute(new Runnable() { // from class: ru.stalker.soc.GameActivity$18$$ExternalSyntheticLambda0
                    @Override // java.lang.Runnable
                    public final void run() {
                        GameActivity.AnonymousClass18.this.m7940lambda$run$0$rustalkersocGameActivity$18(file);
                    }
                });
            }
            if (i % 4 == 1) {
                try {
                    str = GameActivity.nativeLiveSnap();
                } catch (Throwable unused) {
                    str = "";
                }
                GameActivity.this.liveIo.execute(new Runnable() { // from class: ru.stalker.soc.GameActivity$18$$ExternalSyntheticLambda1
                    @Override // java.lang.Runnable
                    public final void run() {
                        GameActivity.AnonymousClass18.this.m7941lambda$run$1$rustalkersocGameActivity$18(str);
                    }
                });
            }
            GameActivity.this.paceTick.postDelayed(this, 30000L);
        }

        /* renamed from: lambda$run$0$ru-stalker-soc-GameActivity$18, reason: not valid java name */
        /* synthetic */ void m7940lambda$run$0$rustalkersocGameActivity$18(File file) {
            LiveSync.fetch(GameActivity.this, file);
        }

        /* renamed from: lambda$run$1$ru-stalker-soc-GameActivity$18, reason: not valid java name */
        /* synthetic */ void m7941lambda$run$1$rustalkersocGameActivity$18(String str) {
            LiveSync.snap(GameActivity.this, str);
        }
    }

    private void makeLegend() {
        String stringExtra = getIntent().getStringExtra("shop_dir");
        String stringExtra2 = getIntent().getStringExtra("coop_mode");
        if (stringExtra != null) {
            if (stringExtra2 == null || !stringExtra2.matches("(dm|tdm|ah|cta):.*")) {
                this.legendFile = new File(stringExtra, "legend.txt");
                this.legendBanner = new LegendBanner(this);
                mLayout.addView(this.legendBanner, new ViewGroup.LayoutParams(-1, -1));
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void legendReport() {
        this.paceTick.removeCallbacks(this.medalLoop);
        this.paceTick.post(this.medalLoop);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code restructure failed: missing block: B:30:0x0088, code lost:
    
        if ("menu".equals(r4) != false) goto L28;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static java.lang.String levelFromPerf(java.io.File r7) {
        /*
            r0 = 0
            if (r7 == 0) goto La0
            boolean r1 = r7.isFile()
            if (r1 != 0) goto Lb
            goto La0
        Lb:
            java.io.RandomAccessFile r1 = new java.io.RandomAccessFile     // Catch: java.lang.Exception -> La0
            java.lang.String r2 = "r"
            r1.<init>(r7, r2)     // Catch: java.lang.Exception -> La0
            long r2 = r1.length()     // Catch: java.lang.Throwable -> L96
            r4 = 700(0x2bc, double:3.46E-321)
            long r4 = java.lang.Math.min(r2, r4)     // Catch: java.lang.Throwable -> L96
            int r7 = (int) r4     // Catch: java.lang.Throwable -> L96
            byte[] r4 = new byte[r7]     // Catch: java.lang.Throwable -> L96
            long r5 = (long) r7     // Catch: java.lang.Throwable -> L96
            long r2 = r2 - r5
            r1.seek(r2)     // Catch: java.lang.Throwable -> L96
            r1.readFully(r4)     // Catch: java.lang.Throwable -> L96
            java.lang.String r7 = new java.lang.String     // Catch: java.lang.Throwable -> L96
            java.lang.String r2 = "UTF-8"
            r7.<init>(r4, r2)     // Catch: java.lang.Throwable -> L96
            java.lang.String r2 = "\n"
            java.lang.String[] r7 = r7.split(r2)     // Catch: java.lang.Throwable -> L96
            int r2 = r7.length     // Catch: java.lang.Throwable -> L96
            r3 = 1
            int r2 = r2 - r3
        L37:
            if (r2 < 0) goto L92
            r4 = r7[r2]     // Catch: java.lang.Throwable -> L96
            java.lang.String r4 = r4.trim()     // Catch: java.lang.Throwable -> L96
            java.lang.String r5 = " "
            java.lang.String[] r4 = r4.split(r5)     // Catch: java.lang.Throwable -> L96
            int r5 = r4.length     // Catch: java.lang.Throwable -> L96
            r6 = 3
            if (r5 <= r6) goto L8f
            r5 = 0
            r5 = r4[r5]     // Catch: java.lang.Throwable -> L96
            java.lang.String r6 = "#"
            boolean r5 = r5.startsWith(r6)     // Catch: java.lang.Throwable -> L96
            if (r5 == 0) goto L55
            goto L8f
        L55:
            r4 = r4[r3]     // Catch: java.lang.Throwable -> L96
            java.lang.String r5 = "fps"
            boolean r5 = r5.equals(r4)     // Catch: java.lang.Throwable -> L96
            if (r5 == 0) goto L74
            r7 = r7[r2]     // Catch: java.lang.Throwable -> L96
            java.lang.String r2 = "\\|"
            java.lang.String[] r7 = r7.split(r2)     // Catch: java.lang.Throwable -> L96
            int r2 = r7.length     // Catch: java.lang.Throwable -> L96
            if (r2 <= r3) goto L71
            r7 = r7[r3]     // Catch: java.lang.Throwable -> L96
            java.lang.String r7 = r7.trim()     // Catch: java.lang.Throwable -> L96
            goto L73
        L71:
            java.lang.String r7 = ""
        L73:
            r4 = r7
        L74:
            boolean r7 = r4.isEmpty()     // Catch: java.lang.Throwable -> L96
            if (r7 != 0) goto L8a
            java.lang.String r7 = "-"
            boolean r7 = r7.equals(r4)     // Catch: java.lang.Throwable -> L96
            if (r7 != 0) goto L8a
            java.lang.String r7 = "menu"
            boolean r7 = r7.equals(r4)     // Catch: java.lang.Throwable -> L96
            if (r7 == 0) goto L8b
        L8a:
            r4 = r0
        L8b:
            r1.close()     // Catch: java.lang.Exception -> La0
            return r4
        L8f:
            int r2 = r2 + (-1)
            goto L37
        L92:
            r1.close()     // Catch: java.lang.Exception -> La0
            goto La0
        L96:
            r7 = move-exception
            r1.close()     // Catch: java.lang.Throwable -> L9b
            goto L9f
        L9b:
            r1 = move-exception
            r7.addSuppressed(r1)     // Catch: java.lang.Exception -> La0
        L9f:
            throw r7     // Catch: java.lang.Exception -> La0
        La0:
            return r0
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.soc.GameActivity.levelFromPerf(java.io.File):java.lang.String");
    }

    @Override // android.app.Activity, android.content.ComponentCallbacks2
    public void onTrimMemory(int i) {
        note("onTrimMemory " + i);
        Telemetry.sampleAsync("trim " + i);
        super.onTrimMemory(i);
    }

    @Override // org.libsdl.app.SDLActivity, android.app.Activity, android.content.ComponentCallbacks
    public void onLowMemory() {
        note("onLowMemory");
        super.onLowMemory();
    }

    private static void installJavaCrashHandler(final String str) {
        final Thread.UncaughtExceptionHandler defaultUncaughtExceptionHandler = Thread.getDefaultUncaughtExceptionHandler();
        Thread.setDefaultUncaughtExceptionHandler(new Thread.UncaughtExceptionHandler() { // from class: ru.stalker.soc.GameActivity$$ExternalSyntheticLambda9
            @Override // java.lang.Thread.UncaughtExceptionHandler
            public final void uncaughtException(Thread thread, Throwable th) {
                GameActivity.lambda$installJavaCrashHandler$34(str, defaultUncaughtExceptionHandler, thread, th);
            }
        });
    }

    static /* synthetic */ void lambda$installJavaCrashHandler$34(String str, Thread.UncaughtExceptionHandler uncaughtExceptionHandler, Thread thread, Throwable th) {
        try {
            PrintWriter printWriter = new PrintWriter(new FileWriter(str, true));
            try {
                printWriter.println("*** Java exception in thread \"" + thread.getName() + "\" ***");
                th.printStackTrace(printWriter);
                printWriter.close();
            } finally {
            }
        } catch (Throwable unused) {
        }
        note("java exception: " + String.valueOf(th));
        if (uncaughtExceptionHandler != null) {
            uncaughtExceptionHandler.uncaughtException(thread, th);
        }
    }

    @Override // org.libsdl.app.SDLActivity, android.app.Activity
    protected void onPause() {
        showUiAfterShot();
        this.paceTick.removeCallbacks(this.liveLoop);
        LiveHud liveHud = this.liveHud;
        if (liveHud != null) {
            liveHud.stop();
        }
        ArenaHud arenaHud = this.arenaHud;
        if (arenaHud != null) {
            arenaHud.stop();
        }
        WarHud warHud = this.warHud;
        if (warHud != null) {
            warHud.stop();
        }
        note("onPause");
        this.paceTick.removeCallbacks(this.paceLoop);
        Telemetry.sampleAsync("pause");
        Presence.stop();
        SocialApi.stopPresence();
        this.paceTick.removeCallbacks(this.legendLoop);
        this.paceTick.removeCallbacks(this.hapticLoop);
        this.paceTick.removeCallbacks(this.medalLoop);
        super.onPause();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean vibroOn() {
        return this.vibro;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void readVibro() {
        try {
            this.vibro = getSharedPreferences("launcher", 4).getBoolean("vibro", true);
        } catch (Throwable unused) {
        }
    }

    /* renamed from: ru.stalker.soc.GameActivity$21, reason: invalid class name */
    class AnonymousClass21 implements Runnable {
        AnonymousClass21() {
        }

        @Override // java.lang.Runnable
        public void run() {
            try {
                GameActivity.this.medalIo.execute(new Runnable() { // from class: ru.stalker.soc.GameActivity$21$$ExternalSyntheticLambda0
                    @Override // java.lang.Runnable
                    public final void run() {
                        GameActivity.AnonymousClass21.this.m7943lambda$run$1$rustalkersocGameActivity$21();
                    }
                });
            } catch (Throwable unused) {
            }
            GameActivity.this.paceTick.postDelayed(this, 90000L);
        }

        /* renamed from: lambda$run$1$ru-stalker-soc-GameActivity$21, reason: not valid java name */
        /* synthetic */ void m7943lambda$run$1$rustalkersocGameActivity$21() {
            JSONArray sendStatsLive = SocialApi.sendStatsLive();
            for (int i = 0; sendStatsLive != null && i < sendStatsLive.length(); i++) {
                final JSONObject optJSONObject = sendStatsLive.optJSONObject(i);
                if (optJSONObject != null) {
                    GameActivity.this.runOnUiThread(new Runnable() { // from class: ru.stalker.soc.GameActivity$21$$ExternalSyntheticLambda1
                        @Override // java.lang.Runnable
                        public final void run() {
                            GameActivity.AnonymousClass21.this.m7942lambda$run$0$rustalkersocGameActivity$21(optJSONObject);
                        }
                    });
                }
            }
        }

        /* renamed from: lambda$run$0$ru-stalker-soc-GameActivity$21, reason: not valid java name */
        /* synthetic */ void m7942lambda$run$0$rustalkersocGameActivity$21(JSONObject jSONObject) {
            if (GameActivity.this.medalToast != null) {
                GameActivity.this.medalToast.add(jSONObject);
            }
        }
    }

    @Override // org.libsdl.app.SDLActivity, android.app.Activity
    protected void onStop() {
        note("onStop");
        super.onStop();
        coopHostStopped();
    }

    private void hideBars() {
        if (Build.VERSION.SDK_INT >= 30) {
            getWindow().setDecorFitsSystemWindows(false);
            WindowInsetsController insetsController = getWindow().getInsetsController();
            if (insetsController != null) {
                insetsController.hide(WindowInsets.Type.systemBars());
                insetsController.setSystemBarsBehavior(2);
                return;
            }
            return;
        }
        if (Build.VERSION.SDK_INT >= 28) {
            WindowManager.LayoutParams attributes = getWindow().getAttributes();
            attributes.layoutInDisplayCutoutMode = 1;
            getWindow().setAttributes(attributes);
        }
        getWindow().clearFlags(2048);
        getWindow().addFlags(1024);
        getWindow().getDecorView().setSystemUiVisibility(5894);
    }

    @Override // org.libsdl.app.SDLActivity, android.app.Activity, android.view.Window.Callback
    public void onWindowFocusChanged(boolean z) {
        TouchControls touchControls;
        note("focus " + z);
        super.onWindowFocusChanged(z);
        if (z) {
            hideBars();
        }
        if (z || (touchControls = this.controls) == null) {
            return;
        }
        touchControls.releaseAll();
    }

    @Override // org.libsdl.app.SDLActivity, android.app.Activity, android.view.Window.Callback
    public boolean dispatchKeyEvent(KeyEvent keyEvent) {
        LiveHud liveHud;
        if (KeyBinds.isConsole(keyEvent.getKeyCode()) || padWheelButton(keyEvent)) {
            return true;
        }
        if (isPhoneTrigger(keyEvent) && this.controls != null) {
            if (keyEvent.getAction() == 0 && keyEvent.getRepeatCount() == 0) {
                this.controls.shoulderTrigger(keyEvent.getKeyCode() == 138, true);
            } else if (keyEvent.getAction() == 1) {
                this.controls.shoulderTrigger(keyEvent.getKeyCode() == 138, false);
            }
            return true;
        }
        if (keyEvent.getKeyCode() == 4 && (liveHud = this.liveHud) != null && liveHud.chatOpen()) {
            if (keyEvent.getAction() == 1) {
                this.liveHud.closeChat();
            }
            return true;
        }
        if (keyEvent.getKeyCode() == 4) {
            if (this.ctrlPanel != null) {
                if (keyEvent.getAction() == 1) {
                    closeControlsPanel();
                }
            } else if (this.shopView != null) {
                if (keyEvent.getAction() == 1 && !this.shop.back()) {
                    closeShop();
                }
            } else {
                TouchControls touchControls = this.controls;
                if (touchControls != null && touchControls.isEditing()) {
                    if (keyEvent.getAction() == 1) {
                        this.controls.endEdit(true);
                    }
                } else if (keyEvent.getAction() == 0 && keyEvent.getRepeatCount() == 0) {
                    SDLActivity.onNativeKeyDown(111);
                } else if (keyEvent.getAction() == 1) {
                    SDLActivity.onNativeKeyUp(111);
                }
            }
            return true;
        }
        return super.dispatchKeyEvent(keyEvent);
    }

    @Override // org.libsdl.app.SDLActivity, android.app.Activity
    protected void onDestroy() {
        showUiAfterShot();
        note("onDestroy");
        VoiceChat.stopAll();
        if (this.coop != null) {
            CoopKeepAlive.stop(this);
            this.coop.stop();
            CoopLog.finish(this.coopEnding ? "отряд распущен" : isFinishing() ? "игрок вышел из игры" : "окно игры закрыто системой");
        }
        this.coopSocialStop = true;
        if (this.coopSocial != null) {
            this.coopSocial.interrupt();
            try {
                this.coopSocial.join(1500L);
            } catch (InterruptedException unused) {
            }
        }
        CoopChat coopChat = this.coopChat;
        if (coopChat != null) {
            coopChat.stop();
        }
        SquadHud squadHud = this.squadHud;
        if (squadHud != null) {
            squadHud.stop();
        }
        FallenPlaque fallenPlaque = this.fallen;
        if (fallenPlaque != null) {
            fallenPlaque.stop();
        }
        HelpCall helpCall = this.helpCall;
        if (helpCall != null) {
            helpCall.stop();
        }
        TalkOverlay talkOverlay = this.talk;
        if (talkOverlay != null) {
            talkOverlay.stop();
        }
        InvOverlay invOverlay = this.inv;
        if (invOverlay != null) {
            invOverlay.stop();
        }
        super.onDestroy();
        Process.killProcess(Process.myPid());
    }

    private static boolean isPhoneTrigger(KeyEvent keyEvent) {
        InputDevice device;
        int keyCode = keyEvent.getKeyCode();
        return ((keyCode != 137 && keyCode != 138) || (device = keyEvent.getDevice()) == null || device.getKeyboardType() == 2) ? false : true;
    }

    /* renamed from: lambda$new$35$ru-stalker-soc-GameActivity, reason: not valid java name */
    /* synthetic */ void m7929lambda$new$35$rustalkersocGameActivity() {
        TouchControls touchControls;
        int i = this.padWheelKey;
        if (i == 0 || (touchControls = this.controls) == null) {
            return;
        }
        this.padWheelOpened = touchControls.padWheelOpen(i == 103);
    }

    private boolean padWheelAllowed(String str) {
        SharedPreferences sharedPreferences = getSharedPreferences("launcher", 4);
        if (!sharedPreferences.getBoolean("pad_wheels", true)) {
            return false;
        }
        for (String[] strArr : GamepadActivity.ACTIONS) {
            if (str.equals(GamepadActivity.binding(sharedPreferences, strArr)) && (strArr[0].equals("wpn_fire") || strArr[0].equals("wpn_zoom") || strArr[0].equals("llookout") || strArr[0].equals("rlookout"))) {
                return false;
            }
        }
        return true;
    }

    private boolean padWheelButton(KeyEvent keyEvent) {
        int keyCode = keyEvent.getKeyCode();
        if ((keyCode == 103 || keyCode == 102) && this.controls != null && this.shopView == null) {
            if (keyEvent.getAction() == 0) {
                int i = this.padWheelKey;
                if (i != 0) {
                    return i == keyCode;
                }
                if (keyEvent.getRepeatCount() == 0) {
                    if (padWheelAllowed(keyCode == 103 ? "gpRIGHT_SHOULDER" : "gpLEFT_SHOULDER")) {
                        this.padWheelKey = keyCode;
                        this.padWheelOpened = false;
                        this.controls.postDelayed(this.padWheelHold, 260L);
                        return true;
                    }
                }
                return false;
            }
            if (keyEvent.getAction() == 1 && keyCode == this.padWheelKey) {
                this.controls.removeCallbacks(this.padWheelHold);
                this.padWheelKey = 0;
                if (this.padWheelOpened) {
                    this.padWheelOpened = false;
                    this.controls.padWheelRelease();
                    MotionEvent motionEvent = this.padLastMotion;
                    if (motionEvent != null) {
                        this.padLastMotion = null;
                        super.dispatchGenericMotionEvent(motionEvent);
                        motionEvent.recycle();
                    }
                } else {
                    SDLControllerManager.onNativePadDown(keyEvent.getDeviceId(), keyCode);
                    SDLControllerManager.onNativePadUp(keyEvent.getDeviceId(), keyCode);
                }
                return true;
            }
        }
        return false;
    }

    @Override // android.app.Activity, android.view.Window.Callback
    public boolean dispatchGenericMotionEvent(MotionEvent motionEvent) {
        TouchControls touchControls = this.controls;
        if (touchControls != null && touchControls.padWheelActive() && (motionEvent.getSource() & 16777232) == 16777232) {
            float axisValue = motionEvent.getAxisValue(11);
            float axisValue2 = motionEvent.getAxisValue(14);
            float axisValue3 = motionEvent.getAxisValue(12);
            float axisValue4 = motionEvent.getAxisValue(13);
            float axisValue5 = motionEvent.getAxisValue(0);
            float axisValue6 = motionEvent.getAxisValue(1);
            if ((axisValue3 * axisValue3) + (axisValue4 * axisValue4) > (axisValue * axisValue) + (axisValue2 * axisValue2)) {
                axisValue = axisValue3;
                axisValue2 = axisValue4;
            }
            if ((axisValue5 * axisValue5) + (axisValue6 * axisValue6) <= (axisValue * axisValue) + (axisValue2 * axisValue2)) {
                axisValue5 = axisValue;
                axisValue6 = axisValue2;
            }
            this.controls.padWheelStick(axisValue5, axisValue6);
            MotionEvent motionEvent2 = this.padLastMotion;
            if (motionEvent2 != null) {
                motionEvent2.recycle();
            }
            this.padLastMotion = MotionEvent.obtain(motionEvent);
            return true;
        }
        return super.dispatchGenericMotionEvent(motionEvent);
    }
}
