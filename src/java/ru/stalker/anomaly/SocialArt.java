package ru.stalker.anomaly;

import android.app.Activity;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffColorFilter;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.util.LruCache;
import android.util.TypedValue;
import android.view.View;
import android.view.ViewGroup;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.util.Collections;
import java.util.HashSet;
import java.util.Set;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/* loaded from: classes.dex */
final class SocialArt {
    static final int ALL_PORTRAITS = 230;
    static final int AMBER = -1537732;
    static final int AMBER_HI = -346497;
    static final int CREAM = -1846292;
    static final int CUSTOM_BASE = 100000;
    static final int DIM = -7567756;
    static final int GREEN = -9708437;
    static final int INK = -15068666;
    static final int PORTRAITS = 230;
    static final int RED = -1748161;
    static final int TEAL = -11347768;
    static final int TEXT = -3949624;
    static final int YELLOW = -2050987;
    static final Typeface COND = Typeface.create("sans-serif-condensed", 1);
    static final Typeface COND_REG = Typeface.create("sans-serif-condensed", 0);
    static final Typeface COND_IT = Typeface.create(Typeface.create("sans-serif-condensed", 0), 2);
    static final String[] FACTIONS = {"loner", "duty", "freedom", "clearsky", "mercs", "scientists", "military", "bandits", "monolith"};
    static final String[] FACTION_NAMES = {"Одиночки", "Долг", "Свобода", "Чистое небо", "Наёмники", "Учёные", "Военные", "Бандиты", "Монолит"};
    static final int[] FACTION_COLORS = {-2052048, -2537413, -9712811, -11886368, -7693648, -11876160, -5727656, -5211558, -4142888};
    private static final int[] FACTION_RES = {ru.stalker.soc.R.drawable.anomaly__sc_fac_loner, ru.stalker.soc.R.drawable.anomaly__sc_fac_duty, ru.stalker.soc.R.drawable.anomaly__sc_fac_freedom, ru.stalker.soc.R.drawable.anomaly__sc_fac_clearsky, ru.stalker.soc.R.drawable.anomaly__sc_fac_mercs, ru.stalker.soc.R.drawable.anomaly__sc_fac_scientists, ru.stalker.soc.R.drawable.anomaly__sc_fac_military, ru.stalker.soc.R.drawable.anomaly__sc_fac_bandits, ru.stalker.soc.R.drawable.anomaly__sc_fac_monolith};
    static final int[] SYMBOLS = {ru.stalker.soc.R.drawable.anomaly__sc_cl_wolf, ru.stalker.soc.R.drawable.anomaly__sc_cl_skull, ru.stalker.soc.R.drawable.anomaly__sc_cl_rifles, ru.stalker.soc.R.drawable.anomaly__sc_cl_rad, ru.stalker.soc.R.drawable.anomaly__sc_cl_raven, ru.stalker.soc.R.drawable.anomaly__sc_cl_bear, ru.stalker.soc.R.drawable.anomaly__sc_cl_eagle, ru.stalker.soc.R.drawable.anomaly__sc_cl_spiral, ru.stalker.soc.R.drawable.anomaly__sc_cl_mask, ru.stalker.soc.R.drawable.anomaly__sc_cl_knife, ru.stalker.soc.R.drawable.anomaly__sc_cl_bolt, ru.stalker.soc.R.drawable.anomaly__sc_cl_flame, ru.stalker.soc.R.drawable.anomaly__sc_cl_eye, ru.stalker.soc.R.drawable.anomaly__sc_cl_star, ru.stalker.soc.R.drawable.anomaly__sc_cl_crown, ru.stalker.soc.R.drawable.anomaly__sc_cl_scorpion, ru.stalker.soc.R.drawable.anomaly__sc_cl_boar, ru.stalker.soc.R.drawable.anomaly__sc_cl_compass, ru.stalker.soc.R.drawable.anomaly__sc_cl_chimera, ru.stalker.soc.R.drawable.anomaly__sc_cl_bloodsucker, ru.stalker.soc.R.drawable.anomaly__sc_cl_artefact, ru.stalker.soc.R.drawable.anomaly__sc_cl_gasmask, ru.stalker.soc.R.drawable.anomaly__sc_cl_sarcophagus, ru.stalker.soc.R.drawable.anomaly__sc_cl_detector, ru.stalker.soc.R.drawable.anomaly__sc_cl_controller, ru.stalker.soc.R.drawable.anomaly__sc_cl_anomaly, ru.stalker.soc.R.drawable.anomaly__sc_cl_shield, ru.stalker.soc.R.drawable.anomaly__sc_cl_grenade};
    static final int[] CLAN_FRAMES = {0, -4688838, -3617322, -1523638, -6659360, -2078662};
    static final String[] CLAN_FRAME_NAMES = {"Без рамки", "Бронза", "Серебро", "Золото", "Пси-волна", "Выброс"};
    static final int[] CLAN_COLORS = {-2052048, -2076612, -9712811, -11886368, -5213984, -11876160, -2065872, -2039584, -2536822, -6639552, -10847520, -3628944, -12537712, -2043840, -6645094, -38320, -7594194, -11637969, -6008022, -9466714, -14702982, -3562773, -2506610, -7350542, -11907499, -12783416};
    private static final int[] AVATARS = {ru.stalker.soc.R.drawable.anomaly__sc_av01, ru.stalker.soc.R.drawable.anomaly__sc_av02, ru.stalker.soc.R.drawable.anomaly__sc_av03, ru.stalker.soc.R.drawable.anomaly__sc_av04, ru.stalker.soc.R.drawable.anomaly__sc_av05, ru.stalker.soc.R.drawable.anomaly__sc_av06, ru.stalker.soc.R.drawable.anomaly__sc_av07, ru.stalker.soc.R.drawable.anomaly__sc_av08, ru.stalker.soc.R.drawable.anomaly__sc_av09, ru.stalker.soc.R.drawable.anomaly__sc_av10, ru.stalker.soc.R.drawable.anomaly__sc_av11, ru.stalker.soc.R.drawable.anomaly__sc_av12, ru.stalker.soc.R.drawable.anomaly__sc_av13, ru.stalker.soc.R.drawable.anomaly__sc_av14, ru.stalker.soc.R.drawable.anomaly__sc_av15, ru.stalker.soc.R.drawable.anomaly__sc_av16, ru.stalker.soc.R.drawable.anomaly__sc_av17, ru.stalker.soc.R.drawable.anomaly__sc_av18, ru.stalker.soc.R.drawable.anomaly__sc_av19, ru.stalker.soc.R.drawable.anomaly__sc_av20, ru.stalker.soc.R.drawable.anomaly__sc_av21, ru.stalker.soc.R.drawable.anomaly__sc_av22, ru.stalker.soc.R.drawable.anomaly__sc_av23, ru.stalker.soc.R.drawable.anomaly__sc_av24, ru.stalker.soc.R.drawable.anomaly__sc_av25, ru.stalker.soc.R.drawable.anomaly__sc_av26, ru.stalker.soc.R.drawable.anomaly__sc_av27, ru.stalker.soc.R.drawable.anomaly__sc_av28, ru.stalker.soc.R.drawable.anomaly__sc_av29, ru.stalker.soc.R.drawable.anomaly__sc_av30};
    static final int[] WINDOW = {ru.stalker.soc.R.drawable.anomaly__sc_ui_window, 80, 80, 80, 80};
    static final int[] CARD = {ru.stalker.soc.R.drawable.anomaly__sc_ui_card, 50, 50, 50, 50};
    static final int[] TOPBAR = {ru.stalker.soc.R.drawable.anomaly__sc_ui_topbar, 100, 40, 100, 45};
    static final int[] INPUT = {ru.stalker.soc.R.drawable.anomaly__sc_ui_input, 80, 55, 80, 55};
    private static final LruCache<Integer, Bitmap> cache = new LruCache<Integer, Bitmap>(41943040) { // from class: ru.stalker.anomaly.SocialArt.1
        /* JADX INFO: Access modifiers changed from: protected */
        @Override // android.util.LruCache
        public int sizeOf(Integer num, Bitmap bitmap) {
            return bitmap.getByteCount();
        }
    };
    private static final LruCache<Integer, Bitmap> customs = new LruCache<Integer, Bitmap>(12582912) { // from class: ru.stalker.anomaly.SocialArt.2
        /* JADX INFO: Access modifiers changed from: protected */
        @Override // android.util.LruCache
        public int sizeOf(Integer num, Bitmap bitmap) {
            return bitmap.getByteCount();
        }
    };
    private static final Set<Integer> loading = Collections.synchronizedSet(new HashSet());
    private static final ExecutorService avIo = Executors.newSingleThreadExecutor();
    static final String RES_PKG = SocialArt.class.getPackage().getName();
    static final int[] RANK_FROM = {1, 5, 10, 20, 35, 55, 80};
    static final String[] RANK_NAMES = {"Новичок", "Опытный", "Ветеран", "Эксперт", "Мастер", "Легенда", "Хозяин Зоны"};
    private static final String[][] MEDAL_FALLBACK = {new String[]{"cs_marsh", "explorer_soc"}, new String[]{"cs_marsh_all", "collector"}, new String[]{"cs_cordon", "soc_blockpost"}, new String[]{"cs_fence", "soc_secret"}, new String[]{"cs_yantar", "soc_yantar"}, new String[]{"cs_military", "mil50"}, new String[]{"cs_tower", "soc_radar"}, new String[]{"cs_bridge", "soc_defend"}, new String[]{"cs_limansk", "cop_underpass"}, new String[]{"cs_hospital", "soc_pripyat"}, new String[]{"cs_chaes", "soc_stancia2"}, new String[]{"cs_strelok", "soc_ghost"}, new String[]{"cs_duty", "dolg25"}, new String[]{"cs_freedom", "freedom25"}, new String[]{"cs_diggers", "soc_agro_docs"}, new String[]{"cs_stash", "soc_cache"}, new String[]{"cs_sidor", "courier"}, new String[]{"cs_lebedev", "soc_leaders"}, new String[]{"cs_sakharov", "cop_hitech"}, new String[]{"cs_forester", "hunter"}, new String[]{"cs_heli", "cop_evac"}, new String[]{"cs_pda", "cop_duty_pda"}, new String[]{"cs_compass", "cop_compass"}, new String[]{"cs_commandant", "cop_kingpin"}, new String[]{"cs_heavy_outfit", "veteran"}, new String[]{"explorer_anomaly", "explorer_soc"}, new String[]{"greh25", "mono50"}, new String[]{"isg10", "mil50"}, new String[]{"an_miracle", "soc_yantar"}, new String[]{"an_scorcher", "soc_radar"}, new String[]{"an_duga", "cop_skilled"}, new String[]{"an_north", "soc_aes"}, new String[]{"an_monolith", "soc_sarcofag"}, new String[]{"an_warlab", "soc_secret"}, new String[]{"an_entity", "cop_x8"}, new String[]{"an_ll_doctor", "soc_ghost"}, new String[]{"an_ll_eidolon", "cop_monolith"}, new String[]{"an_ll_done", "soc_wish"}, new String[]{"an_ms_envoy", "cop_detective"}, new String[]{"an_ms_done", "soc_true"}, new String[]{"an_oa_signal", "cop_skat1"}, new String[]{"an_oa_done", "cop_evac"}, new String[]{"an_warfare", "war_win5"}, new String[]{"an_chaes", "soc_stancia2"}, new String[]{"an_generators", "cop_pioneer"}, new String[]{"an_labs", "soc_x18"}, new String[]{"an_trilogy", "explorer_cop"}, new String[]{"explorer_cs", "explorer_soc"}, new String[]{"explorer_ns", "oldtimer"}, new String[]{"explorer_ts", "explorer_cop"}, new String[]{"renegade25", "bandit100"}};
    private static final Rect sr = new Rect();
    private static final RectF dr = new RectF();

    private SocialArt() {
    }

    static Bitmap bmp(Context context, int i) {
        LruCache<Integer, Bitmap> lruCache = cache;
        Bitmap bitmap = lruCache.get(Integer.valueOf(i));
        if (bitmap != null) {
            return bitmap;
        }
        BitmapFactory.Options options = new BitmapFactory.Options();
        options.inScaled = false;
        if (i == ru.stalker.soc.R.drawable.anomaly__sc_map) {
            options.inPreferredConfig = Bitmap.Config.RGB_565;
        }
        Bitmap decodeResource = BitmapFactory.decodeResource(context.getResources(), i, options);
        if (decodeResource != null) {
            lruCache.put(Integer.valueOf(i), decodeResource);
        }
        return decodeResource;
    }

    static Bitmap avatar(Context context, int i) {
        if (i > CUSTOM_BASE) {
            Bitmap custom = custom(context, i - CUSTOM_BASE);
            if (custom != null) {
                return custom;
            }
            i = 1;
        }
        if (i > 30 && i <= 230) {
            Bitmap res = res(context, "sc_av" + i);
            if (res != null) {
                return res;
            }
        }
        int[] iArr = AVATARS;
        if (i <= 0) {
            i = 1;
        }
        return bmp(context, iArr[Math.max(1, Math.min(30, i)) - 1]);
    }

    private static Bitmap custom(Context context, final int i) {
        Bitmap decodeFile;
        LruCache<Integer, Bitmap> lruCache = customs;
        Bitmap bitmap = lruCache.get(Integer.valueOf(i));
        if (bitmap != null) {
            return bitmap;
        }
        File file = new File(new File(context.getCacheDir(), "anomaly_avatars"), i + ".webp");
        if (file.length() > 0 && (decodeFile = BitmapFactory.decodeFile(file.getPath())) != null) {
            lruCache.put(Integer.valueOf(i), decodeFile);
            return decodeFile;
        }
        if (loading.add(Integer.valueOf(i))) {
            final Context applicationContext = context.getApplicationContext();
            final View decorView = context instanceof Activity ? ((Activity) context).getWindow().getDecorView() : null;
            avIo.execute(new Runnable() { // from class: ru.stalker.anomaly.SocialArt$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    SocialArt.lambda$custom$1(i, applicationContext, decorView);
                }
            });
        }
        return null;
    }

    static /* synthetic */ void lambda$custom$1(int i, Context context, final View view) {
        byte[] bytes = SocialApi.bytes("avatar/" + i);
        if (bytes != null && bytes.length > 0) {
            try {
                File file = new File(context.getCacheDir(), "anomaly_avatars");
                file.mkdirs();
                File file2 = new File(file, i + ".tmp");
                FileOutputStream fileOutputStream = new FileOutputStream(file2);
                try {
                    fileOutputStream.write(bytes);
                    fileOutputStream.close();
                    file2.renameTo(new File(file, i + ".webp"));
                } finally {
                }
            } catch (IOException unused) {
            }
            Bitmap decodeByteArray = BitmapFactory.decodeByteArray(bytes, 0, bytes.length);
            if (decodeByteArray != null) {
                customs.put(Integer.valueOf(i), decodeByteArray);
            }
            if (view != null) {
                view.post(new Runnable() { // from class: ru.stalker.anomaly.SocialArt$$ExternalSyntheticLambda0
                    @Override // java.lang.Runnable
                    public final void run() {
                        SocialArt.redraw(view);
                    }
                });
            }
        }
        loading.remove(Integer.valueOf(i));
    }

    static void putCustom(Context context, int i, byte[] bArr) {
        try {
            File file = new File(context.getCacheDir(), "anomaly_avatars");
            file.mkdirs();
            FileOutputStream fileOutputStream = new FileOutputStream(new File(file, i + ".webp"));
            try {
                fileOutputStream.write(bArr);
                fileOutputStream.close();
            } finally {
            }
        } catch (IOException unused) {
        }
        Bitmap decodeByteArray = BitmapFactory.decodeByteArray(bArr, 0, bArr.length);
        if (decodeByteArray != null) {
            customs.put(Integer.valueOf(i), decodeByteArray);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void redraw(View view) {
        view.invalidate();
        if (view instanceof ViewGroup) {
            ViewGroup viewGroup = (ViewGroup) view;
            for (int i = 0; i < viewGroup.getChildCount(); i++) {
                redraw(viewGroup.getChildAt(i));
            }
        }
    }

    static int factionIdx(String str) {
        int i = 0;
        while (true) {
            String[] strArr = FACTIONS;
            if (i >= strArr.length) {
                return 0;
            }
            if (strArr[i].equals(str)) {
                return i;
            }
            i++;
        }
    }

    static Bitmap patch(Context context, String str) {
        return bmp(context, FACTION_RES[factionIdx(str)]);
    }

    static Bitmap symbol(Context context, int i) {
        int[] iArr = SYMBOLS;
        return bmp(context, iArr[Math.floorMod(i, iArr.length)]);
    }

    static int clanColor(int i) {
        int[] iArr = CLAN_COLORS;
        return iArr[Math.floorMod(i, iArr.length)];
    }

    static Bitmap res(Context context, String str) {
        int identifier = context.getResources().getIdentifier("anomaly__" + str, "drawable", "ru.stalker.soc");
        if (identifier == 0) {
            return null;
        }
        return bmp(context, identifier);
    }

    static int rankIdx(int i) {
        int i2 = 0;
        int i3 = 0;
        while (true) {
            int[] iArr = RANK_FROM;
            if (i2 >= iArr.length) {
                return i3;
            }
            if (i >= iArr[i2]) {
                i3 = i2;
            }
            i2++;
        }
    }

    static Bitmap rank(Context context, int i) {
        return res(context, "sc_rk" + (rankIdx(i) + 1));
    }

    static Bitmap medal(Context context, String str) {
        Bitmap res = res(context, "sc_md_" + str);
        if (res != null || str == null) {
            return res;
        }
        for (String[] strArr : MEDAL_FALLBACK) {
            if (strArr[0].equals(str)) {
                return res(context, "sc_md_" + strArr[1]);
            }
        }
        if (str.startsWith("cs_") || str.startsWith("an_")) {
            return res(context, "sc_md_explorer_soc");
        }
        return null;
    }

    static Bitmap mutant(Context context, String str) {
        if ("pseudo_gigant".equals(str)) {
            str = "giant";
        } else if ("psy_dog".equals(str)) {
            str = "psydog";
        }
        Bitmap res = res(context, "sc_mu_" + str);
        return res != null ? res : res(context, "sc_mu_zombie");
    }

    static Bitmap stat(Context context, String str) {
        return res(context, "sc_st_" + str);
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code restructure failed: missing block: B:66:0x00b6, code lost:
    
        if (r11.equals("trader") == false) goto L11;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    static android.graphics.Bitmap killedFaction(android.content.Context r10, java.lang.String r11) {
        /*
            Method dump skipped, instructions count: 426
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.anomaly.SocialArt.killedFaction(android.content.Context, java.lang.String):android.graphics.Bitmap");
    }

    static float dp(Context context, float f) {
        return TypedValue.applyDimension(1, f, context.getResources().getDisplayMetrics());
    }

    static void nine(Canvas canvas, Bitmap bitmap, int[] iArr, RectF rectF, float f, Paint paint) {
        if (bitmap == null) {
            return;
        }
        int i = iArr[1];
        int i2 = iArr[2];
        int i3 = iArr[3];
        int i4 = iArr[4];
        int width = bitmap.getWidth();
        int height = bitmap.getHeight();
        float min = Math.min(i * f, rectF.width() / 2.0f);
        float min2 = Math.min(i2 * f, rectF.height() / 2.0f);
        float min3 = Math.min(i3 * f, rectF.width() / 2.0f);
        float min4 = Math.min(i4 * f, rectF.height() / 2.0f);
        int[] iArr2 = {0, i, width - i3, width};
        int[] iArr3 = {0, i2, height - i4, height};
        float[] fArr = {rectF.left, rectF.left + min, rectF.right - min3, rectF.right};
        float[] fArr2 = {rectF.top, rectF.top + min2, rectF.bottom - min4, rectF.bottom};
        for (int i5 = 0; i5 < 3; i5++) {
            for (int i6 = 0; i6 < 3; i6++) {
                int i7 = i5 + 1;
                if (fArr[i7] > fArr[i5]) {
                    int i8 = i6 + 1;
                    if (fArr2[i8] > fArr2[i6]) {
                        Rect rect = sr;
                        rect.set(iArr2[i5], iArr3[i6], iArr2[i7], iArr3[i8]);
                        RectF rectF2 = dr;
                        rectF2.set(fArr[i5], fArr2[i6], fArr[i7], fArr2[i8]);
                        canvas.drawBitmap(bitmap, rect, rectF2, paint);
                    }
                }
            }
        }
    }

    static void cover(Canvas canvas, Bitmap bitmap, RectF rectF, float f, float f2, Paint paint) {
        if (bitmap == null) {
            return;
        }
        float max = Math.max(rectF.width() / bitmap.getWidth(), rectF.height() / bitmap.getHeight());
        float width = rectF.width() / max;
        float height = rectF.height() / max;
        float max2 = Math.max(0.0f, Math.min(bitmap.getWidth() - width, (f * bitmap.getWidth()) - (width / 2.0f)));
        float max3 = Math.max(0.0f, Math.min(bitmap.getHeight() - height, (f2 * bitmap.getHeight()) - (height / 2.0f)));
        Rect rect = sr;
        rect.set(Math.round(max2), Math.round(max3), Math.round(max2 + width), Math.round(max3 + height));
        canvas.drawBitmap(bitmap, rect, rectF, paint);
    }

    static void fit(Canvas canvas, Bitmap bitmap, RectF rectF, Paint paint) {
        if (bitmap == null) {
            return;
        }
        float min = Math.min(rectF.width() / bitmap.getWidth(), rectF.height() / bitmap.getHeight());
        float width = bitmap.getWidth() * min;
        float height = bitmap.getHeight() * min;
        RectF rectF2 = dr;
        float f = width / 2.0f;
        float f2 = height / 2.0f;
        rectF2.set(rectF.centerX() - f, rectF.centerY() - f2, rectF.centerX() + f, rectF.centerY() + f2);
        canvas.drawBitmap(bitmap, (Rect) null, rectF2, paint);
    }

    static void tinted(Canvas canvas, Bitmap bitmap, RectF rectF, int i, Paint paint) {
        ColorFilter colorFilter = paint.getColorFilter();
        paint.setColorFilter(new PorterDuffColorFilter(i, PorterDuff.Mode.SRC_IN));
        fit(canvas, bitmap, rectF, paint);
        paint.setColorFilter(colorFilter);
    }

    static final class Nine extends Drawable {
        private final Bitmap b;
        private final float k;
        private final Paint p = new Paint(3);
        private final RectF r = new RectF();
        private final int[] spec;
        private int tint;

        @Override // android.graphics.drawable.Drawable
        public int getOpacity() {
            return -3;
        }

        Nine(Context context, int[] iArr, float f) {
            this.b = SocialArt.bmp(context, iArr[0]);
            this.spec = iArr;
            this.k = SocialArt.dp(context, f);
        }

        Nine tint(int i) {
            this.tint = i;
            invalidateSelf();
            return this;
        }

        @Override // android.graphics.drawable.Drawable
        public void draw(Canvas canvas) {
            this.r.set(getBounds());
            SocialArt.nine(canvas, this.b, this.spec, this.r, this.k, this.p);
            int i = this.tint;
            if (i != 0) {
                this.p.setColor(i);
                canvas.drawRect(this.r.left + (this.spec[1] * this.k * 0.4f), this.r.top + (this.spec[2] * this.k * 0.4f), this.r.right - ((this.spec[3] * this.k) * 0.4f), this.r.bottom - ((this.spec[4] * this.k) * 0.4f), this.p);
            }
        }

        @Override // android.graphics.drawable.Drawable
        public void setAlpha(int i) {
            this.p.setAlpha(i);
        }

        @Override // android.graphics.drawable.Drawable
        public void setColorFilter(ColorFilter colorFilter) {
            this.p.setColorFilter(colorFilter);
        }
    }
}
