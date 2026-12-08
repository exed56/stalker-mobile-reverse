package ru.stalker.ns;

import android.content.Context;
import android.content.SharedPreferences;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.provider.Settings;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.SecureRandom;
import java.util.Map;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;
import ru.stalker.hub.App;
import ru.stalker.ns.ShopApi;
import ru.stalker.ns.SocialApi;

/* loaded from: classes.dex */
final class SocialApi {
    static final String APP_VER = "258";
    static final String LEGEND_PREF = "legend_on";
    private static final long PERIOD_MS = 60000;
    static final String PLAQUES_PREF = "legend_plaques";
    static final String PLAQUE_SCALE_PREF = "plaque_scale";
    static final String PROFILE_PREF = "social_profile";
    static final String QUIET_PREF = "quiet_play";
    static final String SEED_PREF = "social_seed";
    private static Context appCtx;
    private static String cachedId;
    private static String cachedKey;
    private static String cachedOwn;
    private static String cachedSeed;
    static volatile JSONObject legend;
    static volatile String legendBeat;
    static volatile JSONArray legendPaid;
    static volatile JSONObject legendSoon;
    private static LevelSource levels;
    private static volatile long noProfileUntil;
    static volatile long profileChangedAt;
    private static boolean running;
    private static long sentMpLiveAt;
    private static String sentSession;
    static File shopDir;
    private static String state;
    static volatile File statsFile;
    private static final ExecutorService io = Executors.newSingleThreadExecutor();
    private static final Handler main = new Handler(Looper.getMainLooper());
    private static final Runnable tick = new AnonymousClass1();
    private static int sentSeq = -1;
    private static String sentMpEnd = "";
    private static String sentMpLive = "";

    interface LevelSource {
        String level();
    }

    private SocialApi() {
    }

    static boolean legendOn(Context context) {
        return context.getSharedPreferences("launcher_ns", 4).getBoolean(LEGEND_PREF, true);
    }

    static boolean plaquesOn(Context context) {
        return !quiet(context) && context.getSharedPreferences("launcher_ns", 4).getBoolean(PLAQUES_PREF, true);
    }

    static boolean quiet(Context context) {
        return context.getSharedPreferences("launcher_ns", 4).getBoolean(QUIET_PREF, false);
    }

    static void setQuiet(Context context, boolean z) {
        context.getSharedPreferences("launcher_ns", 4).edit().putBoolean(QUIET_PREF, z).apply();
    }

    static float plaqueScale(Context context) {
        return Math.max(80, Math.min(130, context.getSharedPreferences("launcher_ns", 4).getInt(PLAQUE_SCALE_PREF, 100))) / 100.0f;
    }

    static void setPlaques(Context context, boolean z) {
        context.getSharedPreferences("launcher_ns", 4).edit().putBoolean(PLAQUES_PREF, z).apply();
    }

    static String ratingRules(boolean z) {
        String str;
        if (z) {
            str = " и с модами из каталога «Моды» → «Скачать», которые скачал и поставил сам лаунчер (поставленные до 20.11 — переставьте из каталога). Моды каталога, скачанные в браузере, засчитываются, если в них только текстуры, модели и звуки.";
        } else {
            str = ". Моды, которые ставит сам лаунчер в разделе «Моды» («Фотограф», «Ганслингер»), тоже засчитываются.";
        }
        String str2 = "";
        String str3 = z ? " (свой архив через «Добавить мод», изменённые файлы мода, мод не из каталога)" : "";
        if (z) {
            str2 = ", MCM";
        }
        return "ЧТО ИДЁТ В РЕЙТИНГ\nОпыт, рейтинг, медали, контракты и сезон засчитываются за игру без сторонних модов" + str + "\n\n«С МОДАМИ» — последняя игра была с модами, которые не засчитываются" + str3 + ". Это не наказание: выключите такие моды в разделе «Моды» — следующая игра без них снова пойдёт в рейтинг.\n\n«ВНЕ РЕЙТИНГА» — пометка подозрения в читах: консоль, отладочное меню, ускорение времени, заниженные разброс или износ оружия в настройках (user.ltx" + str2 + "). Сама она не снимается — напишите обращение из лаунчера и укажите свой ник.\n\nИтоги принимаются только от лаунчера 1.0.51 и новее: если ничего не засчитывается — сначала обновитесь.";
    }

    static void init(Context context, File file) {
        if (file != null) {
            shopDir = file;
        }
        appCtx = context.getApplicationContext();
        id(context);
        ShopApi.wallet(context);
    }

    static synchronized String id(Context context) {
        String string;
        synchronized (SocialApi.class) {
            String string2 = seedPrefs(context).getString(SEED_PREF, "");
            if (!string2.equals(cachedSeed)) {
                cachedSeed = string2;
                cachedOwn = null;
            }
            if (cachedOwn == null) {
                String string3 = Settings.Secure.getString(context.getContentResolver(), "android_id");
                if (string3 == null || string3.isEmpty() || string3.equals("9774d56d682e549c")) {
                    string3 = CrashReporter.installId(context.getSharedPreferences("launcher_ns", 4));
                }
                if (context.getPackageName().matches(".*\\.guest\\d*")) {
                    string3 = string3 + ":" + context.getPackageName();
                }
                if (!string2.isEmpty()) {
                    string3 = string3 + "#" + string2;
                }
                cachedOwn = sha256("stalker-social:" + string3).substring(0, 40);
                cachedKey = sha256("stalker-social-key:" + string3);
            }
            string = App.common().getString(PROFILE_PREF, null);
            if (string == null || !string.matches("[0-9a-f]{40}")) {
                string = cachedOwn;
            }
            cachedId = string;
        }
        return string;
    }

    private static String signedId(JSONObject jSONObject) {
        String optString = jSONObject.optString("sid", "");
        return optString.matches("[0-9a-f]{40}") ? optString : cachedId;
    }

    private static SharedPreferences seedPrefs(Context context) {
        return App.common();
    }

    static String seed(Context context) {
        return seedPrefs(context).getString(SEED_PREF, "");
    }

    static synchronized void startFresh(Context context) {
        synchronized (SocialApi.class) {
            seedPrefs(context).edit().putString(SEED_PREF, Long.toHexString(new SecureRandom().nextLong() | Long.MIN_VALUE)).remove(PROFILE_PREF).commit();
            cachedOwn = null;
            cachedId = null;
            id(context);
        }
    }

    static synchronized void useProfile(Context context, String str) {
        synchronized (SocialApi.class) {
            if (str != null) {
                if (str.matches("[0-9a-f]{40}")) {
                    App.common().edit().putString(PROFILE_PREF, str).commit();
                    cachedId = str;
                }
            }
        }
    }

    static synchronized String ownId(Context context) {
        String str;
        synchronized (SocialApi.class) {
            id(context);
            str = cachedOwn;
        }
        return str;
    }

    static synchronized boolean borrowed(Context context) {
        boolean z;
        synchronized (SocialApi.class) {
            z = !id(context).equals(ownId(context));
        }
        return z;
    }

    static synchronized void useOwnProfile(Context context) {
        synchronized (SocialApi.class) {
            App.common().edit().remove(PROFILE_PREF).commit();
            cachedId = ownId(context);
        }
    }

    static String base() {
        String base = ShopApi.base(shopDir);
        if (!base.endsWith("/shop/")) {
            return "https://stalker-mobile.ru/api/social/";
        }
        return base.substring(0, base.length() - 5) + "social/";
    }

    static synchronized String key() {
        String str;
        synchronized (SocialApi.class) {
            str = cachedKey;
        }
        return str;
    }

    static ShopApi.Reply get(String str) throws IOException {
        return call(base() + str, null, null);
    }

    static ShopApi.Reply post(String str, JSONObject jSONObject) throws IOException {
        if (jSONObject != null && str.startsWith("coop")) {
            try {
                jSONObject.put("g", "ns");
            } catch (JSONException unused) {
            }
        }
        return call(base() + str, jSONObject, null);
    }

    static ShopApi.Reply site(String str, JSONObject jSONObject) throws IOException {
        return call(base().replace("/social/", "/") + str, jSONObject, null);
    }

    static byte[] bytes(String str) {
        String str2;
        try {
            HttpURLConnection open = Channel.open(base() + str);
            try {
                open.setConnectTimeout(8000);
                open.setReadTimeout(20000);
                synchronized (SocialApi.class) {
                    str2 = cachedKey;
                }
                if (str2 != null) {
                    open.setRequestProperty("X-Social-Key", str2);
                }
                open.setRequestProperty("X-App-Ver", APP_VER);
                if (open.getResponseCode() != 200) {
                    return null;
                }
                InputStream inputStream = open.getInputStream();
                try {
                    byte[] readAll = readAll(inputStream);
                    if (inputStream != null) {
                        inputStream.close();
                    }
                    return readAll;
                } finally {
                }
            } finally {
                open.disconnect();
            }
        } catch (IOException unused) {
            return null;
        }
    }

    static ShopApi.Reply upload(String str, Map<String, String> map, byte[] bArr, String str2) throws IOException {
        String str3;
        JSONObject jSONObject;
        String str4 = "----stalker" + System.nanoTime();
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        for (Map.Entry<String, String> entry : map.entrySet()) {
            byteArrayOutputStream.write(("--" + str4 + "\r\nContent-Disposition: form-data; name=\"" + entry.getKey() + "\"\r\n\r\n" + entry.getValue() + "\r\n").getBytes(StandardCharsets.UTF_8));
        }
        byteArrayOutputStream.write(("--" + str4 + "\r\nContent-Disposition: form-data; name=\"file\"; filename=\"" + str2 + "\"\r\nContent-Type: image/jpeg\r\n\r\n").getBytes(StandardCharsets.UTF_8));
        byteArrayOutputStream.write(bArr);
        StringBuilder sb = new StringBuilder("\r\n--");
        sb.append(str4);
        sb.append("--\r\n");
        byteArrayOutputStream.write(sb.toString().getBytes(StandardCharsets.UTF_8));
        HttpURLConnection open = Channel.open(base() + str);
        try {
            open.setConnectTimeout(8000);
            open.setReadTimeout(60000);
            open.setRequestProperty("Accept", "application/json");
            synchronized (SocialApi.class) {
                str3 = cachedKey;
            }
            if (str3 != null) {
                open.setRequestProperty("X-Social-Key", str3);
            }
            open.setRequestProperty("X-App-Ver", APP_VER);
            open.setRequestMethod("POST");
            open.setDoOutput(true);
            open.setRequestProperty("Content-Type", "multipart/form-data; boundary=" + str4);
            OutputStream outputStream = open.getOutputStream();
            try {
                outputStream.write(byteArrayOutputStream.toByteArray());
                if (outputStream != null) {
                    outputStream.close();
                }
                int responseCode = open.getResponseCode();
                InputStream errorStream = responseCode >= 400 ? open.getErrorStream() : open.getInputStream();
                String str5 = "";
                if (errorStream != null) {
                    try {
                        str5 = new String(readAll(errorStream), StandardCharsets.UTF_8);
                        if (errorStream != null) {
                            errorStream.close();
                        }
                    } finally {
                    }
                }
                try {
                    jSONObject = str5.isEmpty() ? new JSONObject() : new JSONObject(str5);
                } catch (Exception unused) {
                    jSONObject = new JSONObject();
                }
                if (responseCode >= 500 && responseCode != 502 && responseCode != 503) {
                    throw new IOException("сервер ответил " + responseCode);
                }
                return new ShopApi.Reply(responseCode, jSONObject);
            } finally {
            }
        } finally {
            open.disconnect();
        }
    }

    static JSONObject body(Object... objArr) {
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put("id", cachedId);
            jSONObject.put("g", "ns");
            int i = 0;
            while (true) {
                int i2 = i + 1;
                if (i2 >= objArr.length) {
                    break;
                }
                jSONObject.put((String) objArr[i], objArr[i2]);
                i += 2;
            }
        } catch (JSONException unused) {
        }
        return jSONObject;
    }

    static String q(String str) {
        try {
            return URLEncoder.encode(str, "UTF-8");
        } catch (Exception unused) {
            return str;
        }
    }

    static ShopApi.Reply postSlow(String str, JSONObject jSONObject, int i) throws IOException {
        return call(base() + str, jSONObject, null, i);
    }

    private static ShopApi.Reply call(String str, JSONObject jSONObject, byte[] bArr) throws IOException {
        return call(str, jSONObject, bArr, 20000);
    }

    private static ShopApi.Reply call(String str, JSONObject jSONObject, byte[] bArr, int i) throws IOException {
        String str2;
        JSONObject jSONObject2;
        HttpURLConnection open = Channel.open(str);
        try {
            open.setConnectTimeout(8000);
            open.setReadTimeout(i);
            open.setRequestProperty("Accept", "application/json");
            synchronized (SocialApi.class) {
                str2 = cachedKey;
            }
            if (str2 != null) {
                open.setRequestProperty("X-Social-Key", str2);
            }
            open.setRequestProperty("X-App-Ver", APP_VER);
            String key = ShopApi.key();
            if (key != null) {
                open.setRequestProperty("X-Shop-Key", key);
            }
            if (jSONObject != null || bArr != null) {
                open.setRequestMethod("POST");
                open.setDoOutput(true);
                open.setRequestProperty("Content-Type", bArr != null ? "image/png" : "application/json; charset=utf-8");
                OutputStream outputStream = open.getOutputStream();
                if (bArr == null) {
                    try {
                        bArr = jSONObject.toString().getBytes(StandardCharsets.UTF_8);
                    } finally {
                    }
                }
                outputStream.write(bArr);
                if (outputStream != null) {
                    outputStream.close();
                }
            }
            int responseCode = open.getResponseCode();
            InputStream errorStream = responseCode >= 400 ? open.getErrorStream() : open.getInputStream();
            String str3 = "";
            if (errorStream != null) {
                try {
                    str3 = new String(readAll(errorStream), StandardCharsets.UTF_8);
                    if (errorStream != null) {
                        errorStream.close();
                    }
                } finally {
                }
            }
            try {
                jSONObject2 = str3.isEmpty() ? new JSONObject() : new JSONObject(str3);
            } catch (Exception unused) {
                jSONObject2 = new JSONObject();
            }
            if (responseCode >= 500 && responseCode != 502 && responseCode != 503) {
                throw new IOException("сервер ответил " + responseCode);
            }
            return new ShopApi.Reply(responseCode, jSONObject2);
        } finally {
            open.disconnect();
        }
    }

    static String error(ShopApi.Reply reply) {
        String optString = reply.body.optString("error", "");
        if (optString.isEmpty()) {
            return "Сервер ответил " + reply.code;
        }
        optString.hashCode();
        switch (optString) {
            case "banned":
                return "Профиль заблокирован";
            case "not found":
                return "Не найдено";
            case "key":
                return "Профиль привязан к другому устройству";
            case "qty":
                return "Столько за раз нельзя";
            case "item":
                return "Этого предмета нет в продаже";
            case "funds":
                return "Не хватает жетонов";
            case "price":
                return "Цена изменилась — откройте магазин заново";
            case "slow down":
                return "Слишком часто — подождите немного";
            case "no profile":
                return "Сначала создайте профиль";
            default:
                if (Character.isUpperCase(optString.charAt(0)) || optString.charAt(0) > 127) {
                    return optString;
                }
                return "Ошибка: " + optString;
        }
    }

    /* renamed from: ru.stalker.ns.SocialApi$1, reason: invalid class name */
    class AnonymousClass1 implements Runnable {
        AnonymousClass1() {
        }

        @Override // java.lang.Runnable
        public void run() {
            if (SocialApi.running) {
                final String str = SocialApi.state;
                final LevelSource levelSource = SocialApi.levels;
                SocialApi.io.execute(new Runnable() { // from class: ru.stalker.ns.SocialApi$1$$ExternalSyntheticLambda0
                    @Override // java.lang.Runnable
                    public final void run() {
                        SocialApi.AnonymousClass1.lambda$run$0(SocialApi.LevelSource.this, str);
                    }
                });
                SocialApi.main.postDelayed(this, SocialApi.PERIOD_MS);
            }
        }

        static /* synthetic */ void lambda$run$0(LevelSource levelSource, String str) {
            try {
                if (SystemClock.uptimeMillis() >= SocialApi.noProfileUntil) {
                    Object level = levelSource == null ? null : levelSource.level();
                    if (level == null) {
                        level = JSONObject.NULL;
                    }
                    JSONObject body = SocialApi.body("state", str, "level", level);
                    body.put("g", "ns");
                    Context context = SocialApi.appCtx;
                    if (context != null && SocialApi.legendOn(context)) {
                        body.put("caps", "legend,legend2");
                    }
                    String str2 = SocialApi.legendBeat;
                    if (str2 != null) {
                        body.put("legend", str2);
                    }
                    ShopApi.Reply post = SocialApi.post("presence", body);
                    if (post != null && post.ok() && post.body != null) {
                        SocialApi.legend = post.body.optJSONObject("legend");
                        SocialApi.legendSoon = post.body.optJSONObject("legendSoon");
                    }
                    if (post != null && post.code == 404) {
                        SocialApi.noProfileUntil = SystemClock.uptimeMillis() + 1800000;
                    }
                }
            } catch (Exception unused) {
            }
            SocialApi.sendStats();
        }
    }

    static void startPresence(String str, LevelSource levelSource) {
        state = str;
        levels = levelSource;
        if (running) {
            return;
        }
        running = true;
        main.post(tick);
    }

    static void pokePresence() {
        noProfileUntil = 0L;
        profileChangedAt = SystemClock.uptimeMillis();
        if (running) {
            Handler handler = main;
            Runnable runnable = tick;
            handler.removeCallbacks(runnable);
            handler.post(runnable);
        }
    }

    static void pokeLegend() {
        if (running) {
            Handler handler = main;
            Runnable runnable = tick;
            handler.removeCallbacks(runnable);
            handler.post(runnable);
        }
    }

    static void statsNow() {
        if (statsFile != null) {
            io.execute(new SocialApi$$ExternalSyntheticLambda0());
        }
    }

    static void stopPresence() {
        boolean z = running;
        running = false;
        main.removeCallbacks(tick);
        if (!z || statsFile == null) {
            return;
        }
        io.execute(new SocialApi$$ExternalSyntheticLambda0());
    }

    private static boolean otherGame(JSONObject jSONObject) {
        String optString = jSONObject.optString("g", "");
        return (optString.isEmpty() || optString.equals("soc") || optString.equals("ns")) ? false : true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static synchronized void sendStats() {
        FileInputStream fileInputStream;
        synchronized (SocialApi.class) {
            File file = statsFile;
            if (file == null || !file.isFile() || cachedId == null) {
                return;
            }
            try {
                fileInputStream = new FileInputStream(file);
            } catch (Exception e) {
                LiveSync.log(shopDir, "stats: не отправлено — " + String.valueOf(e));
            }
            try {
                byte[] readAll = readAll(fileInputStream);
                fileInputStream.close();
                JSONObject jSONObject = new JSONObject(new String(readAll, StandardCharsets.UTF_8));
                String optString = jSONObject.optString("s", "");
                int optInt = jSONObject.optInt("n", 0);
                if (!optString.isEmpty() && (!optString.equals(sentSession) || optInt > sentSeq)) {
                    if (otherGame(jSONObject)) {
                        return;
                    }
                    jSONObject.put("id", signedId(jSONObject));
                    jSONObject.put("g", jSONObject.optString("g", "").isEmpty() ? "ns" : jSONObject.optString("g"));
                    ShopApi.Reply post = post("stats", jSONObject);
                    if (post.ok() || post.code == 400) {
                        sentSession = optString;
                        sentSeq = optInt;
                    }
                    JSONArray optJSONArray = jSONObject.optJSONArray("ev");
                    StringBuilder sb = new StringBuilder();
                    for (int i = 0; optJSONArray != null && i < optJSONArray.length(); i++) {
                        if (optJSONArray.optString(i).startsWith("v:")) {
                            sb.append(' ');
                            sb.append(optJSONArray.optString(i));
                        }
                    }
                    if (sb.length() > 0) {
                        LiveSync.log(shopDir, "stats: " + optString + "#" + optInt + " fl=" + jSONObject.optInt("fl") + String.valueOf(sb) + " → " + (post.ok() ? "принято" : "код " + post.code));
                    }
                    if (post.ok() && post.body != null && post.body.optJSONArray("legend") != null) {
                        legendPaid = post.body.optJSONArray("legend");
                    }
                }
            } catch (Throwable th) {
                try {
                    fileInputStream.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
                throw th;
            }
        }
    }

    static synchronized JSONArray sendStatsLive() {
        synchronized (SocialApi.class) {
            File file = statsFile;
            if (file == null || !file.isFile() || cachedId == null) {
                return null;
            }
            try {
                FileInputStream fileInputStream = new FileInputStream(file);
                try {
                    byte[] readAll = readAll(fileInputStream);
                    fileInputStream.close();
                    JSONObject jSONObject = new JSONObject(new String(readAll, StandardCharsets.UTF_8));
                    String optString = jSONObject.optString("s", "");
                    int optInt = jSONObject.optInt("n", 0);
                    if (!optString.isEmpty() && (!optString.equals(sentSession) || optInt > sentSeq)) {
                        if (otherGame(jSONObject)) {
                            return null;
                        }
                        jSONObject.put("id", signedId(jSONObject));
                        jSONObject.put("g", jSONObject.optString("g", "").isEmpty() ? "ns" : jSONObject.optString("g"));
                        jSONObject.put("medals", 1);
                        ShopApi.Reply post = post("stats", jSONObject);
                        if (post.ok() || post.code == 400) {
                            sentSession = optString;
                            sentSeq = optInt;
                        }
                        JSONArray optJSONArray = jSONObject.optJSONArray("ev");
                        StringBuilder sb = new StringBuilder();
                        for (int i = 0; optJSONArray != null && i < optJSONArray.length(); i++) {
                            if (optJSONArray.optString(i).startsWith("v:")) {
                                sb.append(' ');
                                sb.append(optJSONArray.optString(i));
                            }
                        }
                        if (sb.length() > 0) {
                            LiveSync.log(shopDir, "stats: " + optString + "#" + optInt + " fl=" + jSONObject.optInt("fl") + String.valueOf(sb) + " → " + (post.ok() ? "принято" : "код " + post.code));
                        }
                        if (post.ok() && post.body != null && post.body.optJSONArray("legend") != null) {
                            legendPaid = post.body.optJSONArray("legend");
                        }
                        return post.ok() ? post.body.optJSONArray("medals") : null;
                    }
                    return null;
                } catch (Throwable th) {
                    try {
                        fileInputStream.close();
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                    }
                    throw th;
                }
            } catch (Exception unused) {
                return null;
            }
        }
    }

    static synchronized JSONObject sendMp(String str, File file, boolean z) {
        ShopApi.Reply postMp;
        ShopApi.Reply postMp2;
        synchronized (SocialApi.class) {
            JSONObject jSONObject = null;
            if (file != null && str != null) {
                if (cachedId != null) {
                    File file2 = new File(file, "mp_end.json");
                    File file3 = new File(file, "mp.json");
                    JSONObject readMp = readMp(file2);
                    if (readMp != null && !mpKey(readMp).equals(sentMpEnd) && (postMp2 = postMp(str, readMp, false)) != null && (postMp2.ok() || postMp2.code == 400 || postMp2.code == 403)) {
                        sentMpEnd = mpKey(readMp);
                        if (postMp2.ok() && postMp2.body != null && postMp2.body.has("points")) {
                            jSONObject = postMp2.body;
                        }
                    }
                    JSONObject readMp2 = readMp(file3);
                    long elapsedRealtime = SystemClock.elapsedRealtime();
                    if (readMp2 != null && !mpKey(readMp2).equals(sentMpLive) && ((z || elapsedRealtime - sentMpLiveAt > 30000) && (postMp = postMp(str, readMp2, z)) != null)) {
                        sentMpLive = mpKey(readMp2);
                        sentMpLiveAt = elapsedRealtime;
                        if (z && postMp.ok() && postMp.body != null && postMp.body.has("points") && jSONObject == null) {
                            jSONObject = postMp.body;
                        }
                    }
                    return jSONObject;
                }
            }
            return null;
        }
    }

    static synchronized void resetMp(File file) {
        synchronized (SocialApi.class) {
            sentMpLive = "";
            sentMpEnd = "";
            sentMpLiveAt = 0L;
            if (file == null) {
                return;
            }
            new File(file, "mp.json").delete();
            new File(file, "mp_end.json").delete();
            new File(file, "mp_ranks.txt").delete();
        }
    }

    private static String mpKey(JSONObject jSONObject) {
        return jSONObject.optString("r") + "#" + jSONObject.optInt("n") + "#" + jSONObject.optInt("end");
    }

    /* JADX WARN: Code restructure failed: missing block: B:11:0x002f, code lost:
    
        if (r5.has("sig") == false) goto L10;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private static org.json.JSONObject readMp(java.io.File r5) {
        /*
            boolean r0 = r5.isFile()
            r1 = 0
            if (r0 != 0) goto L8
            return r1
        L8:
            java.io.FileInputStream r0 = new java.io.FileInputStream     // Catch: java.lang.Exception -> L40
            r0.<init>(r5)     // Catch: java.lang.Exception -> L40
            org.json.JSONObject r5 = new org.json.JSONObject     // Catch: java.lang.Throwable -> L36
            java.lang.String r2 = new java.lang.String     // Catch: java.lang.Throwable -> L36
            byte[] r3 = readAll(r0)     // Catch: java.lang.Throwable -> L36
            java.nio.charset.Charset r4 = java.nio.charset.StandardCharsets.UTF_8     // Catch: java.lang.Throwable -> L36
            r2.<init>(r3, r4)     // Catch: java.lang.Throwable -> L36
            r5.<init>(r2)     // Catch: java.lang.Throwable -> L36
            java.lang.String r2 = "r"
            java.lang.String r2 = r5.optString(r2)     // Catch: java.lang.Throwable -> L36
            boolean r2 = r2.isEmpty()     // Catch: java.lang.Throwable -> L36
            if (r2 != 0) goto L31
            java.lang.String r2 = "sig"
            boolean r2 = r5.has(r2)     // Catch: java.lang.Throwable -> L36
            if (r2 != 0) goto L32
        L31:
            r5 = r1
        L32:
            r0.close()     // Catch: java.lang.Exception -> L40
            return r5
        L36:
            r5 = move-exception
            r0.close()     // Catch: java.lang.Throwable -> L3b
            goto L3f
        L3b:
            r0 = move-exception
            r5.addSuppressed(r0)     // Catch: java.lang.Exception -> L40
        L3f:
            throw r5     // Catch: java.lang.Exception -> L40
        L40:
            return r1
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.ns.SocialApi.readMp(java.io.File):org.json.JSONObject");
    }

    private static ShopApi.Reply postMp(String str, JSONObject jSONObject, boolean z) {
        try {
            jSONObject.put("id", cachedId);
            jSONObject.put("room", str);
            if (z) {
                jSONObject.put("x", 1);
            }
            ShopApi.Reply post = post("mp", jSONObject);
            if (post != null && !post.ok()) {
                GameActivity.note("итоги боя: отказ " + post.code + " " + error(post) + (jSONObject.has("end") ? " (конец боя)" : ""));
            }
            return post;
        } catch (Exception unused) {
            return null;
        }
    }

    static byte[] readAll(InputStream inputStream) throws IOException {
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        byte[] bArr = new byte[8192];
        while (true) {
            int read = inputStream.read(bArr);
            if (read <= 0) {
                return byteArrayOutputStream.toByteArray();
            }
            byteArrayOutputStream.write(bArr, 0, read);
        }
    }

    private static String sha256(String str) {
        try {
            byte[] digest = MessageDigest.getInstance("SHA-256").digest(str.getBytes(StandardCharsets.UTF_8));
            StringBuilder sb = new StringBuilder();
            for (byte b : digest) {
                sb.append(String.format("%02x", Integer.valueOf(b & 255)));
            }
            return sb.toString();
        } catch (Exception e) {
            throw new RuntimeException(e);
        }
    }
}
