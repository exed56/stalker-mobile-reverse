package ru.stalker.cop;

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
import ru.stalker.cop.GameDownload;
import ru.stalker.hub.P2p;
import ru.stalker.hub.TorrentDownload;

/* loaded from: classes.dex */
final class ModDownload {
    static final String MANIFEST = "https://stalker-mobile.ru/files/mods/manifest.json";
    static final String MARKER = ".mod.json";
    private static final int MAX_RETRIES = 40;
    static volatile String fallbackNote;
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

    static final class DownloadLink {
        String title;
        String url;

        DownloadLink() {
        }
    }

    static final class Mod {
        String about;
        String base;
        String cover;
        String dir;
        String id;
        boolean manual;
        long size;
        String title;
        String version;
        String verification = "";
        final List<String> installation = new ArrayList();
        final List<DownloadLink> downloads = new ArrayList();
        final List<Part> parts = new ArrayList();
        String tagline = "";
        String authors = "";
        String port = "";
        String sourceTitle = "";
        String sourceUrl = "";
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
        final Set<String> parts = new HashSet();
        String version;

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

    /* JADX WARN: Code restructure failed: missing block: B:44:0x0148, code lost:
    
        if (r16.getMessage() != null) goto L87;
     */
    /* JADX WARN: Code restructure failed: missing block: B:45:0x014a, code lost:
    
        r0 = r16.toString();
     */
    /* JADX WARN: Code restructure failed: missing block: B:46:0x0153, code lost:
    
        ru.stalker.cop.ModDownload.fallbackNote = "Список модов с сайта не загрузился (" + r0 + ") — пока видна только CoC. «Ганслингер», «Фотограф» и другие моды появятся, когда список придёт: проверьте интернет или включите на главном экране «Связь с сервером → Через Яндекс» и нажмите «Повторить».";
     */
    /* JADX WARN: Code restructure failed: missing block: B:47:0x014f, code lost:
    
        r0 = r16.getMessage();
     */
    /* JADX WARN: Removed duplicated region for block: B:12:0x00a8 A[Catch: all -> 0x0410, JSONException -> 0x0414, TryCatch #16 {JSONException -> 0x0414, all -> 0x0410, blocks: (B:3:0x001b, B:5:0x0020, B:7:0x0029, B:194:0x003f, B:197:0x0052, B:207:0x0060, B:206:0x005d, B:10:0x00a2, B:12:0x00a8, B:14:0x00b3, B:17:0x00c5, B:19:0x00cb, B:21:0x00d5, B:23:0x00db, B:28:0x00e4, B:158:0x00f1, B:213:0x0084, B:216:0x008a, B:221:0x007d, B:223:0x0066, B:224:0x0077), top: B:2:0x001b }] */
    /* JADX WARN: Removed duplicated region for block: B:150:0x0252 A[SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:157:0x00f1 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:173:0x012d A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:17:0x00c5 A[Catch: all -> 0x0410, JSONException -> 0x0414, TRY_ENTER, TryCatch #16 {JSONException -> 0x0414, all -> 0x0410, blocks: (B:3:0x001b, B:5:0x0020, B:7:0x0029, B:194:0x003f, B:197:0x0052, B:207:0x0060, B:206:0x005d, B:10:0x00a2, B:12:0x00a8, B:14:0x00b3, B:17:0x00c5, B:19:0x00cb, B:21:0x00d5, B:23:0x00db, B:28:0x00e4, B:158:0x00f1, B:213:0x0084, B:216:0x008a, B:221:0x007d, B:223:0x0066, B:224:0x0077), top: B:2:0x001b }] */
    /* JADX WARN: Removed duplicated region for block: B:180:? A[Catch: IOException -> 0x0138, JSONException -> 0x0416, all -> 0x041e, SYNTHETIC, TRY_LEAVE, TryCatch #1 {IOException -> 0x0138, blocks: (B:168:0x011d, B:179:0x0135, B:178:0x0132), top: B:157:0x00f1 }] */
    /* JADX WARN: Removed duplicated region for block: B:33:0x00ef A[EDGE_INSN: B:33:0x00ef->B:34:0x00ef BREAK  A[LOOP:0: B:14:0x00b3->B:27:0x00e9], EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:38:0x013e A[ADDED_TO_REGION] */
    /* JADX WARN: Removed duplicated region for block: B:50:0x0184 A[Catch: JSONException -> 0x0416, all -> 0x041e, TryCatch #10 {JSONException -> 0x0416, blocks: (B:168:0x011d, B:36:0x0138, B:40:0x0141, B:43:0x0144, B:45:0x014a, B:46:0x0153, B:47:0x014f, B:48:0x016b, B:50:0x0184, B:52:0x018a, B:54:0x019a, B:60:0x01b1, B:62:0x01e6, B:66:0x01f1, B:71:0x0217, B:73:0x021d, B:75:0x0223, B:79:0x0249, B:80:0x0230, B:85:0x0254, B:88:0x0264, B:90:0x02b8, B:92:0x02c2, B:93:0x02d2, B:95:0x02db, B:97:0x02e1, B:99:0x02e7, B:101:0x02fa, B:104:0x02fd, B:106:0x0306, B:108:0x030c, B:114:0x033d, B:115:0x0321, B:117:0x0314, B:119:0x0340, B:124:0x034f, B:126:0x0355, B:128:0x038d, B:130:0x0393, B:132:0x03d0, B:137:0x03db, B:136:0x03e0, B:141:0x03e7, B:144:0x03f8, B:147:0x0346, B:179:0x0135, B:178:0x0132), top: B:33:0x00ef }] */
    /* JADX WARN: Removed duplicated region for block: B:70:0x0215  */
    /* JADX WARN: Removed duplicated region for block: B:87:0x0260  */
    /* JADX WARN: Removed duplicated region for block: B:88:0x0264 A[Catch: JSONException -> 0x0416, all -> 0x041e, TryCatch #10 {JSONException -> 0x0416, blocks: (B:168:0x011d, B:36:0x0138, B:40:0x0141, B:43:0x0144, B:45:0x014a, B:46:0x0153, B:47:0x014f, B:48:0x016b, B:50:0x0184, B:52:0x018a, B:54:0x019a, B:60:0x01b1, B:62:0x01e6, B:66:0x01f1, B:71:0x0217, B:73:0x021d, B:75:0x0223, B:79:0x0249, B:80:0x0230, B:85:0x0254, B:88:0x0264, B:90:0x02b8, B:92:0x02c2, B:93:0x02d2, B:95:0x02db, B:97:0x02e1, B:99:0x02e7, B:101:0x02fa, B:104:0x02fd, B:106:0x0306, B:108:0x030c, B:114:0x033d, B:115:0x0321, B:117:0x0314, B:119:0x0340, B:124:0x034f, B:126:0x0355, B:128:0x038d, B:130:0x0393, B:132:0x03d0, B:137:0x03db, B:136:0x03e0, B:141:0x03e7, B:144:0x03f8, B:147:0x0346, B:179:0x0135, B:178:0x0132), top: B:33:0x00ef }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    static java.util.List<ru.stalker.cop.ModDownload.Mod> fetch(android.content.Context r23, java.io.File r24) throws java.io.IOException {
        /*
            Method dump skipped, instructions count: 1059
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.cop.ModDownload.fetch(android.content.Context, java.io.File):java.util.List");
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
        if ((!"coc".equalsIgnoreCase(str) || !CocFiles.installed(file)) && (!"gunslinger".equalsIgnoreCase(str) || GameFiles.gunslingerStatus(file) != 1)) {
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

    private static File targetFile(File file, FileEntry fileEntry) {
        File archive;
        return (!"coc".equalsIgnoreCase(file.getName()) || (archive = CocFiles.archive(file, fileEntry.name)) == null) ? new File(file, fileEntry.name) : archive;
    }

    private static boolean ready(File file, FileEntry fileEntry) {
        File targetFile = targetFile(file, fileEntry);
        return targetFile.isFile() && targetFile.length() == fileEntry.size;
    }

    static boolean remove(File file, String str) {
        boolean z;
        if ("coc".equalsIgnoreCase(str)) {
            return CocFiles.remove(file);
        }
        File findDirIgnoreCase = GameFiles.findDirIgnoreCase(file, str);
        if (findDirIgnoreCase == null) {
            return true;
        }
        File[] listFiles = findDirIgnoreCase.listFiles();
        if (listFiles != null) {
            z = true;
            for (File file2 : listFiles) {
                if (file2.isFile() && !file2.delete()) {
                    z = false;
                }
            }
        } else {
            z = true;
        }
        return findDirIgnoreCase.delete() && z;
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
        if (modDownload.mod.manual || "coc".equals(modDownload.mod.id)) {
            throw new IOException("CoC скачивается с ModDB. Откройте инструкцию в разделе «Моды».");
        }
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
        File[] listFiles = modDir.listFiles();
        if (listFiles != null) {
            for (File file : listFiles) {
                String lowerCase = file.getName().toLowerCase(Locale.ROOT);
                if (file.isFile() && hashSet2.contains(lowerCase) && !hashSet.contains(lowerCase)) {
                    file.delete();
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
                Iterator<FileEntry> it = part2.files.iterator();
                boolean z = false;
                while (it.hasNext()) {
                    if (arrayList.contains(it.next())) {
                        z = true;
                    }
                }
                if (z) {
                    final String str = part2.title;
                    try {
                        if (P2p.modPart(modDownload.mod.id, modDownload.mod.version, part2.id, modDir.getParentFile(), new TorrentDownload.Listener() { // from class: ru.stalker.cop.ModDownload.1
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
        File file2 = new File(file, ".download_" + fileEntry.name + ".gz");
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
        File file3 = new File(file, ".download_" + fileEntry.name + ".part");
        CRC32 crc32 = new CRC32();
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
                        j3 += read;
                        modDownload.check();
                    } finally {
                    }
                }
                fileOutputStream.close();
                gZIPInputStream.close();
                String format = String.format(Locale.ROOT, "%08x", Long.valueOf(crc32.getValue()));
                if (j3 != fileEntry.size || (!fileEntry.crc.isEmpty() && !fileEntry.crc.equalsIgnoreCase(format))) {
                    file2.delete();
                    file3.delete();
                    throw new IOException("архив " + fileEntry.name + " не сошёлся по проверке, будет скачан заново");
                }
                File targetFile = targetFile(file, fileEntry);
                if (targetFile.exists() && !targetFile.delete()) {
                    throw new GameDownload.Fatal("Не удалось заменить " + String.valueOf(targetFile));
                }
                if (!file3.renameTo(targetFile)) {
                    throw new GameDownload.Fatal("Не удалось сохранить " + String.valueOf(targetFile));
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
        if (!fileEntry.crc.isEmpty()) {
            if (this.crcCache.contains(fileEntry.name + ":" + fileEntry.size + ":" + fileEntry.crc) || markerHas(file, fileEntry)) {
                return true;
            }
            this.ui.onStatus("Проверка " + fileEntry.name);
            CRC32 crc32 = new CRC32();
            byte[] bArr = new byte[262144];
            try {
                FileInputStream fileInputStream = new FileInputStream(targetFile(file, fileEntry));
                while (true) {
                    try {
                        int read = fileInputStream.read(bArr);
                        if (read <= 0) {
                            break;
                        }
                        crc32.update(bArr, 0, read);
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
                boolean equalsIgnoreCase = fileEntry.crc.equalsIgnoreCase(String.format(Locale.ROOT, "%08x", Long.valueOf(crc32.getValue())));
                if (equalsIgnoreCase) {
                    this.crcCache.add(fileEntry.name + ":" + fileEntry.size + ":" + fileEntry.crc);
                }
                return equalsIgnoreCase;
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
        open.setRequestProperty("User-Agent", "StalkerMobile-cop");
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
