package ru.stalker.soc;

import android.app.Activity;
import android.content.Context;
import android.content.SharedPreferences;
import android.net.ConnectivityManager;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;
import android.view.View;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.lang.ref.WeakReference;
import java.net.HttpURLConnection;
import java.net.URI;
import java.nio.ByteBuffer;
import java.nio.charset.CharacterCodingException;
import java.nio.charset.Charset;
import java.nio.charset.CodingErrorAction;
import java.nio.charset.StandardCharsets;
import java.nio.file.AtomicMoveNotSupportedException;
import java.nio.file.CopyOption;
import java.nio.file.DirectoryStream;
import java.nio.file.Files;
import java.nio.file.LinkOption;
import java.nio.file.OpenOption;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.file.StandardCopyOption;
import java.nio.file.attribute.BasicFileAttributes;
import java.nio.file.attribute.FileAttribute;
import java.nio.file.attribute.FileTime;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Calendar;
import java.util.Collections;
import java.util.Comparator;
import java.util.Date;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.function.BooleanSupplier;
import java.util.regex.Pattern;
import org.json.JSONArray;
import org.json.JSONObject;
import ru.stalker.soc.CloudSaves;
import ru.stalker.soc.SettingsPage;
import ru.stalker.soc.SettingsWidgets;
import ru.stalker.soc.ShopApi;

/* loaded from: classes2.dex */
final class CloudSaves {
    private static final long ASK_GAP_MS = 43200000;
    private static final long FRESH_MS = 5000;
    private static final int GAME_OPEN = -3;
    static final int KEEP = 2;
    private static final long MAX_SAVE = 16777216;
    private static final long MAX_THUMB = 2097152;
    private static final long METERED_LIMIT = 26214400;
    private static final int NO_GAME = -6;
    private static final int NO_NET = -1;
    private static final int NO_PROFILE = -2;
    private static final String NO_PROFILE_TEXT = "Заведите сталкера в «Сталкерах», и прохождение будет храниться в облаке";
    private static final int OFF = -5;
    private static final long POKE_GAP_MS = 20000;
    private static final String PREFS = "cloud_saves";
    private static final long SAME_MS = 2000;
    private static final String TITLE = "Сохранения в облаке";
    private static final int WAIT_CHOICE = -4;
    private static Context app;
    private static Dialogs dialogs;
    private static BooleanSupplier gameAlive;
    private static volatile File gameDir;
    private static long lastPokeAt;
    private static volatile String progress;
    private static int retries;
    private static final Pattern NAME = Pattern.compile("[\\p{L}\\p{N} _\\-.,!#&'+=@~;{}$№«»—–]{1,80}\\.(?i:sav|scop)");
    private static final Charset CP1251 = Charset.forName("windows-1251");
    private static final ExecutorService io = Executors.newSingleThreadExecutor();
    private static final Handler main = new Handler(Looper.getMainLooper());
    private static final AtomicBoolean queued = new AtomicBoolean();
    private static WeakReference<Activity> act = new WeakReference<>(null);
    private static WeakReference<Tile> tile = new WeakReference<>(null);
    private static String lastPoke = "";
    private static final Set<String> asked = new HashSet();
    private static final char[] HEX = "0123456789ABCDEF".toCharArray();

    interface Dialogs {
        void show(String str, CharSequence charSequence, String str2, Runnable runnable, String str3, Runnable runnable2, String str4);
    }

    private CloudSaves() {
    }

    static void attach(Activity activity, Dialogs dialogs2, BooleanSupplier booleanSupplier) {
        act = new WeakReference<>(activity);
        app = activity.getApplicationContext();
        dialogs = dialogs2;
        gameAlive = booleanSupplier;
    }

    static void poke(File file) {
        gameDir = file;
        if (file == null || app == null || !enabled()) {
            return;
        }
        String str = SocialApi.id(app) + "|" + slot(file).key + "|" + String.valueOf(file);
        long currentTimeMillis = System.currentTimeMillis();
        if (!str.equals(lastPoke) || currentTimeMillis - lastPokeAt >= POKE_GAP_MS) {
            lastPoke = str;
            lastPokeAt = currentTimeMillis;
            if (queued.compareAndSet(false, true)) {
                io.execute(new Runnable() { // from class: ru.stalker.soc.CloudSaves$$ExternalSyntheticLambda3
                    @Override // java.lang.Runnable
                    public final void run() {
                        CloudSaves.lambda$poke$0();
                    }
                });
            }
        }
    }

    static /* synthetic */ void lambda$poke$0() {
        queued.set(false);
        sync(false);
        updateTile(true);
    }

    static void profileChanged() {
        lastPoke = "";
        poke(gameDir);
    }

    static boolean enabled() {
        return prefs().getBoolean("on", true);
    }

    static final class Slot {
        final File dir;
        final String game;
        final String key;
        final String mod;

        Slot(String str, String str2, File file) {
            String str3;
            this.game = str;
            this.mod = str2;
            this.dir = file;
            String id = SocialApi.id(CloudSaves.app);
            if (str2.isEmpty()) {
                str3 = "";
            } else {
                str3 = ":" + str2;
            }
            this.key = id + ":" + str + str3;
        }

        String query() {
            return "id=" + SocialApi.id(CloudSaves.app) + "&g=" + this.game + "&m=" + this.mod;
        }
    }

    static Slot slot(File file) {
        File ownDir = GameFiles.ownDir(file);
        String name = ownDir.getName();
        String substring = name.startsWith("openxray_") ? name.substring(9) : "";
        substring.isEmpty();
        return new Slot("soc", substring, new File(new File(ownDir, "appdata"), "savedgames"));
    }

    static final class Local {
        final long mtime;
        final String name;
        final Path path;
        final byte[] raw;
        final long size;

        Local(Path path, byte[] bArr, String str, long j, long j2) {
            this.path = path;
            this.raw = bArr;
            this.name = str;
            this.size = j;
            this.mtime = j2;
        }
    }

    static final class Remote {
        final long at;
        final String name;
        final long size;
        final boolean thumb;

        Remote(JSONObject jSONObject) {
            this.name = jSONObject.optString("name");
            this.size = jSONObject.optLong("size");
            this.at = jSONObject.optLong("at");
            this.thumb = jSONObject.optBoolean("thumb");
        }
    }

    static final class Cloud {
        final List<Remote> list = new ArrayList();
        boolean noProfile;

        Cloud() {
        }
    }

    static List<Local> scan(Slot slot) {
        DirectoryStream<Path> newDirectoryStream;
        ArrayList arrayList = new ArrayList();
        Path path = slot.dir.toPath();
        if (!Files.isDirectory(path, new LinkOption[0])) {
            return arrayList;
        }
        try {
            newDirectoryStream = Files.newDirectoryStream(path);
        } catch (IOException | RuntimeException unused) {
        }
        try {
            for (Path path2 : newDirectoryStream) {
                byte[] rawName = rawName(path2);
                String decode = decode(rawName);
                if (validName(decode)) {
                    BasicFileAttributes readAttributes = Files.readAttributes(path2, (Class<BasicFileAttributes>) BasicFileAttributes.class, new LinkOption[0]);
                    if (readAttributes.isRegularFile()) {
                        arrayList.add(new Local(path2, rawName, decode, readAttributes.size(), readAttributes.lastModifiedTime().toMillis()));
                    }
                }
            }
            if (newDirectoryStream != null) {
                newDirectoryStream.close();
            }
            Collections.sort(arrayList, new Comparator() { // from class: ru.stalker.soc.CloudSaves$$ExternalSyntheticLambda6
                @Override // java.util.Comparator
                public final int compare(Object obj, Object obj2) {
                    int compare;
                    compare = Long.compare(((CloudSaves.Local) obj2).mtime, ((CloudSaves.Local) obj).mtime);
                    return compare;
                }
            });
            return arrayList;
        } finally {
        }
    }

    static Cloud list(Slot slot) {
        try {
            ShopApi.Reply reply = SocialApi.get("saves?" + slot.query());
            Cloud cloud = new Cloud();
            if (reply.code == 404 && "no profile".equals(reply.body.optString("error"))) {
                cloud.noProfile = true;
                return cloud;
            }
            if (!reply.ok()) {
                return null;
            }
            JSONArray optJSONArray = reply.body.optJSONArray("list");
            for (int i = 0; optJSONArray != null && i < optJSONArray.length(); i++) {
                Remote remote = new Remote(optJSONArray.optJSONObject(i));
                if (validName(remote.name)) {
                    cloud.list.add(remote);
                }
            }
            Collections.sort(cloud.list, new Comparator() { // from class: ru.stalker.soc.CloudSaves$$ExternalSyntheticLambda16
                @Override // java.util.Comparator
                public final int compare(Object obj, Object obj2) {
                    int compare;
                    compare = Long.compare(((CloudSaves.Remote) obj2).at, ((CloudSaves.Remote) obj).at);
                    return compare;
                }
            });
            return cloud;
        } catch (Exception unused) {
            return null;
        }
    }

    private static Local local(List<Local> list, String str) {
        for (Local local : list) {
            if (local.name.equals(str)) {
                return local;
            }
        }
        return null;
    }

    private static Remote remote(List<Remote> list, String str) {
        for (Remote remote : list) {
            if (remote.name.equals(str)) {
                return remote;
            }
        }
        return null;
    }

    private static boolean same(Local local, Remote remote) {
        if (local.size == remote.size) {
            return Math.abs(local.mtime - remote.at) < SAME_MS || local.mtime > remote.at;
        }
        return false;
    }

    private static int sync(boolean z) {
        Cloud list;
        File file = gameDir;
        if (app == null || file == null) {
            return NO_GAME;
        }
        if (!enabled()) {
            return OFF;
        }
        Slot slot = slot(file);
        BooleanSupplier booleanSupplier = gameAlive;
        if (booleanSupplier != null && booleanSupplier.getAsBoolean()) {
            if (z) {
                return GAME_OPEN;
            }
            int i = retries;
            retries = i + 1;
            if (i >= 3) {
                return GAME_OPEN;
            }
            main.postDelayed(new Runnable() { // from class: ru.stalker.soc.CloudSaves$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    CloudSaves.profileChanged();
                }
            }, 10000L);
            return GAME_OPEN;
        }
        retries = 0;
        if (!online() || (list = list(slot)) == null) {
            return NO_NET;
        }
        prefs().edit().putBoolean("profile:" + SocialApi.id(app), !list.noProfile).apply();
        if (list.noProfile) {
            return NO_PROFILE;
        }
        List<Local> scan = scan(slot);
        if (!prefs().getBoolean("link:" + slot.key, false)) {
            if (list.list.isEmpty() || inSync(scan, list.list)) {
                prefs().edit().putBoolean("link:" + slot.key, true).apply();
            } else {
                offerFirst(slot, scan, list.list, z);
                return WAIT_CHOICE;
            }
        }
        int upload = upload(slot, scan, list.list, z);
        if (!z) {
            offerNewer(slot, scan, list.list);
        }
        return upload;
    }

    private static boolean inSync(List<Local> list, List<Remote> list2) {
        for (Remote remote : list2) {
            Local local = local(list, remote.name);
            if (local == null) {
                return false;
            }
            if (!same(local, remote) && local.mtime + SAME_MS < remote.at) {
                return false;
            }
        }
        return true;
    }

    /* JADX WARN: Can't wrap try/catch for region: R(14:18|(2:20|(13:22|(2:24|25)|27|28|29|(1:31)(1:100)|32|33|(1:37)|38|(2:42|(4:44|(1:46)(1:95)|47|(2:74|(4:84|(1:86)|87|88)(5:93|92|91|90|89))(2:94|53)))|96|97)(1:103))|104|27|28|29|(0)(0)|32|33|(2:35|37)|38|(3:40|42|(0))|96|97) */
    /* JADX WARN: Code restructure failed: missing block: B:102:0x00fe, code lost:
    
        r4 = null;
     */
    /* JADX WARN: Removed duplicated region for block: B:100:0x00d4  */
    /* JADX WARN: Removed duplicated region for block: B:31:0x00cd A[Catch: IOException | RuntimeException -> 0x00fe, TRY_LEAVE, TryCatch #0 {IOException | RuntimeException -> 0x00fe, blocks: (B:29:0x00c4, B:31:0x00cd), top: B:28:0x00c4 }] */
    /* JADX WARN: Removed duplicated region for block: B:44:0x0117  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private static int upload(ru.stalker.soc.CloudSaves.Slot r24, java.util.List<ru.stalker.soc.CloudSaves.Local> r25, java.util.List<ru.stalker.soc.CloudSaves.Remote> r26, boolean r27) {
        /*
            Method dump skipped, instructions count: 463
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.soc.CloudSaves.upload(ru.stalker.soc.CloudSaves$Slot, java.util.List, java.util.List, boolean):int");
    }

    private static boolean put(JSONObject jSONObject, String str, String str2) {
        try {
            jSONObject.put(str, str2);
            return true;
        } catch (Exception unused) {
            return true;
        }
    }

    private static int post(Slot slot, String str, long j, byte[] bArr, byte[] bArr2) {
        String str2 = "----cloudsave" + System.nanoTime();
        StringBuilder sb = new StringBuilder();
        String[] strArr = {"id", SocialApi.id(app), "g", slot.game, "m", slot.mod, "name", str, "at", String.valueOf(j)};
        int i = 0;
        int i2 = 0;
        while (true) {
            if (i2 >= 10) {
                break;
            }
            sb.append("--");
            sb.append(str2);
            sb.append("\r\nContent-Disposition: form-data; name=\"");
            sb.append(strArr[i2]);
            sb.append("\"\r\n\r\n");
            sb.append(strArr[i2 + 1]);
            sb.append("\r\n");
            i2 += 2;
        }
        sb.append(part(str2, "save", "save.bin"));
        byte[] bytes = sb.toString().getBytes(StandardCharsets.UTF_8);
        String str3 = "";
        byte[] bytes2 = ("\r\n" + (bArr2 == null ? "" : part(str2, "thumb", "thumb.dds"))).getBytes(StandardCharsets.UTF_8);
        byte[] bytes3 = ((bArr2 == null ? "" : "\r\n") + "--" + str2 + "--\r\n").getBytes(StandardCharsets.UTF_8);
        HttpURLConnection httpURLConnection = null;
        try {
            HttpURLConnection open = open("saves");
            open.setReadTimeout(60000);
            open.setRequestMethod("POST");
            open.setDoOutput(true);
            open.setRequestProperty("Content-Type", "multipart/form-data; boundary=" + str2);
            long length = ((long) bytes.length) + ((long) bArr.length) + ((long) bytes2.length);
            if (bArr2 != null) {
                i = bArr2.length;
            }
            open.setFixedLengthStreamingMode(length + i + bytes3.length);
            OutputStream outputStream = open.getOutputStream();
            try {
                outputStream.write(bytes);
                outputStream.write(bArr);
                outputStream.write(bytes2);
                if (bArr2 != null) {
                    outputStream.write(bArr2);
                }
                outputStream.write(bytes3);
                if (outputStream != null) {
                    outputStream.close();
                }
                int responseCode = open.getResponseCode();
                InputStream errorStream = responseCode >= 400 ? open.getErrorStream() : open.getInputStream();
                if (errorStream != null) {
                    try {
                        str3 = new String(SocialApi.readAll(errorStream), StandardCharsets.UTF_8);
                        if (errorStream != null) {
                            errorStream.close();
                        }
                    } finally {
                    }
                }
                if (responseCode == 200) {
                    try {
                        if (!new JSONObject(str3).optBoolean("stored", true)) {
                            if (open != null) {
                                open.disconnect();
                            }
                            return 204;
                        }
                    } catch (Exception unused) {
                    }
                }
                if (open != null) {
                    open.disconnect();
                }
                return responseCode;
            } finally {
            }
        } catch (IOException unused2) {
            if (0 == 0) {
                return NO_NET;
            }
            httpURLConnection.disconnect();
            return NO_NET;
        } catch (Throwable th) {
            if (0 != 0) {
                httpURLConnection.disconnect();
            }
            throw th;
        }
    }

    private static String part(String str, String str2, String str3) {
        return "--" + str + "\r\nContent-Disposition: form-data; name=\"" + str2 + "\"; filename=\"" + str3 + "\"\r\nContent-Type: application/octet-stream\r\n\r\n";
    }

    private static HttpURLConnection open(String str) throws IOException {
        HttpURLConnection open = Channel.open(SocialApi.base() + str);
        open.setConnectTimeout(8000);
        open.setReadTimeout(30000);
        String key = SocialApi.key();
        if (key != null) {
            open.setRequestProperty("X-Social-Key", key);
        }
        return open;
    }

    private static boolean online() {
        ConnectivityManager connectivityManager = (ConnectivityManager) app.getSystemService("connectivity");
        if (connectivityManager != null) {
            try {
                if (connectivityManager.getActiveNetwork() == null) {
                    return false;
                }
            } catch (RuntimeException unused) {
            }
        }
        return true;
    }

    private static boolean metered() {
        ConnectivityManager connectivityManager = (ConnectivityManager) app.getSystemService("connectivity");
        if (connectivityManager != null) {
            try {
                if (connectivityManager.isActiveNetworkMetered()) {
                    return true;
                }
            } catch (RuntimeException unused) {
            }
        }
        return false;
    }

    private static void offerFirst(final Slot slot, List<Local> list, List<Remote> list2, boolean z) {
        long currentTimeMillis = System.currentTimeMillis();
        if (!z) {
            if (asked.contains(slot.key)) {
                return;
            }
            if (currentTimeMillis - prefs().getLong("asked:" + slot.key, 0L) < ASK_GAP_MS) {
                return;
            }
        }
        asked.add(slot.key);
        prefs().edit().putLong("asked:" + slot.key, currentTimeMillis).apply();
        Remote remote = list2.get(0);
        String str = "В облаке есть ваше прохождение" + modName(slot) + ": " + count(list2.size()) + ", последнее — " + when(remote.at) + ".";
        if (list.isEmpty()) {
            dialog(str + " Скачать?", "Скачать", new CloudSaves$$ExternalSyntheticLambda7(), null, null, "Не сейчас");
            return;
        }
        dialog(str + " На телефоне — свои: " + count(list.size()) + ".\n\nСкачать облачные? Свои сохранения с теми же именами, если они новее облачных, останутся.\n\n«Оставить мои» — облако начнёт заполняться сохранениями этого телефона, облачные с теми же именами заменятся.", "Скачать", new CloudSaves$$ExternalSyntheticLambda7(), "Оставить мои", new Runnable() { // from class: ru.stalker.soc.CloudSaves$$ExternalSyntheticLambda13
            @Override // java.lang.Runnable
            public final void run() {
                CloudSaves.lambda$offerFirst$3(CloudSaves.Slot.this);
            }
        }, "Позже");
    }

    static /* synthetic */ void lambda$offerFirst$3(Slot slot) {
        prefs().edit().putBoolean("link:" + slot.key, true).apply();
        sendNow();
    }

    private static void offerNewer(Slot slot, List<Local> list, List<Remote> list2) {
        if (list2.isEmpty()) {
            return;
        }
        Remote remote = list2.get(0);
        Local local = local(list, remote.name);
        if (local == null || (!same(local, remote) && local.mtime + SAME_MS < remote.at)) {
            if (list.isEmpty() || remote.at > list.get(0).mtime + 60000) {
                String str = remote.name + "|" + remote.at;
                if (str.equals(prefs().getString("newer:" + slot.key, ""))) {
                    return;
                }
                prefs().edit().putString("newer:" + slot.key, str).apply();
                dialog("В облаке есть сохранение новее, чем на телефоне" + modName(slot) + ": «" + base(remote.name) + "», " + when(remote.at) + ". Скачать?", "Скачать", new CloudSaves$$ExternalSyntheticLambda7(), null, null, "Не сейчас");
            }
        }
    }

    private static void dialog(final String str, final String str2, final Runnable runnable, final String str3, final Runnable runnable2, final String str4) {
        main.post(new Runnable() { // from class: ru.stalker.soc.CloudSaves$$ExternalSyntheticLambda2
            @Override // java.lang.Runnable
            public final void run() {
                CloudSaves.lambda$dialog$4(str, str2, runnable, str3, runnable2, str4);
            }
        });
    }

    static /* synthetic */ void lambda$dialog$4(String str, String str2, Runnable runnable, String str3, Runnable runnable2, String str4) {
        Activity activity = act.get();
        if (activity == null || activity.isFinishing() || activity.isDestroyed() || dialogs == null) {
            return;
        }
        BooleanSupplier booleanSupplier = gameAlive;
        if (booleanSupplier == null || !booleanSupplier.getAsBoolean()) {
            dialogs.show(TITLE, str, str2, runnable, str3, runnable2, str4);
        }
    }

    static void sendNow() {
        if (app == null) {
            return;
        }
        io.execute(new Runnable() { // from class: ru.stalker.soc.CloudSaves$$ExternalSyntheticLambda8
            @Override // java.lang.Runnable
            public final void run() {
                CloudSaves.lambda$sendNow$5();
            }
        });
    }

    static /* synthetic */ void lambda$sendNow$5() {
        String str;
        int sync = sync(true);
        if (sync > 0) {
            str = "Отправлено в облако: " + count(sync);
        } else if (sync == 0) {
            str = "Все сохранения уже в облаке";
        } else if (sync == NO_NET) {
            str = "Нет связи с сервером — сохранения уйдут после следующей игры";
        } else if (sync == NO_PROFILE) {
            str = NO_PROFILE_TEXT;
        } else if (sync == GAME_OPEN) {
            str = "Закройте игру — сохранения уйдут после неё";
        } else if (sync == NO_GAME) {
            str = "Папка игры не найдена";
        } else {
            str = sync == OFF ? "Сохранения в облаке выключены" : null;
        }
        if (str != null) {
            toast(str);
        }
        updateTile(true);
    }

    static void restore() {
        if (app == null) {
            return;
        }
        io.execute(new Runnable() { // from class: ru.stalker.soc.CloudSaves$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                CloudSaves.lambda$restore$10();
            }
        });
    }

    static /* synthetic */ void lambda$restore$10() {
        File file = gameDir;
        if (file == null) {
            toast("Папка игры не найдена");
            return;
        }
        BooleanSupplier booleanSupplier = gameAlive;
        if (booleanSupplier != null && booleanSupplier.getAsBoolean()) {
            toast("Закройте игру, чтобы скачать сохранения");
            return;
        }
        final Slot slot = slot(file);
        Cloud list = list(slot);
        if (list == null) {
            toast("Нет связи с сервером");
            return;
        }
        if (list.noProfile) {
            toast(NO_PROFILE_TEXT);
            return;
        }
        if (list.list.isEmpty()) {
            toast("В облаке пока нет сохранений" + modName(slot));
            return;
        }
        List<Local> scan = scan(slot);
        final ArrayList arrayList = new ArrayList();
        ArrayList arrayList2 = new ArrayList();
        for (Remote remote : list.list) {
            Local local = local(scan, remote.name);
            if (local == null) {
                arrayList.add(remote);
            } else if (!same(local, remote) && local.mtime + SAME_MS < remote.at) {
                arrayList2.add(remote);
            }
        }
        if (arrayList.isEmpty() && arrayList2.isEmpty()) {
            prefs().edit().putBoolean("link:" + slot.key, true).apply();
            toast("На телефоне уже есть все сохранения из облака");
            updateTile(true);
            return;
        }
        if (arrayList2.isEmpty()) {
            download(slot, arrayList);
            return;
        }
        final ArrayList arrayList3 = new ArrayList(arrayList);
        arrayList3.addAll(arrayList2);
        dialog("На телефоне есть сохранения с теми же именами, что в облаке, но старше облачных: " + count(arrayList2.size()) + (arrayList2.size() == 1 ? " («" + base(((Remote) arrayList2.get(0)).name) + "»)" : "") + ". Заменить их облачными?" + (arrayList.isEmpty() ? "" : "\n\nНедостающие (" + arrayList.size() + ") скачаются в любом случае."), "Заменить", new Runnable() { // from class: ru.stalker.soc.CloudSaves$$ExternalSyntheticLambda11
            @Override // java.lang.Runnable
            public final void run() {
                CloudSaves.io.execute(new Runnable() { // from class: ru.stalker.soc.CloudSaves$$ExternalSyntheticLambda5
                    @Override // java.lang.Runnable
                    public final void run() {
                        CloudSaves.download(CloudSaves.Slot.this, r2);
                    }
                });
            }
        }, "Оставить свои", new Runnable() { // from class: ru.stalker.soc.CloudSaves$$ExternalSyntheticLambda12
            @Override // java.lang.Runnable
            public final void run() {
                CloudSaves.io.execute(new Runnable() { // from class: ru.stalker.soc.CloudSaves$$ExternalSyntheticLambda10
                    @Override // java.lang.Runnable
                    public final void run() {
                        CloudSaves.lambda$restore$8(r1, r2);
                    }
                });
            }
        }, "Отмена");
    }

    static /* synthetic */ void lambda$restore$8(List list, Slot slot) {
        if (!list.isEmpty()) {
            download(slot, list);
            return;
        }
        prefs().edit().putBoolean("link:" + slot.key, true).apply();
        toast("Свои сохранения оставлены");
        updateTile(true);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void download(Slot slot, List<Remote> list) {
        JSONObject jSONObject;
        String str;
        Path path;
        Path path2;
        Slot slot2 = slot;
        BooleanSupplier booleanSupplier = gameAlive;
        if (booleanSupplier != null && booleanSupplier.getAsBoolean()) {
            toast("Закройте игру, чтобы скачать сохранения");
            return;
        }
        Path path3 = slot2.dir.toPath();
        boolean z = false;
        try {
            Files.createDirectories(path3, new FileAttribute[0]);
            List<Local> scan = scan(slot2);
            boolean z2 = false;
            for (Local local : scan) {
                z2 |= !Arrays.equals(local.raw, local.name.getBytes(StandardCharsets.UTF_8));
            }
            SharedPreferences prefs = prefs();
            try {
                jSONObject = new JSONObject(prefs.getString("sent:" + slot2.key, "{}"));
            } catch (Exception unused) {
                jSONObject = new JSONObject();
            }
            JSONObject jSONObject2 = jSONObject;
            int i = 0;
            int i2 = 0;
            int i3 = 0;
            while (i < list.size()) {
                Remote remote = list.get(i);
                int i4 = i + 1;
                progress = "Скачиваю: " + i4 + " из " + list.size() + "…";
                updateTile(z);
                Local local2 = local(scan, remote.name);
                byte[] encode = local2 != null ? local2.raw : encode(remote.name, z2);
                Path child = local2 != null ? local2.path : child(path3, encode);
                int i5 = i2;
                List<Local> list2 = scan;
                if (fetch(slot2, remote.name, "save", path3, child, remote.at, true)) {
                    if (remote.thumb) {
                        path = child;
                        slot2 = slot;
                        fetch(slot2, remote.name, "thumb", path3, child(path3, thumbRaw(encode)), remote.at, false);
                    } else {
                        slot2 = slot;
                        path = child;
                    }
                    i3++;
                    try {
                        BasicFileAttributes readAttributes = Files.readAttributes(path, (Class<BasicFileAttributes>) BasicFileAttributes.class, new LinkOption[0]);
                        path2 = path3;
                        try {
                            put(jSONObject2, remote.name, readAttributes.size() + ":" + readAttributes.lastModifiedTime().toMillis());
                        } catch (IOException unused2) {
                        }
                    } catch (IOException unused3) {
                        path2 = path3;
                    }
                    i2 = i5;
                } else {
                    i2 = i5 + 1;
                    slot2 = slot;
                    path2 = path3;
                }
                path3 = path2;
                i = i4;
                scan = list2;
                z = false;
            }
            int i6 = i2;
            progress = null;
            SharedPreferences.Editor putString = prefs.edit().putString("sent:" + slot2.key, jSONObject2.toString());
            if (i3 > 0) {
                putString.putBoolean("link:" + slot2.key, true);
            }
            putString.apply();
            if (i3 > 0) {
                str = "Скачано из облака: " + count(i3) + (i6 > 0 ? ", не удалось: " + i6 : "") + ". В игре — меню «Загрузить игру»";
            } else {
                str = "Не удалось скачать — нет связи с сервером";
            }
            toast(str);
            updateTile(true);
        } catch (IOException unused4) {
            toast("Нет доступа к папке сохранений");
        }
    }

    private static boolean fetch(Slot slot, String str, String str2, Path path, Path path2, long j, boolean z) {
        Path resolve = path.resolve(".cloud-" + System.nanoTime() + ".tmp");
        HttpURLConnection httpURLConnection = null;
        try {
            try {
                HttpURLConnection open = open("saves?" + slot.query() + "&name=" + SocialApi.q(str) + "&part=" + str2);
                if (open.getResponseCode() != 200) {
                    if (open != null) {
                        open.disconnect();
                    }
                    try {
                        Files.deleteIfExists(resolve);
                    } catch (IOException unused) {
                    }
                    return false;
                }
                byte[] bArr = new byte[4];
                InputStream inputStream = open.getInputStream();
                try {
                    OutputStream newOutputStream = Files.newOutputStream(resolve, new OpenOption[0]);
                    try {
                        byte[] bArr2 = new byte[65536];
                        long j2 = 0;
                        while (true) {
                            int read = inputStream.read(bArr2);
                            if (read <= 0) {
                                if (newOutputStream != null) {
                                    newOutputStream.close();
                                }
                                if (inputStream != null) {
                                    inputStream.close();
                                }
                                if (j2 == 0 || (z && (j2 < 4 || (bArr[3] & bArr[0] & bArr[1] & bArr[2]) != NO_NET))) {
                                    if (open != null) {
                                        open.disconnect();
                                    }
                                    try {
                                        Files.deleteIfExists(resolve);
                                    } catch (IOException unused2) {
                                    }
                                    return false;
                                }
                                try {
                                    Files.move(resolve, path2, StandardCopyOption.REPLACE_EXISTING, StandardCopyOption.ATOMIC_MOVE);
                                } catch (AtomicMoveNotSupportedException unused3) {
                                    Files.move(resolve, path2, StandardCopyOption.REPLACE_EXISTING);
                                }
                                try {
                                    Files.setLastModifiedTime(path2, FileTime.fromMillis(j));
                                } catch (IOException | RuntimeException unused4) {
                                }
                                if (open != null) {
                                    open.disconnect();
                                }
                                try {
                                    Files.deleteIfExists(resolve);
                                } catch (IOException unused5) {
                                }
                                return true;
                            }
                            if (j2 < 4) {
                                System.arraycopy(bArr2, 0, bArr, (int) j2, (int) Math.min(4 - j2, read));
                            }
                            j2 += read;
                            if (j2 > 18874368) {
                                if (newOutputStream != null) {
                                    newOutputStream.close();
                                }
                                if (inputStream != null) {
                                    inputStream.close();
                                }
                                if (open != null) {
                                    open.disconnect();
                                }
                                try {
                                    Files.deleteIfExists(resolve);
                                } catch (IOException unused6) {
                                }
                                return false;
                            }
                            newOutputStream.write(bArr2, 0, read);
                        }
                    } finally {
                    }
                } finally {
                }
            } catch (IOException | RuntimeException unused7) {
                try {
                    Files.deleteIfExists(resolve);
                } catch (IOException unused8) {
                }
                return false;
            }
        } finally {
            if (0 != 0) {
                httpURLConnection.disconnect();
            }
            try {
                Files.deleteIfExists(resolve);
            } catch (IOException unused9) {
            }
        }
    }

    static byte[] rawName(Path path) {
        int i;
        try {
            String rawPath = path.toUri().getRawPath();
            int i2 = 0;
            if (rawPath.endsWith("/")) {
                rawPath = rawPath.substring(0, rawPath.length() + NO_NET);
            }
            String substring = rawPath.substring(rawPath.lastIndexOf(47) + 1);
            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
            while (i2 < substring.length()) {
                char charAt = substring.charAt(i2);
                if (charAt == '%' && (i = i2 + 2) < substring.length()) {
                    byteArrayOutputStream.write(Integer.parseInt(substring.substring(i2 + 1, i2 + 3), 16));
                    i2 = i;
                } else {
                    byteArrayOutputStream.write(charAt);
                }
                i2++;
            }
            return byteArrayOutputStream.toByteArray();
        } catch (RuntimeException unused) {
            return String.valueOf(path.getFileName()).getBytes(StandardCharsets.UTF_8);
        }
    }

    static Path child(Path path, byte[] bArr) {
        try {
            String uri = path.toUri().toString();
            if (!uri.endsWith("/")) {
                uri = uri + "/";
            }
            StringBuilder sb = new StringBuilder(uri);
            for (byte b : bArr) {
                int i = b & 255;
                if (i >= 128 || !(Character.isLetterOrDigit(i) || i == 45 || i == 46 || i == 95 || i == 126)) {
                    sb.append('%');
                    char[] cArr = HEX;
                    sb.append(cArr[i >> 4]);
                    sb.append(cArr[b & 15]);
                } else {
                    sb.append((char) i);
                }
            }
            return Paths.get(new URI(sb.toString()));
        } catch (Exception unused) {
            return path.resolve(new String(bArr, StandardCharsets.UTF_8));
        }
    }

    static String decode(byte[] bArr) {
        try {
            return StandardCharsets.UTF_8.newDecoder().onMalformedInput(CodingErrorAction.REPORT).onUnmappableCharacter(CodingErrorAction.REPORT).decode(ByteBuffer.wrap(bArr)).toString();
        } catch (CharacterCodingException unused) {
            return new String(bArr, CP1251);
        }
    }

    static byte[] encode(String str, boolean z) {
        return str.getBytes(StandardCharsets.UTF_8);
    }

    private static boolean utf8(byte[] bArr) {
        try {
            StandardCharsets.UTF_8.newDecoder().onMalformedInput(CodingErrorAction.REPORT).onUnmappableCharacter(CodingErrorAction.REPORT).decode(ByteBuffer.wrap(bArr));
            return true;
        } catch (CharacterCodingException unused) {
            return false;
        }
    }

    static int normalizeNames(File file) {
        if (file != null && file.isDirectory()) {
            Path path = file.toPath();
            ArrayList<Path> arrayList = new ArrayList();
            try {
                DirectoryStream<Path> newDirectoryStream = Files.newDirectoryStream(path);
                try {
                    Iterator<Path> it = newDirectoryStream.iterator();
                    while (it.hasNext()) {
                        arrayList.add(it.next());
                    }
                    if (newDirectoryStream != null) {
                        newDirectoryStream.close();
                    }
                    int i = 0;
                    for (Path path2 : arrayList) {
                        try {
                            byte[] rawName = rawName(path2);
                            if (!utf8(rawName)) {
                                String str = new String(rawName, CP1251);
                                if (validName(str) && Files.isRegularFile(path2, new LinkOption[0])) {
                                    byte[] bytes = str.getBytes(StandardCharsets.UTF_8);
                                    Path child = child(path, bytes);
                                    if (!Files.exists(child, new LinkOption[0])) {
                                        moveWithCompanions(path, rawName, bytes);
                                    } else {
                                        String base = base(str);
                                        String substring = str.substring(base.length());
                                        int i2 = 1;
                                        byte[] bArr = null;
                                        int i3 = 1;
                                        while (i3 < 100 && bArr == null) {
                                            byte[] bytes2 = (base + " старое" + (i3 > i2 ? " " + i3 : "") + substring).getBytes(StandardCharsets.UTF_8);
                                            if (!Files.exists(child(path, bytes2), new LinkOption[0])) {
                                                bArr = bytes2;
                                            }
                                            i3++;
                                            i2 = 1;
                                        }
                                        if (bArr != null) {
                                            if (Files.getLastModifiedTime(path2, new LinkOption[0]).toMillis() > Files.getLastModifiedTime(child, new LinkOption[0]).toMillis()) {
                                                moveWithCompanions(path, bytes, bArr);
                                                moveWithCompanions(path, rawName, bytes);
                                            } else {
                                                moveWithCompanions(path, rawName, bArr);
                                            }
                                        }
                                    }
                                    i++;
                                }
                            }
                        } catch (IOException | RuntimeException e) {
                            Log.w("CloudSaves", "save name to UTF-8 failed: " + String.valueOf(path2) + ": " + String.valueOf(e));
                        }
                    }
                    if (i > 0) {
                        Log.i("CloudSaves", "save names to UTF-8: " + i + " in " + String.valueOf(file));
                    }
                    return i;
                } finally {
                }
            } catch (IOException | RuntimeException unused) {
            }
        }
        return 0;
    }

    private static void moveWithCompanions(Path path, byte[] bArr, byte[] bArr2) throws IOException {
        Files.move(child(path, bArr), child(path, bArr2), new CopyOption[0]);
        byte[][][] bArr3 = {new byte[][]{thumbRaw(bArr), thumbRaw(bArr2)}, new byte[][]{infoRaw(bArr), infoRaw(bArr2)}};
        for (int i = 0; i < 2; i++) {
            byte[][] bArr4 = bArr3[i];
            Path child = child(path, bArr4[0]);
            Path child2 = child(path, bArr4[1]);
            if (Files.isRegularFile(child, new LinkOption[0])) {
                if (Files.exists(child2, new LinkOption[0])) {
                    Files.delete(child2);
                }
                Files.move(child, child2, new CopyOption[0]);
            }
        }
    }

    static byte[] thumbRaw(byte[] bArr) {
        int length = bArr.length + NO_NET;
        while (length > 0 && bArr[length] != 46) {
            length += NO_NET;
        }
        if (length <= 0) {
            length = bArr.length;
        }
        byte[] bArr2 = new byte[length + 4];
        System.arraycopy(bArr, 0, bArr2, 0, length);
        System.arraycopy(".dds".getBytes(StandardCharsets.US_ASCII), 0, bArr2, length, 4);
        return bArr2;
    }

    static boolean validName(String str) {
        if (!NAME.matcher(str).matches()) {
            return false;
        }
        String base = base(str);
        return (base.startsWith(".") || base.startsWith(" ") || base.endsWith(".") || base.endsWith(" ")) ? false : true;
    }

    private static String base(String str) {
        int lastIndexOf = str.lastIndexOf(46);
        return lastIndexOf > 0 ? str.substring(0, lastIndexOf) : str;
    }

    private static String modName(Slot slot) {
        return slot.mod.equals("foto") ? " (мод «Фотограф»)" : slot.mod.equals("gs") ? " (мод «Ганслингер»)" : (slot.mod.isEmpty() || slot.mod.equals("ns")) ? "" : " (мод)";
    }

    static String count(int i) {
        int i2 = i % 100;
        int i3 = i % 10;
        String str = " сохранений";
        if (i2 < 11 || i2 > 14) {
            if (i3 == 1) {
                str = " сохранение";
            } else if (i3 >= 2 && i3 <= 4) {
                str = " сохранения";
            }
        }
        return i + str;
    }

    static String when(long j) {
        Locale locale = new Locale("ru");
        Calendar calendar = Calendar.getInstance();
        Calendar calendar2 = Calendar.getInstance();
        calendar.setTimeInMillis(j);
        String format = new SimpleDateFormat("HH:mm", locale).format(new Date(j));
        if (calendar.get(1) == calendar2.get(1) && calendar.get(6) == calendar2.get(6)) {
            return "сегодня, " + format;
        }
        calendar2.add(6, NO_NET);
        if (calendar.get(1) == calendar2.get(1) && calendar.get(6) == calendar2.get(6)) {
            return "вчера, " + format;
        }
        return new SimpleDateFormat(calendar.get(1) == Calendar.getInstance().get(1) ? "d MMMM" : "d MMMM yyyy", locale).format(new Date(j)) + ", " + format;
    }

    private static void toast(final String str) {
        main.post(new Runnable() { // from class: ru.stalker.soc.CloudSaves$$ExternalSyntheticLambda15
            @Override // java.lang.Runnable
            public final void run() {
                CloudSaves.lambda$toast$11(str);
            }
        });
    }

    static /* synthetic */ void lambda$toast$11(String str) {
        Context context = app;
        if (context != null) {
            Toast.makeText(context, str, 1).show();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static SharedPreferences prefs() {
        return app.getSharedPreferences(PREFS, 4);
    }

    static void useGameDir(Context context, File file) {
        if (app == null) {
            app = context.getApplicationContext();
        }
        if (file != null) {
            gameDir = file;
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:18:0x0048, code lost:
    
        if (r0.length <= ru.stalker.soc.CloudSaves.MAX_THUMB) goto L18;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    static byte[] cloudThumb(ru.stalker.soc.CloudSaves.Slot r6, java.lang.String r7) {
        /*
            java.lang.String r0 = "saves?"
            r1 = 0
            java.lang.String r6 = r6.query()     // Catch: java.lang.Throwable -> L66 java.lang.Throwable -> L6d
            java.lang.String r7 = ru.stalker.soc.SocialApi.q(r7)     // Catch: java.lang.Throwable -> L66 java.lang.Throwable -> L6d
            java.lang.StringBuilder r2 = new java.lang.StringBuilder     // Catch: java.lang.Throwable -> L66 java.lang.Throwable -> L6d
            r2.<init>(r0)     // Catch: java.lang.Throwable -> L66 java.lang.Throwable -> L6d
            r2.append(r6)     // Catch: java.lang.Throwable -> L66 java.lang.Throwable -> L6d
            java.lang.String r6 = "&name="
            r2.append(r6)     // Catch: java.lang.Throwable -> L66 java.lang.Throwable -> L6d
            r2.append(r7)     // Catch: java.lang.Throwable -> L66 java.lang.Throwable -> L6d
            java.lang.String r6 = "&part=thumb"
            r2.append(r6)     // Catch: java.lang.Throwable -> L66 java.lang.Throwable -> L6d
            java.lang.String r6 = r2.toString()     // Catch: java.lang.Throwable -> L66 java.lang.Throwable -> L6d
            java.net.HttpURLConnection r6 = open(r6)     // Catch: java.lang.Throwable -> L66 java.lang.Throwable -> L6d
            int r7 = r6.getResponseCode()     // Catch: java.lang.Throwable -> L63 java.lang.Throwable -> L6e
            r0 = 200(0xc8, float:2.8E-43)
            if (r7 == r0) goto L36
            if (r6 == 0) goto L35
            r6.disconnect()
        L35:
            return r1
        L36:
            java.io.InputStream r7 = r6.getInputStream()     // Catch: java.lang.Throwable -> L63 java.lang.Throwable -> L6e java.lang.Throwable -> L6e
            byte[] r0 = ru.stalker.soc.SocialApi.readAll(r7)     // Catch: java.lang.Throwable -> L57
            int r2 = r0.length     // Catch: java.lang.Throwable -> L57
            if (r2 <= 0) goto L4b
            int r2 = r0.length     // Catch: java.lang.Throwable -> L57
            long r2 = (long) r2
            r4 = 2097152(0x200000, double:1.0361308E-317)
            int r2 = (r2 > r4 ? 1 : (r2 == r4 ? 0 : -1))
            if (r2 > 0) goto L4b
            goto L4c
        L4b:
            r0 = r1
        L4c:
            if (r7 == 0) goto L51
            r7.close()     // Catch: java.lang.Throwable -> L63 java.lang.Throwable -> L6e java.lang.Throwable -> L6e
        L51:
            if (r6 == 0) goto L56
            r6.disconnect()
        L56:
            return r0
        L57:
            r0 = move-exception
            if (r7 == 0) goto L62
            r7.close()     // Catch: java.lang.Throwable -> L5e
            goto L62
        L5e:
            r7 = move-exception
            r0.addSuppressed(r7)     // Catch: java.lang.Throwable -> L63 java.lang.Throwable -> L6e java.lang.Throwable -> L6e
        L62:
            throw r0     // Catch: java.lang.Throwable -> L63 java.lang.Throwable -> L6e java.lang.Throwable -> L6e
        L63:
            r7 = move-exception
            r1 = r6
            goto L67
        L66:
            r7 = move-exception
        L67:
            if (r1 == 0) goto L6c
            r1.disconnect()
        L6c:
            throw r7
        L6d:
            r6 = r1
        L6e:
            if (r6 == 0) goto L73
            r6.disconnect()
        L73:
            return r1
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.soc.CloudSaves.cloudThumb(ru.stalker.soc.CloudSaves$Slot, java.lang.String):byte[]");
    }

    static boolean downloadOne(Slot slot, Remote remote) {
        Path path = slot.dir.toPath();
        try {
            Files.createDirectories(path, new FileAttribute[0]);
            List<Local> scan = scan(slot);
            boolean z = false;
            for (Local local : scan) {
                z |= !Arrays.equals(local.raw, local.name.getBytes(StandardCharsets.UTF_8));
            }
            Local local2 = local(scan, remote.name);
            byte[] encode = local2 != null ? local2.raw : encode(remote.name, z);
            Path child = local2 != null ? local2.path : child(path, encode);
            if (!fetch(slot, remote.name, "save", path, child, remote.at, true)) {
                return false;
            }
            if (remote.thumb) {
                fetch(slot, remote.name, "thumb", path, child(path, thumbRaw(encode)), remote.at, false);
            }
            try {
                JSONObject jSONObject = new JSONObject(prefs().getString("sent:" + slot.key, "{}"));
                BasicFileAttributes readAttributes = Files.readAttributes(child, (Class<BasicFileAttributes>) BasicFileAttributes.class, new LinkOption[0]);
                put(jSONObject, remote.name, readAttributes.size() + ":" + readAttributes.lastModifiedTime().toMillis());
                prefs().edit().putString("sent:" + slot.key, jSONObject.toString()).putBoolean("link:" + slot.key, true).apply();
            } catch (Exception unused) {
            }
            return true;
        } catch (IOException unused2) {
            return false;
        }
    }

    static int uploadOne(Slot slot, Local local) {
        try {
            byte[] readAllBytes = Files.readAllBytes(local.path);
            Path child = child(local.path.getParent(), thumbRaw(local.raw));
            byte[] readAllBytes2 = (!Files.isRegularFile(child, new LinkOption[0]) || Files.size(child) > MAX_THUMB) ? null : Files.readAllBytes(child);
            if (readAllBytes.length < 4 || readAllBytes.length > MAX_SAVE || (readAllBytes[0] & readAllBytes[1] & readAllBytes[2] & readAllBytes[3]) != NO_NET) {
                return 415;
            }
            int post = post(slot, local.name, local.mtime, readAllBytes, readAllBytes2);
            if (post == 200 || post == 204) {
                try {
                    JSONObject jSONObject = new JSONObject(prefs().getString("sent:" + slot.key, "{}"));
                    put(jSONObject, local.name, local.size + ":" + local.mtime);
                    prefs().edit().putString("sent:" + slot.key, jSONObject.toString()).putLong("sent_at:" + slot.key, System.currentTimeMillis()).putBoolean("link:" + slot.key, true).apply();
                } catch (Exception unused) {
                }
            }
            return post;
        } catch (IOException | RuntimeException unused2) {
            return NO_NET;
        }
    }

    static boolean deleteLocal(Local local) {
        try {
            Path parent = local.path.getParent();
            Files.deleteIfExists(child(parent, thumbRaw(local.raw)));
            Files.deleteIfExists(child(parent, infoRaw(local.raw)));
            return Files.deleteIfExists(local.path);
        } catch (IOException | RuntimeException unused) {
            return false;
        }
    }

    static byte[] localThumb(Local local) {
        try {
            Path child = child(local.path.getParent(), thumbRaw(local.raw));
            if (Files.isRegularFile(child, new LinkOption[0]) && Files.size(child) <= MAX_THUMB) {
                return Files.readAllBytes(child);
            }
        } catch (IOException | RuntimeException unused) {
        }
        return null;
    }

    static Map<String, String> localInfo(Local local) {
        HashMap hashMap = new HashMap();
        try {
            Path child = child(local.path.getParent(), infoRaw(local.raw));
            if (Files.isRegularFile(child, new LinkOption[0]) && Files.size(child) <= 4096) {
                for (String str : decode(Files.readAllBytes(child)).split("\\r?\\n")) {
                    int indexOf = str.indexOf(61);
                    if (indexOf > 0) {
                        hashMap.put(str.substring(0, indexOf).trim(), str.substring(indexOf + 1).trim());
                    }
                }
            }
        } catch (IOException | RuntimeException unused) {
        }
        return hashMap;
    }

    static byte[] infoRaw(byte[] bArr) {
        int length = bArr.length + NO_NET;
        while (length > 0 && bArr[length] != 46) {
            length += NO_NET;
        }
        if (length <= 0) {
            length = bArr.length;
        }
        byte[] bArr2 = new byte[length + 5];
        System.arraycopy(bArr, 0, bArr2, 0, length);
        System.arraycopy(".info".getBytes(StandardCharsets.US_ASCII), 0, bArr2, length, 5);
        return bArr2;
    }

    static String baseName(String str) {
        return base(str);
    }

    static View settingsTile(Context context, SettingsPage.Host host) {
        if (app == null) {
            app = context.getApplicationContext();
        }
        Tile tile2 = new Tile(context, host);
        tile = new WeakReference<>(tile2);
        return tile2;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void updateTile(final boolean z) {
        main.post(new Runnable() { // from class: ru.stalker.soc.CloudSaves$$ExternalSyntheticLambda9
            @Override // java.lang.Runnable
            public final void run() {
                CloudSaves.lambda$updateTile$12(z);
            }
        });
    }

    static /* synthetic */ void lambda$updateTile$12(boolean z) {
        Tile tile2 = tile.get();
        if (tile2 == null) {
            return;
        }
        tile2.show();
        if (z && tile2.isShown()) {
            io.execute(new Runnable() { // from class: ru.stalker.soc.CloudSaves$$ExternalSyntheticLambda14
                @Override // java.lang.Runnable
                public final void run() {
                    CloudSaves.tileState();
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void tileState() {
        String str;
        String str2;
        final String str3;
        File file = gameDir;
        if (!enabled()) {
            str3 = "Выключено: сохранения остаются только на этом телефоне";
        } else if (file == null) {
            str3 = "Папка игры не найдена";
        } else {
            Slot slot = slot(file);
            String str4 = null;
            Cloud list = online() ? list(slot) : null;
            if (list != null) {
                prefs().edit().putBoolean("profile:" + SocialApi.id(app), !list.noProfile).apply();
            }
            if (prefs().getLong("sent_at:" + slot.key, 0L) > 0) {
                str = "последняя отправка — " + when(prefs().getLong("sent_at:" + slot.key, 0L));
            } else {
                str = "с этого телефона ещё не отправлялось";
            }
            if (list == null) {
                str3 = "Нет связи с сервером · " + str;
            } else {
                if (!list.noProfile) {
                    if (list.list.isEmpty()) {
                        str2 = "В облаке пока пусто";
                    } else {
                        str2 = "В облаке " + count(list.list.size()) + ", последнее — " + when(list.list.get(0).at);
                    }
                    str4 = str2 + modName(slot) + " · " + str;
                    if (!list.list.isEmpty()) {
                        if (!prefs().getBoolean("link:" + slot.key, false)) {
                            str3 = str4 + "\nОтправка ждёт решения: скачать облачные или оставить свои — нажмите «Отправить сейчас»";
                        }
                    }
                }
                str3 = str4;
            }
        }
        main.post(new Runnable() { // from class: ru.stalker.soc.CloudSaves$$ExternalSyntheticLambda4
            @Override // java.lang.Runnable
            public final void run() {
                CloudSaves.lambda$tileState$13(str3);
            }
        });
    }

    static /* synthetic */ void lambda$tileState$13(String str) {
        Tile tile2 = tile.get();
        if (tile2 != null) {
            tile2.state = str;
            tile2.show();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    static final class Tile extends LinearLayout {
        private final LinearLayout buttons;
        private final TextView get;
        private final TextView hint;
        private final TextView send;
        String state;
        private final TextView status;
        private final SettingsWidgets.SwitchView sw;

        Tile(Context context, SettingsPage.Host host) {
            super(context);
            this.state = "";
            setOrientation(1);
            setBackground(new SettingsWidgets.TileBg(context));
            setPadding(px(12.0f), px(9.0f), px(12.0f), px(9.0f));
            LinearLayout linearLayout = new LinearLayout(context);
            linearLayout.setOrientation(0);
            linearLayout.setGravity(16);
            linearLayout.addView(text(context, CloudSaves.TITLE, 14.5f, -1252408, true), new LinearLayout.LayoutParams(0, CloudSaves.NO_PROFILE, 1.0f));
            SettingsWidgets.SwitchView switchView = new SettingsWidgets.SwitchView(context);
            this.sw = switchView;
            switchView.setOn(CloudSaves.enabled(), false);
            switchView.setListener(new SettingsWidgets.OnToggle() { // from class: ru.stalker.soc.CloudSaves$Tile$$ExternalSyntheticLambda0
                @Override // ru.stalker.soc.SettingsWidgets.OnToggle
                public final void toggled(boolean z) {
                    CloudSaves.Tile.lambda$new$0(z);
                }
            });
            linearLayout.addView(switchView);
            addView(linearLayout);
            TextView text = text(context, "", 11.5f, -6646140, false);
            this.hint = text;
            addView(text, lp(2));
            TextView text2 = text(context, "", 11.5f, -1514280, false);
            this.status = text2;
            addView(text2, lp(4));
            LinearLayout linearLayout2 = new LinearLayout(context);
            this.buttons = linearLayout2;
            linearLayout2.setOrientation(0);
            TextView slat = host.slat("Отправить сейчас", false, 38.0f);
            this.send = slat;
            TextView slat2 = host.slat("Скачать из облака", false, 38.0f);
            this.get = slat2;
            TextView[] textViewArr = {slat, slat2};
            for (int i = 0; i < 2; i++) {
                TextView textView = textViewArr[i];
                textView.setTextSize(14.0f);
                textView.setPadding(px(8.0f), px(4.0f), px(8.0f), px(6.0f));
                LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, CloudSaves.NO_PROFILE, 1.0f);
                if (textView == this.get) {
                    layoutParams.leftMargin = px(8.0f);
                }
                this.buttons.addView(textView, layoutParams);
            }
            this.send.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.soc.CloudSaves$Tile$$ExternalSyntheticLambda1
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    CloudSaves.Tile.this.m7752lambda$new$1$rustalkersocCloudSaves$Tile(view);
                }
            });
            this.get.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.soc.CloudSaves$Tile$$ExternalSyntheticLambda2
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    CloudSaves.Tile.lambda$new$2(view);
                }
            });
            addView(this.buttons, lp(8));
            show();
        }

        static /* synthetic */ void lambda$new$0(boolean z) {
            CloudSaves.prefs().edit().putBoolean("on", z).apply();
            if (z) {
                CloudSaves.profileChanged();
            } else {
                CloudSaves.updateTile(true);
            }
        }

        /* renamed from: lambda$new$1$ru-stalker-soc-CloudSaves$Tile, reason: not valid java name */
        /* synthetic */ void m7752lambda$new$1$rustalkersocCloudSaves$Tile(View view) {
            if (CloudSaves.enabled() && CloudSaves.progress == null) {
                CloudSaves.sendNow();
                this.status.setText("Отправляю…");
            }
        }

        static /* synthetic */ void lambda$new$2(View view) {
            if (CloudSaves.enabled() && CloudSaves.progress == null) {
                CloudSaves.restore();
            }
        }

        /* JADX WARN: Code restructure failed: missing block: B:9:0x0042, code lost:
        
            if (ru.stalker.soc.CloudSaves.app.getSharedPreferences(ru.stalker.soc.CloudSaves.PREFS, 4).getBoolean("profile:" + r1, true) == false) goto L14;
         */
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        void show() {
            /*
                r7 = this;
                boolean r0 = ru.stalker.soc.CloudSaves.enabled()
                ru.stalker.soc.SettingsWidgets$SwitchView r1 = r7.sw
                r2 = 0
                r1.setOn(r0, r2)
                android.content.Context r1 = ru.stalker.soc.CloudSaves.m7748$$Nest$sfgetapp()
                if (r1 != 0) goto L12
                r1 = 0
                goto L1a
            L12:
                android.content.Context r1 = ru.stalker.soc.CloudSaves.m7748$$Nest$sfgetapp()
                java.lang.String r1 = ru.stalker.soc.SocialApi.id(r1)
            L1a:
                java.lang.String r3 = r7.state
                r4 = 1
                if (r3 == 0) goto L46
                android.content.Context r3 = ru.stalker.soc.CloudSaves.m7748$$Nest$sfgetapp()
                if (r3 == 0) goto L45
                android.content.Context r3 = ru.stalker.soc.CloudSaves.m7748$$Nest$sfgetapp()
                java.lang.String r5 = "cloud_saves"
                r6 = 4
                android.content.SharedPreferences r3 = r3.getSharedPreferences(r5, r6)
                java.lang.StringBuilder r5 = new java.lang.StringBuilder
                java.lang.String r6 = "profile:"
                r5.<init>(r6)
                r5.append(r1)
                java.lang.String r1 = r5.toString()
                boolean r1 = r3.getBoolean(r1, r4)
                if (r1 != 0) goto L45
                goto L46
            L45:
                r4 = r2
            L46:
                android.widget.TextView r1 = r7.hint
                if (r4 == 0) goto L4d
                java.lang.String r3 = "Заведите сталкера в «Сталкерах», и прохождение будет храниться в облаке"
                goto L4f
            L4d:
                java.lang.String r3 = "Прохождение хранится в профиле «Сталкеров»: после каждой игры новые сохранения уходят в облако. На новом телефоне войдите через Гугл в тот же профиль и скачайте их."
            L4f:
                r1.setText(r3)
                java.lang.String r1 = ru.stalker.soc.CloudSaves.m7749$$Nest$sfgetprogress()
                if (r1 == 0) goto L5d
                java.lang.String r1 = ru.stalker.soc.CloudSaves.m7749$$Nest$sfgetprogress()
                goto L5f
            L5d:
                java.lang.String r1 = r7.state
            L5f:
                android.widget.TextView r3 = r7.status
                if (r1 != 0) goto L66
                java.lang.String r5 = ""
                goto L67
            L66:
                r5 = r1
            L67:
                r3.setText(r5)
                android.widget.TextView r3 = r7.status
                r5 = 8
                if (r4 != 0) goto L7b
                if (r1 == 0) goto L7b
                boolean r1 = r1.isEmpty()
                if (r1 == 0) goto L79
                goto L7b
            L79:
                r1 = r2
                goto L7c
            L7b:
                r1 = r5
            L7c:
                r3.setVisibility(r1)
                android.widget.LinearLayout r1 = r7.buttons
                if (r4 == 0) goto L84
                r2 = r5
            L84:
                r1.setVisibility(r2)
                android.widget.TextView r1 = r7.send
                r2 = 1065353216(0x3f800000, float:1.0)
                r3 = 1055286886(0x3ee66666, float:0.45)
                if (r0 == 0) goto L92
                r4 = r2
                goto L93
            L92:
                r4 = r3
            L93:
                r1.setAlpha(r4)
                android.widget.TextView r1 = r7.get
                if (r0 == 0) goto L9b
                goto L9c
            L9b:
                r2 = r3
            L9c:
                r1.setAlpha(r2)
                return
            */
            throw new UnsupportedOperationException("Method not decompiled: ru.stalker.soc.CloudSaves.Tile.show():void");
        }

        @Override // android.view.View
        public void onVisibilityAggregated(boolean z) {
            super.onVisibilityAggregated(z);
            if (z) {
                String str = this.state;
                if (str != null && str.isEmpty()) {
                    this.state = "Проверяю облако…";
                }
                CloudSaves.updateTile(true);
            }
        }

        private LinearLayout.LayoutParams lp(int i) {
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(CloudSaves.NO_NET, CloudSaves.NO_PROFILE);
            layoutParams.topMargin = px(i);
            return layoutParams;
        }

        private int px(float f) {
            return Math.round(SettingsWidgets.dp(getContext(), f));
        }

        private static TextView text(Context context, String str, float f, int i, boolean z) {
            TextView textView = new TextView(context);
            textView.setText(str);
            textView.setTextSize(f);
            textView.setTextColor(i);
            textView.setTypeface(z ? SettingsWidgets.COND : SettingsWidgets.COND_REG);
            textView.setIncludeFontPadding(false);
            return textView;
        }
    }
}
