package ru.stalker.ts;

import android.app.ActivityManager;
import android.content.Context;
import android.content.SharedPreferences;
import android.content.pm.PackageInfo;
import android.content.res.AssetManager;
import android.os.Build;
import android.os.Environment;
import android.os.storage.StorageManager;
import android.os.storage.StorageVolume;
import android.util.Log;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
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
import java.util.TreeSet;
import java.util.zip.CRC32;

/* loaded from: classes2.dex */
final class GameFiles {
    static final int FPS_DEFAULT = 4;
    static final String FSGAME = "fsgame.ltx";
    static final int FULL_ARCHIVES;
    static final int GFX_DEFAULT = 2;
    static final String GS_DIR = "gunslinger";
    static final long LEVELS_DB0_SIZE = 704108815;
    static final int LOOK_SMOOTH_DEFAULT = 50;
    static final String MODS_KEEP = ".mods_keep";
    static final int MP_FREE_SKINS = 6;
    static final long OTHER_LEVELS_DB0_SIZE = 672364834;
    static final String OWN_DIR = "openxray";
    static final String OWN_DIR_GS = "openxray_gs";
    static final String PREF_FPS = "fps_idx";
    static final String PREF_GFX = "gfx_idx";
    static final String PREF_GFX_APPLIED = "gfx_applied";
    static final String PREF_GUNSLINGER = "gunslinger_mode";
    static final String PREF_GUNSLINGER_OWN = "gunslinger_mode_own";
    static final String PREF_KEEP_GFX = "keep_gfx";
    static final String PREF_LOOK_SMOOTH = "look_smooth";
    static final String[][] REQUIRED;
    static final String SHARED_MANIFEST = ".overlay_manifest.txt";
    static final String SP_ARENAS_RE = "zaton|jupiter|pripyat";
    static final String TRACED_TITLE = "Игру остановила другая программа";
    static volatile boolean gunslingerChosen;
    private static final String[] GS_SKIP = {"configs/ui/ui_keybinding.xml", "configs/ui/ui_mm_opt.xml", "configs/ui/ui_mm_opt_16.xml", "scripts/ui_load_dialog.script", "scripts/ui_main_menu.script", "scripts/ui_mm_mp_gamespy.script", "scripts/ui_mm_opt_gameplay.script", "scripts/ui_mm_opt_main.script", "scripts/ui_mm_opt_video_adv.script", "scripts/ui_sleep_dialog.script", "scripts/ui_mm_opt_controls.script", "shaders/r1/effects_wallmarkblend.s", "shaders/r3/ssao_hdao.ps", "shaders/r3/ssao_hdao_new.ps"};
    private static final String[][] GS_ADDON_NAMES = {new String[]{"ammo_762x39", "Патроны 7,62×39"}, new String[]{"wpn_sks", "Карабин СКС"}, new String[]{"wpn_lr300_unoff", "ЛР-300"}, new String[]{"wpn_rg6_unoff", "РГ-6"}, new String[]{"unofficial_food", "Новая еда"}, new String[]{"weakened_burer", "Ослабленный бюрер"}, new String[]{"hardcore_mode", "Хардкор"}};
    static final String[][] DM_MAPS = {new String[]{"zaton", "Затон · 16 на 16"}, new String[]{"jupiter", "Юпитер · 16 на 16"}, new String[]{"pripyat", "Припять · 16 на 16"}, new String[]{"mp_pool", "Бассейн"}, new String[]{"mp_bath", "Баня"}, new String[]{"mp_workshop", "Цех"}, new String[]{"mp_close_combat", "Ближний бой"}, new String[]{"mp_sport_center", "Спорткомплекс"}, new String[]{"mp_darkvalley", "Тёмная долина"}, new String[]{"mp_agroprom", "Агропром"}, new String[]{"mp_lost_village", "Заброшенная деревня"}, new String[]{"mp_factory", "Завод"}, new String[]{"mp_atp", "АТП"}, new String[]{"mp_garbage", "Свалка"}, new String[]{"mp_firestation", "Пожарная часть"}, new String[]{"mp_training_camp", "Тренировочный лагерь"}, new String[]{"mp_rembasa", "Рембаза"}, new String[]{"mp_pripyat", "Припять"}, new String[]{"mp_limansk", "Лиманск"}, new String[]{"mp_military1", "Армейские склады"}, new String[]{"mp_railroad", "Железная дорога"}, new String[]{"mp_rostok", "Росток"}, new String[]{"mp_autostation", "Автостанция"}};
    static final String[][] MP_TYPES = {new String[]{"dm", "Бой насмерть"}, new String[]{"tdm", "Командный бой"}, new String[]{"ah", "Охота за артефактами"}, new String[]{"cta", "Захват артефакта"}};
    static final String[][] MP_LIMITED = {new String[]{"zaton", "dm,tdm"}, new String[]{"jupiter", "dm,tdm"}, new String[]{"pripyat", "dm,tdm"}, new String[]{"mp_pool", "dm,tdm"}, new String[]{"mp_firestation", "dm,tdm,cta"}, new String[]{"mp_rembasa", "dm,tdm,ah"}, new String[]{"mp_sport_center", "dm,tdm,ah"}};
    static final int[] FPS_LIMITS = {30, 45, 60, -1, -2};
    static final String[] FPS_NAMES = {"30", "45", "60", "Экран", "Авто"};
    static final String[] GFX_NAMES = {"Экономно", "Баланс", "Высоко"};
    private static final String[][][] GFX = {new String[][]{new String[]{"r2_ssao", "st_opt_off"}, new String[]{"r2_sun_shafts", "st_opt_off"}, new String[]{"r2_dof_enable", "off"}, new String[]{"r2_volumetric_lights", "off"}, new String[]{"r3_volumetric_smoke", "off"}, new String[]{"r3_dynamic_wet_surfaces", "off"}, new String[]{"r3_water_refl", "st_opt_off"}, new String[]{"r2_steep_parallax", "off"}, new String[]{"r2_ls_bloom_fast", "on"}, new String[]{"r2_soft_water", "off"}, new String[]{"r2_soft_particles", "off"}, new String[]{"r2_smap_size", "1024"}, new String[]{"r2_sun_quality", "st_opt_low"}, new String[]{"r__tf_aniso", "2"}, new String[]{"r__detail_density", "0.8"}}, new String[][]{new String[]{"r2_ssao", "st_opt_off"}, new String[]{"r2_sun_shafts", "st_opt_off"}, new String[]{"r2_dof_enable", "off"}, new String[]{"r2_volumetric_lights", "off"}, new String[]{"r3_volumetric_smoke", "off"}, new String[]{"r3_dynamic_wet_surfaces", "off"}, new String[]{"r3_water_refl", "st_opt_low"}, new String[]{"r2_steep_parallax", "off"}, new String[]{"r2_ls_bloom_fast", "on"}, new String[]{"r2_soft_water", "on"}, new String[]{"r2_soft_particles", "on"}, new String[]{"r2_smap_size", "1536"}, new String[]{"r2_sun_quality", "st_opt_low"}, new String[]{"r__tf_aniso", "4"}, new String[]{"r__detail_density", "0.6"}}, new String[][]{new String[]{"r2_ssao", "st_opt_high"}, new String[]{"r2_sun_shafts", "st_opt_medium"}, new String[]{"r2_dof_enable", "on"}, new String[]{"r2_volumetric_lights", "on"}, new String[]{"r3_volumetric_smoke", "on"}, new String[]{"r3_dynamic_wet_surfaces", "on"}, new String[]{"r3_water_refl", "st_opt_high"}, new String[]{"r2_steep_parallax", "on"}, new String[]{"r2_ls_bloom_fast", "off"}, new String[]{"r2_soft_water", "on"}, new String[]{"r2_soft_particles", "on"}, new String[]{"r2_smap_size", "2048"}, new String[]{"r2_sun_quality", "st_opt_medium"}, new String[]{"r__tf_aniso", "4"}, new String[]{"r__detail_density", "0.3"}}};
    private static final String[][] FOREIGN = {new String[]{"levels", "levels.db2"}, new String[]{"patches", "xpatch_10.db"}};

    interface Progress {
        void onProgress(String str);
    }

    static {
        String[][] strArr = {new String[]{"content/patches", "xpatch_ts_05.db0"}, new String[]{"content/patches", "xpatch_ts_05.db1"}, new String[]{"content/patches", "xpatch_ts_05.db2"}, new String[]{"content/patches", "xpatch_ts_05.db3"}, new String[]{"content/resources", "ai.db"}, new String[]{"content/resources", "anims.db"}, new String[]{"content/resources", "configs.db"}, new String[]{"content/resources", "levels.db0"}, new String[]{"content/resources", "levels.db1"}, new String[]{"content/resources", "levels.db2"}, new String[]{"content/resources", "levels.db3"}, new String[]{"content/resources", "levels.db4"}, new String[]{"content/resources", "levels.db5"}, new String[]{"content/resources", "meshes.db0"}, new String[]{"content/resources", "meshes.db1"}, new String[]{"content/resources", "meshes.db10"}, new String[]{"content/resources", "meshes.db11"}, new String[]{"content/resources", "meshes.db12"}, new String[]{"content/resources", "meshes.db13"}, new String[]{"content/resources", "meshes.db14"}, new String[]{"content/resources", "meshes.db15"}, new String[]{"content/resources", "meshes.db16"}, new String[]{"content/resources", "meshes.db17"}, new String[]{"content/resources", "meshes.db18"}, new String[]{"content/resources", "meshes.db2"}, new String[]{"content/resources", "meshes.db3"}, new String[]{"content/resources", "meshes.db4"}, new String[]{"content/resources", "meshes.db5"}, new String[]{"content/resources", "meshes.db6"}, new String[]{"content/resources", "meshes.db7"}, new String[]{"content/resources", "meshes.db8"}, new String[]{"content/resources", "meshes.db9"}, new String[]{"content/resources", "root.db"}, new String[]{"content/resources", "scripts.db"}, new String[]{"content/resources", "shaders.db"}, new String[]{"content/resources", "sounds.db0"}, new String[]{"content/resources", "sounds.db1"}, new String[]{"content/resources", "spawns.db"}, new String[]{"content/resources", "textures.db0"}, new String[]{"content/resources", "textures.db1"}, new String[]{"content/resources", "textures.db10"}, new String[]{"content/resources", "textures.db11"}, new String[]{"content/resources", "textures.db12"}, new String[]{"content/resources", "textures.db13"}, new String[]{"content/resources", "textures.db14"}, new String[]{"content/resources", "textures.db15"}, new String[]{"content/resources", "textures.db16"}, new String[]{"content/resources", "textures.db17"}, new String[]{"content/resources", "textures.db18"}, new String[]{"content/resources", "textures.db19"}, new String[]{"content/resources", "textures.db2"}, new String[]{"content/resources", "textures.db20"}, new String[]{"content/resources", "textures.db21"}, new String[]{"content/resources", "textures.db22"}, new String[]{"content/resources", "textures.db3"}, new String[]{"content/resources", "textures.db4"}, new String[]{"content/resources", "textures.db5"}, new String[]{"content/resources", "textures.db6"}, new String[]{"content/resources", "textures.db7"}, new String[]{"content/resources", "textures.db8"}, new String[]{"content/resources", "textures.db9"}, new String[]{"content/resources", "xlocalization.db"}};
        REQUIRED = strArr;
        FULL_ARCHIVES = strArr.length;
    }

    static File gunslingerDir(File file) {
        return findDirIgnoreCase(file, GS_DIR);
    }

    static int gunslingerStatus(File file) {
        File gunslingerDir = gunslingerDir(file);
        File findIgnoreCase = gunslingerDir == null ? null : findIgnoreCase(gunslingerDir, "guns_data_plaintext.db");
        if (findIgnoreCase == null) {
            return 0;
        }
        byte[] bArr = new byte[4];
        try {
            FileInputStream fileInputStream = new FileInputStream(findIgnoreCase);
            try {
                if (fileInputStream.read(bArr) == 4 && bArr[0] == 77 && bArr[1] == 83 && bArr[2] == 67) {
                    if (bArr[3] == 70) {
                        fileInputStream.close();
                        return 2;
                    }
                }
                fileInputStream.close();
                return 1;
            } finally {
            }
        } catch (IOException unused) {
            return 0;
        }
    }

    static boolean gunslinger(File file) {
        return !CocFiles.chosen && gunslingerChosen && file != null && gunslingerStatus(file) == 1;
    }

    static String gunslingerAddons(File file) {
        File gunslingerDir = file == null ? null : gunslingerDir(file);
        File[] listFiles = gunslingerDir != null ? gunslingerDir.listFiles() : null;
        TreeSet treeSet = new TreeSet();
        if (listFiles != null) {
            for (File file2 : listFiles) {
                String lowerCase = file2.getName().toLowerCase(Locale.ROOT);
                if (file2.isFile() && lowerCase.startsWith("guns_mod_") && lowerCase.endsWith(".db")) {
                    treeSet.add(lowerCase.substring(9, lowerCase.length() - 3));
                }
            }
        }
        return String.join(",", treeSet);
    }

    static String gunslingerAddonNames(String str) {
        if (str == null || str.isEmpty()) {
            return "без дополнений";
        }
        StringBuilder sb = new StringBuilder();
        for (String str2 : str.split(",")) {
            String str3 = "«" + str2 + "»";
            for (String[] strArr : GS_ADDON_NAMES) {
                if (strArr[0].equals(str2)) {
                    str3 = "«" + strArr[1] + "»";
                }
            }
            if (sb.length() > 0) {
                sb.append(", ");
            }
            sb.append(str3);
        }
        return sb.toString();
    }

    static String coopMode(File file) {
        if (!gunslinger(file)) {
            return "";
        }
        String gunslingerAddons = gunslingerAddons(file);
        if (gunslingerAddons.isEmpty()) {
            return "gs";
        }
        return "gs:" + gunslingerAddons;
    }

    static boolean coopModeGs(String str) {
        if (str != null) {
            return str.equals("gs") || str.startsWith("gs:");
        }
        return false;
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

    static List<String> mpMapsFor(File file, String str) {
        ArrayList arrayList = new ArrayList();
        for (String[] strArr : DM_MAPS) {
            if (dmMapExists(file, strArr[0]) && mpMapSupports(strArr[0], str)) {
                arrayList.add(strArr[0]);
            }
        }
        return arrayList;
    }

    static List<String> mpMapsAll(String str) {
        ArrayList arrayList = new ArrayList();
        for (String[] strArr : DM_MAPS) {
            if (mpMapSupports(strArr[0], str)) {
                arrayList.add(strArr[0]);
            }
        }
        return arrayList;
    }

    static boolean dmMapExists(File file, String str) {
        if (isSpArena(str)) {
            return file != null && new File(new File(file, "levels"), "levels.db0").isFile();
        }
        if (file != null) {
            if (new File(new File(file, "mp"), str + ".db").isFile()) {
                return true;
            }
        }
        return false;
    }

    static boolean isSpArena(String str) {
        return str != null && str.matches(SP_ARENAS_RE);
    }

    static String dmMapAvailable(File file) {
        for (String[] strArr : DM_MAPS) {
            if (dmMapExists(file, strArr[0])) {
                return strArr[0];
            }
        }
        return null;
    }

    static String dmMapName(String str) {
        for (String[] strArr : DM_MAPS) {
            if (strArr[0].equals(str)) {
                return strArr[1];
            }
        }
        return str;
    }

    static File appdata(File file) {
        return new File(ownDir(file), "appdata");
    }

    static int hiddenGunslingerSaves(File file) {
        String[] list;
        if (file == null || gunslinger(file) || (list = new File(new File(new File(file, OWN_DIR_GS), "appdata"), "savedgames").list()) == null) {
            return 0;
        }
        int i = 0;
        for (String str : list) {
            if (str.toLowerCase(Locale.ROOT).endsWith(".sav")) {
                i++;
            }
        }
        return i;
    }

    static File fsgameFile(File file) {
        return new File(ownDir(file), FSGAME);
    }

    private GameFiles() {
    }

    static File storageRoot() {
        return Environment.getExternalStorageDirectory();
    }

    static String checkArchives(File file) {
        if (CocFiles.active(file)) {
            return CocFiles.problem(file);
        }
        StringBuilder sb = new StringBuilder();
        StringBuilder sb2 = new StringBuilder();
        int i = 0;
        for (String[] strArr : REQUIRED) {
            File findIgnoreCase = findIgnoreCase(findDirIgnoreCase(file, strArr[0]), strArr[1]);
            if (findIgnoreCase == null) {
                sb2.append(sb2.length() == 0 ? "" : ", ");
                sb2.append(strArr[0]);
                sb2.append('/');
                sb2.append(strArr[1]);
            } else {
                String archiveProblem = archiveProblem(findIgnoreCase);
                if (archiveProblem != null) {
                    sb.append("— ");
                    sb.append(strArr[0]);
                    sb.append('/');
                    sb.append(findIgnoreCase.getName());
                    sb.append(": ");
                    sb.append(archiveProblem);
                    sb.append('\n');
                }
            }
        }
        String[] strArr2 = {"content/language", "content/patches"};
        int i2 = 0;
        while (true) {
            if (i2 >= 2) {
                break;
            }
            String str = strArr2[i2];
            File findDirIgnoreCase = findDirIgnoreCase(file, str);
            File[] listFiles = findDirIgnoreCase != null ? findDirIgnoreCase.listFiles() : null;
            if (listFiles != null) {
                int length = listFiles.length;
                for (int i3 = i; i3 < length; i3++) {
                    File file2 = listFiles[i3];
                    if (file2.isFile() && file2.getName().toLowerCase(Locale.ROOT).endsWith(".db")) {
                        str.equals("content/language");
                        String archiveProblem2 = archiveProblem(file2);
                        if (archiveProblem2 != null) {
                            sb.append("— ");
                            sb.append(str);
                            sb.append('/');
                            sb.append(file2.getName());
                            sb.append(": ");
                            sb.append(archiveProblem2);
                            sb.append('\n');
                        }
                    }
                }
            }
            i2++;
            i = 0;
        }
        if (sb.length() == 0 && sb2.length() == 0) {
            return null;
        }
        StringBuilder sb3 = new StringBuilder("С файлами игры что-то не так, с ними игра не запустится.\n\n");
        if (sb2.length() > 0) {
            sb3.append("Нет файлов: ");
            sb3.append((CharSequence) sb2);
            sb3.append("\n\n");
        }
        if (sb.length() > 0) {
            sb3.append((CharSequence) sb);
            sb3.append('\n');
        }
        sb3.append("Скопируйте папку content заново из своей копии «True Stalker» в папку ");
        sb3.append(file.getAbsolutePath());
        sb3.append(". Сборки и «кэши» из интернета часто бывают обрезаны или переделаны — с ними порт не работает.");
        return sb3.toString();
    }

    static boolean hasForeign(File file) {
        for (String[] strArr : FOREIGN) {
            if (findIgnoreCase(findDirIgnoreCase(file, strArr[0]), strArr[1]) != null) {
                return true;
            }
        }
        return false;
    }

    /* JADX WARN: Multi-variable type inference failed */
    static String checkMixed(File file, boolean[] zArr) {
        ArrayList arrayList;
        File[] fileArr;
        String str;
        ArrayList arrayList2;
        File[] fileArr2 = null;
        if (CocFiles.active(file)) {
            return null;
        }
        ArrayList arrayList3 = new ArrayList();
        ArrayList arrayList4 = new ArrayList();
        String[] strArr = {"content/resources", "content/patches", "content/language"};
        int i = 0;
        while (i < 3) {
            String str2 = strArr[i];
            File findDirIgnoreCase = str2.isEmpty() ? file : findDirIgnoreCase(file, str2);
            File[] listFiles = findDirIgnoreCase == null ? fileArr2 : findDirIgnoreCase.listFiles();
            if (listFiles != null) {
                int length = listFiles.length;
                int i2 = 0;
                while (i2 < length) {
                    File file2 = listFiles[i2];
                    String lowerCase = file2.getName().toLowerCase(Locale.ROOT);
                    if (file2.isFile() && lowerCase.matches(".*\\.x?db[0-9a-z]?$")) {
                        if (str2.isEmpty()) {
                            str = file2.getName();
                            fileArr = fileArr2;
                        } else {
                            fileArr = fileArr2;
                            str = str2 + "/" + file2.getName();
                        }
                        if (lowerCase.matches(".*\\(\\d+\\).*")) {
                            arrayList3.add(str);
                        }
                        String[][] strArr2 = FOREIGN;
                        int length2 = strArr2.length;
                        int i3 = 0;
                        while (i3 < length2) {
                            String[] strArr3 = strArr2[i3];
                            if (str2.equalsIgnoreCase(strArr3[0]) && lowerCase.equals(strArr3[1])) {
                                arrayList2 = arrayList3;
                                arrayList4.add(str2 + "/" + file2.getName());
                            } else {
                                arrayList2 = arrayList3;
                            }
                            i3++;
                            arrayList3 = arrayList2;
                        }
                        arrayList = arrayList3;
                    } else {
                        arrayList = arrayList3;
                        fileArr = fileArr2;
                    }
                    i2++;
                    fileArr2 = fileArr;
                    arrayList3 = arrayList;
                }
            }
            i++;
            fileArr2 = fileArr2;
            arrayList3 = arrayList3;
        }
        ArrayList arrayList5 = arrayList3;
        String str3 = fileArr2;
        if (arrayList5.isEmpty() && arrayList4.isEmpty()) {
            return str3;
        }
        boolean z = !arrayList4.isEmpty() && archiveCount(file) < FULL_ARCHIVES;
        zArr[0] = z;
        if (z) {
            return "Похоже, выбрана папка другой игры — «Чистое небо». Лаунчеру «True Stalker» нужны файлы своей игры: архивы «Чистого неба» он запустить не может.\n\n" + lines(arrayList4) + "\nВыберите в лаунчере папку «True Stalker» или скопируйте папку content заново из своей копии игры в новую пустую папку.";
        }
        StringBuilder sb = new StringBuilder("В папке игры лежат лишние архивы. Движок подключает все архивы папки подряд, они перекрывают друг друга — игра вылетает при загрузке или посреди игры.\n\n");
        if (!arrayList4.isEmpty()) {
            sb.append("Файлы «Чистого неба» — у «True Stalker» таких нет:\n");
            sb.append(lines(arrayList4));
            sb.append('\n');
        }
        if (!arrayList5.isEmpty()) {
            sb.append("Повторные копии — «(1)», «(2)» к имени добавляет браузер или файловый менеджер при повторном скачивании:\n");
            sb.append(lines(arrayList5));
            sb.append('\n');
        }
        sb.append("Что сделать: каждой игре — своя папка. Удалите из ");
        sb.append(file.getAbsolutePath());
        sb.append(" повторы и файлы другой игры или скопируйте папку content заново из своей копии игры в новую пустую папку и выберите её в лаунчере.");
        return sb.toString();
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
        int i = 0;
        if (str.indexOf(47) > 0) {
            String[] split = str.split("/");
            int length = split.length;
            while (i < length) {
                file = findDirIgnoreCase(file, split[i]);
                if (file == null) {
                    return null;
                }
                i++;
            }
            return file;
        }
        File[] listFiles = file == null ? null : file.listFiles();
        if (listFiles == null) {
            return null;
        }
        int length2 = listFiles.length;
        while (i < length2) {
            File file2 = listFiles[i];
            if (file2.isDirectory() && file2.getName().equalsIgnoreCase(str)) {
                return file2;
            }
            i++;
        }
        return null;
    }

    private static File findIgnoreCase(File file, String str) {
        File[] listFiles = file == null ? null : file.listFiles();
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

    /* JADX WARN: Code restructure failed: missing block: B:32:0x00cd, code lost:
    
        r2.close();
     */
    /* JADX WARN: Code restructure failed: missing block: B:33:0x00d0, code lost:
    
        return r11;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    static java.lang.String archiveProblem(java.io.File r22) {
        /*
            Method dump skipped, instructions count: 240
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.ts.GameFiles.archiveProblem(java.io.File):java.lang.String");
    }

    static String lackSummary(File file) {
        String str;
        StringBuilder sb = new StringBuilder();
        StringBuilder sb2 = new StringBuilder();
        String[][] strArr = REQUIRED;
        int length = strArr.length;
        int i = 0;
        while (true) {
            if (i >= length) {
                break;
            }
            String[] strArr2 = strArr[i];
            File findIgnoreCase = findIgnoreCase(findDirIgnoreCase(file, strArr2[0]), strArr2[1]);
            if (findIgnoreCase == null) {
                sb.append(sb.length() != 0 ? ", " : "");
                sb.append(strArr2[1]);
            } else if (archiveProblem(findIgnoreCase) != null) {
                sb2.append(sb2.length() != 0 ? ", " : "");
                sb2.append(strArr2[1]);
            }
            i++;
        }
        if (sb.length() > 0) {
            str = "нет " + String.valueOf(sb);
        } else {
            str = "";
        }
        if (sb2.length() <= 0) {
            return str;
        }
        return str + (str.isEmpty() ? "" : "; ") + "не до конца: " + String.valueOf(sb2);
    }

    static int archiveCount(File file) {
        if (file == null || !file.isDirectory()) {
            return 0;
        }
        int i = 0;
        for (String[] strArr : REQUIRED) {
            if (findIgnoreCase(findDirIgnoreCase(file, strArr[0]), strArr[1]) != null) {
                i++;
            }
        }
        return i;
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

    static String restoreLevelsDb0(File file) {
        String[] list;
        if (file != null || file == null || !file.isDirectory() || findIgnoreCase(findDirIgnoreCase(file, "levels"), "levels.db0") != null) {
            return null;
        }
        String absolutePath = storageRoot().getAbsolutePath();
        ArrayList arrayList = new ArrayList();
        for (File file2 = file; file2 != null; file2 = file2.getParentFile()) {
            arrayList.add(file2);
            if (file2.getAbsolutePath().equals(absolutePath) || file2.getAbsolutePath().length() <= absolutePath.length()) {
                break;
            }
        }
        arrayList.add(new File(absolutePath, "Download"));
        arrayList.add(new File(absolutePath, "Documents"));
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            File findIgnoreCase = findIgnoreCase(findDirIgnoreCase(findDirIgnoreCase((File) it.next(), "db"), "levels"), "levels.db0");
            if (findIgnoreCase != null && findIgnoreCase.length() >= 104857600) {
                File findDirIgnoreCase = findDirIgnoreCase(file, "levels");
                if (findDirIgnoreCase == null) {
                    findDirIgnoreCase = new File(file, "levels");
                }
                File file3 = new File(findDirIgnoreCase, "levels.db0");
                if (findIgnoreCase.length() == LEVELS_DB0_SIZE && ((findDirIgnoreCase.isDirectory() || findDirIgnoreCase.mkdirs()) && findIgnoreCase.renameTo(file3))) {
                    File parentFile = findIgnoreCase.getParentFile();
                    File parentFile2 = parentFile == null ? null : parentFile.getParentFile();
                    String[] list2 = parentFile != null ? parentFile.list() : null;
                    if (list2 != null && list2.length == 0 && parentFile.delete() && parentFile2 != null && (list = parentFile2.list()) != null && list.length == 0) {
                        parentFile2.delete();
                    }
                    Log.i("stalker", "levels.db0 restored: " + String.valueOf(findIgnoreCase) + " -> " + String.valueOf(file3));
                    return "Вернули на место файл levels/levels.db0: его унёс в " + findIgnoreCase.getParent() + " лаунчер Anomaly при поиске своей папки.";
                }
                if (findIgnoreCase.length() != OTHER_LEVELS_DB0_SIZE) {
                    return "Файла levels/levels.db0 нет, но похожий лежит в " + findIgnoreCase.getParent() + " — его мог унести лаунчер Anomaly. Если это файл этой игры, перенесите его в " + file3.getParent() + ".";
                }
            }
        }
        return null;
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
        String[] strArr = {"Download/TrueStalker", "TrueStalker", "Download/True Stalker", "True Stalker", "Download/Call of Pripyat", "Call of Pripyat", "Games/Call of Pripyat", "Download/Зов Припяти", "Зов Припяти", "Download/Stalker CoP", "Stalker CoP"};
        File file = null;
        int i = 0;
        File file2 = null;
        int i2 = 0;
        for (File file3 : gameStorageRoots) {
            for (int i3 = 0; i3 < 11; i3++) {
                File file4 = new File(file3, strArr[i3]);
                int archiveCount = archiveCount(file4);
                if (archiveCount >= FULL_ARCHIVES) {
                    return file4;
                }
                if (archiveCount > i2) {
                    i2 = archiveCount;
                    file2 = file4;
                }
            }
        }
        if (z) {
            return file2;
        }
        ArrayDeque arrayDeque = new ArrayDeque();
        ArrayDeque arrayDeque2 = new ArrayDeque();
        HashSet hashSet = new HashSet();
        for (File file5 : gameStorageRoots) {
            File[] fileArr = {new File(file5, "Download"), new File(file5, "Documents"), file5};
            for (int i4 = 0; i4 < 3; i4++) {
                arrayDeque.add(fileArr[i4]);
                arrayDeque2.add(0);
            }
        }
        int i5 = 0;
        int i6 = 0;
        while (!arrayDeque.isEmpty() && i5 < 1500) {
            File file6 = (File) arrayDeque.poll();
            int intValue = ((Integer) arrayDeque2.poll()).intValue();
            try {
                absolutePath = file6.getCanonicalPath();
            } catch (Exception unused) {
                absolutePath = file6.getAbsolutePath();
            }
            if (hashSet.add(absolutePath)) {
                i5++;
                int archiveCount2 = archiveCount(file6);
                if (archiveCount2 > i6) {
                    file = file6;
                    i6 = archiveCount2;
                }
                if (archiveCount2 >= FULL_ARCHIVES) {
                    return file6;
                }
                if (intValue < 4 && (listFiles = file6.listFiles()) != null) {
                    int length = listFiles.length;
                    int i7 = i;
                    while (i7 < length) {
                        File file7 = listFiles[i7];
                        String name = file7.getName();
                        File file8 = file;
                        if (file7.isDirectory() && !name.startsWith(".") && (intValue != 0 || !gameStorageRoots.contains(file6) || !name.equals("Android"))) {
                            arrayDeque.add(file7);
                            arrayDeque2.add(Integer.valueOf(intValue + 1));
                        }
                        i7++;
                        file = file8;
                    }
                }
                file = file;
                i = 0;
            }
        }
        return (file2 == null || i2 < i6) ? file : file2;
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
        return new File(context.getDir("files_ts", 0), "overlay_" + Integer.toHexString(file.getAbsolutePath().hashCode()) + ".txt");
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
        return new File(context.getDir("files_ts", 0), "overlay_known_" + Integer.toHexString(file.getAbsolutePath().hashCode()) + ".txt");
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
        return new File(file, CocFiles.active(file) ? "openxray_coc" : gunslinger(file) ? OWN_DIR_GS : OWN_DIR);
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
        return "Через несколько секунд после запуска к игре подключился " + ((str == null || !str.contains("zygote")) ? "посторонний системный процесс" : "системный процесс Zygote (из него запускаются все приложения)") + " и заморозил её. В обычном Android так не бывает — так работают:\n• права суперпользователя (Magisk, KernelSU, APatch) с модулями Zygisk или LSPosed;\n• модули и программы, которые показывают счётчик кадров, «разблокируют» FPS или «ускоряют» игры.\n\nЧто сделать:\n1. Добавьте игру в исключения: DenyList в Magisk или «исключить модули» в KernelSU/APatch — пакет ru.stalker.cop (игра работает в процессе ru.stalker.cop:game).\n2. Или отключите такие модули, перезагрузите устройство и запустите игру снова.\n\nИгра на таком устройстве сама закрылась, чтобы не висеть на застывшем экране.";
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
        if (sb.length() > 0 && lastLog != null && lastLog.lastModified() >= j - 2000 && !sb.toString().contains("signal ") && !sb.toString().contains("uncaught exception") && !sb.toString().contains("process exit(") && tail(lastLog, MP_FREE_SKINS).contains("fast exit")) {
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
        long j;
        File ownDir = ownDir(file);
        boolean gunslinger = gunslinger(file);
        File file2 = new File(ownDir, "gamedata");
        File appdata = appdata(file);
        mkdirs(new File(appdata, "logs"));
        mkdirs(new File(appdata, "savedgames"));
        mkdirs(new File(appdata, "screenshots"));
        CloudSaves.normalizeNames(new File(appdata, "savedgames"));
        String apkStamp = apkStamp(context);
        File file3 = new File(ownDir, ".overlay_stamp");
        String[] list = new File(file2, "shaders/gl").list();
        int i3 = 0;
        boolean z = list != null && list.length > 100 && overlayShadersComplete(context, file2);
        File file4 = new File(ownDir, MODS_KEEP);
        if (file4.isDirectory() && apkStamp.equals(readText(file3))) {
            restoreUserFiles(file2, file4);
        }
        if (!apkStamp.equals(readText(file3)) || !file2.isDirectory() || !z) {
            progress.onProgress("Распаковка файлов движка…");
            stashUserFiles(context, file2, file4);
            deleteTree(file2);
            extractTree(context.getAssets(), "ts/overlay", file2, new int[]{0}, progress);
            if (gunslinger) {
                for (String str : GS_SKIP) {
                    new File(file2, str).delete();
                }
            }
            if (CocFiles.active(file)) {
                CocFiles.overlay(context, file, file2);
            }
            writeOverlayManifest(context, file2);
            writeText(file3, apkStamp);
            restoreUserFiles(file2, file4);
        }
        File fsgameFile = fsgameFile(file);
        String fsgame = fsgame(gunslinger ? gunslingerDir(file).getName() : null);
        if (CocFiles.active(file)) {
            StringBuilder sb = new StringBuilder();
            for (String str2 : fsgame.split("\n")) {
                if (!str2.startsWith("$arch_dir") && !str2.startsWith("$game_arch_mp$")) {
                    if (str2.startsWith("$game_data$")) {
                        sb.append("$arch_dir$ = true| false| $fs_root$| ..\\");
                        sb.append(CocFiles.dir(file).getName());
                        sb.append("\\\n");
                    }
                    sb.append(str2);
                    sb.append('\n');
                }
            }
            fsgame = sb.toString();
        }
        if (!CocFiles.active(file)) {
            fsgame = withShopPacks(file, fsgame);
        }
        writeText(fsgameFile, fsgame);
        if (!fsgame.equals(readText(fsgameFile))) {
            writeText(fsgameFile, fsgame);
        }
        boolean exists = new File(appdata, "user.ltx").exists();
        long round = Math.round(totalRam(context) / 1.073741824E9d);
        SharedPreferences sharedPreferences = context.getSharedPreferences("launcher_ts", 4);
        if (exists || sharedPreferences.contains(PREF_GFX)) {
            j = 6;
        } else {
            j = 6;
            sharedPreferences.edit().putInt(PREF_GFX, round <= 4 ? 0 : round <= 6 ? 1 : 2).apply();
        }
        setUserSettings(new File(appdata, "user.ltx"), new String[][]{new String[]{"vid_mode", i + "x" + i2}, new String[]{"rs_fps_limit", Integer.toString(fpsLimit(context))}, new String[]{"rs_v_sync", fpsVSync(context) ? "on" : "off"}, new String[]{"rs_refresh_60hz", "off"}, new String[]{"rs_perf_pressure_force", context.getSharedPreferences("launcher_ts", 4).getBoolean(PREF_KEEP_GFX, false) ? "0" : "-1"}, new String[]{"mobile_aim_assist", aimAssistValue(context)}, new String[]{"mouse_smooth", GameSettings.fmt((lookSmooth(context) / 100.0f) * 0.8f)}});
        if (!exists) {
            Map<String, String> preset = GameSettings.preset(round <= 4 ? 0 : round <= j ? 1 : 2);
            String[][] strArr = new String[preset.size()][];
            for (Map.Entry<String, String> entry : preset.entrySet()) {
                strArr[i3] = new String[]{entry.getKey(), entry.getValue()};
                i3++;
            }
            setUserSettings(new File(appdata, "user.ltx"), strArr);
            sharedPreferences.edit().putBoolean("gfx_v2", true).apply();
        }
        if (!GameSettings.read(new File(appdata, "user.ltx")).containsKey("renderer")) {
            setUserSettings(new File(appdata, "user.ltx"), new String[][]{new String[]{"renderer", "renderer_r3"}});
        }
        applyGamepad(context, new File(appdata, "user.ltx"));
        applyGraphics(context, new File(appdata, "user.ltx"));
        GameSettings.migrateGamepadY(context, new File(appdata, "user.ltx"));
        GameSettings.applyPending(context, new File(appdata, "user.ltx"));
        GameSettings.migrateSunShadows(context, new File(appdata, "user.ltx"));
        limitTextures(new File(appdata, "user.ltx"), totalRam(context), gunslinger);
    }

    static void limitTextures(File file, long j, boolean z) throws IOException {
        long j2 = j / 1048576;
        int i = 1;
        int i2 = 0;
        int i3 = j2 < 3300 ? 2 : j2 < 4700 ? 1 : 0;
        if (z) {
            if (j2 < 3300) {
                i = 3;
            } else if (j2 < 4700) {
                i = 2;
            } else if (j2 >= 7000) {
                i = 0;
            }
            i3 = i;
        }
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

    static void applyGraphics(Context context, File file) throws IOException {
        SharedPreferences sharedPreferences = context.getSharedPreferences("launcher_ts", 4);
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
            setUserSettings(file, strArr[max]);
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
        SharedPreferences sharedPreferences = context.getSharedPreferences("launcher_ts", 4);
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
        int i = context.getSharedPreferences("launcher_ts", 4).getInt(PREF_FPS, 4);
        return FPS_LIMITS[Math.max(0, Math.min(r0.length - 1, i))];
    }

    static int lookSmooth(Context context) {
        return Math.max(0, Math.min(100, context.getSharedPreferences("launcher_ts", 4).getInt(PREF_LOOK_SMOOTH, LOOK_SMOOTH_DEFAULT)));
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
        SharedPreferences sharedPreferences = context.getSharedPreferences("launcher_ts", 4);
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

    static long totalRam(Context context) {
        ActivityManager.MemoryInfo memoryInfo = new ActivityManager.MemoryInfo();
        ((ActivityManager) context.getSystemService("activity")).getMemoryInfo(memoryInfo);
        return memoryInfo.totalMem;
    }

    private static String fsgame(String str) {
        String str2;
        if (str == null) {
            str2 = "";
        } else {
            str2 = "$arch_dir_gunslinger$   = false| false| $fs_root$|            ..\\" + str + "\\\n";
        }
        return ";abbreviation           = recurs|notif|  root|                  add|        ext|            description\n$app_data_root$         = true|  false| $fs_root$|            appdata\\\n$arch_dir$              = false| false| $fs_root$\n$game_arch_mp$          = false| false| $fs_root$|            ..\\mp\\\n$arch_dir_resources$    = false| false| $fs_root$|            ..\\content\\resources\\\n$arch_dir_patches$      = false| true|  $fs_root$|            ..\\content\\patches\\\n$arch_dir_language$     = false| true|  $fs_root$|            ..\\content\\language\\\n" + str2 + "$game_data$             = false| true|  $fs_root$|            gamedata\\\n$game_ai$               = true|  false| $game_data$|          ai\\\n$game_spawn$            = true|  false| $game_data$|          spawns\\\n$game_levels$           = true|  false| $game_data$|          levels\\\n$game_meshes$           = true|  true|  $game_data$|          meshes\\|       *.ogf;*.omf|   Game Object files\n$game_anims$            = true|  true|  $game_data$|          anims\\|        *.anm;*.anms|  Animation files\n$game_dm$               = true|  true|  $game_data$|          meshes\\|       *.dm|          Detail Model files\n$game_shaders$          = true|  true|  $game_data$|          shaders\\\n$game_sounds$           = true|  true|  $game_data$|          sounds\\\n$game_textures$         = true|  true|  $game_data$|          textures\\\n$game_config$           = true|  false| $game_data$|          configs\\\n$game_weathers$         = true|  false| $game_config$|        environment\\weathers\n$game_weather_effects$  = true|  false| $game_config$|        environment\\weather_effects\n$textures$              = true|  true|  $game_data$|          textures\\\n$level$                 = false| false| $game_levels$\n$game_scripts$          = true|  false| $game_data$|          scripts\\|      *.script|      Game script files\n$logs$                  = true|  false| $app_data_root$|      logs\\\n$screenshots$           = true|  false| $app_data_root$|      screenshots\\\n$game_saves$            = true|  false| $app_data_root$|      savedgames\\\n$downloads$             = false| false| $app_data_root$\n";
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
                    if (!assetExists(context.getAssets(), "ts/overlay", str)) {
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
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.ts.GameFiles.writeText(java.io.File, java.lang.String):void");
    }

    static String withShopPacks(File file, String str) {
        int lastIndexOf;
        int indexOf;
        if (file == null || !new File(file, "db/mobile_mods").isDirectory() || (lastIndexOf = str.lastIndexOf("\n$arch_dir")) < 0 || (indexOf = str.indexOf(10, lastIndexOf + 1)) < 0) {
            return str;
        }
        int i = indexOf + 1;
        return str.substring(0, i) + "$arch_dir_mobile_mods$  = true|  false| $fs_root$|            ..\\db\\mobile_mods\\\n" + str.substring(i);
    }
}
