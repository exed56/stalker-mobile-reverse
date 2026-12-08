package ru.stalker.anomaly;

import android.content.Context;
import android.util.Log;
import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Objects;
import java.util.Set;
import java.util.function.Predicate;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import ru.stalker.anomaly.ModCheck;
import ru.stalker.anomaly.ModLibrary;

/* loaded from: classes.dex */
final class ModCheck {
    static final int ERROR = 3;
    static final int GOOD = 1;
    static final int INFO = 0;
    private static final Map<String, String> KNOWN_LIBS;
    static final int V_BROKEN = 3;
    static final int V_NOTES = 1;
    static final int V_OK = 0;
    static final int V_PARTIAL = 2;
    static final int WARN = 2;
    private static Ref ref;
    private static final Set<String> LUA_STD = new HashSet(Arrays.asList("string", "table", "math", "os", "io", "bit", "coroutine", "debug", "jit", "ffi", "utf8", "package", "_g", "_G", "self", "this", "fs", "ui_events", "key_bindings", "dik_to_bind", "callback", "clsid", "anim", "move", "look", "cond", "act", "object", "snd_type", "stalker_ids", "ini_file", "db", "xr_logic", "marshal", "lfs", "char", "global_flags", "game_object", "DIK_keys", "ui", "story_ids", "time_global", "rx_utils", "smart_terrain"));
    private static final Pattern CALL = Pattern.compile("(?<![\\w.:])([A-Za-z_][A-Za-z0-9_]*)\\.([A-Za-z_][A-Za-z0-9_]*)\\s*\\(");
    private static final Pattern DEFINE = Pattern.compile("(?m)^\\s*(?:function\\s+([A-Za-z_][A-Za-z0-9_]*)\\.([A-Za-z_][A-Za-z0-9_]*)\\s*\\(|([A-Za-z_][A-Za-z0-9_]*)\\.([A-Za-z_][A-Za-z0-9_]*)\\s*=[^=])");
    private static final Pattern LOCAL = Pattern.compile("\\blocal\\s+([A-Za-z_][A-Za-z0-9_]*(?:\\s*,\\s*[A-Za-z_][A-Za-z0-9_]*)*)");
    private static final Pattern FUNC_ARGS = Pattern.compile("function\\s*[A-Za-z0-9_.:]*\\s*\\(([^)]*)\\)");
    private static final Pattern FOR_VARS = Pattern.compile("\\bfor\\s+([A-Za-z_][A-Za-z0-9_]*(?:\\s*,\\s*[A-Za-z_][A-Za-z0-9_]*)*)\\s+in\\b");
    private static final Pattern REG_CB = Pattern.compile("RegisterScriptCallback\\s*\\(\\s*\"([A-Za-z0-9_]+)\"");
    private static final Pattern ADD_CB = Pattern.compile("(?:AddScriptCallback|callback_add)\\s*\\(\\s*\"([A-Za-z0-9_]+)\"");
    private static final Pattern LTX_SECT = Pattern.compile("(?m)^\\s*([!@]*)\\[([^\\]]+)\\]");
    private static final Pattern LUA_COMMENT = Pattern.compile("--\\[(=*)\\[.*?\\]\\1\\]|--[^\\n]*", 32);
    private static final Pattern LUA_STRING = Pattern.compile("\"(?:[^\"\\\\\\n]|\\\\.)*\"|'(?:[^'\\\\\\n]|\\\\.)*'|\\[(=*)\\[.*?\\]\\1\\]", 32);

    interface Files {
        List<String> paths();

        long size(String str);

        byte[] text(String str);
    }

    ModCheck() {
    }

    static final class Finding {
        final String detail;
        final int level;
        final String title;

        Finding(int i, String str, String str2) {
            this.level = i;
            this.title = str;
            this.detail = str2;
        }
    }

    static final class Report {
        boolean breaksSaves;
        long bytes;
        int configs;
        int dltx;
        int dxml;
        int models;
        boolean newGameOnly;
        int scripts;
        int shaders;
        int sounds;
        int textures;
        int total;
        boolean usesMcm;
        boolean verified;
        int xmls;
        int verdict = 0;
        final List<Finding> findings = new ArrayList();
        final List<String> tags = new ArrayList();
        final Set<String> provides = new HashSet();
        final Set<String> defines = new HashSet();
        final Set<String> sectionsAdded = new HashSet();
        final Map<String, String> needsModules = new LinkedHashMap();
        final Map<String, String> needsFuncs = new LinkedHashMap();
        final Map<String, String> missingSections = new LinkedHashMap();
        final Set<String> callbacksAdded = new HashSet();
        final Map<String, String> callbacksUsed = new LinkedHashMap();

        Report() {
        }

        void add(int i, String str, String str2) {
            this.findings.add(new Finding(i, str, str2));
        }

        void worst(int i) {
            if (i > this.verdict) {
                this.verdict = i;
            }
        }
    }

    static final class Ref {
        final Set<String> sections = new HashSet();
        final Set<String> files = new HashSet();
        final Set<String> namespaces = new HashSet();
        final Set<String> exported = new HashSet();
        final Set<String> callbacks = new HashSet();
        final Map<String, Set<String>> modules = new HashMap();

        Ref() {
        }
    }

    static synchronized Ref ref(Context context) {
        synchronized (ModCheck.class) {
            Ref ref2 = ref;
            if (ref2 != null) {
                return ref2;
            }
            Ref ref3 = new Ref();
            try {
                BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(context.getAssets().open("anomaly/mod_ref.txt"), StandardCharsets.UTF_8));
                while (true) {
                    try {
                        String readLine = bufferedReader.readLine();
                        if (readLine == null) {
                            break;
                        }
                        if (readLine.length() >= 3) {
                            if (readLine.charAt(1) == ' ') {
                                String substring = readLine.substring(2);
                                char charAt = readLine.charAt(0);
                                if (charAt == 'C') {
                                    Collections.addAll(ref3.callbacks, substring.split(" "));
                                } else if (charAt == 'S') {
                                    ref3.sections.add(substring);
                                } else if (charAt == 'E') {
                                    Collections.addAll(ref3.exported, substring.split(" "));
                                } else if (charAt == 'F') {
                                    ref3.files.add(substring);
                                } else if (charAt == 'M') {
                                    String[] split = substring.split(" ");
                                    HashSet hashSet = new HashSet();
                                    for (int i = 1; i < split.length; i++) {
                                        hashSet.add(split[i]);
                                    }
                                    ref3.modules.put(split[0], hashSet);
                                } else if (charAt == 'N') {
                                    ref3.namespaces.add(substring);
                                }
                            }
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
            } catch (Exception e) {
                Log.w("ModCheck", "нет справочника mod_ref.txt: " + String.valueOf(e));
            }
            ref = ref3;
            return ref3;
        }
    }

    static {
        HashMap hashMap = new HashMap();
        KNOWN_LIBS = hashMap;
        hashMap.put("ui_mcm", "MCM — меню настроек модов");
        hashMap.put("trader_autoinject", "Trader Auto Inject");
        hashMap.put("magazine_binder", "Mags Redux");
        hashMap.put("magazines", "Mags Redux");
        hashMap.put("arti_jamming", "Weapon Parts Overhaul");
        hashMap.put("demonized_geometry_ray", "библиотеки Demonized");
        hashMap.put("zzz_player_injuries", "Body Health System");
    }

    static Report check(Context context, Files files) {
        boolean z;
        boolean z2;
        int i;
        int i2;
        final Ref ref2 = ref(context);
        final Report report = new Report();
        List<String> paths = files.paths();
        report.total = paths.size();
        ArrayList arrayList = new ArrayList();
        ArrayList<String> arrayList2 = new ArrayList();
        ArrayList<String> arrayList3 = new ArrayList();
        Iterator<String> it = paths.iterator();
        long j = 0;
        int i3 = 0;
        int i4 = 0;
        int i5 = 0;
        boolean z3 = false;
        boolean z4 = false;
        boolean z5 = false;
        boolean z6 = false;
        boolean z7 = false;
        int i6 = 0;
        boolean z8 = false;
        boolean z9 = false;
        while (true) {
            z = z3;
            z2 = z4;
            if (!it.hasNext()) {
                break;
            }
            String next = it.next();
            long size = files.size(next);
            boolean z10 = z5;
            boolean z11 = z6;
            report.bytes += size;
            if (next.startsWith("@db/")) {
                report.textures++;
            } else if (next.startsWith("shaders/")) {
                report.shaders++;
            } else {
                if (next.startsWith("textures/")) {
                    report.textures++;
                    j += size;
                    if (next.startsWith("textures/ui/")) {
                        z5 = z10;
                        z3 = z;
                        z4 = z2;
                        z6 = true;
                    }
                } else if (next.startsWith("meshes/")) {
                    report.models++;
                    if (next.contains("/weapons/") || next.contains("wpn_")) {
                        z5 = z10;
                        z3 = z;
                        z4 = true;
                    }
                } else if (next.startsWith("sounds/")) {
                    report.sounds++;
                } else if (next.startsWith("anims/")) {
                    z3 = z;
                    z4 = z2;
                    z5 = true;
                } else if (next.startsWith("levels/") || next.startsWith("spawns/")) {
                    i6++;
                } else if (next.startsWith("bin/") || next.endsWith(".dll") || next.endsWith(".exe")) {
                    i4++;
                } else if (next.startsWith("scripts/") && next.endsWith(".script")) {
                    report.scripts++;
                    String substring = next.substring(8, next.length() - 7);
                    if (substring.indexOf(47) < 0) {
                        report.provides.add(substring);
                    }
                    if (substring.startsWith("modxml_")) {
                        report.dxml++;
                    }
                    if (substring.endsWith("_mcm") || substring.contains("mcm")) {
                        z8 = true;
                    }
                    if (ref2.files.contains(next)) {
                        i5++;
                        arrayList.add(substring);
                    }
                    arrayList2.add(next);
                } else {
                    if (next.startsWith("configs/")) {
                        if (next.endsWith(".ltx")) {
                            report.configs++;
                            String substring2 = next.substring(next.lastIndexOf(47) + 1);
                            if (substring2.startsWith("mod_")) {
                                report.dltx++;
                            } else if (ref2.files.contains(next)) {
                                i3++;
                            }
                            if (next.startsWith("configs/items/weapons/") || substring2.startsWith("w_") || substring2.contains("weapon")) {
                                z2 = true;
                            }
                            arrayList3.add(next);
                        } else if (next.endsWith(".xml")) {
                            report.xmls++;
                            z6 = next.startsWith("configs/ui/") ? true : z11;
                            if (next.startsWith("configs/text/")) {
                                z3 = next.startsWith("configs/text/rus/") ? true : z;
                                z7 = true;
                                if (next.startsWith("configs/text/eng/")) {
                                    z9 = true;
                                }
                            } else {
                                z3 = z;
                            }
                            if (ref2.files.contains(next)) {
                                i3++;
                            }
                            z4 = z2;
                            z5 = z10;
                        }
                    }
                    z3 = z;
                    z4 = z2;
                    z6 = z11;
                    z5 = z10;
                }
                z6 = z11;
            }
            z5 = z10;
            z3 = z;
            z4 = z2;
            z6 = z11;
        }
        boolean z12 = z5;
        boolean z13 = z6;
        if (z2) {
            report.tags.add("Оружие");
        }
        if (report.models > 0) {
            report.tags.add("Модели");
        }
        if (report.textures > 0) {
            report.tags.add("Текстуры");
        }
        if (report.sounds > 0) {
            report.tags.add("Звук");
        }
        if (z12) {
            report.tags.add("Анимации");
        }
        if (report.scripts > 0) {
            report.tags.add("Сценарии");
        }
        if (z13) {
            report.tags.add("Интерфейс");
        }
        if (z7) {
            report.tags.add("Тексты");
        }
        if (report.dltx > 0) {
            report.tags.add("DLTX");
        }
        if (report.dxml > 0) {
            report.tags.add("DXML");
        }
        if (z8) {
            report.tags.add("MCM");
        }
        if (report.shaders > 0) {
            report.tags.add("Шейдеры ПК");
        }
        int i7 = (report.total - report.shaders) - i4;
        if (report.total == 0 || i7 <= 0) {
            report.add(3, "Для телефона в моде ничего нет", report.shaders > 0 ? "Мод состоит из шейдеров для ПК (ДиректИкс). У нашего порта своя графика на ОпенГЛ, такие шейдеры не подключаются." : "В архиве нет папки gamedata с файлами игры.");
            report.worst(3);
            return report;
        }
        if (report.shaders > 0) {
            i = 2;
            report.add(2, "Шейдеры для ПК не применятся (" + report.shaders + ")", "Графические эффекты мода сделаны для ДиректИкс, у нас своя графика на ОпенГЛ. Всё остальное в моде работает, а эффекты (свет, ночное видение, постобработка) останутся как в игре.");
            report.worst(2);
        } else {
            i = 2;
        }
        if (i4 > 0) {
            report.add(i, "Файлы движка для ПК пропущены (" + i4 + ")", "exe и dll работают только на Виндоус. Нужные модам возможности движка модов для ПК (DLTX, DXML, оружейные анимации) встроены в наш движок.");
        }
        if (i6 > 0) {
            report.newGameOnly = true;
            report.add(i, "Меняет карты или спавн — нужна новая игра", "В моде есть levels/ или spawns/. Со старыми сохранениями такие изменения не появятся или сломают загрузку.");
        }
        if (report.dltx > 0) {
            report.add(1, "Правки настроек DLTX: " + report.dltx, "Поддерживаются нашим движком: правки накладываются на настройки игры и других модов, не заменяя их.");
        }
        if (report.dxml > 0) {
            report.add(1, "Правки интерфейса DXML: " + report.dxml, "Поддерживаются: наш движок отдаёт файлы интерфейса и текстов сценариям мода.");
        }
        if (i3 > 0) {
            report.add(0, "Заменяет файлы настроек игры: " + i3, "Файлы заменяются целиком. Если другой мод заменяет те же файлы, работает версия мода, который ниже в списке.");
        }
        if (i5 > 0) {
            report.add(i5 > 3 ? 2 : 0, "Заменяет сценарии игры: " + i5, "Сценарии " + join(arrayList, 6) + " заменяются целиком: правки других модов в них пропадут. Ставьте такой мод ниже тех, что меняют эти же сценарии, — или выберите один из них.");
        }
        if (z7 && !z && z9) {
            report.add(0, "Тексты только на английском", "В игре на русском названия и описания из мода будут на английском.");
        }
        if (j > 1500000000) {
            report.add(2, "Много текстур: " + ModDownload.gb(j) + " ГБ", "На телефоне с 8 ГБ памяти и меньше возможны подгрузки и вылеты по памяти. Крупные текстуры уменьшены до 2048 точек.");
        }
        for (String str : arrayList3) {
            byte[] text = files.text(str);
            if (text != null) {
                String stripLtx = stripLtx(new String(text, ModLibrary.CP1251));
                int i8 = 1;
                boolean startsWith = str.substring(str.lastIndexOf(47) + 1).startsWith("mod_");
                Matcher matcher = LTX_SECT.matcher(stripLtx);
                while (matcher.find()) {
                    String group = matcher.group(i8);
                    String lowerCase = matcher.group(2).trim().toLowerCase(Locale.ROOT);
                    if (!group.startsWith("!!")) {
                        if (group.isEmpty() || group.contains("@")) {
                            if (!ref2.sections.contains(lowerCase)) {
                                report.sectionsAdded.add(lowerCase);
                            } else if (startsWith && group.isEmpty() && report.findings.size() < 60) {
                                report.missingSections.put("=" + lowerCase, str);
                            }
                        } else if (!ref2.sections.contains(lowerCase)) {
                            report.missingSections.put(lowerCase, str);
                        }
                    }
                    i8 = 1;
                }
            }
        }
        if (!report.sectionsAdded.isEmpty()) {
            report.breaksSaves = true;
            report.add(0, "Добавляет новое: " + report.sectionsAdded.size() + " " + ShopPage.plural(report.sectionsAdded.size(), "раздел", "раздела", "разделов"), "Новые предметы, оружие, персонажи или настройки. Если удалить мод, сохранения, где они есть, перестанут загружаться.");
        }
        HashSet hashSet = new HashSet();
        for (String str2 : arrayList2) {
            byte[] text2 = files.text(str2);
            if (text2 != null) {
                String replaceAll = LUA_COMMENT.matcher(LUA_STRING.matcher(new String(text2, ModLibrary.CP1251)).replaceAll("\"\"")).replaceAll("");
                String str3 = new String(text2, ModLibrary.CP1251);
                String substring3 = str2.substring(8, str2.length() - 7);
                if (str3.contains("ui_mcm")) {
                    report.usesMcm = true;
                }
                if (str3.contains("save_state") || str3.contains("load_state") || substring3.startsWith("se_")) {
                    i2 = 1;
                    report.breaksSaves = true;
                } else {
                    i2 = 1;
                }
                Matcher matcher2 = DEFINE.matcher(replaceAll);
                while (matcher2.find()) {
                    report.defines.add((matcher2.group(i2) != null ? matcher2.group(i2) : matcher2.group(3)) + "." + (matcher2.group(i2) != null ? matcher2.group(2) : matcher2.group(4)));
                    i2 = 1;
                }
                Matcher matcher3 = ADD_CB.matcher(str3);
                while (matcher3.find()) {
                    report.callbacksAdded.add(matcher3.group(1));
                }
                int i9 = 1;
                Matcher matcher4 = REG_CB.matcher(str3);
                while (matcher4.find()) {
                    if (!report.callbacksUsed.containsKey(matcher4.group(1))) {
                        report.callbacksUsed.put(matcher4.group(1), substring3);
                    }
                }
                hashSet.clear();
                Matcher matcher5 = LOCAL.matcher(replaceAll);
                while (matcher5.find()) {
                    String[] split = matcher5.group(i9).split(",");
                    for (String str4 : split) {
                        hashSet.add(str4.trim());
                    }
                    i9 = 1;
                }
                Matcher matcher6 = FUNC_ARGS.matcher(replaceAll);
                while (matcher6.find()) {
                    for (String str5 : matcher6.group(1).split(",")) {
                        hashSet.add(str5.trim());
                    }
                }
                Matcher matcher7 = FOR_VARS.matcher(replaceAll);
                while (matcher7.find()) {
                    for (String str6 : matcher7.group(1).split(",")) {
                        hashSet.add(str6.trim());
                    }
                }
                Matcher matcher8 = CALL.matcher(replaceAll);
                while (matcher8.find()) {
                    String group2 = matcher8.group(1);
                    String group3 = matcher8.group(2);
                    if (!hashSet.contains(group2) && !LUA_STD.contains(group2) && !group2.equals(substring3)) {
                        if (ref2.namespaces.contains(group2)) {
                            if (!ref2.exported.contains(group3)) {
                                report.needsFuncs.put(group2 + "." + group3, substring3);
                            }
                        } else {
                            Set<String> set = ref2.modules.get(group2.toLowerCase(Locale.ROOT));
                            if (set != null) {
                                if (!set.contains(group3)) {
                                    report.needsFuncs.put(group2 + "." + group3, substring3);
                                }
                            } else if (group2.indexOf(95) > 0 && group2.equals(group2.toLowerCase(Locale.ROOT)) && !report.provides.contains(group2) && !report.needsModules.containsKey(group2)) {
                                report.needsModules.put(group2, substring3);
                            }
                        }
                    }
                }
            }
        }
        Set<String> keySet = report.needsFuncs.keySet();
        final Set<String> set2 = report.defines;
        Objects.requireNonNull(set2);
        keySet.removeIf(new Predicate() { // from class: ru.stalker.anomaly.ModCheck$$ExternalSyntheticLambda0
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return set2.contains((String) obj);
            }
        });
        Set<String> keySet2 = report.needsModules.keySet();
        final Set<String> set3 = report.provides;
        Objects.requireNonNull(set3);
        keySet2.removeIf(new Predicate() { // from class: ru.stalker.anomaly.ModCheck$$ExternalSyntheticLambda0
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return set3.contains((String) obj);
            }
        });
        if (report.breaksSaves && report.scripts > 0 && report.sectionsAdded.isEmpty()) {
            report.add(0, "Хранит данные в сохранениях", "Мод записывает своё в сохранения. Удаление мода посреди прохождения может их испортить.");
        }
        report.callbacksUsed.keySet().removeIf(new Predicate() { // from class: ru.stalker.anomaly.ModCheck$$ExternalSyntheticLambda1
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return ModCheck.lambda$check$0(ModCheck.Ref.this, report, (String) obj);
            }
        });
        return report;
    }

    static /* synthetic */ boolean lambda$check$0(Ref ref2, Report report, String str) {
        return ref2.callbacks.contains(str) || report.callbacksAdded.contains(str);
    }

    private static String stripLtx(String str) {
        return str.replaceAll(";[^\\n]*|//[^\\n]*", "");
    }

    static String join(List<String> list, int i) {
        StringBuilder sb = new StringBuilder();
        for (int i2 = 0; i2 < list.size() && i2 < i; i2++) {
            if (i2 > 0) {
                sb.append(", ");
            }
            sb.append(list.get(i2));
        }
        if (list.size() > i) {
            sb.append(" и ещё ");
            sb.append(list.size() - i);
        }
        return sb.toString();
    }

    static final class Overlap {
        int configs;
        int files;
        ModLibrary.Mod loser;
        final List<String> sample = new ArrayList();
        int scripts;
        ModLibrary.Mod winner;

        Overlap() {
        }
    }

    static final class BuildReport {
        int errors;
        final List<Finding> findings = new ArrayList();
        final List<Overlap> overlaps = new ArrayList();
        final Map<String, List<Finding>> perMod = new HashMap();
        int warnings;

        BuildReport() {
        }

        void add(String str, int i, String str2, String str3) {
            Finding finding = new Finding(i, str2, str3);
            if (str == null) {
                this.findings.add(finding);
            } else {
                List<Finding> list = this.perMod.get(str);
                if (list == null) {
                    Map<String, List<Finding>> map = this.perMod;
                    ArrayList arrayList = new ArrayList();
                    map.put(str, arrayList);
                    list = arrayList;
                }
                list.add(finding);
            }
            if (i == 3) {
                this.errors++;
            }
            if (i == 2) {
                this.warnings++;
            }
        }
    }

    static String libName(String str) {
        String str2 = KNOWN_LIBS.get(str);
        if (str2 == null) {
            return str + ".script";
        }
        return "«" + str2 + "» (" + str + ".script)";
    }

    static BuildReport build(Context context, ModLibrary modLibrary, List<ModLibrary.Mod> list, Map<String, Report> map) {
        int i;
        String str;
        ModLibrary.Mod mod;
        Map<String, Report> map2 = map;
        Ref ref2 = ref(context);
        BuildReport buildReport = new BuildReport();
        HashSet hashSet = new HashSet();
        HashSet hashSet2 = new HashSet();
        HashSet hashSet3 = new HashSet();
        HashSet hashSet4 = new HashSet();
        Iterator<ModLibrary.Mod> it = list.iterator();
        boolean z = false;
        while (it.hasNext()) {
            Report report = map2.get(it.next().id);
            if (report != null) {
                hashSet.addAll(report.provides);
                hashSet2.addAll(report.defines);
                hashSet3.addAll(report.sectionsAdded);
                hashSet4.addAll(report.callbacksAdded);
                if (report.provides.contains("ui_mcm")) {
                    z = true;
                }
            }
        }
        for (ModLibrary.Mod mod2 : list) {
            Report report2 = map2.get(mod2.id);
            if (report2 != null) {
                String str2 = mod2.id;
                ArrayList arrayList = new ArrayList();
                ArrayList arrayList2 = new ArrayList();
                for (Map.Entry<String, String> entry : report2.needsFuncs.entrySet()) {
                    if (!hashSet2.contains(entry.getKey())) {
                        HashSet hashSet5 = hashSet2;
                        String substring = entry.getKey().substring(0, entry.getKey().indexOf(46));
                        if (ref2.namespaces.contains(substring)) {
                            arrayList.add(entry.getKey());
                        } else if (hashSet.contains(substring)) {
                            arrayList2.add(entry.getKey());
                        } else {
                            arrayList2.add(entry.getKey());
                        }
                        hashSet2 = hashSet5;
                    }
                }
                HashSet hashSet6 = hashSet2;
                if (!arrayList.isEmpty()) {
                    buildReport.add(str2, 2, "Ждёт функции движка модов для ПК: " + arrayList.size(), join(arrayList, 5) + " — в нашем движке их нет. Части мода, которые их вызывают, работать не будут; в худшем случае игра вылетит, когда до них дойдёт дело.");
                }
                if (!arrayList2.isEmpty()) {
                    buildReport.add(str2, 2, "Вызывает то, чего нет в игре: " + arrayList2.size(), join(arrayList2, 5) + ". Скорее всего, мод рассчитан на другую версию игры или на другой мод.");
                }
                ArrayList arrayList3 = new ArrayList();
                for (Map.Entry<String, String> entry2 : report2.needsModules.entrySet()) {
                    if (!hashSet.contains(entry2.getKey()) && !ref2.modules.containsKey(entry2.getKey()) && !entry2.getKey().equals("ui_mcm")) {
                        arrayList3.add(libName(entry2.getKey()));
                    }
                }
                if (!arrayList3.isEmpty()) {
                    buildReport.add(str2, 2, "Не хватает другого мода", "Мод обращается к " + join(arrayList3, 4) + ", а этого нет ни в игре, ни среди включённых модов. Поставьте нужный мод или проверьте описание мода — там обычно написано, что ему нужно.");
                }
                if (report2.usesMcm && !z) {
                    buildReport.add(str2, 0, "Настройки — через MCM", "У мода есть меню настроек для MCM. Без MCM он работает со значениями по умолчанию; чтобы менять настройки, поставьте мод MCM.");
                }
                ArrayList arrayList4 = new ArrayList();
                for (Map.Entry<String, String> entry3 : report2.callbacksUsed.entrySet()) {
                    if (!hashSet4.contains(entry3.getKey())) {
                        arrayList4.add(entry3.getKey());
                    }
                }
                if (!arrayList4.isEmpty()) {
                    buildReport.add(str2, 2, "Ждёт события движка модов для ПК: " + arrayList4.size(), join(arrayList4, 5) + " — наш движок их не посылает, эти части мода не сработают.");
                }
                ArrayList arrayList5 = new ArrayList();
                ArrayList arrayList6 = new ArrayList();
                for (Map.Entry<String, String> entry4 : report2.missingSections.entrySet()) {
                    if (entry4.getKey().startsWith("=")) {
                        arrayList6.add(entry4.getKey().substring(1));
                    } else if (!hashSet3.contains(entry4.getKey())) {
                        arrayList5.add(entry4.getKey());
                    }
                }
                if (!arrayList5.isEmpty()) {
                    buildReport.add(str2, 0, "Правки разделов, которых нет: " + arrayList5.size(), join(arrayList5, 5) + " — правка DLTX не применится (обычно это правки для другого мода, который не установлен).");
                }
                if (!arrayList6.isEmpty()) {
                    buildReport.add(str2, 2, "Раздел объявлен заново без «!»: " + arrayList6.size(), join(arrayList6, 5) + ". На ПК это вылет при запуске; у нас раздел заменится целиком — значения игры в нём пропадут.");
                }
                map2 = map;
                hashSet2 = hashSet6;
            }
        }
        HashMap hashMap = new HashMap();
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        for (ModLibrary.Mod mod3 : list) {
            Iterator<ModLibrary.Entry> it2 = modLibrary.index(mod3).iterator();
            while (it2.hasNext()) {
                String str3 = it2.next().path;
                String substring2 = str3.substring(str3.lastIndexOf(47) + 1);
                if (!substring2.startsWith("mod_") && !substring2.startsWith("modxml_") && (mod = (ModLibrary.Mod) hashMap.put(str3, mod3)) != null && mod != mod3) {
                    String str4 = mod3.id + "\u0000" + mod.id;
                    Overlap overlap = (Overlap) linkedHashMap.get(str4);
                    if (overlap == null) {
                        overlap = new Overlap();
                        overlap.winner = mod3;
                        overlap.loser = mod;
                        linkedHashMap.put(str4, overlap);
                    }
                    overlap.files++;
                    if (str3.endsWith(".script")) {
                        overlap.scripts++;
                    } else if (str3.startsWith("configs/")) {
                        overlap.configs++;
                    }
                    if (overlap.sample.size() < 8 && (str3.endsWith(".script") || str3.startsWith("configs/") || overlap.sample.size() < 3)) {
                        overlap.sample.add(str3);
                    }
                }
            }
        }
        buildReport.overlaps.addAll(linkedHashMap.values());
        for (Overlap overlap2 : buildReport.overlaps) {
            if (overlap2.scripts > 0) {
                i = 2;
            } else {
                int i2 = overlap2.configs;
                i = 0;
            }
            if (overlap2.scripts > 0) {
                str = overlap2.scripts + " " + ShopPage.plural(overlap2.scripts, "сценарий", "сценария", "сценариев");
            } else if (overlap2.configs > 0) {
                str = overlap2.configs + " " + ShopPage.plural(overlap2.configs, "файл настроек", "файла настроек", "файлов настроек");
            } else {
                str = overlap2.files + " " + ShopPage.plural(overlap2.files, "файл", "файла", "файлов");
            }
            String str5 = "«" + overlap2.winner.name() + "» перекрывает «" + overlap2.loser.name() + "»: " + str;
            String str6 = overlap2.scripts > 0 ? "Одинаковые сценарии: работает версия мода ниже в списке, правки второго в них пропадут. " : "Одинаковые файлы: работает версия мода ниже в списке. ";
            String str7 = str6 + "Например: " + join(overlap2.sample, 4) + ".";
            buildReport.add(overlap2.winner.id, i, str5, str7);
            buildReport.add(overlap2.loser.id, i, "Перекрыт модом «" + overlap2.winner.name() + "»: " + str, str7);
            if (i == 2) {
                buildReport.warnings--;
            }
        }
        return buildReport;
    }
}
