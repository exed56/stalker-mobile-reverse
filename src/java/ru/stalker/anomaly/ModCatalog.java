package ru.stalker.anomaly;

import android.content.Context;
import android.util.Log;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import org.json.JSONArray;
import org.json.JSONObject;
import ru.stalker.anomaly.ModDownload;

/* loaded from: classes.dex */
final class ModCatalog {
    static final String PREFIX = "c_";
    private static final String UA = "stalker-mobile-launcher";

    interface Progress {
        void at(long j, long j2);

        boolean cancelled();
    }

    ModCatalog() {
    }

    static List<ModDownload.Mod> load(Context context) {
        String str;
        ArrayList arrayList = new ArrayList();
        try {
            InputStream open = context.getAssets().open("anomaly/mods_catalog.json");
            try {
                ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
                byte[] bArr = new byte[32768];
                while (true) {
                    int read = open.read(bArr);
                    if (read <= 0) {
                        break;
                    }
                    byteArrayOutputStream.write(bArr, 0, read);
                }
                JSONArray jSONArray = new JSONArray(new String(byteArrayOutputStream.toByteArray(), StandardCharsets.UTF_8));
                for (int i = 0; i < jSONArray.length(); i++) {
                    JSONObject jSONObject = jSONArray.getJSONObject(i);
                    String lowerCase = jSONObject.optString("id").toLowerCase(Locale.ROOT);
                    String optString = jSONObject.optString("download");
                    if (lowerCase.matches("[a-z0-9_]+") && optString.startsWith("https://")) {
                        ModDownload.Mod mod = new ModDownload.Mod();
                        mod.external = true;
                        mod.id = PREFIX + lowerCase;
                        mod.title = jSONObject.optString("title", lowerCase);
                        mod.version = jSONObject.optString("version");
                        mod.authors = jSONObject.optString("author");
                        mod.tagline = jSONObject.optString("tagline");
                        mod.about = mod.tagline;
                        mod.dir = "db/mobile_mods/c_" + lowerCase;
                        mod.download = optString;
                        mod.category = jSONObject.optString("category");
                        mod.compat = jSONObject.optString("compat");
                        mod.saves = jSONObject.optString("saves");
                        mod.license = jSONObject.optString("license");
                        mod.size = Math.round(jSONObject.optDouble("size_mb", 0.0d) * 1000000.0d);
                        mod.sourceUrl = jSONObject.optString("source");
                        mod.sourceTitle = mod.sourceUrl.contains("github.com") ? "Страница мода на Гитхабе" : "Страница мода";
                        mod.coverAsset = "mc_" + lowerCase;
                        JSONArray optJSONArray = jSONObject.optJSONArray("description");
                        for (int i2 = 0; optJSONArray != null && i2 < optJSONArray.length(); i2++) {
                            mod.description.add(optJSONArray.getString(i2));
                        }
                        JSONArray optJSONArray2 = jSONObject.optJSONArray("features");
                        for (int i3 = 0; optJSONArray2 != null && i3 < optJSONArray2.length(); i3++) {
                            JSONArray optJSONArray3 = optJSONArray2.optJSONArray(i3);
                            if (optJSONArray3 != null && optJSONArray3.length() >= 2) {
                                mod.features.add(new String[]{optJSONArray3.getString(0), optJSONArray3.getString(1)});
                            }
                        }
                        JSONArray optJSONArray4 = jSONObject.optJSONArray("requires");
                        for (int i4 = 0; optJSONArray4 != null && i4 < optJSONArray4.length(); i4++) {
                            mod.requires.add(PREFIX + optJSONArray4.getString(i4).toLowerCase(Locale.ROOT));
                        }
                        JSONArray optJSONArray5 = jSONObject.optJSONArray("install_dirs");
                        for (int i5 = 0; optJSONArray5 != null && i5 < optJSONArray5.length(); i5++) {
                            mod.installDirs.add(optJSONArray5.getString(i5));
                        }
                        JSONArray optJSONArray6 = jSONObject.optJSONArray("conflicts");
                        for (int i6 = 0; optJSONArray6 != null && i6 < optJSONArray6.length(); i6++) {
                            mod.conflicts.add(PREFIX + optJSONArray6.getString(i6).toLowerCase(Locale.ROOT));
                        }
                        if (!mod.category.isEmpty()) {
                            mod.tags.add(mod.category);
                        }
                        if ("new_game".equals(mod.saves)) {
                            mod.tags.add("Новая игра");
                        }
                        mod.requirements.add("«Аномалия» 1.5.3 в лаунчере");
                        if (!mod.requires.isEmpty()) {
                            List<String> list = mod.requirements;
                            list.add("Сначала ставится: " + String.join(", ", (Iterable<? extends CharSequence>) (optJSONArray4 == null ? new ArrayList() : names(optJSONArray4))));
                        }
                        if ("new_game".equals(mod.saves)) {
                            str = "Мод меняет мир — начните новую игру, со старыми сохранениями он не заработает.";
                        } else {
                            str = "safe".equals(mod.saves) ? "Мод можно ставить и снимать посреди прохождения." : "Ставить можно посреди прохождения. Если потом удалить мод, сохранения, сделанные с ним, могут не загрузиться.";
                        }
                        mod.warning = str;
                        arrayList.add(mod);
                    }
                }
                if (open != null) {
                    open.close();
                    return arrayList;
                }
            } finally {
            }
        } catch (Exception e) {
            Log.w("ModCatalog", "каталог: " + String.valueOf(e));
        }
        return arrayList;
    }

    private static List<String> names(JSONArray jSONArray) {
        ArrayList arrayList = new ArrayList();
        for (int i = 0; i < jSONArray.length(); i++) {
            arrayList.add(jSONArray.optString(i));
        }
        return arrayList;
    }

    static boolean browserOnly(ModDownload.Mod mod) {
        return mod.download != null && mod.download.contains("moddb.com/");
    }

    static File download(String str, File file, Progress progress) throws IOException {
        file.getParentFile().mkdirs();
        for (int i = 0; i < 8; i++) {
            HttpURLConnection open = Channel.open(str);
            open.setInstanceFollowRedirects(false);
            open.setConnectTimeout(20000);
            open.setReadTimeout(60000);
            open.setRequestProperty("User-Agent", UA);
            int responseCode = open.getResponseCode();
            int i2 = responseCode / 100;
            if (i2 == 3) {
                String headerField = open.getHeaderField("Location");
                if (headerField == null) {
                    throw new IOException("сервер не сказал, куда идти");
                }
                URL url = new URL(new URL(str), headerField);
                if (!"https".equals(url.getProtocol())) {
                    throw new IOException("небезопасная ссылка");
                }
                str = url.toString();
            } else {
                if (i2 != 2) {
                    throw new IOException("сервер ответил " + responseCode);
                }
                long contentLengthLong = open.getContentLengthLong();
                File file2 = new File(file.getPath() + ".part");
                try {
                    InputStream inputStream = open.getInputStream();
                    try {
                        FileOutputStream fileOutputStream = new FileOutputStream(file2);
                        try {
                            byte[] bArr = new byte[65536];
                            long j = 0;
                            while (true) {
                                int read = inputStream.read(bArr);
                                if (read > 0) {
                                    if (progress.cancelled()) {
                                        throw new IOException("отменено");
                                    }
                                    fileOutputStream.write(bArr, 0, read);
                                    j += read;
                                    progress.at(j, contentLengthLong);
                                } else {
                                    fileOutputStream.close();
                                    if (inputStream != null) {
                                        inputStream.close();
                                    }
                                    open.disconnect();
                                    if (file2.renameTo(file)) {
                                        return file;
                                    }
                                    throw new IOException("не удалось сохранить архив");
                                }
                            }
                        } finally {
                        }
                    } finally {
                    }
                } finally {
                    open.disconnect();
                }
            }
        }
        throw new IOException("слишком много переадресаций");
    }
}
