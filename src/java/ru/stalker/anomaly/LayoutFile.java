package ru.stalker.anomaly;

import android.content.Context;
import android.content.SharedPreferences;
import android.os.Environment;
import android.util.AtomicFile;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

/* loaded from: classes.dex */
final class LayoutFile {
    private static final String HEAD = "# Раскладка S.T.A.L.K.E.R. Mobile — сохранено в лаунчере, правка вручную не нужна";
    private static final String NAME = "раскладка.txt";

    private LayoutFile() {
    }

    private static Set<String> keys() {
        LinkedHashSet linkedHashSet = new LinkedHashSet(Arrays.asList(ControlsPanel.RESET_KEYS));
        linkedHashSet.add("ctrl_scheme");
        linkedHashSet.add("ctl_snap");
        linkedHashSet.add("pad_hide");
        linkedHashSet.add("pad_hide_joy");
        linkedHashSet.add("pad_force");
        return linkedHashSet;
    }

    private static File publicFile() {
        return new File(new File(Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DOCUMENTS), "S.T.A.L.K.E.R. Mobile"), NAME);
    }

    private static File appFile(Context context) {
        File externalFilesDir = context.getExternalFilesDir(null);
        if (externalFilesDir == null) {
            return null;
        }
        return new File(externalFilesDir, NAME);
    }

    static String save(Context context) {
        String str;
        SharedPreferences sharedPreferences = context.getSharedPreferences("launcher_anomaly", 4);
        StringBuilder sb = new StringBuilder("# Раскладка S.T.A.L.K.E.R. Mobile — сохранено в лаунчере, правка вручную не нужна\n");
        Map<String, ?> all = sharedPreferences.getAll();
        for (String str2 : keys()) {
            Object obj = all.get(str2);
            if (obj instanceof Boolean) {
                str = "b";
            } else if (obj instanceof Integer) {
                str = "i";
            } else if (obj instanceof Float) {
                str = "f";
            } else if (obj instanceof Long) {
                str = "l";
            } else {
                str = obj instanceof String ? "s" : null;
            }
            if (str != null) {
                sb.append("pref\t");
                sb.append(str2);
                sb.append('\t');
                sb.append(str);
                sb.append('\t');
                sb.append(String.valueOf(obj).replace('\n', ' '));
                sb.append('\n');
            }
        }
        int length = TouchControls.SCHEME_NAMES.length;
        int i = 0;
        for (int i2 = 0; i2 < length; i2++) {
            String read = read(TouchControls.layoutFile(context, i2, false));
            if (read != null) {
                i++;
                sb.append("scheme\t");
                sb.append(i2);
                sb.append('\n');
                for (String str3 : read.split("\n")) {
                    if (!str3.trim().isEmpty()) {
                        sb.append("  ");
                        sb.append(str3.trim());
                        sb.append('\n');
                    }
                }
            }
        }
        byte[] bytes = sb.toString().getBytes(StandardCharsets.UTF_8);
        File publicFile = publicFile();
        if (!write(publicFile, bytes) && ((publicFile = appFile(context)) == null || !write(publicFile, bytes))) {
            return "Не удалось сохранить: нет доступа к памяти телефона";
        }
        return "Раскладка сохранена" + (i == 0 ? " (кнопки на местах по умолчанию)" : "") + ": " + shortPath(publicFile) + ". Загрузить — в окне «Управление» любой игры";
    }

    static boolean exists(Context context) {
        File appFile = appFile(context);
        if (publicFile().isFile()) {
            return true;
        }
        return appFile != null && appFile.isFile();
    }

    /* JADX WARN: Removed duplicated region for block: B:38:0x00c3  */
    /* JADX WARN: Removed duplicated region for block: B:53:0x010a A[Catch: NumberFormatException -> 0x013f, TRY_LEAVE, TryCatch #1 {NumberFormatException -> 0x013f, blocks: (B:47:0x00ce, B:50:0x00d7, B:51:0x00e8, B:52:0x00f9, B:53:0x010a), top: B:46:0x00ce }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    static java.lang.String load(android.content.Context r16) {
        /*
            Method dump skipped, instructions count: 479
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.anomaly.LayoutFile.load(android.content.Context):java.lang.String");
    }

    private static List<String>[] newLists(int i) {
        List<String>[] listArr = new List[i];
        for (int i2 = 0; i2 < i; i2++) {
            listArr[i2] = new ArrayList();
        }
        return listArr;
    }

    private static String shortPath(File file) {
        StringBuilder sb;
        String path = file.getPath();
        String path2 = Environment.getExternalStorageDirectory().getPath();
        if (path.startsWith(path2)) {
            path = path.substring(path2.length() + 1);
            sb = new StringBuilder("«");
        } else {
            sb = new StringBuilder("«");
        }
        sb.append(path);
        sb.append("»");
        return sb.toString();
    }

    private static boolean write(File file, byte[] bArr) {
        try {
            File parentFile = file.getParentFile();
            if (parentFile != null && !parentFile.isDirectory() && !parentFile.mkdirs()) {
                return false;
            }
            File file2 = new File(file.getPath() + ".tmp");
            FileOutputStream fileOutputStream = new FileOutputStream(file2);
            try {
                fileOutputStream.write(bArr);
                fileOutputStream.close();
                if (!file.exists() || file.delete()) {
                    return file2.renameTo(file);
                }
                file2.delete();
                return false;
            } finally {
            }
        } catch (Exception unused) {
            return false;
        }
    }

    private static String read(AtomicFile atomicFile) {
        if (!atomicFile.getBaseFile().isFile()) {
            return null;
        }
        try {
            FileInputStream openRead = atomicFile.openRead();
            try {
                String readAll = readAll(openRead);
                if (openRead != null) {
                    openRead.close();
                }
                return readAll;
            } finally {
            }
        } catch (Exception unused) {
            return null;
        }
    }

    private static String readFile(File file) {
        if (file.length() > 1048576) {
            return null;
        }
        try {
            FileInputStream fileInputStream = new FileInputStream(file);
            try {
                String readAll = readAll(fileInputStream);
                fileInputStream.close();
                return readAll;
            } finally {
            }
        } catch (Exception unused) {
            return null;
        }
    }

    private static String readAll(InputStream inputStream) throws IOException {
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        byte[] bArr = new byte[8192];
        while (true) {
            int read = inputStream.read(bArr);
            if (read <= 0) {
                return new String(byteArrayOutputStream.toByteArray(), StandardCharsets.UTF_8).replace("\r", "");
            }
            byteArrayOutputStream.write(bArr, 0, read);
        }
    }
}
