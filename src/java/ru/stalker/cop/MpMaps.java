package ru.stalker.cop;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.util.ArrayList;
import java.util.Collection;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.atomic.AtomicBoolean;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;
import ru.stalker.cop.GameDownload;
import ru.stalker.cop.ModDownload;

/* loaded from: classes.dex */
final class MpMaps {
    static final String BASE = "https://stalker-mobile.ru/files/mp/cop/";
    static final String ID = "mp";
    private static volatile Map<String, ModDownload.FileEntry> cache;

    MpMaps() {
    }

    static String base(File file) {
        if (file != null && ShopApi.devDevice()) {
            File file2 = new File(file, "mp_base");
            if (file2.isFile()) {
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

    /* JADX INFO: Access modifiers changed from: package-private */
    public static Map<String, ModDownload.FileEntry> fetch(File file) throws IOException {
        Map<String, ModDownload.FileEntry> map = cache;
        if (map != null) {
            return map;
        }
        HttpURLConnection open = Channel.open(base(file) + "manifest.json");
        open.setConnectTimeout(15000);
        open.setReadTimeout(30000);
        open.setRequestProperty("User-Agent", "StalkerMobile-cop");
        try {
            try {
                int responseCode = open.getResponseCode();
                if (responseCode / 100 != 2) {
                    throw new IOException("сервер ответил " + responseCode);
                }
                JSONArray optJSONArray = new JSONObject(new String(readAll(open.getInputStream()), StandardCharsets.UTF_8)).optJSONArray("maps");
                LinkedHashMap linkedHashMap = new LinkedHashMap();
                for (int i = 0; optJSONArray != null && i < optJSONArray.length(); i++) {
                    JSONObject jSONObject = optJSONArray.getJSONObject(i);
                    ModDownload.FileEntry fileEntry = new ModDownload.FileEntry();
                    String string = jSONObject.getString("map");
                    fileEntry.name = jSONObject.getString("name");
                    fileEntry.path = jSONObject.getString("path");
                    fileEntry.size = jSONObject.getLong("size");
                    fileEntry.gz = jSONObject.getLong("gz");
                    fileEntry.crc = jSONObject.optString("crc");
                    if (string.matches("mp_[a-z0-9_]+")) {
                        if (fileEntry.name.equals(string + ".db") && fileEntry.path.matches("[A-Za-z0-9_.\\-]+\\.gz")) {
                            linkedHashMap.put(string, fileEntry);
                        }
                    }
                }
                cache = linkedHashMap;
                return linkedHashMap;
            } catch (JSONException unused) {
                throw new IOException("неверный список сетевых карт");
            }
        } finally {
            open.disconnect();
        }
    }

    static Map<String, ModDownload.FileEntry> cached() {
        return cache;
    }

    static List<String> missing(File file, Collection<String> collection) {
        ArrayList arrayList = new ArrayList();
        for (String str : collection) {
            if (!GameFiles.dmMapExists(file, str)) {
                arrayList.add(str);
            }
        }
        return arrayList;
    }

    static long bytes(Collection<String> collection) {
        Map<String, ModDownload.FileEntry> map = cache;
        if (map == null) {
            return -1L;
        }
        Iterator<String> it = collection.iterator();
        long j = 0;
        while (it.hasNext()) {
            ModDownload.FileEntry fileEntry = map.get(it.next());
            if (fileEntry != null) {
                j += fileEntry.gz;
            }
        }
        return j;
    }

    static String size(long j) {
        if (j >= 1000000000) {
            return ModDownload.gb(j) + " ГБ";
        }
        return Math.max(1L, Math.round(j / 1000000.0d)) + " МБ";
    }

    static ModDownload job(File file, List<String> list, GameDownload.Listener listener, AtomicBoolean atomicBoolean) throws IOException {
        Map<String, ModDownload.FileEntry> fetch = fetch(file);
        ModDownload.Mod mod = new ModDownload.Mod();
        mod.id = ID;
        mod.title = "Сетевые карты";
        mod.version = "1";
        mod.dir = ID;
        mod.base = base(file);
        ModDownload.Part part = new ModDownload.Part();
        part.id = "maps";
        part.title = mod.title;
        part.def = true;
        part.required = true;
        for (String str : list) {
            ModDownload.FileEntry fileEntry = fetch.get(str);
            if (fileEntry == null) {
                throw new GameDownload.Fatal("На сервере нет карты «" + GameFiles.dmMapName(str) + "».");
            }
            part.files.add(fileEntry);
        }
        mod.parts.add(part);
        return new ModDownload(file, mod, new HashSet(), listener, atomicBoolean);
    }

    private static byte[] readAll(InputStream inputStream) throws IOException {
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
            byte[] byteArray = byteArrayOutputStream.toByteArray();
            if (inputStream != null) {
                inputStream.close();
            }
            return byteArray;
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
}
