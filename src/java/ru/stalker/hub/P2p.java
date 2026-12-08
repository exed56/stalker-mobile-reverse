package ru.stalker.hub;

import android.app.Activity;
import android.app.ActivityManager;
import android.app.Application;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.SharedPreferences;
import android.net.ConnectivityManager;
import android.net.Network;
import android.net.NetworkCapabilities;
import android.os.Bundle;
import android.os.Handler;
import android.os.HandlerThread;
import android.util.Log;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.InterruptedIOException;
import java.lang.Thread;
import java.net.HttpURLConnection;
import java.security.SecureRandom;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import org.json.JSONArray;
import org.json.JSONObject;
import org.libtorrent4j.AddTorrentParams;
import org.libtorrent4j.AlertListener;
import org.libtorrent4j.AnnounceEntry;
import org.libtorrent4j.FileStorage;
import org.libtorrent4j.Priority;
import org.libtorrent4j.SessionManager;
import org.libtorrent4j.SessionParams;
import org.libtorrent4j.SettingsPack;
import org.libtorrent4j.Sha1Hash;
import org.libtorrent4j.TorrentFlags;
import org.libtorrent4j.TorrentHandle;
import org.libtorrent4j.TorrentInfo;
import org.libtorrent4j.TorrentStatus;
import org.libtorrent4j.alerts.Alert;
import org.libtorrent4j.alerts.AlertType;
import org.libtorrent4j.alerts.FileErrorAlert;
import org.libtorrent4j.alerts.HashFailedAlert;
import org.libtorrent4j.alerts.SaveResumeDataAlert;
import org.libtorrent4j.alerts.TorrentAlert;
import org.libtorrent4j.alerts.TorrentErrorAlert;
import org.libtorrent4j.swig.settings_pack;
import org.libtorrent4j.swig.torrent_flags_t;
import ru.stalker.hub.TorrentDownload;

/* loaded from: classes.dex */
public final class P2p {
    static final String CATALOG_URL = "https://stalker-mobile.ru/files/p2p/catalog.json";
    static final long FREE_RESERVE = 268435456;
    private static final Map<String, String> GAME_PREFS;
    static final long HIDDEN_GRACE_MS = 60000;
    static final String IP = "http://192.144.58.41";
    public static final String K_BG = "p2p_bg";
    static final String K_CATALOG = "p2p_catalog";
    public static final String K_DOWN = "p2p_down";
    public static final String K_MOBILE = "p2p_mobile";
    static final String K_PORT = "p2p_port";
    public static final String K_SEED = "p2p_seed";
    public static final String K_UP = "p2p_up";
    static final String K_UP_TOTAL = "p2p_up_total";
    static final int MOD_MIN_RATE = 2000000;
    static final long MOD_NO_PEERS_MS = 10000;
    static final long MOD_RATE_WINDOW_MS = 20000;
    static final long POLICY_MS = 5000;
    static final long RESUME_SAVE_MS = 60000;
    static final String SITE = "https://stalker-mobile.ru";
    static final long STALL_MS = 90000;
    static final String STALL_TEXT = "\nЗагрузка стоит: у игроков в сети сейчас нет нужных частей, а наш сервер занят другими загрузками. Оставьте лаунчер открытым — продолжится сама с того же места. Если стоит дольше 10–15 минут, выберите другой способ загрузки на этой странице.";
    private static final String TAG = "StalkerP2p";
    public static final int UP_DEFAULT = 2;
    static final int UP_MOBILE_MIN = 16384;
    static final long WEB_GRACE_MS = 8000;
    static final long WEB_OFF_AFTER_MS = 45000;
    static final int WEB_OFF_RATE = 7000000;
    static final int WEB_ON_RATE = 3000000;
    private static final AlertListener alerts;
    private static boolean alertsGuarded;
    private static Context app;
    private static volatile String appliedKey;
    private static final Set<String> broken;
    private static volatile boolean catalogFetched;
    private static final Map<String, Entry> entries;
    private static volatile String fatal;
    private static final Map<String, Long> fetchRetryAt;
    private static volatile int hashFails;
    private static volatile long hiddenSince;
    private static volatile boolean jobActive;
    private static volatile Runnable jobDone;
    private static volatile String lastSeedTitles;
    private static volatile long lastUpRate;
    private static ConnectivityManager.NetworkCallback netCb;
    private static final Runnable policy;
    private static final Object resumeLock;
    private static final Map<String, Integer> resumeSaves;
    private static volatile List<Share> shares;
    private static SessionManager sm;
    private static final Map<String, TorrentInfo> tiCache;
    private static long upCounted;
    private static volatile int visible;
    private static Handler worker;
    public static final int[] UP_KB = {512, 1024, 2048, 5120, 0};
    public static final String[] UP_NAMES = {"0,5", "1", "2", "5", "∞"};
    static final String[] TRACKERS = {"https://stalker-mobile.ru/announce", "http://192.144.58.41/announce"};
    public static final Share ANOMALY = new Share("anomaly", "S.T.A.L.K.E.R. Anomaly", "launcher_anomaly", "d79ff81182be059b1b0f087f9b9fec0e52da52cc", "p2p/anomaly-1.5.3.torrent", "db", false, new String[]{"https://stalker-mobile.ru/files/p2p/anomaly-1.5.3/", "http://192.144.58.41/files/p2p/anomaly-1.5.3/"});
    public static final Share NS = new Share("ns", "«Народная солянка»", "launcher_ns", TorrentDownload.NS_HASH, TorrentDownload.NS_ASSET, TorrentDownload.NS_ROOT, true, new String[0]);

    static {
        HashMap hashMap = new HashMap();
        GAME_PREFS = hashMap;
        hashMap.put("soc", "launcher");
        hashMap.put("cop", "launcher_cop");
        hashMap.put("cs", "launcher_cs");
        entries = new ConcurrentHashMap();
        resumeLock = new Object();
        resumeSaves = new HashMap();
        lastSeedTitles = "";
        tiCache = new ConcurrentHashMap();
        fetchRetryAt = new ConcurrentHashMap();
        alerts = new AlertListener() { // from class: ru.stalker.hub.P2p.2
            @Override // org.libtorrent4j.AlertListener
            public int[] types() {
                return new int[]{AlertType.SAVE_RESUME_DATA.swig(), AlertType.SAVE_RESUME_DATA_FAILED.swig(), AlertType.FILE_ERROR.swig(), AlertType.TORRENT_ERROR.swig(), AlertType.HASH_FAILED.swig()};
            }

            @Override // org.libtorrent4j.AlertListener
            public void alert(Alert<?> alert) {
                AlertType type = alert.type();
                if (type == AlertType.SAVE_RESUME_DATA) {
                    SaveResumeDataAlert saveResumeDataAlert = (SaveResumeDataAlert) alert;
                    String hex = saveResumeDataAlert.handle().infoHash().toHex();
                    Entry entry = (Entry) P2p.entries.get(hex);
                    if (entry != null && !entry.seedOnly) {
                        try {
                            P2p.writeAtomic(new File(entry.stateDir, hex + ".resume"), AddTorrentParams.writeResumeDataBuf(saveResumeDataAlert.params()));
                        } catch (Exception e) {
                            Log.w(P2p.TAG, "resume not saved: " + String.valueOf(e));
                        }
                    }
                    P2p.doneResume(hex);
                    return;
                }
                if (type == AlertType.SAVE_RESUME_DATA_FAILED) {
                    P2p.doneResume(((TorrentAlert) alert).handle().infoHash().toHex());
                    return;
                }
                if (type == AlertType.FILE_ERROR) {
                    FileErrorAlert fileErrorAlert = (FileErrorAlert) alert;
                    Entry entryOf = P2p.entryOf(fileErrorAlert.handle());
                    if (entryOf != null && entryOf.seedOnly) {
                        Log.w(P2p.TAG, "seed file error " + fileErrorAlert.filename() + ": " + fileErrorAlert.error().getMessage());
                        P2p.broken.add(entryOf.share.hash);
                        P2p.poke(P2p.app);
                        return;
                    }
                    P2p.fatal = "Ошибка записи " + new File(fileErrorAlert.filename()).getName() + ": " + fileErrorAlert.error().getMessage();
                    return;
                }
                if (type == AlertType.TORRENT_ERROR) {
                    TorrentErrorAlert torrentErrorAlert = (TorrentErrorAlert) alert;
                    Entry entryOf2 = P2p.entryOf(torrentErrorAlert.handle());
                    if (entryOf2 != null && entryOf2.seedOnly) {
                        P2p.broken.add(entryOf2.share.hash);
                        P2p.poke(P2p.app);
                        return;
                    } else {
                        P2p.fatal = "Ошибка загрузки: " + torrentErrorAlert.error().getMessage();
                        return;
                    }
                }
                if (type == AlertType.HASH_FAILED) {
                    Entry entryOf3 = P2p.entryOf(((HashFailedAlert) alert).handle());
                    if (entryOf3 != null && entryOf3.seedOnly) {
                        Log.w(P2p.TAG, "seed hash failed: " + entryOf3.share.id);
                        P2p.broken.add(entryOf3.share.hash);
                        P2p.poke(P2p.app);
                        return;
                    }
                    P2p.hashFails++;
                }
            }
        };
        broken = Collections.synchronizedSet(new HashSet());
        policy = new Runnable() { // from class: ru.stalker.hub.P2p.3
            @Override // java.lang.Runnable
            public void run() {
                P2p.worker.removeCallbacks(this);
                try {
                    P2p.applyPolicy();
                } catch (Throwable th) {
                    Log.w(P2p.TAG, "policy: " + String.valueOf(th));
                }
                if (P2p.sm != null || P2p.visible > 0 || P2p.jobActive) {
                    P2p.worker.postDelayed(this, P2p.POLICY_MS);
                }
            }
        };
    }

    public static boolean on(Context context, String str) {
        SharedPreferences prefs = prefs(context);
        return K_MOBILE.equals(str) ? prefs.getBoolean(str, false) : prefs.getBoolean(str, true);
    }

    public static void set(Context context, String str, boolean z) {
        prefs(context).edit().putBoolean(str, z).apply();
        poke(context);
        if (K_BG.equals(str) || K_SEED.equals(str) || K_MOBILE.equals(str)) {
            P2pJob.schedule(context);
        }
    }

    public static int upIndex(Context context) {
        int i = prefs(context).getInt(K_UP, 2);
        if (i < 0 || i >= UP_KB.length) {
            return 2;
        }
        return i;
    }

    public static void setUpIndex(Context context, int i) {
        prefs(context).edit().putInt(K_UP, i).apply();
        appliedKey = null;
        poke(context);
    }

    static SharedPreferences prefs(Context context) {
        return context.getApplicationContext().getSharedPreferences("launcher", 4);
    }

    public static final class Share {
        public final String asset;
        public final String hash;
        public final String id;
        String modVersion;
        public final String prefs;
        public final String root;
        final boolean rootIsGameDir;
        public final String title;
        String url;
        final String[] web;

        Share(String str, String str2, String str3, String str4, String str5, String str6, boolean z, String[] strArr) {
            this.id = str;
            this.title = str2;
            this.prefs = str3;
            this.hash = str4;
            this.asset = str5;
            this.root = str6;
            this.rootIsGameDir = z;
            this.web = strArr;
        }

        public File saveDir(File file) {
            return this.rootIsGameDir ? file.getParentFile() : file;
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Removed duplicated region for block: B:38:0x0115 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:45:? A[Catch: Exception -> 0x011e, SYNTHETIC, TRY_LEAVE, TryCatch #3 {Exception -> 0x011e, blocks: (B:44:0x011d, B:43:0x011a, B:49:0x00fa, B:39:0x0115), top: B:8:0x0036, inners: #7 }] */
    /* JADX WARN: Removed duplicated region for block: B:59:0x0159 A[Catch: Exception -> 0x023e, TryCatch #2 {Exception -> 0x023e, blocks: (B:57:0x0149, B:59:0x0159, B:61:0x015f, B:63:0x0181, B:65:0x018b, B:68:0x0195, B:74:0x01a5, B:75:0x01aa, B:77:0x01b0, B:86:0x01ca), top: B:56:0x0149 }] */
    /* JADX WARN: Type inference failed for: r9v0, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r9v1 */
    /* JADX WARN: Type inference failed for: r9v2 */
    /* JADX WARN: Type inference failed for: r9v20 */
    /* JADX WARN: Type inference failed for: r9v21 */
    /* JADX WARN: Type inference failed for: r9v22 */
    /* JADX WARN: Type inference failed for: r9v3 */
    /* JADX WARN: Type inference failed for: r9v32, types: [java.util.List] */
    /* JADX WARN: Type inference failed for: r9v33 */
    /* JADX WARN: Type inference failed for: r9v35 */
    /* JADX WARN: Unreachable blocks removed: 2, instructions: 2 */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    static java.util.List<ru.stalker.hub.P2p.Share> shares() {
        /*
            Method dump skipped, instructions count: 613
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.hub.P2p.shares():java.util.List");
    }

    public static Share share(String str) {
        for (Share share : shares()) {
            if (share.hash.equals(str)) {
                return share;
            }
        }
        return null;
    }

    static Share modShare(String str, String str2, String str3) {
        String str4 = "mod:" + str + ":" + str3;
        for (Share share : shares()) {
            if (share.id.equals(str4) && str2.equals(share.modVersion)) {
                return share;
            }
        }
        return null;
    }

    static final class Entry {
        final long addedAt = System.currentTimeMillis();
        boolean downloading;
        final File save;
        boolean seedOnly;
        final Share share;
        final File stateDir;
        TorrentHandle th;

        Entry(Share share, File file, File file2) {
            this.share = share;
            this.save = file;
            this.stateDir = file2;
        }
    }

    public static void init(Application application) {
        if (app != null) {
            return;
        }
        app = application.getApplicationContext();
        HandlerThread handlerThread = new HandlerThread("p2p");
        handlerThread.start();
        worker = new Handler(handlerThread.getLooper());
        application.registerActivityLifecycleCallbacks(new AnonymousClass1());
    }

    /* renamed from: ru.stalker.hub.P2p$1, reason: invalid class name */
    class AnonymousClass1 implements Application.ActivityLifecycleCallbacks {
        @Override // android.app.Application.ActivityLifecycleCallbacks
        public void onActivityCreated(Activity activity, Bundle bundle) {
        }

        @Override // android.app.Application.ActivityLifecycleCallbacks
        public void onActivityDestroyed(Activity activity) {
        }

        @Override // android.app.Application.ActivityLifecycleCallbacks
        public void onActivityPaused(Activity activity) {
        }

        @Override // android.app.Application.ActivityLifecycleCallbacks
        public void onActivityResumed(Activity activity) {
        }

        @Override // android.app.Application.ActivityLifecycleCallbacks
        public void onActivitySaveInstanceState(Activity activity, Bundle bundle) {
        }

        AnonymousClass1() {
        }

        @Override // android.app.Application.ActivityLifecycleCallbacks
        public void onActivityStarted(Activity activity) {
            int i = P2p.visible;
            P2p.visible = i + 1;
            if (i == 0) {
                P2p.hiddenSince = 0L;
                P2p.worker.post(new Runnable() { // from class: ru.stalker.hub.P2p$1$$ExternalSyntheticLambda0
                    @Override // java.lang.Runnable
                    public final void run() {
                        P2p.onForeground();
                    }
                });
            }
        }

        @Override // android.app.Application.ActivityLifecycleCallbacks
        public void onActivityStopped(Activity activity) {
            P2p.visible = Math.max(0, P2p.visible - 1);
            if (P2p.visible == 0) {
                P2p.hiddenSince = System.currentTimeMillis();
                P2p.poke(P2p.app);
            }
        }
    }

    static boolean ready() {
        return app != null;
    }

    static void poke(Context context) {
        Handler handler = worker;
        if (handler != null) {
            Runnable runnable = policy;
            handler.removeCallbacks(runnable);
            worker.post(runnable);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void onForeground() {
        fetchCatalogOnce();
        P2pJob.schedule(app);
        policy.run();
    }

    public static final class Unavailable extends IOException {
        Unavailable(String str, Throwable th) {
            super(str, th);
        }
    }

    public static TorrentInfo download(Context context, Share share, File file, File file2, String str, boolean z, TorrentDownload.Listener listener, AtomicBoolean atomicBoolean) throws Exception {
        return download(context, share, file, file2, str, z, listener, atomicBoolean, 0);
    }

    static final class GiveUp extends IOException {
        GiveUp(String str) {
            super(str);
        }
    }

    public static boolean modPart(String str, String str2, String str3, File file, TorrentDownload.Listener listener, AtomicBoolean atomicBoolean) throws InterruptedIOException {
        Share modShare;
        Context context = app;
        if (context == null || !on(context, K_DOWN) || (modShare = modShare(str, str2, str3)) == null) {
            return false;
        }
        try {
            download(app, modShare, file, stateDir(), "", false, listener, atomicBoolean, MOD_MIN_RATE);
            return true;
        } catch (InterruptedIOException e) {
            throw e;
        } catch (Throwable th) {
            Log.i(TAG, "mod " + modShare.id + " via players: " + th.getMessage());
            new File(stateDir(), modShare.hash + ".resume").delete();
            return false;
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:85:0x0163 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    static org.libtorrent4j.TorrentInfo download(android.content.Context r18, ru.stalker.hub.P2p.Share r19, java.io.File r20, java.io.File r21, java.lang.String r22, boolean r23, ru.stalker.hub.TorrentDownload.Listener r24, java.util.concurrent.atomic.AtomicBoolean r25, int r26) throws java.lang.Exception {
        /*
            Method dump skipped, instructions count: 385
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.hub.P2p.download(android.content.Context, ru.stalker.hub.P2p$Share, java.io.File, java.io.File, java.lang.String, boolean, ru.stalker.hub.TorrentDownload$Listener, java.util.concurrent.atomic.AtomicBoolean, int):org.libtorrent4j.TorrentInfo");
    }

    /* JADX WARN: Removed duplicated region for block: B:54:0x027e  */
    /* JADX WARN: Removed duplicated region for block: B:57:0x0286  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private static void loop(ru.stalker.hub.P2p.Entry r41, org.libtorrent4j.TorrentInfo r42, ru.stalker.hub.TorrentDownload.Listener r43, java.util.concurrent.atomic.AtomicBoolean r44, int r45) throws java.lang.Exception {
        /*
            Method dump skipped, instructions count: 682
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.hub.P2p.loop(ru.stalker.hub.P2p$Entry, org.libtorrent4j.TorrentInfo, ru.stalker.hub.TorrentDownload$Listener, java.util.concurrent.atomic.AtomicBoolean, int):void");
    }

    static String sourcesLine(TorrentDownload.Progress progress, int i) {
        StringBuilder sb = new StringBuilder();
        if (progress.peers == 0 && progress.web == 0) {
            sb.append(progress.webOn ? "Подключаюсь к серверу и ищу игроков…" : "Ищу других игроков…");
        } else if (progress.peers == 0) {
            sb.append("Качаю с сервера — других игроков рядом пока нет");
        } else {
            sb.append("Качаю от ");
            sb.append(progress.peers);
            sb.append(' ');
            sb.append(plural(progress.peers, "игрока", "игроков", "игроков"));
            if (progress.web > 0) {
                sb.append(" и с сервера");
            }
        }
        if (progress.swarm > 0) {
            sb.append("  ·  всего раздают ");
            sb.append(progress.swarm);
        }
        if (i > 0) {
            sb.append("  ·  отбраковано кусков: ");
            sb.append(i);
        }
        return sb.toString();
    }

    private static TorrentInfo loadTorrent(Share share, File file, String str, TorrentDownload.Listener listener, AtomicBoolean atomicBoolean) throws Exception {
        String trim = str == null ? "" : str.trim();
        if (trim.startsWith("https://")) {
            listener.onStatus("Получаю торрент с сервера…");
            return cache(file, fetch(trim, 16777216));
        }
        if (trim.startsWith("magnet:")) {
            return fromMagnet(file, trim, listener, atomicBoolean);
        }
        if (share != null) {
            File file2 = new File(file, share.hash + ".torrent");
            if (trim.isEmpty() && file2.isFile()) {
                try {
                    return new TorrentInfo(readAll(new FileInputStream(file2), 16777216));
                } catch (Exception e) {
                    Log.w(TAG, "cached torrent broken: " + String.valueOf(e));
                }
            }
            if (share.asset == null) {
                TorrentInfo assetTorrent = assetTorrent(share);
                if (assetTorrent != null) {
                    return assetTorrent;
                }
                throw new IOException("Описание раздачи не получено с сервера");
            }
            try {
                InputStream open = app.getAssets().open(share.asset);
                try {
                    TorrentInfo torrentInfo = new TorrentInfo(readAll(open, 16777216));
                    if (open != null) {
                        open.close();
                    }
                    return torrentInfo;
                } finally {
                }
            } catch (IOException e2) {
                Log.w(TAG, "no torrent in assets: " + String.valueOf(e2));
                if (share == NS) {
                    return fromMagnet(file, TorrentDownload.NS_MAGNET, listener, atomicBoolean);
                }
            }
        }
        throw new IOException("Нет описания раздачи");
    }

    static TorrentInfo assetTorrent(Share share) {
        Map<String, TorrentInfo> map = tiCache;
        TorrentInfo torrentInfo = map.get(share.hash);
        if (torrentInfo != null) {
            return torrentInfo;
        }
        TorrentInfo readAssetTorrent = readAssetTorrent(share);
        if (readAssetTorrent != null) {
            map.put(share.hash, readAssetTorrent);
        }
        return readAssetTorrent;
    }

    private static TorrentInfo readAssetTorrent(Share share) {
        if (share.asset == null) {
            File file = new File(stateDir(), share.hash + ".torrent");
            try {
                if (!file.isFile()) {
                    Map<String, Long> map = fetchRetryAt;
                    Long l = map.get(share.hash);
                    if (l != null && System.currentTimeMillis() < l.longValue()) {
                        return null;
                    }
                    map.put(share.hash, Long.valueOf(System.currentTimeMillis() + 1800000));
                    byte[] fetch = fetch(share.url, 16777216);
                    TorrentInfo torrentInfo = new TorrentInfo(fetch);
                    if (!torrentInfo.infoHash().toHex().equals(share.hash)) {
                        return null;
                    }
                    stateDir().mkdirs();
                    writeAtomic(file, fetch);
                    return torrentInfo;
                }
                return new TorrentInfo(readAll(new FileInputStream(file), 16777216));
            } catch (Exception e) {
                Log.i(TAG, "catalog torrent " + share.id + ": " + String.valueOf(e));
                return null;
            }
        }
        File file2 = new File(stateDir(), share.hash + ".torrent");
        try {
            if (file2.isFile()) {
                return new TorrentInfo(readAll(new FileInputStream(file2), 16777216));
            }
        } catch (Exception unused) {
        }
        try {
            InputStream open = app.getAssets().open(share.asset);
            try {
                TorrentInfo torrentInfo2 = new TorrentInfo(readAll(open, 16777216));
                if (open != null) {
                    open.close();
                }
                return torrentInfo2;
            } finally {
            }
        } catch (Exception unused2) {
            return null;
        }
    }

    private static TorrentInfo fromMagnet(File file, String str, TorrentDownload.Listener listener, AtomicBoolean atomicBoolean) throws Exception {
        Matcher matcher = Pattern.compile("btih:([0-9a-fA-F]{40})").matcher(str);
        if (matcher.find()) {
            File file2 = new File(file, matcher.group(1).toLowerCase(Locale.ROOT) + ".torrent");
            if (file2.isFile()) {
                try {
                    return new TorrentInfo(readAll(new FileInputStream(file2), 16777216));
                } catch (Exception e) {
                    Log.w(TAG, "cached torrent broken: " + String.valueOf(e));
                }
            }
        }
        listener.onStatus("Получаю описание раздачи по магнит-ссылке…");
        File file3 = new File(file, "magnet");
        if (!file3.isDirectory()) {
            file3.mkdirs();
        }
        byte[] bArr = null;
        for (int i = 0; i < 6 && bArr == null; i++) {
            if (atomicBoolean.get()) {
                throw new InterruptedIOException("остановлено");
            }
            bArr = session().fetchMagnet(str, 30, file3);
        }
        if (bArr == null) {
            throw new IOException("Не нашли источников для магнит-ссылки — проверьте интернет и попробуйте ещё раз.");
        }
        return cache(file, bArr);
    }

    private static TorrentInfo cache(File file, byte[] bArr) throws IOException {
        try {
            TorrentInfo torrentInfo = new TorrentInfo(bArr);
            writeAtomic(new File(file, torrentInfo.infoHash().toHex() + ".torrent"), bArr);
            return torrentInfo;
        } catch (RuntimeException unused) {
            throw new IOException("Файл торрента повреждён");
        }
    }

    private static TorrentHandle add(TorrentInfo torrentInfo, File file, File file2, Priority[] priorityArr, torrent_flags_t torrent_flags_tVar, AtomicBoolean atomicBoolean) throws Exception {
        SessionManager session = session();
        session.download(torrentInfo, file, file2, priorityArr, null, torrent_flags_tVar);
        long currentTimeMillis = System.currentTimeMillis() + 30000;
        while (true) {
            TorrentHandle find = session.find(torrentInfo.infoHash());
            if (find != null && find.isValid()) {
                return find;
            }
            if (atomicBoolean != null && atomicBoolean.get()) {
                throw new InterruptedIOException("остановлено");
            }
            if (fatal != null) {
                throw new IOException(fatal);
            }
            if (System.currentTimeMillis() > currentTimeMillis) {
                throw new IOException("Раздача не добавилась в сеанс");
            }
            Thread.sleep(100L);
        }
    }

    private static void setupSources(Entry entry, TorrentInfo torrentInfo, boolean z) {
        TorrentHandle torrentHandle = entry.th;
        ArrayList arrayList = new ArrayList();
        Iterator<AnnounceEntry> it = torrentHandle.trackers().iterator();
        while (it.hasNext()) {
            arrayList.add(it.next().url());
        }
        for (String str : trackers(entry.share)) {
            if (!arrayList.contains(str)) {
                torrentHandle.addTracker(new AnnounceEntry(str));
            }
        }
        Iterator it2 = new ArrayList(torrentHandle.urlSeeds()).iterator();
        while (it2.hasNext()) {
            torrentHandle.removeUrlSeed((String) it2.next());
        }
    }

    private static void setWeb(Entry entry, boolean z) {
        TorrentHandle torrentHandle = entry.th;
        if (torrentHandle == null || !torrentHandle.isValid()) {
            return;
        }
        List<String> urlSeeds = torrentHandle.urlSeeds();
        for (String str : webSeeds(entry.share)) {
            if (z && !urlSeeds.contains(str)) {
                torrentHandle.addUrlSeed(str);
            } else if (!z && urlSeeds.contains(str)) {
                torrentHandle.removeUrlSeed(str);
            }
        }
        String str2 = z ? "on" : "off";
        Log.i(TAG, "web seeds " + str2 + " for " + entry.share.id);
    }

    static synchronized SessionManager session() throws Exception {
        SessionManager sessionManager;
        synchronized (P2p.class) {
            ensureSession();
            sessionManager = sm;
        }
        return sessionManager;
    }

    private static synchronized void ensureSession() {
        synchronized (P2p.class) {
            if (sm != null) {
                return;
            }
            guardAlertsThread();
            SettingsPack settingsPack = new SettingsPack();
            int listenPort = listenPort();
            settingsPack.setString(settings_pack.string_types.listen_interfaces.swigValue(), "0.0.0.0:" + listenPort + ",[::]:" + listenPort);
            settingsPack.setString(settings_pack.string_types.user_agent.swigValue(), "STALKER-Mobile/1.0");
            settingsPack.setInteger(settings_pack.int_types.out_enc_policy.swigValue(), settings_pack.enc_policy.pe_forced.swigValue());
            settingsPack.setInteger(settings_pack.int_types.in_enc_policy.swigValue(), settings_pack.enc_policy.pe_forced.swigValue());
            settingsPack.setInteger(settings_pack.int_types.allowed_enc_level.swigValue(), settings_pack.enc_level.pe_rc4.swigValue());
            settingsPack.setBoolean(settings_pack.bool_types.prefer_rc4.swigValue(), true);
            settingsPack.setBoolean(settings_pack.bool_types.validate_https_trackers.swigValue(), false);
            settingsPack.setBoolean(settings_pack.bool_types.enable_dht.swigValue(), unmetered(app));
            settingsPack.setBoolean(settings_pack.bool_types.enable_lsd.swigValue(), unmetered(app));
            settingsPack.setInteger(settings_pack.int_types.active_downloads.swigValue(), 2);
            settingsPack.setInteger(settings_pack.int_types.active_seeds.swigValue(), 8);
            settingsPack.setInteger(settings_pack.int_types.active_limit.swigValue(), 10);
            settingsPack.connectionsLimit(80);
            settingsPack.stopTrackerTimeout(2);
            settingsPack.uploadRateLimit(UP_MOBILE_MIN);
            settingsPack.setInteger(settings_pack.int_types.urlseed_wait_retry.swigValue(), 30);
            settingsPack.setInteger(settings_pack.int_types.optimistic_disk_retry.swigValue(), 1000000000);
            settingsPack.setInteger(settings_pack.int_types.urlseed_max_request_bytes.swigValue(), 16777216);
            SessionParams sessionParams = new SessionParams(settingsPack);
            sessionParams.setPosixDiskIO();
            SessionManager sessionManager = new SessionManager(false);
            sessionManager.addListener(alerts);
            sessionManager.start(sessionParams);
            sm = sessionManager;
            upCounted = 0L;
            appliedKey = null;
            registerNetwork();
            Log.i(TAG, "session started, port " + listenPort);
        }
    }

    private static synchronized void guardAlertsThread() {
        synchronized (P2p.class) {
            if (alertsGuarded) {
                return;
            }
            alertsGuarded = true;
            final Thread.UncaughtExceptionHandler defaultUncaughtExceptionHandler = Thread.getDefaultUncaughtExceptionHandler();
            Thread.setDefaultUncaughtExceptionHandler(new Thread.UncaughtExceptionHandler() { // from class: ru.stalker.hub.P2p$$ExternalSyntheticLambda2
                @Override // java.lang.Thread.UncaughtExceptionHandler
                public final void uncaughtException(Thread thread, Throwable th) {
                    P2p.lambda$guardAlertsThread$0(defaultUncaughtExceptionHandler, thread, th);
                }
            });
        }
    }

    static /* synthetic */ void lambda$guardAlertsThread$0(Thread.UncaughtExceptionHandler uncaughtExceptionHandler, Thread thread, Throwable th) {
        if (thread == null || thread.getName() == null || !thread.getName().startsWith("SessionManager-")) {
            if (uncaughtExceptionHandler != null) {
                uncaughtExceptionHandler.uncaughtException(thread, th);
                return;
            }
            return;
        }
        Log.w(TAG, "libtorrent4j " + thread.getName() + ": " + String.valueOf(th));
    }

    private static int listenPort() {
        SharedPreferences prefs = prefs(app);
        int i = prefs.getInt(K_PORT, 0);
        if (i >= 20000 && i <= 60999) {
            return i;
        }
        int nextInt = new SecureRandom().nextInt(40000) + 20000;
        prefs.edit().putInt(K_PORT, nextInt).apply();
        return nextInt;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static Entry entryOf(TorrentHandle torrentHandle) {
        try {
            return entries.get(torrentHandle.infoHash().toHex());
        } catch (Exception unused) {
            return null;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void doneResume(String str) {
        Object obj = resumeLock;
        synchronized (obj) {
            Map<String, Integer> map = resumeSaves;
            Integer num = map.get(str);
            int i = 1;
            if (num != null) {
                i = 1 + num.intValue();
            }
            map.put(str, Integer.valueOf(i));
            obj.notifyAll();
        }
    }

    private static void saveResume(Entry entry, long j) {
        int intValue;
        TorrentHandle torrentHandle = entry.th;
        if (torrentHandle == null || !torrentHandle.isValid() || entry.seedOnly) {
            return;
        }
        String str = entry.share.hash;
        Object obj = resumeLock;
        synchronized (obj) {
            Integer num = resumeSaves.get(str);
            intValue = num == null ? 0 : num.intValue();
        }
        torrentHandle.saveResumeData(TorrentHandle.SAVE_INFO_DICT);
        if (j <= 0) {
            return;
        }
        long currentTimeMillis = System.currentTimeMillis() + j;
        synchronized (obj) {
            while (true) {
                Integer num2 = resumeSaves.get(str);
                if (num2 != null && num2.intValue() != intValue) {
                    break;
                }
                long currentTimeMillis2 = currentTimeMillis - System.currentTimeMillis();
                if (currentTimeMillis2 <= 0) {
                    break;
                } else {
                    try {
                        resumeLock.wait(currentTimeMillis2);
                    } catch (InterruptedException unused) {
                    }
                }
            }
        }
    }

    private static void removeEntry(Entry entry, boolean z) {
        TorrentHandle find;
        entries.remove(entry.share.hash);
        TorrentHandle torrentHandle = entry.th;
        entry.th = null;
        SessionManager sessionManager = sm;
        if (sessionManager == null || torrentHandle == null) {
            return;
        }
        try {
            if (torrentHandle.isValid()) {
                Sha1Hash infoHash = torrentHandle.infoHash();
                sessionManager.remove(torrentHandle);
                long currentTimeMillis = System.currentTimeMillis() + POLICY_MS;
                while (System.currentTimeMillis() < currentTimeMillis && (find = sessionManager.find(infoHash)) != null && find.isValid()) {
                    try {
                        Thread.sleep(50L);
                    } catch (InterruptedException unused) {
                        return;
                    }
                }
            }
        } catch (Exception e) {
            Log.w(TAG, "remove: " + String.valueOf(e));
        }
    }

    private static synchronized void closeSession() {
        synchronized (P2p.class) {
            SessionManager sessionManager = sm;
            if (sessionManager == null) {
                return;
            }
            Iterator it = new ArrayList(entries.values()).iterator();
            while (it.hasNext()) {
                if (((Entry) it.next()).downloading) {
                    return;
                }
            }
            countUpload();
            Iterator it2 = new ArrayList(entries.values()).iterator();
            while (it2.hasNext()) {
                removeEntry((Entry) it2.next(), true);
            }
            unregisterNetwork();
            try {
                sessionManager.stop();
            } catch (Exception e) {
                Log.w(TAG, "stop: " + String.valueOf(e));
            }
            sm = null;
            lastUpRate = 0L;
            lastSeedTitles = "";
            Log.i(TAG, "session closed");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void applyPolicy() throws Exception {
        boolean z;
        boolean z2;
        boolean unmetered = unmetered(app);
        synchronized (P2p.class) {
            Iterator<Entry> it = entries.values().iterator();
            z = false;
            z2 = false;
            while (it.hasNext()) {
                if (it.next().downloading) {
                    z2 = true;
                }
            }
        }
        boolean z3 = visible > 0 || (hiddenSince > 0 && System.currentTimeMillis() - hiddenSince < 60000);
        boolean gameRunning = gameRunning();
        boolean z4 = unmetered || on(app, K_MOBILE);
        if (on(app, K_SEED) && z4 && !gameRunning && (z3 || (jobActive && charging(app)))) {
            z = true;
        }
        if (!z2 && !z) {
            if (sm != null) {
                closeSession();
            }
            if (!jobActive || jobDone == null) {
                return;
            }
            jobDone.run();
            return;
        }
        if (z) {
            checkSeedOnly();
            seedInstalled();
        } else {
            dropSeedOnly();
        }
        synchronized (P2p.class) {
            if (sm == null) {
                return;
            }
            int i = (on(app, K_SEED) && z4) ? UP_KB[upIndex(app)] * 1024 : UP_MOBILE_MIN;
            String str = i + "/" + unmetered;
            if (!str.equals(appliedKey)) {
                appliedKey = str;
                SettingsPack settingsPack = new SettingsPack();
                settingsPack.uploadRateLimit(i);
                settingsPack.setBoolean(settings_pack.bool_types.enable_dht.swigValue(), unmetered);
                settingsPack.setBoolean(settings_pack.bool_types.enable_lsd.swigValue(), unmetered);
                settingsPack.setInteger(settings_pack.int_types.unchoke_slots_limit.swigValue(), unmetered ? 8 : 3);
                settingsPack.connectionsLimit(unmetered ? 80 : 40);
                sm.applySettings(settingsPack);
                Log.i(TAG, "upload limit " + i + (unmetered ? " (wifi)" : " (mobile)"));
            }
            countUpload();
            StringBuilder sb = new StringBuilder();
            for (Entry entry : entries.values()) {
                if (!entry.downloading && entry.th != null && entry.th.isValid() && sb.indexOf(entry.share.title) < 0) {
                    if (sb.length() > 0) {
                        sb.append(", ");
                    }
                    sb.append(entry.share.title);
                }
            }
            lastSeedTitles = sb.toString();
            lastUpRate = sm.uploadRate();
            if (jobActive && entriesSeedable() == 0 && jobDone != null) {
                jobDone.run();
            }
        }
    }

    private static int entriesSeedable() {
        int i;
        synchronized (P2p.class) {
            i = 0;
            for (Entry entry : entries.values()) {
                if (!entry.downloading && entry.th != null) {
                    i++;
                }
            }
        }
        return i;
    }

    private static void seedInstalled() throws Exception {
        TorrentInfo assetTorrent;
        for (Share share : shares()) {
            synchronized (P2p.class) {
                Map<String, Entry> map = entries;
                Entry entry = map.get(share.hash);
                if (broken.contains(share.hash)) {
                    if (entry != null && !entry.downloading) {
                        removeEntry(entry, true);
                    }
                } else if (entry == null) {
                    File installedSave = installedSave(share);
                    if (installedSave != null && (assetTorrent = assetTorrent(share)) != null && complete(assetTorrent, installedSave)) {
                        if (signature(assetTorrent, installedSave).equals(prefs(app).getString("p2p_bad_" + share.hash, ""))) {
                            continue;
                        } else {
                            Entry entry2 = new Entry(share, installedSave, stateDir());
                            entry2.seedOnly = true;
                            torrent_flags_t or_ = TorrentFlags.SEED_MODE.or_(TorrentFlags.UPLOAD_MODE);
                            synchronized (P2p.class) {
                                ensureSession();
                                if (!map.containsKey(share.hash)) {
                                    map.put(share.hash, entry2);
                                    try {
                                        entry2.th = add(assetTorrent, installedSave, null, null, or_, null);
                                        entry2.th.unsetFlags(TorrentFlags.AUTO_MANAGED);
                                        setupSources(entry2, assetTorrent, true);
                                        entry2.th.resume();
                                        Log.i(TAG, "seeding " + share.id + " from " + String.valueOf(installedSave));
                                    } catch (Exception e) {
                                        Log.w(TAG, "seed " + share.id + ": " + String.valueOf(e));
                                        synchronized (P2p.class) {
                                            removeEntry(entry2, true);
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    static String signature(TorrentInfo torrentInfo, File file) {
        FileStorage files = torrentInfo.files();
        long j = 17;
        for (int i = 0; i < files.numFiles(); i++) {
            File file2 = new File(file, files.filePath(i));
            j = (((j * 31) + file2.length()) * 31) + file2.lastModified();
        }
        return Long.toHexString(j);
    }

    private static void checkSeedOnly() {
        boolean non_zero;
        Iterator it = new ArrayList(entries.values()).iterator();
        while (it.hasNext()) {
            Entry entry = (Entry) it.next();
            if (entry.seedOnly && entry.th != null && entry.th.isValid() && System.currentTimeMillis() - entry.addedAt >= MOD_NO_PEERS_MS && (!(non_zero = entry.th.getFlags().and_(TorrentFlags.SEED_MODE).non_zero()) || broken.contains(entry.share.hash))) {
                if (!non_zero && !broken.contains(entry.share.hash)) {
                    TorrentStatus status = entry.th.status();
                    if (status.isSeeding() && status.progress() >= 1.0f) {
                    }
                }
                TorrentInfo assetTorrent = assetTorrent(entry.share);
                if (assetTorrent != null && !non_zero) {
                    prefs(app).edit().putString("p2p_bad_" + entry.share.hash, signature(assetTorrent, entry.save)).apply();
                }
                Log.w(TAG, "installed files differ from the share, not seeding: " + entry.share.id);
                broken.add(entry.share.hash);
                synchronized (P2p.class) {
                    removeEntry(entry, true);
                }
            }
        }
    }

    private static void dropSeedOnly() {
        synchronized (P2p.class) {
            Iterator it = new ArrayList(entries.values()).iterator();
            while (it.hasNext()) {
                Entry entry = (Entry) it.next();
                if (!entry.downloading) {
                    removeEntry(entry, true);
                }
            }
        }
    }

    static File installedSave(Share share) {
        File saveDir;
        String modVersion;
        String string = app.getSharedPreferences(share.prefs, 4).getString("game_dir", null);
        if (string == null) {
            return null;
        }
        File file = new File(string);
        if (!file.isDirectory()) {
            return null;
        }
        if ((share.rootIsGameDir && !share.root.equalsIgnoreCase(file.getName())) || (saveDir = share.saveDir(file)) == null || !new File(saveDir, share.root).isDirectory()) {
            return null;
        }
        if (share.modVersion == null || (modVersion = modVersion(new File(saveDir, share.root))) == null || modVersion.equals(share.modVersion)) {
            return saveDir;
        }
        return null;
    }

    private static String modVersion(File file) {
        try {
            FileInputStream fileInputStream = new FileInputStream(new File(file, ".mod.json"));
            try {
                JSONObject jSONObject = new JSONObject(new String(readAll(fileInputStream, 1048576), "UTF-8"));
                String optString = jSONObject.optBoolean("complete", true) ? jSONObject.optString("version", "?") : "?";
                fileInputStream.close();
                return optString;
            } catch (Throwable th) {
                try {
                    fileInputStream.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
                throw th;
            }
        } catch (FileNotFoundException unused) {
            return null;
        } catch (Exception unused2) {
            return "?";
        }
    }

    static boolean complete(TorrentInfo torrentInfo, File file) {
        FileStorage files = torrentInfo.files();
        for (int i = 0; i < files.numFiles(); i++) {
            File file2 = new File(file, files.filePath(i));
            if (!file2.isFile() || file2.length() != files.fileSize(i)) {
                return false;
            }
        }
        return true;
    }

    private static File stateDir() {
        return new File(app.getFilesDir(), "p2p");
    }

    private static void countUpload() {
        SessionManager sessionManager = sm;
        if (sessionManager == null) {
            return;
        }
        long j = sessionManager.totalUpload();
        long j2 = j - upCounted;
        if (j2 > 0) {
            upCounted = j;
            SharedPreferences prefs = prefs(app);
            prefs.edit().putLong(K_UP_TOTAL, prefs.getLong(K_UP_TOTAL, 0L) + j2).apply();
        }
    }

    public static String statusLine(Context context) {
        if (!on(context, K_SEED)) {
            return "Раздача выключена. Загрузка от игроков работает и без неё.";
        }
        StringBuilder sb = new StringBuilder();
        boolean z = false;
        if (app != null) {
            for (Share share : shares()) {
                if (installedSave(share) != null && sb.indexOf(share.title) < 0) {
                    if (sb.length() > 0) {
                        sb.append(", ");
                    }
                    sb.append(share.title);
                    z = true;
                }
            }
        }
        String str = lastSeedTitles;
        if (sm == null || str.isEmpty()) {
            if (!z) {
                return "Раздавать пока нечего: обмен работает для Anomaly, «Народной солянки» и модов с сайта.";
            }
            if (unmetered(context) || on(context, K_MOBILE)) {
                return "Готово к раздаче: " + String.valueOf(sb);
            }
            return "Раздача включится по Wi-Fi: " + String.valueOf(sb);
        }
        long j = lastUpRate;
        return "Раздаёте: " + str + (j >= 50000 ? "  ·  " + mbps(j) + " МБ/с" : "  ·  ждём, кому отдать");
    }

    public static String totalLine(Context context) {
        long j = prefs(context).getLong(K_UP_TOTAL, 0L);
        if (j < 50000000) {
            return "";
        }
        return "Вы уже отдали другим игрокам " + gb(j) + " ГБ — спасибо!";
    }

    static void jobStart(Runnable runnable) {
        jobDone = runnable;
        jobActive = true;
        Handler handler = worker;
        if (handler != null) {
            handler.post(new Runnable() { // from class: ru.stalker.hub.P2p$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    P2p.onForeground();
                }
            });
        }
    }

    static void jobStop() {
        jobActive = false;
        jobDone = null;
        poke(app);
    }

    static boolean anyInstalled(Context context) {
        if (app == null) {
            return false;
        }
        Iterator<Share> it = shares().iterator();
        while (it.hasNext()) {
            if (installedSave(it.next()) != null) {
                return true;
            }
        }
        return false;
    }

    static boolean unmetered(Context context) {
        ConnectivityManager connectivityManager;
        try {
            connectivityManager = (ConnectivityManager) context.getSystemService("connectivity");
        } catch (RuntimeException unused) {
        }
        if (connectivityManager == null) {
            return false;
        }
        Network activeNetwork = connectivityManager.getActiveNetwork();
        NetworkCapabilities networkCapabilities = activeNetwork == null ? null : connectivityManager.getNetworkCapabilities(activeNetwork);
        if (networkCapabilities != null && !connectivityManager.isActiveNetworkMetered() && !networkCapabilities.hasTransport(0)) {
            if (networkCapabilities.hasCapability(11)) {
                return true;
            }
        }
        return false;
    }

    static boolean charging(Context context) {
        try {
            Intent registerReceiver = context.registerReceiver(null, new IntentFilter("android.intent.action.BATTERY_CHANGED"));
            int i = -1;
            if (registerReceiver != null) {
                i = registerReceiver.getIntExtra("status", -1);
            }
            return i == 2 || i == 5;
        } catch (RuntimeException unused) {
            return false;
        }
    }

    static boolean gameRunning() {
        List<ActivityManager.RunningAppProcessInfo> runningAppProcesses;
        ActivityManager activityManager = (ActivityManager) app.getSystemService("activity");
        if (activityManager == null) {
            runningAppProcesses = null;
        } else {
            try {
                runningAppProcesses = activityManager.getRunningAppProcesses();
            } catch (RuntimeException unused) {
                return true;
            }
        }
        if (runningAppProcesses == null) {
            return false;
        }
        for (ActivityManager.RunningAppProcessInfo runningAppProcessInfo : runningAppProcesses) {
            if (runningAppProcessInfo.processName != null && runningAppProcessInfo.processName.contains(":game") && runningAppProcessInfo.importance <= 200) {
                return true;
            }
        }
        return false;
    }

    private static void registerNetwork() {
        ConnectivityManager connectivityManager = (ConnectivityManager) app.getSystemService("connectivity");
        if (connectivityManager == null || netCb != null) {
            return;
        }
        ConnectivityManager.NetworkCallback networkCallback = new ConnectivityManager.NetworkCallback() { // from class: ru.stalker.hub.P2p.4
            @Override // android.net.ConnectivityManager.NetworkCallback
            public void onCapabilitiesChanged(Network network, NetworkCapabilities networkCapabilities) {
                P2p.appliedKey = null;
                P2p.poke(P2p.app);
            }

            @Override // android.net.ConnectivityManager.NetworkCallback
            public void onLost(Network network) {
                P2p.appliedKey = null;
                P2p.poke(P2p.app);
            }
        };
        netCb = networkCallback;
        try {
            connectivityManager.registerDefaultNetworkCallback(networkCallback);
        } catch (RuntimeException unused) {
            netCb = null;
        }
    }

    private static void unregisterNetwork() {
        ConnectivityManager.NetworkCallback networkCallback;
        ConnectivityManager connectivityManager = (ConnectivityManager) app.getSystemService("connectivity");
        if (connectivityManager != null && (networkCallback = netCb) != null) {
            try {
                connectivityManager.unregisterNetworkCallback(networkCallback);
            } catch (RuntimeException unused) {
            }
        }
        netCb = null;
    }

    private static void fetchCatalogOnce() {
        if (catalogFetched) {
            return;
        }
        catalogFetched = true;
        new Thread(new Runnable() { // from class: ru.stalker.hub.P2p$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                P2p.lambda$fetchCatalogOnce$2();
            }
        }, "p2p-catalog").start();
    }

    static /* synthetic */ void lambda$fetchCatalogOnce$2() {
        try {
            String str = new String(fetch(CATALOG_URL, 262144), "UTF-8");
            new JSONObject(str);
            prefs(app).edit().putString(K_CATALOG, str).apply();
            shares = null;
            tiCache.clear();
        } catch (Exception e) {
            Log.i(TAG, "catalog: " + String.valueOf(e));
        }
    }

    private static JSONObject catalogFor(Share share) {
        try {
            JSONObject optJSONObject = new JSONObject(prefs(app).getString(K_CATALOG, "{}")).optJSONObject("shares");
            if (optJSONObject == null) {
                return null;
            }
            return optJSONObject.optJSONObject(share.hash);
        } catch (Exception unused) {
            return null;
        }
    }

    static List<String> webSeeds(Share share) {
        return merged(share.web, catalogFor(share), "web");
    }

    static List<String> trackers(Share share) {
        return merged(TRACKERS, catalogFor(share), "trackers");
    }

    private static List<String> merged(String[] strArr, JSONObject jSONObject, String str) {
        ArrayList arrayList = new ArrayList();
        if (jSONObject == null || !jSONObject.optBoolean("replace", false)) {
            for (String str2 : strArr) {
                arrayList.add(str2);
            }
        }
        JSONArray optJSONArray = jSONObject == null ? null : jSONObject.optJSONArray(str);
        if (optJSONArray != null) {
            for (int i = 0; i < optJSONArray.length(); i++) {
                String optString = optJSONArray.optString(i, "");
                if ((optString.startsWith("https://") || optString.startsWith("http://") || optString.startsWith("udp://")) && !arrayList.contains(optString)) {
                    arrayList.add(optString);
                }
            }
        }
        return arrayList;
    }

    static byte[] fetch(String str, int i) throws IOException {
        HttpURLConnection open = Channel.open(str);
        open.setConnectTimeout(15000);
        open.setReadTimeout(20000);
        open.setRequestProperty("User-Agent", "STALKER-Mobile");
        try {
            if (open.getResponseCode() != 200) {
                throw new IOException("Сервер ответил кодом " + open.getResponseCode());
            }
            InputStream inputStream = open.getInputStream();
            try {
                byte[] readAll = readAll(inputStream, i);
                if (inputStream != null) {
                    inputStream.close();
                }
                return readAll;
            } finally {
            }
        } finally {
            open.disconnect();
        }
    }

    static byte[] readAll(InputStream inputStream, int i) throws IOException {
        try {
            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
            byte[] bArr = new byte[65536];
            do {
                int read = inputStream.read(bArr);
                if (read > 0) {
                    byteArrayOutputStream.write(bArr, 0, read);
                } else {
                    byte[] byteArray = byteArrayOutputStream.toByteArray();
                    if (inputStream != null) {
                        inputStream.close();
                    }
                    return byteArray;
                }
            } while (byteArrayOutputStream.size() <= i);
            throw new IOException("Файл слишком большой");
        } catch (Throwable th) {
            if (inputStream != null) {
                try {
                    inputStream.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
            }
            throw th;
        }
    }

    static void writeAtomic(File file, byte[] bArr) throws IOException {
        File file2 = new File(file.getPath() + ".tmp");
        FileOutputStream fileOutputStream = new FileOutputStream(file2);
        try {
            fileOutputStream.write(bArr);
            fileOutputStream.getFD().sync();
            fileOutputStream.close();
            if (file2.renameTo(file)) {
                return;
            }
            throw new IOException("Не сохраняется " + file.getName());
        } catch (Throwable th) {
            try {
                fileOutputStream.close();
            } catch (Throwable th2) {
                th.addSuppressed(th2);
            }
            throw th;
        }
    }

    static String gb(long j) {
        return String.format(Locale.ROOT, "%.1f", Double.valueOf(j / 1.0E9d)).replace('.', ',');
    }

    static String mbps(long j) {
        return String.format(Locale.ROOT, "%.1f", Double.valueOf(j / 1000000.0d)).replace('.', ',');
    }

    static String plural(int i, String str, String str2, String str3) {
        int i2 = i % 10;
        int i3 = i % 100;
        return (i2 != 1 || i3 == 11) ? (i2 < 2 || i2 > 4 || (i3 >= 12 && i3 <= 14)) ? str3 : str2 : str;
    }

    private P2p() {
    }
}
