package ru.stalker.anomaly;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BlurMaskFilter;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.DashPathEffect;
import android.graphics.LinearGradient;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffColorFilter;
import android.graphics.RadialGradient;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.SweepGradient;
import android.graphics.drawable.Drawable;
import android.os.SystemClock;
import android.text.TextPaint;
import android.view.MotionEvent;
import android.view.View;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import org.json.JSONArray;
import org.json.JSONObject;
import ru.stalker.anomaly.HubViews;
import ru.stalker.anomaly.SocialViews;

/* loaded from: classes.dex */
final class HubViews {
    private static final Locale RU = new Locale("ru");

    private HubViews() {
    }

    static float px(Context context, float f) {
        return SocialArt.dp(context, f);
    }

    static int gameColor(String str) {
        if ("soc".equals(str)) {
            return -9455704;
        }
        if ("cs".equals(str)) {
            return -8411432;
        }
        if ("anomaly".equals(str)) {
            return -2594982;
        }
        if ("ns".equals(str)) {
            return -5651878;
        }
        return "ts".equals(str) ? -2506342 : -1537732;
    }

    static final class Panel extends Drawable {
        private final boolean accent;
        private final int bottom;
        private final float line;
        private final Paint p;
        private final RectF r;
        private final float rad;
        private int tint;
        private final int top;

        @Override // android.graphics.drawable.Drawable
        public int getOpacity() {
            return -3;
        }

        @Override // android.graphics.drawable.Drawable
        public void setAlpha(int i) {
        }

        @Override // android.graphics.drawable.Drawable
        public void setColorFilter(ColorFilter colorFilter) {
        }

        Panel tint(int i) {
            this.tint = i;
            invalidateSelf();
            return this;
        }

        Panel(Context context, boolean z) {
            this(context, z, -401468912, -234354681);
        }

        Panel(Context context, boolean z, int i, int i2) {
            this.p = new Paint(1);
            this.r = new RectF();
            this.rad = HubViews.px(context, 6.0f);
            this.line = Math.max(1.0f, HubViews.px(context, 1.0f));
            this.accent = z;
            this.top = i;
            this.bottom = i2;
        }

        @Override // android.graphics.drawable.Drawable
        public void draw(Canvas canvas) {
            Rect bounds = getBounds();
            this.r.set(bounds.left + (this.line / 2.0f), bounds.top + (this.line / 2.0f), bounds.right - (this.line / 2.0f), bounds.bottom - (this.line / 2.0f));
            this.p.setStyle(Paint.Style.FILL);
            this.p.setShader(new LinearGradient(0.0f, bounds.top, 0.0f, bounds.bottom, this.top, this.bottom, Shader.TileMode.CLAMP));
            RectF rectF = this.r;
            float f = this.rad;
            canvas.drawRoundRect(rectF, f, f, this.p);
            if (this.tint != 0) {
                this.p.setShader(null);
                this.p.setColor(this.tint);
                RectF rectF2 = this.r;
                float f2 = this.rad;
                canvas.drawRoundRect(rectF2, f2, f2, this.p);
            }
            this.p.setShader(new LinearGradient(0.0f, bounds.top, 0.0f, bounds.top + (this.rad * 4.0f), 419430399, 16777215, Shader.TileMode.CLAMP));
            RectF rectF3 = this.r;
            float f3 = this.rad;
            canvas.drawRoundRect(rectF3, f3, f3, this.p);
            this.p.setShader(null);
            this.p.setStyle(Paint.Style.STROKE);
            this.p.setStrokeWidth(this.line);
            this.p.setColor(this.accent ? -857175748 : this.tint != 0 ? -1998026436 : 1089002688);
            RectF rectF4 = this.r;
            float f4 = this.rad;
            canvas.drawRoundRect(rectF4, f4, f4, this.p);
            this.p.setStyle(Paint.Style.FILL);
        }
    }

    static final class TabBar extends View {
        private static final int[] ICONS = {ru.stalker.soc.R.drawable.anomaly__sc_tg_zone, ru.stalker.soc.R.drawable.anomaly__sc_tg_dossier, ru.stalker.soc.R.drawable.anomaly__sc_tg_top, ru.stalker.soc.R.drawable.anomaly__sc_tg_friends, ru.stalker.soc.R.drawable.anomaly__sc_tg_clans, ru.stalker.soc.R.drawable.anomaly__sc_tg_gifts, ru.stalker.soc.R.drawable.anomaly__sc_tg_contracts, ru.stalker.soc.R.drawable.anomaly__sc_tg_squad};
        final int[] badges;
        private final Bitmap[] icons;
        private final RectF ir;
        Listener listener;
        private final PorterDuffColorFilter off;
        private final PorterDuffColorFilter on;
        private final Paint p;
        private final RectF r;
        int sel;
        private final TextPaint tp;

        interface Listener {
            void onTab(int i);
        }

        TabBar(Context context) {
            super(context);
            this.badges = new int[SocialViews.TopBar.TABS.length];
            this.icons = new Bitmap[ICONS.length];
            this.p = new Paint(3);
            this.tp = new TextPaint(1);
            this.r = new RectF();
            this.ir = new RectF();
            this.on = new PorterDuffColorFilter(-346497, PorterDuff.Mode.SRC_IN);
            this.off = new PorterDuffColorFilter(-5725808, PorterDuff.Mode.SRC_IN);
            int i = 0;
            while (true) {
                int[] iArr = ICONS;
                if (i >= iArr.length) {
                    setClickable(true);
                    return;
                } else {
                    this.icons[i] = SocialArt.bmp(context, iArr[i]);
                    i++;
                }
            }
        }

        private float px(float f) {
            return HubViews.px(getContext(), f);
        }

        @Override // android.view.View
        protected void onMeasure(int i, int i2) {
            setMeasuredDimension(View.MeasureSpec.getSize(i), Math.round(px(50.0f)));
        }

        @Override // android.view.View
        public boolean onTouchEvent(MotionEvent motionEvent) {
            if (motionEvent.getAction() == 1 && this.listener != null) {
                float x = motionEvent.getX();
                float width = getWidth();
                int[] iArr = ICONS;
                int length = (int) (x / (width / iArr.length));
                if (length >= 0 && length < iArr.length) {
                    this.listener.onTab(length);
                }
            }
            super.onTouchEvent(motionEvent);
            return true;
        }

        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Type inference failed for: r8v1 */
        /* JADX WARN: Type inference failed for: r8v15 */
        /* JADX WARN: Type inference failed for: r8v2, types: [android.graphics.MaskFilter, android.graphics.Shader] */
        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            ColorFilter colorFilter;
            ColorFilter colorFilter2;
            float width = getWidth();
            float height = getHeight();
            float f = 3.0f;
            float px = px(3.0f);
            this.p.setShader(new LinearGradient(0.0f, 0.0f, 0.0f, height, -15921908, -16382459, Shader.TileMode.CLAMP));
            canvas.drawRect(0.0f, 0.0f, width, height, this.p);
            ?? r8 = 0;
            this.p.setShader(null);
            this.p.setColor(870877500);
            float f2 = 1.0f;
            Canvas canvas2 = canvas;
            canvas2.drawRect(0.0f, 0.0f, width, Math.max(1.0f, px(1.0f)), this.p);
            float length = (width - px) / ICONS.length;
            this.tp.setTypeface(SocialArt.COND);
            this.tp.setTextSize(px(10.0f));
            this.tp.setLetterSpacing(0.1f);
            this.tp.setTextAlign(Paint.Align.CENTER);
            int i = 0;
            while (i < ICONS.length) {
                boolean z = i == this.sel;
                float f3 = (i * length) + px;
                float f4 = (f3 + length) - px;
                float f5 = (f3 + f4) / 2.0f;
                this.r.set(f3, px(4.0f), f4, height - px(f));
                if (z) {
                    this.p.setShader(new LinearGradient(0.0f, this.r.top, 0.0f, this.r.bottom, 1088981308, 283674940, Shader.TileMode.CLAMP));
                    canvas2.drawRoundRect(this.r, px(5.0f), px(5.0f), this.p);
                    this.p.setShader(r8);
                    this.p.setStyle(Paint.Style.STROKE);
                    this.p.setStrokeWidth(px(1.2f));
                    this.p.setColor(-1537732);
                    this.p.setMaskFilter(new BlurMaskFilter(px(4.0f), BlurMaskFilter.Blur.NORMAL));
                    canvas2.drawRoundRect(this.r, px(5.0f), px(5.0f), this.p);
                    this.p.setMaskFilter(r8);
                    canvas2.drawRoundRect(this.r, px(5.0f), px(5.0f), this.p);
                    this.p.setStyle(Paint.Style.FILL);
                } else {
                    this.p.setShader(new LinearGradient(0.0f, this.r.top, 0.0f, this.r.bottom, -15263979, -15790322, Shader.TileMode.CLAMP));
                    canvas2.drawRoundRect(this.r, px(5.0f), px(5.0f), this.p);
                    this.p.setShader(r8);
                    this.p.setStyle(Paint.Style.STROKE);
                    this.p.setStrokeWidth(Math.max(f2, px(f2)));
                    this.p.setColor(536870911);
                    canvas2.drawRoundRect(this.r, px(5.0f), px(5.0f), this.p);
                    this.p.setStyle(Paint.Style.FILL);
                }
                float px2 = px(22.0f);
                float px3 = this.r.top + px(15.0f);
                float f6 = px2 / 2.0f;
                this.ir.set(f5 - f6, px3 - f6, f5 + f6, f6 + px3);
                if (this.icons[i] != null) {
                    this.p.setColor(-1);
                    this.p.setColorFilter(z ? this.on : this.off);
                    if (z) {
                        this.p.setMaskFilter(new BlurMaskFilter(px(5.0f), BlurMaskFilter.Blur.NORMAL));
                        SocialArt.fit(canvas2, this.icons[i], this.ir, this.p);
                        colorFilter2 = null;
                        this.p.setMaskFilter(null);
                    } else {
                        colorFilter2 = null;
                    }
                    SocialArt.fit(canvas2, this.icons[i], this.ir, this.p);
                    this.p.setColorFilter(colorFilter2);
                    colorFilter = colorFilter2;
                } else {
                    colorFilter = null;
                }
                this.tp.setColor(z ? -346497 : -6515068);
                canvas2.drawText(Lang.t(SocialViews.TopBar.TABS[i]).toUpperCase(HubViews.RU), f5, this.r.bottom - px(6.0f), this.tp);
                int i2 = this.badges[i];
                if (i2 > 0) {
                    SocialViews.drawBadge(canvas2, f5 + (0.7f * px2), px3 - (px2 * 0.35f), i2, this.p, this.tp, getContext());
                }
                i++;
                canvas2 = canvas;
                f2 = 1.0f;
                f = 3.0f;
                r8 = colorFilter;
            }
            this.tp.setTextAlign(Paint.Align.LEFT);
            this.tp.setLetterSpacing(0.0f);
        }
    }

    static final class HubMap extends View {
        private static final String[][] LANDMARKS = {new String[]{"l01_escape", "soc"}, new String[]{"l02_garbage", "soc"}, new String[]{"l03_agroprom", "soc"}, new String[]{"l04_darkvalley", "soc"}, new String[]{"l05_bar", "soc"}, new String[]{"l08_yantar", "soc"}, new String[]{"l07_military", "soc"}, new String[]{"l10_radar", "soc"}, new String[]{"l11_pripyat", "soc"}, new String[]{"l12_stancia", "soc"}, new String[]{"l06_rostok", "soc"}, new String[]{"zaton", "cop"}, new String[]{"jupiter", "cop"}, new String[]{"marsh", "cs"}, new String[]{"red_forest", "cs"}, new String[]{"limansk", "cs"}};
        private long boltAt;
        private final List<Spot> busy;
        boolean clanFlagsAll;
        boolean clanMode;
        private final List<Object[]> clanRaw;
        private final Map<String, Object[]> clans;
        private float downX;
        private boolean dragging;
        boolean emission;
        private final Map<Integer, Bitmap> faces;
        private String focusKey;
        String game;
        float insetL;
        float insetR;
        private final List<RectF> keep;
        float keepBh;
        float keepTLh;
        float keepTLw;
        float keepTRh;
        float keepTRw;
        private float lastOffX;
        private float lastOffY;
        private float lastX;
        Listener listener;
        private final Bitmap map;
        private final Set<String> named;
        private long nextBolt;
        private float offX;
        private float offY;
        Runnable onEmptyTap;
        Runnable onPan;
        private final Map<String, Integer> owners;
        private final Paint p;
        private float pan;
        private final List<JSONObject> peopleAll;
        private final List<RectF> placed;
        private Spot pressed;
        private final RectF r;
        private float scale;
        String selected;
        private final Map<String, Spot> spots;
        private final TextPaint tp;
        private boolean userPanned;

        interface Listener {
            void onLevel(String str, String str2);
        }

        static final class Spot {
            final String game;
            String key;
            final String level;
            final String name;
            final List<JSONObject> people = new ArrayList();
            boolean shown;
            final float x;
            final float y;

            Spot(float f, float f2, String str, String str2, String str3) {
                this.x = f;
                this.y = f2;
                this.game = str;
                this.level = str2;
                this.name = str3;
            }

            String sec() {
                return SocialViews.SectionMap.key(this.game, this.level);
            }
        }

        HubMap(Context context) {
            super(context);
            this.clans = new HashMap();
            this.clanRaw = new ArrayList();
            this.peopleAll = new ArrayList();
            this.lastOffX = Float.NaN;
            this.lastOffY = Float.NaN;
            this.spots = new LinkedHashMap();
            this.faces = new HashMap();
            this.owners = new HashMap();
            this.p = new Paint(3);
            this.tp = new TextPaint(1);
            this.r = new RectF();
            this.nextBolt = SystemClock.uptimeMillis() + 4000;
            this.busy = new ArrayList();
            this.placed = new ArrayList();
            this.keep = new ArrayList();
            this.named = new HashSet();
            this.map = SocialArt.bmp(context, ru.stalker.soc.R.drawable.anomaly__sc_hub_map);
            setClickable(true);
            setPeople(new ArrayList());
        }

        private float px(float f) {
            return HubViews.px(getContext(), f);
        }

        void setPeople(List<JSONObject> list) {
            List<JSONObject> list2 = this.peopleAll;
            if (list != list2) {
                list2.clear();
                this.peopleAll.addAll(list);
            }
            rebuild();
        }

        void setGame(String str) {
            this.game = str;
            rebuild();
        }

        void setClans(List<Object[]> list) {
            this.clanRaw.clear();
            if (list != null) {
                this.clanRaw.addAll(list);
            }
            rebuild();
        }

        static String strip(String str) {
            return str != null ? (str.startsWith("a/") || str.startsWith("n/") || str.startsWith("t/")) ? str.substring(2) : str : str;
        }

        private void rebuild() {
            String optString;
            String sectionOf;
            String str;
            this.spots.clear();
            this.clans.clear();
            if (this.game == null) {
                for (String[] strArr : LANDMARKS) {
                    spot(strArr[1], strArr[0]);
                }
            } else {
                for (SocialViews.SectionMap.Sec sec : SocialViews.SectionMap.SECS) {
                    if (sec.game.equals(this.game)) {
                        spot(this.game, strip(sec.level));
                    }
                }
            }
            for (Object[] objArr : this.clanRaw) {
                String str2 = (String) objArr[0];
                String str3 = this.game;
                if (str3 == null || str3.equals(str2)) {
                    Spot spot = spot(str2, strip(SocialViews.SectionMap.sectionOf(str2, (String) objArr[1])));
                    if (spot != null) {
                        Object[] objArr2 = this.clans.get(spot.key);
                        if (objArr2 == null || (str2.equals(spot.game) && !str2.equals(objArr2[3]))) {
                            this.clans.put(spot.key, new Object[]{objArr[2], objArr[3], objArr[4], str2});
                        } else if (Boolean.TRUE.equals(objArr[4])) {
                            objArr2[2] = Boolean.TRUE;
                        }
                    }
                }
            }
            for (JSONObject jSONObject : this.peopleAll) {
                JSONObject optJSONObject = jSONObject.optJSONObject("online");
                if (optJSONObject != null && "game".equals(optJSONObject.optString("state")) && (sectionOf = SocialViews.SectionMap.sectionOf((optString = optJSONObject.optString("game")), optJSONObject.optString("level", ""))) != null && ((str = this.game) == null || str.equals(optString))) {
                    String strip = strip(sectionOf);
                    Spot spot2 = spot(optString, strip);
                    if (spot2 != null) {
                        if (spot2.people.isEmpty() && !optString.equals(spot2.game)) {
                            spot2 = retag(spot2, optString, strip);
                        }
                        spot2.people.add(jSONObject);
                    }
                }
            }
            invalidate();
        }

        static String keyOfSec(String str) {
            float[] fArr = str == null ? null : SocialViews.LEVEL_POS.get(strip(str));
            if (fArr == null) {
                return null;
            }
            return Math.round(fArr[0] * 40.0f) + ":" + Math.round(fArr[1] * 40.0f);
        }

        void focus(String str) {
            this.focusKey = str;
            invalidate();
        }

        Spot spotByKey(String str) {
            if (str == null) {
                return null;
            }
            return this.spots.get(str);
        }

        float[] screenOf(String str) {
            Spot spotByKey = spotByKey(str);
            if (spotByKey == null || this.scale <= 0.0f) {
                return null;
            }
            return new float[]{sx(spotByKey.x), sy(spotByKey.y)};
        }

        Object[] clanAt(String str) {
            if (str == null) {
                return null;
            }
            return this.clans.get(str);
        }

        static String placeKey(String str, String str2) {
            float[] fArr;
            String sectionOf = SocialViews.SectionMap.sectionOf(str, str2);
            if (sectionOf == null || (fArr = SocialViews.LEVEL_POS.get(strip(sectionOf))) == null) {
                return null;
            }
            return Math.round(fArr[0] * 40.0f) + ":" + Math.round(fArr[1] * 40.0f);
        }

        void setOwners(JSONArray jSONArray) {
            String placeKey;
            this.owners.clear();
            HashMap hashMap = new HashMap();
            if (jSONArray != null) {
                for (int i = 0; i < jSONArray.length(); i++) {
                    JSONObject optJSONObject = jSONArray.optJSONObject(i);
                    if (optJSONObject != null && !optJSONObject.isNull("owner") && (placeKey = placeKey(optJSONObject.optString("game"), optJSONObject.optString("level"))) != null) {
                        JSONArray optJSONArray = optJSONObject.optJSONArray("top");
                        long optLong = (optJSONArray == null || optJSONArray.length() <= 0) ? 0L : optJSONArray.optJSONObject(0).optLong("points");
                        if (!hashMap.containsKey(placeKey) || ((Long) hashMap.get(placeKey)).longValue() < optLong) {
                            hashMap.put(placeKey, Long.valueOf(optLong));
                            this.owners.put(placeKey, Integer.valueOf(SocialArt.FACTION_COLORS[SocialArt.factionIdx(optJSONObject.optString("owner"))]));
                        }
                    }
                }
            }
            invalidate();
        }

        String keyOf(Spot spot) {
            for (Map.Entry<String, Spot> entry : this.spots.entrySet()) {
                if (entry.getValue() == spot) {
                    return entry.getKey();
                }
            }
            return null;
        }

        private Spot spot(String str, String str2) {
            float[] fArr = SocialViews.LEVEL_POS.get(str2);
            if (fArr == null) {
                return null;
            }
            String str3 = Math.round(fArr[0] * 40.0f) + ":" + Math.round(fArr[1] * 40.0f);
            Spot spot = this.spots.get(str3);
            if (spot != null) {
                return spot;
            }
            String key = SocialViews.SectionMap.key(str, str2);
            String nameOf = SocialViews.SectionMap.nameOf(key);
            if (nameOf.equals(key)) {
                nameOf = SocialViews.SectionMap.nameOf(str2);
            }
            Spot spot2 = new Spot(fArr[0], fArr[1], str, str2, nameOf);
            spot2.key = str3;
            this.spots.put(str3, spot2);
            return spot2;
        }

        private Spot retag(Spot spot, String str, String str2) {
            Spot spot2 = new Spot(spot.x, spot.y, str, str2, spot.name);
            spot2.key = spot.key;
            Iterator<Map.Entry<String, Spot>> it = this.spots.entrySet().iterator();
            while (true) {
                if (!it.hasNext()) {
                    break;
                }
                Map.Entry<String, Spot> next = it.next();
                if (next.getValue() == spot) {
                    next.setValue(spot2);
                    break;
                }
            }
            return spot2;
        }

        private Bitmap face(int i) {
            Bitmap bitmap = this.faces.get(Integer.valueOf(i));
            if (bitmap != null) {
                return bitmap;
            }
            Bitmap avatar = SocialArt.avatar(getContext(), i);
            this.faces.put(Integer.valueOf(i), avatar);
            return avatar;
        }

        private float sx(float f) {
            return this.offX + (f * this.map.getWidth() * this.scale);
        }

        private float sy(float f) {
            return this.offY + (f * this.map.getHeight() * this.scale);
        }

        @Override // android.view.View
        public boolean onTouchEvent(MotionEvent motionEvent) {
            Runnable runnable;
            Listener listener;
            int action = motionEvent.getAction();
            if (action == 0) {
                this.pressed = nearest(motionEvent.getX(), motionEvent.getY());
                float x = motionEvent.getX();
                this.lastX = x;
                this.downX = x;
                this.dragging = false;
                getParent().requestDisallowInterceptTouchEvent(true);
            } else if (action == 1) {
                Spot nearest = this.dragging ? null : nearest(motionEvent.getX(), motionEvent.getY());
                if (nearest != null && nearest == this.pressed && (listener = this.listener) != null) {
                    listener.onLevel(nearest.game, nearest.level);
                } else if (nearest == null && !this.dragging && (runnable = this.onEmptyTap) != null) {
                    runnable.run();
                }
                this.pressed = null;
            } else if (action == 2) {
                if (!this.dragging && Math.abs(motionEvent.getX() - this.downX) > px(8.0f)) {
                    this.userPanned = true;
                    this.dragging = true;
                }
                if (this.dragging) {
                    this.pan += motionEvent.getX() - this.lastX;
                    invalidate();
                }
                this.lastX = motionEvent.getX();
            } else if (action == 3) {
                this.pressed = null;
            }
            super.onTouchEvent(motionEvent);
            return true;
        }

        private Spot nearest(float f, float f2) {
            float px = px(32.0f) * px(32.0f);
            Spot spot = null;
            for (Spot spot2 : this.spots.values()) {
                float sx = sx(spot2.x) - f;
                float sy = sy(spot2.y) - f2;
                float f3 = (sx * sx) + (sy * sy);
                if (f3 < px) {
                    spot = spot2;
                    px = f3;
                }
            }
            return spot;
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float f;
            Canvas canvas2;
            float f2;
            float f3;
            float f4;
            int i;
            int i2;
            float f5;
            Iterator<Spot> it;
            char c;
            Iterator<Spot> it2;
            float px;
            float px2;
            long random;
            long j;
            float width = getWidth();
            float height = getHeight();
            if (this.map != null) {
                float f6 = 0.0f;
                if (width <= 0.0f) {
                    return;
                }
                long uptimeMillis = SystemClock.uptimeMillis();
                this.p.setShader(null);
                this.p.setColorFilter(null);
                this.p.setMaskFilter(null);
                this.p.setColor(-16053495);
                canvas.drawRect(0.0f, 0.0f, width, height, this.p);
                float max = Math.max(width * 0.3f, (width - this.insetL) - this.insetR);
                this.scale = Math.max(max / this.map.getWidth(), height / this.map.getHeight());
                float width2 = this.map.getWidth() * this.scale;
                float f7 = 2.0f;
                float f8 = this.insetL + ((max - width2) / 2.0f);
                float min = Math.min(f8, (width - this.insetR) - width2);
                float max2 = Math.max(f8, this.insetL);
                if (this.userPanned) {
                    f = 2.0f;
                } else {
                    Iterator<Spot> it3 = this.spots.values().iterator();
                    float f9 = 0.0f;
                    float f10 = 0.0f;
                    while (it3.hasNext()) {
                        f9 += r8.people.size();
                        f10 += it3.next().x * r8.people.size();
                        f7 = f7;
                    }
                    f = f7;
                    if (f9 > 0.0f) {
                        this.pan = ((this.insetL + (max / f)) - ((f10 / f9) * width2)) - f8;
                    }
                }
                String str = this.focusKey;
                if (str != null) {
                    Spot spot = this.spots.get(str);
                    if (spot != null) {
                        this.pan = ((this.insetL + (max / f)) - (spot.x * width2)) - f8;
                        this.userPanned = true;
                    }
                    this.focusKey = null;
                }
                float max3 = Math.max(min - f8, Math.min(max2 - f8, this.pan));
                this.pan = max3;
                this.offX = f8 + max3;
                float height2 = (height - (this.map.getHeight() * this.scale)) / f;
                this.offY = height2;
                RectF rectF = this.r;
                float f11 = this.offX;
                rectF.set(f11, height2, (this.map.getWidth() * this.scale) + f11, this.offY + (this.map.getHeight() * this.scale));
                this.p.setColor(-1);
                canvas.drawBitmap(this.map, (Rect) null, this.r, this.p);
                float px3 = px(70.0f);
                this.p.setShader(new LinearGradient(this.r.left, 0.0f, this.r.left + px3, 0.0f, -16053495, 723721, Shader.TileMode.CLAMP));
                canvas.drawRect(this.r.left - 1.0f, 0.0f, this.r.left + px3, height, this.p);
                this.p.setShader(new LinearGradient(this.r.right - px3, 0.0f, this.r.right, 0.0f, 723721, -16053495, Shader.TileMode.CLAMP));
                canvas.drawRect(this.r.right - px3, 0.0f, this.r.right + 1.0f, height, this.p);
                this.p.setShader(new LinearGradient(0.0f, 0.0f, 0.0f, px(40.0f), -1727329527, 723721, Shader.TileMode.CLAMP));
                canvas.drawRect(0.0f, 0.0f, width, px(40.0f), this.p);
                this.p.setShader(new LinearGradient(0.0f, height - px(40.0f), 0.0f, height, 723721, -1727329527, Shader.TileMode.CLAMP));
                Shader shader = null;
                boolean z = true;
                canvas.drawRect(0.0f, height - px(40.0f), width, height, this.p);
                this.p.setShader(null);
                if (uptimeMillis > this.nextBolt) {
                    this.boltAt = uptimeMillis;
                    if (this.emission) {
                        random = (long) (Math.random() * 1800.0d);
                        j = 900;
                    } else {
                        random = (long) (Math.random() * 6000.0d);
                        j = 3500;
                    }
                    this.nextBolt = random + j + uptimeMillis;
                }
                float max4 = uptimeMillis - this.boltAt < 450 ? (float) Math.max(0.0d, Math.sin(((uptimeMillis - r1) / 450.0d) * 3.141592653589793d * 3.0d)) : 0.0f;
                if (max4 > 0.0f) {
                    this.p.setShader(new RadialGradient(sx(0.86f), sy(0.12f), width * 0.2f, (((int) (max4 * 96.0f)) << 24) | 16732224, 16732224, Shader.TileMode.CLAMP));
                    canvas.drawRect(0.0f, 0.0f, width, height, this.p);
                    this.p.setShader(null);
                }
                if (this.emission) {
                    this.p.setShader(new RadialGradient(sx(0.85f), sy(0.15f), width * 0.9f, 1723865104, 811599880, Shader.TileMode.CLAMP));
                    canvas2 = canvas;
                    canvas2.drawRect(0.0f, 0.0f, width, height, this.p);
                    f2 = width;
                    f3 = height;
                    this.p.setShader(null);
                } else {
                    canvas2 = canvas;
                    f2 = width;
                    f3 = height;
                }
                float px4 = ((uptimeMillis % 6000) / 6000.0f) * px(24.0f);
                for (Map.Entry<String, Spot> entry : this.spots.entrySet()) {
                    boolean z2 = z;
                    Integer num = this.owners.get(entry.getKey());
                    if (num == null) {
                        z = z2 ? 1 : 0;
                    } else {
                        Spot value = entry.getValue();
                        float f12 = f6;
                        float sx = sx(value.x);
                        float sy = sy(value.y);
                        float px5 = px(50.0f);
                        boolean equals = entry.getKey().equals(this.selected);
                        int intValue = num.intValue() & 16777215;
                        this.p.setShader(new RadialGradient(sx, sy, px5, new int[]{(equals ? -1879048192 : 1879048192) | intValue, intValue | 939524096, intValue}, new float[]{0.0f, 0.7f, 1.0f}, Shader.TileMode.CLAMP));
                        canvas2.drawCircle(sx, sy, px5, this.p);
                        this.p.setShader(shader);
                        this.p.setStyle(Paint.Style.STROKE);
                        this.p.setStrokeWidth(px(equals ? 2.6f : 2.0f));
                        this.p.setColor((-268435456) | intValue);
                        Paint paint = this.p;
                        float px6 = px(7.0f);
                        float px7 = px(5.0f);
                        float[] fArr = new float[2];
                        fArr[0] = px6;
                        fArr[z2 ? 1 : 0] = px7;
                        paint.setPathEffect(new DashPathEffect(fArr, px4));
                        canvas2.drawCircle(sx, sy, 0.78f * px5, this.p);
                        this.p.setPathEffect(null);
                        this.p.setStyle(Paint.Style.FILL);
                        z = z2 ? 1 : 0;
                        f6 = f12;
                        shader = null;
                    }
                }
                boolean z3 = z;
                float f13 = f6;
                float sin = (float) ((Math.sin(uptimeMillis / 520.0d) * 0.5d) + 0.5d);
                if (this.clanMode) {
                    for (Spot spot2 : this.spots.values()) {
                        Object[] objArr = this.clans.get(spot2.key);
                        if (objArr != null) {
                            float sx2 = sx(spot2.x);
                            float sy2 = sy(spot2.y);
                            float px8 = px(24.0f);
                            if (sx2 + px8 >= this.insetL && sx2 - px8 <= f2 - this.insetR) {
                                int intValue2 = ((Integer) objArr[0]).intValue() & 16777215;
                                this.p.setShader(new RadialGradient(sx2, sy2, px8, new int[]{(-2013265920) | intValue2, 1073741824 | intValue2, intValue2}, new float[]{0.0f, 0.65f, 1.0f}, Shader.TileMode.CLAMP));
                                canvas2.drawCircle(sx2, sy2, px8, this.p);
                                this.p.setShader(null);
                            }
                        }
                    }
                }
                this.tp.setTypeface(SocialArt.COND);
                for (Spot spot3 : this.spots.values()) {
                    if (spot3.people.isEmpty() || this.clanMode) {
                        float sx3 = sx(spot3.x);
                        float sy3 = sy(spot3.y);
                        if (sx3 >= this.insetL && sx3 <= f2 - this.insetR && sy3 >= f13 && sy3 <= f3) {
                            Object[] objArr2 = this.clans.get(spot3.key);
                            boolean z4 = (objArr2 != null || this.clanFlagsAll) ? z3 : false;
                            float px9 = px(z4 ? 3.8f : 2.4f);
                            canvas2.save();
                            canvas2.rotate(45.0f, sx3, sy3);
                            if (z4) {
                                this.p.setColor(-804582647);
                                canvas2.drawRect((sx3 - px9) - px(1.6f), (sy3 - px9) - px(1.6f), sx3 + px9 + px(1.6f), sy3 + px9 + px(1.6f), this.p);
                            }
                            this.p.setColor(objArr2 != null ? ((Integer) objArr2[0]).intValue() : z4 ? -1057978060 : 1441827124);
                            canvas2 = canvas;
                            canvas2.drawRect(sx3 - px9, sy3 - px9, sx3 + px9, sy3 + px9, this.p);
                            canvas2.restore();
                        }
                    }
                }
                this.busy.clear();
                if (!this.clanMode) {
                    for (Spot spot4 : this.spots.values()) {
                        if (!spot4.people.isEmpty()) {
                            this.busy.add(spot4);
                        }
                    }
                }
                Collections.sort(this.busy, new Comparator() { // from class: ru.stalker.anomaly.HubViews$HubMap$$ExternalSyntheticLambda0
                    @Override // java.util.Comparator
                    public final int compare(Object obj, Object obj2) {
                        return HubViews.HubMap.lambda$onDraw$0((HubViews.HubMap.Spot) obj, (HubViews.HubMap.Spot) obj2);
                    }
                });
                this.placed.clear();
                this.keep.clear();
                if (this.keepTLw > f13) {
                    List<RectF> list = this.keep;
                    float f14 = this.insetL;
                    f4 = f13;
                    list.add(new RectF(f14, f4, this.keepTLw + f14, this.keepTLh));
                } else {
                    f4 = f13;
                }
                if (this.keepTRw > f4) {
                    List<RectF> list2 = this.keep;
                    float f15 = this.insetR;
                    list2.add(new RectF((f2 - f15) - this.keepTRw, f4, f2 - f15, this.keepTRh));
                }
                if (this.keepBh > f4) {
                    this.keep.add(new RectF(this.insetL, f3 - this.keepBh, f2 - this.insetR, f3));
                }
                Iterator<Spot> it4 = this.busy.iterator();
                while (it4.hasNext()) {
                    it4.next().shown = false;
                }
                Iterator<Spot> it5 = this.busy.iterator();
                while (true) {
                    i = 4;
                    i2 = 10;
                    f5 = 11.0f;
                    if (!it5.hasNext()) {
                        break;
                    }
                    Spot next = it5.next();
                    float sx4 = sx(next.x);
                    float sy4 = sy(next.y);
                    int size = next.people.size();
                    int gameColor = HubViews.gameColor(next.game);
                    float px10 = px(size >= 10 ? 15.0f : size >= 4 ? 13.0f : 11.0f);
                    float f16 = sx4 - px10;
                    if (f16 >= this.insetL) {
                        float f17 = sx4 + px10;
                        if (f17 <= f2 - this.insetR) {
                            float f18 = sy4 - px10;
                            if (f18 >= 0.0f) {
                                float f19 = sy4 + px10;
                                if (f19 <= f3) {
                                    Iterator<RectF> it6 = this.keep.iterator();
                                    while (it6.hasNext()) {
                                        if (it6.next().intersects(f16, f18, f17, f19)) {
                                            break;
                                        }
                                    }
                                    next.shown = z3;
                                    float f20 = px10 * 2.3f;
                                    int i3 = gameColor & 16777215;
                                    Iterator<Spot> it7 = it5;
                                    this.p.setShader(new RadialGradient(sx4, sy4, f20, i3 | (((int) ((48.0f * sin) + 64.0f)) << 24), i3, Shader.TileMode.CLAMP));
                                    canvas2.drawCircle(sx4, sy4, f20, this.p);
                                    this.p.setShader(null);
                                    Object[] objArr3 = this.clans.get(next.key);
                                    this.p.setColor(-16053495);
                                    canvas2.drawCircle(sx4, sy4, px(objArr3 != null ? 5.4f : 2.2f) + px10, this.p);
                                    if (objArr3 != null) {
                                        this.p.setStyle(Paint.Style.STROKE);
                                        this.p.setStrokeWidth(px(2.4f));
                                        this.p.setColor(((Integer) objArr3[0]).intValue());
                                        canvas2.drawCircle(sx4, sy4, px(3.4f) + px10, this.p);
                                        this.p.setStyle(Paint.Style.FILL);
                                    }
                                    this.p.setColor(gameColor);
                                    canvas2.drawCircle(sx4, sy4, px10, this.p);
                                    if (next == this.pressed) {
                                        this.p.setStyle(Paint.Style.STROKE);
                                        this.p.setStrokeWidth(px(2.0f));
                                        this.p.setColor(-1);
                                        canvas2.drawCircle(sx4, sy4, px10 + px(3.5f), this.p);
                                        this.p.setStyle(Paint.Style.FILL);
                                    }
                                    String valueOf = size > 99 ? "99+" : String.valueOf(size);
                                    this.tp.setTextSize(px(size > 99 ? 10.0f : 12.5f));
                                    this.tp.setTextAlign(Paint.Align.CENTER);
                                    this.tp.setColor(-16053495);
                                    canvas2.drawText(valueOf, sx4, sy4 - ((this.tp.descent() + this.tp.ascent()) / 2.0f), this.tp);
                                    this.tp.setTextAlign(Paint.Align.LEFT);
                                    this.placed.add(new RectF(f16 - px(2.0f), f18 - px(2.0f), f17 + px(2.0f), f19 + px(2.0f)));
                                    it5 = it7;
                                    z3 = true;
                                }
                            }
                        }
                    }
                    z3 = true;
                }
                Spot spotByKey = spotByKey(this.selected);
                char c2 = 0;
                if (spotByKey != null) {
                    float sx5 = sx(spotByKey.x);
                    float sy5 = sy(spotByKey.y);
                    int size2 = spotByKey.people.size();
                    if (size2 == 0) {
                        px2 = px(7.0f);
                    } else {
                        px2 = px(size2 >= 10 ? 15.0f : size2 >= 4 ? 13.0f : 11.0f) + px(6.0f);
                    }
                    float px11 = px2 + (px(3.0f) * sin);
                    this.p.setStyle(Paint.Style.STROKE);
                    this.p.setStrokeWidth(px(2.0f));
                    this.p.setColor(-2856);
                    this.p.setShadowLayer(px(6.0f), 0.0f, 0.0f, -346497);
                    canvas2.drawCircle(sx5, sy5, px11, this.p);
                    this.p.clearShadowLayer();
                    float px12 = px11 + px(3.0f);
                    float px13 = px11 + px(9.0f);
                    canvas2.drawLine(sx5 - px13, sy5, sx5 - px12, sy5, this.p);
                    canvas2 = canvas;
                    canvas2.drawLine(sx5 + px12, sy5, sx5 + px13, sy5, this.p);
                    canvas2.drawLine(sx5, sy5 - px13, sx5, sy5 - px12, this.p);
                    canvas2.drawLine(sx5, sy5 + px12, sx5, sy5 + px13, this.p);
                    this.p.setStyle(Paint.Style.FILL);
                }
                this.placed.addAll(this.keep);
                drawClans(canvas2, f2, f3, sin);
                this.tp.setTypeface(SocialArt.COND);
                this.tp.setTextSize(px(11.0f));
                this.tp.setLetterSpacing(0.08f);
                this.named.clear();
                Iterator<Spot> it8 = this.busy.iterator();
                int i4 = 0;
                while (it8.hasNext()) {
                    Spot next2 = it8.next();
                    if (next2.shown) {
                        float sx6 = sx(next2.x);
                        float sy6 = sy(next2.y);
                        int size3 = next2.people.size();
                        float px14 = px(size3 >= i2 ? 15.0f : size3 >= i ? 13.0f : f5);
                        int i5 = i4 + 1;
                        String upperCase = next2.name.toUpperCase(HubViews.RU);
                        if (this.named.add(upperCase)) {
                            float measureText = this.tp.measureText(upperCase) + px(12.0f);
                            float px15 = px(17.0f);
                            int i6 = 0;
                            RectF rectF2 = null;
                            while (i6 < 2 && rectF2 == null) {
                                if (i6 == 0) {
                                    it2 = it8;
                                    px = sy6 + px14 + px(4.0f);
                                } else {
                                    it2 = it8;
                                    px = ((sy6 - px14) - px(4.0f)) - px15;
                                }
                                float f21 = measureText / 2.0f;
                                float f22 = sx6;
                                float f23 = f22 - f21;
                                float f24 = sy6;
                                float f25 = f22 + f21;
                                float f26 = px14;
                                RectF rectF3 = new RectF(f23, px, f25, px + px15);
                                if (rectF3.left >= this.insetL && rectF3.right <= f2 - this.insetR && rectF3.top >= 0.0f && rectF3.bottom <= f3) {
                                    boolean z5 = true;
                                    for (int i7 = 0; i7 < this.placed.size() && z5; i7++) {
                                        if (i7 != i4 && RectF.intersects(this.placed.get(i7), rectF3)) {
                                            z5 = false;
                                        }
                                    }
                                    if (z5) {
                                        rectF2 = rectF3;
                                    }
                                }
                                i6++;
                                it8 = it2;
                                px14 = f26;
                                sx6 = f22;
                                sy6 = f24;
                            }
                            it = it8;
                            if (rectF2 == null) {
                                c = 0;
                            } else {
                                this.placed.add(rectF2);
                                this.p.setColor(-670364919);
                                float f27 = px15 / 2.0f;
                                canvas2.drawRoundRect(rectF2, f27, f27, this.p);
                                this.tp.setColor(i5 == 1 ? -346497 : -1186094);
                                c = 0;
                                canvas2.drawText(upperCase, rectF2.left + px(6.0f), rectF2.centerY() - ((this.tp.descent() + this.tp.ascent()) / 2.0f), this.tp);
                                c2 = c;
                                i4 = i5;
                                it8 = it;
                                i = 4;
                                i2 = 10;
                                f5 = 11.0f;
                            }
                        } else {
                            it = it8;
                            c = c2;
                        }
                        c2 = c;
                        i4 = i5;
                        it8 = it;
                        i = 4;
                        i2 = 10;
                        f5 = 11.0f;
                    }
                }
                if (this.clanFlagsAll || this.clanMode) {
                    this.tp.setTextSize(px(9.5f));
                    this.tp.setLetterSpacing(0.06f);
                    Iterator<Spot> it9 = this.spots.values().iterator();
                    while (it9.hasNext()) {
                        Spot next3 = it9.next();
                        if (next3.people.isEmpty() || this.clanMode) {
                            float sx7 = sx(next3.x);
                            float sy7 = sy(next3.y);
                            if (sx7 >= this.insetL && sx7 <= f2 - this.insetR && sy7 >= 0.0f) {
                                if (sy7 <= f3) {
                                    String upperCase2 = next3.name.toUpperCase(HubViews.RU);
                                    if (!this.named.contains(upperCase2)) {
                                        float measureText2 = this.tp.measureText(upperCase2) + px(10.0f);
                                        float px16 = px(15.0f);
                                        int i8 = 0;
                                        RectF rectF4 = null;
                                        while (i8 < 2 && rectF4 == null) {
                                            float px17 = px(7.0f);
                                            float f28 = i8 == 0 ? sy7 + px17 : (sy7 - px17) - px16;
                                            float f29 = measureText2 / 2.0f;
                                            float f30 = sx7 - f29;
                                            Iterator<Spot> it10 = it9;
                                            float f31 = sx7 + f29;
                                            float f32 = sx7;
                                            RectF rectF5 = new RectF(f30, f28, f31, f28 + px16);
                                            if (rectF5.left >= this.insetL && rectF5.right <= f2 - this.insetR && rectF5.top >= 0.0f && rectF5.bottom <= f3) {
                                                boolean z6 = true;
                                                for (int i9 = 0; i9 < this.placed.size() && z6; i9++) {
                                                    if (RectF.intersects(this.placed.get(i9), rectF5)) {
                                                        z6 = false;
                                                    }
                                                }
                                                if (z6) {
                                                    rectF4 = rectF5;
                                                }
                                            }
                                            i8++;
                                            sx7 = f32;
                                            it9 = it10;
                                        }
                                        Iterator<Spot> it11 = it9;
                                        if (rectF4 != null) {
                                            this.named.add(upperCase2);
                                            this.placed.add(rectF4);
                                            this.p.setColor(-1207235831);
                                            float f33 = px16 / 2.0f;
                                            canvas2.drawRoundRect(rectF4, f33, f33, this.p);
                                            this.tp.setColor(this.clans.get(next3.key) != null ? -2502214 : -5988726);
                                            canvas2.drawText(upperCase2, rectF4.left + px(5.0f), rectF4.centerY() - ((this.tp.descent() + this.tp.ascent()) / 2.0f), this.tp);
                                        }
                                        it9 = it11;
                                    }
                                }
                            }
                        }
                    }
                }
                this.tp.setLetterSpacing(0.0f);
                float f34 = this.offX;
                if (f34 != this.lastOffX || this.offY != this.lastOffY) {
                    this.lastOffX = f34;
                    this.lastOffY = this.offY;
                    Runnable runnable = this.onPan;
                    if (runnable != null) {
                        post(runnable);
                    }
                }
                if (isShown()) {
                    postInvalidateDelayed(33L);
                }
            }
        }

        static /* synthetic */ int lambda$onDraw$0(Spot spot, Spot spot2) {
            return spot2.people.size() - spot.people.size();
        }

        private void drawClans(Canvas canvas, float f, float f2, float f3) {
            float px;
            Bitmap bitmap;
            Iterator<Spot> it;
            boolean z;
            if (this.clans.isEmpty()) {
                return;
            }
            Bitmap res = SocialArt.res(getContext(), "sc_flag");
            Bitmap res2 = SocialArt.res(getContext(), "sc_tg_war");
            Iterator<Spot> it2 = this.spots.values().iterator();
            while (it2.hasNext()) {
                Spot next = it2.next();
                Object[] objArr = this.clans.get(next.key);
                if (objArr != null) {
                    int size = this.clanMode ? 0 : next.people.size();
                    if (size <= 0 || next.shown) {
                        if (size != 0 || this.clanFlagsAll || this.clanMode) {
                            float sx = sx(next.x);
                            float sy = sy(next.y);
                            if (sx >= this.insetL && sx <= f - this.insetR && sy >= 0.0f && sy <= f2) {
                                if (size == 0) {
                                    px = px(5.0f);
                                } else {
                                    px = px(size >= 10 ? 15.0f : size >= 4 ? 13.0f : 11.0f) + px(4.0f);
                                }
                                int intValue = ((Integer) objArr[0]).intValue();
                                float px2 = px(size != 0 ? 15.0f : 13.0f);
                                float f4 = (0.35f * px) + sx;
                                float f5 = sy - px;
                                RectF rectF = new RectF(f4, (f5 - px2) + px(2.0f), px2 + f4, f5 + px(2.0f));
                                if (res != null) {
                                    this.p.setColor(-1);
                                    this.p.setShadowLayer(px(3.0f), 0.0f, 0.0f, -301989888);
                                    SocialArt.tinted(canvas, res, rectF, intValue, this.p);
                                    this.p.clearShadowLayer();
                                }
                                RectF rectF2 = new RectF(rectF);
                                String str = "[" + String.valueOf(objArr[1]) + "]";
                                this.tp.setTypeface(SocialArt.COND);
                                this.tp.setTextSize(px(this.clanMode ? 11.0f : 9.0f));
                                float measureText = this.tp.measureText(str);
                                if (this.clanMode) {
                                    bitmap = res;
                                    it = it2;
                                    RectF rectF3 = new RectF(rectF.right, rectF.top, rectF.right + px(1.0f) + measureText, rectF.bottom);
                                    Iterator<RectF> it3 = this.placed.iterator();
                                    while (it3.hasNext()) {
                                        if (RectF.intersects(it3.next(), rectF3)) {
                                            z = false;
                                            break;
                                        }
                                    }
                                } else {
                                    bitmap = res;
                                    it = it2;
                                }
                                z = true;
                                if ((this.clanFlagsAll || this.clanMode) && z) {
                                    this.tp.setLetterSpacing(0.04f);
                                    float measureText2 = this.tp.measureText(str);
                                    float px3 = rectF.right + px(1.0f);
                                    float centerY = rectF.centerY() - ((this.tp.descent() + this.tp.ascent()) / 2.0f);
                                    this.tp.setShadowLayer(px(3.0f), 0.0f, 0.0f, -16777216);
                                    this.tp.setColor(intValue);
                                    canvas.drawText(str, px3, centerY, this.tp);
                                    this.tp.clearShadowLayer();
                                    this.tp.setLetterSpacing(0.0f);
                                    rectF2.right = px3 + measureText2;
                                }
                                if (Boolean.TRUE.equals(objArr[2])) {
                                    float px4 = px(7.5f);
                                    float f6 = (sx - (px * 0.55f)) - px4;
                                    float px5 = (f5 - px4) + px(3.0f);
                                    this.p.setColor(-16053495);
                                    canvas.drawCircle(f6, px5, px(1.5f) + px4, this.p);
                                    this.p.setColor((((int) ((79.0f * f3) + 176.0f)) << 24) | 14172202);
                                    canvas.drawCircle(f6, px5, px4, this.p);
                                    float f7 = 0.68f * px4;
                                    RectF rectF4 = new RectF(f6 - f7, px5 - f7, f6 + f7, f7 + px5);
                                    if (res2 != null) {
                                        this.p.setColor(-1);
                                        SocialArt.tinted(canvas, res2, rectF4, -3872, this.p);
                                    } else {
                                        this.tp.setTextSize(px(10.0f));
                                        this.tp.setTextAlign(Paint.Align.CENTER);
                                        this.tp.setColor(-3872);
                                        canvas.drawText("!", f6, px5 - ((this.tp.descent() + this.tp.ascent()) / 2.0f), this.tp);
                                        this.tp.setTextAlign(Paint.Align.LEFT);
                                    }
                                    rectF2.union(f6 - px4, px5 - px4, f6 + px4, px5 + px4);
                                }
                                this.placed.add(rectF2);
                                res = bitmap;
                                it2 = it;
                            }
                        }
                    }
                }
            }
        }

        private void label(Canvas canvas, String str, float f, float f2, int i, float f3) {
            this.tp.setTextSize(f3);
            this.tp.setLetterSpacing(0.1f);
            this.tp.setTextAlign(Paint.Align.CENTER);
            this.tp.setColor(-268435456);
            this.tp.setMaskFilter(new BlurMaskFilter(px(3.5f), BlurMaskFilter.Blur.NORMAL));
            canvas.drawText(str, f, f2, this.tp);
            canvas.drawText(str, f, f2, this.tp);
            this.tp.setMaskFilter(null);
            this.tp.setColor(i);
            canvas.drawText(str, f, f2, this.tp);
            this.tp.setTextAlign(Paint.Align.LEFT);
            this.tp.setLetterSpacing(0.0f);
        }
    }

    static final class LevelRing extends View {
        String caption;
        int level;
        private final Paint p;
        int perLevel;
        private final RectF r;
        private final TextPaint tp;
        long xp;

        LevelRing(Context context) {
            super(context);
            this.level = 1;
            this.p = new Paint(1);
            this.tp = new TextPaint(1);
            this.r = new RectF();
        }

        private float px(float f) {
            return HubViews.px(getContext(), f);
        }

        static long levelStart(int i) {
            return Math.round(Math.pow(Math.max(0, i - 1), 1.75d) * 100.0d);
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            long levelStart;
            long j;
            Canvas canvas2;
            String str;
            float width = getWidth();
            float height = getHeight();
            float min = Math.min(width, height);
            float f = width / 2.0f;
            float f2 = height / 2.0f;
            int i = this.perLevel;
            long levelStart2 = i > 0 ? this.level * i : levelStart(this.level);
            int i2 = this.perLevel;
            if (i2 > 0) {
                if (this.level < 50) {
                    levelStart = i2 + levelStart2;
                    j = levelStart;
                }
                j = levelStart2;
            } else {
                int i3 = this.level;
                if (i3 < 100) {
                    levelStart = levelStart(i3 + 1);
                    j = levelStart;
                }
                j = levelStart2;
            }
            float max = j > levelStart2 ? Math.max(0.0f, Math.min(1.0f, (this.xp - levelStart2) / (j - levelStart2))) : 1.0f;
            float f3 = 0.075f * min;
            float px = ((min / 2.0f) - f3) - px(3.0f);
            this.r.set(f - px, f2 - px, f + px, f2 + px);
            this.p.setShader(new RadialGradient(f, f2, px, -15395825, -16119288, Shader.TileMode.CLAMP));
            canvas.drawCircle(f, f2, px + (f3 / 2.0f), this.p);
            this.p.setShader(null);
            this.p.setStyle(Paint.Style.STROKE);
            this.p.setStrokeCap(Paint.Cap.ROUND);
            this.p.setStrokeWidth(f3);
            this.p.setColor(654311423);
            canvas.drawArc(this.r, -90.0f, 360.0f, false, this.p);
            if (max > 0.0f) {
                SweepGradient sweepGradient = new SweepGradient(f, f2, new int[]{-6663142, -346497, -6663142}, (float[]) null);
                Matrix matrix = new Matrix();
                matrix.setRotate(-90.0f, f, f2);
                sweepGradient.setLocalMatrix(matrix);
                this.p.setShader(sweepGradient);
                this.p.setMaskFilter(new BlurMaskFilter(px(5.0f), BlurMaskFilter.Blur.NORMAL));
                float f4 = max * 360.0f;
                canvas.drawArc(this.r, -90.0f, f4, false, this.p);
                this.p.setMaskFilter(null);
                canvas2 = canvas;
                canvas2.drawArc(this.r, -90.0f, f4, false, this.p);
                this.p.setShader(null);
            } else {
                canvas2 = canvas;
            }
            this.p.setStyle(Paint.Style.FILL);
            this.tp.setTypeface(SocialArt.COND);
            this.tp.setTextAlign(Paint.Align.CENTER);
            this.tp.setLetterSpacing(0.18f);
            this.tp.setTextSize(0.095f * min);
            this.tp.setColor(-7567756);
            String str2 = this.caption;
            if (str2 == null) {
                str2 = "УРОВЕНЬ";
            }
            canvas2.drawText(Lang.t(str2), f, f2 - (0.15f * min), this.tp);
            this.tp.setLetterSpacing(0.0f);
            this.tp.setTextSize(0.33f * min);
            this.tp.setColor(-1846292);
            canvas2.drawText(String.valueOf(this.level), f, (0.12f * min) + f2, this.tp);
            this.tp.setTextSize(0.085f * min);
            this.tp.setColor(-6515068);
            if (j <= levelStart2) {
                str = Lang.t("МАКС.");
            } else {
                str = ShopPage.fmt(this.xp - levelStart2) + " / " + ShopPage.fmt(j - levelStart2);
            }
            canvas2.drawText(str, f, f2 + (min * 0.26f), this.tp);
            this.tp.setTextAlign(Paint.Align.LEFT);
        }
    }

    static String frameKey(JSONObject jSONObject) {
        JSONObject optJSONObject = jSONObject == null ? null : jSONObject.optJSONObject("look");
        String optString = (optJSONObject == null || optJSONObject.isNull("frame")) ? null : optJSONObject.optString("frame", null);
        if (optString == null || optString.isEmpty()) {
            return null;
        }
        return optString;
    }

    static Bitmap frameOf(Context context, JSONObject jSONObject) {
        JSONObject optJSONObject = jSONObject == null ? null : jSONObject.optJSONObject("look");
        String optString = (optJSONObject == null || optJSONObject.isNull("frame")) ? null : optJSONObject.optString("frame", null);
        if (optString == null || optString.isEmpty()) {
            return null;
        }
        return SocialArt.res(context, "sc_" + optString);
    }

    static int nickColor(JSONObject jSONObject, int i) {
        String str = null;
        JSONObject optJSONObject = jSONObject == null ? null : jSONObject.optJSONObject("look");
        if (optJSONObject != null && !optJSONObject.isNull("color")) {
            str = optJSONObject.optString("color", null);
        }
        if (str != null && !str.isEmpty()) {
            try {
                return Integer.parseInt(str.replace("#", ""), 16) | (-16777216);
            } catch (NumberFormatException unused) {
            }
        }
        return i;
    }

    static String titleOf(JSONObject jSONObject) {
        JSONObject optJSONObject = jSONObject == null ? null : jSONObject.optJSONObject("look");
        String optString = (optJSONObject == null || optJSONObject.isNull("title")) ? null : optJSONObject.optString("title", null);
        if (optString == null || optString.isEmpty()) {
            return null;
        }
        return optString;
    }

    static void drawFrame(Canvas canvas, Bitmap bitmap, RectF rectF, Paint paint) {
        if (bitmap == null) {
            return;
        }
        float centerX = rectF.centerX();
        float centerY = rectF.centerY();
        float width = (rectF.width() * 1.42f) / 2.0f;
        float height = (rectF.height() * 1.42f) / 2.0f;
        RectF rectF2 = new RectF(centerX - width, centerY - height, centerX + width, centerY + height);
        paint.setColor(-1);
        SocialArt.fit(canvas, bitmap, rectF2, paint);
    }

    static Bitmap locArt(Context context, String str) {
        if (str == null || str.isEmpty()) {
            return null;
        }
        String lowerCase = str.toLowerCase(Locale.ROOT);
        String[][] strArr = {new String[]{"escape", "escape"}, new String[]{"y04_pole", "escape"}, new String[]{"garbage", "garbage"}, new String[]{"trucks", "garbage"}, new String[]{"agro", "agroprom"}, new String[]{"darkvalley", "darkvalley"}, new String[]{"labx18", "darkvalley"}, new String[]{"darkscape", "darkvalley"}, new String[]{"bar", "bar"}, new String[]{"rostok", "wild"}, new String[]{"yantar", "yantar"}, new String[]{"brainlab", "yantar"}, new String[]{"military", "military"}, new String[]{"radar", "radar"}, new String[]{"bunker", "radar"}, new String[]{"red_forest", "redforest"}, new String[]{"limansk", "limansk"}, new String[]{"hospital", "pripyat"}, new String[]{"labx8", "pripyat"}, new String[]{"pripyat", "pripyat"}, new String[]{"stancia", "chnpp"}, new String[]{"sarcofag", "chnpp"}, new String[]{"monolith", "chnpp"}, new String[]{"generators", "chnpp"}, new String[]{"warlab", "chnpp"}, new String[]{"zaton", "zaton"}, new String[]{"jupiter", "jupiter"}, new String[]{"marsh", "marsh"}, new String[]{"deadcity", "deadcity"}};
        for (int i = 0; i < 29; i++) {
            String[] strArr2 = strArr[i];
            if (lowerCase.contains(strArr2[0])) {
                return SocialArt.res(context, "sc_loc_" + strArr2[1]);
            }
        }
        return null;
    }
}
