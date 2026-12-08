package ru.stalker.ts;

import android.content.Context;
import android.os.Build;
import android.provider.Settings;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.ConnectException;
import java.net.HttpURLConnection;
import java.net.NoRouteToHostException;
import java.net.SocketTimeoutException;
import java.net.URL;
import java.net.UnknownHostException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.security.MessageDigest;
import org.json.JSONException;
import org.json.JSONObject;

/* loaded from: classes2.dex */
final class ShopApi {
    static final String BASE = "https://stalker-mobile.ru/api/shop/";
    static final String GAME = "cop";
    static final int PAY_VERSION = 2;
    static final String SHOP_GAME = "ts";
    private static String cachedKey;
    private static String cachedWallet;
    private static String oldKey;
    private static String oldWallet;
    private static String walletSeed;

    static String game(File file) {
        File parentFile = file == null ? null : file.getParentFile();
        File parentFile2 = parentFile != null ? parentFile.getParentFile() : null;
        return (parentFile2 == null || !"openxray_coc".equals(parentFile2.getName())) ? SHOP_GAME : "coc";
    }

    private ShopApi() {
    }

    static final class Reply {
        final JSONObject body;
        final int code;

        Reply(int i, JSONObject jSONObject) {
            this.code = i;
            this.body = jSONObject;
        }

        boolean ok() {
            int i = this.code;
            return i >= 200 && i < 300;
        }
    }

    static synchronized String wallet(Context context) {
        String str;
        String str2;
        synchronized (ShopApi.class) {
            String seed = SocialApi.seed(context);
            String str3 = null;
            if (!seed.equals(walletSeed)) {
                walletSeed = seed;
                cachedWallet = null;
            }
            String str4 = cachedWallet;
            if (str4 != null) {
                return str4;
            }
            String string = Settings.Secure.getString(context.getContentResolver(), "android_id");
            if (string == null || string.isEmpty() || string.equals("9774d56d682e549c")) {
                string = CrashReporter.installId(context.getSharedPreferences("launcher_ts", 4));
            }
            if (seed.isEmpty()) {
                str = string;
            } else {
                str = string + "#" + seed;
            }
            cachedWallet = sha256("stalker-shop:" + str).substring(0, 40);
            cachedKey = sha256("stalker-shop-key:" + str);
            if (seed.isEmpty()) {
                str2 = sha256("stalker-shop-cop:" + string).substring(0, 40);
            } else {
                str2 = null;
            }
            oldWallet = str2;
            if (seed.isEmpty()) {
                str3 = sha256("stalker-shop-key-cop:" + string);
            }
            oldKey = str3;
            return cachedWallet;
        }
    }

    static synchronized String key() {
        String str;
        synchronized (ShopApi.class) {
            str = cachedKey;
        }
        return str;
    }

    static boolean devDevice() {
        String str = Build.HARDWARE == null ? "" : Build.HARDWARE;
        return str.equals("ranchu") || str.equals("goldfish");
    }

    static String base(File file) {
        if (file != null && devDevice()) {
            File file2 = new File(file, "api_base");
            if (file2.isFile() && System.currentTimeMillis() - file2.lastModified() < 43200000) {
                try {
                    String trim = new String(Files.readAllBytes(file2.toPath()), StandardCharsets.UTF_8).trim();
                    String host = trim.startsWith("http") ? new URL(trim).getHost() : "";
                    if (host.equals("127.0.0.1") || host.equals("localhost") || host.equals("10.0.2.2")) {
                        if (trim.endsWith("/")) {
                            return trim;
                        }
                        return trim + "/";
                    }
                    return BASE;
                } catch (IOException unused) {
                    return BASE;
                }
            }
            return BASE;
        }
        return BASE;
    }

    static Reply get(File file, String str) throws IOException {
        String str2;
        String str3;
        synchronized (ShopApi.class) {
            str2 = oldWallet;
        }
        if (!str.startsWith("wallet?") || str2 == null) {
            str3 = "";
        } else {
            str3 = "&old=" + str2;
        }
        return call(base(file) + str + (str.indexOf(63) >= 0 ? "&" : "?") + "g=" + game(file) + str3, null);
    }

    static Reply post(File file, String str, JSONObject jSONObject) throws IOException {
        try {
            jSONObject.put("g", game(file));
        } catch (JSONException unused) {
        }
        return call(base(file) + str, jSONObject);
    }

    private static Reply call(String str, JSONObject jSONObject) throws IOException {
        try {
            return call1(str, jSONObject);
        } catch (IOException e) {
            boolean z = (e instanceof UnknownHostException) || (e instanceof ConnectException) || (e instanceof NoRouteToHostException) || ((e instanceof SocketTimeoutException) && String.valueOf(e.getMessage()).toLowerCase().contains("connect"));
            if (jSONObject != null && !z) {
                throw e;
            }
            try {
                Thread.sleep(1200L);
                return call1(str, jSONObject);
            } catch (InterruptedException unused) {
                Thread.currentThread().interrupt();
                throw e;
            }
        }
    }

    private static Reply call1(String str, JSONObject jSONObject) throws IOException {
        String str2;
        String str3;
        JSONObject jSONObject2;
        HttpURLConnection open = Channel.open(str);
        try {
            open.setConnectTimeout(8000);
            open.setReadTimeout(20000);
            open.setRequestProperty("Accept", "application/json");
            synchronized (ShopApi.class) {
                str2 = cachedKey;
                str3 = oldKey;
            }
            if (str2 != null) {
                open.setRequestProperty("X-Shop-Key", str2);
            }
            if (str3 != null && str.contains("/wallet?")) {
                open.setRequestProperty("X-Shop-Key-Old", str3);
            }
            if (jSONObject != null) {
                open.setRequestMethod("POST");
                open.setDoOutput(true);
                open.setRequestProperty("Content-Type", "application/json; charset=utf-8");
                OutputStream outputStream = open.getOutputStream();
                try {
                    outputStream.write(jSONObject.toString().getBytes(StandardCharsets.UTF_8));
                    if (outputStream != null) {
                        outputStream.close();
                    }
                } finally {
                }
            }
            int responseCode = open.getResponseCode();
            InputStream errorStream = responseCode >= 400 ? open.getErrorStream() : open.getInputStream();
            String str4 = "";
            if (errorStream != null) {
                try {
                    ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
                    byte[] bArr = new byte[8192];
                    while (true) {
                        int read = errorStream.read(bArr);
                        if (read <= 0) {
                            break;
                        }
                        byteArrayOutputStream.write(bArr, 0, read);
                    }
                    str4 = byteArrayOutputStream.toString("UTF-8");
                    if (errorStream != null) {
                        errorStream.close();
                    }
                } finally {
                }
            }
            try {
                jSONObject2 = str4.isEmpty() ? new JSONObject() : new JSONObject(str4);
            } catch (Exception unused) {
                jSONObject2 = new JSONObject();
            }
            if (responseCode >= 500 && responseCode != 502 && responseCode != 503) {
                throw new IOException("сервер ответил " + responseCode);
            }
            return new Reply(responseCode, jSONObject2);
        } finally {
            open.disconnect();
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
