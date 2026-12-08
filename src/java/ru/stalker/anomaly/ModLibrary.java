package ru.stalker.anomaly;

import android.content.SharedPreferences;
import android.util.Log;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.RandomAccessFile;
import java.nio.charset.Charset;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Set;
import java.util.concurrent.CopyOnWriteArrayList;
import org.json.JSONArray;
import org.json.JSONObject;

/* loaded from: classes.dex */
final class ModLibrary {
    static final Charset CP1251 = Charset.forName("windows-1251");
    static final String IGNORE = ".xrignore";
    static final String ORDER = "load_order.txt";
    private static final String PREF_PROFILES = "mod_profiles";
    final File gameDir;
    final List<Mod> mods = new CopyOnWriteArrayList();
    final File root;

    static final class Entry {
        File archive;
        int crc;
        long offset;
        boolean packed;
        String path;
        long size;

        Entry() {
        }
    }

    static final class Mod {
        File dir;
        boolean enabled;
        String id;
        List<Entry> index;
        long indexStamp;
        boolean local;
        JSONObject marker;
        long size;
        String title;
        String version = "";
        String source = "";
        String author = "";
        final List<File> archives = new ArrayList();

        Mod() {
        }

        String name() {
            String str = this.title;
            return (str == null || str.isEmpty()) ? this.id : this.title;
        }
    }

    static final class Profile {
        String key;
        String name;
        final List<String> order = new ArrayList();
        final Set<String> enabled = new HashSet();
        boolean ownSaves = true;

        Profile() {
        }
    }

    ModLibrary(File file) {
        this.gameDir = file;
        File file2 = null;
        File findDirIgnoreCase = file == null ? null : GameFiles.findDirIgnoreCase(file, "db");
        if (findDirIgnoreCase == null && file != null) {
            findDirIgnoreCase = new File(file, "db");
        }
        File findDirIgnoreCase2 = findDirIgnoreCase == null ? null : GameFiles.findDirIgnoreCase(findDirIgnoreCase, "mobile_mods");
        if (findDirIgnoreCase2 != null) {
            file2 = findDirIgnoreCase2;
        } else if (findDirIgnoreCase != null) {
            file2 = new File(findDirIgnoreCase, "mobile_mods");
        }
        this.root = file2;
        reload();
    }

    static boolean archiveName(String str) {
        String lowerCase = str.toLowerCase(Locale.ROOT);
        return !lowerCase.startsWith(".") && lowerCase.matches(".*\\.x?db[0-9a-z]?$");
    }

    void reload() {
        File[] listFiles;
        int i;
        int i2;
        HashMap hashMap = new HashMap();
        for (Mod mod : this.mods) {
            hashMap.put(mod.id, mod);
        }
        this.mods.clear();
        File file = this.root;
        if (file == null || !file.isDirectory() || (listFiles = this.root.listFiles()) == null) {
            return;
        }
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        int length = listFiles.length;
        int i3 = 0;
        while (i3 < length) {
            File file2 = listFiles[i3];
            if (file2.isDirectory()) {
                String lowerCase = file2.getName().toLowerCase(Locale.ROOT);
                if (lowerCase.matches("[a-z0-9_]+")) {
                    Mod mod2 = new Mod();
                    mod2.id = lowerCase;
                    mod2.dir = file2;
                    File[] listFiles2 = file2.listFiles();
                    if (listFiles2 != null) {
                        int length2 = listFiles2.length;
                        int i4 = 0;
                        while (i4 < length2) {
                            File file3 = listFiles2[i4];
                            if (file3.isFile() && archiveName(file3.getName())) {
                                mod2.archives.add(file3);
                                i2 = i3;
                                mod2.size += file3.length();
                            } else {
                                i2 = i3;
                            }
                            i4++;
                            i3 = i2;
                        }
                    }
                    i = i3;
                    if (!mod2.archives.isEmpty()) {
                        Collections.sort(mod2.archives, new Comparator() { // from class: ru.stalker.anomaly.ModLibrary$$ExternalSyntheticLambda0
                            @Override // java.util.Comparator
                            public final int compare(Object obj, Object obj2) {
                                int compareToIgnoreCase;
                                compareToIgnoreCase = ((File) obj).getName().compareToIgnoreCase(((File) obj2).getName());
                                return compareToIgnoreCase;
                            }
                        });
                        mod2.enabled = !new File(file2, IGNORE).exists();
                        File file4 = new File(file2, ".mod.json");
                        if (file4.isFile()) {
                            try {
                                mod2.marker = new JSONObject(new String(Files.readAllBytes(file4.toPath()), StandardCharsets.UTF_8));
                                mod2.title = mod2.marker.optString("title", null);
                                mod2.version = mod2.marker.optString("version", "");
                                mod2.local = mod2.marker.optBoolean("local");
                                mod2.source = mod2.marker.optString("source", "");
                                mod2.author = mod2.marker.optString("author", "");
                            } catch (Exception unused) {
                            }
                        }
                        Mod mod3 = (Mod) hashMap.get(lowerCase);
                        if (mod3 != null && mod3.index != null && mod3.indexStamp == stamp(mod2)) {
                            mod2.index = mod3.index;
                            mod2.indexStamp = mod3.indexStamp;
                        }
                        linkedHashMap.put(lowerCase, mod2);
                    }
                    i3 = i + 1;
                }
            }
            i = i3;
            i3 = i + 1;
        }
        Iterator<String> it = readOrder().iterator();
        while (it.hasNext()) {
            Mod mod4 = (Mod) linkedHashMap.remove(it.next());
            if (mod4 != null) {
                this.mods.add(mod4);
            }
        }
        ArrayList arrayList = new ArrayList(linkedHashMap.keySet());
        Collections.sort(arrayList);
        Iterator it2 = arrayList.iterator();
        while (it2.hasNext()) {
            this.mods.add((Mod) linkedHashMap.get((String) it2.next()));
        }
    }

    private static long stamp(Mod mod) {
        long j = 0;
        for (File file : mod.archives) {
            j = (j * 31) + (file.length() * 7) + file.lastModified();
        }
        return j;
    }

    List<String> readOrder() {
        ArrayList arrayList = new ArrayList();
        if (this.root != null) {
            File file = new File(this.root, ORDER);
            if (file.isFile()) {
                try {
                    for (String str : new String(Files.readAllBytes(file.toPath()), StandardCharsets.UTF_8).split("\n")) {
                        String lowerCase = str.trim().toLowerCase(Locale.ROOT);
                        if (!lowerCase.isEmpty() && !arrayList.contains(lowerCase)) {
                            arrayList.add(lowerCase);
                        }
                    }
                } catch (IOException unused) {
                }
            }
        }
        return arrayList;
    }

    void saveOrder() throws IOException {
        File file = this.root;
        if (file == null) {
            return;
        }
        file.mkdirs();
        StringBuilder sb = new StringBuilder();
        Iterator<Mod> it = this.mods.iterator();
        while (it.hasNext()) {
            sb.append(it.next().id);
            sb.append('\n');
        }
        File file2 = new File(this.root, "load_order.txt.tmp");
        FileOutputStream fileOutputStream = new FileOutputStream(file2);
        try {
            fileOutputStream.write(sb.toString().getBytes(StandardCharsets.UTF_8));
            fileOutputStream.close();
            File file3 = new File(this.root, ORDER);
            if (file2.renameTo(file3)) {
                return;
            }
            throw new IOException("не удалось записать " + String.valueOf(file3));
        } catch (Throwable th) {
            try {
                fileOutputStream.close();
            } catch (Throwable th2) {
                th.addSuppressed(th2);
            }
            throw th;
        }
    }

    void setEnabled(Mod mod, boolean z) throws IOException {
        File file = new File(mod.dir, IGNORE);
        if (z) {
            if (file.exists() && !file.delete()) {
                throw new IOException("не удалось включить " + mod.name());
            }
        } else if (!file.exists()) {
            FileOutputStream fileOutputStream = new FileOutputStream(file);
            try {
                fileOutputStream.write("выключен в разделе «Моды» лаунчера\n".getBytes(StandardCharsets.UTF_8));
                fileOutputStream.close();
            } catch (Throwable th) {
                try {
                    fileOutputStream.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
                throw th;
            }
        }
        mod.enabled = z;
    }

    void move(Mod mod, int i) throws IOException {
        int max;
        int indexOf = this.mods.indexOf(mod);
        if (indexOf >= 0 && indexOf != (max = Math.max(0, Math.min(this.mods.size() - 1, i)))) {
            this.mods.remove(indexOf);
            this.mods.add(max, mod);
            saveOrder();
        }
    }

    boolean allOff() {
        return this.root != null && new File(this.root, IGNORE).exists();
    }

    void setAllOff(boolean z) throws IOException {
        File file = this.root;
        if (file == null) {
            return;
        }
        file.mkdirs();
        File file2 = new File(this.root, IGNORE);
        if (z && !file2.exists()) {
            FileOutputStream fileOutputStream = new FileOutputStream(file2);
            try {
                fileOutputStream.write("все моды выключены в лаунчере\n".getBytes(StandardCharsets.UTF_8));
                fileOutputStream.close();
                return;
            } catch (Throwable th) {
                try {
                    fileOutputStream.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
                throw th;
            }
        }
        if (!z && file2.exists() && !file2.delete()) {
            throw new IOException("не удалось включить моды");
        }
    }

    List<Mod> enabled() {
        ArrayList arrayList = new ArrayList();
        if (!allOff()) {
            for (Mod mod : this.mods) {
                if (mod.enabled) {
                    arrayList.add(mod);
                }
            }
        }
        return arrayList;
    }

    Mod find(String str) {
        for (Mod mod : this.mods) {
            if (mod.id.equals(str)) {
                return mod;
            }
        }
        return null;
    }

    boolean remove(Mod mod) {
        if (mod.dir == null || this.root == null || !mod.dir.getParentFile().equals(this.root)) {
            return false;
        }
        File[] listFiles = mod.dir.listFiles();
        if (listFiles != null) {
            for (File file : listFiles) {
                if (file.isFile()) {
                    file.delete();
                }
            }
        }
        boolean delete = mod.dir.delete();
        this.mods.remove(mod);
        try {
            saveOrder();
        } catch (IOException unused) {
        }
        return delete;
    }

    List<Entry> index(Mod mod) {
        long stamp = stamp(mod);
        if (mod.index != null && mod.indexStamp == stamp) {
            return mod.index;
        }
        ArrayList arrayList = new ArrayList();
        for (File file : mod.archives) {
            try {
                readIndex(file, arrayList);
            } catch (IOException e) {
                Log.w("ModLibrary", "оглавление " + String.valueOf(file) + ": " + String.valueOf(e));
            }
        }
        mod.index = arrayList;
        mod.indexStamp = stamp;
        return arrayList;
    }

    static void readIndex(File file, List<Entry> list) throws IOException {
        int i;
        int i2;
        RandomAccessFile randomAccessFile = new RandomAccessFile(file, "r");
        try {
            long length = randomAccessFile.length();
            int i3 = 8;
            byte[] bArr = new byte[8];
            long j = 0;
            while (j + 8 <= length) {
                randomAccessFile.seek(j);
                randomAccessFile.readFully(bArr);
                long u32 = u32(bArr, 0);
                long u322 = u32(bArr, 4);
                if ((u32 & 2147483647L) == 1) {
                    if ((2147483648L & u32) != 0) {
                        throw new IOException("сжатое оглавление");
                    }
                    if (u322 > 67108864) {
                        throw new IOException("оглавление больше 64 МБ");
                    }
                    int i4 = (int) u322;
                    byte[] bArr2 = new byte[i4];
                    randomAccessFile.readFully(bArr2);
                    int i5 = 0;
                    while (true) {
                        int i6 = i5 + 2;
                        if (i6 > i4 || (i = (bArr2[i5] & 255) | ((bArr2[i5 + 1] & 255) << i3)) < 16 || (i2 = i6 + i) > i4) {
                            break;
                        }
                        long u323 = u32(bArr2, i6);
                        long u324 = u32(bArr2, i5 + 6);
                        int u325 = (int) u32(bArr2, i5 + 10);
                        int i7 = i - 16;
                        int i8 = i5 + 14;
                        String str = new String(bArr2, i8, i7, CP1251);
                        long u326 = u32(bArr2, i8 + i7);
                        if (!str.endsWith("\\") && !str.endsWith("/") && (u323 != 0 || u326 != 0 || str.indexOf(46) >= 0)) {
                            Entry entry = new Entry();
                            entry.path = str.replace('\\', '/').toLowerCase(Locale.ROOT);
                            if (entry.path.startsWith("gamedata/")) {
                                entry.path = entry.path.substring(9);
                            }
                            entry.size = u323;
                            entry.offset = u326;
                            entry.crc = u325;
                            entry.packed = u324 != u323;
                            entry.archive = file;
                            list.add(entry);
                            i5 = i2;
                            i3 = 8;
                        }
                        i5 = i2;
                        i3 = 8;
                    }
                    randomAccessFile.close();
                    return;
                }
                j += u322 + 8;
                i3 = 8;
            }
            randomAccessFile.close();
        } catch (Throwable th) {
            try {
                randomAccessFile.close();
                throw th;
            } catch (Throwable th2) {
                th.addSuppressed(th2);
                throw th;
            }
        }
    }

    static long u32(byte[] bArr, int i) {
        return ((bArr[i + 3] & 255) << 24) | (bArr[i] & 255) | ((bArr[i + 1] & 255) << 8) | ((bArr[i + 2] & 255) << 16);
    }

    static byte[] read(Entry entry, int i) {
        if (!entry.packed && entry.size <= i) {
            try {
                RandomAccessFile randomAccessFile = new RandomAccessFile(entry.archive, "r");
                try {
                    byte[] bArr = new byte[(int) entry.size];
                    randomAccessFile.seek(entry.offset);
                    randomAccessFile.readFully(bArr);
                    randomAccessFile.close();
                    return bArr;
                } finally {
                }
            } catch (IOException unused) {
            }
        }
        return null;
    }

    static List<Profile> profiles(SharedPreferences sharedPreferences) {
        ArrayList arrayList = new ArrayList();
        try {
            JSONArray optJSONArray = new JSONObject(sharedPreferences.getString(PREF_PROFILES, "{}")).optJSONArray("list");
            int i = 0;
            while (optJSONArray != null) {
                if (i >= optJSONArray.length()) {
                    break;
                }
                JSONObject jSONObject = optJSONArray.getJSONObject(i);
                Profile profile = new Profile();
                profile.key = jSONObject.optString("key");
                profile.name = jSONObject.optString("name");
                profile.ownSaves = jSONObject.optBoolean("ownSaves", true);
                JSONArray optJSONArray2 = jSONObject.optJSONArray("order");
                for (int i2 = 0; optJSONArray2 != null && i2 < optJSONArray2.length(); i2++) {
                    profile.order.add(optJSONArray2.getString(i2));
                }
                JSONArray optJSONArray3 = jSONObject.optJSONArray("enabled");
                for (int i3 = 0; optJSONArray3 != null && i3 < optJSONArray3.length(); i3++) {
                    profile.enabled.add(optJSONArray3.getString(i3));
                }
                if (profile.key.matches("[a-z0-9_]+") && !profile.name.isEmpty()) {
                    arrayList.add(profile);
                }
                i++;
            }
        } catch (Exception unused) {
        }
        if (arrayList.isEmpty()) {
            Profile profile2 = new Profile();
            profile2.key = "main";
            profile2.name = "Основная";
            profile2.ownSaves = false;
            arrayList.add(profile2);
        }
        return arrayList;
    }

    static String activeKey(SharedPreferences sharedPreferences) {
        try {
            return new JSONObject(sharedPreferences.getString(PREF_PROFILES, "{}")).optString("active", "main");
        } catch (Exception unused) {
            return "main";
        }
    }

    static void saveProfiles(SharedPreferences sharedPreferences, List<Profile> list, String str) {
        try {
            JSONObject jSONObject = new JSONObject();
            jSONObject.put("active", str);
            JSONArray jSONArray = new JSONArray();
            for (Profile profile : list) {
                JSONObject jSONObject2 = new JSONObject();
                jSONObject2.put("key", profile.key);
                jSONObject2.put("name", profile.name);
                jSONObject2.put("ownSaves", profile.ownSaves);
                JSONArray jSONArray2 = new JSONArray();
                Iterator<String> it = profile.order.iterator();
                while (it.hasNext()) {
                    jSONArray2.put(it.next());
                }
                jSONObject2.put("order", jSONArray2);
                JSONArray jSONArray3 = new JSONArray();
                Iterator<String> it2 = profile.enabled.iterator();
                while (it2.hasNext()) {
                    jSONArray3.put(it2.next());
                }
                jSONObject2.put("enabled", jSONArray3);
                jSONArray.put(jSONObject2);
            }
            jSONObject.put("list", jSONArray);
            sharedPreferences.edit().putString(PREF_PROFILES, jSONObject.toString()).apply();
        } catch (Exception unused) {
        }
    }

    void capture(Profile profile) {
        profile.order.clear();
        profile.enabled.clear();
        for (Mod mod : this.mods) {
            profile.order.add(mod.id);
            if (mod.enabled) {
                profile.enabled.add(mod.id);
            }
        }
    }

    File savesDir() {
        return new File(new File(GameFiles.ownDir(this.gameDir), "appdata"), "savedgames");
    }

    File profileSaves(String str) {
        return new File(new File(new File(GameFiles.ownDir(this.gameDir), "appdata"), PREF_PROFILES), str + "/savedgames");
    }

    void switchProfile(Profile profile, Profile profile2) throws IOException {
        capture(profile);
        if (profile.ownSaves || profile2.ownSaves) {
            File savesDir = savesDir();
            File profileSaves = profileSaves(profile.key);
            File profileSaves2 = profileSaves(profile2.key);
            profileSaves.getParentFile().mkdirs();
            if (profileSaves.exists()) {
                if (!profileSaves.renameTo(new File(profileSaves.getParentFile(), "savedgames-" + System.currentTimeMillis()))) {
                    throw new IOException("папка сохранений сборки «" + profile.name + "» занята");
                }
            }
            if (savesDir.exists() && !savesDir.renameTo(profileSaves)) {
                throw new IOException("не удалось убрать сохранения сборки «" + profile.name + "»");
            }
            if (profileSaves2.exists()) {
                if (!profileSaves2.renameTo(savesDir)) {
                    profileSaves.renameTo(savesDir);
                    throw new IOException("не удалось достать сохранения сборки «" + profile2.name + "»");
                }
            } else {
                savesDir.mkdirs();
            }
        }
        HashMap hashMap = new HashMap();
        for (Mod mod : this.mods) {
            hashMap.put(mod.id, mod);
        }
        ArrayList arrayList = new ArrayList();
        Iterator<String> it = profile2.order.iterator();
        while (it.hasNext()) {
            Mod mod2 = (Mod) hashMap.remove(it.next());
            if (mod2 != null) {
                arrayList.add(mod2);
            }
        }
        ArrayList arrayList2 = new ArrayList(hashMap.keySet());
        Collections.sort(arrayList2);
        Iterator it2 = arrayList2.iterator();
        while (it2.hasNext()) {
            arrayList.add((Mod) hashMap.get((String) it2.next()));
        }
        this.mods.clear();
        this.mods.addAll(arrayList);
        for (Mod mod3 : this.mods) {
            setEnabled(mod3, profile2.enabled.contains(mod3.id));
        }
        saveOrder();
    }

    static String slug(String str) {
        String lowerCase = str.toLowerCase(Locale.ROOT);
        String[] strArr = {"а", "б", "в", "г", "д", "е", "ё", "ж", "з", "и", "й", "к", "л", "м", "н", "о", "п", "р", "с", "т", "у", "ф", "х", "ц", "ч", "ш", "щ", "ъ", "ы", "ь", "э", "ю", "я"};
        String[] strArr2 = {"a", "b", "v", "g", "d", "e", "e", "zh", "z", "i", "y", "k", "l", "m", "n", "o", "p", "r", "s", "t", "u", "f", "h", "c", "ch", "sh", "sch", "", "y", "", "e", "yu", "ya"};
        StringBuilder sb = new StringBuilder();
        int i = 0;
        while (i < lowerCase.length()) {
            int i2 = i + 1;
            String substring = lowerCase.substring(i, i2);
            int i3 = -1;
            for (int i4 = 0; i4 < 33; i4++) {
                if (strArr[i4].equals(substring)) {
                    i3 = i4;
                }
            }
            if (i3 >= 0) {
                sb.append(strArr2[i3]);
            } else if (substring.matches("[a-z0-9]")) {
                sb.append(substring);
            } else if (sb.length() > 0 && sb.charAt(sb.length() - 1) != '_') {
                sb.append('_');
            }
            i = i2;
        }
        String replaceAll = sb.toString().replaceAll("^_+|_+$", "");
        if (replaceAll.length() > 32) {
            replaceAll = replaceAll.substring(0, 32).replaceAll("_+$", "");
        }
        return replaceAll.isEmpty() ? "mod" : replaceAll;
    }

    String freeId(String str) {
        String str2 = "u_" + slug(str);
        int i = 2;
        String str3 = str2;
        while (this.root != null && new File(this.root, str3).exists()) {
            str3 = str2 + "_" + i;
            i++;
        }
        return str3;
    }
}
