package ru.stalker.anomaly;

import android.content.ContentProvider;
import android.content.ContentValues;
import android.content.Context;
import android.content.SharedPreferences;
import android.database.Cursor;
import android.net.Uri;
import android.os.Binder;
import android.os.Bundle;
import android.os.Process;
import java.io.File;
import java.nio.file.Files;
import java.util.Collection;
import java.util.Map;
import java.util.Set;
import org.json.JSONArray;
import org.json.JSONObject;

/* loaded from: classes.dex */
public class SettingsExport extends ContentProvider {
    private static final long MAX_FILE = 614400;
    private static final long MAX_TOTAL = 819200;

    @Override // android.content.ContentProvider
    public int delete(Uri uri, String str, String[] strArr) {
        return 0;
    }

    @Override // android.content.ContentProvider
    public String getType(Uri uri) {
        return null;
    }

    @Override // android.content.ContentProvider
    public Uri insert(Uri uri, ContentValues contentValues) {
        return null;
    }

    @Override // android.content.ContentProvider
    public boolean onCreate() {
        return true;
    }

    @Override // android.content.ContentProvider
    public Cursor query(Uri uri, String[] strArr, String str, String[] strArr2, String str2) {
        return null;
    }

    @Override // android.content.ContentProvider
    public int update(Uri uri, ContentValues contentValues, String str, String[] strArr) {
        return 0;
    }

    private boolean trusted(Context context) {
        return context.getPackageManager().checkSignatures(Binder.getCallingUid(), Process.myUid()) == 0;
    }

    static JSONObject dump(SharedPreferences sharedPreferences) throws Exception {
        JSONObject jSONObject = new JSONObject();
        for (Map.Entry<String, ?> entry : sharedPreferences.getAll().entrySet()) {
            Object value = entry.getValue();
            JSONObject jSONObject2 = new JSONObject();
            if (value instanceof String) {
                jSONObject2.put("t", "s").put("v", value);
            } else if (value instanceof Boolean) {
                jSONObject2.put("t", "b").put("v", value);
            } else if (value instanceof Integer) {
                jSONObject2.put("t", "i").put("v", value);
            } else if (value instanceof Long) {
                jSONObject2.put("t", "l").put("v", value);
            } else if (value instanceof Float) {
                jSONObject2.put("t", "f").put("v", ((Float) value).floatValue());
            } else if (value instanceof Set) {
                jSONObject2.put("t", "ss").put("v", new JSONArray((Collection) value));
            }
            jSONObject.put(entry.getKey(), jSONObject2);
        }
        return jSONObject;
    }

    @Override // android.content.ContentProvider
    public Bundle call(String str, String str2, Bundle bundle) {
        Context context = getContext();
        if (context != null && trusted(context)) {
            try {
                if ("export".equals(str)) {
                    Bundle bundle2 = new Bundle();
                    bundle2.putString("prefs", dump(context.getSharedPreferences("launcher_anomaly", 4)).toString());
                    bundle2.putString("chat", dump(context.getSharedPreferences("social_chat_anomaly", 0)).toString());
                    Bundle bundle3 = new Bundle();
                    File[] listFiles = context.getDir("files_anomaly", 0).listFiles();
                    if (listFiles != null) {
                        long j = 0;
                        for (File file : listFiles) {
                            String name = file.getName();
                            if (file.isFile() && ((name.endsWith(".txt") || name.equals("ctrl_frame.jpg")) && !name.startsWith("overlay_") && file.length() <= MAX_FILE && file.length() + j <= MAX_TOTAL)) {
                                bundle3.putByteArray(name, Files.readAllBytes(file.toPath()));
                                j += file.length();
                            }
                        }
                    }
                    bundle2.putBundle("files", bundle3);
                    bundle2.putInt("v", 1);
                    return bundle2;
                }
                if ("done".equals(str)) {
                    context.getSharedPreferences("launcher_anomaly", 4).edit().putBoolean("moved_to_unified", true).apply();
                    return new Bundle();
                }
            } catch (Exception unused) {
            }
        }
        return null;
    }
}
