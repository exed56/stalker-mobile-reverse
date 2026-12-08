package ru.stalker.hub;

import android.app.Application;
import android.content.Context;
import android.content.SharedPreferences;
import android.os.Build;
import android.util.Log;
import java.io.FileInputStream;
import java.nio.charset.StandardCharsets;
import ru.stalker.soc.HubLinks;

/* loaded from: classes.dex */
public class App extends Application {
    private static Context ctx;

    @Override // android.app.Application
    public void onCreate() {
        super.onCreate();
        ctx = getApplicationContext();
        String processName = processName();
        if ((getPackageName() + ":game_gamma").equals(processName)) {
            return;
        }
        Channel.init(this);
        ru.stalker.soc.Channel.init(this);
        ru.stalker.cop.Channel.init(this);
        ru.stalker.cs.Channel.init(this);
        ru.stalker.anomaly.Channel.init(this);
        ru.stalker.ns.Channel.init(this);
        if (getPackageName().equals(processName)) {
            HubLinks.installCrashHandler(this);
            try {
                P2p.init(this);
            } catch (Throwable th) {
                Log.w("StalkerP2p", "init: " + String.valueOf(th));
            }
        }
    }

    private static String processName() {
        if (Build.VERSION.SDK_INT >= 28) {
            return Application.getProcessName();
        }
        try {
            FileInputStream fileInputStream = new FileInputStream("/proc/self/cmdline");
            try {
                byte[] bArr = new byte[256];
                int read = fileInputStream.read(bArr);
                int i = 0;
                while (i < Math.max(read, 0) && bArr[i] != 0) {
                    i++;
                }
                String str = new String(bArr, 0, i, StandardCharsets.UTF_8);
                fileInputStream.close();
                return str;
            } finally {
            }
        } catch (Exception unused) {
            return "";
        }
    }

    public static SharedPreferences common() {
        return ctx.getSharedPreferences("launcher", 4);
    }
}
