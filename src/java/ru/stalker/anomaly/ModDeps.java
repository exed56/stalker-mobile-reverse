package ru.stalker.anomaly;

import android.content.Context;
import android.util.Log;
import java.io.File;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.Set;
import ru.stalker.anomaly.ModDownload;
import ru.stalker.anomaly.ModLibrary;

/* loaded from: classes.dex */
final class ModDeps {

    static final class Result {
        final Set<String> enabled = new LinkedHashSet();
        final Set<String> missing = new LinkedHashSet();

        Result() {
        }

        boolean empty() {
            return this.enabled.isEmpty() && this.missing.isEmpty();
        }

        String text() {
            StringBuilder sb = new StringBuilder();
            if (!this.enabled.isEmpty()) {
                sb.append(Lang.t("Включены моды, которые нужны другим модам: "));
                sb.append(String.join(", ", this.enabled));
                sb.append('.');
            }
            if (!this.missing.isEmpty()) {
                if (sb.length() > 0) {
                    sb.append('\n');
                }
                sb.append(Lang.t("Не хватает модов, без которых включённые моды могут вылететь: "));
                sb.append(String.join(", ", this.missing));
                sb.append(Lang.t(". Скачайте их в каталоге модов."));
            }
            return sb.toString();
        }
    }

    static Result fix(Context context, File file) {
        Result result = new Result();
        try {
            ModLibrary modLibrary = new ModLibrary(file);
            if (!modLibrary.allOff() && !modLibrary.enabled().isEmpty()) {
                HashMap hashMap = new HashMap();
                for (ModDownload.Mod mod : ModCatalog.load(context)) {
                    hashMap.put(mod.id, mod);
                }
                for (int i = 0; i < 4; i++) {
                    Iterator it = new ArrayList(modLibrary.enabled()).iterator();
                    boolean z = false;
                    while (it.hasNext()) {
                        ModDownload.Mod mod2 = (ModDownload.Mod) hashMap.get(((ModLibrary.Mod) it.next()).id);
                        if (mod2 != null) {
                            for (String str : mod2.requires) {
                                ModLibrary.Mod find = modLibrary.find(str);
                                if (find == null) {
                                    ModDownload.Mod mod3 = (ModDownload.Mod) hashMap.get(str);
                                    Set<String> set = result.missing;
                                    if (mod3 != null) {
                                        str = mod3.title;
                                    }
                                    set.add("«" + str + "»");
                                } else if (!find.enabled) {
                                    z = true;
                                    modLibrary.setEnabled(find, true);
                                    result.enabled.add("«" + find.name() + "»");
                                }
                            }
                        }
                    }
                    if (!z) {
                        break;
                    }
                }
            }
        } catch (Exception e) {
            Log.w("ModDeps", "проверка зависимостей модов: " + String.valueOf(e));
        }
        return result;
    }

    private ModDeps() {
    }
}
