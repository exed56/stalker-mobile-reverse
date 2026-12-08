package ru.stalker.anomaly;

import android.content.Context;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.RandomAccessFile;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.util.ArrayList;
import java.util.Collection;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.zip.CRC32;
import org.json.JSONArray;
import org.json.JSONObject;
import ru.stalker.anomaly.ModDownload;

/* loaded from: classes.dex */
final class ModTrust {
    private static final int EDGE = 65536;
    private static final String FILE = "mod_trust.json";
    private static final String[] VISUAL_EXT = {".dds", ".thm", ".ogf", ".omf", ".ogg", ".wav", ".png", ".jpg", ".jpeg", ".txt", ".md", ".pdf", ".url"};

    private ModTrust() {
    }

    private static File store(Context context) {
        return new File(context.getDir("files_anomaly", 0), FILE);
    }

    private static JSONObject load(Context context) {
        try {
            File store = store(context);
            if (!store.isFile()) {
                return new JSONObject();
            }
            byte[] bArr = new byte[(int) Math.min(store.length(), 4194304L)];
            RandomAccessFile randomAccessFile = new RandomAccessFile(store, "r");
            try {
                randomAccessFile.readFully(bArr);
                randomAccessFile.close();
                return new JSONObject(new String(bArr, StandardCharsets.UTF_8));
            } finally {
            }
        } catch (Exception unused) {
            return new JSONObject();
        }
    }

    private static synchronized void save(Context context, JSONObject jSONObject) {
        synchronized (ModTrust.class) {
            File store = store(context);
            File file = new File(store.getPath() + ".tmp");
            try {
                FileOutputStream fileOutputStream = new FileOutputStream(file);
                try {
                    fileOutputStream.write(jSONObject.toString().getBytes(StandardCharsets.UTF_8));
                    fileOutputStream.close();
                    file.renameTo(store);
                } catch (Throwable th) {
                    try {
                        fileOutputStream.close();
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                    }
                    throw th;
                }
            } catch (IOException unused) {
            }
        }
    }

    private static boolean service(String str) {
        return str.equals(".mod.json") || str.equals(".xrignore");
    }

    private static void files(File file, String str, List<String[]> list) {
        File[] listFiles = file.listFiles();
        if (listFiles == null) {
            return;
        }
        for (File file2 : listFiles) {
            String name = str.isEmpty() ? file2.getName() : str + "/" + file2.getName();
            if (file2.isDirectory()) {
                files(file2, name, list);
            } else if (!str.isEmpty() || !service(file2.getName())) {
                list.add(new String[]{name, file2.getPath()});
            }
        }
    }

    private static String sig(File file) throws Exception {
        MessageDigest messageDigest = MessageDigest.getInstance("SHA-256");
        long length = file.length();
        RandomAccessFile randomAccessFile = new RandomAccessFile(file, "r");
        try {
            byte[] bArr = new byte[(int) Math.min(65536L, length)];
            randomAccessFile.readFully(bArr);
            messageDigest.update(bArr);
            if (length > 65536) {
                int min = (int) Math.min(65536L, length - 65536);
                byte[] bArr2 = new byte[min];
                randomAccessFile.seek(length - min);
                randomAccessFile.readFully(bArr2);
                messageDigest.update(bArr2);
            }
            randomAccessFile.close();
            StringBuilder sb = new StringBuilder(length + ":" + file.lastModified() + ":");
            for (byte b : messageDigest.digest()) {
                sb.append(String.format(Locale.ROOT, "%02x", Byte.valueOf(b)));
            }
            return sb.toString();
        } catch (Throwable th) {
            try {
                randomAccessFile.close();
            } catch (Throwable th2) {
                th.addSuppressed(th2);
            }
            throw th;
        }
    }

    static void record(Context context, File file) {
        try {
            ArrayList<String[]> arrayList = new ArrayList();
            files(file, "", arrayList);
            JSONObject jSONObject = new JSONObject();
            for (String[] strArr : arrayList) {
                jSONObject.put(strArr[0], sig(new File(strArr[1])));
            }
            JSONObject load = load(context);
            load.put(file.getName().toLowerCase(Locale.ROOT), jSONObject);
            save(context, load);
        } catch (Exception unused) {
            forget(context, file.getName());
        }
    }

    static boolean visualOnly(Collection<String> collection, int i) {
        if (i > 0 || collection == null || collection.isEmpty()) {
            return false;
        }
        Iterator<String> it = collection.iterator();
        while (it.hasNext()) {
            String replace = it.next().toLowerCase(Locale.ROOT).replace('\\', '/');
            if (replace.startsWith("gamedata/")) {
                replace = replace.substring(9);
            }
            if (!replace.startsWith("configs/") && !replace.startsWith("scripts/") && !replace.startsWith("spawns/") && !replace.startsWith("levels/")) {
                for (String str : VISUAL_EXT) {
                    if (replace.endsWith(str)) {
                        break;
                    }
                }
            }
            return false;
        }
        return true;
    }

    static void heal(Context context, File file, File file2) {
        File[] listFiles;
        if (file == null || file2 == null) {
            return;
        }
        try {
            if (file2.isDirectory() && (listFiles = file2.listFiles()) != null) {
                JSONObject load = load(context);
                ArrayList<File> arrayList = new ArrayList();
                for (File file3 : listFiles) {
                    if (file3.isDirectory() && !load.has(file3.getName().toLowerCase(Locale.ROOT)) && new File(file3, ".mod.json").isFile()) {
                        arrayList.add(file3);
                    }
                }
                if (arrayList.isEmpty()) {
                    return;
                }
                List<ModDownload.Mod> fetch = ModDownload.fetch(context, file);
                for (File file4 : arrayList) {
                    Iterator<ModDownload.Mod> it = fetch.iterator();
                    while (true) {
                        if (!it.hasNext()) {
                            break;
                        }
                        ModDownload.Mod next = it.next();
                        File modDir = ModDownload.modDir(file, next);
                        if (modDir != null && modDir.getCanonicalPath().equalsIgnoreCase(file4.getCanonicalPath())) {
                            HashMap hashMap = new HashMap();
                            Iterator<ModDownload.Part> it2 = next.parts.iterator();
                            while (it2.hasNext()) {
                                for (ModDownload.FileEntry fileEntry : it2.next().files) {
                                    hashMap.put(fileEntry.name.toLowerCase(Locale.ROOT), fileEntry);
                                }
                            }
                            ArrayList<String[]> arrayList2 = new ArrayList();
                            files(file4, "", arrayList2);
                            boolean z = !arrayList2.isEmpty();
                            for (String[] strArr : arrayList2) {
                                ModDownload.FileEntry fileEntry2 = (ModDownload.FileEntry) hashMap.get(strArr[0].toLowerCase(Locale.ROOT));
                                File file5 = new File(strArr[1]);
                                if (fileEntry2 == null || fileEntry2.crc == null || fileEntry2.crc.isEmpty() || file5.length() != fileEntry2.size || !fileEntry2.crc.equalsIgnoreCase(crc32(file5))) {
                                    z = false;
                                    break;
                                }
                            }
                            if (z) {
                                record(context, file4);
                            }
                        }
                    }
                }
            }
        } catch (Exception unused) {
        }
    }

    private static String crc32(File file) throws IOException {
        CRC32 crc32 = new CRC32();
        byte[] bArr = new byte[EDGE];
        FileInputStream fileInputStream = new FileInputStream(file);
        while (true) {
            try {
                int read = fileInputStream.read(bArr);
                if (read <= 0) {
                    fileInputStream.close();
                    return String.format(Locale.ROOT, "%08x", Long.valueOf(crc32.getValue()));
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

    static void forget(Context context, String str) {
        JSONObject load = load(context);
        if (load.remove(str.toLowerCase(Locale.ROOT)) != null) {
            save(context, load);
        }
    }

    static boolean onlyCatalog(Context context, File file) {
        File[] listFiles;
        if (file != null) {
            try {
                if (!file.isDirectory() || new File(file, ".xrignore").exists() || (listFiles = file.listFiles()) == null) {
                    return false;
                }
                JSONObject load = load(context);
                int i = 0;
                for (File file2 : listFiles) {
                    if (!file2.isDirectory()) {
                        if (!file2.getName().equals("load_order.txt")) {
                            return false;
                        }
                    } else if (!new File(file2, ".xrignore").exists()) {
                        JSONObject optJSONObject = load.optJSONObject(file2.getName().toLowerCase(Locale.ROOT));
                        if (optJSONObject == null) {
                            return false;
                        }
                        ArrayList<String[]> arrayList = new ArrayList();
                        files(file2, "", arrayList);
                        if (arrayList.size() != optJSONObject.length()) {
                            return false;
                        }
                        for (String[] strArr : arrayList) {
                            if (!sig(new File(strArr[1])).equals(optJSONObject.optString(strArr[0], null))) {
                                return false;
                            }
                        }
                        i++;
                    }
                }
                if (i > 0) {
                    return true;
                }
            } catch (Exception unused) {
            }
        }
        return false;
    }

    static JSONArray known(Context context) {
        JSONArray jSONArray = new JSONArray();
        Iterator<String> keys = load(context).keys();
        while (keys.hasNext()) {
            jSONArray.put(keys.next());
        }
        return jSONArray;
    }
}
