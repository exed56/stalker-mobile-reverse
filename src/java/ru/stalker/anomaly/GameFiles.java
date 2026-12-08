package ru.stalker.anomaly;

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
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Locale;
import java.util.Set;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import java.util.zip.CRC32;

/* loaded from: classes.dex */
final class GameFiles {
    static final long FOREIGN_LEVELS_DB0 = 104857600;
    static final int FPS_DEFAULT = 4;
    static final String FSGAME = "fsgame.ltx";
    static final int FULL_ARCHIVES;
    static final int GFX_DEFAULT = 2;
    static final int LOOK_SMOOTH_DEFAULT = 50;
    static final String MODS_KEEP = ".mods_keep";
    static final String OWN_DIR = "openxray";
    static final String PREF_FPS = "fps_idx";
    static final String PREF_GFX = "gfx_idx";
    static final String PREF_GFX_APPLIED = "gfx_applied";
    static final String PREF_GPU_OOM_BUMP = "gpu_oom_bump";
    static final String PREF_KEEP_GFX = "keep_gfx";
    static final String PREF_LANG = "game_lang";
    static final String PREF_LANG_WRITTEN = "game_lang_written";
    static final String PREF_LOOK_SMOOTH = "look_smooth";
    static final String PREF_TEX_CAP_KILLS = "tex_cap_kills";
    static final String PREF_TEX_OVER_CAP = "tex_over_cap";
    static final String[][] REQUIRED;
    static final String SHARED_MANIFEST = ".overlay_manifest.txt";
    static final String SP_ARENAS_RE = "zaton|l02_garbage";
    static final String TRACED_TITLE = "Игру остановила другая программа";
    static volatile boolean arenaLaunch;
    static final String[][] ALL_ARCHIVES = {new String[]{"db/configs", "ai.db0 configs.db0 scripts.db0 spawns.db0"}, new String[]{"db", "files.db0 shaders.db0"}, new String[]{"db/levels", "levels.db0 level_jupiter.db0 level_jupiter_underground.db0 level_k00_marsh.db0 level_k01_darkscape.db0 level_k02_trucks_cemetery.db0 level_l01_escape.db0 level_l02_garbage.db0 level_l03u_agr_underground.db0 level_l03_agroprom.db0 level_l04u_labx18.db0 level_l04_darkvalley.db0 level_l05_bar.db0 level_l06_rostok.db0 level_l07_military.db0 level_l08u_brainlab.db0 level_l08_yantar.db0 level_l09_deadcity.db0 level_l10u_bunker.db0 level_l10_limansk.db0 level_l10_radar.db0 level_l10_red_forest.db0 level_l11_hospital.db0 level_l11_pripyat.db0 level_l12u_control_monolith.db0 level_l12u_sarcofag.db0 level_l12_stancia.db0 level_l12_stancia_2.db0 level_l13u_warlab.db0 level_l13_generators.db0 level_labx8.db0 level_pripyat.db0 level_y04_pole.db0 level_zaton.db0"}, new String[]{"db/meshes", "anims.db0 meshes.db0 meshes_actors.db0 meshes_dynamics.db0 meshes_weapons.db0"}, new String[]{"db/sounds", "sounds.db0 sounds_ambient.db0 sounds_music.db0 sounds_voices.db0"}, new String[]{"db/textures", "textures.db0 textures.db1 textures.db2 textures.db3 textures.db4 textures_actors.db0 textures_actors.db1 textures_concrete.db0 textures_concrete.db1 textures_detail.db0 textures_metal.db0 textures_metal.db1 textures_sky.db0 textures_stone.db0 textures_ui.db0 textures_weapons.db0 textures_weapons.db1 textures_weapons.db2"}};
    static final int[] FPS_LIMITS = {30, 45, 60, -1, -2};
    static final String[] FPS_NAMES = {"30", "45", "60", "Экран", "Авто"};
    static final String[] GFX_NAMES = {"Экономно", "Баланс", "Высоко"};
    private static final String[][][] GFX = {new String[][]{new String[]{"r2_ssao", "st_opt_off"}, new String[]{"r2_sun_shafts", "st_opt_off"}, new String[]{"r2_dof_enable", "off"}, new String[]{"r2_volumetric_lights", "off"}, new String[]{"r3_volumetric_smoke", "off"}, new String[]{"r3_dynamic_wet_surfaces", "off"}, new String[]{"r3_water_refl", "st_opt_off"}, new String[]{"r2_steep_parallax", "off"}, new String[]{"r2_ls_bloom_fast", "off"}, new String[]{"r2_soft_water", "off"}, new String[]{"r2_soft_particles", "off"}, new String[]{"r2_smap_size", "1024"}, new String[]{"r2_sun_quality", "st_opt_low"}, new String[]{"r__tf_aniso", "2"}, new String[]{"r__detail_density", "0.8"}}, new String[][]{new String[]{"r2_ssao", "st_opt_off"}, new String[]{"r2_sun_shafts", "st_opt_off"}, new String[]{"r2_dof_enable", "off"}, new String[]{"r2_volumetric_lights", "off"}, new String[]{"r3_volumetric_smoke", "off"}, new String[]{"r3_dynamic_wet_surfaces", "off"}, new String[]{"r3_water_refl", "st_opt_low"}, new String[]{"r2_steep_parallax", "off"}, new String[]{"r2_ls_bloom_fast", "off"}, new String[]{"r2_soft_water", "on"}, new String[]{"r2_soft_particles", "on"}, new String[]{"r2_smap_size", "1536"}, new String[]{"r2_sun_quality", "st_opt_low"}, new String[]{"r__tf_aniso", "4"}, new String[]{"r__detail_density", "0.6"}}, new String[][]{new String[]{"r2_ssao", "st_opt_high"}, new String[]{"r2_sun_shafts", "st_opt_medium"}, new String[]{"r2_dof_enable", "on"}, new String[]{"r2_volumetric_lights", "on"}, new String[]{"r3_volumetric_smoke", "on"}, new String[]{"r3_dynamic_wet_surfaces", "on"}, new String[]{"r3_water_refl", "st_opt_high"}, new String[]{"r2_steep_parallax", "on"}, new String[]{"r2_ls_bloom_fast", "off"}, new String[]{"r2_soft_water", "on"}, new String[]{"r2_soft_particles", "on"}, new String[]{"r2_smap_size", "2048"}, new String[]{"r2_sun_quality", "st_opt_medium"}, new String[]{"r__tf_aniso", "4"}, new String[]{"r__detail_density", "0.3"}}};
    private static final Set<String> placementFixed = Collections.synchronizedSet(new HashSet());
    static final Set<String> SETTINGS_FILES = new HashSet(Arrays.asList("configs/localization.ltx", "configs/axr_options.ltx"));
    static final String[][] DM_MAPS = {new String[]{"zaton", "Затон · 16 на 16"}, new String[]{"l02_garbage", "Свалка · 16 на 16"}, new String[]{"mp_pool", "Бассейн"}, new String[]{"mp_bath", "Баня"}, new String[]{"mp_workshop", "Цех"}, new String[]{"mp_close_combat", "Ближний бой"}, new String[]{"mp_sport_center", "Спорткомплекс"}, new String[]{"mp_darkvalley", "Тёмная долина"}, new String[]{"mp_agroprom", "Агропром"}, new String[]{"mp_lost_village", "Заброшенная деревня"}, new String[]{"mp_factory", "Завод"}, new String[]{"mp_atp", "АТП"}, new String[]{"mp_garbage", "Свалка"}, new String[]{"mp_firestation", "Пожарная часть"}, new String[]{"mp_training_camp", "Тренировочный лагерь"}, new String[]{"mp_rembasa", "Рембаза"}, new String[]{"mp_pripyat", "Припять"}, new String[]{"mp_limansk", "Лиманск"}, new String[]{"mp_military1", "Армейские склады"}, new String[]{"mp_railroad", "Железная дорога"}, new String[]{"mp_rostok", "Росток"}, new String[]{"mp_autostation", "Автостанция"}};
    static final String[][] MP_TYPES = {new String[]{"dm", "Бой насмерть"}, new String[]{"tdm", "Командный бой"}, new String[]{"ah", "Охота за артефактами"}, new String[]{"cta", "Захват артефакта"}};
    static final String[][] MP_LIMITED = {new String[]{"zaton", "dm,tdm"}, new String[]{"l02_garbage", "dm,tdm"}, new String[]{"mp_pool", "dm,tdm"}, new String[]{"mp_firestation", "dm,tdm,cta"}, new String[]{"mp_rembasa", "dm,tdm,ah"}, new String[]{"mp_sport_center", "dm,tdm,ah"}};

    interface Progress {
        void onProgress(String str);
    }

    static {
        String[][] strArr = {new String[]{"db", "files.db0"}, new String[]{"db/configs", "configs.db0"}, new String[]{"db/configs", "scripts.db0"}, new String[]{"db/configs", "spawns.db0"}, new String[]{"db/levels", "levels.db0"}, new String[]{"db/meshes", "meshes.db0"}, new String[]{"db/sounds", "sounds.db0"}, new String[]{"db/textures", "textures.db0"}};
        REQUIRED = strArr;
        FULL_ARCHIVES = strArr.length;
    }

    static List<String> missingArchives(File file) {
        ArrayList arrayList = new ArrayList();
        for (String[] strArr : ALL_ARCHIVES) {
            File findDirIgnoreCase = findDirIgnoreCase(file, strArr[0]);
            for (String str : strArr[1].split(" +")) {
                if (findIgnoreCase(findDirIgnoreCase, str) == null) {
                    arrayList.add(str);
                }
            }
        }
        return arrayList;
    }

    private GameFiles() {
    }

    static File storageRoot() {
        return Environment.getExternalStorageDirectory();
    }

    static void fixPatchPlacement(File file) {
        if (file == null) {
            return;
        }
        File findDirIgnoreCase = findDirIgnoreCase(file, "patches");
        File[] listFiles = findDirIgnoreCase == null ? null : findDirIgnoreCase.listFiles();
        if (listFiles != null) {
            for (File file2 : listFiles) {
                if (file2.isFile() && file2.getName().toLowerCase(Locale.ROOT).startsWith("xpatch_")) {
                    return;
                }
            }
        }
        File[] fileArr = {findDirIgnoreCase(file, "localization"), file};
        for (int i = 0; i < 2; i++) {
            File file3 = fileArr[i];
            File[] listFiles2 = file3 == null ? null : file3.listFiles();
            if (listFiles2 != null) {
                for (File file4 : listFiles2) {
                    String lowerCase = file4.getName().toLowerCase(Locale.ROOT);
                    if (file4.isFile() && lowerCase.startsWith("xpatch_") && lowerCase.endsWith(".db")) {
                        if (findDirIgnoreCase == null) {
                            findDirIgnoreCase = new File(file, "patches");
                            if (!findDirIgnoreCase.isDirectory() && !findDirIgnoreCase.mkdirs()) {
                                return;
                            }
                        }
                        File file5 = new File(findDirIgnoreCase, file4.getName());
                        if (!file5.exists()) {
                            file4.renameTo(file5);
                        }
                    }
                }
            }
        }
    }

    static String checkArchives(File file) {
        char c;
        File[] fileArr;
        File[] fileArr2;
        char c2;
        StringBuilder sb;
        File[] fileArr3;
        int i;
        String archiveProblem;
        StringBuilder sb2 = new StringBuilder();
        StringBuilder sb3 = new StringBuilder();
        StringBuilder sb4 = new StringBuilder();
        String[][] strArr = REQUIRED;
        int length = strArr.length;
        int i2 = 0;
        while (true) {
            c = '/';
            if (i2 >= length) {
                break;
            }
            String[] strArr2 = strArr[i2];
            File findIgnoreCase = findIgnoreCase(findDirIgnoreCase(file, strArr2[0]), strArr2[1]);
            if (findIgnoreCase == null) {
                sb3.append(sb3.length() != 0 ? ", " : "");
                sb3.append(strArr2[0]);
                sb3.append('/');
                sb3.append(strArr2[1]);
            } else {
                String archiveProblem2 = archiveProblem(findIgnoreCase);
                if (archiveProblem2 != null) {
                    sb2.append("— ");
                    sb2.append(strArr2[0]);
                    sb2.append('/');
                    sb2.append(findIgnoreCase.getName());
                    sb2.append(": ");
                    sb2.append(archiveProblem2);
                    sb2.append('\n');
                }
            }
            i2++;
        }
        int i3 = 1;
        File findDirIgnoreCase = findDirIgnoreCase(file, "db");
        File[] listFiles = findDirIgnoreCase == null ? null : findDirIgnoreCase.listFiles();
        if (listFiles != null) {
            int length2 = listFiles.length;
            int i4 = 0;
            while (i4 < length2) {
                File file2 = listFiles[i4];
                if (file2.isDirectory()) {
                    fileArr = file2.listFiles();
                } else {
                    File[] fileArr4 = new File[i3];
                    fileArr4[0] = file2;
                    fileArr = fileArr4;
                }
                if (fileArr == null) {
                    fileArr2 = listFiles;
                    c2 = c;
                } else {
                    int length3 = fileArr.length;
                    int i5 = 0;
                    while (i5 < length3) {
                        File file3 = fileArr[i5];
                        String lowerCase = file3.getName().toLowerCase(Locale.ROOT);
                        if (!file3.isFile() || !lowerCase.matches(".*\\.db[0-9a-z]?$")) {
                            sb = sb4;
                            fileArr3 = listFiles;
                            i = length3;
                        } else if (lowerCase.startsWith(".download_")) {
                            fileArr3 = listFiles;
                            i = length3;
                            File file4 = new File(file3.getParentFile(), file3.getName().substring(10));
                            if (file4.isFile() && archiveProblem(file4) == null) {
                                if (!file3.delete()) {
                                    file3.deleteOnExit();
                                }
                            } else {
                                sb4.append(sb4.length() == 0 ? "" : ", ");
                                sb4.append(file2.getName());
                                sb4.append('/');
                                sb4.append(file4.getName());
                            }
                            sb = sb4;
                        } else {
                            fileArr3 = listFiles;
                            i = length3;
                            String[][] strArr3 = REQUIRED;
                            int length4 = strArr3.length;
                            boolean z = false;
                            int i6 = 0;
                            while (i6 < length4) {
                                String[][] strArr4 = strArr3;
                                StringBuilder sb5 = sb4;
                                if (file3.getName().equalsIgnoreCase(strArr3[i6][1])) {
                                    z = true;
                                }
                                i6++;
                                strArr3 = strArr4;
                                sb4 = sb5;
                            }
                            sb = sb4;
                            if (!z && (archiveProblem = archiveProblem(file3)) != null) {
                                sb2.append("— ");
                                sb2.append(file2.getName());
                                sb2.append('/');
                                sb2.append(file3.getName());
                                sb2.append(": ");
                                sb2.append(archiveProblem);
                                sb2.append('\n');
                            }
                            i5++;
                            listFiles = fileArr3;
                            length3 = i;
                            sb4 = sb;
                        }
                        i5++;
                        listFiles = fileArr3;
                        length3 = i;
                        sb4 = sb;
                    }
                    fileArr2 = listFiles;
                    c2 = '/';
                }
                i3 = 1;
                i4++;
                c = c2;
                listFiles = fileArr2;
                sb4 = sb4;
            }
        }
        StringBuilder sb6 = sb4;
        if (sb2.length() == 0 && sb3.length() == 0) {
            if (sb6.length() == 0) {
                return null;
            }
            return "Загрузка игры не закончена: не докачаны " + String.valueOf(sb6) + ".\n\nОткройте «Загрузка игры» и нажмите «Скачать» ещё раз — загрузка продолжится с того же места.";
        }
        StringBuilder sb7 = new StringBuilder("С файлами игры что-то не так, с ними игра не запустится.\n\n");
        if (sb3.length() > 0) {
            sb7.append("Нет файлов: ");
            sb7.append((CharSequence) sb3);
            sb7.append("\n\n");
        }
        if (sb2.length() > 0) {
            sb7.append((CharSequence) sb2);
            sb7.append('\n');
        }
        sb7.append("Скопируйте папку db и файл fsgame.ltx заново из своей копии «Аномалии» 1.5.3 в папку ");
        sb7.append(file.getAbsolutePath());
        sb7.append(". Сборки и «кэши» из интернета часто бывают обрезаны или переделаны — с ними порт не работает.");
        return sb7.toString();
    }

    static String checkMixed(File file, boolean[] zArr) {
        ArrayList arrayList = new ArrayList();
        ArrayList arrayList2 = new ArrayList();
        File findDirIgnoreCase = findDirIgnoreCase(file, "db");
        File[] listFiles = findDirIgnoreCase == null ? null : findDirIgnoreCase.listFiles();
        if (findDirIgnoreCase != null) {
            arrayList2.add("db");
        }
        if (listFiles != null) {
            for (File file2 : listFiles) {
                if (file2.isDirectory()) {
                    arrayList2.add("db/" + file2.getName());
                }
            }
        }
        for (String str : (String[]) arrayList2.toArray(new String[0])) {
            File findDirIgnoreCase2 = str.isEmpty() ? file : findDirIgnoreCase(file, str);
            File[] listFiles2 = findDirIgnoreCase2 == null ? null : findDirIgnoreCase2.listFiles();
            if (listFiles2 != null) {
                for (File file3 : listFiles2) {
                    String lowerCase = file3.getName().toLowerCase(Locale.ROOT);
                    if (file3.isFile() && lowerCase.matches(".*\\.x?db[0-9a-z]?$")) {
                        boolean isEmpty = str.isEmpty();
                        String name = file3.getName();
                        if (!isEmpty) {
                            name = str + "/" + name;
                        }
                        if (lowerCase.matches(".*\\(\\d+\\).*")) {
                            arrayList.add(name);
                        }
                    }
                }
            }
        }
        if (arrayList.isEmpty()) {
            return null;
        }
        return "В папке игры лежат лишние архивы. Движок подключает все архивы папки подряд, они перекрывают друг друга — игра вылетает при загрузке или посреди игры.\n\nПовторные копии — «(1)», «(2)» к имени добавляет браузер или файловый менеджер при повторном скачивании:\n" + lines(arrayList) + "\nЧто сделать: удалите из " + file.getAbsolutePath() + " повторы или скопируйте папку db и файл fsgame.ltx заново из своей копии игры в новую пустую папку и выберите её в лаунчере.";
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
        int indexOf = str.indexOf(47);
        if (indexOf > 0) {
            return findDirIgnoreCase(findDirIgnoreCase(file, str.substring(0, indexOf)), str.substring(indexOf + 1));
        }
        File[] listFiles = file == null ? null : file.listFiles();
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

    static File findIgnoreCase(File file, String str) {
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

    /* JADX INFO: Access modifiers changed from: package-private */
    public static File findBaseArchive(File file, String str) {
        int lastIndexOf = str.lastIndexOf(47);
        return findIgnoreCase(findDirIgnoreCase(file, str.substring(0, lastIndexOf)), str.substring(lastIndexOf + 1));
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
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.anomaly.GameFiles.archiveProblem(java.io.File):java.lang.String");
    }

    static String lackSummary(File file) {
        String str;
        StringBuilder sb = new StringBuilder();
        StringBuilder sb2 = new StringBuilder();
        StringBuilder sb3 = new StringBuilder();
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
                if (findAnywhere(file, strArr2[1], 4) != null) {
                    sb3.append(sb3.length() != 0 ? ", " : "");
                    sb3.append(strArr2[1]);
                    sb3.append(" → ");
                    sb3.append(strArr2[0]);
                    sb3.append('/');
                } else {
                    sb.append(sb.length() != 0 ? ", " : "");
                    sb.append(strArr2[1]);
                }
            } else if (strArr2[1].equals("levels.db0") && findIgnoreCase.length() > FOREIGN_LEVELS_DB0) {
                sb.append(sb.length() != 0 ? ", " : "");
                sb.append("levels.db0 (в db/levels лежит файл другой игры — «Зова» или «Неба»)");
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
        if (sb3.length() > 0) {
            String str2 = str.isEmpty() ? "" : "; ";
            str = str + str2 + "лежат не в той папке, перенесите: " + String.valueOf(sb3);
        }
        if (sb2.length() <= 0) {
            return str;
        }
        return str + (str.isEmpty() ? "" : "; ") + "не до конца: " + String.valueOf(sb2);
    }

    static File findAnywhere(File file, String str, int i) {
        File[] listFiles;
        File findAnywhere;
        if (file == null || i < 0 || (listFiles = file.listFiles()) == null) {
            return null;
        }
        for (File file2 : listFiles) {
            if (file2.isFile() && file2.getName().equalsIgnoreCase(str)) {
                return file2;
            }
        }
        for (File file3 : listFiles) {
            if (file3.isDirectory() && !file3.getName().startsWith(".") && (findAnywhere = findAnywhere(file3, str, i - 1)) != null) {
                return findAnywhere;
            }
        }
        return null;
    }

    static int archiveCount(File file) {
        if (file == null || !file.isDirectory()) {
            return 0;
        }
        return countRequired(file);
    }

    static File foreignLevelsDb0(File file) {
        File findIgnoreCase = findIgnoreCase(findDirIgnoreCase(file, "db/levels"), "levels.db0");
        if (findIgnoreCase == null || findIgnoreCase.length() <= FOREIGN_LEVELS_DB0) {
            return null;
        }
        return findIgnoreCase;
    }

    private static int countRequired(File file) {
        int i = 0;
        for (String[] strArr : REQUIRED) {
            File findIgnoreCase = findIgnoreCase(findDirIgnoreCase(file, strArr[0]), strArr[1]);
            if (findIgnoreCase != null && (!strArr[1].equals("levels.db0") || findIgnoreCase.length() <= FOREIGN_LEVELS_DB0)) {
                i++;
            }
        }
        return i;
    }

    static boolean looksAnomaly(File file) {
        if (file == null || !file.isDirectory() || file.getAbsolutePath().toLowerCase(Locale.ROOT).contains("/openxray/")) {
            return false;
        }
        String[] strArr = {"resources", "levels", "localization"};
        for (int i = 0; i < 3; i++) {
            if (findDirIgnoreCase(file, strArr[i]) != null) {
                return false;
            }
        }
        String[] list = file.list();
        if (list != null) {
            for (String str : list) {
                if (str.toLowerCase(Locale.ROOT).startsWith("gamedata.db")) {
                    return false;
                }
            }
        }
        File findDirIgnoreCase = findDirIgnoreCase(file, "db");
        return (findDirIgnoreCase == null || (findAnywhere(findDirIgnoreCase, "configs.db0", 3) == null && findAnywhere(findDirIgnoreCase, "files.db0", 3) == null)) ? false : true;
    }

    static int fixArchivePlacement(File file) {
        File findAnywhere;
        if (file == null || DownloadService.state.running || !looksAnomaly(file) || !placementFixed.add(file.getAbsolutePath())) {
            return 0;
        }
        File findDirIgnoreCase = findDirIgnoreCase(file, "db");
        int i = 0;
        for (String[] strArr : ALL_ARCHIVES) {
            File file2 = new File(file, strArr[0]);
            File findDirIgnoreCase2 = findDirIgnoreCase(file, strArr[0]);
            for (String str : strArr[1].split(" +")) {
                if (findIgnoreCase(findDirIgnoreCase2, str) == null && (findAnywhere = findAnywhere(findDirIgnoreCase, str, 3)) != null && !findAnywhere.getAbsolutePath().toLowerCase(Locale.ROOT).contains("/openxray/") && (!str.equals("levels.db0") || findAnywhere.length() <= FOREIGN_LEVELS_DB0)) {
                    File file3 = new File(findDirIgnoreCase2 != null ? findDirIgnoreCase2 : file2, findAnywhere.getName());
                    if (!file3.exists() && ((file3.getParentFile().isDirectory() || file3.getParentFile().mkdirs()) && findAnywhere.renameTo(file3))) {
                        i++;
                        if (findDirIgnoreCase2 == null) {
                            findDirIgnoreCase2 = file3.getParentFile();
                        }
                        Log.i("stalker", "archive moved: " + String.valueOf(findAnywhere) + " -> " + String.valueOf(file3));
                    }
                }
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

    static File findGameDir(Context context, boolean z) {
        File removableRoot;
        String absolutePath;
        File[] listFiles;
        File directory;
        File storageRoot = storageRoot();
        ArrayList<File> arrayList = new ArrayList();
        arrayList.add(storageRoot);
        File file = null;
        int i = 0;
        if (Build.VERSION.SDK_INT >= 30) {
            StorageManager storageManager = (StorageManager) context.getSystemService(StorageManager.class);
            if (storageManager != null) {
                for (StorageVolume storageVolume : storageManager.getStorageVolumes()) {
                    if (storageVolume.isRemovable() && "mounted".equals(storageVolume.getState()) && (directory = storageVolume.getDirectory()) != null && directory.isDirectory() && !arrayList.contains(directory)) {
                        arrayList.add(directory);
                    }
                }
            }
        } else {
            for (File file2 : context.getExternalFilesDirs(null)) {
                if (file2 != null) {
                    try {
                        if (Environment.isExternalStorageRemovable(file2) && "mounted".equals(Environment.getExternalStorageState(file2)) && (removableRoot = removableRoot(file2)) != null && removableRoot.canRead() && !arrayList.contains(removableRoot)) {
                            arrayList.add(removableRoot);
                        }
                    } catch (IllegalArgumentException | SecurityException unused) {
                    }
                }
            }
        }
        String[] strArr = {"Download/S.T.A.L.K.E.R. Anomaly", "S.T.A.L.K.E.R. Anomaly", "Download/Anomaly", "Anomaly", "Games/Anomaly", "Download/Anomaly-1.5.3", "Anomaly-1.5.3", "Download/Аномалия", "Аномалия", "Download/Stalker Anomaly", "Stalker Anomaly"};
        File file3 = null;
        int i2 = 0;
        for (File file4 : arrayList) {
            for (int i3 = 0; i3 < 11; i3++) {
                File file5 = new File(file4, strArr[i3]);
                int archiveCount = archiveCount(file5);
                if (archiveCount >= FULL_ARCHIVES) {
                    return file5;
                }
                if (archiveCount > i2) {
                    i2 = archiveCount;
                    file3 = file5;
                }
            }
        }
        if (z) {
            return file3;
        }
        ArrayDeque arrayDeque = new ArrayDeque();
        ArrayDeque arrayDeque2 = new ArrayDeque();
        HashSet hashSet = new HashSet();
        for (File file6 : arrayList) {
            File[] fileArr = {new File(file6, "Download"), new File(file6, "Documents"), file6};
            for (int i4 = 0; i4 < 3; i4++) {
                arrayDeque.add(fileArr[i4]);
                arrayDeque2.add(0);
            }
        }
        int i5 = 0;
        int i6 = 0;
        while (!arrayDeque.isEmpty() && i5 < 1500) {
            File file7 = (File) arrayDeque.poll();
            int intValue = ((Integer) arrayDeque2.poll()).intValue();
            try {
                absolutePath = file7.getCanonicalPath();
            } catch (Exception unused2) {
                absolutePath = file7.getAbsolutePath();
            }
            if (hashSet.add(absolutePath)) {
                i5++;
                int archiveCount2 = archiveCount(file7);
                if (archiveCount2 > i6) {
                    file = file7;
                    i6 = archiveCount2;
                }
                if (archiveCount2 >= FULL_ARCHIVES) {
                    return file7;
                }
                if (intValue < 4 && (listFiles = file7.listFiles()) != null) {
                    int length = listFiles.length;
                    int i7 = i;
                    while (i7 < length) {
                        File file8 = listFiles[i7];
                        String name = file8.getName();
                        File file9 = file3;
                        if (file8.isDirectory() && !name.startsWith(".") && (intValue != 0 || !arrayList.contains(file7) || !name.equals("Android"))) {
                            arrayDeque.add(file8);
                            arrayDeque2.add(Integer.valueOf(intValue + 1));
                        }
                        i7++;
                        file3 = file9;
                    }
                }
                i = 0;
                file3 = file3;
            }
        }
        File file10 = file3;
        return (file10 == null || i2 < i6) ? file : file10;
    }

    private static File removableRoot(File file) {
        while (true) {
            file = file.getParentFile();
            if (file == null) {
                return null;
            }
            if ("data".equals(file.getName()) && file.getParentFile() != null && "Android".equals(file.getParentFile().getName())) {
                return file.getParentFile().getParentFile();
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
        return new File(context.getDir("files_anomaly", 0), "overlay_" + Integer.toHexString(file.getAbsolutePath().hashCode()) + ".txt");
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
        return new File(context.getDir("files_anomaly", 0), "overlay_known_" + Integer.toHexString(file.getAbsolutePath().hashCode()) + ".txt");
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
                if (split.length == 3 && !SETTINGS_FILES.contains(split[0])) {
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
                    if (split.length == 3 && !SETTINGS_FILES.contains(split[0])) {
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
        return new File(file, OWN_DIR);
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
        return "Через несколько секунд после запуска к игре подключился " + ((str == null || !str.contains("zygote")) ? "посторонний системный процесс" : "системный процесс Zygote (из него запускаются все приложения)") + " и заморозил её. В обычном Android так не бывает — так работают:\n• права суперпользователя (Magisk, KernelSU, APatch) с модулями Zygisk или LSPosed;\n• модули и программы, которые показывают счётчик кадров, «разблокируют» FPS или «ускоряют» игры.\n\nЧто сделать:\n1. Добавьте игру в исключения: DenyList в Magisk или «исключить модули» в KernelSU/APatch — пакет ru.stalker.anomaly (игра работает в процессе ru.stalker.anomaly:game).\n2. Или отключите такие модули, перезагрузите устройство и запустите игру снова.\n\nИгра на таком устройстве сама закрылась, чтобы не висеть на застывшем экране.";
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

    /* JADX WARN: Removed duplicated region for block: B:94:0x00b8  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    static void prepare(android.content.Context r29, java.io.File r30, int r31, int r32, ru.stalker.anomaly.GameFiles.Progress r33) throws java.io.IOException {
        /*
            Method dump skipped, instructions count: 870
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.anomaly.GameFiles.prepare(android.content.Context, java.io.File, int, int, ru.stalker.anomaly.GameFiles$Progress):void");
    }

    static boolean noteGpuOom(Context context, String str) {
        SharedPreferences sharedPreferences;
        int i;
        if (str == null || !str.contains("GpuMemory") || (i = (sharedPreferences = context.getSharedPreferences("launcher_anomaly", 4)).getInt(PREF_GPU_OOM_BUMP, 0)) >= 2) {
            return false;
        }
        sharedPreferences.edit().putInt(PREF_GPU_OOM_BUMP, i + 1).putBoolean(PREF_TEX_OVER_CAP, false).apply();
        return true;
    }

    static boolean noteTexOverCapExit(Context context, String str) {
        SharedPreferences sharedPreferences = context.getSharedPreferences("launcher_anomaly", 4);
        if (!sharedPreferences.getBoolean(PREF_TEX_OVER_CAP, false)) {
            return false;
        }
        if ("ok".equals(str)) {
            if (sharedPreferences.getInt(PREF_TEX_CAP_KILLS, 0) != 0) {
                sharedPreferences.edit().putInt(PREF_TEX_CAP_KILLS, 0).apply();
            }
            return false;
        }
        if (!"killed".equals(str)) {
            return false;
        }
        int i = sharedPreferences.getInt(PREF_TEX_CAP_KILLS, 0) + 1;
        if (i >= 2) {
            sharedPreferences.edit().putBoolean(PREF_TEX_OVER_CAP, false).putInt(PREF_TEX_CAP_KILLS, 0).apply();
            return true;
        }
        sharedPreferences.edit().putInt(PREF_TEX_CAP_KILLS, i).apply();
        return false;
    }

    static void limitTextures(File file, long j) throws IOException {
        limitTextures(file, j, 0);
    }

    static void limitTextures(File file, long j, int i) throws IOException {
        int i2 = 0;
        int min = Math.min(textureFloor(j) + Math.max(i, 0), 4);
        String str = GameSettings.read(file).get("texture_lod");
        if (str != null) {
            try {
                i2 = Integer.parseInt(str.trim());
            } catch (NumberFormatException unused) {
            }
        }
        if (i2 >= min) {
            return;
        }
        setUserSettings(file, new String[][]{new String[]{"texture_lod", Integer.toString(min)}});
    }

    static String locLanguage(String str) {
        if (str == null) {
            return null;
        }
        Matcher matcher = Pattern.compile("(?m)^\\s*language\\s*=\\s*(\\w+)").matcher(str);
        if (!matcher.find()) {
            return null;
        }
        String lowerCase = matcher.group(1).toLowerCase(Locale.ROOT);
        if ("rus".equals(lowerCase) || "eng".equals(lowerCase)) {
            return lowerCase;
        }
        return null;
    }

    static int textureFloor(long j) {
        long j2 = j / 1048576;
        if (j2 < 4600) {
            return 3;
        }
        return j2 < 9000 ? 2 : 1;
    }

    static void applyGraphics(Context context, File file) throws IOException {
        SharedPreferences sharedPreferences = context.getSharedPreferences("launcher_anomaly", 4);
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
        SharedPreferences sharedPreferences = context.getSharedPreferences("launcher_anomaly", 4);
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
        int i = context.getSharedPreferences("launcher_anomaly", 4).getInt(PREF_FPS, 4);
        return FPS_LIMITS[Math.max(0, Math.min(r0.length - 1, i))];
    }

    static int lookSmooth(Context context) {
        return Math.max(0, Math.min(100, context.getSharedPreferences("launcher_anomaly", 4).getInt(PREF_LOOK_SMOOTH, LOOK_SMOOTH_DEFAULT)));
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
        SharedPreferences sharedPreferences = context.getSharedPreferences("launcher_anomaly", 4);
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

    private static String fsgame() {
        return ";abbreviation           = recurs|notif|  root|                  add|        ext|            description\n$app_data_root$         = true|  false| $fs_root$|            appdata\\\n$arch_dir$              = false| false| $fs_root$|            ..\\db\\\n$arch_dir_configs$      = false| false| $arch_dir$|           configs\\\n$arch_dir_maps$         = false| false| $arch_dir$|           levels\\\n$arch_dir_meshes$       = false| false| $arch_dir$|           meshes\\\n$arch_dir_sounds$       = false| false| $arch_dir$|           sounds\\\n$arch_dir_textures$     = false| false| $arch_dir$|           textures\\\n$arch_dir_resource$     = false| false| $arch_dir$|           mods\\\n$arch_dir_patches$      = false| true|  $arch_dir$|           patches\\\n$arch_dir_addons$       = false| true|  $arch_dir$|           addons\\\n" + (arenaLaunch ? "" : "$arch_dir_mobile_mods$  = true|  true|  $arch_dir$|           mobile_mods\\\n") + "$game_data$             = false| true|  $fs_root$|            gamedata\\\n$game_ai$               = true|  false| $game_data$|          ai\\\n$game_spawn$            = true|  false| $game_data$|          spawns\\\n$game_levels$           = true|  false| $game_data$|          levels\\\n$game_meshes$           = true|  true|  $game_data$|          meshes\\|       *.ogf;*.omf|   Game Object files\n$game_anims$            = true|  true|  $game_data$|          anims\\|        *.anm;*.anms|  Animation files\n$game_dm$               = true|  true|  $game_data$|          meshes\\|       *.dm|          Detail Model files\n$game_shaders$          = true|  true|  $game_data$|          shaders\\\n$game_particles$        = true|  true|  $game_data$|          particles\\|    *.pe;*.pg\n$game_sounds$           = true|  true|  $game_data$|          sounds\\\n$game_textures$         = true|  true|  $game_data$|          textures\\\n$game_config$           = true|  false| $game_data$|          configs\\\n$game_addons$           = true|  false| $game_data$|          addons\\\n$game_weathers$         = true|  false| $game_config$|        environment\\weathers\n$game_weather_effects$  = true|  false| $game_config$|        environment\\weather_effects\n$textures$              = true|  true|  $game_data$|          textures\\\n$level$                 = false| false| $game_levels$\n$game_scripts$          = true|  false| $game_data$|          scripts\\|      *.script|      Game script files\n$logs$                  = true|  false| $app_data_root$|      logs\\\n$screenshots$           = true|  false| $app_data_root$|      screenshots\\\n$game_saves$            = true|  false| $app_data_root$|      savedgames\\|   *.scop;*.scoc\n$downloads$             = false| false| $app_data_root$\n$game_text$             = true|  false| $game_config$|        text\\\n$textures_ui$           = true|  true|  $textures$|           ui\\\n$warfare_presets$       = true|  false| $game_config$|        warfare_presets\\| *.ltx\n";
    }

    static void bindAnomalyKeys(File file) throws IOException {
        String readText = readText(file);
        String[][] strArr = {new String[]{"custom19", "kNUMPAD6"}, new String[]{"custom18", "kNUMPAD7"}, new String[]{"custom20", "kNUMPAD8"}, new String[]{"custom13", "kNUMPAD9"}, new String[]{"freelook", "kF8"}, new String[]{"cam_zoom_in", "kT"}, new String[]{"quick_use_1", "kF1"}, new String[]{"quick_use_2", "kF2"}, new String[]{"quick_use_3", "kF3"}, new String[]{"quick_use_4", "kF4"}, new String[]{"custom6", "kNUMPAD0"}, new String[]{"custom1", "kNUMPAD1"}, new String[]{"custom2", "kNUMPAD2"}, new String[]{"custom4", "kNUMPAD4"}, new String[]{"custom5", "kNUMPAD5"}};
        ArrayList arrayList = new ArrayList();
        if (readText != null && readText.contains("\nbind_sec freelook kNUMPAD5")) {
            arrayList.add(new String[]{"bind_sec freelook", "kF8"});
        }
        for (int i = 0; i < 15; i++) {
            String[] strArr2 = strArr[i];
            if (readText != null) {
                if (!readText.contains("\nbind " + strArr2[0] + " k")) {
                    if (!readText.contains("\nbind_sec " + strArr2[0] + " k")) {
                        if (readText.startsWith("bind " + strArr2[0] + " k")) {
                        }
                    }
                }
            }
            if (!strArr2[0].equals("freelook") || arrayList.isEmpty() || !((String[]) arrayList.get(0))[0].equals("bind_sec freelook")) {
                arrayList.add(new String[]{"bind_sec " + strArr2[0], strArr2[1]});
            }
        }
        if (arrayList.isEmpty()) {
            return;
        }
        setUserSettings(file, (String[][]) arrayList.toArray(new String[0][]));
    }

    private static void setUserSettings(File file, String[][] strArr) throws IOException {
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        for (String[] strArr2 : strArr) {
            linkedHashMap.put(strArr2[0], strArr2[1]);
        }
        GameSettings.write(file, linkedHashMap);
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
                    if (!assetExists(context.getAssets(), "anomaly/overlay", str)) {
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
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.anomaly.GameFiles.writeText(java.io.File, java.lang.String):void");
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
            if (file != null) {
                if (new File(file, "db/levels/level_" + str + ".db0").isFile()) {
                    return true;
                }
            }
            return false;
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

    static String dmMapName(String str) {
        for (String[] strArr : DM_MAPS) {
            if (strArr[0].equals(str)) {
                return strArr[1];
            }
        }
        return str;
    }
}
