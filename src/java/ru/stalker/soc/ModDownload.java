package ru.stalker.soc;

import android.os.StatFs;
import java.io.BufferedInputStream;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.InterruptedIOException;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Set;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.zip.CRC32;
import java.util.zip.GZIPInputStream;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;
import ru.stalker.hub.P2p;
import ru.stalker.hub.TorrentDownload;
import ru.stalker.soc.GameDownload;

/* loaded from: classes2.dex */
final class ModDownload {
    static final String MANIFEST = "https://stalker-mobile.ru/files/mods/manifest.json";
    static final String MARKER = ".mod.json";
    private static final int MAX_RETRIES = 40;
    private volatile HttpURLConnection active;
    private final Set<String> crcCache = new HashSet();
    private final File gameDir;
    private long lastReport;
    private final Mod mod;
    private final Set<String> parts;
    private final AtomicBoolean stop;
    private final GameDownload.Listener ui;

    static final class Part {
        String about;
        boolean def;
        final List<FileEntry> files = new ArrayList();
        String id;
        boolean required;
        String title;

        Part() {
        }
    }

    static final class Shot {
        boolean art;
        String caption;
        String url;

        Shot() {
        }
    }

    static final class FileEntry {
        String crc;
        long gz;
        String name;
        String path;
        long size;
        String sha256 = "";
        String subdir = "";

        FileEntry() {
        }
    }

    static final class Mod {
        String about;
        String base;
        String cover;
        String dir;
        String id;
        long size;
        String title;
        String version;
        final List<Part> parts = new ArrayList();
        String tagline = "";
        String authors = "";
        String port = "";
        String sourceTitle = "";
        String sourceUrl = "";
        String kind = "";
        final List<String> description = new ArrayList();
        final List<String> tags = new ArrayList();
        final List<String> requirements = new ArrayList();
        final List<String[]> features = new ArrayList();
        final List<Shot> gallery = new ArrayList();

        Mod() {
        }

        Part part(String str) {
            for (Part part : this.parts) {
                if (part.id.equals(str)) {
                    return part;
                }
            }
            return null;
        }
    }

    static final class Installed {
        boolean manual;
        String version;
        final Set<String> parts = new HashSet();
        boolean complete = true;

        Installed() {
        }
    }

    static String manifestUrl(File file) {
        if (file != null && ShopApi.devDevice()) {
            File file2 = new File(file, "mods_base");
            if (file2.isFile()) {
                try {
                    String trim = new String(Files.readAllBytes(file2.toPath()), StandardCharsets.UTF_8).trim();
                    String host = trim.startsWith("http") ? new URL(trim).getHost() : "";
                    if (host.equals("127.0.0.1") || host.equals("localhost") || host.equals("10.0.2.2")) {
                        if (!trim.endsWith("/")) {
                            trim = trim + "/";
                        }
                        return trim + "manifest.json";
                    }
                    return MANIFEST;
                } catch (IOException unused) {
                    return MANIFEST;
                }
            }
            return MANIFEST;
        }
        return MANIFEST;
    }

    private static String media(String str, String str2) {
        if (str2 == null || str2.isEmpty() || str2.contains("..") || !str2.matches("[A-Za-z0-9_./\\-]+\\.(jpg|jpeg|png|webp)")) {
            return null;
        }
        return str + str2;
    }

    private static void strings(JSONArray jSONArray, List<String> list) {
        for (int i = 0; jSONArray != null && i < jSONArray.length(); i++) {
            String optString = jSONArray.optString(i);
            if (!optString.isEmpty()) {
                list.add(optString);
            }
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Removed duplicated region for block: B:124:0x0326  */
    /* JADX WARN: Removed duplicated region for block: B:129:0x030c  */
    /* JADX WARN: Removed duplicated region for block: B:37:0x00c1 A[Catch: all -> 0x0310, JSONException -> 0x0316, TryCatch #10 {JSONException -> 0x0316, all -> 0x0310, blocks: (B:35:0x00a1, B:37:0x00c1, B:39:0x00c7, B:44:0x00e5, B:47:0x011b), top: B:34:0x00a1 }] */
    /* JADX WARN: Type inference failed for: r9v0 */
    /* JADX WARN: Type inference failed for: r9v1 */
    /* JADX WARN: Type inference failed for: r9v2 */
    /* JADX WARN: Type inference failed for: r9v28 */
    /* JADX WARN: Type inference failed for: r9v3 */
    /* JADX WARN: Type inference failed for: r9v4, types: [java.net.HttpURLConnection] */
    /* JADX WARN: Type inference failed for: r9v5 */
    /* JADX WARN: Type inference failed for: r9v6 */
    /* JADX WARN: Type inference failed for: r9v7 */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    static java.util.List<ru.stalker.soc.ModDownload.Mod> fetch(java.io.File r21) throws java.io.IOException {
        /*
            Method dump skipped, instructions count: 810
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.soc.ModDownload.fetch(java.io.File):java.util.List");
    }

    static File modDir(File file, Mod mod) {
        File findDirIgnoreCase = GameFiles.findDirIgnoreCase(file, mod.dir);
        return findDirIgnoreCase != null ? findDirIgnoreCase : new File(file, mod.dir);
    }

    static Installed installed(File file, String str) {
        File findDirIgnoreCase = GameFiles.findDirIgnoreCase(file, str);
        if (findDirIgnoreCase == null) {
            return null;
        }
        File file2 = new File(findDirIgnoreCase, MARKER);
        if (file2.isFile()) {
            try {
                JSONObject jSONObject = new JSONObject(new String(Files.readAllBytes(file2.toPath()), StandardCharsets.UTF_8));
                Installed installed = new Installed();
                installed.version = jSONObject.optString("version");
                installed.complete = jSONObject.optBoolean("complete", true);
                JSONArray optJSONArray = jSONObject.optJSONArray("parts");
                int i = 0;
                while (optJSONArray != null) {
                    if (i >= optJSONArray.length()) {
                        break;
                    }
                    installed.parts.add(optJSONArray.getString(i));
                    i++;
                }
                return installed;
            } catch (Exception unused) {
            }
        }
        if (!"foto".equalsIgnoreCase(str) || GameFiles.fotoStatus(file) == 0) {
            return null;
        }
        Installed installed2 = new Installed();
        installed2.manual = true;
        return installed2;
    }

    static long bytesToGet(File file, Mod mod, Set<String> set) {
        File modDir = modDir(file, mod);
        long j = 0;
        for (Part part : mod.parts) {
            if (set.contains(part.id)) {
                for (FileEntry fileEntry : part.files) {
                    if (!ready(modDir, fileEntry)) {
                        j += fileEntry.gz;
                    }
                }
            }
        }
        return j;
    }

    private static File home(File file, FileEntry fileEntry) {
        return fileEntry.subdir.isEmpty() ? file : new File(file, fileEntry.subdir);
    }

    private static boolean ready(File file, FileEntry fileEntry) {
        File file2 = new File(home(file, fileEntry), fileEntry.name);
        return file2.isFile() && file2.length() == fileEntry.size;
    }

    static boolean remove(File file, String str) {
        File findDirIgnoreCase = GameFiles.findDirIgnoreCase(file, str);
        return findDirIgnoreCase == null || removeTree(findDirIgnoreCase);
    }

    private static boolean removeTree(File file) {
        boolean z;
        int i;
        File[] listFiles = file.listFiles();
        if (listFiles != null) {
            z = true;
            for (File file2 : listFiles) {
                if (file2.isDirectory()) {
                    i = removeTree(file2) ? i + 1 : 0;
                    z = false;
                } else {
                    if (file2.delete()) {
                    }
                    z = false;
                }
            }
        } else {
            z = true;
        }
        return file.delete() && z;
    }

    ModDownload(File file, Mod mod, Set<String> set, GameDownload.Listener listener, AtomicBoolean atomicBoolean) {
        this.gameDir = file;
        this.mod = mod;
        this.parts = set;
        this.ui = listener;
        this.stop = atomicBoolean;
    }

    void abort() {
        this.stop.set(true);
        HttpURLConnection httpURLConnection = this.active;
        if (httpURLConnection != null) {
            httpURLConnection.disconnect();
        }
    }

    void run() throws IOException {
        ModDownload modDownload = this;
        File modDir = modDir(modDownload.gameDir, modDownload.mod);
        if (!modDir.isDirectory() && !modDir.mkdirs()) {
            throw new GameDownload.Fatal("Не удалось создать папку " + String.valueOf(modDir));
        }
        HashSet hashSet = new HashSet();
        HashSet hashSet2 = new HashSet();
        ArrayList<FileEntry> arrayList = new ArrayList();
        long j = 0;
        for (Part part : modDownload.mod.parts) {
            for (FileEntry fileEntry : part.files) {
                hashSet2.add(fileEntry.name.toLowerCase(Locale.ROOT));
                if (part.required || modDownload.parts.contains(part.id)) {
                    hashSet.add(fileEntry.name.toLowerCase(Locale.ROOT));
                    if (!ready(modDir, fileEntry) || !modDownload.crcOk(modDir, fileEntry)) {
                        arrayList.add(fileEntry);
                        j += fileEntry.gz;
                    }
                }
            }
        }
        HashSet hashSet3 = new HashSet();
        hashSet3.add(modDir);
        Iterator<Part> it = modDownload.mod.parts.iterator();
        while (it.hasNext()) {
            Iterator<FileEntry> it2 = it.next().files.iterator();
            while (it2.hasNext()) {
                hashSet3.add(home(modDir, it2.next()));
            }
        }
        Iterator it3 = hashSet3.iterator();
        while (true) {
            if (!it3.hasNext()) {
                break;
            }
            File[] listFiles = ((File) it3.next()).listFiles();
            if (listFiles != null) {
                for (File file : listFiles) {
                    String lowerCase = file.getName().toLowerCase(Locale.ROOT);
                    if (file.isFile() && hashSet2.contains(lowerCase) && !hashSet.contains(lowerCase)) {
                        file.delete();
                    }
                }
            }
        }
        long j2 = 0;
        long j3 = 0;
        for (FileEntry fileEntry2 : arrayList) {
            j2 += fileEntry2.size;
            j3 = Math.max(j3, fileEntry2.gz);
        }
        long availableBytes = new StatFs(modDir.getAbsolutePath()).getAvailableBytes();
        long j4 = j2 + j3;
        if (j4 > availableBytes) {
            throw new GameDownload.Fatal("Не хватает места: нужно " + gb(j4) + " ГБ, свободно " + gb(availableBytes) + " ГБ.");
        }
        modDownload.writeMarker(modDir, false);
        long j5 = j;
        for (Part part2 : modDownload.mod.parts) {
            if (part2.required || modDownload.parts.contains(part2.id)) {
                Iterator<FileEntry> it4 = part2.files.iterator();
                boolean z = false;
                while (it4.hasNext()) {
                    if (arrayList.contains(it4.next())) {
                        z = true;
                    }
                }
                if (z) {
                    final String str = part2.title;
                    try {
                        if (P2p.modPart(modDownload.mod.id, modDownload.mod.version, part2.id, modDir.getParentFile(), new TorrentDownload.Listener() { // from class: ru.stalker.soc.ModDownload.1
                            @Override // ru.stalker.hub.TorrentDownload.Listener
                            public void onStatus(String str2) {
                            }

                            @Override // ru.stalker.hub.TorrentDownload.Listener
                            public void onProgress(TorrentDownload.Progress progress) {
                                ModDownload.this.ui.onProgress(str + " · от игроков: " + progress.peers, progress.done, progress.total);
                            }
                        }, modDownload.stop)) {
                            for (FileEntry fileEntry3 : part2.files) {
                                if (arrayList.remove(fileEntry3)) {
                                    j5 -= fileEntry3.gz;
                                }
                            }
                        }
                    } catch (InterruptedIOException unused) {
                        throw new GameDownload.Cancelled();
                    }
                } else {
                    continue;
                }
            }
        }
        long j6 = 0;
        for (FileEntry fileEntry4 : arrayList) {
            modDownload.check();
            modDownload.fetchOne(modDir, fileEntry4, j6, j5);
            long j7 = j5;
            long j8 = j6 + fileEntry4.gz;
            modDownload = this;
            modDownload.progress(fileEntry4.name, j8, j7);
            modDir = modDir;
            j5 = j7;
            j6 = j8;
        }
        modDownload.writeMarker(modDir, true);
    }

    private void fetchOne(File file, FileEntry fileEntry, long j, long j2) throws IOException {
        ModDownload modDownload;
        File home = home(file, fileEntry);
        if (!home.isDirectory() && !home.mkdirs()) {
            throw new GameDownload.Fatal("Не удалось создать папку " + String.valueOf(home));
        }
        File file2 = new File(home, ".download_" + fileEntry.name + ".gz");
        int i = 0;
        while (true) {
            check();
            try {
                if (file2.length() == fileEntry.gz) {
                    modDownload = this;
                    break;
                }
                modDownload = this;
                try {
                    modDownload.downloadGz(fileEntry, file2, j, j2);
                    break;
                } catch (GameDownload.Cancelled e) {
                    throw e;
                } catch (GameDownload.Fatal e2) {
                    throw e2;
                } catch (IOException e3) {
                    e = e3;
                    if (e.getMessage() != null && e.getMessage().contains("ENOSPC")) {
                        throw new GameDownload.Fatal("На телефоне закончилось место.");
                    }
                    i++;
                    if (i > MAX_RETRIES) {
                        throw e;
                    }
                    modDownload.ui.onStatus("Связь оборвалась, повтор через несколько секунд…");
                    modDownload.sleep(Math.min(30, (i * 2) + 2) * 1000);
                }
            } catch (GameDownload.Cancelled e4) {
                e = e4;
                throw e;
            } catch (GameDownload.Fatal e5) {
                e = e5;
                throw e;
            } catch (IOException e6) {
                e = e6;
                modDownload = this;
            }
            modDownload.ui.onStatus("Связь оборвалась, повтор через несколько секунд…");
            modDownload.sleep(Math.min(30, (i * 2) + 2) * 1000);
        }
        modDownload.ui.onStatus("Распаковка " + fileEntry.name);
        File file3 = new File(home, ".download_" + fileEntry.name + ".part");
        CRC32 crc32 = new CRC32();
        MessageDigest sha256 = sha256();
        byte[] bArr = new byte[262144];
        try {
            GZIPInputStream gZIPInputStream = new GZIPInputStream(new BufferedInputStream(new FileInputStream(file2), 262144), 65536);
            try {
                FileOutputStream fileOutputStream = new FileOutputStream(file3);
                long j3 = 0;
                while (true) {
                    try {
                        int read = gZIPInputStream.read(bArr);
                        if (read <= 0) {
                            break;
                        }
                        fileOutputStream.write(bArr, 0, read);
                        crc32.update(bArr, 0, read);
                        sha256.update(bArr, 0, read);
                        j3 += read;
                        modDownload.check();
                    } finally {
                    }
                }
                fileOutputStream.close();
                gZIPInputStream.close();
                String format = String.format(Locale.ROOT, "%08x", Long.valueOf(crc32.getValue()));
                if (j3 != fileEntry.size || ((!fileEntry.crc.isEmpty() && !fileEntry.crc.equalsIgnoreCase(format)) || (!fileEntry.sha256.isEmpty() && !fileEntry.sha256.equalsIgnoreCase(hex(sha256.digest()))))) {
                    file2.delete();
                    file3.delete();
                    throw new IOException("архив " + fileEntry.name + " не сошёлся по проверке, будет скачан заново");
                }
                File file4 = new File(home, fileEntry.name);
                if (file4.exists() && !file4.delete()) {
                    throw new GameDownload.Fatal("Не удалось заменить " + String.valueOf(file4));
                }
                if (!file3.renameTo(file4)) {
                    throw new GameDownload.Fatal("Не удалось сохранить " + String.valueOf(file4));
                }
                file2.delete();
                modDownload.crcCache.add(fileEntry.name + ":" + fileEntry.size + ":" + fileEntry.crc);
            } finally {
            }
        } catch (GameDownload.Cancelled e7) {
            file3.delete();
            throw e7;
        } catch (IOException e8) {
            file2.delete();
            file3.delete();
            throw new IOException("архив " + fileEntry.name + " повреждён, будет скачан заново", e8);
        }
    }

    private void downloadGz(FileEntry fileEntry, File file, long j, long j2) throws IOException {
        String str;
        long length = file.length();
        long j3 = 0;
        if (length > fileEntry.gz) {
            file.delete();
            length = 0;
        }
        String str2 = this.mod.base + fileEntry.path;
        if (length > 0) {
            str = "bytes=" + length + "-";
        } else {
            str = null;
        }
        HttpURLConnection open = open(str2, str);
        this.active = open;
        try {
            int responseCode = open.getResponseCode();
            if (responseCode == 404) {
                throw new GameDownload.Fatal("На сервере нет файла " + fileEntry.name + ". Обновите список модов.");
            }
            if (responseCode / 100 != 2) {
                throw new IOException("сервер ответил " + responseCode);
            }
            boolean z = length > 0 && responseCode == 206;
            if (z) {
                j3 = length;
            }
            byte[] bArr = new byte[262144];
            InputStream inputStream = open.getInputStream();
            try {
                FileOutputStream fileOutputStream = new FileOutputStream(file, z);
                while (true) {
                    try {
                        int read = inputStream.read(bArr);
                        if (read <= 0) {
                            break;
                        }
                        fileOutputStream.write(bArr, 0, read);
                        j3 += read;
                        progress(fileEntry.name, j + j3, j2);
                        check();
                    } finally {
                    }
                }
                fileOutputStream.close();
                if (inputStream != null) {
                    inputStream.close();
                }
                this.active = null;
                open.disconnect();
                if (j3 == fileEntry.gz) {
                    return;
                }
                throw new IOException("файл оборвался на " + j3 + " из " + fileEntry.gz + " байт");
            } finally {
            }
        } catch (Throwable th) {
            this.active = null;
            open.disconnect();
            throw th;
        }
    }

    private boolean crcOk(File file, FileEntry fileEntry) throws GameDownload.Cancelled {
        boolean z = true;
        if (!fileEntry.crc.isEmpty()) {
            if (this.crcCache.contains(fileEntry.name + ":" + fileEntry.size + ":" + fileEntry.crc) || markerHas(file, fileEntry)) {
                return true;
            }
            this.ui.onStatus("Проверка " + fileEntry.name);
            CRC32 crc32 = new CRC32();
            MessageDigest sha256 = sha256();
            byte[] bArr = new byte[262144];
            try {
                FileInputStream fileInputStream = new FileInputStream(new File(home(file, fileEntry), fileEntry.name));
                while (true) {
                    try {
                        int read = fileInputStream.read(bArr);
                        if (read <= 0) {
                            break;
                        }
                        crc32.update(bArr, 0, read);
                        sha256.update(bArr, 0, read);
                        check();
                    } catch (Throwable th) {
                        try {
                            fileInputStream.close();
                        } catch (Throwable th2) {
                            th.addSuppressed(th2);
                        }
                        throw th;
                    }
                }
                fileInputStream.close();
                if (!fileEntry.crc.equalsIgnoreCase(String.format(Locale.ROOT, "%08x", Long.valueOf(crc32.getValue()))) || (!fileEntry.sha256.isEmpty() && !fileEntry.sha256.equalsIgnoreCase(hex(sha256.digest())))) {
                    z = false;
                }
                if (z) {
                    this.crcCache.add(fileEntry.name + ":" + fileEntry.size + ":" + fileEntry.crc);
                }
                return z;
            } catch (GameDownload.Cancelled e) {
                throw e;
            } catch (IOException unused) {
                return false;
            }
        }
        return true;
    }

    private static boolean markerHas(File file, FileEntry fileEntry) {
        JSONObject optJSONObject;
        File file2 = new File(file, MARKER);
        if (!file2.isFile()) {
            return false;
        }
        try {
            JSONObject jSONObject = new JSONObject(new String(Files.readAllBytes(file2.toPath()), StandardCharsets.UTF_8));
            if (jSONObject.optBoolean("complete") && (optJSONObject = jSONObject.optJSONObject("files")) != null) {
                if (fileEntry.crc.equalsIgnoreCase(optJSONObject.optString(fileEntry.name))) {
                    return true;
                }
            }
        } catch (Exception unused) {
        }
        return false;
    }

    private void writeMarker(File file, boolean z) throws IOException {
        try {
            JSONObject jSONObject = new JSONObject();
            jSONObject.put("id", this.mod.id);
            jSONObject.put("version", this.mod.version);
            jSONObject.put("complete", z);
            JSONArray jSONArray = new JSONArray();
            JSONObject jSONObject2 = new JSONObject();
            for (Part part : this.mod.parts) {
                if (part.required || this.parts.contains(part.id)) {
                    jSONArray.put(part.id);
                    if (z) {
                        for (FileEntry fileEntry : part.files) {
                            jSONObject2.put(fileEntry.name, fileEntry.crc);
                        }
                    }
                }
            }
            jSONObject.put("parts", jSONArray);
            jSONObject.put("files", jSONObject2);
            FileOutputStream fileOutputStream = new FileOutputStream(new File(file, MARKER));
            try {
                fileOutputStream.write(jSONObject.toString(1).getBytes(StandardCharsets.UTF_8));
                fileOutputStream.close();
            } finally {
            }
        } catch (JSONException e) {
            throw new IOException(e);
        }
    }

    private void progress(String str, long j, long j2) {
        long currentTimeMillis = System.currentTimeMillis();
        if (currentTimeMillis - this.lastReport >= 250 || j >= j2) {
            this.lastReport = currentTimeMillis;
            this.ui.onProgress(str, j, j2);
        }
    }

    private void check() throws GameDownload.Cancelled {
        if (this.stop.get()) {
            throw new GameDownload.Cancelled();
        }
    }

    private void sleep(long j) throws GameDownload.Cancelled {
        long currentTimeMillis = System.currentTimeMillis() + j;
        while (System.currentTimeMillis() < currentTimeMillis) {
            check();
            try {
                Thread.sleep(200L);
            } catch (InterruptedException unused) {
                throw new GameDownload.Cancelled();
            }
        }
    }

    private static HttpURLConnection open(String str, String str2) throws IOException {
        HttpURLConnection open = Channel.open(str);
        open.setConnectTimeout(15000);
        open.setReadTimeout(30000);
        open.setRequestProperty("User-Agent", "StalkerMobile-soc");
        open.setRequestProperty("Accept-Encoding", "identity");
        if (str2 != null) {
            open.setRequestProperty("Range", str2);
        }
        return open;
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

    private static MessageDigest sha256() {
        try {
            return MessageDigest.getInstance("SHA-256");
        } catch (NoSuchAlgorithmException e) {
            throw new IllegalStateException(e);
        }
    }

    private static String hex(byte[] bArr) {
        StringBuilder sb = new StringBuilder(bArr.length * 2);
        for (byte b : bArr) {
            sb.append(String.format(Locale.ROOT, "%02x", Integer.valueOf(b & 255)));
        }
        return sb.toString();
    }

    static String gb(long j) {
        return String.format(Locale.ROOT, "%.2f", Double.valueOf(j / 1.0E9d)).replace('.', ',');
    }
}
