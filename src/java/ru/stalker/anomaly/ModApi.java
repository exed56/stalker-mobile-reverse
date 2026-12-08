package ru.stalker.anomaly;

import android.content.Context;
import java.io.File;
import java.io.IOException;
import java.util.HashMap;
import java.util.Map;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;
import ru.stalker.anomaly.ShopApi;

/* loaded from: classes.dex */
final class ModApi {
    private ModApi() {
    }

    static final class Stat {
        final int[] dist = new int[5];
        int downloads;
        boolean installed;
        int mine;
        double rating;
        int votes;

        Stat() {
        }
    }

    static Map<String, Stat> stats(Context context, File file) throws IOException {
        ShopApi.Reply reply = ShopApi.get(file, "mods?w=" + ShopApi.wallet(context));
        if (!reply.ok()) {
            throw new IOException("сервер ответил " + reply.code);
        }
        HashMap hashMap = new HashMap();
        JSONObject optJSONObject = reply.body.optJSONObject("mods");
        if (optJSONObject != null) {
            JSONArray names = optJSONObject.names();
            for (int i = 0; names != null && i < names.length(); i++) {
                String optString = names.optString(i);
                JSONObject optJSONObject2 = optJSONObject.optJSONObject(optString);
                if (optJSONObject2 != null) {
                    hashMap.put(optString, parse(optJSONObject2));
                }
            }
        }
        return hashMap;
    }

    static Stat installed(Context context, File file, String str, String str2) throws IOException {
        JSONObject body = body(context, str);
        if (str2 == null) {
            str2 = "";
        }
        try {
            body.put("version", str2);
        } catch (JSONException unused) {
        }
        ShopApi.Reply post = ShopApi.post(file, "mods/installed", body);
        if (!post.ok()) {
            throw new IOException("сервер ответил " + post.code);
        }
        JSONObject optJSONObject = post.body.optJSONObject("stat");
        if (optJSONObject == null) {
            return null;
        }
        return parse(optJSONObject);
    }

    static Stat rate(Context context, File file, String str, String str2, int i) throws IOException {
        JSONObject body = body(context, str);
        try {
            body.put("stars", i);
        } catch (JSONException unused) {
        }
        ShopApi.Reply post = ShopApi.post(file, "mods/rate", body);
        if (post.code == 409) {
            installed(context, file, str, str2);
            post = ShopApi.post(file, "mods/rate", body(context, str, i));
        }
        if (post.code == 429) {
            throw new IOException("слишком часто, попробуйте позже");
        }
        if (!post.ok()) {
            throw new IOException("сервер ответил " + post.code);
        }
        JSONObject optJSONObject = post.body.optJSONObject("stat");
        if (optJSONObject == null) {
            return null;
        }
        return parse(optJSONObject);
    }

    private static JSONObject body(Context context, String str, int i) {
        JSONObject body = body(context, str);
        try {
            body.put("stars", i);
        } catch (JSONException unused) {
        }
        return body;
    }

    private static JSONObject body(Context context, String str) {
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put("w", ShopApi.wallet(context));
            jSONObject.put("mod", str);
        } catch (JSONException unused) {
        }
        return jSONObject;
    }

    private static Stat parse(JSONObject jSONObject) {
        Stat stat = new Stat();
        stat.downloads = jSONObject.optInt("downloads");
        stat.votes = jSONObject.optInt("votes");
        stat.mine = jSONObject.optInt("mine");
        stat.rating = jSONObject.optDouble("rating", 0.0d);
        stat.installed = jSONObject.optBoolean("installed");
        JSONArray optJSONArray = jSONObject.optJSONArray("dist");
        for (int i = 0; optJSONArray != null && i < 5 && i < optJSONArray.length(); i++) {
            stat.dist[i] = optJSONArray.optInt(i);
        }
        return stat;
    }
}
