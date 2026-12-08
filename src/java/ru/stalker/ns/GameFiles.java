package ru.stalker.ns;

import android.app.ActivityManager;
import android.content.Context;
import android.content.SharedPreferences;
import android.content.pm.PackageInfo;
import android.content.res.AssetManager;
import android.os.Build;
import android.os.Environment;
import android.os.storage.StorageManager;
import android.os.storage.StorageVolume;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.RandomAccessFile;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.StandardCopyOption;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.TreeMap;
import java.util.function.Function;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import java.util.zip.CRC32;
import org.json.JSONObject;
import ru.stalker.hub.NsGithub;
import ru.stalker.hub.TorrentDownload;

/* loaded from: classes.dex */
final class GameFiles {
    static final String FOTO_DIR = "foto";
    static final int FPS_DEFAULT = 4;
    static final String FSGAME = "fsgame_native.ltx";
    static final String FSGAME_FOTO = "fsgame_foto.ltx";
    static final int GFX_DEFAULT = 2;
    static final int LOOK_SMOOTH_DEFAULT = 50;
    static final String MODS_KEEP = ".mods_keep";
    static final int MP_FREE_SKINS = 12;
    static final String OWN_DIR = "openxray";
    static final String OWN_DIR_FOTO = "openxray_foto";
    static final String PREF_FOTO = "foto_mode";
    static final String PREF_FPS = "fps_idx";
    static final String PREF_GFX = "gfx_idx";
    static final String PREF_GFX_APPLIED = "gfx_applied";
    static final String PREF_KEEP_GFX = "keep_gfx";
    static final String PREF_LOOK_SMOOTH = "look_smooth";
    static final String SHARED_MANIFEST = ".overlay_manifest.txt";
    static final String SP_ARENAS_RE = "l02_garbage|l03_agroprom|l05_bar";
    static final String TRACED_TITLE = "Игру остановила другая программа";
    static volatile boolean fotoChosen;
    private static final String[] FOTO_SKIP = {"scripts/ui_main_menu.script", "scripts/ui_load_dialog.script"};
    static final int[] FPS_LIMITS = {30, 45, 60, -1, -2};
    static final String[] FPS_NAMES = {"30", "45", "60", "Экран", "Авто"};
    static final String[] GFX_NAMES = {"Экономно", "Баланс", "Высоко"};
    private static final String[][][] GFX = {new String[][]{new String[]{"r2_ssao", "st_opt_off"}, new String[]{"r2_sun_shafts", "st_opt_off"}, new String[]{"r2_dof_enable", "off"}, new String[]{"r2_volumetric_lights", "off"}, new String[]{"r3_volumetric_smoke", "off"}, new String[]{"r3_dynamic_wet_surfaces", "off"}, new String[]{"r3_water_refl", "st_opt_off"}, new String[]{"r2_steep_parallax", "off"}, new String[]{"r2_ls_bloom_fast", "on"}, new String[]{"r2_soft_water", "off"}, new String[]{"r2_soft_particles", "off"}, new String[]{"r2_smap_size", "1024"}, new String[]{"r2_sun_quality", "st_opt_low"}, new String[]{"r__tf_aniso", "2"}, new String[]{"r__detail_density", "0.8"}}, new String[][]{new String[]{"r2_ssao", "st_opt_off"}, new String[]{"r2_sun_shafts", "st_opt_off"}, new String[]{"r2_dof_enable", "off"}, new String[]{"r2_volumetric_lights", "off"}, new String[]{"r3_volumetric_smoke", "off"}, new String[]{"r3_dynamic_wet_surfaces", "off"}, new String[]{"r3_water_refl", "st_opt_low"}, new String[]{"r2_steep_parallax", "off"}, new String[]{"r2_ls_bloom_fast", "on"}, new String[]{"r2_soft_water", "on"}, new String[]{"r2_soft_particles", "on"}, new String[]{"r2_smap_size", "1536"}, new String[]{"r2_sun_quality", "st_opt_low"}, new String[]{"r__tf_aniso", "4"}, new String[]{"r__detail_density", "0.6"}}, new String[][]{new String[]{"r2_ssao", "st_opt_high"}, new String[]{"r2_sun_shafts", "st_opt_medium"}, new String[]{"r2_dof_enable", "on"}, new String[]{"r2_volumetric_lights", "on"}, new String[]{"r3_volumetric_smoke", "on"}, new String[]{"r3_dynamic_wet_surfaces", "on"}, new String[]{"r3_water_refl", "st_opt_high"}, new String[]{"r2_steep_parallax", "on"}, new String[]{"r2_ls_bloom_fast", "off"}, new String[]{"r2_soft_water", "on"}, new String[]{"r2_soft_particles", "on"}, new String[]{"r2_smap_size", "2048"}, new String[]{"r2_sun_quality", "st_opt_medium"}, new String[]{"r__tf_aniso", "4"}, new String[]{"r__detail_density", "0.3"}}};
    static final String[] NS_IMAGES = {"gamedata.sq_base", "gamedata.sq_base_configs", "gamedata.sq_patch", "gamedata.sq_patch_2"};
    static final String[][] MP_MAPS = {new String[]{"l02_garbage", "Свалка · 16 на 16"}, new String[]{"l03_agroprom", "Агропром · 16 на 16"}, new String[]{"l05_bar", "Бар · 16 на 16"}};
    static final String[][] MP_TYPES = {new String[]{"tdm", "Командный бой"}, new String[]{"dm", "Бой насмерть"}};
    static final String[][] MP_LIMITED = {new String[]{"l02_garbage", "dm,tdm"}, new String[]{"l03_agroprom", "dm,tdm"}, new String[]{"l05_bar", "dm,tdm"}, new String[]{"mp_pool", "dm,tdm"}};

    interface Progress {
        void onProgress(String str);
    }

    static File fotoDir(File file) {
        if (file == null) {
            return null;
        }
        return findDirIgnoreCase(file, FOTO_DIR);
    }

    static int fotoStatus(File file) {
        File fotoDir = fotoDir(file);
        if (fotoDir == null || findIgnoreCase(fotoDir, "foto_base.db") == null) {
            return 0;
        }
        File file2 = new File(fotoDir, ".mod.json");
        if (file2.isFile()) {
            if (!new JSONObject(readText(file2)).optBoolean("complete", true)) {
                return 0;
            }
        }
        return 1;
    }

    static boolean foto(File file) {
        return fotoChosen && file != null && fotoStatus(file) == 1;
    }

    static File fotoLiteDir(File file) {
        File fotoDir = fotoDir(file);
        File findDirIgnoreCase = fotoDir == null ? null : findDirIgnoreCase(fotoDir, "lite");
        if (findDirIgnoreCase == null || findIgnoreCase(findDirIgnoreCase, "foto_weather_lite.db") == null) {
            return null;
        }
        return findDirIgnoreCase;
    }

    static void seedFotoSettings(Context context, File file) throws IOException {
        File file2 = new File(new File(file, OWN_DIR_FOTO), "appdata");
        File file3 = new File(file2, "user.ltx");
        File file4 = new File(new File(file, OWN_DIR), "appdata/user.ltx");
        if (file3.exists()) {
            return;
        }
        mkdirs(file2);
        String readText = file4.isFile() ? readText(file4) : null;
        if (readText != null) {
            writeText(file3, readText);
        }
        if (totalRam(context) / 1048576 >= 8000) {
            return;
        }
        String str = GameSettings.read(file3).get("r__tf_aniso");
        int i = 4;
        if (str != null) {
            try {
                i = Integer.parseInt(str.trim());
            } catch (NumberFormatException unused) {
            }
        }
        if (i > 2) {
            setUserSettings(file3, new String[][]{new String[]{"r__tf_aniso", "2"}});
        }
    }

    static File fsgameFile(File file) {
        return new File(file, foto(file) ? FSGAME_FOTO : FSGAME);
    }

    static File appdata(File file) {
        return new File(ownDir(file), "appdata");
    }

    static String checkMixed(File file, boolean[] zArr) {
        ArrayList arrayList = new ArrayList();
        String str = new String[]{""}[0];
        File findDirIgnoreCase = str.isEmpty() ? file : findDirIgnoreCase(file, str);
        File[] listFiles = findDirIgnoreCase == null ? null : findDirIgnoreCase.listFiles();
        if (listFiles != null) {
            for (File file2 : listFiles) {
                String lowerCase = file2.getName().toLowerCase(Locale.ROOT);
                if (file2.isFile() && lowerCase.matches(".*\\.x?db[0-9a-z]?$")) {
                    boolean isEmpty = str.isEmpty();
                    String name = file2.getName();
                    if (!isEmpty) {
                        name = str + "/" + name;
                    }
                    if (lowerCase.matches(".*\\(\\d+\\).*")) {
                        arrayList.add(name);
                    }
                }
            }
        }
        if (arrayList.isEmpty()) {
            return null;
        }
        return "В папке игры лежат лишние архивы. Движок подключает все архивы папки подряд, они перекрывают друг друга — игра вылетает при загрузке или посреди игры.\n\nПовторные копии — «(1)», «(2)» к имени добавляет браузер или файловый менеджер при повторном скачивании:\n" + lines(arrayList) + "\nЧто сделать: удалите из " + file.getAbsolutePath() + " повторы или скопируйте файлы gamedata.db* заново из своей копии игры в новую пустую папку и выберите её в лаунчере.";
    }

    private static String lines(List<String> list) {
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < list.size() && i < 10; i++) {
            sb.append("— ");
            sb.append(list.get(i));
            sb.append('\n');
        }
        if (list.size() > 10) {
            sb.append("… и ещё ");
            sb.append(list.size() - 10);
            sb.append('\n');
        }
        return sb.toString();
    }

    static File findDirIgnoreCase(File file, String str) {
        File[] listFiles = file.listFiles();
        if (listFiles == null) {
            return null;
        }
        for (File file2 : listFiles) {
            if (file2.isDirectory() && file2.getName().equalsIgnoreCase(str)) {
                return file2;
            }
        }
        return null;
    }

    private GameFiles() {
    }

    static File storageRoot() {
        return Environment.getExternalStorageDirectory();
    }

    static String checkArchives(File file) {
        return checkNsImages(file);
    }

    static File manualSpawn(File file) {
        File[] fileArr = {ownDir(file), file};
        int i = 0;
        while (true) {
            if (i >= 2) {
                return null;
            }
            File findDirIgnoreCase = findDirIgnoreCase(fileArr[i], "gamedata");
            File findDirIgnoreCase2 = findDirIgnoreCase == null ? null : findDirIgnoreCase(findDirIgnoreCase, "spawns");
            File findIgnoreCase = findDirIgnoreCase2 != null ? findIgnoreCase(findDirIgnoreCase2, "all.spawn") : null;
            if (findIgnoreCase != null) {
                return findIgnoreCase;
            }
            i++;
        }
    }

    static int nsImageCount(File file) {
        if (file == null || !file.isDirectory()) {
            return 0;
        }
        int i = 0;
        for (String str : NS_IMAGES) {
            if (findIgnoreCase(file, str) != null) {
                i++;
            }
        }
        return i == NS_IMAGES.length ? MP_FREE_SKINS : i;
    }

    static String nsArchiveHint(File file, boolean z) {
        String str;
        LinkedHashSet linkedHashSet = new LinkedHashSet();
        if (file != null) {
            linkedHashSet.add(file);
            if (file.getParentFile() != null) {
                linkedHashSet.add(file.getParentFile());
            }
        }
        File file2 = new File(storageRoot(), "Download");
        linkedHashSet.add(file2);
        linkedHashSet.add(new File(file2, "Telegram"));
        Pattern compile = Pattern.compile("(?i)(.+\\.(?:7z|zip|rar))\\.(\\d{3})");
        TreeMap treeMap = new TreeMap();
        Iterator it = linkedHashSet.iterator();
        String str2 = null;
        while (it.hasNext()) {
            File file3 = (File) it.next();
            File[] listFiles = file3.listFiles();
            if (listFiles != null) {
                for (File file4 : listFiles) {
                    Matcher matcher = compile.matcher(file4.getName());
                    if (file4.isFile() && matcher.matches()) {
                        ((TreeMap) treeMap.computeIfAbsent(matcher.group(1), new Function() { // from class: ru.stalker.ns.GameFiles$$ExternalSyntheticLambda0
                            @Override // java.util.function.Function
                            public final Object apply(Object obj) {
                                return GameFiles.lambda$nsArchiveHint$0((String) obj);
                            }
                        })).put(Integer.valueOf(Integer.parseInt(matcher.group(2))), Long.valueOf(file4.length()));
                        if (str2 == null) {
                            str2 = file3.getAbsolutePath();
                        }
                    }
                }
            }
        }
        if (treeMap.isEmpty()) {
            return null;
        }
        StringBuilder sb = new StringBuilder(z ? "Рядом лежат части архива из Телеграма (папка " + str2 + "):" : "");
        for (Map.Entry entry : treeMap.entrySet()) {
            TreeMap treeMap2 = (TreeMap) entry.getValue();
            int max = Math.max(((Integer) treeMap2.lastKey()).intValue(), ((String) entry.getKey()).toLowerCase(Locale.ROOT).startsWith("ns-ogsr") ? 8 : 0);
            StringBuilder sb2 = new StringBuilder();
            StringBuilder sb3 = new StringBuilder();
            long longValue = ((Long) treeMap2.firstEntry().getValue()).longValue();
            for (int i = 1; i <= max; i++) {
                Long l = (Long) treeMap2.get(Integer.valueOf(i));
                String format = String.format(Locale.ROOT, ".%03d", Integer.valueOf(i));
                if (l == null) {
                    sb2.append(sb2.length() == 0 ? "" : ", ");
                    sb2.append(format);
                } else if (i < ((Integer) treeMap2.lastKey()).intValue() && l.longValue() < longValue) {
                    sb3.append(sb3.length() == 0 ? "" : ", ");
                    sb3.append(format);
                }
            }
            if (z) {
                str = "\n— ";
            } else {
                str = sb.length() == 0 ? "" : "; ";
            }
            sb.append(str);
            String str3 = (String) entry.getKey();
            if (!z) {
                str3 = "части архива " + str3;
            }
            sb.append(str3);
            sb.append(": найдено ");
            sb.append(treeMap2.size());
            sb.append(" из ");
            sb.append(max);
            if (sb2.length() > 0) {
                sb.append(", нет ");
                sb.append((CharSequence) sb2);
            }
            if (sb3.length() > 0) {
                sb.append(", не докачаны ");
                sb.append((CharSequence) sb3);
            }
        }
        if (z) {
            sb.append("\nЭто один архив, разбитый на части. Все части должны лежать в одной папке и быть докачаны до конца (одного размера, кроме последней); распаковывать только первую (.001) — архиватор сам возьмёт остальные. Если архиватор пишет «найдено 7 архивов из 8» или «неожиданный конец архива» — одной части нет или она не докачана. Распакуйте так, чтобы четыре файла gamedata.sq_* лежали прямо в одной папке, например Download/NS_OGSR, — на это нужно ещё около 34 ГБ сверх самого архива. Проще без архива: «Загрузка игры» → «Скачать солянку» — лаунчер скачает и проверит всё сам.");
        }
        return sb.toString();
    }

    static /* synthetic */ TreeMap lambda$nsArchiveHint$0(String str) {
        return new TreeMap();
    }

    static String nsFromArchive(File file) {
        String lowerCase = file == null ? "" : file.getAbsolutePath().toLowerCase(Locale.ROOT);
        if (!lowerCase.contains(".7z") && !lowerCase.contains("telegram") && !lowerCase.matches(".*\\(\\d+\\).*")) {
            return "";
        }
        return "\n\nПохоже, игра распакована из архива из Телеграма или скопирована второй раз (папка " + file.getAbsolutePath() + "): архив мог быть докачан не до конца или распакован с ошибкой.";
    }

    static String checkNsImages(File file) {
        String[] strArr;
        int i;
        StringBuilder sb = new StringBuilder();
        StringBuilder sb2 = new StringBuilder();
        StringBuilder sb3 = new StringBuilder();
        StringBuilder sb4 = new StringBuilder();
        String[] strArr2 = NS_IMAGES;
        int length = strArr2.length;
        int i2 = 0;
        while (true) {
            if (i2 < length) {
                String str = strArr2[i2];
                File findIgnoreCase = findIgnoreCase(file, str);
                if (findIgnoreCase == null) {
                    sb.append("— нет файла ");
                    sb.append(str);
                    sb.append('\n');
                    strArr = strArr2;
                    i = length;
                } else {
                    try {
                        try {
                            RandomAccessFile randomAccessFile = new RandomAccessFile(findIgnoreCase, "r");
                            try {
                                byte[] bArr = new byte[96];
                                randomAccessFile.readFully(bArr);
                                long j = 0;
                                int i3 = 0;
                                while (i3 < 8) {
                                    j |= (bArr[i3 + 40] & 255) << (i3 * 8);
                                    i3++;
                                    strArr2 = strArr2;
                                    length = length;
                                }
                                strArr = strArr2;
                                i = length;
                                try {
                                    try {
                                        if (bArr[0] == 104 && bArr[1] == 115 && bArr[2] == 113 && bArr[3] == 115) {
                                            if (j < 96) {
                                                sb.append("— ");
                                                sb.append(str);
                                                sb.append(": испорчен заголовок образа\n");
                                            } else if (findIgnoreCase.length() < j) {
                                                sb.append("— ");
                                                sb.append(str);
                                                sb.append(": скачан не до конца, не хватает около ");
                                                sb.append(((j - findIgnoreCase.length()) + 1048575) >> 20);
                                                sb.append(" МБ\n");
                                            } else if (NsGithub.holes(findIgnoreCase)) {
                                                sb2.append(sb2.length() == 0 ? "" : ", ");
                                                sb2.append(str);
                                            } else {
                                                String zeroHoles = NsGithub.zeroHoles(findIgnoreCase);
                                                if (zeroHoles != null) {
                                                    sb4.append("— ");
                                                    sb4.append(str);
                                                    sb4.append(": ");
                                                    sb4.append(zeroHoles);
                                                    sb4.append('\n');
                                                }
                                                for (int i4 = 0; i4 < NsGithub.FILES.length; i4++) {
                                                    if (NsGithub.FILES[i4].equalsIgnoreCase(str) && findIgnoreCase.length() != NsGithub.SIZES[i4]) {
                                                        sb3.append(sb3.length() == 0 ? "" : ", ");
                                                        sb3.append(str);
                                                    }
                                                }
                                            }
                                            randomAccessFile.close();
                                        }
                                        randomAccessFile.close();
                                    } catch (IOException unused) {
                                        sb.append("— ");
                                        sb.append(str);
                                        sb.append(": не читается\n");
                                        i2++;
                                        strArr2 = strArr;
                                        length = i;
                                    }
                                    sb.append("— ");
                                    sb.append(str);
                                    sb.append(": не образ данных солянки\n");
                                } catch (Throwable th) {
                                    th = th;
                                    Throwable th2 = th;
                                    try {
                                        randomAccessFile.close();
                                    } catch (Throwable th3) {
                                        th2.addSuppressed(th3);
                                    }
                                    throw th2;
                                }
                            } catch (Throwable th4) {
                                th = th4;
                                strArr = strArr2;
                                i = length;
                            }
                        } catch (IOException unused2) {
                            strArr = strArr2;
                            i = length;
                        }
                    } catch (IOException unused3) {
                        strArr = strArr2;
                        i = length;
                    }
                }
                i2++;
                strArr2 = strArr;
                length = i;
            } else {
                if (sb.length() == 0 && sb2.length() > 0) {
                    return "Загрузка «Народной солянки» не закончена: в файлах " + String.valueOf(sb2) + " ещё есть недокачанные куски — с ними игра вылетает с ошибкой «cannot read file from squashfs».\n\nОткройте «Загрузка игры» и нажмите «Скачать» — лаунчер сверит уже скачанное и докачает недостающее. Если качали торрентом — дождитесь, пока он дойдёт до 100 %.";
                }
                if (sb.length() == 0 && sb4.length() > 0) {
                    return "Файлы «Народной солянки» повреждены — в них пустые (недописанные) места:\n" + String.valueOf(sb4) + "С ними игра вылетает с ошибкой «cannot read file from squashfs».\n\nНажмите «Проверить и докачать» (или «Загрузка игры» → «Полная сверка и обновление данных»): лаунчер сверит файлы с контрольными суммами и перекачает только испорченные куски по 2 ГБ, остальное останется. Сверка 34 ГБ идёт несколько минут." + nsFromArchive(file);
                }
                if (sb.length() == 0 && sb3.length() > 0) {
                    return "У вас другая версия сборки NS OGSR (отличаются " + String.valueOf(sb3) + "). Наш порт собран под текущую версию с GitHub автора сборки — со старой новая игра вылетает с ошибкой «Can't open section».\n\nОткройте «Загрузка игры» и нажмите «Скачать» — лаунчер сверит файлы и докачает только изменившиеся (обычно около 1,2 ГБ). Папка: " + file.getAbsolutePath();
                }
                if (sb.length() == 0) {
                    return null;
                }
                String nsArchiveHint = nsArchiveHint(file, true);
                return "С файлами «Народной солянки» что-то не так, с ними игра не запустится.\n\n" + String.valueOf(sb) + "\nНужны четыре файла сборки NS OGSR в одной папке: " + String.join(", ", NS_IMAGES) + ". Папка: " + file.getAbsolutePath() + "\n\nНажмите «Проверить и докачать» (или «Загрузка игры» → «Скачать солянку») — лаунчер докачает недостающее в эту же папку." + (nsArchiveHint != null ? "\n\n" + nsArchiveHint : nsFromArchive(file));
            }
        }
    }

    private static File findIgnoreCase(File file, String str) {
        File[] listFiles = file.listFiles();
        if (listFiles == null) {
            return null;
        }
        for (File file2 : listFiles) {
            if (file2.isFile() && file2.getName().equalsIgnoreCase(str)) {
                return file2;
            }
        }
        return null;
    }

    /* JADX WARN: Code restructure failed: missing block: B:23:0x0094, code lost:
    
        r0 = "обрезан, не хватает около " + (((r6 - r0) + 1048575) >> 20) + " МБ — скопирован или скачан не до конца";
     */
    /* JADX WARN: Code restructure failed: missing block: B:30:0x00bd, code lost:
    
        r0 = "не похож на архив игры";
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private static java.lang.String archiveProblem(java.io.File r22) {
        /*
            Method dump skipped, instructions count: 235
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.ns.GameFiles.archiveProblem(java.io.File):java.lang.String");
    }

    static int archiveCount(File file) {
        return nsImageCount(file);
    }

    static File normalizeDir(String str) {
        File parentFile;
        StringBuilder sb;
        if (str == null) {
            return null;
        }
        String trim = str.trim();
        if (trim.length() > 1 && trim.startsWith("\"") && trim.endsWith("\"")) {
            trim = trim.substring(1, trim.length() - 1).trim();
        }
        if (trim.startsWith("file://")) {
            trim = trim.substring(7);
        }
        while (trim.contains("//")) {
            trim = trim.replace("//", "/");
        }
        String absolutePath = storageRoot().getAbsolutePath();
        if (!trim.startsWith("/")) {
            if (("/" + trim).startsWith(absolutePath + "/")) {
                sb = new StringBuilder("/");
            } else {
                sb = new StringBuilder();
                sb.append(absolutePath);
                sb.append("/");
            }
            sb.append(trim);
            trim = sb.toString();
        }
        int lastIndexOf = trim.lastIndexOf(absolutePath + "/");
        if (lastIndexOf > 0) {
            trim = trim.substring(lastIndexOf);
        }
        if (trim.startsWith("/sdcard/")) {
            trim = absolutePath + trim.substring(7);
        }
        while (trim.length() > 1 && trim.endsWith("/")) {
            trim = trim.substring(0, trim.length() - 1);
        }
        File file = new File(trim);
        return (archiveCount(file) != 0 || (parentFile = file.getParentFile()) == null || archiveCount(parentFile) <= 0) ? file : parentFile;
    }

    /* JADX WARN: Multi-variable type inference failed */
    static String lackSummary(File file) {
        String[] strArr;
        StringBuilder sb = new StringBuilder();
        String[] list = file.list();
        String[] strArr2 = NS_IMAGES;
        int length = strArr2.length;
        int i = 0;
        int i2 = 0;
        while (i2 < length) {
            String str = strArr2[i2];
            if (findIgnoreCase(file, str) == null) {
                sb.append(sb.length() == 0 ? "нет " : ", ");
                sb.append(str);
                String lowerCase = str.substring(i, str.indexOf(46)).toLowerCase(Locale.ROOT);
                String lowerCase2 = str.substring(str.indexOf(46)).toLowerCase(Locale.ROOT);
                if (list != null) {
                    int length2 = list.length;
                    int i3 = i;
                    while (i3 < length2) {
                        String str2 = list[i3];
                        String lowerCase3 = str2.toLowerCase(Locale.ROOT);
                        if (lowerCase3.matches(Pattern.quote(str.toLowerCase(Locale.ROOT)) + " ?\\(\\d+\\)")) {
                            strArr = list;
                        } else {
                            strArr = list;
                            if (!lowerCase3.matches(Pattern.quote(lowerCase) + " ?\\(\\d+\\)" + Pattern.quote(lowerCase2))) {
                                i3++;
                                list = strArr;
                            }
                        }
                        sb.append(" (есть «");
                        sb.append(str2);
                        sb.append("» — переименуйте в ");
                        sb.append(str);
                        sb.append(")");
                        break;
                    }
                }
            }
            strArr = list;
            i2++;
            list = strArr;
            i = 0;
        }
        String nsArchiveHint = nsArchiveHint(file, i);
        if (nsArchiveHint != null) {
            sb.append(sb.length() == 0 ? "" : "; ");
            sb.append(nsArchiveHint);
        }
        return sb.toString();
    }

    static List<File> gameStorageRoots(Context context) {
        StorageManager storageManager;
        File directory;
        ArrayList arrayList = new ArrayList();
        arrayList.add(storageRoot());
        if (Build.VERSION.SDK_INT >= 30 && (storageManager = (StorageManager) context.getSystemService(StorageManager.class)) != null) {
            for (StorageVolume storageVolume : storageManager.getStorageVolumes()) {
                if (storageVolume.isRemovable() && "mounted".equals(storageVolume.getState()) && (directory = storageVolume.getDirectory()) != null && directory.isDirectory() && directory.canRead() && !arrayList.contains(directory)) {
                    arrayList.add(directory);
                }
            }
        }
        return arrayList;
    }

    static File findGameDir(Context context, boolean z) {
        String absolutePath;
        File[] listFiles;
        List<File> gameStorageRoots = gameStorageRoots(context);
        String[] strArr = {"Download/NS_OGSR", TorrentDownload.NS_ROOT, "Download/NS OGSR", "NS OGSR", "Download/ns-ogsr", "ns-ogsr", "Download/Народная солянка", "Народная солянка", "Download/Solyanka", "Solyanka", "Download/ns-ogsr.7z/ns-ogsr", "Download/ns-ogsr.7z", "Download/Telegram/ns-ogsr", "Telegram/ns-ogsr", "Download/ns-ogsr/ns-ogsr", "Download/NS_OGSR/NS_OGSR", "Download/NS_OGSR/ns-ogsr", "Download/update/ns-ogsr", "Download/ns-ogsr (2)/ns-ogsr", "Download/ns-ogsr 1/ns-ogsr", "Download/NS/ns-ogsr", "Download/NS OGSR/ns-ogsr", "Download/NS_OGSR/ns-ogsr/ns-ogsr", "Download/ns-ogsr (2)", "Download/ns-ogsr 1", "ns-ogsr (2)", "ns-ogsr 1", "Download/NS.OGSR", "NS.OGSR", "Download/S.T.A.L.K.E.R.NS.OGSR", "S.T.A.L.K.E.R.NS.OGSR", "Download/S.T.A.L.K.E.R. - NS.OGSR", "S.T.A.L.K.E.R. - NS.OGSR", "Documents/NS_OGSR", "Documents/ns-ogsr", "Download/Stalker", "Stalker", "STALKER", "Games/Stalker", "OpenXRay", "Download/S.T.A.L.K.E.R", "S.T.A.L.K.E.R", "Download/S.T.A.L.K.E.R. Shadow of Chernobyl", "S.T.A.L.K.E.R. Shadow of Chernobyl"};
        Iterator<File> it = gameStorageRoots.iterator();
        File file = null;
        int i = 0;
        File file2 = null;
        int i2 = 0;
        while (true) {
            boolean hasNext = it.hasNext();
            int i3 = MP_FREE_SKINS;
            if (!hasNext) {
                if (z) {
                    return file2;
                }
                ArrayDeque arrayDeque = new ArrayDeque();
                ArrayDeque arrayDeque2 = new ArrayDeque();
                HashSet hashSet = new HashSet();
                for (File file3 : gameStorageRoots) {
                    File[] fileArr = {new File(file3, "Download"), new File(file3, "Documents"), file3};
                    for (int i4 = 0; i4 < 3; i4++) {
                        arrayDeque.add(fileArr[i4]);
                        arrayDeque2.add(0);
                    }
                }
                int i5 = 0;
                int i6 = 0;
                while (!arrayDeque.isEmpty() && i5 < 1500) {
                    File file4 = (File) arrayDeque.poll();
                    int intValue = ((Integer) arrayDeque2.poll()).intValue();
                    try {
                        absolutePath = file4.getCanonicalPath();
                    } catch (Exception unused) {
                        absolutePath = file4.getAbsolutePath();
                    }
                    if (hashSet.add(absolutePath)) {
                        i5++;
                        int archiveCount = archiveCount(file4);
                        if (archiveCount > i6) {
                            file = file4;
                            i6 = archiveCount;
                        }
                        if (archiveCount >= i3) {
                            return file4;
                        }
                        if (intValue < 4 && (listFiles = file4.listFiles()) != null) {
                            int length = listFiles.length;
                            int i7 = i;
                            while (i7 < length) {
                                File file5 = listFiles[i7];
                                String name = file5.getName();
                                File file6 = file;
                                if (file5.isDirectory() && !name.startsWith(".") && (intValue != 0 || !gameStorageRoots.contains(file4) || !name.equals("Android"))) {
                                    arrayDeque.add(file5);
                                    arrayDeque2.add(Integer.valueOf(intValue + 1));
                                }
                                i7++;
                                file = file6;
                            }
                        }
                        file = file;
                        i = 0;
                        i3 = MP_FREE_SKINS;
                    }
                }
                return (file2 == null || i2 < i6) ? file : file2;
            }
            File next = it.next();
            for (int i8 = 0; i8 < 44; i8++) {
                File file7 = new File(next, strArr[i8]);
                int archiveCount2 = archiveCount(file7);
                if (archiveCount2 >= MP_FREE_SKINS) {
                    return file7;
                }
                if (archiveCount2 > i2) {
                    i2 = archiveCount2;
                    file2 = file7;
                }
            }
        }
    }

    static boolean overlayShadersComplete(Context context, File file) {
        File overlayManifest = overlayManifest(context, file);
        if (!overlayManifest.isFile()) {
            return true;
        }
        HashSet hashSet = new HashSet();
        listTree(new File(file, "shaders"), "shaders", hashSet);
        String readText = readText(overlayManifest);
        if (readText == null) {
            return true;
        }
        for (String str : readText.split("\n")) {
            int indexOf = str.indexOf(124);
            if (indexOf > 0) {
                String substring = str.substring(0, indexOf);
                if (substring.startsWith("shaders/") && !hashSet.contains(substring)) {
                    return false;
                }
            }
        }
        return true;
    }

    private static void listTree(File file, String str, Set<String> set) {
        File[] listFiles = file.listFiles();
        if (listFiles == null) {
            return;
        }
        for (File file2 : listFiles) {
            String str2 = str + "/" + file2.getName();
            if (file2.isDirectory()) {
                listTree(file2, str2, set);
            } else {
                set.add(str2);
            }
        }
    }

    static String overlayManifestPath(Context context, File file) {
        return overlayManifest(context, new File(ownDir(file), "gamedata")).getAbsolutePath();
    }

    private static File overlayManifest(Context context, File file) {
        return new File(context.getDir("files_ns", 0), "overlay_" + Integer.toHexString(file.getAbsolutePath().hashCode()) + ".txt");
    }

    private static long crcOf(File file) throws IOException {
        CRC32 crc32 = new CRC32();
        byte[] bArr = new byte[65536];
        FileInputStream fileInputStream = new FileInputStream(file);
        while (true) {
            try {
                int read = fileInputStream.read(bArr);
                if (read <= 0) {
                    fileInputStream.close();
                    return crc32.getValue();
                }
                crc32.update(bArr, 0, read);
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

    private static void manifestWalk(File file, String str, StringBuilder sb) throws IOException {
        File[] listFiles = file.listFiles();
        if (listFiles == null) {
            return;
        }
        for (File file2 : listFiles) {
            String name = str.isEmpty() ? file2.getName() : str + "/" + file2.getName();
            if (file2.isDirectory()) {
                manifestWalk(file2, name, sb);
            } else {
                sb.append(name);
                sb.append('|');
                sb.append(file2.length());
                sb.append('|');
                sb.append(crcOf(file2));
                sb.append('\n');
            }
        }
    }

    private static File overlayHistory(Context context, File file) {
        return new File(context.getDir("files_ns", 0), "overlay_known_" + Integer.toHexString(file.getAbsolutePath().hashCode()) + ".txt");
    }

    static void writeOverlayManifest(Context context, File file) {
        try {
            StringBuilder sb = new StringBuilder();
            manifestWalk(file, "", sb);
            writeText(overlayManifest(context, file), sb.toString());
            try {
                writeText(new File(file.getParentFile(), SHARED_MANIFEST), sb.toString());
            } catch (IOException unused) {
            }
            File overlayHistory = overlayHistory(context, file);
            LinkedHashSet linkedHashSet = new LinkedHashSet();
            String readText = readText(overlayHistory);
            if (readText != null) {
                for (String str : readText.split("\n")) {
                    if (!str.isEmpty()) {
                        linkedHashSet.add(str);
                    }
                }
            }
            for (String str2 : sb.toString().split("\n")) {
                if (!str2.isEmpty()) {
                    linkedHashSet.add(str2);
                }
            }
            StringBuilder sb2 = new StringBuilder();
            Iterator it = linkedHashSet.iterator();
            while (it.hasNext()) {
                sb2.append((String) it.next());
                sb2.append('\n');
            }
            writeText(overlayHistory, sb2.toString());
        } catch (IOException unused2) {
        }
    }

    static boolean overlayChanged(Context context, File file) {
        File file2 = new File(ownDir(file), "gamedata");
        File overlayManifest = overlayManifest(context, file2);
        if (!overlayManifest.isFile()) {
            return false;
        }
        try {
            for (String str : readText(overlayManifest).split("\n")) {
                String[] split = str.split("\\|");
                if (split.length == 3) {
                    File file3 = new File(file2, split[0]);
                    if (file3.isFile() && (file3.length() != Long.parseLong(split[1]) || crcOf(file3) != Long.parseLong(split[2]))) {
                        return true;
                    }
                }
            }
        } catch (IOException | NumberFormatException unused) {
        }
        return false;
    }

    static List<String> overlayChangedFiles(Context context, File file) {
        ArrayList arrayList = new ArrayList();
        File file2 = new File(ownDir(file), "gamedata");
        File overlayManifest = overlayManifest(context, file2);
        if (overlayManifest.isFile()) {
            try {
                for (String str : readText(overlayManifest).split("\n")) {
                    String[] split = str.split("\\|");
                    if (split.length == 3) {
                        File file3 = new File(file2, split[0]);
                        if (file3.isFile() && (file3.length() != Long.parseLong(split[1]) || crcOf(file3) != Long.parseLong(split[2]))) {
                            arrayList.add(split[0]);
                            if (arrayList.size() >= 20) {
                                break;
                            }
                        }
                    }
                }
            } catch (IOException | NumberFormatException unused) {
            }
        }
        return arrayList;
    }

    static File ownDir(File file) {
        return new File(file, foto(file) ? OWN_DIR_FOTO : OWN_DIR);
    }

    static File logsDir(File file) {
        return new File(ownDir(file), "appdata/logs");
    }

    static File lastLog(File file) {
        File[] listFiles = logsDir(file).listFiles();
        File file2 = null;
        if (listFiles == null) {
            return null;
        }
        for (File file3 : listFiles) {
            if (file3.getName().endsWith(".log") && (file2 == null || file3.lastModified() > file2.lastModified())) {
                file2 = file3;
            }
        }
        return file2;
    }

    static File crashFile(File file) {
        return new File(logsDir(file), "crash.txt");
    }

    static String tracedNote(File file, long j) {
        String readText;
        File file2 = new File(crashFile(file).getParentFile(), "hang.txt");
        if (!file2.exists() || file2.lastModified() < j - 2000 || (readText = readText(file2)) == null || !readText.contains("OpenXRay TRACED")) {
            return null;
        }
        return readText.trim();
    }

    static String tracedExplanation(String str) {
        return "Через несколько секунд после запуска к игре подключился " + ((str == null || !str.contains("zygote")) ? "посторонний системный процесс" : "системный процесс Zygote (из него запускаются все приложения)") + " и заморозил её. В обычном Android так не бывает — так работают:\n• права суперпользователя (Magisk, KernelSU, APatch) с модулями Zygisk или LSPosed;\n• модули и программы, которые показывают счётчик кадров, «разблокируют» FPS или «ускоряют» игры.\n\nЧто сделать:\n1. Добавьте игру в исключения: DenyList в Magisk или «исключить модули» в KernelSU/APatch — пакет ru.stalker.soc (игра работает в процессе ru.stalker.soc:game).\n2. Или отключите такие модули, перезагрузите устройство и запустите игру снова.\n\nИгра на таком устройстве сама закрылась, чтобы не висеть на застывшем экране.";
    }

    static String lastFailure(File file, long j) {
        String readText;
        File crashFile = crashFile(file);
        StringBuilder sb = new StringBuilder();
        if (crashFile.exists() && crashFile.lastModified() >= j - 2000 && (readText = readText(crashFile)) != null && !readText.trim().isEmpty()) {
            sb.append(readText.trim());
            sb.append("\n\n");
        }
        File lastLog = lastLog(file);
        if (sb.length() > 0 && lastLog != null && lastLog.lastModified() >= j - 2000 && !sb.toString().contains("signal ") && !sb.toString().contains("uncaught exception") && !sb.toString().contains("process exit(") && tail(lastLog, 6).contains("fast exit")) {
            return null;
        }
        if (sb.length() > 0 && (lastLog == null || lastLog.lastModified() < j - 2000)) {
            sb.append("Игра упала ещё до запуска движка, лог не успел появиться. Чаще всего это повреждённые или чужие файлы игры. Если файлы точно свои и целые — пришлите весь этот текст целиком, со строками #00, #01 и дальше.\n\n");
        }
        if (lastLog != null && lastLog.lastModified() >= j - 2000) {
            String tail = tail(lastLog, 60);
            int fatalAt = fatalAt(tail);
            if (fatalAt >= 0) {
                sb.append(tail.substring(fatalAt));
            } else if (sb.length() > 0) {
                sb.append("Последние строки лога:\n");
                sb.append(tail(lastLog, 25));
            }
        } else {
            File file2 = new File(crashFile.getParentFile(), "early.txt");
            if (file2.exists() && file2.lastModified() >= j - 2000) {
                String tail2 = tail(file2, 40);
                int fatalAt2 = fatalAt(tail2);
                if (fatalAt2 >= 0) {
                    sb.append(tail2.substring(fatalAt2));
                } else if (sb.length() > 0) {
                    sb.append("Последние строки раннего журнала:\n");
                    sb.append(tail2);
                }
            }
        }
        if (sb.length() == 0) {
            return null;
        }
        return sb.toString();
    }

    static int fatalAt(String str) {
        if (str == null) {
            return -1;
        }
        int indexOf = str.indexOf("FATAL ERROR");
        return indexOf >= 0 ? indexOf : str.indexOf("FATAL EXIT");
    }

    static String tail(File file, int i) {
        if (file == null || !file.exists()) {
            return "Лога ещё нет — игра не запускалась.";
        }
        ArrayList arrayList = new ArrayList();
        try {
            BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(new FileInputStream(file), StandardCharsets.UTF_8));
            while (true) {
                try {
                    String readLine = bufferedReader.readLine();
                    if (readLine == null) {
                        break;
                    }
                    arrayList.add(readLine);
                    if (arrayList.size() > i) {
                        arrayList.remove(0);
                    }
                } finally {
                }
            }
            bufferedReader.close();
            StringBuilder sb = new StringBuilder(file.getAbsolutePath());
            sb.append("\n\n");
            Iterator it = arrayList.iterator();
            while (it.hasNext()) {
                sb.append((String) it.next());
                sb.append('\n');
            }
            return sb.toString();
        } catch (IOException e) {
            return "Не удалось прочитать " + String.valueOf(file) + ": " + e.getMessage();
        }
    }

    static void prepare(Context context, File file, int i, int i2, Progress progress) throws IOException {
        String fsgame;
        boolean foto = foto(file);
        File ownDir = ownDir(file);
        File file2 = new File(ownDir, "gamedata");
        File file3 = new File(ownDir, "appdata");
        if (foto) {
            seedFotoSettings(context, file);
        }
        mkdirs(new File(file3, "logs"));
        mkdirs(new File(file3, "savedgames"));
        mkdirs(new File(file3, "screenshots"));
        CloudSaves.normalizeNames(new File(file3, "savedgames"));
        String apkStamp = apkStamp(context);
        File file4 = new File(ownDir, ".overlay_stamp");
        String[] list = new File(file2, "shaders/gl").list();
        boolean z = list != null && list.length > 100 && overlayShadersComplete(context, file2);
        File file5 = new File(ownDir, MODS_KEEP);
        if (file5.isDirectory() && apkStamp.equals(readText(file4))) {
            restoreUserFiles(file2, file5);
        }
        if (!apkStamp.equals(readText(file4)) || !file2.isDirectory() || !z) {
            progress.onProgress("Распаковка файлов движка…");
            stashUserFiles(context, file2, file5);
            deleteTree(file2);
            extractTree(context.getAssets(), "ns/overlay", file2, new int[]{0}, progress);
            if (foto) {
                for (String str : FOTO_SKIP) {
                    new File(file2, str).delete();
                }
            }
            writeOverlayManifest(context, file2);
            writeText(file4, apkStamp);
            restoreUserFiles(file2, file5);
        }
        setUserSettings(new File(file3, "user.ltx"), new String[][]{new String[]{"vid_mode", i + "x" + i2}, new String[]{"rs_fps_limit", Integer.toString(fpsLimit(context))}, new String[]{"rs_v_sync", fpsVSync(context) ? "on" : "off"}, new String[]{"rs_refresh_60hz", "off"}, new String[]{"rs_perf_pressure_force", context.getSharedPreferences("launcher_ns", 4).getBoolean(PREF_KEEP_GFX, false) ? "0" : "-1"}, new String[]{"soc_aim_assist", aimAssistValue(context)}, new String[]{"mouse_smooth", GameSettings.fmt((lookSmooth(context) / 100.0f) * 0.8f)}, new String[]{"wpn_aim_toggle", "0"}});
        applyGamepad(context, new File(file3, "user.ltx"));
        applyGraphics(context, new File(file3, "user.ltx"));
        GameSettings.migrateGamepadY(context, new File(file3, "user.ltx"));
        GameSettings.migrateSocImage(context, new File(file3, "user.ltx"));
        GameSettings.applyPending(context, new File(file3, "user.ltx"));
        GameSettings.migrateSunShadows(context, new File(file3, "user.ltx"));
        GameSettings.ensureRenderer(context, new File(file3, "user.ltx"), CrashReporter.gpu(context.getSharedPreferences("launcher_ns", 4)));
        limitTextures(new File(file3, "user.ltx"), totalRam(context), foto);
        File fotoLiteDir = (!foto || GameSettings.nearestPreset(GameSettings.read(new File(file3, "user.ltx"))) > 1) ? null : fotoLiteDir(file);
        File file6 = new File(file, foto ? FSGAME_FOTO : FSGAME);
        if (foto) {
            fsgame = fsgame(OWN_DIR_FOTO, fotoDir(file).getName(), fotoLiteDir != null ? fotoLiteDir.getName() : null);
        } else {
            fsgame = fsgame(OWN_DIR, null, null);
        }
        String withShopPacks = withShopPacks(file, fsgame);
        writeText(file6, withShopPacks);
        if (withShopPacks.equals(readText(file6))) {
            return;
        }
        writeText(file6, withShopPacks);
    }

    static void limitTextures(File file, long j, boolean z) throws IOException {
        long j2 = j / 1048576;
        int i = (j2 > 3300L ? 1 : (j2 == 3300L ? 0 : -1));
        int i2 = 0;
        int i3 = j2 < 4700 ? 3 : j2 < 6500 ? 2 : j2 < 10000 ? 1 : 0;
        if (i3 == 0) {
            return;
        }
        String str = GameSettings.read(file).get("texture_lod");
        if (str != null) {
            try {
                i2 = Integer.parseInt(str.trim());
            } catch (NumberFormatException unused) {
            }
        }
        if (i2 >= i3) {
            return;
        }
        setUserSettings(file, new String[][]{new String[]{"texture_lod", Integer.toString(i3)}});
    }

    static long totalRam(Context context) {
        ActivityManager.MemoryInfo memoryInfo = new ActivityManager.MemoryInfo();
        ((ActivityManager) context.getSystemService("activity")).getMemoryInfo(memoryInfo);
        return memoryInfo.totalMem;
    }

    static void applyGraphics(Context context, File file) throws IOException {
        SharedPreferences sharedPreferences = context.getSharedPreferences("launcher_ns", 4);
        if (sharedPreferences.getBoolean("gfx_v2", false)) {
            return;
        }
        applyLegacyGraphics(context, file, sharedPreferences);
        sharedPreferences.edit().putBoolean("gfx_v2", true).apply();
    }

    private static void applyLegacyGraphics(Context context, File file, SharedPreferences sharedPreferences) throws IOException {
        String[][][] strArr = GFX;
        int max = Math.max(0, Math.min(strArr.length - 1, sharedPreferences.getInt(PREF_GFX, 2)));
        int i = sharedPreferences.getInt(PREF_GFX_APPLIED, -1);
        boolean contains = sharedPreferences.contains(PREF_GFX);
        if (i == -1) {
            if (contains && max != 2) {
                setUserSettings(file, strArr[max]);
            }
            sharedPreferences.edit().putInt(PREF_GFX_APPLIED, max).putBoolean("gfx_fix_first", true).apply();
            return;
        }
        if (!sharedPreferences.getBoolean("gfx_fix_first", false)) {
            if (contains && max != 2) {
                setUserSettings(file, strArr[max]);
            }
            sharedPreferences.edit().putBoolean("gfx_fix_first", true).apply();
        }
        if (!sharedPreferences.getBoolean("gfx_fix_aniso", false)) {
            String readText = readText(file);
            if (readText != null && readText.contains("r__tf_aniso 8")) {
                writeText(file, readText.replace("r__tf_aniso 8", "r__tf_aniso 4"));
            }
            sharedPreferences.edit().putBoolean("gfx_fix_aniso", true).apply();
        }
        if (i == max) {
            return;
        }
        setUserSettings(file, strArr[max]);
        sharedPreferences.edit().putInt(PREF_GFX_APPLIED, max).apply();
    }

    private static String aimAssistValue(Context context) {
        SharedPreferences sharedPreferences = context.getSharedPreferences("launcher_ns", 4);
        return AimSettings.assistOn(sharedPreferences) ? GameSettings.fmt(AimSettings.assistStrength(sharedPreferences)) : "0";
    }

    static void migrateGlStrictOff(SharedPreferences sharedPreferences) {
        if (sharedPreferences.getBoolean("gl_strict_off_1102", false)) {
            return;
        }
        sharedPreferences.edit().putBoolean("gl_strict_off_1102", true).putBoolean("gl_strict", false).apply();
    }

    static void migrateFpsUnlimited(SharedPreferences sharedPreferences) {
        if (sharedPreferences.getBoolean("fps_unlimited_1025", false)) {
            return;
        }
        SharedPreferences.Editor putBoolean = sharedPreferences.edit().putBoolean("fps_unlimited_1025", true);
        if (sharedPreferences.getInt(PREF_FPS, 4) == 3) {
            putBoolean.putInt(PREF_FPS, 4);
        }
        putBoolean.apply();
    }

    private static int fpsValue(Context context) {
        int i = context.getSharedPreferences("launcher_ns", 4).getInt(PREF_FPS, 4);
        return FPS_LIMITS[Math.max(0, Math.min(r0.length - 1, i))];
    }

    static int lookSmooth(Context context) {
        return Math.max(0, Math.min(100, context.getSharedPreferences("launcher_ns", 4).getInt(PREF_LOOK_SMOOTH, LOOK_SMOOTH_DEFAULT)));
    }

    static int fpsLimit(Context context) {
        int fpsValue = fpsValue(context);
        if (fpsValue == -2) {
            return 500;
        }
        if (fpsValue <= 0) {
            return 501;
        }
        return fpsValue;
    }

    static boolean fpsAuto(Context context) {
        return fpsValue(context) == -2;
    }

    static boolean fpsVSync(Context context) {
        return fpsValue(context) == -1;
    }

    static void applyGamepad(Context context, File file) throws IOException {
        int i;
        String[] strArr;
        int i2;
        SharedPreferences sharedPreferences = context.getSharedPreferences("launcher_ns", 4);
        int i3 = 0;
        if (!sharedPreferences.getBoolean("gpad_slot_mig", false)) {
            SharedPreferences.Editor putBoolean = sharedPreferences.edit().putBoolean("gpad_slot_mig", true);
            String string = sharedPreferences.getString("gpad_wpn_next", null);
            if (string != null) {
                putBoolean.putString("gpad_next_slot", string).remove("gpad_wpn_next");
            }
            putBoolean.apply();
        }
        String readText = readText(file);
        if (readText == null) {
            readText = "";
        }
        ArrayList arrayList = new ArrayList();
        String[] split = readText.split("\n");
        int length = split.length;
        int i4 = 0;
        while (i4 < length) {
            String str = split[i4];
            String trim = str.trim();
            if (trim.isEmpty()) {
                strArr = split;
                i = i3;
            } else {
                String[][] strArr2 = GamepadActivity.ACTIONS;
                int length2 = strArr2.length;
                i = i3;
                while (i3 < length2) {
                    String[] strArr3 = strArr2[i3];
                    strArr = split;
                    if (!trim.startsWith("bind_gpad " + strArr3[i] + " ")) {
                        if (!trim.equals("unbind_gpad " + strArr3[i])) {
                            i3++;
                            split = strArr;
                        }
                    }
                    i2 = 1;
                    break;
                }
                strArr = split;
                i2 = i;
                if (trim.equals("unbind_gpad enter") || trim.equals("unbind_gpad scores")) {
                    i2 = 1;
                }
                if (i2 == 0) {
                    arrayList.add(str);
                }
            }
            i4++;
            i3 = i;
            split = strArr;
        }
        int i5 = i3;
        HashSet hashSet = new HashSet();
        String[][] strArr4 = GamepadActivity.ACTIONS;
        int length3 = strArr4.length;
        for (int i6 = i5; i6 < length3; i6++) {
            String[] strArr5 = strArr4[i6];
            String binding = GamepadActivity.binding(sharedPreferences, strArr5);
            if (!binding.isEmpty()) {
                hashSet.add(binding);
            }
            arrayList.add(binding.isEmpty() ? "unbind_gpad " + strArr5[i5] : "bind_gpad " + strArr5[i5] + " " + binding);
        }
        if (hashSet.contains("gpSTART")) {
            arrayList.add("unbind_gpad enter");
        }
        if (hashSet.contains("gpLEFT_STICK")) {
            arrayList.add("unbind_gpad scores");
        }
        StringBuilder sb = new StringBuilder();
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            sb.append((String) it.next());
            sb.append('\n');
        }
        writeText(file, sb.toString());
    }

    private static String fsgame(String str, String str2, String str3) {
        String str4;
        String str5 = "";
        if (str2 == null) {
            str4 = "";
        } else {
            str4 = "$arch_dir_foto$         = false| false| $fs_root$|            " + str2 + "\\\n";
        }
        if (str2 != null && str3 != null) {
            str5 = "$arch_dir_foto_lite$    = false| false| $fs_root$|            " + str2 + "\\" + str3 + "\\\n";
        }
        return ";abbreviation           = recurs|notif|  root|                  add|        ext|            description\n; Родной движок OpenXRay (S.T.A.L.K.E.R. Тень Чернобыля 1.0004). Пишется лаунчером при каждом запуске.\n$app_data_root$         = true|  false| $fs_root$|            " + str + "\\appdata\\\n$game_data$             = false| true|  $fs_root$|            " + str + "\\gamedata\\\n$arch_dir$              = false| false| $fs_root$\n" + str4 + str5 + "$game_ai$               = true|  false| $game_data$|          ai\\\n$game_spawn$            = true|  false| $game_data$|          spawns\\\n$game_levels$           = true|  false| $game_data$|          levels\\\n$game_meshes$           = true|  true|  $game_data$|          meshes\\|       *.ogf;*.omf|   Game Object files\n$game_anims$            = true|  true|  $game_data$|          anims\\|        *.anm;*.anms|  Animation files\n$game_dm$               = true|  true|  $game_data$|          meshes\\|       *.dm|          Detail Model files\n$game_shaders$          = true|  true|  $game_data$|          shaders\\\n$game_sounds$           = true|  true|  $game_data$|          sounds\\\n$game_textures$         = true|  true|  $game_data$|          textures\\\n$game_configs$          = true|  false| $game_data$|          configs\\\n$game_particles$        = true|  false| $game_data$|          particles\\\n$game_weathers$         = true|  false| $game_configs$|       environment\\weathers\n$game_weather_effects$  = true|  false| $game_configs$|       environment\\weather_effects\n$textures$              = true|  true|  $game_data$|          textures\\\n$level$                 = false| false| $game_levels$\n$game_scripts$          = true|  false| $game_data$|          scripts\\|      *.script|      Game script files\n$logs$                  = true|  false| $app_data_root$|      logs\\\n$screenshots$           = true|  false| $app_data_root$|      screenshots\\\n$game_saves$            = true|  false| $app_data_root$|      savedgames\\\n$downloads$             = false| false| $app_data_root$\n";
    }

    private static void setUserSettings(File file, String[][] strArr) throws IOException {
        String readText = readText(file);
        if (readText == null) {
            readText = "rs_fullscreen on\nrs_always_active on\nmouse_sens 0.12\n";
        }
        ArrayList arrayList = new ArrayList();
        for (String str : readText.split("\n")) {
            if (!str.trim().isEmpty()) {
                arrayList.add(str);
            }
        }
        for (String[] strArr2 : strArr) {
            boolean z = false;
            for (int i = 0; i < arrayList.size(); i++) {
                if (((String) arrayList.get(i)).trim().startsWith(strArr2[0] + " ")) {
                    arrayList.set(i, strArr2[0] + " " + strArr2[1]);
                    z = true;
                }
            }
            if (!z) {
                arrayList.add(strArr2[0] + " " + strArr2[1]);
            }
        }
        StringBuilder sb = new StringBuilder();
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            sb.append((String) it.next());
            sb.append('\n');
        }
        writeText(file, sb.toString());
    }

    private static String apkStamp(Context context) {
        try {
            PackageInfo packageInfo = context.getPackageManager().getPackageInfo(context.getPackageName(), 0);
            return packageInfo.versionCode + ":" + packageInfo.lastUpdateTime;
        } catch (Exception unused) {
            return "unknown";
        }
    }

    private static void extractTree(AssetManager assetManager, String str, File file, int[] iArr, Progress progress) throws IOException {
        String[] list = assetManager.list(str);
        if (list == null || list.length == 0) {
            mkdirs(file.getParentFile());
            if (!copyAsset(assetManager, str, file) && !copyAsset(assetManager, str, file)) {
                throw new IOException("Файл движка записался с ошибкой: " + String.valueOf(file));
            }
            int i = iArr[0] + 1;
            iArr[0] = i;
            if (i % LOOK_SMOOTH_DEFAULT == 0) {
                progress.onProgress("Первый запуск: распаковка файлов движка (готово файлов: " + i + ")…");
                return;
            }
            return;
        }
        mkdirs(file);
        for (String str2 : list) {
            extractTree(assetManager, str + "/" + str2, new File(file, str2), iArr, progress);
        }
    }

    private static boolean copyAsset(AssetManager assetManager, String str, File file) throws IOException {
        byte[] bArr = new byte[64];
        InputStream open = assetManager.open(str);
        try {
            FileOutputStream fileOutputStream = new FileOutputStream(file);
            try {
                byte[] bArr2 = new byte[65536];
                long j = 0;
                int i = 0;
                while (true) {
                    int read = open.read(bArr2);
                    if (read <= 0) {
                        break;
                    }
                    if (i < 64) {
                        int min = Math.min(read, 64 - i);
                        System.arraycopy(bArr2, 0, bArr, i, min);
                        i += min;
                    }
                    fileOutputStream.write(bArr2, 0, read);
                    j += read;
                }
                fileOutputStream.flush();
                try {
                    fileOutputStream.getFD().sync();
                } catch (Exception unused) {
                }
                fileOutputStream.close();
                if (open != null) {
                    open.close();
                }
                if (file.length() != j) {
                    return false;
                }
                if (i == 0) {
                    return true;
                }
                byte[] bArr3 = new byte[i];
                FileInputStream fileInputStream = new FileInputStream(file);
                int i2 = 0;
                while (i2 < i) {
                    try {
                        int read2 = fileInputStream.read(bArr3, i2, i - i2);
                        if (read2 <= 0) {
                            break;
                        }
                        i2 += read2;
                    } catch (Throwable th) {
                        try {
                            fileInputStream.close();
                        } catch (Throwable th2) {
                            th.addSuppressed(th2);
                        }
                        throw th;
                    }
                }
                if (i2 != i) {
                    fileInputStream.close();
                    return false;
                }
                fileInputStream.close();
                return Arrays.equals(Arrays.copyOf(bArr, i), bArr3);
            } finally {
            }
        } catch (Throwable th3) {
            if (open != null) {
                try {
                    open.close();
                } catch (Throwable th4) {
                    th3.addSuppressed(th4);
                }
            }
            throw th3;
        }
    }

    private static void stashUserFiles(Context context, File file, File file2) {
        if (file2.exists()) {
            return;
        }
        File overlayManifest = overlayManifest(context, file);
        String readText = (file.isDirectory() && overlayManifest.isFile()) ? readText(overlayManifest) : null;
        File file3 = new File(file.getParentFile(), SHARED_MANIFEST);
        if (readText == null && file.isDirectory() && file3.isFile()) {
            readText = readText(file3);
        }
        if (readText == null) {
            stashUnknownContent(context, file, file2);
            return;
        }
        HashMap hashMap = new HashMap();
        for (String str : readText.split("\n")) {
            String[] split = str.split("\\|");
            if (split.length == 3) {
                try {
                    hashMap.put(split[0], new long[]{Long.parseLong(split[1]), Long.parseLong(split[2])});
                } catch (NumberFormatException unused) {
                }
            }
        }
        if (hashMap.isEmpty()) {
            return;
        }
        HashSet hashSet = new HashSet();
        String readText2 = readText(overlayHistory(context, file));
        if (readText2 != null) {
            Collections.addAll(hashSet, readText2.split("\n"));
        }
        ArrayList<String> arrayList = new ArrayList();
        listRel(file, "", arrayList);
        for (String str2 : arrayList) {
            File file4 = new File(file, str2);
            long[] jArr = (long[]) hashMap.get(str2);
            if (jArr != null) {
                if (file4.length() == jArr[0] && crcOf(file4) == jArr[1]) {
                }
            }
            if (jArr == null || !str2.startsWith("shaders/")) {
                if (jArr != null) {
                    try {
                        if (hashSet.contains(str2 + "|" + file4.length() + "|" + crcOf(file4))) {
                        }
                    } catch (IOException unused2) {
                    }
                }
                moveFile(file4, new File(file2, str2));
            }
        }
    }

    private static void stashUnknownContent(Context context, File file, File file2) {
        if (file.isDirectory()) {
            ArrayList<String> arrayList = new ArrayList();
            listRel(file, "", arrayList);
            for (String str : arrayList) {
                if (str.startsWith("sounds/") || str.startsWith("textures/") || str.startsWith("meshes/")) {
                    if (!assetExists(context.getAssets(), "ns/overlay", str)) {
                        moveFile(new File(file, str), new File(file2, str));
                    }
                }
            }
        }
    }

    private static boolean assetExists(AssetManager assetManager, String str, String str2) {
        try {
            InputStream open = assetManager.open(str + "/" + str2);
            if (open != null) {
                open.close();
            }
            return true;
        } catch (IOException unused) {
            return false;
        }
    }

    private static void restoreUserFiles(File file, File file2) {
        if (file2.isDirectory()) {
            ArrayList<String> arrayList = new ArrayList();
            listRel(file2, "", arrayList);
            for (String str : arrayList) {
                moveFile(new File(file2, str), new File(file, str));
            }
            deleteTree(file2);
        }
    }

    private static void listRel(File file, String str, List<String> list) {
        File[] listFiles = file.listFiles();
        if (listFiles == null) {
            return;
        }
        for (File file2 : listFiles) {
            String name = str.isEmpty() ? file2.getName() : str + "/" + file2.getName();
            if (file2.isDirectory()) {
                listRel(file2, name, list);
            } else {
                list.add(name);
            }
        }
    }

    private static void moveFile(File file, File file2) {
        File parentFile = file2.getParentFile();
        if (parentFile != null && !parentFile.isDirectory()) {
            parentFile.mkdirs();
        }
        if (file2.exists()) {
            file2.delete();
        }
        if (file.renameTo(file2)) {
            return;
        }
        try {
            Files.copy(file.toPath(), file2.toPath(), StandardCopyOption.REPLACE_EXISTING);
            file.delete();
        } catch (IOException unused) {
        }
    }

    private static void deleteTree(File file) {
        if (file.exists()) {
            File[] listFiles = file.listFiles();
            if (listFiles != null) {
                for (File file2 : listFiles) {
                    deleteTree(file2);
                }
            }
            file.delete();
        }
    }

    private static void mkdirs(File file) throws IOException {
        if (file.isDirectory() || file.mkdirs()) {
            return;
        }
        throw new IOException("Не удалось создать папку " + String.valueOf(file));
    }

    static String readText(File file) {
        if (!file.exists()) {
            return null;
        }
        try {
            FileInputStream fileInputStream = new FileInputStream(file);
            try {
                int length = (int) file.length();
                byte[] bArr = new byte[length];
                int i = 0;
                while (i < length) {
                    int read = fileInputStream.read(bArr, i, length - i);
                    if (read <= 0) {
                        break;
                    }
                    i += read;
                }
                String str = new String(bArr, 0, i, StandardCharsets.UTF_8);
                fileInputStream.close();
                return str;
            } finally {
            }
        } catch (IOException unused) {
            return null;
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:15:0x0056, code lost:
    
        if (r0.exists() != false) goto L15;
     */
    /* JADX WARN: Code restructure failed: missing block: B:16:0x0058, code lost:
    
        r0.delete();
     */
    /* JADX WARN: Code restructure failed: missing block: B:17:0x0078, code lost:
    
        if (r1 == false) goto L32;
     */
    /* JADX WARN: Code restructure failed: missing block: B:18:0x007b, code lost:
    
        r0 = new java.io.FileOutputStream(r6);
     */
    /* JADX WARN: Code restructure failed: missing block: B:20:0x0080, code lost:
    
        r0.write(r7);
        r0.getFD().sync();
     */
    /* JADX WARN: Code restructure failed: missing block: B:21:0x008a, code lost:
    
        r0.close();
     */
    /* JADX WARN: Code restructure failed: missing block: B:22:0x008d, code lost:
    
        return;
     */
    /* JADX WARN: Code restructure failed: missing block: B:25:0x008e, code lost:
    
        r6 = move-exception;
     */
    /* JADX WARN: Code restructure failed: missing block: B:27:0x008f, code lost:
    
        r0.close();
     */
    /* JADX WARN: Code restructure failed: missing block: B:28:0x0097, code lost:
    
        throw r6;
     */
    /* JADX WARN: Code restructure failed: missing block: B:30:0x0093, code lost:
    
        r7 = move-exception;
     */
    /* JADX WARN: Code restructure failed: missing block: B:31:0x0094, code lost:
    
        r6.addSuppressed(r7);
     */
    /* JADX WARN: Code restructure failed: missing block: B:32:?, code lost:
    
        return;
     */
    /* JADX WARN: Code restructure failed: missing block: B:42:0x0075, code lost:
    
        if (r0.exists() == false) goto L30;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    static void writeText(java.io.File r6, java.lang.String r7) throws java.io.IOException {
        /*
            java.nio.charset.Charset r0 = java.nio.charset.StandardCharsets.UTF_8
            byte[] r7 = r7.getBytes(r0)
            java.io.File r0 = new java.io.File
            java.io.File r1 = r6.getParentFile()
            java.lang.String r2 = r6.getName()
            java.lang.StringBuilder r3 = new java.lang.StringBuilder
            r3.<init>()
            r3.append(r2)
            java.lang.String r2 = ".tmp"
            r3.append(r2)
            java.lang.String r2 = r3.toString()
            r0.<init>(r1, r2)
            r1 = 0
            java.io.FileOutputStream r2 = new java.io.FileOutputStream     // Catch: java.lang.Throwable -> L66 java.io.IOException -> L71
            r2.<init>(r0)     // Catch: java.lang.Throwable -> L66 java.io.IOException -> L71
            r2.write(r7)     // Catch: java.lang.Throwable -> L5c
            java.io.FileDescriptor r3 = r2.getFD()     // Catch: java.lang.Throwable -> L5c
            r3.sync()     // Catch: java.lang.Throwable -> L5c
            r2.close()     // Catch: java.lang.Throwable -> L66 java.io.IOException -> L71
            long r2 = r0.length()     // Catch: java.lang.Throwable -> L66 java.io.IOException -> L71
            int r4 = r7.length     // Catch: java.lang.Throwable -> L66 java.io.IOException -> L71
            long r4 = (long) r4     // Catch: java.lang.Throwable -> L66 java.io.IOException -> L71
            int r2 = (r2 > r4 ? 1 : (r2 == r4 ? 0 : -1))
            if (r2 != 0) goto L52
            boolean r2 = r0.renameTo(r6)     // Catch: java.lang.Throwable -> L66 java.io.IOException -> L71
            if (r2 == 0) goto L52
            long r2 = r6.length()     // Catch: java.lang.Throwable -> L66 java.io.IOException -> L71
            int r4 = r7.length     // Catch: java.lang.Throwable -> L66 java.io.IOException -> L71
            long r4 = (long) r4
            int r2 = (r2 > r4 ? 1 : (r2 == r4 ? 0 : -1))
            if (r2 != 0) goto L52
            r1 = 1
        L52:
            boolean r2 = r0.exists()
            if (r2 == 0) goto L78
        L58:
            r0.delete()
            goto L78
        L5c:
            r3 = move-exception
            r2.close()     // Catch: java.lang.Throwable -> L61
            goto L65
        L61:
            r2 = move-exception
            r3.addSuppressed(r2)     // Catch: java.lang.Throwable -> L66 java.io.IOException -> L71
        L65:
            throw r3     // Catch: java.lang.Throwable -> L66 java.io.IOException -> L71
        L66:
            r6 = move-exception
            boolean r7 = r0.exists()
            if (r7 == 0) goto L70
            r0.delete()
        L70:
            throw r6
        L71:
            boolean r2 = r0.exists()
            if (r2 == 0) goto L78
            goto L58
        L78:
            if (r1 == 0) goto L7b
            goto L8d
        L7b:
            java.io.FileOutputStream r0 = new java.io.FileOutputStream
            r0.<init>(r6)
            r0.write(r7)     // Catch: java.lang.Throwable -> L8e
            java.io.FileDescriptor r6 = r0.getFD()     // Catch: java.lang.Throwable -> L8e
            r6.sync()     // Catch: java.lang.Throwable -> L8e
            r0.close()
        L8d:
            return
        L8e:
            r6 = move-exception
            r0.close()     // Catch: java.lang.Throwable -> L93
            goto L97
        L93:
            r7 = move-exception
            r6.addSuppressed(r7)
        L97:
            throw r6
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.ns.GameFiles.writeText(java.io.File, java.lang.String):void");
    }

    static boolean isSpArena(String str) {
        return str != null && str.matches(SP_ARENAS_RE);
    }

    static String mpTypeName(String str) {
        for (String[] strArr : MP_TYPES) {
            if (strArr[0].equals(str)) {
                return strArr[1];
            }
        }
        return str;
    }

    static boolean mpMapSupports(String str, String str2) {
        for (String[] strArr : MP_LIMITED) {
            if (strArr[0].equals(str)) {
                return ("," + strArr[1] + ",").contains("," + str2 + ",");
            }
        }
        return true;
    }

    static List<String> mpMapsFor(String str) {
        ArrayList arrayList = new ArrayList();
        for (String[] strArr : MP_MAPS) {
            if (mpMapSupports(strArr[0], str)) {
                arrayList.add(strArr[0]);
            }
        }
        return arrayList;
    }

    static String dmMapName(String str) {
        for (String[] strArr : MP_MAPS) {
            if (strArr[0].equals(str)) {
                return strArr[1];
            }
        }
        return str;
    }

    static String withShopPacks(File file, String str) {
        int lastIndexOf;
        int indexOf;
        if (file == null || !new File(file, "db/mobile_mods").isDirectory() || (lastIndexOf = str.lastIndexOf("\n$arch_dir")) < 0 || (indexOf = str.indexOf(10, lastIndexOf + 1)) < 0) {
            return str;
        }
        int i = indexOf + 1;
        return str.substring(0, i) + "$arch_dir_mobile_mods$  = true|  false| $fs_root$|            db\\mobile_mods\\\n" + str.substring(i);
    }
}
