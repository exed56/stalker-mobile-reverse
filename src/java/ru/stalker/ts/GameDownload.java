package ru.stalker.ts;

import android.content.SharedPreferences;
import android.net.Uri;
import java.io.BufferedInputStream;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import java.util.zip.CRC32;
import java.util.zip.DataFormatException;
import java.util.zip.Inflater;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* loaded from: classes2.dex */
final class GameDownload {
    private static final long GAME_BYTES = 35250896588L;
    private static final int MAX_RETRIES = 40;
    private static final String NO_SPACE = "На телефоне закончилось место. Освободите место и нажмите «Скачать» — загрузка продолжится.";
    static final String PART_PREFIX = ".download_";
    private static final String YA = "https://cloud-api.yandex.net/v1/disk/public/resources";
    private volatile HttpURLConnection active;
    private final File dir;
    private long lastReport;
    private final String link;
    private final SharedPreferences prefs;
    private final AtomicBoolean stop;
    private final Listener ui;
    private String yandexKey;
    private static final String[] DIRECT_FILES = {"content/language/language_eng.db", "content/language/language_rus.db", "content/language/language_ukr.db", "content/patches/xpatch_ts_05.db0", "content/patches/xpatch_ts_05.db1", "content/patches/xpatch_ts_05.db2", "content/patches/xpatch_ts_05.db3", "content/resources/ai.db", "content/resources/anims.db", "content/resources/configs.db", "content/resources/levels.db0", "content/resources/levels.db1", "content/resources/levels.db2", "content/resources/levels.db3", "content/resources/levels.db4", "content/resources/levels.db5", "content/resources/meshes.db0", "content/resources/meshes.db1", "content/resources/meshes.db10", "content/resources/meshes.db11", "content/resources/meshes.db12", "content/resources/meshes.db13", "content/resources/meshes.db14", "content/resources/meshes.db15", "content/resources/meshes.db16", "content/resources/meshes.db17", "content/resources/meshes.db18", "content/resources/meshes.db2", "content/resources/meshes.db3", "content/resources/meshes.db4", "content/resources/meshes.db5", "content/resources/meshes.db6", "content/resources/meshes.db7", "content/resources/meshes.db8", "content/resources/meshes.db9", "content/resources/root.db", "content/resources/scripts.db", "content/resources/shaders.db", "content/resources/sounds.db0", "content/resources/sounds.db1", "content/resources/spawns.db", "content/resources/textures.db0", "content/resources/textures.db1", "content/resources/textures.db10", "content/resources/textures.db11", "content/resources/textures.db12", "content/resources/textures.db13", "content/resources/textures.db14", "content/resources/textures.db15", "content/resources/textures.db16", "content/resources/textures.db17", "content/resources/textures.db18", "content/resources/textures.db19", "content/resources/textures.db2", "content/resources/textures.db20", "content/resources/textures.db21", "content/resources/textures.db22", "content/resources/textures.db3", "content/resources/textures.db4", "content/resources/textures.db5", "content/resources/textures.db6", "content/resources/textures.db7", "content/resources/textures.db8", "content/resources/textures.db9", "content/resources/xlocalization.db"};
    private static final String[] DIRECT_OPTIONAL = new String[0];
    private static final String[] GAME_DIRS = {"content/resources", "content/patches", "content/language"};

    interface Listener {
        void onProgress(String str, long j, long j2);

        void onStatus(String str);
    }

    static final class Cancelled extends IOException {
        Cancelled() {
            super("остановлено");
        }
    }

    static final class Fatal extends IOException {
        Fatal(String str) {
            super(str);
        }
    }

    private static final class Item {
        String name;
        String path;
        long size;
        String url;

        private Item() {
            this.size = -1L;
        }
    }

    GameDownload(File file, String str, SharedPreferences sharedPreferences, Listener listener, AtomicBoolean atomicBoolean) {
        this.dir = file;
        this.link = normalizeLink(str);
        this.prefs = sharedPreferences;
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

    static String targetOf(String str) {
        String lowerCase = str.replace('\\', '/').toLowerCase(Locale.ROOT);
        if (lowerCase.endsWith("/")) {
            return null;
        }
        if (lowerCase.matches("content/(resources|patches|language)/[^/]+\\.db[0-9a-z]?")) {
            return lowerCase;
        }
        String[] split = lowerCase.split("/");
        String str2 = split[split.length - 1];
        String str3 = split.length > 1 ? split[split.length - 2] : "";
        if (str2.equals("configs.db") || str2.matches("resources\\.db\\d")) {
            return "resources/" + str2;
        }
        if (str2.matches("levels\\.db\\d")) {
            return "levels/" + str2;
        }
        if (!str2.endsWith(".db")) {
            return null;
        }
        if (str3.equals("patches") || str2.startsWith("xpatch_")) {
            return "patches/" + str2;
        }
        if (!str3.equals("localization") && !str2.equals("base_sounds.db") && !str2.equals("xefis_movies.db") && (!str2.startsWith("x") || !str3.isEmpty())) {
            return null;
        }
        return "localization/" + str2;
    }

    private File target(String str) {
        File file = new File(this.dir, str);
        File parentFile = file.getParentFile();
        if (parentFile != null && !parentFile.isDirectory()) {
            parentFile.mkdirs();
        }
        return file;
    }

    private static File partOf(File file) {
        return new File(file.getParentFile(), PART_PREFIX + file.getName());
    }

    void run() throws IOException {
        if (!this.dir.isDirectory() && !this.dir.mkdirs()) {
            throw new Fatal("Не удалось создать папку " + String.valueOf(this.dir));
        }
        this.ui.onStatus("Проверяю ссылку…");
        ArrayList arrayList = new ArrayList();
        int i = 0;
        while (true) {
            check();
            try {
                arrayList.clear();
                Item resolve = resolve(arrayList);
                if (resolve != null) {
                    downloadZip(resolve);
                } else {
                    downloadFolder(arrayList);
                }
                String checkArchives = GameFiles.checkArchives(this.dir);
                if (checkArchives == null) {
                    return;
                }
                throw new Fatal("Загрузка закончилась, но набор файлов неполный. Проверьте, что по ссылке лежит вся копия игры: папку content.\n\n" + checkArchives);
            } catch (Cancelled e) {
                throw e;
            } catch (Fatal e2) {
                throw e2;
            } catch (IOException e3) {
                if (i >= 4) {
                    throw e3;
                }
                retryPause(i, e3);
                i++;
            }
        }
    }

    static String normalizeLink(String str) {
        String trim = str == null ? "" : str.trim();
        Matcher matcher = Pattern.compile("(?i)https?://\\S+").matcher(trim);
        if (matcher.find()) {
            return trimLinkTail(matcher.group());
        }
        Matcher matcher2 = Pattern.compile("(?i)(?:^|\\s)((?:www\\.)?[a-z0-9-]+(?:\\.[a-z0-9-]+)*\\.[a-z]{2,}/\\S*)").matcher(trim);
        if (!matcher2.find()) {
            return trim;
        }
        return "https://" + trimLinkTail(matcher2.group(1));
    }

    private static String trimLinkTail(String str) {
        int length = str.length();
        while (length > 0 && ".,;:!?)]}»\"'".indexOf(str.charAt(length - 1)) >= 0) {
            length--;
        }
        return str.substring(0, length);
    }

    /* JADX WARN: Code restructure failed: missing block: B:43:0x0085, code lost:
    
        if ((r0.getPath() + "/").startsWith("/files/truestalker/") != false) goto L29;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private ru.stalker.ts.GameDownload.Item resolve(java.util.List<ru.stalker.ts.GameDownload.Item> r5) throws java.io.IOException {
        /*
            r4 = this;
            java.lang.String r0 = r4.link
            android.net.Uri r0 = android.net.Uri.parse(r0)
            java.lang.String r1 = r0.getScheme()
            java.lang.String r2 = ""
            if (r1 != 0) goto L10
            r1 = r2
            goto L1a
        L10:
            java.lang.String r1 = r0.getScheme()
            java.util.Locale r3 = java.util.Locale.ROOT
            java.lang.String r1 = r1.toLowerCase(r3)
        L1a:
            java.lang.String r3 = r0.getHost()
            if (r3 != 0) goto L21
            goto L2b
        L21:
            java.lang.String r2 = r0.getHost()
            java.util.Locale r3 = java.util.Locale.ROOT
            java.lang.String r2 = r2.toLowerCase(r3)
        L2b:
            java.lang.String r3 = "https"
            boolean r3 = r1.equals(r3)
            if (r3 != 0) goto L44
            java.lang.String r3 = "http"
            boolean r1 = r1.equals(r3)
            if (r1 == 0) goto L3c
            goto L44
        L3c:
            ru.stalker.ts.GameDownload$Fatal r5 = new ru.stalker.ts.GameDownload$Fatal
            java.lang.String r0 = "Нужна ссылка, которая начинается с https://"
            r5.<init>(r0)
            throw r5
        L44:
            java.lang.String r1 = "stalker-mobile.ru"
            boolean r1 = r2.equals(r1)
            if (r1 != 0) goto L64
            java.lang.String r1 = ".stalker-mobile.ru"
            boolean r1 = r2.endsWith(r1)
            if (r1 != 0) goto L64
            java.lang.String r1 = "64.188.91.228"
            boolean r1 = r2.equals(r1)
            if (r1 != 0) goto L64
            java.lang.String r1 = "87.120.93.168"
            boolean r1 = r2.equals(r1)
            if (r1 == 0) goto L87
        L64:
            java.lang.String r1 = r0.getPath()
            if (r1 == 0) goto Lc8
            java.lang.String r1 = r0.getPath()
            java.lang.StringBuilder r3 = new java.lang.StringBuilder
            r3.<init>()
            r3.append(r1)
            java.lang.String r1 = "/"
            r3.append(r1)
            java.lang.String r1 = r3.toString()
            java.lang.String r3 = "/files/truestalker/"
            boolean r1 = r1.startsWith(r3)
            if (r1 == 0) goto Lc8
        L87:
            java.lang.String r1 = "disk.yandex."
            boolean r1 = r2.contains(r1)
            if (r1 != 0) goto Lc3
            java.lang.String r1 = "yadi.sk"
            boolean r1 = r2.equals(r1)
            if (r1 != 0) goto Lc3
            java.lang.String r1 = ".yadi.sk"
            boolean r1 = r2.endsWith(r1)
            if (r1 == 0) goto La0
            goto Lc3
        La0:
            java.lang.String r1 = "drive.google.com"
            boolean r1 = r2.endsWith(r1)
            if (r1 != 0) goto Lbe
            java.lang.String r1 = "docs.google.com"
            boolean r1 = r2.endsWith(r1)
            if (r1 != 0) goto Lbe
            java.lang.String r1 = "drive.usercontent.google.com"
            boolean r1 = r2.endsWith(r1)
            if (r1 == 0) goto Lb9
            goto Lbe
        Lb9:
            ru.stalker.ts.GameDownload$Item r5 = r4.resolveDirect(r0, r5)
            return r5
        Lbe:
            ru.stalker.ts.GameDownload$Item r5 = r4.resolveGoogle(r0)
            return r5
        Lc3:
            ru.stalker.ts.GameDownload$Item r5 = r4.resolveYandex(r5)
            return r5
        Lc8:
            ru.stalker.ts.GameDownload$Fatal r5 = new ru.stalker.ts.GameDownload$Fatal
            java.lang.String r0 = "Это адрес нашего сайта, а не вашей копии игры. Сайт файлов игры не раздаёт: вставьте ссылку на папку или zip-архив со своей копией «True Stalker» — на Яндекс Диске, Гугл Диске или своём сервере."
            r5.<init>(r0)
            throw r5
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.ts.GameDownload.resolve(java.util.List):ru.stalker.ts.GameDownload$Item");
    }

    private Item resolveYandex(List<Item> list) throws IOException {
        String str = this.link;
        this.yandexKey = str;
        JSONObject yandexJson = yandexJson("https://cloud-api.yandex.net/v1/disk/public/resources?limit=1000&public_key=" + enc(str));
        if ("file".equals(yandexJson.optString("type"))) {
            String optString = yandexJson.optString("name");
            if (!optString.toLowerCase(Locale.ROOT).endsWith(".zip")) {
                throw new Fatal("По ссылке один файл (" + optString + "). Нужна ссылка на папку с копией «True Stalker» или на zip-архив с ней.");
            }
            Item item = new Item();
            item.name = optString;
            item.size = yandexJson.optLong("size", -1L);
            item.path = "";
            return item;
        }
        Item yandexDir = yandexDir(yandexJson, list, 0);
        if (list.isEmpty() && yandexDir == null) {
            throw new Fatal("В папке на Яндекс Диске не нашлось файлов «True Stalker» (content) и zip-архива с ними.");
        }
        if (list.isEmpty()) {
            return yandexDir;
        }
        return null;
    }

    private Item yandexDir(JSONObject jSONObject, List<Item> list, int i) throws IOException {
        JSONObject optJSONObject = jSONObject.optJSONObject("_embedded");
        JSONArray optJSONArray = optJSONObject == null ? null : optJSONObject.optJSONArray("items");
        if (optJSONArray == null) {
            return null;
        }
        ArrayList<String> arrayList = new ArrayList();
        Item item = null;
        for (int i2 = 0; i2 < optJSONArray.length(); i2++) {
            JSONObject optJSONObject2 = optJSONArray.optJSONObject(i2);
            if (optJSONObject2 != null) {
                String optString = optJSONObject2.optString("name");
                String optString2 = optJSONObject2.optString("type");
                String optString3 = optJSONObject2.optString("path");
                String lowerCase = optString.toLowerCase(Locale.ROOT);
                if ("dir".equals(optString2)) {
                    if (!lowerCase.equals("bin") && !lowerCase.equals("mp") && !lowerCase.equals("_appdata_") && !lowerCase.equals("openxray") && !lowerCase.equals("openxray_gs")) {
                        arrayList.add(optString3);
                    }
                } else {
                    String targetOf = targetOf(optString3.replaceFirst("^disk:", ""));
                    if (targetOf != null) {
                        Item item2 = new Item();
                        item2.name = targetOf;
                        item2.size = optJSONObject2.optLong("size", -1L);
                        item2.path = optString3;
                        list.add(item2);
                    } else if (item == null && lowerCase.endsWith(".zip")) {
                        item = new Item();
                        item.name = optString;
                        item.size = optJSONObject2.optLong("size", -1L);
                        item.path = optString3;
                    }
                }
            }
        }
        if (i < 3) {
            for (String str : arrayList) {
                Item yandexDir = yandexDir(yandexJson("https://cloud-api.yandex.net/v1/disk/public/resources?limit=1000&public_key=" + enc(this.yandexKey) + "&path=" + enc(str)), list, i + 1);
                if (item == null) {
                    item = yandexDir;
                }
            }
        }
        return item;
    }

    private Item resolveGoogle(Uri uri) throws IOException {
        if ((uri.getPath() == null ? "" : uri.getPath()).contains("/folders/")) {
            throw new Fatal("Папку Гугл Диска так не скачать. Упакуйте папку content в один zip, откройте к нему доступ по ссылке и вставьте ссылку на этот zip.");
        }
        String queryParameter = uri.getQueryParameter("id");
        List<String> pathSegments = uri.getPathSegments();
        int i = 0;
        while (queryParameter == null) {
            int i2 = i + 1;
            if (i2 >= pathSegments.size()) {
                break;
            }
            if ("d".equals(pathSegments.get(i))) {
                queryParameter = pathSegments.get(i2);
            }
            i = i2;
        }
        if (queryParameter == null || queryParameter.isEmpty()) {
            throw new Fatal("Не удалось понять ссылку Гугл Диска: нужна ссылка на файл.");
        }
        Item item = new Item();
        item.name = "google-drive.zip";
        item.url = "https://drive.usercontent.google.com/download?id=" + enc(queryParameter) + "&export=download&confirm=t";
        return item;
    }

    /* JADX WARN: Removed duplicated region for block: B:19:0x0060  */
    /* JADX WARN: Removed duplicated region for block: B:37:0x010d  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private ru.stalker.ts.GameDownload.Item resolveDirect(android.net.Uri r10, java.util.List<ru.stalker.ts.GameDownload.Item> r11) throws java.io.IOException {
        /*
            Method dump skipped, instructions count: 280
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.ts.GameDownload.resolveDirect(android.net.Uri, java.util.List):ru.stalker.ts.GameDownload$Item");
    }

    private long optionalSize(String str) {
        HttpURLConnection httpURLConnection = null;
        try {
            HttpURLConnection open = open(str, "bytes=0-0");
            int responseCode = open.getResponseCode();
            if (responseCode != 200 && responseCode != 206) {
                if (open != null) {
                    open.disconnect();
                }
                return -1L;
            }
            if (header(open, "Content-Type").startsWith("text/html")) {
                if (open != null) {
                    open.disconnect();
                }
                return -1L;
            }
            long contentLengthLong = responseCode == 206 ? totalLength(open, 0L) : open.getContentLengthLong();
            if (open != null) {
                open.disconnect();
            }
            return contentLengthLong;
        } catch (IOException unused) {
            if (0 != 0) {
                httpURLConnection.disconnect();
            }
            return -1L;
        } catch (Throwable th) {
            if (0 != 0) {
                httpURLConnection.disconnect();
            }
            throw th;
        }
    }

    private static boolean ready(Item item, File file) {
        if (item.size <= 0 || file.length() != item.size) {
            return false;
        }
        return !file.getName().toLowerCase(Locale.ROOT).matches(".*\\.db[0-9a-z]?") || GameFiles.archiveProblem(file) == null;
    }

    private void downloadFolder(List<Item> list) throws IOException {
        long j = 0;
        long j2 = 0;
        for (Item item : list) {
            if (item.size > 0) {
                j2 += item.size;
            }
            File target = target(item.name);
            j += ready(item, target) ? item.size : Math.max(0L, partOf(target).length());
        }
        if (j2 > 0) {
            checkSpace(j2 - j);
        }
        for (Item item2 : list) {
            File target2 = target(item2.name);
            if (!ready(item2, target2)) {
                File partOf = partOf(target2);
                int i = 0;
                int i2 = 0;
                int i3 = 0;
                int i4 = 0;
                while (true) {
                    check();
                    long length = partOf.length();
                    try {
                        j += downloadFile(item2, partOf, j, j2) - length;
                        if (target2.exists() && !target2.delete()) {
                            throw new Fatal("Не удалось заменить " + String.valueOf(target2));
                        }
                        if (!partOf.renameTo(target2)) {
                            throw new Fatal("Не удалось сохранить " + String.valueOf(target2));
                        }
                    } catch (Cancelled e) {
                        throw e;
                    } catch (Fatal e2) {
                        throw e2;
                    } catch (IOException e3) {
                        if (noSpace(e3)) {
                            throw new Fatal(NO_SPACE);
                        }
                        long length2 = partOf.length() - length;
                        j += length2;
                        if (busy(e3)) {
                            busyWait(i2);
                            i2++;
                        } else {
                            if (length2 > 1048576) {
                                i3 = i;
                                i4 = i3;
                            }
                            if (e3 instanceof HttpError) {
                                HttpError httpError = (HttpError) e3;
                                if (httpError.code >= 500 && (i3 = i3 + 1) >= 8) {
                                    throw new Fatal("Диск раз за разом отказывает с одного и того же места (сервер ответил " + httpError.code + "). Попробуйте позже или опубликуйте копию игры заново и вставьте новую ссылку.");
                                }
                            }
                            retryPause(i4, e3);
                            i4++;
                            i2 = i;
                        }
                    }
                }
            }
        }
    }

    private long downloadFile(Item item, File file, long j, long j2) throws IOException {
        InputStream inputStream;
        FileOutputStream fileOutputStream;
        long length = file.length();
        if (item.size > 0 && length > item.size) {
            file.delete();
            length = 0;
        }
        if (item.size > 0 && length == item.size) {
            return length;
        }
        GameDownload gameDownload = this;
        HttpURLConnection open = gameDownload.open(urlFor(item), length);
        boolean z = length > 0 && open.getResponseCode() == 206;
        long j3 = j - length;
        if (!z) {
            length = 0;
        }
        if (header(open, "Content-Type").startsWith("text/html")) {
            open.disconnect();
            throw new Fatal("Вместо " + item.name + " сервер отдал веб-страницу. Проверьте, что ссылка открыта для всех.");
        }
        byte[] bArr = new byte[262144];
        try {
            InputStream inputStream2 = open.getInputStream();
            try {
                FileOutputStream fileOutputStream2 = new FileOutputStream(file, z);
                while (true) {
                    try {
                        try {
                            int read = inputStream2.read(bArr);
                            if (read <= 0) {
                                break;
                            }
                            fileOutputStream2.write(bArr, 0, read);
                            length += read;
                            byte[] bArr2 = bArr;
                            inputStream = inputStream2;
                            fileOutputStream = fileOutputStream2;
                            try {
                                gameDownload.progress(item.name, j3 + length, j2);
                                check();
                                gameDownload = this;
                                bArr = bArr2;
                                inputStream2 = inputStream;
                                fileOutputStream2 = fileOutputStream;
                            } catch (Throwable th) {
                                th = th;
                                Throwable th2 = th;
                                try {
                                    fileOutputStream.close();
                                    throw th2;
                                } catch (Throwable th3) {
                                    th2.addSuppressed(th3);
                                    throw th2;
                                }
                            }
                        } catch (Throwable th4) {
                            th = th4;
                            Throwable th5 = th;
                            if (inputStream == null) {
                                throw th5;
                            }
                            try {
                                inputStream.close();
                                throw th5;
                            } catch (Throwable th6) {
                                th5.addSuppressed(th6);
                                throw th5;
                            }
                        }
                    } catch (Throwable th7) {
                        th = th7;
                        inputStream = inputStream2;
                        fileOutputStream = fileOutputStream2;
                    }
                }
                InputStream inputStream3 = inputStream2;
                fileOutputStream2.close();
                if (inputStream3 != null) {
                    inputStream3.close();
                }
                open.disconnect();
                if (item.size <= 0 || length == item.size) {
                    return length;
                }
                throw new IOException("файл оборвался на " + length + " из " + item.size + " байт");
            } catch (Throwable th8) {
                th = th8;
                inputStream = inputStream2;
            }
        } catch (Throwable th9) {
            open.disconnect();
            throw th9;
        }
    }

    private void downloadZip(Item item) throws IOException {
        String str = "dl_zip_offset_" + Integer.toHexString(this.link.hashCode());
        long j = this.prefs.getLong(str, 0L);
        if (item.size > 0) {
            if (this.prefs.getLong(str + "_size", item.size) != item.size) {
                j = 0;
            }
        }
        if (item.size > 0) {
            this.prefs.edit().putLong(str + "_size", item.size).apply();
            checkSpace(Math.max((item.size - j) - (j == 0 ? archiveBytes() : 0L), GAME_BYTES - archiveBytes()));
        }
        int i = 0;
        int i2 = 0;
        while (true) {
            check();
            try {
                streamZip(item, j, str);
            } catch (Cancelled e) {
                throw e;
            } catch (Fatal e2) {
                throw e2;
            } catch (IOException e3) {
                if (noSpace(e3)) {
                    throw new Fatal(NO_SPACE);
                }
                long j2 = this.prefs.getLong(str, 0L);
                if (j2 > j) {
                    i = 0;
                    i2 = 0;
                }
                if (e3 instanceof HttpError) {
                    HttpError httpError = (HttpError) e3;
                    if (httpError.code >= 500 && (i2 = i2 + 1) >= 8) {
                        throw new Fatal("Диск раз за разом отказывает с одного и того же места (сервер ответил " + httpError.code + "). Попробуйте позже или опубликуйте копию игры заново и вставьте новую ссылку.");
                    }
                }
                retryPause(i, e3);
                i++;
                j = j2;
            }
            if (j > 0 && GameFiles.archiveCount(this.dir) < GameFiles.FULL_ARCHIVES) {
                this.prefs.edit().remove(str).apply();
                j = 0;
            } else {
                this.prefs.edit().remove(str).remove(str + "_size").apply();
                return;
            }
        }
    }

    private long archiveBytes() {
        long j = 0;
        for (String str : GAME_DIRS) {
            File[] listFiles = new File(this.dir, str).listFiles();
            if (listFiles != null) {
                for (File file : listFiles) {
                    if (file.isFile()) {
                        if (targetOf(str + "/" + file.getName()) != null) {
                            j += file.length();
                        }
                    }
                }
            }
        }
        return j;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Removed duplicated region for block: B:122:0x025d A[Catch: all -> 0x0285, TRY_ENTER, TryCatch #1 {all -> 0x0285, blocks: (B:63:0x017e, B:65:0x0184, B:69:0x018b, B:70:0x01b2, B:71:0x01b3, B:73:0x01b9, B:77:0x01c4, B:78:0x01de, B:79:0x01df, B:81:0x01e5, B:85:0x01ec, B:86:0x0206, B:87:0x0207, B:93:0x020e, B:94:0x0228, B:122:0x025d, B:123:0x0260, B:166:0x0271, B:167:0x0283, B:168:0x0284, B:32:0x00ce), top: B:62:0x017e, inners: #9 }] */
    /* JADX WARN: Removed duplicated region for block: B:124:0x0250 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:128:0x0248 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:135:0x0162 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:142:0x0155  */
    /* JADX WARN: Removed duplicated region for block: B:143:0x0146  */
    /* JADX WARN: Removed duplicated region for block: B:144:0x013c  */
    /* JADX WARN: Removed duplicated region for block: B:47:0x011f A[Catch: all -> 0x00f5, TryCatch #7 {all -> 0x00f5, blocks: (B:149:0x00f0, B:41:0x0101, B:43:0x0109, B:47:0x011f, B:49:0x0140, B:51:0x014a), top: B:148:0x00f0 }] */
    /* JADX WARN: Removed duplicated region for block: B:49:0x0140 A[Catch: all -> 0x00f5, TryCatch #7 {all -> 0x00f5, blocks: (B:149:0x00f0, B:41:0x0101, B:43:0x0109, B:47:0x011f, B:49:0x0140, B:51:0x014a), top: B:148:0x00f0 }] */
    /* JADX WARN: Removed duplicated region for block: B:51:0x014a A[Catch: all -> 0x00f5, TRY_LEAVE, TryCatch #7 {all -> 0x00f5, blocks: (B:149:0x00f0, B:41:0x0101, B:43:0x0109, B:47:0x011f, B:49:0x0140, B:51:0x014a), top: B:148:0x00f0 }] */
    /* JADX WARN: Removed duplicated region for block: B:55:0x015f  */
    /* JADX WARN: Removed duplicated region for block: B:61:0x017c  */
    /* JADX WARN: Removed duplicated region for block: B:95:0x0229  */
    /* JADX WARN: Removed duplicated region for block: B:97:0x0170 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private void streamZip(ru.stalker.ts.GameDownload.Item r22, long r23, java.lang.String r25) throws java.io.IOException {
        /*
            Method dump skipped, instructions count: 684
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.ts.GameDownload.streamZip(ru.stalker.ts.GameDownload$Item, long, java.lang.String):void");
    }

    private static final class Entry {
        long crc;
        long csize;
        int flags;
        int method;
        String name;
        long usize;
        boolean zip64;

        private Entry() {
        }
    }

    private static Entry readLocalHeader(ZipStream zipStream) throws IOException {
        int i;
        long u32 = zipStream.u32();
        if (u32 == 33639248 || u32 == 101010256 || u32 == 101075792) {
            return null;
        }
        if (u32 != 67324752) {
            throw new Fatal("Это не zip-архив (или он повреждён). Нужен обычный zip.");
        }
        zipStream.u16();
        Entry entry = new Entry();
        entry.flags = zipStream.u16();
        entry.method = zipStream.u16();
        zipStream.u32();
        entry.crc = zipStream.u32();
        entry.csize = zipStream.u32();
        entry.usize = zipStream.u32();
        int u16 = zipStream.u16();
        int u162 = zipStream.u16();
        entry.name = new String(zipStream.bytes(u16), (entry.flags & 2048) != 0 ? StandardCharsets.UTF_8 : StandardCharsets.ISO_8859_1).replace('\\', '/');
        byte[] bytes = zipStream.bytes(u162);
        int i2 = 0;
        while (true) {
            int i3 = i2 + 4;
            if (i3 > bytes.length) {
                break;
            }
            int i4 = (bytes[i2] & 255) | ((bytes[i2 + 1] & 255) << 8);
            int i5 = ((bytes[i2 + 3] & 255) << 8) | (bytes[i2 + 2] & 255);
            if (i4 == 1) {
                entry.zip64 = true;
                if (entry.usize != 4294967295L || (i = i2 + 12) > i3 + i5) {
                    i = i3;
                } else {
                    entry.usize = le64(bytes, i3);
                }
                if (entry.csize == 4294967295L && i + 8 <= i3 + i5) {
                    entry.csize = le64(bytes, i);
                }
            }
            i2 += i5 + 4;
        }
        if ((entry.flags & 1) != 0) {
            throw new Fatal("Архив с паролем не подходит. Нужен обычный zip без пароля.");
        }
        if (entry.method != 0 && entry.method != 8) {
            throw new Fatal("Архив сжат неподдерживаемым способом (" + entry.method + "). Пересоберите его как обычный zip (в 7-Zip: формат zip, метод Deflate).");
        }
        if ((entry.flags & 8) != 0) {
            entry.csize = -1L;
            entry.usize = -1L;
            entry.crc = 0L;
        }
        return entry;
    }

    private long entryData(Entry entry, ZipStream zipStream, OutputStream outputStream, CRC32 crc32, String str, long j) throws IOException {
        long j2;
        byte[] bArr;
        int i;
        OutputStream outputStream2 = outputStream;
        CRC32 crc322 = crc32;
        byte[] bArr2 = new byte[131072];
        long j3 = 0;
        if (entry.method == 0 && entry.csize < 0) {
            return storedUntilDescriptor(entry, zipStream, outputStream, crc32, str, j);
        }
        if (entry.method == 0) {
            long j4 = entry.csize;
            long j5 = 0;
            while (j4 > j3) {
                long j6 = j3;
                int read = zipStream.read(bArr2, 0, (int) Math.min(131072, j4));
                if (read <= 0) {
                    throw new IOException("архив оборвался");
                }
                if (outputStream2 != null) {
                    outputStream2.write(bArr2, 0, read);
                    crc322.update(bArr2, 0, read);
                }
                long j7 = read;
                j4 -= j7;
                j5 += j7;
                progress(str, zipStream.pos, j);
                check();
                j3 = j6;
            }
            return j5;
        }
        Inflater inflater = new Inflater(true);
        int i2 = 65536;
        byte[] bArr3 = new byte[65536];
        int i3 = 0;
        long j8 = 0;
        long j9 = 0;
        while (!inflater.finished()) {
            try {
                if (inflater.needsInput()) {
                    long j10 = j8;
                    if (entry.csize >= 0) {
                        bArr = bArr3;
                        i = (int) Math.min(i2, entry.csize - j10);
                    } else {
                        bArr = bArr3;
                        i = 65536;
                    }
                    if (i <= 0) {
                        throw new IOException("сжатые данные кончились раньше времени");
                    }
                    bArr3 = bArr;
                    int read2 = zipStream.read(bArr3, 0, i);
                    if (read2 <= 0) {
                        throw new IOException("архив оборвался");
                    }
                    j2 = j10 + read2;
                    inflater.setInput(bArr3, 0, read2);
                    i3 = read2;
                } else {
                    j2 = j8;
                }
                try {
                    int inflate = inflater.inflate(bArr2);
                    if (inflate > 0 && outputStream2 != null) {
                        outputStream2.write(bArr2, 0, inflate);
                        crc322.update(bArr2, 0, inflate);
                    }
                    j9 += inflate;
                    if (inflate == 0 && inflater.needsDictionary()) {
                        throw new Fatal("Архив повреждён: нужен словарь");
                    }
                    progress(str, zipStream.pos, j);
                    check();
                    outputStream2 = outputStream;
                    crc322 = crc32;
                    j8 = j2;
                    i2 = 65536;
                } catch (DataFormatException e) {
                    throw new Fatal("Архив повреждён: " + e.getMessage());
                }
            } catch (Throwable th) {
                inflater.end();
                throw th;
            }
        }
        long j11 = j9;
        int remaining = inflater.getRemaining();
        if (remaining > 0) {
            zipStream.unread(bArr3, i3 - remaining, remaining);
        }
        inflater.end();
        if ((entry.flags & 8) == 0) {
            return j11;
        }
        long u32 = zipStream.u32();
        if (u32 == 134695760) {
            u32 = zipStream.u32();
        }
        if (entry.zip64) {
            zipStream.u64();
            zipStream.u64();
        } else {
            zipStream.u32();
            zipStream.u32();
        }
        entry.crc = u32;
        entry.usize = j11;
        return j11;
    }

    /* JADX WARN: Code restructure failed: missing block: B:35:0x009d, code lost:
    
        r7 = java.lang.Math.min(r10, r4 - 1);
        r10 = r10 - r7;
     */
    /* JADX WARN: Code restructure failed: missing block: B:36:0x00a7, code lost:
    
        if (r25 == null) goto L49;
     */
    /* JADX WARN: Code restructure failed: missing block: B:37:0x00a9, code lost:
    
        r25.write(r6, 0, r10);
        r26.update(r6, 0, r10);
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private long storedUntilDescriptor(ru.stalker.ts.GameDownload.Entry r23, ru.stalker.ts.GameDownload.ZipStream r24, java.io.OutputStream r25, java.util.zip.CRC32 r26, java.lang.String r27, long r28) throws java.io.IOException {
        /*
            Method dump skipped, instructions count: 201
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.ts.GameDownload.storedUntilDescriptor(ru.stalker.ts.GameDownload$Entry, ru.stalker.ts.GameDownload$ZipStream, java.io.OutputStream, java.util.zip.CRC32, java.lang.String, long):long");
    }

    private static long le32(byte[] bArr, int i) {
        return ((bArr[i + 3] & 255) << 24) | (bArr[i] & 255) | ((bArr[i + 1] & 255) << 8) | ((bArr[i + 2] & 255) << 16);
    }

    private String urlFor(Item item) throws IOException {
        String str;
        String str2 = this.yandexKey;
        if (str2 == null) {
            return item.url;
        }
        String enc = enc(str2);
        if (item.path == null || item.path.isEmpty()) {
            str = "";
        } else {
            str = "&path=" + enc(item.path);
        }
        String optString = yandexJson("https://cloud-api.yandex.net/v1/disk/public/resources/download?public_key=" + enc + str).optString("href");
        if (optString.isEmpty()) {
            throw new IOException("Яндекс Диск не выдал ссылку на файл");
        }
        return optString;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r6v0, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r6v1, types: [java.net.HttpURLConnection] */
    /* JADX WARN: Type inference failed for: r6v8, types: [java.net.HttpURLConnection] */
    private JSONObject yandexJson(String str) throws IOException {
        try {
            try {
                str = open((String) str, 0L);
                try {
                    InputStream inputStream = str.getInputStream();
                    try {
                        JSONObject jSONObject = new JSONObject(new String(readAll(inputStream), StandardCharsets.UTF_8));
                        if (inputStream != null) {
                            inputStream.close();
                        }
                        return jSONObject;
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
                } catch (JSONException unused) {
                    throw new IOException("непонятный ответ Яндекс Диска");
                }
            } catch (HttpError e) {
                if (e.code == 404) {
                    throw new Fatal("Яндекс Диск не нашёл файл по ссылке. Проверьте, что ссылка публичная и не удалена.");
                }
                if (e.code == 400) {
                    throw new Fatal("Это ссылка на ваш личный Диск, а не публичная. В Яндекс Диске нажмите на папке «Поделиться» → «Скопировать ссылку» и вставьте её сюда.");
                }
                if (e.code == 403 || e.code == 410) {
                    throw new Fatal("Яндекс Диск закрыл доступ к ссылке (" + e.code + ").");
                }
                throw e;
            }
        } finally {
            str.disconnect();
        }
    }

    static final class HttpError extends IOException {
        final int code;

        HttpError(int i, String str) {
            super("сервер ответил " + i);
            this.code = i;
        }
    }

    private HttpURLConnection open(String str, long j) throws IOException {
        String str2;
        if (j > 0) {
            str2 = "bytes=" + j + "-";
        } else {
            str2 = null;
        }
        return open(str, str2);
    }

    private HttpURLConnection open(String str, String str2) throws IOException {
        for (int i = 0; i < 10; i++) {
            check();
            HttpURLConnection open = Channel.open(str);
            open.setInstanceFollowRedirects(false);
            open.setConnectTimeout(20000);
            open.setReadTimeout(60000);
            open.setRequestProperty("User-Agent", "Mozilla/5.0 (Linux; Android) StalkerMobile");
            open.setRequestProperty("Accept-Encoding", "identity");
            if (str2 != null) {
                open.setRequestProperty("Range", str2);
            }
            this.active = open;
            try {
                int responseCode = open.getResponseCode();
                if (responseCode >= 300 && responseCode < 400 && responseCode != 304) {
                    String headerField = open.getHeaderField("Location");
                    open.disconnect();
                    if (headerField == null) {
                        throw new IOException("переадресация без адреса");
                    }
                    str = new URL(new URL(str), headerField).toString();
                } else {
                    if (responseCode != 416 || str2 == null) {
                        if (responseCode < 400) {
                            return open;
                        }
                        open.disconnect();
                        if (responseCode == 429 && str.startsWith(YA)) {
                            throw new Fatal("Яндекс Диск исчерпал лимит скачиваний по этой ссылке на сегодня. Попробуйте завтра или опубликуйте копию заново (новая ссылка).");
                        }
                        if (responseCode == 404 || responseCode == 403 || responseCode == 401 || responseCode == 410) {
                            HttpError httpError = new HttpError(responseCode, str);
                            if (this.yandexKey != null) {
                                throw httpError;
                            }
                            throw new Fatal("Файл недоступен по ссылке (сервер ответил " + responseCode + ").");
                        }
                        throw new HttpError(responseCode, str);
                    }
                    open.disconnect();
                    str2 = null;
                }
            } catch (IOException e) {
                check();
                throw e;
            }
        }
        throw new IOException("слишком много переадресаций");
    }

    private long remoteSize(String str) throws IOException {
        int i = 0;
        while (true) {
            try {
                return remoteSizeOnce(str);
            } catch (IOException e) {
                if (!busy(e)) {
                    throw e;
                }
                busyWait(i);
                i++;
            }
        }
    }

    private static boolean busy(IOException iOException) {
        if (!(iOException instanceof HttpError)) {
            return false;
        }
        HttpError httpError = (HttpError) iOException;
        return httpError.code == 503 || httpError.code == 429;
    }

    private void busyWait(int i) throws Cancelled {
        for (int min = Math.min(30, i * 5) + 30; min > 0; min--) {
            check();
            this.ui.onStatus("Сервер раздачи занят другими игроками — ждём свободного места, загрузка продолжится сама (" + min + " с)…");
            try {
                Thread.sleep(1000L);
            } catch (InterruptedException unused) {
                throw new Cancelled();
            }
        }
    }

    private long remoteSizeOnce(String str) throws IOException {
        HttpURLConnection open = open(str, "bytes=0-0");
        try {
            if (!header(open, "Content-Type").startsWith("text/html")) {
                return open.getResponseCode() == 206 ? totalLength(open, 0L) : open.getContentLengthLong();
            }
            throw new Fatal("По адресу " + str + " нет архива (пришла веб-страница).");
        } finally {
            open.disconnect();
        }
    }

    private static long totalLength(HttpURLConnection httpURLConnection, long j) {
        int lastIndexOf;
        String headerField = httpURLConnection.getHeaderField("Content-Range");
        if (headerField != null && (lastIndexOf = headerField.lastIndexOf(47)) > 0) {
            try {
                return Long.parseLong(headerField.substring(lastIndexOf + 1).trim());
            } catch (NumberFormatException unused) {
            }
        }
        long contentLengthLong = httpURLConnection.getContentLengthLong();
        if (contentLengthLong <= 0) {
            return -1L;
        }
        if (httpURLConnection.getHeaderField("Content-Range") == null) {
            j = 0;
        }
        return contentLengthLong + j;
    }

    private void check() throws Cancelled {
        if (this.stop.get()) {
            throw new Cancelled();
        }
    }

    private void retryPause(int i, IOException iOException) throws IOException {
        if (i >= MAX_RETRIES) {
            throw new Fatal("Не получается скачать: " + iOException.getMessage());
        }
        for (int min = Math.min(30, (i * 2) + 2); min > 0; min--) {
            check();
            this.ui.onStatus("Связь прервалась (" + iOException.getMessage() + "), повтор через " + min + " с…");
            try {
                Thread.sleep(1000L);
            } catch (InterruptedException unused) {
                throw new Cancelled();
            }
        }
    }

    private static boolean noSpace(IOException iOException) {
        String valueOf = String.valueOf(iOException.getMessage());
        return valueOf.contains("ENOSPC") || valueOf.contains("No space left");
    }

    private void checkSpace(long j) throws Fatal {
        long usableSpace = this.dir.getUsableSpace();
        if (j <= 0 || usableSpace >= 209715200 + j) {
            return;
        }
        throw new Fatal(String.format(Locale.ROOT, "Не хватает места: нужно ещё %.1f ГБ, свободно %.1f ГБ", Double.valueOf(j / 1.0E9d), Double.valueOf(usableSpace / 1.0E9d)).replace('.', ',') + ". Освободите место и нажмите «Скачать» снова.");
    }

    private void progress(String str, long j, long j2) {
        long currentTimeMillis = System.currentTimeMillis();
        if (currentTimeMillis - this.lastReport < 250) {
            return;
        }
        this.lastReport = currentTimeMillis;
        this.ui.onProgress(str, j, j2);
    }

    private static String header(HttpURLConnection httpURLConnection, String str) {
        String headerField = httpURLConnection.getHeaderField(str);
        return headerField == null ? "" : headerField.toLowerCase(Locale.ROOT);
    }

    private static String lastSegment(String str) {
        int lastIndexOf = str.lastIndexOf(47);
        return lastIndexOf >= 0 ? str.substring(lastIndexOf + 1) : str;
    }

    private static String enc(String str) {
        try {
            return URLEncoder.encode(str, "UTF-8");
        } catch (Exception unused) {
            return str;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static long le64(byte[] bArr, int i) {
        long j = 0;
        for (int i2 = 7; i2 >= 0; i2--) {
            j = (j << 8) | (bArr[i + i2] & 255);
        }
        return j;
    }

    private static byte[] readAll(InputStream inputStream) throws IOException {
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        byte[] bArr = new byte[16384];
        while (true) {
            int read = inputStream.read(bArr);
            if (read <= 0) {
                return byteArrayOutputStream.toByteArray();
            }
            byteArrayOutputStream.write(bArr, 0, read);
        }
    }

    private static final class ZipStream extends InputStream {
        private byte[] back = new byte[0];
        private int backLen;
        private int backPos;
        private final InputStream in;
        long pos;

        ZipStream(InputStream inputStream, long j) {
            this.in = new BufferedInputStream(inputStream, 262144);
            this.pos = j;
        }

        void unread(byte[] bArr, int i, int i2) {
            int i3 = (this.backLen - this.backPos) + i2;
            byte[] bArr2 = new byte[i3];
            System.arraycopy(bArr, i, bArr2, 0, i2);
            byte[] bArr3 = this.back;
            int i4 = this.backPos;
            System.arraycopy(bArr3, i4, bArr2, i2, this.backLen - i4);
            this.back = bArr2;
            this.backPos = 0;
            this.backLen = i3;
            this.pos -= i2;
        }

        @Override // java.io.InputStream
        public int read() throws IOException {
            byte[] bArr = new byte[1];
            if (read(bArr, 0, 1) <= 0) {
                return -1;
            }
            return bArr[0] & 255;
        }

        @Override // java.io.InputStream
        public int read(byte[] bArr, int i, int i2) throws IOException {
            int read;
            int i3 = this.backPos;
            int i4 = this.backLen;
            if (i3 < i4) {
                read = Math.min(i2, i4 - i3);
                System.arraycopy(this.back, this.backPos, bArr, i, read);
                this.backPos += read;
            } else {
                read = this.in.read(bArr, i, i2);
                if (read <= 0) {
                    return -1;
                }
            }
            this.pos += read;
            return read;
        }

        byte[] bytes(int i) throws IOException {
            byte[] bArr = new byte[i];
            int i2 = 0;
            while (i2 < i) {
                int read = read(bArr, i2, i - i2);
                if (read <= 0) {
                    throw new IOException("архив оборвался");
                }
                i2 += read;
            }
            return bArr;
        }

        int u16() throws IOException {
            byte[] bytes = bytes(2);
            return ((bytes[1] & 255) << 8) | (bytes[0] & 255);
        }

        long u32() throws IOException {
            byte[] bytes = bytes(4);
            return (bytes[0] & 255) | ((bytes[1] & 255) << 8) | ((bytes[2] & 255) << 16) | ((255 & bytes[3]) << 24);
        }

        long u64() throws IOException {
            return GameDownload.le64(bytes(8), 0);
        }

        @Override // java.io.InputStream, java.io.Closeable, java.lang.AutoCloseable
        public void close() throws IOException {
            this.in.close();
        }
    }
}
