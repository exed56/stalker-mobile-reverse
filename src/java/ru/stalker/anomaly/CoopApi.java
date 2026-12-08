package ru.stalker.anomaly;

import android.content.Context;
import java.io.UnsupportedEncodingException;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/* loaded from: classes.dex */
final class CoopApi {
    static final String PREF_BOTS = "mp_bots";
    static final String RELAY = "stalker-mobile.ru:5450";

    CoopApi() {
    }

    static String engineArgs(Context context, String str, String str2) {
        return engineArgs(context, str, str2, null);
    }

    static String engineArgs(Context context, String str, String str2, String str3) {
        String str4;
        String[] mpMode = mpMode(str3);
        if (mpMode != null) {
            String latinName = latinName(str2);
            String str5 = " -mp_mode:" + mpMode[0];
            if ("host".equals(str)) {
                return " -coop_host" + str5 + botsArg(context) + " -start server(" + mpMode[1] + "/" + mpMode[0] + "/ver=1.0" + arenaLimits(mpMode) + ") client(localhost/name=" + latinName + ")";
            }
            return " -mp_guest" + str5 + " -start client(127.0.0.1/port=" + CoopTunnel.guestPort(context) + "/name=" + latinName + ")";
        }
        String nickHex = nickHex(str2);
        if (nickHex.isEmpty()) {
            str4 = "";
        } else {
            str4 = " -coop_name " + nickHex;
        }
        if ("host".equals(str)) {
            return " -coop_host" + str4;
        }
        return str4 + " -start client(127.0.0.1/port=" + CoopTunnel.guestPort(context) + "/name=stalker)";
    }

    static String arenaLimits(String[] strArr) {
        return ("tdm".equals(strArr[0]) ? "/fraglimit=250" : "/fraglimit=30").concat("/timelimit=20");
    }

    static String botsArg(Context context) {
        return context.getSharedPreferences("launcher_anomaly", 4).getBoolean(PREF_BOTS, true) ? " -mp_bots:30" : "";
    }

    static String[] mpMode(String str) {
        if (str == null) {
            return null;
        }
        Matcher matcher = Pattern.compile("(dm|tdm):(zaton|l02_garbage)").matcher(str);
        if (matcher.matches()) {
            return new String[]{matcher.group(1), matcher.group(2)};
        }
        return null;
    }

    static String latinName(String str) {
        String[] strArr = {"a", "b", "v", "g", "d", "e", "zh", "z", "i", "y", "k", "l", "m", "n", "o", "p", "r", "s", "t", "u", "f", "h", "c", "ch", "sh", "sch", "", "y", "", "e", "yu", "ya"};
        StringBuilder sb = new StringBuilder();
        for (char c : (str == null ? "" : str.trim()).toCharArray()) {
            char lowerCase = Character.toLowerCase(c);
            if (lowerCase >= 1072 && lowerCase <= 1103) {
                String str2 = strArr[lowerCase - 1072];
                if (!str2.isEmpty() && Character.isUpperCase(c)) {
                    str2 = Character.toUpperCase(str2.charAt(0)) + str2.substring(1);
                }
                sb.append(str2);
            } else if (lowerCase == 1105) {
                sb.append(Character.isUpperCase(c) ? "E" : "e");
            } else if ((c >= 'a' && c <= 'z') || ((c >= 'A' && c <= 'Z') || ((c >= '0' && c <= '9') || c == '_' || c == '-'))) {
                sb.append(c);
            } else if (c == ' ' && sb.length() > 0 && sb.charAt(sb.length() - 1) != '_') {
                sb.append('_');
            }
        }
        String substring = sb.length() > 20 ? sb.substring(0, 20) : sb.toString();
        return substring.isEmpty() ? "stalker" : substring;
    }

    static String nickHex(String str) {
        if (str == null) {
            return "";
        }
        String trim = str.trim();
        if (trim.length() > 24) {
            trim = trim.substring(0, 24);
        }
        StringBuilder sb = new StringBuilder();
        try {
            for (byte b : trim.getBytes("windows-1251")) {
                if (b != 63 || trim.indexOf(63) >= 0) {
                    sb.append(String.format("%02x", Integer.valueOf(b & 255)));
                }
            }
        } catch (UnsupportedEncodingException unused) {
        }
        return sb.toString();
    }
}
