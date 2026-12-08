package ru.stalker.cop;

import android.content.Context;
import android.content.SharedPreferences;
import java.io.BufferedInputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.OpenOption;
import java.nio.file.StandardCopyOption;
import java.util.Arrays;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Locale;
import java.util.Map;
import java.util.zip.CRC32;

/* loaded from: classes.dex */
final class CocFiles {
    static final String DIR = "coc";
    static final String ID = "coc";
    static final String OWN = "openxray_coc";
    static final String PREF = "coc_mode";
    private static final String WHERE = "Должно получиться: S.T.A.L.K.E.R. Call of Pripyat/coc/database (внутри — папки config, maps, patch, resource, sound с файлами .db).";
    static volatile boolean chosen;

    static File dir(File file) {
        return GameFiles.findDirIgnoreCase(file, "coc");
    }

    static boolean active(File file) {
        return chosen && file != null;
    }

    static void choose(SharedPreferences sharedPreferences, boolean z) {
        chosen = z;
        SharedPreferences.Editor putBoolean = sharedPreferences.edit().putBoolean(PREF, z);
        if (z) {
            GameFiles.gunslingerChosen = false;
            putBoolean.putBoolean("gunslinger_mode", false);
        }
        putBoolean.apply();
    }

    static File database(File file) {
        return dir(file);
    }

    private static String inspect(File file, boolean z) {
        String archiveProblem;
        String emptyHint;
        File database = database(file);
        if (database == null) {
            String misplaced = misplaced(file);
            return misplaced != null ? misplaced : "Установите Call of Chernobyl 1.4.22 в разделе «Моды».";
        }
        HashMap hashMap = new HashMap();
        String collect = collect(database, hashMap, 0);
        if (collect != null) {
            return collect;
        }
        if (hashMap.isEmpty() && (emptyHint = emptyHint(database)) != null) {
            return emptyHint;
        }
        HashSet hashSet = new HashSet(Arrays.asList(CocArchives.NAMES));
        for (String str : hashMap.keySet()) {
            if (!hashSet.contains(str)) {
                return "Call of Chernobyl: лишний архив " + str + ". Нужна чистая версия 1.4.22 без сторонних дополнений. Уберите лишний архив из папки coc и повторите проверку.";
            }
        }
        for (int i = 0; i < CocArchives.NAMES.length; i++) {
            String str2 = CocArchives.NAMES[i];
            File file2 = (File) hashMap.get(str2.toLowerCase(Locale.ROOT));
            if (file2 == null || file2.length() != CocArchives.SIZES[i]) {
                return "Call of Chernobyl: отсутствует или повреждён " + str2 + ". Нужна полная версия 1.4.12 с финальным патчем 1.4.22. Нажмите «Проверить» в разделе «Моды».";
            }
            if (z && (archiveProblem = GameFiles.archiveProblem(file2)) != null) {
                return "Call of Chernobyl: " + str2 + " — " + archiveProblem;
            }
        }
        return null;
    }

    private static String misplaced(File file) {
        File findDirIgnoreCase;
        if (file == null) {
            return null;
        }
        File findDirIgnoreCase2 = GameFiles.findDirIgnoreCase(file, "database");
        if (findDirIgnoreCase2 != null && hasDb(findDirIgnoreCase2, 0)) {
            return "Call of Chernobyl: папка database лежит прямо в папке игры. Создайте в ней папку coc и перенесите database туда. Должно получиться: S.T.A.L.K.E.R. Call of Pripyat/coc/database (внутри — папки config, maps, patch, resource, sound с файлами .db).";
        }
        File parentFile = file.getParentFile();
        File[] listFiles = parentFile == null ? null : parentFile.listFiles();
        if (listFiles != null) {
            for (File file2 : listFiles) {
                String lowerCase = file2.getName().toLowerCase(Locale.ROOT);
                if (file2.isDirectory() && lowerCase.equals("database") && hasDb(file2, 0)) {
                    return "Call of Chernobyl: папка database лежит в «" + parentFile.getName() + "», а не в папке игры. Перенесите её в " + file.getName() + "/coc. Должно получиться: S.T.A.L.K.E.R. Call of Pripyat/coc/database (внутри — папки config, maps, patch, resource, sound с файлами .db).";
                }
                if (file2.isDirectory() && ((lowerCase.contains("call of chernobyl") || lowerCase.equals("coc")) && !file2.equals(file) && (findDirIgnoreCase = GameFiles.findDirIgnoreCase(file2, "database")) != null && hasDb(findDirIgnoreCase, 0))) {
                    return "Call of Chernobyl распакован в «" + file2.getName() + "». Перенесите оттуда папку database в " + file.getName() + "/coc. Должно получиться: S.T.A.L.K.E.R. Call of Pripyat/coc/database (внутри — папки config, maps, patch, resource, sound с файлами .db).";
                }
                if (file2.isFile() && ((lowerCase.endsWith(".7z") || lowerCase.endsWith(".zip") || lowerCase.endsWith(".rar")) && (lowerCase.contains("chernobyl") || lowerCase.contains("coc") || lowerCase.contains("1.4.22") || lowerCase.contains("1.4.12")))) {
                    return "Найден архив «" + file2.getName() + "» — его нужно распаковать (например, ZArchiver), а не класть целиком. Должно получиться: S.T.A.L.K.E.R. Call of Pripyat/coc/database (внутри — папки config, maps, patch, resource, sound с файлами .db).";
                }
            }
        }
        return null;
    }

    private static String emptyHint(File file) {
        if (GameFiles.findDirIgnoreCase(file, "gamedata") != null || GameFiles.findDirIgnoreCase(file, "configs") != null) {
            return "В папке coc лежит распакованная gamedata, а нужны архивы .db из папки database полной версии 1.4.12 и патча 1.4.22. Удалите gamedata из coc и положите туда database. Должно получиться: S.T.A.L.K.E.R. Call of Pripyat/coc/database (внутри — папки config, maps, patch, resource, sound с файлами .db).";
        }
        File[] listFiles = file.listFiles();
        if (listFiles != null) {
            for (File file2 : listFiles) {
                String lowerCase = file2.getName().toLowerCase(Locale.ROOT);
                if (file2.isFile() && (lowerCase.endsWith(".7z") || lowerCase.endsWith(".zip") || lowerCase.endsWith(".rar"))) {
                    return "В папке coc лежит архив «" + file2.getName() + "» — его нужно распаковать, а затем оставить в coc только папку database. Должно получиться: S.T.A.L.K.E.R. Call of Pripyat/coc/database (внутри — папки config, maps, patch, resource, sound с файлами .db).";
                }
            }
            return "В папке coc нет файлов мода. Должно получиться: S.T.A.L.K.E.R. Call of Pripyat/coc/database (внутри — папки config, maps, patch, resource, sound с файлами .db).";
        }
        return "В папке coc нет файлов мода. Должно получиться: S.T.A.L.K.E.R. Call of Pripyat/coc/database (внутри — папки config, maps, patch, resource, sound с файлами .db).";
    }

    private static boolean hasDb(File file, int i) {
        File[] listFiles;
        if (i > 3 || (listFiles = file.listFiles()) == null) {
            return false;
        }
        for (File file2 : listFiles) {
            if (file2.isFile() && file2.getName().toLowerCase(Locale.ROOT).matches(".*\\.db[0-9a-z]?")) {
                return true;
            }
            if (file2.isDirectory() && hasDb(file2, i + 1)) {
                return true;
            }
        }
        return false;
    }

    private static String collect(File file, Map<String, File> map, int i) {
        String collect;
        if (i > 6) {
            return "В папке CoC слишком много вложенных папок";
        }
        File[] listFiles = file.listFiles();
        if (listFiles == null) {
            return "Не удалось прочитать папку Call of Chernobyl";
        }
        for (File file2 : listFiles) {
            if (!Files.isSymbolicLink(file2.toPath())) {
                if (file2.isDirectory()) {
                    if (!file2.getName().startsWith(".") && (collect = collect(file2, map, i + 1)) != null) {
                        return collect;
                    }
                } else if (file2.getName().toLowerCase(Locale.ROOT).matches(".*\\.db[0-9a-z]?")) {
                    String lowerCase = file2.getName().toLowerCase(Locale.ROOT);
                    if (map.put(lowerCase, file2) != null) {
                        return "В папке Call of Chernobyl две копии архива " + lowerCase;
                    }
                    if (lowerCase.contains("(") || lowerCase.contains(")")) {
                        return "В папке Call of Chernobyl лишняя копия " + lowerCase;
                    }
                } else {
                    continue;
                }
            }
        }
        return null;
    }

    static File archive(File file, String str) {
        File file2 = new File(file, str);
        return (!file2.isFile() || Files.isSymbolicLink(file2.toPath())) ? findArchive(file, str, 0) : file2;
    }

    private static File findArchive(File file, String str, int i) {
        File[] listFiles;
        File findArchive;
        if (i > 6 || (listFiles = file.listFiles()) == null) {
            return null;
        }
        for (File file2 : listFiles) {
            if (!Files.isSymbolicLink(file2.toPath()) && file2.isFile() && file2.getName().equalsIgnoreCase(str)) {
                return file2;
            }
        }
        for (File file3 : listFiles) {
            if (!Files.isSymbolicLink(file3.toPath()) && file3.isDirectory() && !file3.getName().startsWith(".") && (findArchive = findArchive(file3, str, i + 1)) != null) {
                return findArchive;
            }
        }
        return null;
    }

    static boolean remove(File file) {
        try {
            File dir = dir(file);
            if (dir == null) {
                return true;
            }
            delete(dir);
            return true;
        } catch (IOException unused) {
            return false;
        }
    }

    static boolean installed(File file) {
        return inspect(file, false) == null;
    }

    static String problem(File file) {
        return inspect(file, true);
    }

    static String verify(File file) {
        String inspect = inspect(file, true);
        if (inspect != null) {
            return inspect;
        }
        HashMap hashMap = new HashMap();
        String collect = collect(database(file), hashMap, 0);
        if (collect != null) {
            return collect;
        }
        byte[] bArr = new byte[1048576];
        for (int i = 0; i < CocArchives.NAMES.length; i++) {
            String str = CocArchives.NAMES[i];
            CRC32 crc32 = new CRC32();
            try {
                BufferedInputStream bufferedInputStream = new BufferedInputStream(new FileInputStream((File) hashMap.get(str)));
                while (true) {
                    try {
                        int read = bufferedInputStream.read(bArr);
                        if (read == -1) {
                            break;
                        }
                        crc32.update(bArr, 0, read);
                    } finally {
                    }
                }
                bufferedInputStream.close();
                if (crc32.getValue() != CocArchives.CRC32[i]) {
                    return "Call of Chernobyl: неверная контрольная сумма " + str + ". Повторите копирование оригинала и патча 1.4.22. Сторонние дополнения не поддерживаются этой проверкой.";
                }
            } catch (IOException e) {
                return "Не удалось прочитать " + str + ": " + e.getMessage();
            }
        }
        return null;
    }

    static void overlay(Context context, File file, File file2) throws IOException {
        File[] listFiles = new File(file2, "scripts").listFiles();
        if (listFiles != null) {
            for (File file3 : listFiles) {
                if (!file3.getName().startsWith("mobile_") && !file3.delete()) {
                    throw new IOException("Не удалось убрать " + String.valueOf(file3));
                }
            }
        }
        delete(new File(file2, "configs/ui"));
        copy(new File(dir(file), "gamedata"), file2);
        File file4 = new File(file2, "scripts/sound_theme.script");
        file4.getParentFile().mkdirs();
        InputStream open = context.getAssets().open("cop/coc/sound_theme.script");
        try {
            Files.copy(open, file4.toPath(), StandardCopyOption.REPLACE_EXISTING);
            if (open != null) {
                open.close();
            }
            open = context.getAssets().open("cop/coc/mobile_shop.script");
            try {
                Files.copy(open, new File(file2, "scripts/mobile_shop.script").toPath(), StandardCopyOption.REPLACE_EXISTING);
                if (open != null) {
                    open.close();
                }
                Files.write(new File(file2, "configs/localization.ltx").toPath(), "[string_table]\nlanguage = rus\nfont_prefix =\n".getBytes(StandardCharsets.UTF_8), new OpenOption[0]);
                File file5 = new File(file2, "configs/openxray.ltx");
                Files.write(file5.toPath(), new String(Files.readAllBytes(file5.toPath()), StandardCharsets.UTF_8).replace("game_mode = cop", "game_mode = unlock").getBytes(StandardCharsets.UTF_8), new OpenOption[0]);
            } finally {
            }
        } finally {
        }
    }

    private static void copy(File file, File file2) throws IOException {
        if (file.exists()) {
            if (Files.isSymbolicLink(file.toPath())) {
                throw new IOException("Недопустимая ссылка: " + String.valueOf(file));
            }
            if (file.isDirectory()) {
                if (!file2.isDirectory() && !file2.mkdirs()) {
                    throw new IOException("Не удалось создать " + String.valueOf(file2));
                }
                File[] listFiles = file.listFiles();
                if (listFiles == null) {
                    throw new IOException("Не удалось прочитать " + String.valueOf(file));
                }
                for (File file3 : listFiles) {
                    copy(file3, new File(file2, file3.getName()));
                }
                return;
            }
            Files.copy(file.toPath(), file2.toPath(), StandardCopyOption.REPLACE_EXISTING);
        }
    }

    private static void delete(File file) throws IOException {
        if (Files.isSymbolicLink(file.toPath())) {
            Files.delete(file.toPath());
            return;
        }
        if (file.exists()) {
            File[] listFiles = file.listFiles();
            if (listFiles != null) {
                for (File file2 : listFiles) {
                    delete(file2);
                }
            }
            if (file.delete()) {
                return;
            }
            throw new IOException("Не удалось убрать " + String.valueOf(file));
        }
    }

    private CocFiles() {
    }
}
