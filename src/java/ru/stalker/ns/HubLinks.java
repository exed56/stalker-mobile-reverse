package ru.stalker.ns;

import android.content.Context;
import android.content.SharedPreferences;
import java.io.File;
import java.io.FileWriter;
import java.io.PrintWriter;
import java.lang.Thread;
import org.json.JSONArray;
import org.json.JSONObject;
import ru.stalker.ns.ShopApi;
import ru.stalker.ns.UpdateChecker;

/* loaded from: classes.dex */
public final class HubLinks {
    public static final String EXTRA_SHOW_UPDATE = "show_update";
    public static final int GOOGLE_HIDDEN = 0;
    public static final int GOOGLE_LINK = 1;
    public static final int GOOGLE_LINKED = 3;
    public static final int GOOGLE_RESTORE = 2;

    private HubLinks() {
    }

    public static String vk(Context context) {
        return RemoteConfig.text(context, "link.vk", "https://vk.ru/club242532755");
    }

    public static String channel(Context context) {
        return RemoteConfig.text(context, "link.channel", "https://t.me/stalker_mobile_official");
    }

    public static String site() {
        return "https://stalker-mobile.ru";
    }

    public static String siteName() {
        return "stalker-mobile.ru";
    }

    public static String downloadUrl(Context context) {
        return RemoteConfig.text(context, "link.download", "https://stalker-mobile.ru/obnovlenie");
    }

    public static String[] update(Context context) {
        UpdateChecker.Info cached = UpdateChecker.cached(context);
        if (UpdateChecker.isNewer(context, cached)) {
            return new String[]{cached.version, cached.changelog == null ? "" : cached.changelog, cached.downloadUrl(), UpdateChecker.installedVersion(context)};
        }
        return null;
    }

    public static void checkUpdates(Context context, final Runnable runnable) {
        UpdateChecker.schedule(context);
        UpdateChecker.checkAsync(context, new UpdateChecker.Result() { // from class: ru.stalker.ns.HubLinks$$ExternalSyntheticLambda2
            @Override // ru.stalker.ns.UpdateChecker.Result
            public final void done(UpdateChecker.Info info) {
                HubLinks.lambda$checkUpdates$0(runnable, info);
            }
        });
    }

    static /* synthetic */ void lambda$checkUpdates$0(Runnable runnable, UpdateChecker.Info info) {
        if (runnable != null) {
            runnable.run();
        }
    }

    public static void cancelUpdateNotice(Context context) {
        UpdateChecker.cancelNotification(context);
    }

    public static boolean downloadUpdate(Context context) {
        UpdateChecker.Info cached = UpdateChecker.cached(context);
        return cached != null && UpdateChecker.downloadApk(context, cached);
    }

    public static void installCrashHandler(Context context) {
        final File file = new File(context.getDir("files_ns", 0), "launcher_crash.txt");
        final Thread.UncaughtExceptionHandler defaultUncaughtExceptionHandler = Thread.getDefaultUncaughtExceptionHandler();
        Thread.setDefaultUncaughtExceptionHandler(new Thread.UncaughtExceptionHandler() { // from class: ru.stalker.ns.HubLinks$$ExternalSyntheticLambda1
            @Override // java.lang.Thread.UncaughtExceptionHandler
            public final void uncaughtException(Thread thread, Throwable th) {
                HubLinks.lambda$installCrashHandler$1(file, defaultUncaughtExceptionHandler, thread, th);
            }
        });
    }

    static /* synthetic */ void lambda$installCrashHandler$1(File file, Thread.UncaughtExceptionHandler uncaughtExceptionHandler, Thread thread, Throwable th) {
        try {
            PrintWriter printWriter = new PrintWriter(new FileWriter(file, false));
            try {
                printWriter.println("*** Java exception in thread \"" + thread.getName() + "\" (лаунчер) ***");
                th.printStackTrace(printWriter);
                printWriter.close();
            } finally {
            }
        } catch (Throwable unused) {
        }
        if (uncaughtExceptionHandler != null) {
            uncaughtExceptionHandler.uncaughtException(thread, th);
        }
    }

    public static void sendCrash(Context context) {
        final Context applicationContext = context.getApplicationContext();
        final File file = new File(applicationContext.getDir("files_ns", 0), "launcher_crash.txt");
        if (file.exists()) {
            new Thread(new Runnable() { // from class: ru.stalker.ns.HubLinks$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    HubLinks.lambda$sendCrash$2(file, applicationContext);
                }
            }, "launcher-crash").start();
        }
    }

    static /* synthetic */ void lambda$sendCrash$2(File file, Context context) {
        String readLimited = CrashReporter.readLimited(file, 65536);
        file.delete();
        SharedPreferences sharedPreferences = context.getSharedPreferences("launcher_ns", 4);
        if (readLimited == null || readLimited.isEmpty() || !CrashReporter.allowed(sharedPreferences)) {
            return;
        }
        JSONObject base = CrashReporter.base(context, sharedPreferences, "crash", null);
        try {
            base.put("crash", readLimited);
            base.put("activity", "лаунчер");
        } catch (Exception unused) {
        }
        CrashReporter.send(context, base, null);
    }

    public static void refresh(Context context) {
        RemoteConfig.refreshAsync(context, null);
    }

    public static Object[] google(Context context) {
        try {
            ShopApi.Reply reply = SocialApi.get("me?id=" + SocialApi.id(context));
            if (reply.code == 404) {
                return new Object[]{Integer.valueOf(reply.body.optBoolean("gon") ? 2 : 0), null};
            }
            if (!reply.ok()) {
                return null;
            }
            JSONObject optJSONObject = reply.body.optJSONObject("google");
            if (optJSONObject != null && optJSONObject.optBoolean("on")) {
                return new Object[]{Integer.valueOf(optJSONObject.optBoolean("linked") ? 3 : 1), optJSONObject.isNull("email") ? null : optJSONObject.optString("email")};
            }
            return new Object[]{0, null};
        } catch (Exception unused) {
            return null;
        }
    }

    public static JSONArray helpCalls(Context context) {
        try {
            ShopApi.Reply reply = SocialApi.get("help?me=" + SocialApi.id(context) + "&g=all");
            JSONArray optJSONArray = (reply == null || !reply.ok()) ? null : reply.body.optJSONArray("calls");
            return optJSONArray == null ? new JSONArray() : optJSONArray;
        } catch (Exception unused) {
            return new JSONArray();
        }
    }

    public static void helpSkip(Context context, int i) {
        try {
            SocialApi.post("help", SocialApi.body("action", "skip", "help", Integer.valueOf(i)));
        } catch (Exception unused) {
        }
    }
}
