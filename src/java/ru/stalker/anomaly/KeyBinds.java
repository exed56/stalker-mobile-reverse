package ru.stalker.anomaly;

import android.os.SystemClock;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.InputStreamReader;
import java.nio.charset.StandardCharsets;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Map;
import java.util.Set;

/* loaded from: classes.dex */
final class KeyBinds {
    private static final Map<Integer, String> ACTION;
    private static final Map<String, Integer> NAMES;
    private static Map<String, Integer> bound;
    private static long checked;
    private static volatile Set<Integer> consoleKeys;
    private static File file;
    private static final Map<Integer, Integer> held;
    private static long stamp;

    KeyBinds() {
    }

    static {
        HashMap hashMap = new HashMap();
        ACTION = hashMap;
        NAMES = new HashMap();
        hashMap.put(51, "forward");
        hashMap.put(47, "back");
        hashMap.put(29, "lstrafe");
        hashMap.put(32, "rstrafe");
        hashMap.put(62, "jump");
        hashMap.put(113, "crouch");
        hashMap.put(59, "accel");
        hashMap.put(52, "sprint_toggle");
        hashMap.put(45, "llookout");
        hashMap.put(33, "rlookout");
        hashMap.put(46, "wpn_reload");
        hashMap.put(34, "use");
        hashMap.put(53, "wpn_next");
        hashMap.put(50, "wpn_func");
        hashMap.put(7, "wpn_firemode_next");
        hashMap.put(35, "drop");
        hashMap.put(37, "inventory");
        hashMap.put(44, "active_jobs");
        hashMap.put(41, "map");
        hashMap.put(40, "torch");
        hashMap.put(42, "night_vision");
        hashMap.put(43, "show_detector");
        hashMap.put(8, "wpn_1");
        hashMap.put(9, "wpn_2");
        hashMap.put(10, "wpn_3");
        hashMap.put(11, "wpn_4");
        hashMap.put(12, "wpn_5");
        hashMap.put(13, "wpn_6");
        hashMap.put(135, "quick_save");
        hashMap.put(139, "quick_load");
        hashMap.put(30, "safemode");
        hashMap.put(150, "custom19");
        hashMap.put(151, "custom18");
        hashMap.put(15, "custom14");
        hashMap.put(152, "custom20");
        hashMap.put(153, "custom13");
        hashMap.put(49, "custom15");
        hashMap.put(138, "freelook");
        hashMap.put(48, "cam_zoom_in");
        hashMap.put(131, "quick_use_1");
        hashMap.put(132, "quick_use_2");
        hashMap.put(133, "quick_use_3");
        hashMap.put(134, "quick_use_4");
        hashMap.put(144, "custom6");
        hashMap.put(145, "custom1");
        hashMap.put(146, "custom2");
        hashMap.put(148, "custom4");
        hashMap.put(149, "custom5");
        for (char c = 'A'; c <= 'Z'; c = (char) (c + 1)) {
            NAMES.put("k" + c, Integer.valueOf(c - '$'));
        }
        for (int i = 0; i <= 9; i++) {
            Map<String, Integer> map = NAMES;
            map.put("k" + i, Integer.valueOf(i + 7));
            map.put("kNUMPAD" + i, Integer.valueOf(i + 144));
        }
        for (int i2 = 1; i2 <= 12; i2++) {
            NAMES.put("kF" + i2, Integer.valueOf(i2 + 130));
        }
        Map<String, Integer> map2 = NAMES;
        map2.put("kSPACE", 62);
        map2.put("kRETURN", 66);
        map2.put("kTAB", 61);
        map2.put("kBACK", 67);
        map2.put("kLCONTROL", 113);
        map2.put("kRCONTROL", 114);
        map2.put("kLSHIFT", 59);
        map2.put("kRSHIFT", 60);
        map2.put("kLMENU", 57);
        map2.put("kRMENU", 58);
        map2.put("kCAPITAL", 115);
        map2.put("kMINUS", 69);
        map2.put("kEQUALS", 70);
        map2.put("kLBRACKET", 71);
        map2.put("kRBRACKET", 72);
        map2.put("kBACKSLASH", 73);
        map2.put("kSEMICOLON", 74);
        map2.put("kAPOSTROPHE", 75);
        map2.put("kGRAVE", 68);
        map2.put("kCOMMA", 55);
        map2.put("kPERIOD", 56);
        map2.put("kSLASH", 76);
        map2.put("kUP", 19);
        map2.put("kDOWN", 20);
        map2.put("kLEFT", 21);
        map2.put("kRIGHT", 22);
        map2.put("kINSERT", 124);
        map2.put("kDELETE", 112);
        map2.put("kHOME", 122);
        map2.put("kEND", 123);
        map2.put("kPGUP", 92);
        map2.put("kPGDN", 93);
        map2.put("kADD", 157);
        map2.put("kSUBTRACT", 156);
        map2.put("kMULTIPLY", 155);
        map2.put("kDIVIDE", 154);
        map2.put("kNUMPADENTER", 160);
        map2.put("kNUMPADPERIOD", 158);
        stamp = -1L;
        bound = new HashMap();
        held = new HashMap();
        consoleKeys = Collections.singleton(68);
    }

    static void init(File file2) {
        file = file2;
        stamp = -1L;
        checked = 0L;
    }

    static boolean isGameKey(int i) {
        return ACTION.containsKey(Integer.valueOf(i));
    }

    static boolean isConsole(int i) {
        if (i == 68) {
            return true;
        }
        refresh();
        return consoleKeys.contains(Integer.valueOf(i));
    }

    static int down(int i) {
        int map = map(i);
        held.put(Integer.valueOf(i), Integer.valueOf(map));
        return map;
    }

    static int up(int i) {
        Integer remove = held.remove(Integer.valueOf(i));
        return remove != null ? remove.intValue() : map(i);
    }

    private static int map(int i) {
        String str = ACTION.get(Integer.valueOf(i));
        if (str == null) {
            return i;
        }
        refresh();
        Integer num = bound.get(str);
        return num != null ? num.intValue() : i;
    }

    private static void refresh() {
        Integer num;
        if (file == null) {
            return;
        }
        long uptimeMillis = SystemClock.uptimeMillis();
        if (uptimeMillis - checked < 1500) {
            return;
        }
        checked = uptimeMillis;
        long lastModified = file.lastModified();
        if (lastModified == stamp) {
            return;
        }
        stamp = lastModified;
        HashMap hashMap = new HashMap();
        HashMap hashMap2 = new HashMap();
        try {
            BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(new FileInputStream(file), StandardCharsets.UTF_8));
            while (true) {
                try {
                    String readLine = bufferedReader.readLine();
                    if (readLine == null) {
                        break;
                    }
                    String[] split = readLine.trim().split("\\s+");
                    if (split.length >= 3) {
                        HashMap hashMap3 = "bind".equals(split[0]) ? hashMap : "bind_sec".equals(split[0]) ? hashMap2 : null;
                        if (hashMap3 != null && (num = NAMES.get(split[2])) != null) {
                            hashMap3.put(split[1], num);
                        }
                    }
                } finally {
                }
            }
            bufferedReader.close();
            HashSet hashSet = new HashSet();
            hashSet.add(68);
            if (hashMap.get("console") != null) {
                hashSet.add((Integer) hashMap.get("console"));
            }
            if (hashMap2.get("console") != null) {
                hashSet.add((Integer) hashMap2.get("console"));
            }
            consoleKeys = hashSet;
            for (Map.Entry entry : hashMap2.entrySet()) {
                hashMap.putIfAbsent((String) entry.getKey(), (Integer) entry.getValue());
            }
            bound = hashMap;
        } catch (Exception unused) {
        }
    }
}
