package ru.stalker.soc;

import android.content.Context;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.concurrent.atomic.AtomicBoolean;
import org.json.JSONArray;
import org.json.JSONObject;
import ru.stalker.soc.GameDownload;
import ru.stalker.soc.ModDownload;
import ru.stalker.soc.ShopApi;

/* loaded from: classes2.dex */
final class ShopPacks {
    private static final String CACHE = "shop_packs.json";
    static final String DIR_PATTERN = "db/mobile_mods/[a-z0-9_]+";
    static final String IGNORE = ".xrignore";
    private static final Map<String, Object> LOCKS = new HashMap();
    private static final String SAFE_PATH = "[A-Za-z0-9_.\\-/]+";

    private ShopPacks() {
    }

    static final class Pack {
        String dir;
        String hit;
        String id;
        ModDownload.Mod mod;
        long size;
        String title;
        String version;
        final Map<String, JSONObject> cat = new LinkedHashMap();
        final Map<String, String> icon = new HashMap();

        Pack() {
        }

        long gz() {
            Iterator<ModDownload.Part> it = this.mod.parts.iterator();
            long j = 0;
            while (it.hasNext()) {
                Iterator<ModDownload.FileEntry> it2 = it.next().files.iterator();
                while (it2.hasNext()) {
                    j += it2.next().gz;
                }
            }
            return j;
        }
    }

    static List<Pack> parse(JSONArray jSONArray) {
        int i;
        int i2;
        ArrayList arrayList = new ArrayList();
        int i3 = 0;
        while (jSONArray != null && i3 < jSONArray.length()) {
            JSONObject optJSONObject = jSONArray.optJSONObject(i3);
            if (optJSONObject != null) {
                Pack pack = new Pack();
                pack.id = optJSONObject.optString("id");
                pack.version = optJSONObject.optString("version");
                pack.title = optJSONObject.optString("title", pack.id);
                pack.dir = optJSONObject.optString("dir").replace('\\', '/').toLowerCase(Locale.ROOT);
                pack.hit = optJSONObject.optString("hit", null);
                pack.size = optJSONObject.optLong("size");
                String optString = optJSONObject.optString("base");
                if (pack.id.matches("[a-z0-9_]+") && pack.dir.matches(DIR_PATTERN) && optString.startsWith("https://stalker-mobile.ru/")) {
                    ModDownload.Mod mod = new ModDownload.Mod();
                    mod.id = pack.id;
                    mod.title = pack.title;
                    mod.version = pack.version;
                    mod.dir = pack.dir;
                    if (!optString.endsWith("/")) {
                        optString = optString + "/";
                    }
                    mod.base = optString;
                    mod.size = pack.size;
                    mod.authors = "stalker-mobile.ru";
                    ModDownload.Part part = new ModDownload.Part();
                    part.id = "main";
                    part.title = pack.title;
                    part.required = true;
                    part.def = true;
                    JSONArray optJSONArray = optJSONObject.optJSONArray("files");
                    int i4 = 0;
                    while (optJSONArray != null && i4 < optJSONArray.length()) {
                        JSONObject optJSONObject2 = optJSONArray.optJSONObject(i4);
                        if (optJSONObject2 == null) {
                            i2 = i3;
                        } else {
                            ModDownload.FileEntry fileEntry = new ModDownload.FileEntry();
                            fileEntry.name = optJSONObject2.optString("name");
                            fileEntry.path = optJSONObject2.optString("path");
                            i2 = i3;
                            fileEntry.size = optJSONObject2.optLong("size");
                            fileEntry.gz = optJSONObject2.optLong("gz");
                            fileEntry.crc = optJSONObject2.optString("crc");
                            if (fileEntry.name.matches("[A-Za-z0-9_.\\-]+\\.x?db[0-9a-z]?") && !fileEntry.name.startsWith(".") && !fileEntry.path.contains("..") && fileEntry.path.matches(SAFE_PATH) && fileEntry.size > 0 && fileEntry.gz > 0) {
                                part.files.add(fileEntry);
                            }
                        }
                        i4++;
                        i3 = i2;
                    }
                    i = i3;
                    if (!part.files.isEmpty()) {
                        mod.parts.add(part);
                        pack.mod = mod;
                        JSONObject optJSONObject3 = optJSONObject.optJSONObject("items");
                        if (optJSONObject3 != null) {
                            Iterator<String> keys = optJSONObject3.keys();
                            while (keys.hasNext()) {
                                String next = keys.next();
                                JSONObject optJSONObject4 = optJSONObject3.optJSONObject(next);
                                if (optJSONObject4 != null) {
                                    JSONObject optJSONObject5 = optJSONObject4.optJSONObject("cat");
                                    if (optJSONObject5 != null) {
                                        try {
                                            optJSONObject5.put("s", next);
                                        } catch (Exception unused) {
                                        }
                                        pack.cat.put(next, optJSONObject5);
                                    }
                                    String optString2 = optJSONObject4.optString("icon", "");
                                    if (optString2.matches(SAFE_PATH) && !optString2.contains("..") && optString2.toLowerCase(Locale.ROOT).endsWith(".png")) {
                                        pack.icon.put(next, mod.base + optString2);
                                    }
                                }
                            }
                        }
                        arrayList.add(pack);
                    }
                    i3 = i + 1;
                }
            }
            i = i3;
            i3 = i + 1;
        }
        return arrayList;
    }

    static void saveCache(File file, JSONArray jSONArray) {
        if (file == null || jSONArray == null) {
            return;
        }
        try {
            file.mkdirs();
            File file2 = new File(file, "shop_packs.json.tmp");
            FileOutputStream fileOutputStream = new FileOutputStream(file2);
            try {
                fileOutputStream.write(jSONArray.toString().getBytes(StandardCharsets.UTF_8));
                fileOutputStream.close();
                file2.renameTo(new File(file, CACHE));
            } finally {
            }
        } catch (IOException unused) {
        }
    }

    static List<Pack> known(File file) {
        File file2 = file == null ? null : new File(file, CACHE);
        if (file2 == null || !file2.isFile() || System.currentTimeMillis() - file2.lastModified() >= 1800000) {
            try {
                ShopApi.Reply reply = ShopApi.get(file, "prices?pv=2");
                if (reply.ok() && "soc".equals(reply.body.optString("game"))) {
                    JSONArray optJSONArray = reply.body.optJSONArray("dl");
                    saveCache(file, optJSONArray == null ? new JSONArray() : optJSONArray);
                    return parse(optJSONArray);
                }
            } catch (Exception unused) {
            }
        }
        if (file2 != null && file2.isFile()) {
            try {
                return parse(new JSONArray(new String(Files.readAllBytes(file2.toPath()), StandardCharsets.UTF_8)));
            } catch (Exception unused2) {
            }
        }
        return new ArrayList();
    }

    static Pack of(List<Pack> list, String str) {
        if (list != null && str != null) {
            for (Pack pack : list) {
                if (pack.cat.containsKey(str) || pack.icon.containsKey(str) || str.equals(pack.hit)) {
                    return pack;
                }
            }
        }
        return null;
    }

    static boolean installed(File file, Pack pack) {
        String version;
        if (file == null || pack == null || (version = version(file, pack)) == null) {
            return false;
        }
        if (version.isEmpty()) {
            return true;
        }
        if (pack.version.equals(version)) {
            return !new File(dir(file, pack), IGNORE).exists();
        }
        return false;
    }

    static File dir(File file, Pack pack) {
        return new File(file, pack.dir);
    }

    private static String version(File file, Pack pack) {
        File dir = dir(file, pack);
        File[] listFiles = dir.listFiles();
        int i = 0;
        if (listFiles != null) {
            int length = listFiles.length;
            int i2 = 0;
            while (i < length) {
                File file2 = listFiles[i];
                String lowerCase = file2.getName().toLowerCase(Locale.ROOT);
                if (file2.isFile() && !lowerCase.startsWith(".") && lowerCase.matches(".*\\.x?db[0-9a-z]?$")) {
                    i2 = 1;
                }
                i++;
            }
            i = i2;
        }
        if (i == 0) {
            return null;
        }
        File file3 = new File(dir, ".mod.json");
        if (!file3.isFile()) {
            return "";
        }
        try {
            return new JSONObject(new String(Files.readAllBytes(file3.toPath()), StandardCharsets.UTF_8)).optString("version", "-");
        } catch (Exception unused) {
            return "-";
        }
    }

    static void ensure(Context context, File file, Pack pack, GameDownload.Listener listener, AtomicBoolean atomicBoolean) throws IOException {
        Object obj;
        if (file == null) {
            throw new GameDownload.Fatal("Нет папки игры");
        }
        Map<String, Object> map = LOCKS;
        synchronized (map) {
            Object obj2 = map.get(pack.id);
            if (obj2 == null) {
                String str = pack.id;
                obj = new Object();
                map.put(str, obj);
            } else {
                obj = obj2;
            }
        }
        synchronized (obj) {
            if (installed(file, pack)) {
                return;
            }
            HashSet hashSet = new HashSet();
            Iterator<ModDownload.Part> it = pack.mod.parts.iterator();
            while (it.hasNext()) {
                hashSet.add(it.next().id);
            }
            new ModDownload(file, pack.mod, hashSet, listener, atomicBoolean).run();
            new File(dir(file, pack), IGNORE).delete();
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:34:0x005b, code lost:
    
        r0.add(r2);
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    static java.util.List<ru.stalker.soc.ShopPacks.Pack> needed(java.io.File r8, java.util.List<ru.stalker.soc.ShopPacks.Pack> r9, org.json.JSONArray r10) {
        /*
            java.util.ArrayList r0 = new java.util.ArrayList
            r0.<init>()
            if (r8 == 0) goto L5f
            if (r9 != 0) goto La
            goto L5f
        La:
            java.util.Iterator r1 = r9.iterator()
        Le:
            boolean r2 = r1.hasNext()
            if (r2 == 0) goto L5f
            java.lang.Object r2 = r1.next()
            ru.stalker.soc.ShopPacks$Pack r2 = (ru.stalker.soc.ShopPacks.Pack) r2
            java.lang.String r3 = version(r8, r2)
            r4 = 0
            r5 = 1
            if (r3 == 0) goto L32
            boolean r6 = r3.isEmpty()
            if (r6 != 0) goto L32
            java.lang.String r6 = r2.version
            boolean r3 = r6.equals(r3)
            if (r3 != 0) goto L32
            r3 = r5
            goto L33
        L32:
            r3 = r4
        L33:
            if (r3 != 0) goto L59
            if (r10 == 0) goto L59
            int r6 = r10.length()
            if (r4 >= r6) goto L59
            org.json.JSONObject r6 = r10.optJSONObject(r4)
            if (r6 == 0) goto L56
            java.lang.String r7 = "s"
            java.lang.String r6 = r6.optString(r7)
            ru.stalker.soc.ShopPacks$Pack r6 = of(r9, r6)
            if (r6 != r2) goto L56
            boolean r6 = installed(r8, r2)
            if (r6 != 0) goto L56
            r3 = r5
        L56:
            int r4 = r4 + 1
            goto L33
        L59:
            if (r3 == 0) goto Le
            r0.add(r2)
            goto Le
        L5f:
            return r0
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.soc.ShopPacks.needed(java.io.File, java.util.List, org.json.JSONArray):java.util.List");
    }

    /* JADX WARN: Code restructure failed: missing block: B:31:0x0095, code lost:
    
        if (r0 == null) goto L26;
     */
    /* JADX WARN: Code restructure failed: missing block: B:32:0x0097, code lost:
    
        r0.close();
     */
    /* JADX WARN: Code restructure failed: missing block: B:33:0x009a, code lost:
    
        r0 = new java.io.File(r2, r6.getName() + ".tmp");
        r2 = new java.io.FileOutputStream(r0);
     */
    /* JADX WARN: Code restructure failed: missing block: B:35:0x00b9, code lost:
    
        r2.write(r8.toByteArray());
     */
    /* JADX WARN: Code restructure failed: missing block: B:36:0x00c0, code lost:
    
        r2.close();
     */
    /* JADX WARN: Code restructure failed: missing block: B:37:0x00c7, code lost:
    
        if (r0.renameTo(r6) != false) goto L31;
     */
    /* JADX WARN: Code restructure failed: missing block: B:40:0x00ce, code lost:
    
        r6 = move-exception;
     */
    /* JADX WARN: Code restructure failed: missing block: B:43:0x00d7, code lost:
    
        throw r6;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    static android.graphics.Bitmap icon(java.io.File r6, ru.stalker.soc.ShopPacks.Pack r7, java.lang.String r8) {
        /*
            Method dump skipped, instructions count: 244
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.soc.ShopPacks.icon(java.io.File, ru.stalker.soc.ShopPacks$Pack, java.lang.String):android.graphics.Bitmap");
    }

    static String mb(long j) {
        double d = j / 1048576.0d;
        return (d < 10.0d ? String.format(Locale.ROOT, "%.1f", Double.valueOf(d)).replace('.', ',') : String.valueOf(Math.round(d))) + " МБ";
    }
}
