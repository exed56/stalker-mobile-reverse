package ru.stalker.anomaly;

import android.accounts.Account;
import android.accounts.AccountManager;
import android.accounts.AccountManagerCallback;
import android.accounts.AccountManagerFuture;
import android.accounts.OperationCanceledException;
import android.app.Activity;
import android.app.Fragment;
import android.content.Intent;
import android.credentials.GetCredentialException;
import android.credentials.GetCredentialResponse;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.OutcomeReceiver;
import android.util.Base64;
import android.util.Log;
import java.nio.charset.StandardCharsets;
import org.json.JSONObject;
import ru.stalker.anomaly.GoogleAuth;
import ru.stalker.anomaly.ShopApi;

/* loaded from: classes.dex */
final class GoogleAuth {
    private static final String P = "com.google.android.libraries.identity.googleid.";
    private static final String TYPE = "com.google.android.libraries.identity.googleid.TYPE_GOOGLE_ID_TOKEN_CREDENTIAL";
    private static final Handler UI = new Handler(Looper.getMainLooper());
    static final String WEB_CLIENT_ID = "7492181655-r5s8cm0sem800vlq5u3e25id2r0qrlj5.apps.googleusercontent.com";
    private static volatile boolean accountsOk;
    private static volatile String waiting;

    interface Done {
        void done(String str, String str2, String str3, String str4);
    }

    private GoogleAuth() {
    }

    static void start(final Activity activity, final String str, final Done done) {
        new Thread(new Runnable() { // from class: ru.stalker.anomaly.GoogleAuth$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                GoogleAuth.lambda$start$1(str, done, activity);
            }
        }, "google-begin").start();
    }

    static /* synthetic */ void lambda$start$1(String str, final Done done, final Activity activity) {
        final ShopApi.Reply reply;
        try {
            reply = SocialApi.post("google/begin", SocialApi.body("mode", str));
        } catch (Exception unused) {
            reply = null;
        }
        UI.post(new Runnable() { // from class: ru.stalker.anomaly.GoogleAuth$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                GoogleAuth.lambda$start$0(ShopApi.Reply.this, done, activity);
            }
        });
    }

    static /* synthetic */ void lambda$start$0(ShopApi.Reply reply, Done done, Activity activity) {
        if (reply == null) {
            done.done("error", null, null, "Нет связи с сервером");
            return;
        }
        if (!reply.ok()) {
            done.done("error", null, null, SocialApi.error(reply));
            return;
        }
        String optString = reply.body.optString("token");
        String optString2 = reply.body.optString("url");
        accountsOk = reply.body.optBoolean("acct", false);
        if (activity.isFinishing() || activity.isDestroyed()) {
            done.done("cancel", null, null, null);
        } else if (Build.VERSION.SDK_INT >= 34) {
            inApp(activity, optString, optString2, done, false, false);
        } else {
            accounts(activity, optString, optString2, done);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Removed duplicated region for block: B:32:0x00b3  */
    /* JADX WARN: Removed duplicated region for block: B:34:0x00b7  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static void inApp(android.app.Activity r8, java.lang.String r9, java.lang.String r10, ru.stalker.anomaly.GoogleAuth.Done r11, boolean r12, boolean r13) {
        /*
            java.lang.String r0 = "credential"
            java.lang.Object r0 = r8.getSystemService(r0)
            android.credentials.CredentialManager r0 = (android.credentials.CredentialManager) r0
            if (r0 != 0) goto Le
            accounts(r8, r9, r10, r11)
            return
        Le:
            android.os.Bundle r1 = new android.os.Bundle
            r1.<init>()
            java.lang.String r2 = "7492181655-r5s8cm0sem800vlq5u3e25id2r0qrlj5.apps.googleusercontent.com"
            r3 = 0
            if (r13 != 0) goto L2d
            java.lang.String r4 = "com.google.android.libraries.identity.googleid.siwg.BUNDLE_KEY_SERVER_CLIENT_ID"
            r1.putString(r4, r2)
            java.lang.String r4 = "com.google.android.libraries.identity.googleid.siwg.BUNDLE_KEY_NONCE"
            r1.putString(r4, r9)
            java.lang.String r4 = "com.google.android.libraries.identity.googleid.siwg.BUNDLE_KEY_HOSTED_DOMAIN_FILTER"
            r5 = 0
            r1.putString(r4, r5)
            java.lang.String r4 = "com.google.android.libraries.identity.googleid.siwg.BUNDLE_KEY_AUTO_SELECT_ENABLED"
            r1.putBoolean(r4, r3)
        L2d:
            if (r13 == 0) goto L32
            java.lang.String r4 = "TYPE_GOOGLE_ID_TOKEN_CREDENTIAL"
            goto L34
        L32:
            java.lang.String r4 = "TYPE_GOOGLE_ID_TOKEN_SIWG_CREDENTIAL"
        L34:
            java.lang.String r5 = "com.google.android.libraries.identity.googleid."
            java.lang.String r4 = r5.concat(r4)
            java.lang.String r5 = "com.google.android.libraries.identity.googleid.BUNDLE_KEY_GOOGLE_ID_TOKEN_SUBTYPE"
            r1.putString(r5, r4)
            java.lang.String r4 = "com.google.android.libraries.identity.googleid.BUNDLE_KEY_SERVER_CLIENT_ID"
            r1.putString(r4, r2)
            java.lang.String r2 = "com.google.android.libraries.identity.googleid.BUNDLE_KEY_NONCE"
            r1.putString(r2, r9)
            java.lang.String r2 = "com.google.android.libraries.identity.googleid.BUNDLE_KEY_FILTER_BY_AUTHORIZED_ACCOUNTS"
            r1.putBoolean(r2, r3)
            java.lang.String r2 = "com.google.android.libraries.identity.googleid.BUNDLE_KEY_REQUEST_VERIFIED_PHONE_NUMBER"
            r1.putBoolean(r2, r3)
            java.lang.String r2 = "com.google.android.libraries.identity.googleid.BUNDLE_KEY_AUTO_SELECT_ENABLED"
            r1.putBoolean(r2, r3)
            java.lang.String r2 = "androidx.credentials.BUNDLE_KEY_IS_AUTO_SELECT_ALLOWED"
            r1.putBoolean(r2, r3)
            android.credentials.CredentialOption$Builder r2 = new android.credentials.CredentialOption$Builder     // Catch: java.lang.Throwable -> Lbc
            java.lang.String r3 = "com.google.android.libraries.identity.googleid.TYPE_GOOGLE_ID_TOKEN_CREDENTIAL"
            r2.<init>(r3, r1, r1)     // Catch: java.lang.Throwable -> Lbc
            r1 = 1
            android.credentials.CredentialOption$Builder r1 = r2.setIsSystemProviderRequired(r1)     // Catch: java.lang.Throwable -> Lbc
            android.credentials.CredentialOption r1 = r1.build()     // Catch: java.lang.Throwable -> Lbc
            android.credentials.GetCredentialRequest$Builder r2 = new android.credentials.GetCredentialRequest$Builder     // Catch: java.lang.Throwable -> Lbc
            android.os.Bundle r3 = new android.os.Bundle     // Catch: java.lang.Throwable -> Lbc
            r3.<init>()     // Catch: java.lang.Throwable -> Lbc
            r2.<init>(r3)     // Catch: java.lang.Throwable -> Lbc
            android.credentials.GetCredentialRequest$Builder r1 = r2.addCredentialOption(r1)     // Catch: java.lang.Throwable -> Lbc
            android.credentials.GetCredentialRequest r1 = r1.build()     // Catch: java.lang.Throwable -> Lbc
            r5 = r11
            android.os.CancellationSignal r11 = new android.os.CancellationSignal     // Catch: java.lang.Throwable -> La3
            r11.<init>()     // Catch: java.lang.Throwable -> La3
            r6 = r12
            java.util.concurrent.Executor r12 = r8.getMainExecutor()     // Catch: java.lang.Throwable -> L9e
            r2 = r8
            r3 = r9
            r4 = r10
            r7 = r13
            android.os.OutcomeReceiver r13 = credentialReply(r2, r3, r4, r5, r6, r7)     // Catch: java.lang.Throwable -> L9c
            r8 = r0
            r10 = r1
            r9 = r2
            r8.getCredential(r9, r10, r11, r12, r13)     // Catch: java.lang.Throwable -> L99
            return
        L99:
            r0 = move-exception
            r2 = r9
            goto La9
        L9c:
            r0 = move-exception
            goto La9
        L9e:
            r0 = move-exception
            r2 = r8
            r3 = r9
            r4 = r10
            goto La8
        La3:
            r0 = move-exception
            r2 = r8
            r3 = r9
            r4 = r10
            r6 = r12
        La8:
            r7 = r13
        La9:
            r8 = r0
            java.lang.String r9 = "StalkerGoogle"
            java.lang.String r10 = "системное окно не открылось"
            android.util.Log.w(r9, r10, r8)
            if (r7 == 0) goto Lb7
            accounts(r2, r3, r4, r5)
            goto Lbb
        Lb7:
            r7 = 1
            inApp(r2, r3, r4, r5, r6, r7)
        Lbb:
            return
        Lbc:
            r2 = r8
            r3 = r9
            r4 = r10
            r5 = r11
            accounts(r2, r3, r4, r5)
            return
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.anomaly.GoogleAuth.inApp(android.app.Activity, java.lang.String, java.lang.String, ru.stalker.anomaly.GoogleAuth$Done, boolean, boolean):void");
    }

    private static OutcomeReceiver<GetCredentialResponse, GetCredentialException> credentialReply(final Activity activity, final String str, final String str2, final Done done, final boolean z, final boolean z2) {
        return new OutcomeReceiver<GetCredentialResponse, GetCredentialException>() { // from class: ru.stalker.anomaly.GoogleAuth.1
            @Override // android.os.OutcomeReceiver
            public void onResult(GetCredentialResponse getCredentialResponse) {
                Bundle data = getCredentialResponse.getCredential().getData();
                String string = data == null ? null : data.getString("com.google.android.libraries.identity.googleid.BUNDLE_KEY_ID_TOKEN");
                if (string == null || string.isEmpty()) {
                    Done.this.done("error", null, null, "Гугл не вернул вход");
                } else {
                    GoogleAuth.sendToken(str, string, Done.this);
                }
            }

            @Override // android.os.OutcomeReceiver
            public void onError(GetCredentialException getCredentialException) {
                String valueOf = String.valueOf(getCredentialException.getType());
                Log.w("StalkerGoogle", "системное окно: " + valueOf + " " + getCredentialException.getMessage());
                if (valueOf.endsWith("TYPE_USER_CANCELED") || valueOf.endsWith("TYPE_INTERRUPTED")) {
                    Done.this.done("cancel", null, null, null);
                    return;
                }
                if (valueOf.endsWith("TYPE_NO_CREDENTIAL") && !z) {
                    GoogleAuth.addAccount(activity, str, str2, Done.this, z2);
                } else if (z2) {
                    GoogleAuth.accounts(activity, str, str2, Done.this);
                } else {
                    GoogleAuth.inApp(activity, str, str2, Done.this, z, true);
                }
            }
        };
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void addAccount(Activity activity, final String str, final String str2, final Done done, final boolean z) {
        final Activity activity2;
        String str3;
        String str4;
        Done done2;
        try {
            AccountManager accountManager = AccountManager.get(activity);
            activity2 = activity;
            try {
                AccountManagerCallback<Bundle> accountManagerCallback = new AccountManagerCallback() { // from class: ru.stalker.anomaly.GoogleAuth$$ExternalSyntheticLambda2
                    @Override // android.accounts.AccountManagerCallback
                    public final void run(AccountManagerFuture accountManagerFuture) {
                        GoogleAuth.lambda$addAccount$2(activity2, str, str2, done, z, accountManagerFuture);
                    }
                };
                str3 = str;
                str4 = str2;
                done2 = done;
                try {
                    try {
                        accountManager.addAccount("com.google", null, null, null, activity2, accountManagerCallback, UI);
                    } catch (Exception unused) {
                        activity2 = activity2;
                        accounts(activity2, str3, str4, done2);
                    }
                } catch (Exception unused2) {
                }
            } catch (Exception unused3) {
                str3 = str;
                str4 = str2;
                done2 = done;
            }
        } catch (Exception unused4) {
            activity2 = activity;
            str3 = str;
            str4 = str2;
            done2 = done;
        }
    }

    static /* synthetic */ void lambda$addAccount$2(Activity activity, String str, String str2, Done done, boolean z, AccountManagerFuture accountManagerFuture) {
        try {
            if (accountManagerFuture.getResult() != null) {
                inApp(activity, str, str2, done, true, z);
                return;
            }
        } catch (Exception unused) {
        }
        done.done("cancel", null, null, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void accounts(final Activity activity, final String str, final String str2, final Done done) {
        if (activity.isFinishing() || activity.isDestroyed()) {
            done.done("cancel", null, null, null);
            return;
        }
        if (!accountsOk) {
            tab(activity, str, str2, done);
            return;
        }
        try {
            Picker.start(activity, AccountManager.newChooseAccountIntent(null, null, new String[]{"com.google"}, null, null, null, null), new Picker.Result() { // from class: ru.stalker.anomaly.GoogleAuth$$ExternalSyntheticLambda5
                @Override // ru.stalker.anomaly.GoogleAuth.Picker.Result
                public final void done(int i, Intent intent) {
                    GoogleAuth.lambda$accounts$3(GoogleAuth.Done.this, activity, str, str2, i, intent);
                }
            });
        } catch (Throwable unused) {
            tab(activity, str, str2, done);
        }
    }

    static /* synthetic */ void lambda$accounts$3(Done done, Activity activity, String str, String str2, int i, Intent intent) {
        String stringExtra = intent == null ? null : intent.getStringExtra("authAccount");
        if (i != -1 || stringExtra == null) {
            done.done("cancel", null, null, null);
            return;
        }
        String stringExtra2 = intent.getStringExtra("accountType");
        if (stringExtra2 == null) {
            stringExtra2 = "com.google";
        }
        accountToken(activity, new Account(stringExtra, stringExtra2), str, str2, done, false);
    }

    private static void accountToken(Activity activity, final Account account, final String str, final String str2, final Done done, final boolean z) {
        final Activity activity2;
        String str3;
        String str4;
        Done done2;
        AccountManagerCallback<Bundle> accountManagerCallback;
        final AccountManager accountManager = AccountManager.get(activity);
        try {
            activity2 = activity;
            try {
                accountManagerCallback = new AccountManagerCallback() { // from class: ru.stalker.anomaly.GoogleAuth$$ExternalSyntheticLambda3
                    @Override // android.accounts.AccountManagerCallback
                    public final void run(AccountManagerFuture accountManagerFuture) {
                        GoogleAuth.lambda$accountToken$4(GoogleAuth.Done.this, activity2, str, str2, z, accountManager, account, accountManagerFuture);
                    }
                };
                done2 = done;
                str3 = str;
                str4 = str2;
            } catch (Exception unused) {
                done2 = done;
                str3 = str;
                str4 = str2;
            }
        } catch (Exception unused2) {
            activity2 = activity;
            str3 = str;
            str4 = str2;
            done2 = done;
        }
        try {
            accountManager.getAuthToken(account, "audience:server:client_id:7492181655-r5s8cm0sem800vlq5u3e25id2r0qrlj5.apps.googleusercontent.com", (Bundle) null, activity2, accountManagerCallback, UI);
        } catch (Exception unused3) {
            activity2 = activity2;
            tab(activity2, str3, str4, done2);
        }
    }

    static /* synthetic */ void lambda$accountToken$4(Done done, Activity activity, String str, String str2, boolean z, AccountManager accountManager, Account account, AccountManagerFuture accountManagerFuture) {
        String str3 = null;
        try {
            Bundle bundle = (Bundle) accountManagerFuture.getResult();
            if (bundle != null) {
                str3 = bundle.getString("authtoken");
            }
        } catch (OperationCanceledException unused) {
            done.done("cancel", null, null, null);
            return;
        } catch (Exception e) {
            Log.w("StalkerGoogle", "токен аккаунта не выдан", e);
        }
        if (str3 == null || str3.isEmpty()) {
            tab(activity, str, str2, done);
        } else if (!z && issuedAgoSec(str3) > 300) {
            accountManager.invalidateAuthToken(account.type, str3);
            accountToken(activity, account, str, str2, done, true);
        } else {
            sendToken(str, str3, done);
        }
    }

    private static long issuedAgoSec(String str) {
        try {
            return (System.currentTimeMillis() / 1000) - new JSONObject(new String(Base64.decode(str.split("\\.")[1], 11), StandardCharsets.UTF_8)).getLong("iat");
        } catch (Exception unused) {
            return Long.MAX_VALUE;
        }
    }

    public static final class Picker extends Fragment {
        private Intent intent;
        private Result result;

        interface Result {
            void done(int i, Intent intent);
        }

        static void start(Activity activity, Intent intent, Result result) {
            Picker picker = new Picker();
            picker.intent = intent;
            picker.result = result;
            activity.getFragmentManager().beginTransaction().add(picker, "google-pick").commitAllowingStateLoss();
        }

        @Override // android.app.Fragment
        public void onCreate(Bundle bundle) {
            super.onCreate(bundle);
            Intent intent = this.intent;
            if (intent == null || bundle != null) {
                remove();
                return;
            }
            try {
                startActivityForResult(intent, 7311);
            } catch (Exception unused) {
                Result result = this.result;
                this.result = null;
                remove();
                if (result != null) {
                    result.done(0, null);
                }
            }
        }

        @Override // android.app.Fragment
        public void onActivityResult(int i, int i2, Intent intent) {
            Result result = this.result;
            this.result = null;
            remove();
            if (result != null) {
                result.done(i2, intent);
            }
        }

        private void remove() {
            try {
                getFragmentManager().beginTransaction().remove(this).commitAllowingStateLoss();
            } catch (Exception unused) {
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void sendToken(final String str, final String str2, final Done done) {
        new Thread(new Runnable() { // from class: ru.stalker.anomaly.GoogleAuth$$ExternalSyntheticLambda6
            @Override // java.lang.Runnable
            public final void run() {
                GoogleAuth.lambda$sendToken$6(str, str2, done);
            }
        }, "google-token").start();
    }

    static /* synthetic */ void lambda$sendToken$6(String str, String str2, final Done done) {
        final ShopApi.Reply reply;
        try {
            JSONObject jSONObject = new JSONObject();
            jSONObject.put("t", str);
            jSONObject.put("idToken", str2);
            reply = SocialApi.post("google/idtoken", jSONObject);
        } catch (Exception unused) {
            reply = null;
        }
        UI.post(new Runnable() { // from class: ru.stalker.anomaly.GoogleAuth$$ExternalSyntheticLambda7
            @Override // java.lang.Runnable
            public final void run() {
                GoogleAuth.lambda$sendToken$5(ShopApi.Reply.this, done);
            }
        });
    }

    static /* synthetic */ void lambda$sendToken$5(ShopApi.Reply reply, Done done) {
        if (reply == null) {
            done.done("error", null, null, "Нет связи с сервером");
        } else if (!reply.ok()) {
            done.done("error", null, null, SocialApi.error(reply));
        } else {
            finish(reply.body, done);
        }
    }

    private static void tab(Activity activity, final String str, String str2, final Done done) {
        try {
            Intent intent = new Intent("android.intent.action.VIEW", Uri.parse(str2));
            Bundle bundle = new Bundle();
            bundle.putBinder("android.support.customtabs.extra.SESSION", null);
            intent.putExtras(bundle);
            intent.putExtra("android.support.customtabs.extra.TOOLBAR_COLOR", -16050398);
            intent.putExtra("androidx.browser.customtabs.extra.SHARE_STATE", 2);
            activity.startActivity(intent);
            waiting = str;
            new Thread(new Runnable() { // from class: ru.stalker.anomaly.GoogleAuth$$ExternalSyntheticLambda4
                @Override // java.lang.Runnable
                public final void run() {
                    GoogleAuth.poll(str, done);
                }
            }, "google-wait").start();
        } catch (Exception unused) {
            done.done("error", null, null, "Не найден браузер");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void poll(final String str, final Done done) {
        long currentTimeMillis = System.currentTimeMillis();
        long j = 600000 + currentTimeMillis;
        long j2 = 2500;
        while (str.equals(waiting) && System.currentTimeMillis() < j) {
            try {
                Thread.sleep(j2);
                j2 = System.currentTimeMillis() - currentTimeMillis < 60000 ? 2500L : 6000L;
                final JSONObject jSONObject = null;
                try {
                    ShopApi.Reply reply = SocialApi.get("google/result?t=" + str);
                    if (!reply.ok()) {
                        if (reply.code != 400 && reply.code != 404) {
                            if (reply.code == 429) {
                                j2 = 15000;
                            }
                        }
                        return;
                    }
                    jSONObject = reply.body;
                } catch (Exception unused) {
                }
                if (jSONObject != null) {
                    String optString = jSONObject.optString("status");
                    if (!"wait".equals(optString) && !"confirm".equals(optString)) {
                        UI.post(new Runnable() { // from class: ru.stalker.anomaly.GoogleAuth$$ExternalSyntheticLambda8
                            @Override // java.lang.Runnable
                            public final void run() {
                                GoogleAuth.lambda$poll$8(str, jSONObject, done);
                            }
                        });
                        return;
                    }
                }
            } catch (InterruptedException unused2) {
                return;
            }
        }
        UI.post(new Runnable() { // from class: ru.stalker.anomaly.GoogleAuth$$ExternalSyntheticLambda9
            @Override // java.lang.Runnable
            public final void run() {
                GoogleAuth.lambda$poll$9(str, done);
            }
        });
    }

    static /* synthetic */ void lambda$poll$8(String str, JSONObject jSONObject, Done done) {
        if (str.equals(waiting)) {
            waiting = null;
            finish(jSONObject, done);
        }
    }

    static /* synthetic */ void lambda$poll$9(String str, Done done) {
        if (str.equals(waiting)) {
            waiting = null;
            done.done("error", null, null, "Время входа через Гугл вышло — попробуйте ещё раз");
        }
    }

    private static void finish(JSONObject jSONObject, Done done) {
        String optString = jSONObject.optString("status");
        String optString2 = jSONObject.isNull("email") ? null : jSONObject.optString("email", null);
        String optString3 = jSONObject.isNull("profile") ? null : jSONObject.optString("profile", null);
        if ("expired".equals(optString)) {
            done.done("error", null, null, "Время входа через Гугл вышло — попробуйте ещё раз");
        } else {
            done.done(optString, optString2, optString3, null);
        }
    }

    static String message(String str, String str2) {
        str.hashCode();
        switch (str) {
            case "cancel":
                return null;
            case "linked":
                return "Аккаунт Гугл привязан — профиль сохранён";
            case "restored":
                return "Профиль возвращён";
            case "none":
                return "К этому аккаунту Гугл не привязан ни один профиль";
            case "taken":
                return "Этот аккаунт Гугл уже привязан к другому профилю";
            default:
                return str2;
        }
    }
}
