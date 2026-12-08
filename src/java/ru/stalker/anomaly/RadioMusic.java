package ru.stalker.anomaly;

import android.content.Context;
import android.media.MediaExtractor;
import android.net.Uri;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.nio.file.CopyOption;
import java.nio.file.FileAlreadyExistsException;
import java.nio.file.Files;
import java.nio.file.OpenOption;
import java.nio.file.StandardCopyOption;
import java.nio.file.attribute.FileAttribute;

/* loaded from: classes.dex */
final class RadioMusic {
    RadioMusic() {
    }

    static String importTrack(Context context, File file, Uri uri) throws IOException {
        String str;
        String replaceAll = ModImport.displayName(context, uri).replaceFirst("(?i)\\.ogg$", "").replaceAll("[^\\p{L}\\p{N} ._-]", "_").replaceAll("^[. ]+|[. ]+$", "");
        if (replaceAll.length() > 80) {
            replaceAll = replaceAll.substring(0, 80);
        }
        if (replaceAll.isEmpty()) {
            replaceAll = "Запись";
        }
        File file2 = new File(GameFiles.ownDir(file), "gamedata/sounds/radio");
        File file3 = new File(file2, "_playlist_1");
        Files.createDirectories(file3.toPath(), new FileAttribute[0]);
        File createTempFile = File.createTempFile(".music-", ".tmp", file2);
        try {
            InputStream openInputStream = context.getContentResolver().openInputStream(uri);
            try {
                if (openInputStream == null) {
                    throw new IOException("Не удалось открыть выбранный файл.");
                }
                Files.copy(openInputStream, createTempFile.toPath(), StandardCopyOption.REPLACE_EXISTING);
                if (openInputStream != null) {
                    openInputStream.close();
                }
                if (!vorbis(createTempFile)) {
                    throw new IOException("Выберите звуковой файл Ogg Vorbis (.ogg).");
                }
                int i = 1;
                while (true) {
                    if (i == 1) {
                        str = "";
                    } else {
                        str = " (" + i + ")";
                    }
                    String str2 = replaceAll + str + ".ogg";
                    if (GameFiles.findIgnoreCase(file3, str2) == null) {
                        try {
                            Files.move(createTempFile.toPath(), new File(file3, str2).toPath(), new CopyOption[0]);
                            return str2;
                        } catch (FileAlreadyExistsException unused) {
                            continue;
                        }
                    }
                    i++;
                }
            } finally {
            }
        } finally {
            Files.deleteIfExists(createTempFile.toPath());
        }
    }

    private static boolean vorbis(File file) throws IOException {
        InputStream newInputStream = Files.newInputStream(file.toPath(), new OpenOption[0]);
        try {
            if (newInputStream.read() == 79 && newInputStream.read() == 103 && newInputStream.read() == 103) {
                if (newInputStream.read() == 83) {
                    if (newInputStream != null) {
                        newInputStream.close();
                    }
                    MediaExtractor mediaExtractor = new MediaExtractor();
                    try {
                        mediaExtractor.setDataSource(file.getAbsolutePath());
                        for (int i = 0; i < mediaExtractor.getTrackCount(); i++) {
                            if ("audio/vorbis".equals(mediaExtractor.getTrackFormat(i).getString("mime"))) {
                                mediaExtractor.release();
                                return true;
                            }
                        }
                        return false;
                    } catch (IOException | RuntimeException unused) {
                        return false;
                    } finally {
                        mediaExtractor.release();
                    }
                }
            }
            if (newInputStream != null) {
                newInputStream.close();
            }
            return false;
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
}
