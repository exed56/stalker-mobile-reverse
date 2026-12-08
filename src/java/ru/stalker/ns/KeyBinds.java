package ru.stalker.ns;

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
    private static final Map<Integer, Integer> FALLBACK;
    static final int KEY_BUY = 141;
    static final int KEY_CHAT = 148;
    static final int KEY_CHAT_TEAM = 149;
    static final int KEY_DETECTOR = 162;
    static final int KEY_RADIO = 151;
    static final int KEY_RIFLE2 = 159;
    static final int KEY_TEAM = 150;
    static final int KEY_VOTE = 145;
    static final int KEY_VOTE_NO = 147;
    static final int KEY_VOTE_YES = 146;
    private static final Map<String, Integer> NAMES;
    private static final boolean NS;
    private static final Map<String, String> NS_ALIAS;
    private static final Map<String, Integer> NS_DEFAULT;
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
        HashMap hashMap2 = new HashMap();
        FALLBACK = hashMap2;
        HashMap hashMap3 = new HashMap();
        NS_DEFAULT = hashMap3;
        HashMap hashMap4 = new HashMap();
        NS_ALIAS = hashMap4;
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
        hashMap.put(38, "laser_on");
        hashMap.put(39, "flashlight");
        hashMap.put(30, "nanosuit_menu");
        hashMap.put(14, "wpn_13");
        hashMap.put(15, "wpn_7");
        hashMap.put(54, "kick_butt");
        hashMap.put(8, "wpn_1");
        hashMap.put(9, "wpn_2");
        hashMap.put(10, "wpn_3");
        hashMap.put(11, "wpn_4");
        hashMap.put(12, "wpn_5");
        hashMap.put(13, "wpn_6");
        Integer valueOf = Integer.valueOf(KEY_RIFLE2);
        hashMap.put(valueOf, "wpn_13");
        hashMap2.put(valueOf, 10);
        Integer valueOf2 = Integer.valueOf(KEY_DETECTOR);
        hashMap.put(valueOf2, "show_detector");
        hashMap2.put(valueOf2, 43);
        hashMap3.put("wpn_13", 14);
        hashMap3.put("wpn_7", 15);
        hashMap4.put("show_detector", "wpn_7");
        hashMap.put(136, "quick_save");
        hashMap.put(137, "quick_load");
        hashMap.put(Integer.valueOf(KEY_BUY), "buy_menu");
        Integer valueOf3 = Integer.valueOf(KEY_VOTE);
        hashMap.put(valueOf3, "vote_begin");
        hashMap2.put(valueOf3, 135);
        Integer valueOf4 = Integer.valueOf(KEY_VOTE_YES);
        hashMap.put(valueOf4, "vote_yes");
        hashMap2.put(valueOf4, 137);
        Integer valueOf5 = Integer.valueOf(KEY_VOTE_NO);
        hashMap.put(valueOf5, "vote_no");
        hashMap2.put(valueOf5, 138);
        Integer valueOf6 = Integer.valueOf(KEY_CHAT);
        hashMap.put(valueOf6, "chat");
        hashMap2.put(valueOf6, 55);
        Integer valueOf7 = Integer.valueOf(KEY_CHAT_TEAM);
        hashMap.put(valueOf7, "chat_team");
        hashMap2.put(valueOf7, 56);
        hashMap.put(Integer.valueOf(KEY_TEAM), "team_menu");
        hashMap2.put(Integer.valueOf(KEY_TEAM), 49);
        hashMap.put(Integer.valueOf(KEY_RADIO), "speech_menu_0");
        hashMap2.put(Integer.valueOf(KEY_RADIO), 31);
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
        NS = true;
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
        if (NS) {
            String str2 = NS_ALIAS.get(str);
            if (str2 != null && !bound.containsKey(str)) {
                str = str2;
            }
            Integer num = bound.get(str);
            if (num != null) {
                return num.intValue();
            }
            Integer num2 = NS_DEFAULT.get(str);
            if (num2 != null) {
                return num2.intValue();
            }
            return FALLBACK.getOrDefault(Integer.valueOf(i), Integer.valueOf(i)).intValue();
        }
        Integer num3 = bound.get(str);
        if (num3 == null) {
            num3 = FALLBACK.getOrDefault(Integer.valueOf(i), Integer.valueOf(i));
        }
        return num3.intValue();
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
