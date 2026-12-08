package ru.stalker.soc;

import android.content.res.AssetManager;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.nio.file.CopyOption;
import java.nio.file.FileVisitOption;
import java.nio.file.Files;
import java.nio.file.OpenOption;
import java.nio.file.Path;
import java.nio.file.attribute.FileAttribute;
import java.util.Comparator;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Objects;
import java.util.stream.Stream;
import java.util.zip.CRC32;
import ru.stalker.cop.LooseZipImport$$ExternalSyntheticLambda0;

/* loaded from: classes2.dex */
final class LooseZipImport {
    private static final String MANIFEST = "ready";
    private static final long MAX_BYTES = 4294967296L;
    private static final int MAX_ENTRIES = 50000;
    private static final String WORK = ".zip-import";

    private LooseZipImport() {
    }

    /* JADX WARN: Code restructure failed: missing block: B:31:0x00bc, code lost:
    
        throw new java.io.IOException("Распакованный мод больше 4 ГБ");
     */
    /* JADX WARN: Code restructure failed: missing block: B:67:0x0143, code lost:
    
        continue;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    static synchronized int install(java.io.InputStream r20, java.io.File r21, android.content.res.AssetManager r22) throws java.io.IOException {
        /*
            Method dump skipped, instructions count: 432
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.soc.LooseZipImport.install(java.io.InputStream, java.io.File, android.content.res.AssetManager):int");
    }

    static synchronized void finishPending(File file, AssetManager assetManager) throws IOException {
        synchronized (LooseZipImport.class) {
            File file2 = new File(file, WORK);
            if (file2.exists()) {
                File file3 = new File(file2, MANIFEST);
                if (!file3.isFile()) {
                    clean(file2);
                    return;
                }
                File file4 = new File(file2, "files");
                List<String> readAllLines = Files.readAllLines(file3.toPath(), StandardCharsets.UTF_8);
                Iterator<String> it = readAllLines.iterator();
                while (it.hasNext()) {
                    String[] split = it.next().split("\t", -1);
                    if (split.length != 3) {
                        throw new IOException("Не удалось прочитать список файлов мода");
                    }
                    File resolve = resolve(file4, split[0]);
                    File destination = destination(file, split[0], assetManager);
                    if (resolve.isFile()) {
                        if (destination.exists()) {
                            throw new IOException("Файл мода уже существует: " + split[0]);
                        }
                    } else if (!destination.isFile() || !split[1].equals(Long.toString(destination.length())) || !split[2].equals(Long.toString(checksum(destination)))) {
                        throw new IOException("Файл изменился во время установки: " + split[0]);
                    }
                }
                for (String str : readAllLines) {
                    String substring = str.substring(0, str.indexOf(9));
                    File resolve2 = resolve(file4, substring);
                    if (resolve2.isFile()) {
                        File destination2 = destination(file, substring, assetManager);
                        Files.createDirectories(destination2.getParentFile().toPath(), new FileAttribute[0]);
                        Files.move(resolve2.toPath(), destination2.toPath(), new CopyOption[0]);
                    }
                }
                Files.delete(file3.toPath());
                clean(file2);
            }
        }
    }

    private static File destination(File file, String str, AssetManager assetManager) throws IOException {
        InputStream inputStream;
        String str2 = "gamedata/" + str;
        File resolve = resolve(file, str2);
        if (resolve(file.getParentFile(), str2).exists()) {
            throw new IOException("Этот файл уже есть в папке данных игры: " + str);
        }
        try {
            inputStream = assetManager.open("overlay/" + str);
        } catch (IOException unused) {
            inputStream = null;
        }
        if (inputStream == null) {
            return resolve;
        }
        inputStream.close();
        throw new IOException("Мод заменяет файл, нужный для работы порта: " + str);
    }

    private static String target(String str) throws IOException {
        String replace = str.replace('\\', '/');
        if (replace.endsWith("/")) {
            replace = replace.substring(0, replace.length() - 1);
        }
        validate(replace);
        String lowerCase = replace.toLowerCase(Locale.ROOT);
        int indexOf = lowerCase.startsWith("gamedata/") ? 0 : lowerCase.indexOf("/gamedata/");
        if (indexOf < 0) {
            return null;
        }
        if (indexOf > 0 && lowerCase.indexOf(47) != indexOf) {
            return null;
        }
        String substring = lowerCase.substring(indexOf + (indexOf == 0 ? 9 : 10));
        validate(substring);
        if (substring.endsWith(".exe") || substring.endsWith(".dll") || substring.endsWith(".so") || substring.endsWith(".apk") || substring.endsWith(".dex") || substring.endsWith(".jar")) {
            throw new IOException("Архив содержит программу, а не только данные игры");
        }
        return substring;
    }

    private static void validate(String str) throws IOException {
        if (str.length() > 512 || str.indexOf(58) >= 0 || str.indexOf(92) >= 0) {
            throw new IOException("Недопустимое имя файла в архиве");
        }
        for (int i = 0; i < str.length(); i++) {
            if (Character.isISOControl(str.charAt(i))) {
                throw new IOException("Недопустимое имя файла в архиве");
            }
        }
        for (String str2 : str.split("/", -1)) {
            if (str2.isEmpty() || str2.equals(".") || str2.equals("..")) {
                throw new IOException("Недопустимый путь в архиве");
            }
        }
    }

    private static File resolve(File file, String str) throws IOException {
        validate(str);
        File file2 = new File(file, str);
        if (file2.getCanonicalPath().startsWith(file.getCanonicalPath() + File.separator)) {
            return file2;
        }
        throw new IOException("Файл мода находится вне папки игры");
    }

    private static long checksum(File file) throws IOException {
        CRC32 crc32 = new CRC32();
        byte[] bArr = new byte[65536];
        InputStream newInputStream = Files.newInputStream(file.toPath(), new OpenOption[0]);
        while (true) {
            try {
                int read = newInputStream.read(bArr);
                if (read == -1) {
                    break;
                }
                crc32.update(bArr, 0, read);
            } catch (Throwable th) {
                if (newInputStream != null) {
                    try {
                        newInputStream.close();
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                    }
                }
                throw th;
            }
        }
        if (newInputStream != null) {
            newInputStream.close();
        }
        return crc32.getValue();
    }

    private static void clean(File file) throws IOException {
        if (file.exists()) {
            Stream<Path> walk = Files.walk(file.toPath(), new FileVisitOption[0]);
            try {
                Stream<Path> sorted = walk.sorted(Comparator.reverseOrder());
                Objects.requireNonNull(sorted);
                Iterator it = new LooseZipImport$$ExternalSyntheticLambda0(sorted).iterator();
                while (it.hasNext()) {
                    Files.deleteIfExists((Path) it.next());
                }
                if (walk != null) {
                    walk.close();
                }
            } catch (Throwable th) {
                if (walk != null) {
                    try {
                        walk.close();
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                    }
                }
                throw th;
            }
        }
    }
}
