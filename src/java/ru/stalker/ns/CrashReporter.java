package ru.stalker.ns;

import android.content.Context;
import android.content.SharedPreferences;
import android.content.res.AssetManager;
import android.opengl.EGL14;
import android.opengl.EGLConfig;
import android.opengl.EGLContext;
import android.opengl.EGLDisplay;
import android.opengl.EGLSurface;
import android.opengl.GLES20;
import android.os.Build;
import java.io.BufferedReader;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Comparator;
import java.util.HashSet;
import java.util.List;
import java.util.Locale;
import java.util.Set;
import java.util.UUID;
import java.util.zip.GZIPOutputStream;
import org.json.JSONArray;
import org.json.JSONObject;
import ru.stalker.hub.App;

/* loaded from: classes.dex */
final class CrashReporter {
    private static final int MAX_PENDING = 5;
    private static final String[] PC_OPENXRAY = {".gitattributes", "configs/.gitattributes", "scripts/.gitattributes", "shaders/.gitattributes", "configs/text/eng/st_radial_quickslots.xml", "configs/text/rus/st_radial_quickslots.xml"};
    static final String PREF_CONSENT = "reports";
    static final String URL_REPORTS = "https://stalker-mobile.ru/api/reports";
    private static List<String> harmlessList;
    private static Set<String> overlay;

    interface Result {
        void done(int i);
    }

    private CrashReporter() {
    }

    static boolean consentAsked(SharedPreferences sharedPreferences) {
        return App.common().contains(PREF_CONSENT);
    }

    static boolean allowed(SharedPreferences sharedPreferences) {
        return App.common().getInt(PREF_CONSENT, 0) == 1;
    }

    static String installId(SharedPreferences sharedPreferences) {
        SharedPreferences common = App.common();
        String string = common.getString("install_id", null);
        if (string != null) {
            return string;
        }
        String uuid = UUID.randomUUID().toString();
        common.edit().putString("install_id", uuid).apply();
        return uuid;
    }

    static String gpu(SharedPreferences sharedPreferences) {
        String string = sharedPreferences.getString("gpu_renderer", null);
        if (string == null && (string = probeGpu()) != null) {
            sharedPreferences.edit().putString("gpu_renderer", string).apply();
        }
        return string == null ? "" : string;
    }

    private static String probeGpu() {
        String str;
        try {
            EGLDisplay eglGetDisplay = EGL14.eglGetDisplay(0);
            int[] iArr = new int[2];
            if (eglGetDisplay != EGL14.EGL_NO_DISPLAY && EGL14.eglInitialize(eglGetDisplay, iArr, 0, iArr, 1)) {
                EGLConfig[] eGLConfigArr = new EGLConfig[1];
                int[] iArr2 = new int[1];
                if (EGL14.eglChooseConfig(eglGetDisplay, new int[]{12352, 4, 12339, 1, 12344}, 0, eGLConfigArr, 0, 1, iArr2, 0) && iArr2[0] != 0) {
                    EGLContext eglCreateContext = EGL14.eglCreateContext(eglGetDisplay, eGLConfigArr[0], EGL14.EGL_NO_CONTEXT, new int[]{12440, 2, 12344}, 0);
                    EGLSurface eglCreatePbufferSurface = EGL14.eglCreatePbufferSurface(eglGetDisplay, eGLConfigArr[0], new int[]{12375, 1, 12374, 1, 12344}, 0);
                    if (EGL14.eglMakeCurrent(eglGetDisplay, eglCreatePbufferSurface, eglCreatePbufferSurface, eglCreateContext)) {
                        str = GLES20.glGetString(7937) + " | " + GLES20.glGetString(7936) + " | " + GLES20.glGetString(7938);
                    } else {
                        str = null;
                    }
                    EGL14.eglMakeCurrent(eglGetDisplay, EGL14.EGL_NO_SURFACE, EGL14.EGL_NO_SURFACE, EGL14.EGL_NO_CONTEXT);
                    EGL14.eglDestroySurface(eglGetDisplay, eglCreatePbufferSurface);
                    EGL14.eglDestroyContext(eglGetDisplay, eglCreateContext);
                    return str;
                }
            }
        } catch (Throwable unused) {
        }
        return null;
    }

    static boolean reachedMenu(File file) {
        String readLine;
        if (file != null && file.exists()) {
            try {
                BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(new FileInputStream(file), StandardCharsets.UTF_8));
                do {
                    try {
                        readLine = bufferedReader.readLine();
                        if (readLine == null) {
                            bufferedReader.close();
                        } else if (readLine.contains("first menu render frame") || readLine.contains("eStart fully completed")) {
                            break;
                        }
                    } finally {
                    }
                } while (!readLine.contains("settings saved, fast exit"));
                bufferedReader.close();
                return true;
            } catch (Exception unused) {
            }
        }
        return false;
    }

    /* JADX WARN: Can't wrap try/catch for region: R(40:0|1|(6:2|3|4|5|6|7)|(8:8|9|10|11|12|13|(1:15)(2:137|138)|16)|17|18|19|(1:21)(1:135)|22|(1:24)(1:134)|25|26|27|28|29|30|(1:32)|34|35|(5:37|(13:42|43|(3:117|118|(10:120|46|47|48|49|50|51|52|53|54))|45|46|47|48|49|50|51|52|53|54)|124|125|54)|127|128|(1:57)(2:112|113)|58|59|60|61|(2:63|(1:65))|66|(3:68|(1:70)(1:73)|71)|74|(1:76)|77|(1:79)|(3:81|(5:83|(2:88|(3:92|93|87))|85|86|87)|94)|95|(4:97|(1:99)|100|(1:102))(1:108)|(1:104)|106|(1:(0))) */
    /* JADX WARN: Can't wrap try/catch for region: R(45:0|1|2|3|4|5|6|7|(8:8|9|10|11|12|13|(1:15)(2:137|138)|16)|17|18|19|(1:21)(1:135)|22|(1:24)(1:134)|25|26|27|28|29|30|(1:32)|34|35|(5:37|(13:42|43|(3:117|118|(10:120|46|47|48|49|50|51|52|53|54))|45|46|47|48|49|50|51|52|53|54)|124|125|54)|127|128|(1:57)(2:112|113)|58|59|60|61|(2:63|(1:65))|66|(3:68|(1:70)(1:73)|71)|74|(1:76)|77|(1:79)|(3:81|(5:83|(2:88|(3:92|93|87))|85|86|87)|94)|95|(4:97|(1:99)|100|(1:102))(1:108)|(1:104)|106|(1:(0))) */
    /* JADX WARN: Code restructure failed: missing block: B:130:0x024a, code lost:
    
        r32 = r10;
     */
    /* JADX WARN: Code restructure failed: missing block: B:133:0x01a3, code lost:
    
        r25 = " ";
     */
    /* JADX WARN: Removed duplicated region for block: B:104:0x0421 A[Catch: Exception -> 0x042a, TRY_LEAVE, TryCatch #5 {Exception -> 0x042a, blocks: (B:3:0x002d, B:18:0x0077, B:21:0x00b6, B:22:0x00da, B:24:0x00f5, B:25:0x0139, B:74:0x02cc, B:76:0x0327, B:77:0x032e, B:79:0x039f, B:81:0x03a5, B:83:0x03a9, B:87:0x03eb, B:88:0x03b4, B:90:0x03c4, B:92:0x03cc, B:95:0x03f0, B:97:0x03f7, B:99:0x0403, B:100:0x0408, B:102:0x0412, B:104:0x0421), top: B:2:0x002d }] */
    /* JADX WARN: Removed duplicated region for block: B:108:0x041d  */
    /* JADX WARN: Removed duplicated region for block: B:112:0x0255 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:134:0x0137  */
    /* JADX WARN: Removed duplicated region for block: B:135:0x00d6  */
    /* JADX WARN: Removed duplicated region for block: B:21:0x00b6 A[Catch: Exception -> 0x042a, TRY_ENTER, TryCatch #5 {Exception -> 0x042a, blocks: (B:3:0x002d, B:18:0x0077, B:21:0x00b6, B:22:0x00da, B:24:0x00f5, B:25:0x0139, B:74:0x02cc, B:76:0x0327, B:77:0x032e, B:79:0x039f, B:81:0x03a5, B:83:0x03a9, B:87:0x03eb, B:88:0x03b4, B:90:0x03c4, B:92:0x03cc, B:95:0x03f0, B:97:0x03f7, B:99:0x0403, B:100:0x0408, B:102:0x0412, B:104:0x0421), top: B:2:0x002d }] */
    /* JADX WARN: Removed duplicated region for block: B:24:0x00f5 A[Catch: Exception -> 0x042a, TryCatch #5 {Exception -> 0x042a, blocks: (B:3:0x002d, B:18:0x0077, B:21:0x00b6, B:22:0x00da, B:24:0x00f5, B:25:0x0139, B:74:0x02cc, B:76:0x0327, B:77:0x032e, B:79:0x039f, B:81:0x03a5, B:83:0x03a9, B:87:0x03eb, B:88:0x03b4, B:90:0x03c4, B:92:0x03cc, B:95:0x03f0, B:97:0x03f7, B:99:0x0403, B:100:0x0408, B:102:0x0412, B:104:0x0421), top: B:2:0x002d }] */
    /* JADX WARN: Removed duplicated region for block: B:32:0x0194 A[Catch: all -> 0x01a5, TRY_LEAVE, TryCatch #3 {all -> 0x01a5, blocks: (B:30:0x0166, B:32:0x0194), top: B:29:0x0166 }] */
    /* JADX WARN: Removed duplicated region for block: B:37:0x01b2 A[Catch: all -> 0x024a, TryCatch #6 {all -> 0x024a, blocks: (B:35:0x01a5, B:37:0x01b2, B:39:0x01ba, B:42:0x01c1), top: B:34:0x01a5 }] */
    /* JADX WARN: Removed duplicated region for block: B:57:0x0252  */
    /* JADX WARN: Removed duplicated region for block: B:63:0x027a A[Catch: all -> 0x02cc, TryCatch #7 {all -> 0x02cc, blocks: (B:61:0x0270, B:63:0x027a, B:65:0x0289, B:66:0x0292, B:68:0x029f, B:71:0x02c9), top: B:60:0x0270 }] */
    /* JADX WARN: Removed duplicated region for block: B:68:0x029f A[Catch: all -> 0x02cc, TryCatch #7 {all -> 0x02cc, blocks: (B:61:0x0270, B:63:0x027a, B:65:0x0289, B:66:0x0292, B:68:0x029f, B:71:0x02c9), top: B:60:0x0270 }] */
    /* JADX WARN: Removed duplicated region for block: B:76:0x0327 A[Catch: Exception -> 0x042a, TryCatch #5 {Exception -> 0x042a, blocks: (B:3:0x002d, B:18:0x0077, B:21:0x00b6, B:22:0x00da, B:24:0x00f5, B:25:0x0139, B:74:0x02cc, B:76:0x0327, B:77:0x032e, B:79:0x039f, B:81:0x03a5, B:83:0x03a9, B:87:0x03eb, B:88:0x03b4, B:90:0x03c4, B:92:0x03cc, B:95:0x03f0, B:97:0x03f7, B:99:0x0403, B:100:0x0408, B:102:0x0412, B:104:0x0421), top: B:2:0x002d }] */
    /* JADX WARN: Removed duplicated region for block: B:79:0x039f A[Catch: Exception -> 0x042a, TryCatch #5 {Exception -> 0x042a, blocks: (B:3:0x002d, B:18:0x0077, B:21:0x00b6, B:22:0x00da, B:24:0x00f5, B:25:0x0139, B:74:0x02cc, B:76:0x0327, B:77:0x032e, B:79:0x039f, B:81:0x03a5, B:83:0x03a9, B:87:0x03eb, B:88:0x03b4, B:90:0x03c4, B:92:0x03cc, B:95:0x03f0, B:97:0x03f7, B:99:0x0403, B:100:0x0408, B:102:0x0412, B:104:0x0421), top: B:2:0x002d }] */
    /* JADX WARN: Removed duplicated region for block: B:81:0x03a5 A[Catch: Exception -> 0x042a, TryCatch #5 {Exception -> 0x042a, blocks: (B:3:0x002d, B:18:0x0077, B:21:0x00b6, B:22:0x00da, B:24:0x00f5, B:25:0x0139, B:74:0x02cc, B:76:0x0327, B:77:0x032e, B:79:0x039f, B:81:0x03a5, B:83:0x03a9, B:87:0x03eb, B:88:0x03b4, B:90:0x03c4, B:92:0x03cc, B:95:0x03f0, B:97:0x03f7, B:99:0x0403, B:100:0x0408, B:102:0x0412, B:104:0x0421), top: B:2:0x002d }] */
    /* JADX WARN: Removed duplicated region for block: B:97:0x03f7 A[Catch: Exception -> 0x042a, TryCatch #5 {Exception -> 0x042a, blocks: (B:3:0x002d, B:18:0x0077, B:21:0x00b6, B:22:0x00da, B:24:0x00f5, B:25:0x0139, B:74:0x02cc, B:76:0x0327, B:77:0x032e, B:79:0x039f, B:81:0x03a5, B:83:0x03a9, B:87:0x03eb, B:88:0x03b4, B:90:0x03c4, B:92:0x03cc, B:95:0x03f0, B:97:0x03f7, B:99:0x0403, B:100:0x0408, B:102:0x0412, B:104:0x0421), top: B:2:0x002d }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    static org.json.JSONObject base(android.content.Context r34, android.content.SharedPreferences r35, java.lang.String r36, java.io.File r37) {
        /*
            Method dump skipped, instructions count: 1067
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.ns.CrashReporter.base(android.content.Context, android.content.SharedPreferences, java.lang.String, java.io.File):org.json.JSONObject");
    }

    static boolean hasMods(Context context, File file) {
        if (file == null) {
            return false;
        }
        try {
            JSONArray jSONArray = new JSONArray();
            HashSet hashSet = new HashSet(overlayFiles(context));
            for (String str : PC_OPENXRAY) {
                hashSet.add(str);
            }
            hashSet.addAll(harmless(context, "gamedata/"));
            listMods(new File(file, "gamedata"), "gamedata", "", hashSet, jSONArray);
            if (jSONArray.length() == 0) {
                HashSet hashSet2 = new HashSet(overlayFiles(context));
                hashSet2.addAll(harmless(context, "openxray/gamedata/"));
                listMods(new File(GameFiles.ownDir(file), "gamedata"), "openxray/gamedata", "", hashSet2, jSONArray);
            }
            if (jSONArray.length() <= 0) {
                return GameFiles.overlayChanged(context, file);
            }
            return true;
        } catch (Throwable unused) {
            return false;
        }
    }

    private static JSONArray reportMods(Context context, File file) {
        ArrayList arrayList;
        JSONArray jSONArray = new JSONArray();
        listMods(new File(file, "gamedata"), "gamedata", "", null, jSONArray, 5000);
        listMods(new File(GameFiles.ownDir(file), "gamedata"), "openxray/gamedata", "", overlayFiles(context), jSONArray, 5000);
        HashSet hashSet = new HashSet(harmless(context, "gamedata/"));
        hashSet.addAll(overlayFiles(context));
        HashSet hashSet2 = new HashSet(harmless(context, "openxray/gamedata/"));
        ArrayList<String> arrayList2 = new ArrayList();
        ArrayList<String> arrayList3 = new ArrayList();
        for (int i = 0; i < jSONArray.length(); i++) {
            String optString = jSONArray.optString(i);
            int lastIndexOf = optString.lastIndexOf(32);
            String lowerCase = (lastIndexOf > 0 ? optString.substring(0, lastIndexOf) : optString).toLowerCase(Locale.ROOT);
            boolean startsWith = lowerCase.startsWith("openxray/gamedata/");
            String substring = lowerCase.substring(startsWith ? 18 : 9);
            if (!textOnly(substring)) {
                if (!(startsWith ? hashSet2 : hashSet).contains(substring)) {
                    arrayList = arrayList2;
                    arrayList.add(optString);
                }
            }
            arrayList = arrayList3;
            arrayList.add(optString);
        }
        JSONArray jSONArray2 = new JSONArray();
        for (String str : arrayList2) {
            if (jSONArray2.length() < 40) {
                jSONArray2.put(str);
            }
        }
        for (String str2 : arrayList3) {
            if (jSONArray2.length() < 40) {
                jSONArray2.put(str2);
            }
        }
        return jSONArray2;
    }

    private static boolean textOnly(String str) {
        return str.matches("configs?/text/[^/]+/.+\\.xml") || str.equals("configs/localization.ltx") || str.equals("config/localization.ltx") || cosmetic(str);
    }

    private static boolean cosmetic(String str) {
        return str.substring(str.lastIndexOf(47) + 1).startsWith(".git") || str.matches("configs?/ui/.+\\.xml") || str.startsWith("textures/") || str.startsWith("sounds/");
    }

    private static Set<String> harmless(Context context, String str) {
        synchronized (CrashReporter.class) {
            if (harmlessList == null) {
                ArrayList arrayList = new ArrayList();
                try {
                    BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(context.getAssets().open("ns/mods_whitelist.txt"), StandardCharsets.UTF_8));
                    while (true) {
                        try {
                            String readLine = bufferedReader.readLine();
                            if (readLine == null) {
                                break;
                            }
                            if (!readLine.isEmpty()) {
                                arrayList.add(readLine.toLowerCase(Locale.ROOT));
                            }
                        } catch (Throwable th) {
                            try {
                                bufferedReader.close();
                            } catch (Throwable th2) {
                                th.addSuppressed(th2);
                            }
                            throw th;
                        }
                    }
                    bufferedReader.close();
                } catch (IOException unused) {
                }
                harmlessList = arrayList;
            }
        }
        HashSet hashSet = new HashSet();
        for (String str2 : harmlessList) {
            if (str2.startsWith(str)) {
                hashSet.add(str2.substring(str.length()));
            }
        }
        return hashSet;
    }

    private static synchronized Set<String> overlayFiles(Context context) {
        synchronized (CrashReporter.class) {
            Set<String> set = overlay;
            if (set != null) {
                return set;
            }
            HashSet hashSet = new HashSet();
            collectAssets(context.getAssets(), "ns/overlay", "", hashSet);
            overlay = hashSet;
            return hashSet;
        }
    }

    private static void collectAssets(AssetManager assetManager, String str, String str2, Set<String> set) {
        try {
            String[] list = assetManager.list(str);
            if (list != null && list.length != 0) {
                for (String str3 : list) {
                    String str4 = str + "/" + str3;
                    if (!str2.isEmpty()) {
                        str3 = str2 + "/" + str3;
                    }
                    collectAssets(assetManager, str4, str3, set);
                }
                return;
            }
            if (str2.isEmpty()) {
                return;
            }
            set.add(str2.toLowerCase(Locale.ROOT));
        } catch (IOException unused) {
        }
    }

    private static void listMods(File file, String str, String str2, Set<String> set, JSONArray jSONArray) {
        listMods(file, str, str2, set, jSONArray, 40);
    }

    private static void listMods(File file, String str, String str2, Set<String> set, JSONArray jSONArray, int i) {
        String str3;
        String str4;
        Set<String> set2;
        JSONArray jSONArray2;
        int i2;
        File[] listFiles = file.listFiles();
        if (listFiles == null) {
            return;
        }
        int length = listFiles.length;
        int i3 = 0;
        while (i3 < length) {
            File file2 = listFiles[i3];
            if (jSONArray.length() >= i) {
                return;
            }
            if (str2.isEmpty()) {
                str3 = file2.getName();
            } else {
                str3 = str2 + "/" + file2.getName();
            }
            String str5 = str3;
            if (file2.isDirectory()) {
                str4 = str;
                set2 = set;
                jSONArray2 = jSONArray;
                i2 = i;
                listMods(file2, str4, str5, set2, jSONArray2, i2);
            } else {
                str4 = str;
                set2 = set;
                jSONArray2 = jSONArray;
                i2 = i;
                String lowerCase = str5.toLowerCase(Locale.ROOT);
                if ((set2 == null || !set2.contains(lowerCase)) && !textOnly(lowerCase)) {
                    jSONArray2.put(str4 + "/" + str5 + " " + file2.length());
                }
            }
            i3++;
            str = str4;
            set = set2;
            jSONArray = jSONArray2;
            i = i2;
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:54:0x00a0, code lost:
    
        if (r20 < r16) goto L46;
     */
    /* JADX WARN: Removed duplicated region for block: B:23:0x00cc A[LOOP:0: B:15:0x0047->B:23:0x00cc, LOOP_END] */
    /* JADX WARN: Removed duplicated region for block: B:24:0x00cb A[SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:51:0x009a  */
    /* JADX WARN: Removed duplicated region for block: B:57:0x00b4 A[Catch: all -> 0x0111, TryCatch #0 {all -> 0x0111, blocks: (B:14:0x002f, B:15:0x0047, B:17:0x004f, B:19:0x005e, B:43:0x006f, B:45:0x0077, B:67:0x007f, B:71:0x0088, B:57:0x00b4, B:59:0x00be, B:62:0x00a7, B:26:0x00cf, B:30:0x00df, B:31:0x00e5, B:34:0x00f1, B:38:0x00d7), top: B:13:0x002f, outer: #2 }] */
    /* JADX WARN: Removed duplicated region for block: B:61:0x00a5  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    static java.lang.String readPerf(java.io.File r24, int r25) {
        /*
            Method dump skipped, instructions count: 291
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.ns.CrashReporter.readPerf(java.io.File, int):java.lang.String");
    }

    static String readHeadTail(File file, int i, int i2) {
        if (file == null || !file.exists()) {
            return null;
        }
        int i3 = i + i2;
        if (file.length() <= i3) {
            return readLimited(file, i3);
        }
        try {
            FileInputStream fileInputStream = new FileInputStream(file);
            try {
                byte[] bArr = new byte[i];
                int i4 = 0;
                while (i4 < i) {
                    int read = fileInputStream.read(bArr, i4, i - i4);
                    if (read <= 0) {
                        break;
                    }
                    i4 += read;
                }
                String readLimited = readLimited(file, i2);
                String str = new String(bArr, 0, i4, StandardCharsets.UTF_8);
                if (readLimited == null) {
                    readLimited = "";
                }
                String str2 = str + "\n…\n" + readLimited;
                fileInputStream.close();
                return str2;
            } finally {
            }
        } catch (Exception unused) {
            return readLimited(file, i2);
        }
    }

    static String readLimited(File file, int i) {
        String str;
        if (file != null && file.exists()) {
            try {
                FileInputStream fileInputStream = new FileInputStream(file);
                try {
                    if (file.length() <= 0) {
                        byte[] bArr = new byte[i];
                        byte[] bArr2 = new byte[65536];
                        long j = 0;
                        while (true) {
                            int read = fileInputStream.read(bArr2);
                            if (read <= 0) {
                                break;
                            }
                            for (int i2 = 0; i2 < read; i2++) {
                                bArr[(int) ((i2 + j) % i)] = bArr2[i2];
                            }
                            j += read;
                        }
                        if (j == 0) {
                            str = "";
                        } else {
                            long j2 = i;
                            int min = (int) Math.min(j, j2);
                            byte[] bArr3 = new byte[min];
                            long j3 = j - min;
                            for (int i3 = 0; i3 < min; i3++) {
                                bArr3[i3] = bArr[(int) ((i3 + j3) % j2)];
                            }
                            str = new String(bArr3, 0, min, StandardCharsets.UTF_8);
                        }
                    } else {
                        long j4 = i;
                        long max = Math.max(0L, file.length() - j4);
                        if (max > 0) {
                            fileInputStream.skip(max);
                        }
                        int min2 = (int) Math.min(j4, file.length());
                        byte[] bArr4 = new byte[min2];
                        int i4 = 0;
                        while (i4 < min2) {
                            int read2 = fileInputStream.read(bArr4, i4, min2 - i4);
                            if (read2 <= 0) {
                                break;
                            }
                            i4 += read2;
                        }
                        str = new String(bArr4, 0, i4, StandardCharsets.UTF_8);
                    }
                    fileInputStream.close();
                    return str;
                } finally {
                }
            } catch (Exception unused) {
            }
        }
        return null;
    }

    static void send(Context context, final JSONObject jSONObject, final Result result) {
        final Context applicationContext = context.getApplicationContext();
        new Thread(new Runnable() { // from class: ru.stalker.ns.CrashReporter$$ExternalSyntheticLambda2
            @Override // java.lang.Runnable
            public final void run() {
                CrashReporter.lambda$send$0(jSONObject, applicationContext, result);
            }
        }, "report").start();
    }

    static /* synthetic */ void lambda$send$0(JSONObject jSONObject, Context context, Result result) {
        int post = post(jSONObject.toString());
        if (post <= 0) {
            savePending(context, jSONObject.toString());
        }
        if (result != null) {
            result.done(post);
        }
    }

    static void flushPending(Context context) {
        final File[] listFiles = new File(context.getApplicationContext().getDir("files_ns", 0), PREF_CONSENT).listFiles();
        if (listFiles == null || listFiles.length == 0) {
            return;
        }
        new Thread(new Runnable() { // from class: ru.stalker.ns.CrashReporter$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                CrashReporter.lambda$flushPending$1(listFiles);
            }
        }, "report-pending").start();
    }

    static /* synthetic */ void lambda$flushPending$1(File[] fileArr) {
        for (File file : fileArr) {
            String readLimited = readLimited(file, 1048576);
            if (readLimited != null && post(readLimited) <= 0) {
                return;
            }
            file.delete();
        }
    }

    private static void savePending(Context context, String str) {
        try {
            File file = new File(context.getDir("files_ns", 0), PREF_CONSENT);
            file.mkdirs();
            File[] listFiles = file.listFiles();
            if (listFiles != null && listFiles.length >= MAX_PENDING) {
                Arrays.sort(listFiles, new Comparator() { // from class: ru.stalker.ns.CrashReporter$$ExternalSyntheticLambda0
                    @Override // java.util.Comparator
                    public final int compare(Object obj, Object obj2) {
                        int compare;
                        compare = Long.compare(((File) obj).lastModified(), ((File) obj2).lastModified());
                        return compare;
                    }
                });
                for (int i = 0; i <= listFiles.length - MAX_PENDING; i++) {
                    listFiles[i].delete();
                }
            }
            FileOutputStream fileOutputStream = new FileOutputStream(new File(file, System.currentTimeMillis() + ".json"));
            try {
                fileOutputStream.write(str.getBytes(StandardCharsets.UTF_8));
                fileOutputStream.close();
            } finally {
            }
        } catch (Exception unused) {
        }
    }

    private static int post(String str) {
        byte[] bytes = str.getBytes(StandardCharsets.UTF_8);
        if (bytes.length > 16000) {
            try {
                ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream(bytes.length / 6);
                GZIPOutputStream gZIPOutputStream = new GZIPOutputStream(byteArrayOutputStream);
                try {
                    gZIPOutputStream.write(bytes);
                    gZIPOutputStream.close();
                    int post = post(byteArrayOutputStream.toByteArray(), true);
                    if (post != -400) {
                        return Math.max(post, 0);
                    }
                } finally {
                }
            } catch (Exception unused) {
            }
        }
        return Math.max(post(bytes, false), 0);
    }

    private static int post(byte[] bArr, boolean z) {
        HttpURLConnection httpURLConnection = null;
        try {
            httpURLConnection = Channel.open(URL_REPORTS);
            httpURLConnection.setConnectTimeout(15000);
            httpURLConnection.setReadTimeout(20000);
            httpURLConnection.setDoOutput(true);
            httpURLConnection.setRequestMethod("POST");
            httpURLConnection.setRequestProperty("Content-Type", "application/json; charset=utf-8");
            if (z) {
                httpURLConnection.setRequestProperty("Content-Encoding", "gzip");
            }
            httpURLConnection.setRequestProperty("User-Agent", "StalkerMobileLauncher (Android " + Build.VERSION.RELEASE + ")");
            httpURLConnection.setFixedLengthStreamingMode(bArr.length);
            OutputStream outputStream = httpURLConnection.getOutputStream();
            try {
                outputStream.write(bArr);
                if (outputStream != null) {
                    outputStream.close();
                }
                int responseCode = httpURLConnection.getResponseCode();
                if (responseCode == 400) {
                    if (httpURLConnection != null) {
                        httpURLConnection.disconnect();
                    }
                    return -400;
                }
                if (responseCode != 200) {
                    if (httpURLConnection != null) {
                        httpURLConnection.disconnect();
                    }
                    return 0;
                }
                StringBuilder sb = new StringBuilder();
                BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(httpURLConnection.getInputStream(), StandardCharsets.UTF_8));
                while (true) {
                    try {
                        String readLine = bufferedReader.readLine();
                        if (readLine == null) {
                            break;
                        }
                        sb.append(readLine);
                    } finally {
                    }
                }
                bufferedReader.close();
                int optInt = new JSONObject(sb.toString()).optInt("id", 0);
                if (httpURLConnection != null) {
                    httpURLConnection.disconnect();
                }
                return optInt;
            } finally {
            }
        } catch (Exception unused) {
            if (httpURLConnection != null) {
                httpURLConnection.disconnect();
            }
            return 0;
        } catch (Throwable th) {
            if (httpURLConnection != null) {
                httpURLConnection.disconnect();
            }
            throw th;
        }
    }
}
