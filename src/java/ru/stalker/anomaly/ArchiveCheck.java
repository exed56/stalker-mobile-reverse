package ru.stalker.anomaly;

import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.List;
import java.util.function.BooleanSupplier;
import java.util.function.Function;
import java.util.zip.CRC32;

/* loaded from: classes.dex */
final class ArchiveCheck {

    interface Progress {
        void checking(String str, int i, int i2);
    }

    ArchiveCheck() {
    }

    private static final class Entry {
        final long bytes;
        final long crc;
        final String path;

        Entry(String str, long j, long j2) {
            this.path = str;
            this.bytes = j;
            this.crc = j2;
        }
    }

    static final class Result {
        final List<String> problems = new ArrayList();
        final int total;

        Result(int i) {
            this.total = i;
        }
    }

    static Result verify(InputStream inputStream, Function<String, File> function, BooleanSupplier booleanSupplier, Progress progress) throws IOException {
        ArrayList arrayList = new ArrayList();
        BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(inputStream, StandardCharsets.UTF_8));
        while (true) {
            try {
                String readLine = bufferedReader.readLine();
                if (readLine != null) {
                    if (readLine.startsWith("db/")) {
                        String[] split = readLine.split("\\t");
                        if (split.length != 3) {
                            throw new IOException("В таблице архивов пропущены размер или контрольная сумма.");
                        }
                        try {
                            arrayList.add(new Entry(split[0], Long.parseLong(split[1]), Long.parseLong(split[2], 16)));
                        } catch (NumberFormatException e) {
                            throw new IOException("Не удалось прочитать размер или контрольную сумму архива.", e);
                        }
                    }
                } else {
                    bufferedReader.close();
                    if (arrayList.isEmpty()) {
                        throw new IOException("Таблица архивов пуста.");
                    }
                    byte[] bArr = new byte[131072];
                    Result result = new Result(arrayList.size());
                    for (int i = 0; i < arrayList.size(); i++) {
                        if (booleanSupplier.getAsBoolean()) {
                            return null;
                        }
                        Entry entry = (Entry) arrayList.get(i);
                        progress.checking(entry.path, i, arrayList.size());
                        File apply = function.apply(entry.path);
                        if (apply == null) {
                            result.problems.add(entry.path + " — нет файла");
                        } else if (apply.length() != entry.bytes) {
                            result.problems.add(entry.path + " — размер отличается");
                        } else {
                            CRC32 crc32 = new CRC32();
                            try {
                                FileInputStream fileInputStream = new FileInputStream(apply);
                                long j = 0;
                                while (true) {
                                    try {
                                        int read = fileInputStream.read(bArr);
                                        if (read != -1) {
                                            if (!booleanSupplier.getAsBoolean()) {
                                                crc32.update(bArr, 0, read);
                                                j += read;
                                            } else {
                                                fileInputStream.close();
                                                return null;
                                            }
                                        } else {
                                            fileInputStream.close();
                                            if (j != entry.bytes || crc32.getValue() != entry.crc) {
                                                result.problems.add(entry.path + " — контрольная сумма отличается");
                                            }
                                        }
                                    } finally {
                                    }
                                }
                            } catch (IOException unused) {
                                result.problems.add(entry.path + " — не удалось прочитать");
                            }
                        }
                    }
                    return result;
                }
            } finally {
            }
        }
    }
}
