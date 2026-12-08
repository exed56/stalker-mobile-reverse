package ru.stalker.anomaly;

import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.text.SpannableStringBuilder;
import android.text.Spanned;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import android.widget.EditText;
import android.widget.TextView;
import android.widget.Toast;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.Locale;
import java.util.Map;
import java.util.WeakHashMap;
import org.json.JSONObject;

/* loaded from: classes.dex */
final class Lang {
    private static volatile boolean english;
    private static String[][] pieces;
    private static String[][] piecesUp;
    private static Map<String, String> whole;
    private static Map<String, String> wholeUp;
    private static final WeakHashMap<TextView, CharSequence> shown = new WeakHashMap<>();
    private static final Locale RU = new Locale("ru");
    private static final LinkedHashMap<String, String> cache = new LinkedHashMap<String, String>(256, 0.75f, true) { // from class: ru.stalker.anomaly.Lang.1
        @Override // java.util.LinkedHashMap
        protected boolean removeEldestEntry(Map.Entry<String, String> entry) {
            return size() > 3000;
        }
    };
    static final Object KEEP = new Object();

    private Lang() {
    }

    static void init(Context context) {
        english = "eng".equals(context.getSharedPreferences("launcher_anomaly", 4).getString("game_lang", "rus"));
        if (english && whole == null) {
            load(context);
        }
    }

    static boolean english() {
        return english;
    }

    private static synchronized void load(Context context) {
        synchronized (Lang.class) {
            if (whole != null) {
                return;
            }
            HashMap hashMap = new HashMap();
            HashMap hashMap2 = new HashMap();
            ArrayList arrayList = new ArrayList();
            ArrayList arrayList2 = new ArrayList();
            try {
                InputStream open = context.getAssets().open("anomaly/i18n/en.json");
                try {
                    ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
                    byte[] bArr = new byte[65536];
                    while (true) {
                        int read = open.read(bArr);
                        if (read <= 0) {
                            break;
                        } else {
                            byteArrayOutputStream.write(bArr, 0, read);
                        }
                    }
                    JSONObject jSONObject = new JSONObject(byteArrayOutputStream.toString("UTF-8"));
                    Iterator<String> keys = jSONObject.keys();
                    while (keys.hasNext()) {
                        String next = keys.next();
                        String optString = jSONObject.optString(next, next);
                        if (!next.equals(optString) && !next.trim().isEmpty()) {
                            hashMap.put(next, optString);
                            arrayList.add(new String[]{next, optString});
                            String upperCase = next.toUpperCase(RU);
                            if (!upperCase.equals(next)) {
                                String upperCase2 = optString.toUpperCase(Locale.ROOT);
                                hashMap2.put(upperCase, upperCase2);
                                arrayList2.add(new String[]{upperCase, upperCase2});
                            }
                        }
                    }
                    if (open != null) {
                        open.close();
                    }
                } catch (Throwable th) {
                    if (open != null) {
                        try {
                            open.close();
                        } catch (Throwable th2) {
                            th.addSuppressed(th2);
                        }
                    }
                    throw th;
                }
            } catch (Exception unused) {
            }
            arrayList.sort(new Comparator() { // from class: ru.stalker.anomaly.Lang$$ExternalSyntheticLambda0
                @Override // java.util.Comparator
                public final int compare(Object obj, Object obj2) {
                    return Lang.lambda$load$0((String[]) obj, (String[]) obj2);
                }
            });
            arrayList2.sort(new Comparator() { // from class: ru.stalker.anomaly.Lang$$ExternalSyntheticLambda1
                @Override // java.util.Comparator
                public final int compare(Object obj, Object obj2) {
                    return Lang.lambda$load$1((String[]) obj, (String[]) obj2);
                }
            });
            pieces = (String[][]) arrayList.toArray(new String[0][]);
            piecesUp = (String[][]) arrayList2.toArray(new String[0][]);
            wholeUp = hashMap2;
            whole = hashMap;
        }
    }

    static /* synthetic */ int lambda$load$0(String[] strArr, String[] strArr2) {
        return strArr2[0].length() - strArr[0].length();
    }

    static /* synthetic */ int lambda$load$1(String[] strArr, String[] strArr2) {
        return strArr2[0].length() - strArr[0].length();
    }

    private static boolean cyrillic(CharSequence charSequence) {
        int length = charSequence.length();
        for (int i = 0; i < length; i++) {
            char charAt = charSequence.charAt(i);
            if (charAt >= 1024 && charAt <= 1279) {
                return true;
            }
        }
        return false;
    }

    static String t(String str) {
        if (!english || str == null || whole == null || !cyrillic(str)) {
            return str;
        }
        LinkedHashMap<String, String> linkedHashMap = cache;
        synchronized (linkedHashMap) {
            String str2 = linkedHashMap.get(str);
            if (str2 != null) {
                return str2;
            }
            String charSequence = t((CharSequence) str).toString();
            synchronized (linkedHashMap) {
                linkedHashMap.put(str, charSequence);
            }
            return charSequence;
        }
    }

    static CharSequence t(CharSequence charSequence) {
        if (!english || charSequence == null || whole == null || !cyrillic(charSequence)) {
            return charSequence;
        }
        String charSequence2 = charSequence.toString();
        if (!(charSequence instanceof Spanned)) {
            String str = whole.get(charSequence2);
            if (str == null) {
                str = wholeUp.get(charSequence2);
            }
            if (str != null) {
                return str;
            }
        }
        SpannableStringBuilder spannableStringBuilder = new SpannableStringBuilder(charSequence);
        replacePieces(spannableStringBuilder, pieces);
        if (cyrillic(spannableStringBuilder)) {
            replacePieces(spannableStringBuilder, piecesUp);
        }
        return spannableStringBuilder;
    }

    private static boolean letter(char c) {
        return (c >= 1024 && c <= 1279) || Character.isLetter(c);
    }

    private static void replacePieces(SpannableStringBuilder spannableStringBuilder, String[][] strArr) {
        for (String[] strArr2 : strArr) {
            String str = strArr2[0];
            String spannableStringBuilder2 = spannableStringBuilder.toString();
            int indexOf = spannableStringBuilder2.indexOf(str);
            boolean letter = letter(str.charAt(0));
            boolean letter2 = letter(str.charAt(str.length() - 1));
            while (indexOf >= 0) {
                int length = str.length() + indexOf;
                if ((!letter || indexOf == 0 || !letter(spannableStringBuilder2.charAt(indexOf - 1))) && (!letter2 || length >= spannableStringBuilder2.length() || !letter(spannableStringBuilder2.charAt(length)))) {
                    spannableStringBuilder.replace(indexOf, length, (CharSequence) strArr2[1]);
                    spannableStringBuilder2 = spannableStringBuilder.toString();
                    indexOf = spannableStringBuilder2.indexOf(str, indexOf + strArr2[1].length());
                } else {
                    indexOf = spannableStringBuilder2.indexOf(str, indexOf + 1);
                }
            }
            if (!cyrillic(spannableStringBuilder)) {
                return;
            }
        }
    }

    static Toast toast(Context context, CharSequence charSequence, int i) {
        return Toast.makeText(context, t(charSequence), i);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void watch(final View view) {
        if (!english || view == null) {
            return;
        }
        view.getViewTreeObserver().addOnPreDrawListener(new ViewTreeObserver.OnPreDrawListener() { // from class: ru.stalker.anomaly.Lang.2
            @Override // android.view.ViewTreeObserver.OnPreDrawListener
            public boolean onPreDraw() {
                Lang.walk(view);
                return true;
            }
        });
        walk(view);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void walk(View view) {
        CharSequence text;
        if (view.getTag() == KEEP) {
            return;
        }
        if (view instanceof TextView) {
            TextView textView = (TextView) view;
            CharSequence hint = textView.getHint();
            if (hint != null && cyrillic(hint)) {
                textView.setHint(t(hint));
            }
            if (!(view instanceof EditText) && (text = textView.getText()) != null) {
                WeakHashMap<TextView, CharSequence> weakHashMap = shown;
                if (text != weakHashMap.get(textView) && cyrillic(text)) {
                    CharSequence t = t(text);
                    if (!t.toString().equals(text.toString())) {
                        textView.setText(t);
                    }
                    weakHashMap.put(textView, textView.getText());
                }
            }
            CharSequence contentDescription = view.getContentDescription();
            if (contentDescription == null || !cyrillic(contentDescription)) {
                return;
            }
            view.setContentDescription(t(contentDescription));
            return;
        }
        if (view instanceof ViewGroup) {
            ViewGroup viewGroup = (ViewGroup) view;
            int childCount = viewGroup.getChildCount();
            for (int i = 0; i < childCount; i++) {
                walk(viewGroup.getChildAt(i));
            }
        }
    }

    static final class Builder extends AlertDialog.Builder {
        Builder(Context context) {
            super(context);
        }

        Builder(Context context, int i) {
            super(context, i);
        }

        @Override // android.app.AlertDialog.Builder
        public AlertDialog create() {
            final AlertDialog create = super.create();
            if (Lang.english) {
                create.setOnShowListener(new DialogInterface.OnShowListener() { // from class: ru.stalker.anomaly.Lang$Builder$$ExternalSyntheticLambda0
                    @Override // android.content.DialogInterface.OnShowListener
                    public final void onShow(DialogInterface dialogInterface) {
                        Lang.watch(r0.getWindow() != null ? create.getWindow().getDecorView() : null);
                    }
                });
            }
            return create;
        }
    }
}
