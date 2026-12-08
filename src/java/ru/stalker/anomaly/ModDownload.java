package ru.stalker.anomaly;

import android.os.StatFs;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Locale;
import java.util.Set;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.zip.CRC32;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;
import ru.stalker.anomaly.GameDownload;

/* loaded from: classes.dex */
final class ModDownload {
    static final String DEFAULT_WARNING = "Сохранения, сделанные с этим модом, после его удаления не загрузятся — как и на ПК. Удалить мод можно в любой момент, но играть дальше придётся с более ранних сохранений или начать заново.";
    static final String DIR_PATTERN = "db/mobile_mods/[a-z0-9_]+";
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

        FileEntry() {
        }
    }

    static final class Mod {
        String about;
        String base;
        String cover;
        String coverAsset;
        String dir;
        String download;
        boolean external;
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
        String warning = "";
        final List<String> description = new ArrayList();
        final List<String> tags = new ArrayList();
        final List<String> requirements = new ArrayList();
        final List<String[]> features = new ArrayList();
        final List<Shot> gallery = new ArrayList();
        String category = "";
        String compat = "";
        String saves = "";
        String license = "";
        final List<String> requires = new ArrayList();
        final List<String> conflicts = new ArrayList();
        final List<String> installDirs = new ArrayList();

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

        String warningText() {
            return this.warning.isEmpty() ? ModDownload.DEFAULT_WARNING : this.warning;
        }
    }

    static final class Installed {
        boolean manual;
        final Set<String> parts = new HashSet();
        String version;

        Installed() {
        }
    }

    static String manifestUrl(File file) {
        if (file != null) {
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

    /* JADX WARN: Removed duplicated region for block: B:10:0x00a4  */
    /* JADX WARN: Removed duplicated region for block: B:15:0x00af A[Catch: all -> 0x0070, JSONException -> 0x0075, TryCatch #12 {JSONException -> 0x0075, all -> 0x0070, blocks: (B:4:0x0019, B:6:0x0022, B:125:0x0038, B:128:0x004b, B:138:0x0059, B:137:0x0056, B:11:0x00a7, B:12:0x00ae, B:15:0x00af, B:17:0x00ca, B:19:0x00d0, B:21:0x00d6, B:23:0x00e4, B:26:0x00ee, B:29:0x0105, B:32:0x0150, B:143:0x0086, B:146:0x008c, B:150:0x007f, B:152:0x005e, B:153:0x006f), top: B:2:0x0019 }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    static java.util.List<ru.stalker.anomaly.ModDownload.Mod> fetch(android.content.Context r20, java.io.File r21) throws java.io.IOException {
        /*
            Method dump skipped, instructions count: 849
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.anomaly.ModDownload.fetch(android.content.Context, java.io.File):java.util.List");
    }

    static File modDir(File file, Mod mod) {
        return resolve(file, mod.dir);
    }

    private static File resolve(File file, String str) {
        for (String str2 : str.split("/")) {
            if (!str2.isEmpty()) {
                File findDirIgnoreCase = GameFiles.findDirIgnoreCase(file, str2);
                if (findDirIgnoreCase == null) {
                    findDirIgnoreCase = new File(file, str2);
                }
                file = findDirIgnoreCase;
            }
        }
        return file;
    }

    private static File stageDir(File file, Mod mod) {
        return new File(new File(GameFiles.ownDir(file), "mods_download"), mod.id);
    }

    private static boolean archive(String str) {
        String lowerCase = str.toLowerCase(Locale.ROOT);
        return !lowerCase.startsWith(".") && lowerCase.matches(".*\\.x?db[0-9a-z]?$");
    }

    static Installed installed(File file, String str) {
        File findDirIgnoreCase;
        boolean z;
        if (file == null || str == null || !str.matches(DIR_PATTERN) || (findDirIgnoreCase = GameFiles.findDirIgnoreCase(file, str)) == null) {
            return null;
        }
        File[] listFiles = findDirIgnoreCase.listFiles();
        int i = 0;
        if (listFiles != null) {
            z = false;
            for (File file2 : listFiles) {
                if (file2.isFile() && archive(file2.getName())) {
                    z = true;
                }
            }
        } else {
            z = false;
        }
        if (!z) {
            return null;
        }
        File file3 = new File(findDirIgnoreCase, MARKER);
        if (file3.isFile()) {
            try {
                JSONObject jSONObject = new JSONObject(new String(Files.readAllBytes(file3.toPath()), StandardCharsets.UTF_8));
                Installed installed = new Installed();
                installed.version = jSONObject.optString("version");
                JSONArray optJSONArray = jSONObject.optJSONArray("parts");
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
        Installed installed2 = new Installed();
        installed2.manual = true;
        return installed2;
    }

    static long bytesToGet(File file, Mod mod, Set<String> set) {
        long j = 0;
        if (file == null) {
            return 0L;
        }
        File modDir = modDir(file, mod);
        File stageDir = stageDir(file, mod);
        for (Part part : mod.parts) {
            if (part.required || set.contains(part.id)) {
                for (FileEntry fileEntry : part.files) {
                    if (!ready(modDir, fileEntry) && !ready(stageDir, fileEntry)) {
                        j += fileEntry.gz;
                    }
                }
            }
        }
        return j;
    }

    private static boolean ready(File file, FileEntry fileEntry) {
        File file2 = new File(file, fileEntry.name);
        return file2.isFile() && file2.length() == fileEntry.size;
    }

    static boolean remove(File file, String str, String str2) {
        if (file == null || str == null || !str.matches(DIR_PATTERN)) {
            return false;
        }
        if (str2 != null && str2.matches("[A-Za-z0-9_\\-]+")) {
            File file2 = new File(new File(GameFiles.ownDir(file), "mods_download"), str2);
            File[] listFiles = file2.listFiles();
            if (listFiles != null) {
                for (File file3 : listFiles) {
                    if (file3.isFile()) {
                        file3.delete();
                    }
                }
            }
            file2.delete();
        }
        File findDirIgnoreCase = GameFiles.findDirIgnoreCase(file, str);
        boolean z = true;
        if (findDirIgnoreCase == null) {
            return true;
        }
        File[] listFiles2 = findDirIgnoreCase.listFiles();
        if (listFiles2 != null) {
            for (File file4 : listFiles2) {
                if (file4.isFile() && !file4.delete()) {
                    z = false;
                }
            }
        }
        String[] list = findDirIgnoreCase.list();
        if (list == null || list.length != 0 || findDirIgnoreCase.delete()) {
            return z;
        }
        return false;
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
        File modDir = modDir(this.gameDir, this.mod);
        File stageDir = stageDir(this.gameDir, this.mod);
        if (!stageDir.isDirectory() && !stageDir.mkdirs()) {
            throw new GameDownload.Fatal("Не удалось создать папку " + String.valueOf(stageDir));
        }
        HashSet hashSet = new HashSet();
        ArrayList<FileEntry> arrayList = new ArrayList();
        ArrayList<FileEntry> arrayList2 = new ArrayList();
        long j = 0;
        for (Part part : this.mod.parts) {
            for (FileEntry fileEntry : part.files) {
                if (part.required || this.parts.contains(part.id)) {
                    hashSet.add(fileEntry.name.toLowerCase(Locale.ROOT));
                    if (!ready(modDir, fileEntry) || !crcOk(modDir, fileEntry)) {
                        if (ready(stageDir, fileEntry) && crcOk(stageDir, fileEntry)) {
                            arrayList2.add(fileEntry);
                        } else {
                            arrayList.add(fileEntry);
                            j += fileEntry.gz;
                        }
                    }
                }
            }
        }
        long j2 = 0;
        long j3 = 0;
        for (FileEntry fileEntry2 : arrayList) {
            j2 += fileEntry2.size;
            j3 = Math.max(j3, fileEntry2.gz);
            stageDir = stageDir;
        }
        File file = stageDir;
        long availableBytes = new StatFs(file.getAbsolutePath()).getAvailableBytes();
        long j4 = j2 + j3;
        if (j4 > availableBytes) {
            throw new GameDownload.Fatal("Не хватает места: нужно " + gb(j4) + " ГБ, свободно " + gb(availableBytes) + " ГБ.");
        }
        long j5 = 0;
        for (FileEntry fileEntry3 : arrayList) {
            check();
            fetchOne(file, fileEntry3, j5, j);
            long j6 = j;
            long j7 = j5 + fileEntry3.gz;
            progress(fileEntry3.name, j7, j6);
            arrayList2.add(fileEntry3);
            j = j6;
            j5 = j7;
        }
        check();
        this.ui.onStatus("Установка " + this.mod.title);
        if (!modDir.isDirectory() && !modDir.mkdirs()) {
            throw new GameDownload.Fatal("Не удалось создать папку " + String.valueOf(modDir));
        }
        File[] listFiles = modDir.listFiles();
        if (listFiles != null) {
            for (File file2 : listFiles) {
                String lowerCase = file2.getName().toLowerCase(Locale.ROOT);
                if (file2.isFile() && archive(lowerCase) && !hashSet.contains(lowerCase)) {
                    file2.delete();
                }
            }
        }
        for (FileEntry fileEntry4 : arrayList2) {
            File file3 = new File(file, fileEntry4.name);
            File file4 = new File(modDir, fileEntry4.name);
            if (file4.exists() && !file4.delete()) {
                throw new GameDownload.Fatal("Не удалось заменить " + String.valueOf(file4));
            }
            if (!file3.renameTo(file4)) {
                throw new GameDownload.Fatal("Не удалось перенести " + String.valueOf(file3) + " в папку мода");
            }
        }
        writeMarker(modDir);
        File[] listFiles2 = file.listFiles();
        if (listFiles2 != null) {
            for (File file5 : listFiles2) {
                if (file5.isFile()) {
                    file5.delete();
                }
            }
        }
        file.delete();
    }

    /* JADX WARN: Code restructure failed: missing block: B:12:0x0044, code lost:
    
        r1.ui.onStatus("Распаковка " + r18.name);
        r4 = new java.io.File(r17, ".download_" + r18.name + ".part");
        r0 = new java.util.zip.CRC32();
        r6 = new byte[262144];
     */
    /* JADX WARN: Code restructure failed: missing block: B:14:0x007a, code lost:
    
        r7 = new java.util.zip.GZIPInputStream(new java.io.BufferedInputStream(new java.io.FileInputStream(r3), 262144), 65536);
     */
    /* JADX WARN: Code restructure failed: missing block: B:16:0x008b, code lost:
    
        r5 = new java.io.FileOutputStream(r4);
     */
    /* JADX WARN: Code restructure failed: missing block: B:17:0x0090, code lost:
    
        r12 = 0;
     */
    /* JADX WARN: Code restructure failed: missing block: B:19:0x0092, code lost:
    
        r10 = r7.read(r6);
     */
    /* JADX WARN: Code restructure failed: missing block: B:20:0x0096, code lost:
    
        if (r10 <= 0) goto L102;
     */
    /* JADX WARN: Code restructure failed: missing block: B:21:0x0098, code lost:
    
        r5.write(r6, 0, r10);
        r0.update(r6, 0, r10);
        r12 = r12 + r10;
        r1.check();
     */
    /* JADX WARN: Code restructure failed: missing block: B:23:0x00a4, code lost:
    
        r5.close();
     */
    /* JADX WARN: Code restructure failed: missing block: B:24:0x00a7, code lost:
    
        r7.close();
     */
    /* JADX WARN: Code restructure failed: missing block: B:25:0x00aa, code lost:
    
        r0 = java.lang.String.format(java.util.Locale.ROOT, "%08x", java.lang.Long.valueOf(r0.getValue()));
     */
    /* JADX WARN: Code restructure failed: missing block: B:26:0x00c2, code lost:
    
        if (r12 != r18.size) goto L46;
     */
    /* JADX WARN: Code restructure failed: missing block: B:28:0x00ca, code lost:
    
        if (r18.crc.isEmpty() != false) goto L33;
     */
    /* JADX WARN: Code restructure failed: missing block: B:30:0x00d2, code lost:
    
        if (r18.crc.equalsIgnoreCase(r0) == false) goto L46;
     */
    /* JADX WARN: Code restructure failed: missing block: B:31:0x00d4, code lost:
    
        r0 = new java.io.File(r17, r18.name);
     */
    /* JADX WARN: Code restructure failed: missing block: B:32:0x00df, code lost:
    
        if (r0.exists() == false) goto L40;
     */
    /* JADX WARN: Code restructure failed: missing block: B:34:0x00e5, code lost:
    
        if (r0.delete() == false) goto L38;
     */
    /* JADX WARN: Code restructure failed: missing block: B:36:0x00ff, code lost:
    
        throw new ru.stalker.anomaly.GameDownload.Fatal("Не удалось заменить " + java.lang.String.valueOf(r0));
     */
    /* JADX WARN: Code restructure failed: missing block: B:39:0x0104, code lost:
    
        if (r4.renameTo(r0) == false) goto L44;
     */
    /* JADX WARN: Code restructure failed: missing block: B:40:0x0106, code lost:
    
        r3.delete();
        r1.crcCache.add(r0.getAbsolutePath() + ":" + r18.size + ":" + r18.crc);
     */
    /* JADX WARN: Code restructure failed: missing block: B:41:0x0130, code lost:
    
        return;
     */
    /* JADX WARN: Code restructure failed: missing block: B:43:0x0148, code lost:
    
        throw new ru.stalker.anomaly.GameDownload.Fatal("Не удалось сохранить " + java.lang.String.valueOf(r0));
     */
    /* JADX WARN: Code restructure failed: missing block: B:44:0x0149, code lost:
    
        r3.delete();
        r4.delete();
     */
    /* JADX WARN: Code restructure failed: missing block: B:45:0x0167, code lost:
    
        throw new java.io.IOException("архив " + r18.name + " не сошёлся по проверке, будет скачан заново");
     */
    /* JADX WARN: Code restructure failed: missing block: B:47:0x0168, code lost:
    
        r0 = move-exception;
     */
    /* JADX WARN: Code restructure failed: missing block: B:56:0x0173, code lost:
    
        r0 = move-exception;
     */
    /* JADX WARN: Code restructure failed: missing block: B:65:0x019e, code lost:
    
        r0 = move-exception;
     */
    /* JADX WARN: Code restructure failed: missing block: B:66:0x019f, code lost:
    
        r4.delete();
     */
    /* JADX WARN: Code restructure failed: missing block: B:67:0x01a2, code lost:
    
        throw r0;
     */
    /* JADX WARN: Code restructure failed: missing block: B:68:0x017e, code lost:
    
        r0 = move-exception;
     */
    /* JADX WARN: Code restructure failed: missing block: B:69:0x017f, code lost:
    
        r3.delete();
        r4.delete();
     */
    /* JADX WARN: Code restructure failed: missing block: B:70:0x019d, code lost:
    
        throw new java.io.IOException("архив " + r18.name + " повреждён, будет скачан заново", r0);
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private void fetchOne(java.io.File r17, ru.stalker.anomaly.ModDownload.FileEntry r18, long r19, long r21) throws java.io.IOException {
        /*
            Method dump skipped, instructions count: 488
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.anomaly.ModDownload.fetchOne(java.io.File, ru.stalker.anomaly.ModDownload$FileEntry, long, long):void");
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
        File file2 = new File(file, fileEntry.name);
        String str = file2.getAbsolutePath() + ":" + fileEntry.size + ":" + fileEntry.crc;
        if (fileEntry.crc.isEmpty() || this.crcCache.contains(str) || markerHas(file, fileEntry)) {
            return true;
        }
        this.ui.onStatus("Проверка " + fileEntry.name);
        CRC32 crc32 = new CRC32();
        byte[] bArr = new byte[262144];
        try {
            FileInputStream fileInputStream = new FileInputStream(file2);
            while (true) {
                try {
                    int read = fileInputStream.read(bArr);
                    if (read <= 0) {
                        break;
                    }
                    crc32.update(bArr, 0, read);
                    check();
                } finally {
                }
            }
            fileInputStream.close();
            boolean equalsIgnoreCase = fileEntry.crc.equalsIgnoreCase(String.format(Locale.ROOT, "%08x", Long.valueOf(crc32.getValue())));
            if (equalsIgnoreCase) {
                this.crcCache.add(str);
            }
            return equalsIgnoreCase;
        } catch (GameDownload.Cancelled e) {
            throw e;
        } catch (IOException unused) {
            return false;
        }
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

    private void writeMarker(File file) throws IOException {
        try {
            JSONObject jSONObject = new JSONObject();
            jSONObject.put("id", this.mod.id);
            jSONObject.put("version", this.mod.version);
            jSONObject.put("title", this.mod.title);
            jSONObject.put("author", this.mod.authors);
            jSONObject.put("complete", true);
            JSONArray jSONArray = new JSONArray();
            JSONObject jSONObject2 = new JSONObject();
            for (Part part : this.mod.parts) {
                if (part.required || this.parts.contains(part.id)) {
                    jSONArray.put(part.id);
                    for (FileEntry fileEntry : part.files) {
                        jSONObject2.put(fileEntry.name, fileEntry.crc);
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
        open.setRequestProperty("User-Agent", "StalkerMobile-anomaly");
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

    static String gb(long j) {
        return String.format(Locale.ROOT, "%.2f", Double.valueOf(j / 1.0E9d)).replace('.', ',');
    }
}
