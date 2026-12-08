package ru.stalker.anomaly;

import android.content.SharedPreferences;
import android.net.Uri;
import java.io.BufferedInputStream;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.io.RandomAccessFile;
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
import ru.stalker.anomaly.SevenZip;

/* loaded from: classes.dex */
final class GameDownload {
    private static final long GAME_BYTES = 17200000000L;
    private static final String IP_FILES = "http://64.188.91.228/files/";
    private static final int MAX_RETRIES = 40;
    private static final String NO_SPACE = "На телефоне закончилось место. Освободите место и нажмите «Скачать» — загрузка продолжится.";
    static final String PART_PREFIX = ".download_";
    private static final String SITE_FILES = "https://stalker-mobile.ru/files/";
    private static final long SNAPSHOT_EVERY = 268435456;
    private static final long SNAPSHOT_MIN = 16777216;
    private static final long SNAPSHOT_PERIOD_MS = 60000;
    private static final String YA = "https://cloud-api.yandex.net/v1/disk/public/resources";
    private volatile HttpURLConnection active;
    private final File dir;
    private long lastReport;
    private final String link;
    private final SharedPreferences prefs;
    private int siteFails;
    private final AtomicBoolean stop;
    private final Listener ui;
    private String yandexKey;
    private static final String[] DIRECT_FILES = {"db/configs/ai.db0", "db/configs/configs.db0", "db/configs/scripts.db0", "db/configs/spawns.db0", "db/files.db0", "db/levels/level_jupiter.db0", "db/levels/level_jupiter_underground.db0", "db/levels/level_k00_marsh.db0", "db/levels/level_k01_darkscape.db0", "db/levels/level_k02_trucks_cemetery.db0", "db/levels/level_l01_escape.db0", "db/levels/level_l02_garbage.db0", "db/levels/level_l03_agroprom.db0", "db/levels/level_l03u_agr_underground.db0", "db/levels/level_l04_darkvalley.db0", "db/levels/level_l04u_labx18.db0", "db/levels/level_l05_bar.db0", "db/levels/level_l06_rostok.db0", "db/levels/level_l07_military.db0", "db/levels/level_l08_yantar.db0", "db/levels/level_l08u_brainlab.db0", "db/levels/level_l09_deadcity.db0", "db/levels/level_l10_limansk.db0", "db/levels/level_l10_radar.db0", "db/levels/level_l10_red_forest.db0", "db/levels/level_l10u_bunker.db0", "db/levels/level_l11_hospital.db0", "db/levels/level_l11_pripyat.db0", "db/levels/level_l12_stancia.db0", "db/levels/level_l12_stancia_2.db0", "db/levels/level_l12u_control_monolith.db0", "db/levels/level_l12u_sarcofag.db0", "db/levels/level_l13_generators.db0", "db/levels/level_l13u_warlab.db0", "db/levels/level_labx8.db0", "db/levels/level_pripyat.db0", "db/levels/level_y04_pole.db0", "db/levels/level_zaton.db0", "db/levels/levels.db0", "db/meshes/anims.db0", "db/meshes/meshes.db0", "db/meshes/meshes_actors.db0", "db/meshes/meshes_dynamics.db0", "db/meshes/meshes_weapons.db0", "db/shaders.db0", "db/sounds/sounds.db0", "db/sounds/sounds_ambient.db0", "db/sounds/sounds_music.db0", "db/sounds/sounds_voices.db0", "db/textures/textures.db0", "db/textures/textures.db1", "db/textures/textures.db2", "db/textures/textures.db3", "db/textures/textures.db4", "db/textures/textures_actors.db0", "db/textures/textures_actors.db1", "db/textures/textures_concrete.db0", "db/textures/textures_concrete.db1", "db/textures/textures_detail.db0", "db/textures/textures_metal.db0", "db/textures/textures_metal.db1", "db/textures/textures_sky.db0", "db/textures/textures_stone.db0", "db/textures/textures_ui.db0", "db/textures/textures_weapons.db0", "db/textures/textures_weapons.db1", "db/textures/textures_weapons.db2"};
    private static final String[] DIRECT_OPTIONAL = new String[0];
    private static final String[] GAME_DIRS = {"db", "db/configs", "db/levels", "db/meshes", "db/sounds", "db/textures"};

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
        String str2 = lowerCase.split("/")[r3.length - 1];
        if (!str2.matches(".*\\.db\\d")) {
            return null;
        }
        if (str2.equals("files.db0") || str2.equals("shaders.db0")) {
            return "db/" + str2;
        }
        if (str2.matches("(ai|configs|scripts|spawns)\\.db\\d")) {
            return "db/configs/" + str2;
        }
        if (str2.startsWith("level_") || str2.matches("levels\\.db\\d")) {
            return "db/levels/" + str2;
        }
        if (str2.startsWith("anims") || str2.startsWith("meshes")) {
            return "db/meshes/" + str2;
        }
        if (str2.startsWith("sounds")) {
            return "db/sounds/" + str2;
        }
        if (!str2.startsWith("textures")) {
            return null;
        }
        return "db/textures/" + str2;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public File target(String str) {
        File file = new File(this.dir, str);
        File parentFile = file.getParentFile();
        if (parentFile != null && !parentFile.isDirectory()) {
            parentFile.mkdirs();
        }
        return file;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static File partOf(File file) {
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
                if (resolve != null && resolve.name.toLowerCase(Locale.ROOT).endsWith(".7z")) {
                    download7z(resolve);
                    List<String> missingArchives = GameFiles.missingArchives(this.dir);
                    if (!missingArchives.isEmpty()) {
                        throw new Fatal("Распаковка закончилась, но не хватает архивов: " + missingArchives.size() + " (" + String.join(", ", missingArchives.subList(0, Math.min(6, missingArchives.size()))) + "). Нужен полный архив «Аномалии» 1.5.3.");
                    }
                } else if (resolve != null) {
                    downloadZip(resolve);
                } else {
                    downloadFolder(arrayList);
                }
                String checkArchives = GameFiles.checkArchives(this.dir);
                if (checkArchives == null) {
                    return;
                }
                throw new Fatal("Загрузка закончилась, но набор файлов неполный. Проверьте, что по ссылке лежит папка db «Аномалии» 1.5.3 целиком.\n\n" + checkArchives);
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

    private Item resolve(List<Item> list) throws IOException {
        Uri parse = Uri.parse(this.link);
        String lowerCase = parse.getScheme() == null ? "" : parse.getScheme().toLowerCase(Locale.ROOT);
        String lowerCase2 = parse.getHost() != null ? parse.getHost().toLowerCase(Locale.ROOT) : "";
        if (!lowerCase.equals("https") && !lowerCase.equals("http")) {
            throw new Fatal("Нужна ссылка, которая начинается с https://");
        }
        if (lowerCase2.contains("disk.yandex.") || lowerCase2.equals("yadi.sk") || lowerCase2.endsWith(".yadi.sk")) {
            return resolveYandex(list);
        }
        if (lowerCase2.endsWith("drive.google.com") || lowerCase2.endsWith("docs.google.com") || lowerCase2.endsWith("drive.usercontent.google.com")) {
            return resolveGoogle(parse);
        }
        return resolveDirect(parse, list);
    }

    private Item resolveYandex(List<Item> list) throws IOException {
        String str = this.link;
        this.yandexKey = str;
        JSONObject yandexJson = yandexJson("https://cloud-api.yandex.net/v1/disk/public/resources?limit=1000&public_key=" + enc(str));
        if ("file".equals(yandexJson.optString("type"))) {
            String optString = yandexJson.optString("name");
            String lowerCase = optString.toLowerCase(Locale.ROOT);
            if (!lowerCase.endsWith(".zip") && !lowerCase.endsWith(".7z")) {
                throw new Fatal("По ссылке один файл (" + optString + "). Нужна ссылка на папку с «Аномалией», на zip-архив или на архив 7z с ModDB.");
            }
            Item item = new Item();
            item.name = optString;
            item.size = yandexJson.optLong("size", -1L);
            item.path = "";
            return item;
        }
        Item yandexDir = yandexDir(yandexJson, list, 0);
        if (list.isEmpty() && yandexDir == null) {
            throw new Fatal("В папке на Яндекс Диске не нашлось файлов «Аномалии» (папка db) и zip-архива с ними.");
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
                    if (!lowerCase.equals("bin") && !lowerCase.equals("appdata") && !lowerCase.equals("tools") && !lowerCase.equals("gamedata") && !lowerCase.equals("mods") && !lowerCase.equals("addons") && !lowerCase.equals("openxray")) {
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
                    } else if (item == null && (lowerCase.endsWith(".zip") || lowerCase.endsWith(".7z"))) {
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
            throw new Fatal("Папку Гугл Диска так не скачать. Упакуйте папку db «Аномалии» в один zip, откройте к нему доступ по ссылке и вставьте ссылку на этот zip.");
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

    /* JADX WARN: Can't wrap try/catch for region: R(23:11|(3:12|13|(4:15|16|17|18))|(3:157|158|(1:160)(18:161|162|21|22|23|(3:120|121|(17:123|124|125|(5:128|129|130|(1:133)(1:132)|126)|148|(1:135)|28|29|30|31|(2:33|(3:45|(1:114)(1:55)|(2:112|113)(1:(2:70|(2:110|111)(2:84|(11:86|(1:88)(1:107)|89|(1:91)(1:106)|92|(1:94)|95|96|(3:98|(1:103)(2:100|101)|102)|104|105)(2:108|109))))))(1:116)|115|(1:47)|114|(1:57)|112|113))|27|28|29|30|31|(0)(0)|115|(0)|114|(0)|112|113))|20|21|22|23|(1:25)|120|121|(0)|27|28|29|30|31|(0)(0)|115|(0)|114|(0)|112|113) */
    /* JADX WARN: Can't wrap try/catch for region: R(25:11|12|13|(4:15|16|17|18)|(3:157|158|(1:160)(18:161|162|21|22|23|(3:120|121|(17:123|124|125|(5:128|129|130|(1:133)(1:132)|126)|148|(1:135)|28|29|30|31|(2:33|(3:45|(1:114)(1:55)|(2:112|113)(1:(2:70|(2:110|111)(2:84|(11:86|(1:88)(1:107)|89|(1:91)(1:106)|92|(1:94)|95|96|(3:98|(1:103)(2:100|101)|102)|104|105)(2:108|109))))))(1:116)|115|(1:47)|114|(1:57)|112|113))|27|28|29|30|31|(0)(0)|115|(0)|114|(0)|112|113))|20|21|22|23|(1:25)|120|121|(0)|27|28|29|30|31|(0)(0)|115|(0)|114|(0)|112|113) */
    /* JADX WARN: Code restructure failed: missing block: B:118:0x00cb, code lost:
    
        r12 = r6;
        r6 = r17;
     */
    /* JADX WARN: Code restructure failed: missing block: B:154:0x00e5, code lost:
    
        r12 = r16;
     */
    /* JADX WARN: Code restructure failed: missing block: B:156:0x00d2, code lost:
    
        r16 = 0;
     */
    /* JADX WARN: Removed duplicated region for block: B:116:0x011f  */
    /* JADX WARN: Removed duplicated region for block: B:123:0x0099 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:33:0x00f1  */
    /* JADX WARN: Removed duplicated region for block: B:47:0x0125  */
    /* JADX WARN: Removed duplicated region for block: B:57:0x0143  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private ru.stalker.anomaly.GameDownload.Item resolveDirect(android.net.Uri r21, java.util.List<ru.stalker.anomaly.GameDownload.Item> r22) throws java.io.IOException {
        /*
            Method dump skipped, instructions count: 645
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.anomaly.GameDownload.resolveDirect(android.net.Uri, java.util.List):ru.stalker.anomaly.GameDownload$Item");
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

    private void downloadFolder(List<Item> list) throws IOException {
        int i;
        long j = 0;
        long j2 = 0;
        long j3 = 0;
        for (Item item : list) {
            if (item.size > 0) {
                j3 += item.size;
            }
            File target = target(item.name);
            j2 += (item.size <= 0 || target.length() != item.size) ? Math.max(0L, partOf(target).length()) : item.size;
        }
        if (j3 > 60000000000L) {
            throw new Fatal(String.format(Locale.ROOT, "По ссылке, похоже, не папка игры: сервер на каждый файл папки db отвечает одним и тем же файлом (всего вышло бы %.0f ГБ, а «Аномалия» весит около 17 ГБ). Если это ссылка на архив .7z (например, зеркало ModDB), вставьте прямую ссылку на сам файл архива.", Double.valueOf(j3 / 1.0E9d)));
        }
        if (j3 > 0) {
            checkSpace(j3 - j2);
        }
        for (Item item2 : list) {
            File target2 = target(item2.name);
            if (item2.size <= j || target2.length() != item2.size) {
                long j4 = j2;
                File partOf = partOf(target2);
                int i2 = 0;
                int i3 = 0;
                while (true) {
                    check();
                    long length = partOf.length();
                    Item item3 = item2;
                    long j5 = j4;
                    try {
                        long downloadFile = j5 + (downloadFile(item3, partOf, j5, j3) - length);
                        if (target2.exists() && !target2.delete()) {
                            throw new Fatal("Не удалось заменить " + String.valueOf(target2));
                        }
                        if (!partOf.renameTo(target2)) {
                            throw new Fatal("Не удалось сохранить " + String.valueOf(target2));
                        }
                        j2 = downloadFile;
                    } catch (Cancelled e) {
                        throw e;
                    } catch (Fatal e2) {
                        throw e2;
                    } catch (IOException e3) {
                        if (noSpace(e3)) {
                            throw new Fatal(NO_SPACE);
                        }
                        long length2 = partOf.length() - length;
                        long j6 = j5 + length2;
                        if (length2 > 1048576) {
                            i = 0;
                            i2 = 0;
                        } else {
                            i = i3;
                        }
                        if (e3 instanceof HttpError) {
                            HttpError httpError = (HttpError) e3;
                            if (httpError.code >= 500) {
                                i2++;
                                if (i2 >= 8) {
                                    throw new Fatal("Диск раз за разом отказывает с одного и того же места (сервер ответил " + httpError.code + "). Попробуйте позже или опубликуйте копию игры заново и вставьте новую ссылку.");
                                }
                            } else {
                                continue;
                            }
                        }
                        int i4 = i + 1;
                        retryPause(i, e3);
                        j4 = j6;
                        i3 = i4;
                        j = 0;
                        item2 = item3;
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

    private void download7z(Item item) throws IOException {
        SevenZip sevenZip = null;
        int i = 0;
        final String urlFor = urlFor(item);
        while (sevenZip == null) {
            check();
            try {
                this.ui.onStatus("Читаю оглавление архива…");
                sevenZip = SevenZip.read(new SevenZip.Ranges() { // from class: ru.stalker.anomaly.GameDownload$$ExternalSyntheticLambda0
                    @Override // ru.stalker.anomaly.SevenZip.Ranges
                    public final InputStream open(long j, long j2) {
                        return GameDownload.this.m266lambda$download7z$0$rustalkeranomalyGameDownload(urlFor, j, j2);
                    }
                });
            } catch (Cancelled e) {
                throw e;
            } catch (Fatal e2) {
                throw e2;
            } catch (IOException e3) {
                int i2 = i + 1;
                retryPause(i, e3);
                if (this.yandexKey != null) {
                    urlFor = urlFor(item);
                }
                i = i2;
            }
        }
        ArrayList<SevenZip.Folder> arrayList = new ArrayList();
        long j = 0;
        long j2 = 0;
        for (SevenZip.Folder folder : sevenZip.folders) {
            boolean z = false;
            boolean z2 = false;
            for (SevenZip.Entry entry : folder.files) {
                String targetOf = targetOf(entry.name);
                if (targetOf != null) {
                    z = true;
                    if (new File(this.dir, targetOf).length() != entry.size) {
                        j += entry.size;
                        z2 = true;
                    }
                }
            }
            if (z && z2) {
                if (!folder.supported()) {
                    throw new Fatal("Архив сжат неподдерживаемым способом. Нужен архив «Аномалии» 1.5.3 с ModDB.");
                }
                arrayList.add(folder);
                j2 += folder.packSize;
            }
        }
        if (arrayList.isEmpty()) {
            return;
        }
        checkSpace(j + 209715200);
        String str = "dl_7z_" + Integer.toHexString(this.link.hashCode());
        long j3 = 0;
        for (SevenZip.Folder folder2 : arrayList) {
            String str2 = str + "_" + folder2.index + "_" + folder2.packSize;
            long j4 = j2;
            unpackFolder(item, folder2, str2, j3, j4);
            this.prefs.edit().remove(str2).apply();
            j3 += folder2.packSize;
            j2 = j4;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* renamed from: rangeStream, reason: merged with bridge method [inline-methods] */
    public InputStream m266lambda$download7z$0$rustalkeranomalyGameDownload(String str, long j, long j2) throws IOException {
        HttpURLConnection open = open(str, "bytes=" + j + "-" + ((j + j2) - 1));
        if (open.getResponseCode() != 206 && j > 0) {
            open.disconnect();
            throw new Fatal("Сервер с архивом не умеет отдавать часть файла — 7z так не скачать. Нужна другая ссылка.");
        }
        if (header(open, "Content-Type").startsWith("text/html")) {
            open.disconnect();
            throw new Fatal("Вместо архива пришла веб-страница. Нужна прямая ссылка на файл .7z.");
        }
        return new InputStream(j2, open.getInputStream(), open) { // from class: ru.stalker.anomaly.GameDownload.1
            long left;
            final /* synthetic */ HttpURLConnection val$c;
            final /* synthetic */ long val$len;
            final /* synthetic */ InputStream val$raw;

            {
                this.val$len = j2;
                this.val$raw = r4;
                this.val$c = open;
                this.left = j2;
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
                if (this.left <= 0) {
                    return -1;
                }
                GameDownload.this.check();
                int read = this.val$raw.read(bArr, i, (int) Math.min(i2, this.left));
                if (read > 0) {
                    this.left -= read;
                }
                return read;
            }

            @Override // java.io.InputStream, java.io.Closeable, java.lang.AutoCloseable
            public void close() {
                this.val$c.disconnect();
            }
        };
    }

    /* JADX INFO: Access modifiers changed from: private */
    public File snapshotFile(String str, int i) {
        String str2;
        File file = this.dir;
        String hexString = Integer.toHexString(str.hashCode());
        if (i < 0) {
            str2 = "";
        } else {
            str2 = "_" + i;
        }
        return new File(file, ".download_7z_state_" + hexString + str2);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void deleteSnapshots(String str) {
        for (int i = -1; i <= 1; i++) {
            snapshotFile(str, i).delete();
        }
    }

    /* JADX WARN: Can't wrap try/catch for region: R(4:(11:4|5|6|(1:8)(1:125)|9|(7:11|(1:13)|14|15|16|17|(1:19)(3:110|111|112))(1:124)|20|21|22|23|(4:102|103|104|91)(21:25|26|27|28|29|30|31|32|33|34|35|36|37|38|39|40|41|(3:43|44|45)(3:63|64|65)|(1:47)|48|49))|22|23|(0)(0)) */
    /* JADX WARN: Code restructure failed: missing block: B:106:0x0185, code lost:
    
        r0 = e;
     */
    /* JADX WARN: Code restructure failed: missing block: B:107:0x0186, code lost:
    
        r18 = r7;
        r20 = r13;
        r21 = r14;
        r16 = r15;
        r15 = r9;
        r13 = r11;
        r11 = r1;
     */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Removed duplicated region for block: B:102:0x00c3 A[SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:25:0x00d5 A[SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:55:0x016d A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:62:? A[Catch: IOException -> 0x0176, Fatal -> 0x0178, Cancelled -> 0x017a, SYNTHETIC, TRY_LEAVE, TryCatch #15 {Cancelled -> 0x017a, Fatal -> 0x0178, IOException -> 0x0176, blocks: (B:47:0x013d, B:48:0x0140, B:61:0x0175, B:60:0x0172), top: B:28:0x00e2 }] */
    /* JADX WARN: Removed duplicated region for block: B:86:0x019a  */
    /* JADX WARN: Removed duplicated region for block: B:93:0x01b3 A[SYNTHETIC] */
    /* JADX WARN: Type inference failed for: r0v11, types: [android.content.SharedPreferences$Editor] */
    /* JADX WARN: Type inference failed for: r0v2, types: [android.content.SharedPreferences] */
    /* JADX WARN: Type inference failed for: r0v29, types: [android.content.SharedPreferences$Editor] */
    /* JADX WARN: Type inference failed for: r11v0 */
    /* JADX WARN: Type inference failed for: r11v1, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r11v2 */
    /* JADX WARN: Type inference failed for: r11v3 */
    /* JADX WARN: Type inference failed for: r11v4 */
    /* JADX WARN: Type inference failed for: r11v5, types: [ru.stalker.anomaly.GameDownload] */
    /* JADX WARN: Type inference failed for: r11v6 */
    /* JADX WARN: Type inference failed for: r11v7 */
    /* JADX WARN: Type inference failed for: r13v0 */
    /* JADX WARN: Type inference failed for: r13v1 */
    /* JADX WARN: Type inference failed for: r13v10 */
    /* JADX WARN: Type inference failed for: r13v11 */
    /* JADX WARN: Type inference failed for: r13v12 */
    /* JADX WARN: Type inference failed for: r13v2 */
    /* JADX WARN: Type inference failed for: r13v3 */
    /* JADX WARN: Type inference failed for: r13v4 */
    /* JADX WARN: Type inference failed for: r13v5 */
    /* JADX WARN: Type inference failed for: r13v6 */
    /* JADX WARN: Type inference failed for: r15v0, types: [long[]] */
    /* JADX WARN: Type inference failed for: r15v1 */
    /* JADX WARN: Type inference failed for: r15v2 */
    /* JADX WARN: Type inference failed for: r15v3, types: [ru.stalker.anomaly.GameDownload$FolderWriter] */
    /* JADX WARN: Type inference failed for: r15v4, types: [ru.stalker.anomaly.GameDownload$FolderWriter] */
    /* JADX WARN: Type inference failed for: r15v5 */
    /* JADX WARN: Type inference failed for: r16v0, types: [int[]] */
    /* JADX WARN: Type inference failed for: r16v1 */
    /* JADX WARN: Type inference failed for: r16v2 */
    /* JADX WARN: Type inference failed for: r16v3 */
    /* JADX WARN: Type inference failed for: r1v0 */
    /* JADX WARN: Type inference failed for: r1v1, types: [ru.stalker.anomaly.GameDownload] */
    /* JADX WARN: Type inference failed for: r1v2 */
    /* JADX WARN: Type inference failed for: r1v5, types: [long] */
    /* JADX WARN: Type inference failed for: r1v8 */
    /* JADX WARN: Type inference failed for: r7v10 */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private void unpackFolder(ru.stalker.anomaly.GameDownload.Item r27, ru.stalker.anomaly.SevenZip.Folder r28, java.lang.String r29, final long r30, final long r32) throws java.io.IOException {
        /*
            Method dump skipped, instructions count: 452
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.anomaly.GameDownload.unpackFolder(ru.stalker.anomaly.GameDownload$Item, ru.stalker.anomaly.SevenZip$Folder, java.lang.String, long, long):void");
    }

    private final class FolderWriter {
        private final CRC32 crc = new CRC32();
        private final List<SevenZip.Entry> files;
        private File fin;
        private int idx;
        private boolean opened;
        private FileOutputStream out;
        private File part;
        private long pos;

        FolderWriter(List<SevenZip.Entry> list) {
            this.files = list;
        }

        String currentName() {
            return this.idx < this.files.size() ? GameDownload.lastSegment(this.files.get(this.idx).name) : "";
        }

        private long end(int i) {
            return this.files.get(i).offset + this.files.get(i).size;
        }

        private void target(SevenZip.Entry entry) {
            String targetOf = GameDownload.targetOf(entry.name);
            File file = null;
            File target = targetOf == null ? null : GameDownload.this.target(targetOf);
            this.fin = target;
            if (target != null && target.length() != entry.size) {
                file = GameDownload.partOf(this.fin);
            }
            this.part = file;
        }

        boolean seek(long j) throws IOException {
            this.pos = j;
            this.idx = 0;
            while (this.idx < this.files.size() && end(this.idx) <= j && j > 0) {
                this.idx++;
            }
            this.opened = false;
            if (this.idx >= this.files.size() || j <= this.files.get(this.idx).offset) {
                return true;
            }
            SevenZip.Entry entry = this.files.get(this.idx);
            target(entry);
            this.opened = true;
            this.crc.reset();
            if (this.part == null) {
                return true;
            }
            long j2 = j - entry.offset;
            if (!this.part.isFile() || this.part.length() < j2) {
                return false;
            }
            RandomAccessFile randomAccessFile = new RandomAccessFile(this.part, "rw");
            try {
                randomAccessFile.setLength(j2);
                randomAccessFile.close();
                byte[] bArr = new byte[65536];
                FileInputStream fileInputStream = new FileInputStream(this.part);
                while (true) {
                    try {
                        int read = fileInputStream.read(bArr);
                        if (read <= 0) {
                            fileInputStream.close();
                            this.out = new FileOutputStream(this.part, true);
                            return true;
                        }
                        this.crc.update(bArr, 0, read);
                    } catch (Throwable th) {
                        try {
                            fileInputStream.close();
                        } catch (Throwable th2) {
                            th.addSuppressed(th2);
                        }
                        throw th;
                    }
                }
            } catch (Throwable th3) {
                try {
                    randomAccessFile.close();
                } catch (Throwable th4) {
                    th3.addSuppressed(th4);
                }
                throw th3;
            }
        }

        private void ensureOpen() throws IOException {
            if (this.opened) {
                return;
            }
            target(this.files.get(this.idx));
            this.opened = true;
            this.crc.reset();
            if (this.part != null) {
                this.out = new FileOutputStream(this.part);
                GameDownload.this.ui.onStatus("Распаковываю " + this.fin.getName());
            }
        }

        private void done() throws IOException {
            SevenZip.Entry entry = this.files.get(this.idx);
            FileOutputStream fileOutputStream = this.out;
            if (fileOutputStream != null) {
                fileOutputStream.close();
                this.out = null;
                if (this.part.length() != entry.size) {
                    throw new IOException(this.fin.getName() + ": " + this.part.length() + " байт вместо " + entry.size);
                }
                if (entry.crc >= 0 && this.crc.getValue() != entry.crc) {
                    throw new Fatal(this.fin.getName() + " в архиве повреждён (не сходится контрольная сумма).");
                }
                if (this.fin.exists() && !this.fin.delete()) {
                    throw new Fatal("Не удалось заменить " + String.valueOf(this.fin));
                }
                if (!this.part.renameTo(this.fin)) {
                    throw new Fatal("Не удалось сохранить " + String.valueOf(this.fin));
                }
            }
            this.fin = null;
            this.part = null;
            this.opened = false;
            this.idx++;
        }

        private void completeAtPos() throws IOException {
            while (this.idx < this.files.size() && end(this.idx) == this.pos) {
                ensureOpen();
                done();
            }
        }

        void write(byte[] bArr, int i, int i2) throws IOException {
            while (i2 > 0) {
                completeAtPos();
                if (this.idx >= this.files.size()) {
                    throw new IOException("7z: в блоке больше данных, чем файлов");
                }
                ensureOpen();
                int min = (int) Math.min(i2, end(this.idx) - this.pos);
                FileOutputStream fileOutputStream = this.out;
                if (fileOutputStream != null) {
                    fileOutputStream.write(bArr, i, min);
                    this.crc.update(bArr, i, min);
                }
                long j = this.pos + min;
                this.pos = j;
                i += min;
                i2 -= min;
                if (j == end(this.idx)) {
                    done();
                }
            }
        }

        void sync() throws IOException {
            FileOutputStream fileOutputStream = this.out;
            if (fileOutputStream != null) {
                fileOutputStream.flush();
                this.out.getFD().sync();
            }
        }

        void finish() throws IOException {
            completeAtPos();
            close();
        }

        void close() {
            FileOutputStream fileOutputStream = this.out;
            if (fileOutputStream != null) {
                try {
                    fileOutputStream.close();
                } catch (IOException unused) {
                }
            }
            this.out = null;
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
    /* JADX WARN: Removed duplicated region for block: B:122:0x025d A[Catch: all -> 0x0285, TRY_ENTER, TryCatch #1 {all -> 0x0285, blocks: (B:63:0x017e, B:65:0x0184, B:69:0x018b, B:70:0x01b2, B:71:0x01b3, B:73:0x01b9, B:77:0x01c4, B:78:0x01de, B:79:0x01df, B:81:0x01e5, B:85:0x01ec, B:86:0x0206, B:87:0x0207, B:93:0x020e, B:94:0x0228, B:122:0x025d, B:123:0x0260, B:166:0x0271, B:167:0x0283, B:168:0x0284, B:32:0x00ce), top: B:62:0x017e, inners: #4 }] */
    /* JADX WARN: Removed duplicated region for block: B:124:0x0250 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:128:0x0248 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:135:0x0162 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:142:0x0155  */
    /* JADX WARN: Removed duplicated region for block: B:143:0x0146  */
    /* JADX WARN: Removed duplicated region for block: B:144:0x013c  */
    /* JADX WARN: Removed duplicated region for block: B:47:0x011f A[Catch: all -> 0x00f5, TryCatch #8 {all -> 0x00f5, blocks: (B:149:0x00f0, B:41:0x0101, B:43:0x0109, B:47:0x011f, B:49:0x0140, B:51:0x014a), top: B:148:0x00f0 }] */
    /* JADX WARN: Removed duplicated region for block: B:49:0x0140 A[Catch: all -> 0x00f5, TryCatch #8 {all -> 0x00f5, blocks: (B:149:0x00f0, B:41:0x0101, B:43:0x0109, B:47:0x011f, B:49:0x0140, B:51:0x014a), top: B:148:0x00f0 }] */
    /* JADX WARN: Removed duplicated region for block: B:51:0x014a A[Catch: all -> 0x00f5, TRY_LEAVE, TryCatch #8 {all -> 0x00f5, blocks: (B:149:0x00f0, B:41:0x0101, B:43:0x0109, B:47:0x011f, B:49:0x0140, B:51:0x014a), top: B:148:0x00f0 }] */
    /* JADX WARN: Removed duplicated region for block: B:55:0x015f  */
    /* JADX WARN: Removed duplicated region for block: B:61:0x017c  */
    /* JADX WARN: Removed duplicated region for block: B:95:0x0229  */
    /* JADX WARN: Removed duplicated region for block: B:97:0x0170 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private void streamZip(ru.stalker.anomaly.GameDownload.Item r22, long r23, java.lang.String r25) throws java.io.IOException {
        /*
            Method dump skipped, instructions count: 684
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.anomaly.GameDownload.streamZip(ru.stalker.anomaly.GameDownload$Item, long, java.lang.String):void");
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
    private long storedUntilDescriptor(ru.stalker.anomaly.GameDownload.Entry r23, ru.stalker.anomaly.GameDownload.ZipStream r24, java.io.OutputStream r25, java.util.zip.CRC32 r26, java.lang.String r27, long r28) throws java.io.IOException {
        /*
            Method dump skipped, instructions count: 201
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.anomaly.GameDownload.storedUntilDescriptor(ru.stalker.anomaly.GameDownload$Entry, ru.stalker.anomaly.GameDownload$ZipStream, java.io.OutputStream, java.util.zip.CRC32, java.lang.String, long):long");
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
        if (this.siteFails >= 3 && str.startsWith(SITE_FILES)) {
            str = IP_FILES + str.substring(32);
        }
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
                if (str.startsWith(SITE_FILES)) {
                    this.siteFails = 0;
                }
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
                        if ((responseCode == 410 || responseCode == 404) && str.contains("stalker-mobile.ru/files/anomaly/")) {
                            throw new Fatal("Архив с нашего сервера больше не раздаётся. Вставьте ссылку на свою копию игры: архив .7z или .zip, папку на Яндекс Диске или на своём сервере. Или выберите «От игроков». Например, Anomaly 1.5.3 с ModDB (архив .7z) — или укажите папку с уже скачанной игрой.");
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
                if (str.startsWith(SITE_FILES)) {
                    int i2 = this.siteFails + 1;
                    this.siteFails = i2;
                    if (i2 == 3) {
                        this.ui.onStatus("Сайт не отвечает — качаю с запасного адреса сервера…");
                    }
                }
                throw e;
            }
        }
        throw new IOException("слишком много переадресаций");
    }

    private long remoteSize(String str) throws IOException {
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

    /* JADX INFO: Access modifiers changed from: private */
    public void check() throws Cancelled {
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

    /* JADX INFO: Access modifiers changed from: private */
    public void progress(String str, long j, long j2) {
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

    /* JADX INFO: Access modifiers changed from: private */
    public static String lastSegment(String str) {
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
