package ru.stalker.hub;

import android.content.Context;
import android.content.pm.PackageManager;
import android.net.Uri;
import android.os.Bundle;
import java.io.File;
import java.io.FileOutputStream;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashSet;
import java.util.List;
import java.util.Set;
import org.json.JSONObject;

/* loaded from: classes.dex */
final class SettingsImport {
    static final String[][] GAMES = {new String[]{"cop", "«Зов Припяти»"}, new String[]{"cs", "«Чистое небо»"}, new String[]{"anomaly", "Anomaly"}};
    private static final Set<String> COMMON = new HashSet(Arrays.asList("install_id", "social_profile", "reports", "notif_asked", "storage_asked", "cloner_ok"));

    private SettingsImport() {
    }

    private static boolean skip(String str) {
        return str.startsWith("upd_") || str.equals("moved_to_unified") || str.equals("moved_notice_shown");
    }

    static boolean pending(Context context) {
        for (String[] strArr : GAMES) {
            if (!App.common().getBoolean("imported_" + strArr[0], false) && installed(context, strArr[0])) {
                return true;
            }
        }
        return false;
    }

    private static boolean installed(Context context, String str) {
        try {
            context.getPackageManager().getPackageInfo("ru.stalker." + str, 0);
            return true;
        } catch (PackageManager.NameNotFoundException unused) {
            return false;
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r6v0 */
    /* JADX WARN: Type inference failed for: r6v1, types: [boolean, int] */
    /* JADX WARN: Type inference failed for: r6v2 */
    static List<String> run(Context context) {
        Bundle bundle;
        ArrayList arrayList = new ArrayList();
        String[][] strArr = GAMES;
        int length = strArr.length;
        ?? r6 = 0;
        int i = 0;
        while (i < length) {
            String[] strArr2 = strArr[i];
            String str = strArr2[r6];
            if (!App.common().getBoolean("imported_" + str, r6) && installed(context, str)) {
                Uri parse = Uri.parse("content://ru.stalker." + str + ".settings");
                try {
                    bundle = context.getContentResolver().call(parse, "export", (String) null, (Bundle) null);
                } catch (Exception unused) {
                    bundle = null;
                }
                if (bundle == null) {
                    continue;
                } else {
                    try {
                        load(context.getSharedPreferences("launcher_" + str, 4), App.common(), new JSONObject(bundle.getString("prefs", "{}")));
                        load(context.getSharedPreferences("social_chat_" + str, r6), null, new JSONObject(bundle.getString("chat", "{}")));
                        Bundle bundle2 = bundle.getBundle("files");
                        if (bundle2 != null) {
                            File dir = context.getDir("files_" + str, r6);
                            for (String str2 : bundle2.keySet()) {
                                File file = new File(dir, str2);
                                byte[] byteArray = bundle2.getByteArray(str2);
                                if (!file.exists() && byteArray != null) {
                                    String[] strArr3 = strArr2;
                                    if (!str2.contains("/") && !str2.contains("..")) {
                                        FileOutputStream fileOutputStream = new FileOutputStream(file);
                                        try {
                                            fileOutputStream.write(byteArray);
                                            fileOutputStream.close();
                                        } finally {
                                        }
                                    }
                                    strArr2 = strArr3;
                                }
                            }
                        }
                        String[] strArr4 = strArr2;
                        App.common().edit().putBoolean("imported_" + str, true).apply();
                        arrayList.add(strArr4[1]);
                        context.getContentResolver().call(parse, "done", (String) null, (Bundle) null);
                    } catch (Exception unused2) {
                        continue;
                    }
                }
            }
            i++;
            r6 = 0;
        }
        return arrayList;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code restructure failed: missing block: B:65:0x008c, code lost:
    
        if (r8.equals("f") == false) goto L29;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private static void load(android.content.SharedPreferences r11, android.content.SharedPreferences r12, org.json.JSONObject r13) throws java.lang.Exception {
        /*
            Method dump skipped, instructions count: 288
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.hub.SettingsImport.load(android.content.SharedPreferences, android.content.SharedPreferences, org.json.JSONObject):void");
    }
}
