package ru.stalker.soc;

import android.animation.ValueAnimator;
import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.graphics.Bitmap;
import android.graphics.BlurMaskFilter;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.ComposeShader;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PorterDuff;
import android.graphics.RadialGradient;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.SweepGradient;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.os.Handler;
import android.os.Looper;
import android.text.Editable;
import android.text.InputFilter;
import android.text.Layout;
import android.text.SpannableStringBuilder;
import android.text.StaticLayout;
import android.text.TextPaint;
import android.text.TextUtils;
import android.text.TextWatcher;
import android.text.style.ImageSpan;
import android.util.TypedValue;
import android.view.KeyEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.DecelerateInterpolator;
import android.view.animation.OvershootInterpolator;
import android.view.inputmethod.InputMethodManager;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.HorizontalScrollView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.net.URLEncoder;
import java.text.SimpleDateFormat;
import java.time.OffsetDateTime;
import java.time.ZoneId;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.Date;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.function.Consumer;
import java.util.regex.Pattern;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;
import ru.stalker.soc.Armory;
import ru.stalker.soc.GameDownload;
import ru.stalker.soc.MercPanel;
import ru.stalker.soc.ShopApi;
import ru.stalker.soc.ShopHome;
import ru.stalker.soc.ShopMini;
import ru.stalker.soc.ShopPacks;
import ru.stalker.soc.ShopPage;
import ru.stalker.soc.SocialViews;
import ru.stalker.soc.TopupWeb;

/* loaded from: classes2.dex */
final class ShopPage {
    private static final int BAD = -1744822;
    private static final int CAT_ADDON = 6;
    private static final int CAT_AMMO = 1;
    private static final int CAT_ARMOR = 2;
    private static final int CAT_ART = 7;
    private static final int CAT_FOOD = 4;
    private static final int CAT_GEAR = 8;
    private static final int CAT_MED = 3;
    private static final int CAT_NADE = 5;
    private static final int CAT_PARTS = 9;
    private static final int CAT_WEAPON = 0;
    private static final int GOOD = -7943846;
    private static final Map<String, String> HISTORY_GAMES;
    private static final Map<String, String[]> NS_NAMES;
    private static final int[][] PACKS;
    private static final int PAGE_HOME = 1;
    private static final int PAGE_KITS = 2;
    private static final int PAGE_NONE = 0;
    private static final int PAGE_SERVICES = 3;
    private static final String[][] SECTION_CATS;
    private static final int TAB_BAGS = -5;
    private static final int TAB_HOME = -1;
    private static final int TAB_KITS = -2;
    private static final int TAB_MERCS = -4;
    private static final int TAB_SERVICES = -3;
    static final int[] TIER_COLOR;
    private static final float[] TIER_GLOW;
    static final String[] TIER_NAME;
    static Bitmap coinArt;
    private final ValueAnimator anim;
    private Armory armory;
    private boolean armoryAuto;
    private boolean atlasLoaded;
    private long awaitTopupUntil;
    private final BalanceChip balanceChip;
    private int bundleOff;
    private boolean busy;
    private final LinearLayout chipRow;
    private final HorizontalScrollView chipScroll;
    private final Context ctx;
    private boolean demo;
    private final FrameLayout detailLayer;
    private Stage detailStage;
    private final TextView emptyText;
    private final View filtersRow;
    private final GiftBanner giftBanner;
    private String giftNick;
    private GiftSender gifter;
    private final Grid grid;
    private final View gridArea;
    private final ScrollView gridScroll;
    private String hitSection;
    private final ShopHome home;
    private final Host host;
    private String loadedStamp;
    private final MercPanel mercPanel;
    private MercTab mercTab;
    private boolean packBusy;
    private final FrameLayout pageArea;
    private String payNote;
    private boolean payReady;
    private Item pendingBuy;
    private int pendingQty;
    private String pendingSection;
    private float phase;
    private JSONArray promos;
    private final FrameLayout root;
    private long serverLoadedAt;
    private Map<String, int[]> serverPrices;
    private final TextView sortChip;
    private final TextView subtitle;
    private final LinearLayout tabList;
    private final TextView title;
    private final TextView toast;
    private final FrameLayout topupLayer;
    private String topupUi;
    private TopupWeb topupWeb;
    private long topupWebOffUntil;
    static final String[] CATS = {"Оружие", "Патроны", "Броня", "Медицина", "Еда", "Гранаты", "Обвесы", "Артефакты", "Снаряжение", "Трофеи"};
    private static final String[] CAT_ICON = {"wpn_ak74", "ammo_5.45x39_fmj", "exo_outfit", "medkit", "conserva", "grenade_f1", "wpn_addon_scope", "af_fireball", "detector_elite", "mutant_flesh_eye"};
    private static final String[] CAT_SUB = {"От пистолета до гаусс-пушки", "Пачки патронов и заряды к гранатомётам", "Куртки, комбинезоны и бронекостюмы", "Аптечки, бинты и антирад", "Еда и напитки", "Ручные гранаты", "Прицелы, глушители и подствольники", "Находки из аномалий", "Детекторы, фонарик, бинокль", "Части мутантов"};
    private static final String[] WEAPON_SUBS = {"Все", "Пистолеты", "Компактные", "Автоматы", "Дробовики", "Снайперские", "Тяжёлое", "Нож"};
    static final boolean NS = NS;
    static final boolean NS = NS;
    private static final Pattern NS_MAG = Pattern.compile("mag_\\d+_([a-z0-9]+)_ammo_");
    private final ExecutorService io = Executors.newSingleThreadExecutor();
    private final Handler ui = new Handler(Looper.getMainLooper());
    private final List<CatTab> tabs = new ArrayList();
    private final List<TextView> chips = new ArrayList();
    private final List<Card> animated = new ArrayList();
    private final Map<String, Float> maxCache = new HashMap();
    private final Paint paint = new Paint(3);
    private final RectF rf = new RectF();
    private final Path clip = new Path();
    private List<Item> items = new ArrayList();
    private List<Item> shown = new ArrayList();
    private final Map<String, Item> bySection = new HashMap();
    private int page = 1;
    private final List<ShopHome.Offer> kits = new ArrayList();
    private final List<ShopHome.Offer> services = new ArrayList();
    private final List<ShopHome.Offer> peace = new ArrayList();
    private final List<String> popular = new ArrayList();
    private List<ShopPacks.Pack> dlPacks = new ArrayList();
    private List<Item> packCards = new ArrayList();
    private final Map<String, Integer> popMap = new HashMap();
    private final Map<String, List<String>> togetherMap = new HashMap();
    private final List<int[]> bagDefs = new ArrayList();
    private final List<String> bagNames = new ArrayList();
    private int bagKg = TAB_HOME;
    private boolean mercShown = NS;
    private int cat = 0;
    private int sub = 0;
    private boolean cheapFirst = true;
    private long balance = -1;
    private int[][] packs = PACKS;
    private final Runnable topupPoll = new Runnable() { // from class: ru.stalker.soc.ShopPage.1
        @Override // java.lang.Runnable
        public void run() {
            if (System.currentTimeMillis() > ShopPage.this.awaitTopupUntil || !ShopPage.this.root.isShown()) {
                return;
            }
            ShopPage.this.refreshWallet(true);
            ShopPage.this.ui.postDelayed(this, 4000L);
        }
    };
    private int customMin = 50;
    private int customMax = 15000;
    private int[][] customBonus = {new int[]{1500, 20}, new int[]{700, 15}, new int[]{300, 10}};

    interface GiftSender {
        void finished(boolean z);

        void pick(GiftItem giftItem);
    }

    interface Host {
        void bought(String str, String str2, int i);

        void close();

        default File gameDir() {
            return null;
        }

        boolean inGame();

        void openPay(String str, String str2);

        File shopDir();

        TextView slat(String str, boolean z, float f);

        String wallet();
    }

    private static int rgb565(int i) {
        int i2 = (i >> 11) & 31;
        int i3 = (i >> CAT_NADE) & 63;
        int i4 = i & 31;
        return (i4 >> 2) | (i4 << 3) | (((i2 >> 2) | (i2 << 3)) << 16) | (((i3 >> 4) | (i3 << 2)) << CAT_GEAR);
    }

    private static int tier(int i) {
        if (i < 300) {
            return 0;
        }
        if (i < 1500) {
            return 1;
        }
        if (i < 6000) {
            return 2;
        }
        return i < 15000 ? 3 : 4;
    }

    static {
        HashMap hashMap = new HashMap();
        NS_NAMES = hashMap;
        hashMap.put("itm_backpack_ecolog", new String[]{"Рюкзак эколога", "Рюкзак из снаряжения экологов. Потёртый, но ещё послужит — особенно тому, кто знает толк в выживании."});
        hashMap.put("itm_backpack_greh", new String[]{"Рюкзак «Греха»", "Рюкзак из снаряжения группировки. Потёртый, но ещё послужит — особенно тому, кто знает толк в выживании."});
        hashMap.put("itm_backpack_isg", new String[]{"Рюкзак ИСГ", "Рюкзак из снаряжения группировки. Потёртый, но ещё послужит — особенно тому, кто знает толк в выживании."});
        hashMap.put("itm_backpack_renegade", new String[]{"Рюкзак ренегата", "Рюкзак из снаряжения ренегатов. Потёртый, но ещё послужит — особенно тому, кто знает толк в выживании."});
        hashMap.put("itm_backpack_zombined", new String[]{"Рюкзак зомбированного", "Рюкзак, снятый с зомбированного сталкера. Потёртый, но ещё послужит — особенно тому, кто знает толк в выживании."});
        TIER_COLOR = new int[]{-5724528, GOOD, -11358481, -4291340, -19148};
        TIER_NAME = new String[]{"Обычное", "Хорошее", "Редкое", "Особое", "Легендарное"};
        TIER_GLOW = new float[]{0.07f, 0.13f, 0.2f, 0.26f, 0.32f};
        HISTORY_GAMES = new HashMap();
        String[] strArr = {"soc", "«Тень»", "cop", "«Зов»", "cs", "«Небо»", "anomaly", "Anomaly", "coc", "CoC"};
        int i = 0;
        while (true) {
            int i2 = i + 1;
            if (i2 < 10) {
                HISTORY_GAMES.put(strArr[i], strArr[i2]);
                i += 2;
            } else {
                PACKS = new int[][]{new int[]{100, 100, 0}, new int[]{300, 330, 10}, new int[]{700, 805, 15}, new int[]{1500, 1800, 20}};
                SECTION_CATS = new String[][]{new String[]{"weapons", "Оружие"}, new String[]{"ammo", "Патроны"}, new String[]{"armor", "Броня"}, new String[]{"med", "Медицина"}, new String[]{"food", "Еда"}, new String[]{"grenades", "Гранаты"}, new String[]{"addons", "Обвесы"}, new String[]{"artifacts", "Артефакты"}, new String[]{"gear", "Снаряжение"}, new String[]{"trophies", "Трофеи"}};
                return;
            }
        }
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    private static int classify(String str, String str2) {
        char c;
        if (NS) {
            return classifyNs(str, str2);
        }
        str.hashCode();
        switch (str.hashCode()) {
            case -2134850260:
                if (str.equals("W_SILENC")) {
                    c = 0;
                    break;
                }
                c = TAB_HOME;
                break;
            case -2011481555:
                if (str.equals("WP_AK74")) {
                    c = 1;
                    break;
                }
                c = TAB_HOME;
                break;
            case -2011450026:
                if (str.equals("WP_BM16")) {
                    c = 2;
                    break;
                }
                c = TAB_HOME;
                break;
            case -2011267332:
                if (str.equals("WP_HPSA")) {
                    c = 3;
                    break;
                }
                c = TAB_HOME;
                break;
            case -2010969804:
                if (str.equals("WP_RPG7")) {
                    c = 4;
                    break;
                }
                c = TAB_HOME;
                break;
            case -2010857121:
                if (str.equals("WP_VINT")) {
                    c = CAT_NADE;
                    break;
                }
                c = TAB_HOME;
                break;
            case -1751881699:
                if (str.equals("II_FOOD")) {
                    c = CAT_ADDON;
                    break;
                }
                c = TAB_HOME;
                break;
            case -1727438277:
                if (str.equals("WP_RG6")) {
                    c = CAT_ART;
                    break;
                }
                c = TAB_HOME;
                break;
            case -1727436837:
                if (str.equals("WP_SVD")) {
                    c = '\b';
                    break;
                }
                c = TAB_HOME;
                break;
            case -1727436820:
                if (str.equals("WP_SVU")) {
                    c = '\t';
                    break;
                }
                c = TAB_HOME;
                break;
            case -1727434597:
                if (str.equals("WP_VAL")) {
                    c = '\n';
                    break;
                }
                c = TAB_HOME;
                break;
            case -888479689:
                if (str.equals("D_SIMDET")) {
                    c = 11;
                    break;
                }
                c = TAB_HOME;
                break;
            case -786395674:
                if (str.equals("EQU_EXO")) {
                    c = '\f';
                    break;
                }
                c = TAB_HOME;
                break;
            case -449865778:
                if (str.equals("ARTEFACT")) {
                    c = '\r';
                    break;
                }
                c = TAB_HOME;
                break;
            case -419602256:
                if (str.equals("TORCH_S")) {
                    c = 14;
                    break;
                }
                c = TAB_HOME;
                break;
            case 2012878:
                if (str.equals("AMMO")) {
                    c = 15;
                    break;
                }
                c = TAB_HOME;
                break;
            case 2208675:
                if (str.equals("G_F1")) {
                    c = 16;
                    break;
                }
                c = TAB_HOME;
                break;
            case 82823459:
                if (str.equals("WP_PM")) {
                    c = 17;
                    break;
                }
                c = TAB_HOME;
                break;
            case 381613821:
                if (str.equals("SCRPTART")) {
                    c = 18;
                    break;
                }
                c = TAB_HOME;
                break;
            case 1391764915:
                if (str.equals("EQU_MLTR")) {
                    c = 19;
                    break;
                }
                c = TAB_HOME;
                break;
            case 1391934658:
                if (str.equals("EQU_SCIE")) {
                    c = 20;
                    break;
                }
                c = TAB_HOME;
                break;
            case 1391951094:
                if (str.equals("EQU_STLK")) {
                    c = 21;
                    break;
                }
                c = TAB_HOME;
                break;
            case 1521599825:
                if (str.equals("II_ANTIR")) {
                    c = 22;
                    break;
                }
                c = TAB_HOME;
                break;
            case 1521778375:
                if (str.equals("II_ATTCH")) {
                    c = 23;
                    break;
                }
                c = TAB_HOME;
                break;
            case 1522130131:
                if (str.equals("II_BANDG")) {
                    c = 24;
                    break;
                }
                c = TAB_HOME;
                break;
            case 1522553472:
                if (str.equals("II_BOTTL")) {
                    c = 25;
                    break;
                }
                c = TAB_HOME;
                break;
            case 1532398635:
                if (str.equals("II_MEDKI")) {
                    c = 26;
                    break;
                }
                c = TAB_HOME;
                break;
            case 1819025462:
                if (str.equals("W_GLAUNC")) {
                    c = 27;
                    break;
                }
                c = TAB_HOME;
                break;
            case 2065701722:
                if (str.equals("E_STLK")) {
                    c = 28;
                    break;
                }
                c = TAB_HOME;
                break;
            case 2069468181:
                if (str.equals("WP_BINOC")) {
                    c = 29;
                    break;
                }
                c = TAB_HOME;
                break;
            case 2074355205:
                if (str.equals("WP_GROZA")) {
                    c = 30;
                    break;
                }
                c = TAB_HOME;
                break;
            case 2077923743:
                if (str.equals("WP_KNIFE")) {
                    c = 31;
                    break;
                }
                c = TAB_HOME;
                break;
            case 2078944583:
                if (str.equals("WP_LR300")) {
                    c = ' ';
                    break;
                }
                c = TAB_HOME;
                break;
            case 2084990286:
                if (str.equals("WP_SCOPE")) {
                    c = '!';
                    break;
                }
                c = TAB_HOME;
                break;
            case 2085139367:
                if (str.equals("WP_SHOTG")) {
                    c = '\"';
                    break;
                }
                c = TAB_HOME;
                break;
            case 2087314061:
                if (str.equals("WP_USP45")) {
                    c = '#';
                    break;
                }
                c = TAB_HOME;
                break;
            case 2088622032:
                if (str.equals("WP_WALTH")) {
                    c = '$';
                    break;
                }
                c = TAB_HOME;
                break;
            case 2122917470:
                if (str.equals("G_RGD5")) {
                    c = '%';
                    break;
                }
                c = TAB_HOME;
                break;
            default:
                c = TAB_HOME;
                break;
        }
        switch (c) {
            case 0:
            case 27:
            case '!':
                return 600;
            case 1:
            case '\n':
            case 30:
                return 3;
            case 2:
            case '\"':
                return 4;
            case 3:
            case 17:
            case '#':
            case '$':
                return 1;
            case 4:
            case CAT_ART /* 7 */:
                return CAT_ADDON;
            case CAT_NADE /* 5 */:
            case CAT_GEAR /* 8 */:
            case CAT_PARTS /* 9 */:
                return CAT_NADE;
            case CAT_ADDON /* 6 */:
            case 25:
                return 400;
            case 11:
            case 14:
            case 29:
                return 800;
            case '\f':
            case 19:
            case 20:
            case 21:
            case 28:
                return 200;
            case '\r':
            case 18:
                return 700;
            case 15:
                return 100;
            case 16:
            case '%':
                return 500;
            case 22:
            case 24:
            case 26:
                return 300;
            case 23:
                if (str2.startsWith("mutant_")) {
                    return 900;
                }
                return TAB_HOME;
            case 31:
                return CAT_ART;
            case ' ':
                return 2;
            default:
                if (str.startsWith("A_")) {
                    return 100;
                }
                return TAB_HOME;
        }
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    private static int classifyNs(String str, String str2) {
        char c;
        str.hashCode();
        switch (str.hashCode()) {
            case -2134850260:
                if (str.equals("W_SILENC")) {
                    c = 0;
                    break;
                }
                c = TAB_HOME;
                break;
            case -2011481555:
                if (str.equals("WP_AK74")) {
                    c = 1;
                    break;
                }
                c = TAB_HOME;
                break;
            case -2011450026:
                if (str.equals("WP_BM16")) {
                    c = 2;
                    break;
                }
                c = TAB_HOME;
                break;
            case -2011267332:
                if (str.equals("WP_HPSA")) {
                    c = 3;
                    break;
                }
                c = TAB_HOME;
                break;
            case -2010969804:
                if (str.equals("WP_RPG7")) {
                    c = 4;
                    break;
                }
                c = TAB_HOME;
                break;
            case -2010857121:
                if (str.equals("WP_VINT")) {
                    c = CAT_NADE;
                    break;
                }
                c = TAB_HOME;
                break;
            case -1751881699:
                if (str.equals("II_FOOD")) {
                    c = CAT_ADDON;
                    break;
                }
                c = TAB_HOME;
                break;
            case -1727438277:
                if (str.equals("WP_RG6")) {
                    c = CAT_ART;
                    break;
                }
                c = TAB_HOME;
                break;
            case -1727436837:
                if (str.equals("WP_SVD")) {
                    c = '\b';
                    break;
                }
                c = TAB_HOME;
                break;
            case -1727436820:
                if (str.equals("WP_SVU")) {
                    c = '\t';
                    break;
                }
                c = TAB_HOME;
                break;
            case -1727434597:
                if (str.equals("WP_VAL")) {
                    c = '\n';
                    break;
                }
                c = TAB_HOME;
                break;
            case -1258237769:
                if (str.equals("D_FLALIT")) {
                    c = 11;
                    break;
                }
                c = TAB_HOME;
                break;
            case -888479689:
                if (str.equals("D_SIMDET")) {
                    c = '\f';
                    break;
                }
                c = TAB_HOME;
                break;
            case -786395674:
                if (str.equals("EQU_EXO")) {
                    c = '\r';
                    break;
                }
                c = TAB_HOME;
                break;
            case -449865778:
                if (str.equals("ARTEFACT")) {
                    c = 14;
                    break;
                }
                c = TAB_HOME;
                break;
            case -419602256:
                if (str.equals("TORCH_S")) {
                    c = 15;
                    break;
                }
                c = TAB_HOME;
                break;
            case 2012878:
                if (str.equals("AMMO")) {
                    c = 16;
                    break;
                }
                c = TAB_HOME;
                break;
            case 2208675:
                if (str.equals("G_F1")) {
                    c = 17;
                    break;
                }
                c = TAB_HOME;
                break;
            case 82823459:
                if (str.equals("WP_PM")) {
                    c = 18;
                    break;
                }
                c = TAB_HOME;
                break;
            case 381613821:
                if (str.equals("SCRPTART")) {
                    c = 19;
                    break;
                }
                c = TAB_HOME;
                break;
            case 608190226:
                if (str.equals("O_BACKPK")) {
                    c = 20;
                    break;
                }
                c = TAB_HOME;
                break;
            case 1391764915:
                if (str.equals("EQU_MLTR")) {
                    c = 21;
                    break;
                }
                c = TAB_HOME;
                break;
            case 1391934658:
                if (str.equals("EQU_SCIE")) {
                    c = 22;
                    break;
                }
                c = TAB_HOME;
                break;
            case 1391951094:
                if (str.equals("EQU_STLK")) {
                    c = 23;
                    break;
                }
                c = TAB_HOME;
                break;
            case 1521599825:
                if (str.equals("II_ANTIR")) {
                    c = 24;
                    break;
                }
                c = TAB_HOME;
                break;
            case 1521778375:
                if (str.equals("II_ATTCH")) {
                    c = 25;
                    break;
                }
                c = TAB_HOME;
                break;
            case 1522130131:
                if (str.equals("II_BANDG")) {
                    c = 26;
                    break;
                }
                c = TAB_HOME;
                break;
            case 1522553472:
                if (str.equals("II_BOTTL")) {
                    c = 27;
                    break;
                }
                c = TAB_HOME;
                break;
            case 1525588065:
                if (str.equals("II_EXPLO")) {
                    c = 28;
                    break;
                }
                c = TAB_HOME;
                break;
            case 1532398635:
                if (str.equals("II_MEDKI")) {
                    c = 29;
                    break;
                }
                c = TAB_HOME;
                break;
            case 1540204521:
                if (str.equals("II_USEAB")) {
                    c = 30;
                    break;
                }
                c = TAB_HOME;
                break;
            case 1819025462:
                if (str.equals("W_GLAUNC")) {
                    c = 31;
                    break;
                }
                c = TAB_HOME;
                break;
            case 1854818010:
                if (str.equals("DET_ADVA")) {
                    c = ' ';
                    break;
                }
                c = TAB_HOME;
                break;
            case 1854944478:
                if (str.equals("DET_ELIT")) {
                    c = '!';
                    break;
                }
                c = TAB_HOME;
                break;
            case 1855352888:
                if (str.equals("DET_SCIE")) {
                    c = '\"';
                    break;
                }
                c = TAB_HOME;
                break;
            case 1855358789:
                if (str.equals("DET_SIMP")) {
                    c = '#';
                    break;
                }
                c = TAB_HOME;
                break;
            case 2065366373:
                if (str.equals("E_HLMT")) {
                    c = '$';
                    break;
                }
                c = TAB_HOME;
                break;
            case 2065701722:
                if (str.equals("E_STLK")) {
                    c = '%';
                    break;
                }
                c = TAB_HOME;
                break;
            case 2069468181:
                if (str.equals("WP_BINOC")) {
                    c = '&';
                    break;
                }
                c = TAB_HOME;
                break;
            case 2074355205:
                if (str.equals("WP_GROZA")) {
                    c = '\'';
                    break;
                }
                c = TAB_HOME;
                break;
            case 2077923743:
                if (str.equals("WP_KNIFE")) {
                    c = '(';
                    break;
                }
                c = TAB_HOME;
                break;
            case 2078944583:
                if (str.equals("WP_LR300")) {
                    c = ')';
                    break;
                }
                c = TAB_HOME;
                break;
            case 2084990286:
                if (str.equals("WP_SCOPE")) {
                    c = '*';
                    break;
                }
                c = TAB_HOME;
                break;
            case 2085139367:
                if (str.equals("WP_SHOTG")) {
                    c = '+';
                    break;
                }
                c = TAB_HOME;
                break;
            case 2087314061:
                if (str.equals("WP_USP45")) {
                    c = ',';
                    break;
                }
                c = TAB_HOME;
                break;
            case 2088622032:
                if (str.equals("WP_WALTH")) {
                    c = '-';
                    break;
                }
                c = TAB_HOME;
                break;
            case 2122917470:
                if (str.equals("G_RGD5")) {
                    c = '.';
                    break;
                }
                c = TAB_HOME;
                break;
            default:
                c = TAB_HOME;
                break;
        }
        switch (c) {
            case 0:
            case 31:
            case '*':
                return 600;
            case 1:
            case '\n':
            case '\'':
            case ')':
                return 3;
            case 2:
            case '+':
                return 4;
            case 3:
            case 18:
            case ',':
            case '-':
                return 1;
            case 4:
            case CAT_ART /* 7 */:
                return CAT_ADDON;
            case CAT_NADE /* 5 */:
            case CAT_GEAR /* 8 */:
            case CAT_PARTS /* 9 */:
                return CAT_NADE;
            case CAT_ADDON /* 6 */:
            case 27:
                return 400;
            case 11:
            case '\f':
            case 15:
            case 20:
            case ' ':
            case '!':
            case '\"':
            case '#':
            case '&':
                return 800;
            case '\r':
            case 21:
            case 22:
            case 23:
            case '$':
            case '%':
                return 200;
            case 14:
            case 19:
                return 700;
            case 16:
                return 100;
            case 17:
            case 28:
            case '.':
                return 500;
            case 24:
            case 26:
            case 29:
                return 300;
            case 25:
            case 30:
                if (str2.startsWith("mutant_") || str2.equals("bezoar") || str2.equals("mushroom") || str2.equals("primanka_2")) {
                    return 900;
                }
                if (str2.equals("cigara") || str2.equals("box_cigara")) {
                    return 400;
                }
                if (str2.startsWith("arc_art_box") || str2.startsWith("caps_")) {
                    return 700;
                }
                return (str2.startsWith("bomba_timer") || str2.equals("detonator")) ? 500 : 800;
            case '(':
                return CAT_ART;
            default:
                if (str.startsWith("A_")) {
                    return 100;
                }
                return TAB_HOME;
        }
    }

    private static String nsName(String str) {
        String trim = str.trim();
        if (trim.length() > 2 && trim.startsWith("\"") && trim.endsWith("\"")) {
            trim = "«" + trim.substring(1, trim.length() - 1).trim() + "»";
        }
        return trim.replace("\"", "").trim();
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    public static String kind(Item item) {
        char c;
        char c2;
        if (NS) {
            String str = item.cls;
            str.hashCode();
            switch (str.hashCode()) {
                case -1258237769:
                    if (str.equals("D_FLALIT")) {
                        c2 = 0;
                        break;
                    }
                    c2 = TAB_HOME;
                    break;
                case 608190226:
                    if (str.equals("O_BACKPK")) {
                        c2 = 1;
                        break;
                    }
                    c2 = TAB_HOME;
                    break;
                case 1521778375:
                    if (str.equals("II_ATTCH")) {
                        c2 = 2;
                        break;
                    }
                    c2 = TAB_HOME;
                    break;
                case 1525588065:
                    if (str.equals("II_EXPLO")) {
                        c2 = 3;
                        break;
                    }
                    c2 = TAB_HOME;
                    break;
                case 1540204521:
                    if (str.equals("II_USEAB")) {
                        c2 = 4;
                        break;
                    }
                    c2 = TAB_HOME;
                    break;
                case 1854818010:
                    if (str.equals("DET_ADVA")) {
                        c2 = CAT_NADE;
                        break;
                    }
                    c2 = TAB_HOME;
                    break;
                case 1854944478:
                    if (str.equals("DET_ELIT")) {
                        c2 = CAT_ADDON;
                        break;
                    }
                    c2 = TAB_HOME;
                    break;
                case 1855352888:
                    if (str.equals("DET_SCIE")) {
                        c2 = CAT_ART;
                        break;
                    }
                    c2 = TAB_HOME;
                    break;
                case 1855358789:
                    if (str.equals("DET_SIMP")) {
                        c2 = CAT_GEAR;
                        break;
                    }
                    c2 = TAB_HOME;
                    break;
                case 2065366373:
                    if (str.equals("E_HLMT")) {
                        c2 = CAT_PARTS;
                        break;
                    }
                    c2 = TAB_HOME;
                    break;
                case 2078944583:
                    if (str.equals("WP_LR300")) {
                        c2 = '\n';
                        break;
                    }
                    c2 = TAB_HOME;
                    break;
                default:
                    c2 = TAB_HOME;
                    break;
            }
            switch (c2) {
                case 0:
                    return "Фонарь";
                case 1:
                    return "Рюкзак";
                case 2:
                case 4:
                    return (item.s.startsWith("mutant_") && item.s.endsWith("_cocoon")) ? "Эмбрион мутанта" : item.s.startsWith("mutant_") ? "Часть мутанта" : item.s.startsWith("arhara_obman") ? "Телепорт" : (item.s.startsWith("arc_art_box") || item.s.startsWith("caps_")) ? "Контейнер" : "Предмет";
                case 3:
                    return "Взрывчатка";
                case CAT_NADE /* 5 */:
                case CAT_ADDON /* 6 */:
                case CAT_ART /* 7 */:
                case CAT_GEAR /* 8 */:
                    return "Детектор";
                case CAT_PARTS /* 9 */:
                    return "Шлем";
                case '\n':
                    return "Автоматическое оружие";
                default:
                    if (item.cls.equals("AMMO") && item.s.startsWith("mag_")) {
                        return "Магазин";
                    }
                    break;
            }
        }
        String str2 = item.cls;
        str2.hashCode();
        switch (str2.hashCode()) {
            case -2134850260:
                if (str2.equals("W_SILENC")) {
                    c = 0;
                    break;
                }
                c = TAB_HOME;
                break;
            case -2011481555:
                if (str2.equals("WP_AK74")) {
                    c = 1;
                    break;
                }
                c = TAB_HOME;
                break;
            case -2011450026:
                if (str2.equals("WP_BM16")) {
                    c = 2;
                    break;
                }
                c = TAB_HOME;
                break;
            case -2011267332:
                if (str2.equals("WP_HPSA")) {
                    c = 3;
                    break;
                }
                c = TAB_HOME;
                break;
            case -2010969804:
                if (str2.equals("WP_RPG7")) {
                    c = 4;
                    break;
                }
                c = TAB_HOME;
                break;
            case -2010857121:
                if (str2.equals("WP_VINT")) {
                    c = CAT_NADE;
                    break;
                }
                c = TAB_HOME;
                break;
            case -1751881699:
                if (str2.equals("II_FOOD")) {
                    c = CAT_ADDON;
                    break;
                }
                c = TAB_HOME;
                break;
            case -1727438277:
                if (str2.equals("WP_RG6")) {
                    c = CAT_ART;
                    break;
                }
                c = TAB_HOME;
                break;
            case -1727436837:
                if (str2.equals("WP_SVD")) {
                    c = CAT_GEAR;
                    break;
                }
                c = TAB_HOME;
                break;
            case -1727436820:
                if (str2.equals("WP_SVU")) {
                    c = CAT_PARTS;
                    break;
                }
                c = TAB_HOME;
                break;
            case -1727434597:
                if (str2.equals("WP_VAL")) {
                    c = '\n';
                    break;
                }
                c = TAB_HOME;
                break;
            case -888479689:
                if (str2.equals("D_SIMDET")) {
                    c = 11;
                    break;
                }
                c = TAB_HOME;
                break;
            case -786395674:
                if (str2.equals("EQU_EXO")) {
                    c = '\f';
                    break;
                }
                c = TAB_HOME;
                break;
            case -449865778:
                if (str2.equals("ARTEFACT")) {
                    c = '\r';
                    break;
                }
                c = TAB_HOME;
                break;
            case -419602256:
                if (str2.equals("TORCH_S")) {
                    c = 14;
                    break;
                }
                c = TAB_HOME;
                break;
            case 2012878:
                if (str2.equals("AMMO")) {
                    c = 15;
                    break;
                }
                c = TAB_HOME;
                break;
            case 2208675:
                if (str2.equals("G_F1")) {
                    c = 16;
                    break;
                }
                c = TAB_HOME;
                break;
            case 82823459:
                if (str2.equals("WP_PM")) {
                    c = 17;
                    break;
                }
                c = TAB_HOME;
                break;
            case 381613821:
                if (str2.equals("SCRPTART")) {
                    c = 18;
                    break;
                }
                c = TAB_HOME;
                break;
            case 1391764915:
                if (str2.equals("EQU_MLTR")) {
                    c = 19;
                    break;
                }
                c = TAB_HOME;
                break;
            case 1521599825:
                if (str2.equals("II_ANTIR")) {
                    c = 20;
                    break;
                }
                c = TAB_HOME;
                break;
            case 1521778375:
                if (str2.equals("II_ATTCH")) {
                    c = 21;
                    break;
                }
                c = TAB_HOME;
                break;
            case 1522130131:
                if (str2.equals("II_BANDG")) {
                    c = 22;
                    break;
                }
                c = TAB_HOME;
                break;
            case 1522553472:
                if (str2.equals("II_BOTTL")) {
                    c = 23;
                    break;
                }
                c = TAB_HOME;
                break;
            case 1532398635:
                if (str2.equals("II_MEDKI")) {
                    c = 24;
                    break;
                }
                c = TAB_HOME;
                break;
            case 1819025462:
                if (str2.equals("W_GLAUNC")) {
                    c = 25;
                    break;
                }
                c = TAB_HOME;
                break;
            case 2065701722:
                if (str2.equals("E_STLK")) {
                    c = 26;
                    break;
                }
                c = TAB_HOME;
                break;
            case 2069468181:
                if (str2.equals("WP_BINOC")) {
                    c = 27;
                    break;
                }
                c = TAB_HOME;
                break;
            case 2074355205:
                if (str2.equals("WP_GROZA")) {
                    c = 28;
                    break;
                }
                c = TAB_HOME;
                break;
            case 2077923743:
                if (str2.equals("WP_KNIFE")) {
                    c = 29;
                    break;
                }
                c = TAB_HOME;
                break;
            case 2078944583:
                if (str2.equals("WP_LR300")) {
                    c = 30;
                    break;
                }
                c = TAB_HOME;
                break;
            case 2084990286:
                if (str2.equals("WP_SCOPE")) {
                    c = 31;
                    break;
                }
                c = TAB_HOME;
                break;
            case 2085139367:
                if (str2.equals("WP_SHOTG")) {
                    c = ' ';
                    break;
                }
                c = TAB_HOME;
                break;
            case 2087314061:
                if (str2.equals("WP_USP45")) {
                    c = '!';
                    break;
                }
                c = TAB_HOME;
                break;
            case 2088622032:
                if (str2.equals("WP_WALTH")) {
                    c = '\"';
                    break;
                }
                c = TAB_HOME;
                break;
            case 2122917470:
                if (str2.equals("G_RGD5")) {
                    c = '#';
                    break;
                }
                c = TAB_HOME;
                break;
            default:
                c = TAB_HOME;
                break;
        }
        switch (c) {
            case 0:
                return "Глушитель";
            case 1:
            case 28:
                return "Автомат";
            case 2:
            case ' ':
                return "Дробовик";
            case 3:
            case 17:
            case '!':
            case '\"':
                return "Пистолет";
            case 4:
            case CAT_ART /* 7 */:
                return "Гранатомёт";
            case CAT_NADE /* 5 */:
            case CAT_PARTS /* 9 */:
                return "Снайперская винтовка";
            case CAT_ADDON /* 6 */:
                return "Еда";
            case CAT_GEAR /* 8 */:
                return item.s.contains("gauss") ? "Экспериментальное оружие" : "Снайперская винтовка";
            case '\n':
                return "Бесшумный автомат";
            case 11:
                return "Детектор";
            case '\f':
            case 19:
                return "Бронекостюм";
            case '\r':
            case 18:
                return "Артефакт";
            case 14:
                return "Фонарик";
            case 15:
                return "Патроны";
            case 16:
            case '#':
                return "Граната";
            case 20:
                return "Препарат";
            case 21:
                return "Часть мутанта";
            case 22:
                return "Перевязка";
            case 23:
                return "Напиток";
            case 24:
                return "Аптечка";
            case 25:
                return "Подствольный гранатомёт";
            case 26:
                return "Защитный костюм";
            case 27:
                return "Бинокль";
            case 29:
                return "Холодное оружие";
            case 30:
                return "Пистолет-пулемёт";
            case 31:
                return "Оптический прицел";
            default:
                return item.cls.startsWith("A_") ? "Заряд" : "Предмет";
        }
    }

    static int tokens(int i) {
        int max = (int) Math.max(1.0d, Math.ceil(Math.pow(i, 0.7d) / 3.0d));
        if (max >= 200) {
            return Math.round(max / 10.0f) * 10;
        }
        return max >= 20 ? Math.round(max / 5.0f) * CAT_NADE : max;
    }

    static final class Item {
        String actorVisual;
        Bitmap art;
        String buyLabel;
        int cat;
        String cls;
        int cost;
        String desc;
        int gh;
        int gw;
        int gx;
        int gy;
        Bitmap icon;
        int maxQty = 10;
        int merc = ShopPage.TAB_HOME;
        String name;
        ShopHome.Offer offer;
        int old;
        int price;
        String s;
        Bitmap shadow;
        int[] shadowOff;
        int sub;
        boolean synth;
        JSONObject t;
        int tier;
        String visual;
        float weight;

        Item() {
        }

        boolean special() {
            if (this.cat == ShopPage.CAT_ART || this.tier >= 4) {
                return true;
            }
            return ShopPage.NS;
        }

        boolean stackable() {
            int i = this.cat;
            if (i == 1 || i == 3 || i == 4 || i == ShopPage.CAT_NADE || i == ShopPage.CAT_PARTS || i == ShopPage.CAT_ART) {
                return true;
            }
            return ShopPage.NS;
        }

        String str(String str) {
            JSONObject jSONObject = this.t;
            if (jSONObject == null || !jSONObject.has(str)) {
                return null;
            }
            return this.t.optString(str, null);
        }

        float num(String str) {
            String str2 = str(str);
            if (str2 == null) {
                return 0.0f;
            }
            float f = 0.0f;
            int i = 0;
            for (String str3 : str2.split(",")) {
                try {
                    f += Float.parseFloat(str3.trim());
                    i++;
                } catch (NumberFormatException unused) {
                }
            }
            if (i == 0) {
                return 0.0f;
            }
            return f / i;
        }
    }

    ShopPage(Context context, final Host host) {
        this.ctx = context;
        this.host = host;
        FrameLayout frameLayout = new FrameLayout(context);
        this.root = frameLayout;
        frameLayout.setClickable(true);
        LinearLayout linearLayout = new LinearLayout(context);
        linearLayout.setOrientation(0);
        if (!host.inGame()) {
            View view = new View(context);
            view.setBackground(new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT, new int[]{723720, -1073018104, -267711736}));
            linearLayout.addView(view, new LinearLayout.LayoutParams(px(34.0f), TAB_HOME));
        }
        LinearLayout linearLayout2 = new LinearLayout(context);
        linearLayout2.setOrientation(0);
        linearLayout2.setBackground(new ShopHome.BunkerBg(context, host.inGame()));
        linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(0, TAB_HOME, 1.0f));
        frameLayout.addView(linearLayout, new FrameLayout.LayoutParams(TAB_HOME, TAB_HOME));
        LinearLayout linearLayout3 = new LinearLayout(context);
        linearLayout3.setOrientation(1);
        linearLayout3.setPadding(0, px(10.0f), 0, px(10.0f));
        linearLayout3.setBackground(new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT, new int[]{-435681531, -1073018361}));
        TextView text = text("МАГАЗИН", 21.0f, -792634, true);
        text.setLetterSpacing(0.16f);
        text.setGravity(17);
        text.setShadowLayer(px(3.0f), 0.0f, px(1.0f), -16777216);
        text.setBackground(new ShopHome.FrameBg(context, ShopHome.TITLE, 10.0f));
        Bitmap bmp = ShopHome.bmp(context, "sh_coin");
        Drawable bitmapDrawable = bmp != null ? new BitmapDrawable(context.getResources(), bmp) : new TokenDrawable();
        bitmapDrawable.setBounds(0, 0, px(26.0f), px(26.0f));
        text.setCompoundDrawables(bitmapDrawable, null, null, null);
        text.setCompoundDrawablePadding(px(8.0f));
        text.setPadding(px(14.0f), 0, px(14.0f), px(2.0f));
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(TAB_HOME, px(50.0f));
        layoutParams.setMargins(px(6.0f), 0, px(6.0f), px(6.0f));
        linearLayout3.addView(text, layoutParams);
        LinearLayout linearLayout4 = new LinearLayout(context);
        this.tabList = linearLayout4;
        linearLayout4.setOrientation(1);
        SocialViews.Scroll scroll = new SocialViews.Scroll(context);
        scroll.setVerticalScrollBarEnabled(NS);
        scroll.addView(linearLayout4);
        linearLayout3.addView(scroll, new LinearLayout.LayoutParams(TAB_HOME, 0, 1.0f));
        TextView slat = host.slat(host.inGame() ? "В игру" : "Назад", NS, 40.0f);
        slat.setTextSize(15.0f);
        slat.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.soc.ShopPage$$ExternalSyntheticLambda2
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                ShopPage.Host.this.close();
            }
        });
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(TAB_HOME, TAB_KITS);
        layoutParams2.setMargins(px(12.0f), px(6.0f), px(12.0f), 0);
        linearLayout3.addView(slat, layoutParams2);
        linearLayout2.addView(linearLayout3, new LinearLayout.LayoutParams(px(184.0f), TAB_HOME));
        View view2 = new View(context);
        view2.setBackgroundColor(-14409190);
        linearLayout2.addView(view2, new LinearLayout.LayoutParams(px(1.0f), TAB_HOME));
        LinearLayout linearLayout5 = new LinearLayout(context);
        linearLayout5.setOrientation(1);
        linearLayout5.setPadding(px(16.0f), px(10.0f), px(16.0f), 0);
        LinearLayout linearLayout6 = new LinearLayout(context);
        linearLayout6.setOrientation(0);
        linearLayout6.setGravity(16);
        LinearLayout linearLayout7 = new LinearLayout(context);
        linearLayout7.setOrientation(1);
        TextView text2 = text("", 21.0f, -1252408, true);
        this.title = text2;
        text2.setLetterSpacing(0.12f);
        text2.setAllCaps(true);
        linearLayout7.addView(text2);
        TextView text3 = text("", 12.0f, -6646140, NS);
        this.subtitle = text3;
        text3.setMaxLines(1);
        text3.setEllipsize(TextUtils.TruncateAt.END);
        linearLayout7.addView(text3);
        linearLayout6.addView(linearLayout7, new LinearLayout.LayoutParams(0, TAB_KITS, 1.0f));
        BalanceChip balanceChip = new BalanceChip(context);
        this.balanceChip = balanceChip;
        balanceChip.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.soc.ShopPage$$ExternalSyntheticLambda3
            @Override // android.view.View.OnClickListener
            public final void onClick(View view3) {
                ShopPage.this.m8736lambda$new$1$rustalkersocShopPage(view3);
            }
        });
        linearLayout6.addView(balanceChip, new LinearLayout.LayoutParams(TAB_KITS, px(36.0f)));
        GiftBanner giftBanner = new GiftBanner(context);
        this.giftBanner = giftBanner;
        giftBanner.setVisibility(CAT_GEAR);
        giftBanner.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.soc.ShopPage$$ExternalSyntheticLambda4
            @Override // android.view.View.OnClickListener
            public final void onClick(View view3) {
                ShopPage.this.m8737lambda$new$2$rustalkersocShopPage(view3);
            }
        });
        LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(TAB_HOME, px(46.0f));
        layoutParams3.bottomMargin = px(8.0f);
        linearLayout5.addView(giftBanner, layoutParams3);
        linearLayout5.addView(linearLayout6);
        LinearLayout linearLayout8 = new LinearLayout(context);
        linearLayout8.setOrientation(0);
        linearLayout8.setGravity(16);
        HorizontalScrollView horizontalScrollView = new HorizontalScrollView(context);
        this.chipScroll = horizontalScrollView;
        horizontalScrollView.setHorizontalScrollBarEnabled(NS);
        LinearLayout linearLayout9 = new LinearLayout(context);
        this.chipRow = linearLayout9;
        linearLayout9.setOrientation(0);
        horizontalScrollView.addView(linearLayout9);
        linearLayout8.addView(horizontalScrollView, new LinearLayout.LayoutParams(0, TAB_KITS, 1.0f));
        TextView chip = chip("", NS);
        this.sortChip = chip;
        chip.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.soc.ShopPage$$ExternalSyntheticLambda5
            @Override // android.view.View.OnClickListener
            public final void onClick(View view3) {
                ShopPage.this.m8738lambda$new$3$rustalkersocShopPage(view3);
            }
        });
        LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(TAB_KITS, TAB_KITS);
        layoutParams4.leftMargin = px(8.0f);
        linearLayout8.addView(chip, layoutParams4);
        LinearLayout.LayoutParams layoutParams5 = new LinearLayout.LayoutParams(TAB_HOME, px(34.0f));
        layoutParams5.topMargin = px(6.0f);
        linearLayout5.addView(linearLayout8, layoutParams5);
        FrameLayout frameLayout2 = new FrameLayout(context);
        SocialViews.Scroll scroll2 = new SocialViews.Scroll(context);
        this.gridScroll = scroll2;
        scroll2.setVerticalScrollBarEnabled(NS);
        scroll2.setClipToPadding(NS);
        scroll2.setPadding(0, px(8.0f), 0, px(14.0f));
        Grid grid = new Grid(context);
        this.grid = grid;
        scroll2.addView(grid, new ViewGroup.LayoutParams(TAB_HOME, TAB_KITS));
        frameLayout2.addView(scroll2, new FrameLayout.LayoutParams(TAB_HOME, TAB_HOME));
        TextView text4 = text("", 14.0f, -1514280, NS);
        this.emptyText = text4;
        text4.setGravity(17);
        text4.setLineSpacing(0.0f, 1.15f);
        text4.setPadding(px(30.0f), 0, px(30.0f), 0);
        text4.setVisibility(CAT_GEAR);
        frameLayout2.addView(text4, new FrameLayout.LayoutParams(TAB_HOME, TAB_HOME));
        linearLayout5.addView(frameLayout2, new LinearLayout.LayoutParams(TAB_HOME, 0, 1.0f));
        this.filtersRow = linearLayout8;
        this.gridArea = frameLayout2;
        MercPanel mercPanel = new MercPanel(context, mercHost());
        this.mercPanel = mercPanel;
        mercPanel.setVisibility(CAT_GEAR);
        linearLayout5.addView(mercPanel, new LinearLayout.LayoutParams(TAB_HOME, 0, 1.0f));
        FrameLayout frameLayout3 = new FrameLayout(context);
        this.pageArea = frameLayout3;
        frameLayout3.setVisibility(CAT_GEAR);
        linearLayout5.addView(frameLayout3, new LinearLayout.LayoutParams(TAB_HOME, 0, 1.0f));
        this.home = new ShopHome(context, homeHost());
        linearLayout2.addView(linearLayout5, new LinearLayout.LayoutParams(0, TAB_HOME, 1.0f));
        FrameLayout frameLayout4 = new FrameLayout(context);
        this.detailLayer = frameLayout4;
        frameLayout4.setVisibility(CAT_GEAR);
        frameLayout.addView(frameLayout4, new FrameLayout.LayoutParams(TAB_HOME, TAB_HOME));
        FrameLayout frameLayout5 = new FrameLayout(context);
        this.topupLayer = frameLayout5;
        frameLayout5.setVisibility(CAT_GEAR);
        frameLayout.addView(frameLayout5, new FrameLayout.LayoutParams(TAB_HOME, TAB_HOME));
        TextView text5 = text("", 14.0f, -1252408, true);
        this.toast = text5;
        text5.setGravity(16);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setCornerRadius(px(20.0f));
        gradientDrawable.setColor(-267118064);
        gradientDrawable.setStroke(px(1.0f), -9453750);
        text5.setBackground(gradientDrawable);
        text5.setPadding(px(16.0f), px(9.0f), px(18.0f), px(10.0f));
        text5.setCompoundDrawablePadding(px(10.0f));
        text5.setVisibility(CAT_GEAR);
        FrameLayout.LayoutParams layoutParams6 = new FrameLayout.LayoutParams(TAB_KITS, TAB_KITS, 49);
        layoutParams6.topMargin = px(14.0f);
        frameLayout.addView(text5, layoutParams6);
        ValueAnimator ofFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
        this.anim = ofFloat;
        ofFloat.setDuration(9000L);
        ofFloat.setRepeatCount(TAB_HOME);
        ofFloat.setInterpolator(null);
        ofFloat.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: ru.stalker.soc.ShopPage$$ExternalSyntheticLambda6
            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                ShopPage.this.m8739lambda$new$4$rustalkersocShopPage(valueAnimator);
            }
        });
        updateSort();
        Armory armory = new Armory(context, armoryHost());
        this.armory = armory;
        armory.setVisibility(CAT_GEAR);
        frameLayout.addView(this.armory, 1, new FrameLayout.LayoutParams(TAB_HOME, TAB_HOME));
    }

    /* renamed from: lambda$new$1$ru-stalker-soc-ShopPage, reason: not valid java name */
    /* synthetic */ void m8736lambda$new$1$rustalkersocShopPage(View view) {
        openTopup();
    }

    /* renamed from: lambda$new$2$ru-stalker-soc-ShopPage, reason: not valid java name */
    /* synthetic */ void m8737lambda$new$2$rustalkersocShopPage(View view) {
        GiftSender giftSender = this.gifter;
        if (giftSender != null) {
            giftSender.finished(NS);
        }
    }

    /* renamed from: lambda$new$3$ru-stalker-soc-ShopPage, reason: not valid java name */
    /* synthetic */ void m8738lambda$new$3$rustalkersocShopPage(View view) {
        this.cheapFirst = !this.cheapFirst;
        showCat(this.cat, this.sub, true);
    }

    /* renamed from: lambda$new$4$ru-stalker-soc-ShopPage, reason: not valid java name */
    /* synthetic */ void m8739lambda$new$4$rustalkersocShopPage(ValueAnimator valueAnimator) {
        this.phase = ((Float) valueAnimator.getAnimatedValue()).floatValue();
        for (Card card : this.animated) {
            if (card.isShown()) {
                card.invalidate();
            }
        }
        MercTab mercTab = this.mercTab;
        if (mercTab != null && mercTab.isShown()) {
            this.mercTab.invalidate();
        }
        Stage stage = this.detailStage;
        if (stage == null || !stage.isShown()) {
            return;
        }
        this.detailStage.invalidate();
    }

    ShopMini.Host miniHost() {
        return new ShopMini.Host() { // from class: ru.stalker.soc.ShopPage.2
            @Override // ru.stalker.soc.ShopMini.Host
            public List<Item> priced() {
                return ShopPage.this.shown;
            }

            @Override // ru.stalker.soc.ShopMini.Host
            public Item item(String str) {
                return (Item) ShopPage.this.bySection.get(str);
            }

            @Override // ru.stalker.soc.ShopMini.Host
            public List<ShopHome.Offer> kits() {
                return ShopPage.this.kits;
            }

            @Override // ru.stalker.soc.ShopMini.Host
            public List<String> popular() {
                return ShopPage.this.popular;
            }

            @Override // ru.stalker.soc.ShopMini.Host
            public String hit() {
                return ShopPage.this.hitSection;
            }

            @Override // ru.stalker.soc.ShopMini.Host
            public boolean ready() {
                if (ShopPage.this.serverPrices == null || ShopPage.this.shown.isEmpty()) {
                    return ShopPage.NS;
                }
                return true;
            }

            @Override // ru.stalker.soc.ShopMini.Host
            public Item offerItem(ShopHome.Offer offer) {
                return ShopPage.this.offerItem(offer);
            }

            @Override // ru.stalker.soc.ShopMini.Host
            public void drawItem(Canvas canvas, Item item, RectF rectF) {
                ShopPage.this.drawItem(canvas, item, rectF.left, rectF.top, rectF.right, rectF.bottom, Math.max(rectF.width(), rectF.height()) * 0.5f, 3.0f, ShopPage.NS);
            }
        };
    }

    void prefetch() {
        reload();
    }

    void openPick(ShopMini.Pick pick) {
        if (pick == null) {
            return;
        }
        if (pick.offer != null) {
            openSection("kits");
            return;
        }
        Item item = this.bySection.get(pick.it.s);
        if (item == null || item.cat < 0) {
            return;
        }
        openArmoryItem(item);
    }

    View view() {
        return this.root;
    }

    void onShow() {
        reload();
        if (this.serverPrices != null && !this.demo) {
            refreshWallet(true);
        }
        if (this.awaitTopupUntil > System.currentTimeMillis()) {
            this.ui.postDelayed(this.topupPoll, 1000L);
        }
        if (!this.anim.isStarted()) {
            this.anim.start();
        }
        if (!giftMode() && this.armory.getVisibility() != 0 && this.pendingSection == null) {
            openArmoryCat(102);
            if (this.shown.isEmpty()) {
                this.armoryAuto = true;
            }
        }
        if (this.page != 0) {
            this.home.onShow();
        }
        if (this.mercShown && this.mercPanel.getVisibility() == 0) {
            this.mercPanel.onShow();
        }
    }

    void onHide() {
        this.anim.cancel();
        this.mercPanel.onHide();
        this.home.onHide();
        this.armory.onHide();
        this.armory.setVisibility(CAT_GEAR);
        this.ui.removeCallbacks(this.topupPoll);
    }

    static final class GiftItem {
        Bitmap icon;
        int maxQty;
        String name;
        int price;
        String s;
        boolean stackable;
        String sub;
        String tier;
        int tierColor;

        GiftItem() {
        }
    }

    private GiftItem giftItem(Item item) {
        String str;
        GiftItem giftItem = new GiftItem();
        giftItem.s = item.s;
        giftItem.name = item.name;
        String kind = kind(item);
        if (item.weight > 0.0f) {
            str = " · " + fmtWeight(item.weight);
        } else {
            str = "";
        }
        giftItem.sub = kind + str;
        giftItem.tier = TIER_NAME[item.tier];
        giftItem.tierColor = TIER_COLOR[item.tier];
        giftItem.price = item.price;
        giftItem.stackable = (!item.stackable() || item.maxQty <= 1) ? NS : true;
        giftItem.maxQty = giftItem.stackable ? Math.min(10, item.maxQty) : 1;
        giftItem.icon = item.icon;
        return giftItem;
    }

    void setGift(String str, GiftSender giftSender) {
        this.giftNick = str;
        if (str == null) {
            giftSender = null;
        }
        this.gifter = giftSender;
        int i = 0;
        this.giftBanner.setVisibility(str == null ? CAT_GEAR : 0);
        this.giftBanner.invalidate();
        if (this.detailLayer.getVisibility() == 0) {
            this.detailLayer.setVisibility(CAT_GEAR);
            this.detailLayer.removeAllViews();
            this.detailStage = null;
        }
        if (this.items.isEmpty()) {
            return;
        }
        if (str == null && (i = this.page) == 0) {
            i = 1;
        }
        this.page = i;
        setItems(this.items);
    }

    boolean giftMode() {
        if (this.gifter != null) {
            return true;
        }
        return NS;
    }

    boolean back() {
        if (this.topupLayer.getVisibility() == 0) {
            closeTopup();
            return true;
        }
        if (this.armory.getVisibility() == 0) {
            if (this.armory.isHome()) {
                return NS;
            }
            this.armory.openCat(102);
            return true;
        }
        if (!giftMode() && !this.items.isEmpty()) {
            openArmoryCat(102);
            return true;
        }
        if (this.detailLayer.getVisibility() != 0) {
            return NS;
        }
        closeDetail();
        return true;
    }

    private void reload() {
        final File shopDir = this.host.shopDir();
        this.io.execute(new Runnable() { // from class: ru.stalker.soc.ShopPage$$ExternalSyntheticLambda20
            @Override // java.lang.Runnable
            public final void run() {
                ShopPage.this.m8762lambda$reload$7$rustalkersocShopPage(shopDir);
            }
        });
    }

    /* JADX WARN: Can't wrap try/catch for region: R(14:0|1|(1:3)(1:115)|(1:114)(1:7)|(4:110|111|10|(6:27|(3:51|52|(14:54|55|56|(1:58)(1:104)|59|(2:62|60)|63|64|(8:67|68|69|70|71|(2:77|78)(7:80|81|82|83|(1:88)|89|90)|79|65)|99|100|101|42|(1:48)(2:46|47)))|29|30|31|32)(2:16|(2:18|(2:24|25)(1:22))(1:26)))|9|10|(1:12)|27|(0)|29|30|31|32) */
    /* JADX WARN: Code restructure failed: missing block: B:34:0x016e, code lost:
    
        r0 = th;
     */
    /* JADX WARN: Removed duplicated region for block: B:38:0x0179  */
    /* JADX WARN: Removed duplicated region for block: B:44:0x01b1  */
    /* JADX WARN: Removed duplicated region for block: B:49:? A[ADDED_TO_REGION, RETURN, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:51:0x0070 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* renamed from: lambda$reload$7$ru-stalker-soc-ShopPage, reason: not valid java name */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    /* synthetic */ void m8762lambda$reload$7$rustalkersocShopPage(java.io.File r21) {
        /*
            Method dump skipped, instructions count: 441
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.soc.ShopPage.m8762lambda$reload$7$rustalkersocShopPage(java.io.File):void");
    }

    /* renamed from: lambda$reload$6$ru-stalker-soc-ShopPage, reason: not valid java name */
    /* synthetic */ void m8761lambda$reload$6$rustalkersocShopPage(long j, String str, String str2, List list) {
        m8760lambda$reload$5$rustalkersocShopPage(j);
        if (str != null) {
            showEmpty(str);
            return;
        }
        this.loadedStamp = str2;
        this.atlasLoaded = true;
        setItems(list);
    }

    private void loadServer() {
        final File shopDir = this.host.shopDir();
        this.io.execute(new Runnable() { // from class: ru.stalker.soc.ShopPage$$ExternalSyntheticLambda54
            @Override // java.lang.Runnable
            public final void run() {
                ShopPage.this.m8733lambda$loadServer$14$rustalkersocShopPage(shopDir);
            }
        });
    }

    /* JADX WARN: Removed duplicated region for block: B:72:0x01e7  */
    /* JADX WARN: Removed duplicated region for block: B:75:? A[RETURN, SYNTHETIC] */
    /* renamed from: lambda$loadServer$14$ru-stalker-soc-ShopPage, reason: not valid java name */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    /* synthetic */ void m8733lambda$loadServer$14$rustalkersocShopPage(java.io.File r18) {
        /*
            Method dump skipped, instructions count: 491
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.soc.ShopPage.m8733lambda$loadServer$14$rustalkersocShopPage(java.io.File):void");
    }

    /* renamed from: lambda$loadServer$8$ru-stalker-soc-ShopPage, reason: not valid java name */
    /* synthetic */ void m8734lambda$loadServer$8$rustalkersocShopPage(JSONArray jSONArray) {
        this.promos = jSONArray;
    }

    /* renamed from: lambda$loadServer$9$ru-stalker-soc-ShopPage, reason: not valid java name */
    /* synthetic */ void m8735lambda$loadServer$9$rustalkersocShopPage(List list, List list2, List list3, List list4, List list5, List list6, String str) {
        this.kits.clear();
        this.kits.addAll(list);
        this.services.clear();
        this.services.addAll(list2);
        this.peace.clear();
        this.peace.addAll(list3);
        this.popular.clear();
        this.popular.addAll(list4);
        this.dlPacks = list5;
        this.packCards = list6;
        if (str.isEmpty() || "null".equals(str)) {
            str = null;
        }
        this.hitSection = str;
    }

    /* renamed from: lambda$loadServer$10$ru-stalker-soc-ShopPage, reason: not valid java name */
    /* synthetic */ void m8729lambda$loadServer$10$rustalkersocShopPage(String str) {
        if (!str.startsWith("https://stalker-mobile.ru/")) {
            str = null;
        }
        this.topupUi = str;
    }

    /* renamed from: lambda$loadServer$11$ru-stalker-soc-ShopPage, reason: not valid java name */
    /* synthetic */ void m8730lambda$loadServer$11$rustalkersocShopPage(String str) {
        if (str.isEmpty()) {
            str = null;
        }
        this.payNote = str;
    }

    /* renamed from: lambda$loadServer$12$ru-stalker-soc-ShopPage, reason: not valid java name */
    /* synthetic */ void m8731lambda$loadServer$12$rustalkersocShopPage(int i, int i2, int[][] iArr) {
        this.customMin = i;
        this.customMax = i2;
        if (iArr != null) {
            this.customBonus = iArr;
        }
    }

    /* renamed from: lambda$loadServer$13$ru-stalker-soc-ShopPage, reason: not valid java name */
    /* synthetic */ void m8732lambda$loadServer$13$rustalkersocShopPage(JSONObject jSONObject, Map map, int[][] iArr, boolean z) {
        if (jSONObject != null) {
            this.mercPanel.setCatalog(jSONObject);
        }
        if (map == null) {
            return;
        }
        this.serverPrices = map;
        this.serverLoadedAt = System.currentTimeMillis();
        if (iArr != null) {
            this.packs = iArr;
        }
        this.payReady = z;
        setItems(this.items);
        if (iArr == null || this.topupLayer.getChildCount() <= 0) {
            return;
        }
        openTopup();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showHistory() {
        final File shopDir = this.host.shopDir();
        final String wallet = this.host.wallet();
        this.io.execute(new Runnable() { // from class: ru.stalker.soc.ShopPage$$ExternalSyntheticLambda53
            @Override // java.lang.Runnable
            public final void run() {
                ShopPage.this.m8774lambda$showHistory$16$rustalkersocShopPage(shopDir, wallet);
            }
        });
    }

    /* renamed from: lambda$showHistory$16$ru-stalker-soc-ShopPage, reason: not valid java name */
    /* synthetic */ void m8774lambda$showHistory$16$rustalkersocShopPage(File file, String str) {
        final String str2;
        try {
            ShopApi.Reply reply = ShopApi.get(file, "history?w=" + str);
            if (reply.ok()) {
                str2 = historyText(reply.body);
            } else if (reply.code == 404) {
                str2 = "История появится после обновления сервера.";
            } else {
                str2 = "Не удалось получить историю (" + reply.code + ").";
            }
        } catch (Exception unused) {
            str2 = "Нет связи с сервером магазина.";
        }
        this.ui.post(new Runnable() { // from class: ru.stalker.soc.ShopPage$$ExternalSyntheticLambda41
            @Override // java.lang.Runnable
            public final void run() {
                ShopPage.this.m8773lambda$showHistory$15$rustalkersocShopPage(str2);
            }
        });
    }

    /* renamed from: lambda$showHistory$15$ru-stalker-soc-ShopPage, reason: not valid java name */
    /* synthetic */ void m8773lambda$showHistory$15$rustalkersocShopPage(String str) {
        ScrollView scrollView = new ScrollView(this.ctx);
        TextView textView = new TextView(this.ctx);
        textView.setText(str);
        textView.setTextSize(14.0f);
        textView.setTextColor(-1514280);
        int round = Math.round(this.ctx.getResources().getDisplayMetrics().density * 16.0f);
        int i = round / 2;
        textView.setPadding(round, i, round, i);
        scrollView.addView(textView);
        new AlertDialog.Builder(this.ctx, android.R.style.Theme.DeviceDefault.Dialog.Alert).setTitle("История покупок").setView(scrollView).setPositiveButton("Закрыть", (DialogInterface.OnClickListener) null).show();
    }

    private static String historyText(JSONObject jSONObject) {
        String str;
        StringBuilder sb = new StringBuilder("ПОКУПКИ\n");
        JSONArray optJSONArray = jSONObject.optJSONArray("orders");
        JSONArray optJSONArray2 = jSONObject.optJSONArray("topups");
        if (optJSONArray == null || optJSONArray.length() == 0) {
            sb.append("Покупок пока нет.\n");
        } else {
            for (int i = 0; i < optJSONArray.length(); i++) {
                JSONObject optJSONObject = optJSONArray.optJSONObject(i);
                if (optJSONObject != null) {
                    sb.append(when(optJSONObject.optString("at")));
                    sb.append(" — ");
                    sb.append(optJSONObject.optString("name"));
                    if (optJSONObject.optInt("n", 1) > 1) {
                        sb.append(" ×");
                        sb.append(optJSONObject.optInt("n"));
                    }
                    sb.append(", ");
                    sb.append(fmt(optJSONObject.optLong("total")));
                    sb.append(" жет. · ");
                    sb.append(HISTORY_GAMES.getOrDefault(optJSONObject.optString("game"), optJSONObject.optString("game")));
                    sb.append(optJSONObject.optBoolean("delivered") ? "" : " · ждёт доставки в игре");
                    sb.append('\n');
                }
            }
        }
        sb.append("\nПОПОЛНЕНИЯ И ПОДАРКИ\n");
        if (optJSONArray2 == null || optJSONArray2.length() == 0) {
            sb.append("Пока нет.\n");
        } else {
            for (int i2 = 0; i2 < optJSONArray2.length(); i2++) {
                JSONObject optJSONObject2 = optJSONArray2.optJSONObject(i2);
                if (optJSONObject2 != null) {
                    String optString = optJSONObject2.optString("kind");
                    if ("topup".equals(optString)) {
                        str = "пополнение";
                    } else if ("gift".equals(optString)) {
                        str = "подарок";
                    } else if ("prize".equals(optString)) {
                        str = "призовой фонд";
                    } else {
                        str = "welcome".equals(optString) ? "приветственные жетоны" : "legend".equals(optString) ? "легенда дня" : "начисление";
                    }
                    sb.append(when(optJSONObject2.optString("at")));
                    sb.append(" — +");
                    sb.append(fmt(optJSONObject2.optLong("tokens")));
                    sb.append(" жет., ");
                    sb.append(str);
                    sb.append('\n');
                }
            }
        }
        sb.append("\nКупленные вещи доставляются в рюкзак в игре один раз; жетоны и формы привязаны к кошельку и сохраняются после переустановки.");
        return sb.toString();
    }

    private static String when(String str) {
        try {
            String replace = str.replace(' ', 'T');
            if (replace.matches(".*[+-]\\d\\d$")) {
                replace = replace + ":00";
            }
            return OffsetDateTime.parse(replace).atZoneSameInstant(ZoneId.systemDefault()).format(DateTimeFormatter.ofPattern("dd.MM.yyyy HH:mm"));
        } catch (Exception unused) {
            return str.length() >= 16 ? str.substring(0, 16) : str;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void refreshWallet(final boolean z) {
        final File shopDir = this.host.shopDir();
        final String wallet = this.host.wallet();
        final int[] iArr = {TAB_HOME};
        this.io.execute(new Runnable() { // from class: ru.stalker.soc.ShopPage$$ExternalSyntheticLambda70
            @Override // java.lang.Runnable
            public final void run() {
                ShopPage.this.m8759lambda$refreshWallet$18$rustalkersocShopPage(shopDir, wallet, iArr, z);
            }
        });
    }

    /* renamed from: lambda$refreshWallet$18$ru-stalker-soc-ShopPage, reason: not valid java name */
    /* synthetic */ void m8759lambda$refreshWallet$18$rustalkersocShopPage(File file, String str, int[] iArr, final boolean z) {
        try {
            ShopApi.Reply reply = ShopApi.get(file, "wallet?w=" + str);
            r2 = reply.ok() ? reply.body.optLong("balance", -1L) : -1L;
            if (reply.ok()) {
                iArr[0] = reply.body.optInt("bag", TAB_HOME);
            } else if (reply.code == 403) {
                r2 = -2;
            }
        } catch (Exception unused) {
        }
        final long j = r2;
        final int i = iArr[0];
        this.ui.post(new Runnable() { // from class: ru.stalker.soc.ShopPage$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                ShopPage.this.m8758lambda$refreshWallet$17$rustalkersocShopPage(i, j, z);
            }
        });
    }

    /* renamed from: lambda$refreshWallet$17$ru-stalker-soc-ShopPage, reason: not valid java name */
    /* synthetic */ void m8758lambda$refreshWallet$17$rustalkersocShopPage(int i, long j, boolean z) {
        setBagKg(i);
        if (j == -2) {
            showToast("Кошелёк привязан к другому устройству — напишите в поддержку", NS);
            return;
        }
        if (j < 0) {
            if (z) {
                return;
            }
            showToast("Нет связи с магазином — баланс не обновился", NS);
            return;
        }
        long j2 = this.balance;
        if (j2 >= 0 && j > j2) {
            this.balance = j;
            this.balanceChip.animateTo(j2, j);
            long j3 = j - j2;
            showToast("Зачислено: +" + fmt(j3) + " " + plural(j3, "жетон", "жетона", "жетонов"), true);
            this.awaitTopupUntil = 0L;
            if (this.topupLayer.getVisibility() == 0) {
                closeTopup();
            }
            buyPending();
        } else {
            this.balance = j;
            this.balanceChip.set(j);
        }
        TopupWeb topupWeb = this.topupWeb;
        if (topupWeb != null) {
            topupWeb.balance(this.balance);
        }
        this.armory.balanceChanged();
    }

    /* JADX WARN: Removed duplicated region for block: B:48:0x01ae  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private java.util.List<ru.stalker.soc.ShopPage.Item> parse(java.lang.String r14) throws java.lang.Exception {
        /*
            Method dump skipped, instructions count: 459
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.soc.ShopPage.parse(java.lang.String):java.util.List");
    }

    private static String cleanText(String str) {
        return str.replace("\\n", "\n").replaceAll("%c\\[[^\\]]*\\]", "").replaceAll("[ \t]*\n[ \t]*", "\n").replaceAll("\n{3,}", "\n\n").trim();
    }

    private static boolean hasCyrillic(String str) {
        for (int i = 0; i < str.length(); i++) {
            char charAt = str.charAt(i);
            if (charAt >= 1024 && charAt <= 1279) {
                return true;
            }
        }
        return NS;
    }

    private static boolean hasSynth(List<Item> list) {
        Iterator<Item> it = list.iterator();
        while (it.hasNext()) {
            if (it.next().synth) {
                return true;
            }
        }
        return NS;
    }

    private List<Item> packCards(List<ShopPacks.Pack> list, File file) {
        ArrayList arrayList = new ArrayList();
        Paint paint = null;
        for (ShopPacks.Pack pack : list) {
            if (!pack.cat.isEmpty()) {
                try {
                    JSONArray jSONArray = new JSONArray();
                    Iterator<JSONObject> it = pack.cat.values().iterator();
                    while (it.hasNext()) {
                        JSONObject jSONObject = new JSONObject(it.next().toString());
                        jSONObject.remove("x");
                        jSONObject.remove("e");
                        if (!jSONObject.has("g")) {
                            jSONObject.put("g", new JSONArray("[0,0,1,1]"));
                        }
                        jSONArray.put(jSONObject);
                    }
                    for (Item item : parse(new JSONObject().put("items", jSONArray).toString())) {
                        item.synth = true;
                        Bitmap icon = ShopPacks.icon(file, pack, item.s);
                        if (icon != null) {
                            item.icon = icon;
                            if (paint == null) {
                                Paint paint2 = new Paint();
                                try {
                                    paint2.setMaskFilter(new BlurMaskFilter(px(5.0f), BlurMaskFilter.Blur.NORMAL));
                                    paint = paint2;
                                } catch (Exception unused) {
                                    paint = paint2;
                                }
                            }
                            item.shadowOff = new int[2];
                            item.shadow = icon.extractAlpha(paint, item.shadowOff);
                        }
                        arrayList.add(item);
                    }
                } catch (Exception unused2) {
                }
            }
        }
        return arrayList;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public ShopPacks.Pack packToGet(String str) {
        File gameDir;
        ShopPacks.Pack of = ShopPacks.of(this.dlPacks, str);
        if (of == null || (gameDir = this.host.gameDir()) == null || ShopPacks.installed(gameDir, of)) {
            return null;
        }
        return of;
    }

    private void downloadThen(final ShopPacks.Pack pack, final TextView textView, final Runnable runnable) {
        if (this.packBusy) {
            return;
        }
        this.packBusy = true;
        final CharSequence text = textView.getText();
        textView.setText("Загрузка модели…");
        textView.setAlpha(0.8f);
        final File gameDir = this.host.gameDir();
        new Thread(new Runnable() { // from class: ru.stalker.soc.ShopPage$$ExternalSyntheticLambda64
            @Override // java.lang.Runnable
            public final void run() {
                ShopPage.this.m8728lambda$downloadThen$20$rustalkersocShopPage(gameDir, pack, textView, text, runnable);
            }
        }, "shop-pack").start();
    }

    /* renamed from: ru.stalker.soc.ShopPage$3, reason: invalid class name */
    class AnonymousClass3 implements GameDownload.Listener {
        final /* synthetic */ TextView val$button;

        @Override // ru.stalker.soc.GameDownload.Listener
        public void onStatus(String str) {
        }

        AnonymousClass3(TextView textView) {
            this.val$button = textView;
        }

        @Override // ru.stalker.soc.GameDownload.Listener
        public void onProgress(String str, long j, long j2) {
            final int min = j2 > 0 ? (int) Math.min(99L, (j * 100) / j2) : 0;
            Handler handler = ShopPage.this.ui;
            final TextView textView = this.val$button;
            handler.post(new Runnable() { // from class: ru.stalker.soc.ShopPage$3$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    textView.setText("ЗАГРУЗКА " + min + " %");
                }
            });
        }
    }

    /* renamed from: lambda$downloadThen$20$ru-stalker-soc-ShopPage, reason: not valid java name */
    /* synthetic */ void m8728lambda$downloadThen$20$rustalkersocShopPage(final File file, final ShopPacks.Pack pack, final TextView textView, final CharSequence charSequence, final Runnable runnable) {
        String message;
        try {
            ShopPacks.ensure(this.ctx, file, pack, new AnonymousClass3(textView), new AtomicBoolean());
            message = null;
        } catch (IOException e) {
            message = e.getMessage();
        }
        final String str = message;
        this.ui.post(new Runnable() { // from class: ru.stalker.soc.ShopPage$$ExternalSyntheticLambda9
            @Override // java.lang.Runnable
            public final void run() {
                ShopPage.this.m8727lambda$downloadThen$19$rustalkersocShopPage(textView, charSequence, str, file, pack, runnable);
            }
        });
    }

    /* renamed from: lambda$downloadThen$19$ru-stalker-soc-ShopPage, reason: not valid java name */
    /* synthetic */ void m8727lambda$downloadThen$19$rustalkersocShopPage(TextView textView, CharSequence charSequence, String str, File file, ShopPacks.Pack pack, Runnable runnable) {
        this.packBusy = NS;
        textView.setAlpha(1.0f);
        textView.setText(charSequence);
        if (str != null) {
            showToast("Не удалось скачать модель: " + str + ". Жетоны не списаны", NS);
            return;
        }
        if (!ShopPacks.installed(file, pack)) {
            showToast("Модель скачана, но не подключилась — откройте магазин ещё раз", NS);
            return;
        }
        Armory armory = this.armory;
        if (armory != null) {
            armory.dataChanged();
        }
        runnable.run();
    }

    private void setItems(List<Item> list) {
        List<Item> arrayList;
        List<Item> list2;
        int i;
        int i2;
        if (!this.packCards.isEmpty() || hasSynth(list)) {
            HashSet hashSet = new HashSet();
            arrayList = new ArrayList<>();
            for (Item item : list) {
                if (!item.synth) {
                    arrayList.add(item);
                    hashSet.add(item.s);
                }
            }
            for (Item item2 : this.packCards) {
                if (!hashSet.contains(item2.s)) {
                    arrayList.add(item2);
                }
            }
        } else {
            arrayList = list;
        }
        if (this.serverPrices != null) {
            ArrayList arrayList2 = new ArrayList();
            for (Item item3 : arrayList) {
                int[] iArr = this.serverPrices.get(item3.s);
                if (iArr != null) {
                    item3.price = iArr[0];
                    if (iArr.length <= 2 || (i2 = iArr[2]) <= iArr[0]) {
                        i2 = 0;
                    }
                    item3.old = i2;
                    item3.maxQty = Math.max(1, iArr[1]);
                    arrayList2.add(item3);
                }
            }
            list2 = arrayList2;
        } else {
            list2 = arrayList;
        }
        this.items = arrayList;
        this.shown = list2;
        this.bySection.clear();
        this.maxCache.clear();
        for (Item item4 : arrayList) {
            this.bySection.put(item4.s, item4);
        }
        this.mercPanel.itemsChanged();
        Armory armory = this.armory;
        if (armory != null) {
            armory.dataChanged();
        }
        if (this.armoryAuto && !giftMode() && !this.shown.isEmpty() && this.armory != null) {
            this.armoryAuto = NS;
            this.ui.post(new Runnable() { // from class: ru.stalker.soc.ShopPage$$ExternalSyntheticLambda56
                @Override // java.lang.Runnable
                public final void run() {
                    ShopPage.this.m8763lambda$setItems$21$rustalkersocShopPage();
                }
            });
        }
        this.tabList.removeAllViews();
        this.tabs.clear();
        this.mercTab = null;
        boolean giftMode = giftMode();
        if (!giftMode) {
            addTab(TAB_HOME, "Витрина", "sh_i_home", 0, new Runnable() { // from class: ru.stalker.soc.ShopPage$$ExternalSyntheticLambda57
                @Override // java.lang.Runnable
                public final void run() {
                    ShopPage.this.m8764lambda$setItems$22$rustalkersocShopPage();
                }
            });
            if (!this.kits.isEmpty()) {
                addTab(TAB_KITS, "Наборы", "sh_i_kits", this.kits.size(), new Runnable() { // from class: ru.stalker.soc.ShopPage$$ExternalSyntheticLambda58
                    @Override // java.lang.Runnable
                    public final void run() {
                        ShopPage.this.m8765lambda$setItems$23$rustalkersocShopPage();
                    }
                });
            }
            if (!this.services.isEmpty() || !this.peace.isEmpty()) {
                addTab(TAB_SERVICES, "Услуги", "sh_i_services", this.services.size() + this.peace.size(), new Runnable() { // from class: ru.stalker.soc.ShopPage$$ExternalSyntheticLambda59
                    @Override // java.lang.Runnable
                    public final void run() {
                        ShopPage.this.m8766lambda$setItems$24$rustalkersocShopPage();
                    }
                });
            }
            if (this.mercPanel.ready()) {
                addTab(TAB_MERCS, "Наёмники", "sh_i_mercs", 0, new Runnable() { // from class: ru.stalker.soc.ShopPage$$ExternalSyntheticLambda60
                    @Override // java.lang.Runnable
                    public final void run() {
                        ShopPage.this.showMercs();
                    }
                });
            }
            if (!this.bagDefs.isEmpty()) {
                addTab(TAB_BAGS, "Рюкзаки", "sh_bp3", this.bagDefs.size(), new Runnable() { // from class: ru.stalker.soc.ShopPage$$ExternalSyntheticLambda61
                    @Override // java.lang.Runnable
                    public final void run() {
                        ShopPage.this.m8767lambda$setItems$25$rustalkersocShopPage();
                    }
                });
            } else if (NS && !nsBags().isEmpty()) {
                addTab(TAB_BAGS, "Рюкзаки", "sh_bp3", nsBags().size(), new Runnable() { // from class: ru.stalker.soc.ShopPage$$ExternalSyntheticLambda62
                    @Override // java.lang.Runnable
                    public final void run() {
                        ShopPage.this.m8768lambda$setItems$26$rustalkersocShopPage();
                    }
                });
            }
        }
        for (final int i3 = 0; i3 < CATS.length; i3++) {
            Iterator<Item> it = list2.iterator();
            int i4 = 0;
            while (it.hasNext()) {
                if (it.next().cat == i3) {
                    i4++;
                }
            }
            if (i4 != 0) {
                addTab(i3, CATS[i3], ShopHome.CAT_ICON[i3], i4, new Runnable() { // from class: ru.stalker.soc.ShopPage$$ExternalSyntheticLambda63
                    @Override // java.lang.Runnable
                    public final void run() {
                        ShopPage.this.m8769lambda$setItems$27$rustalkersocShopPage(i3);
                    }
                });
            }
        }
        if (this.tabs.isEmpty()) {
            showEmpty("В вашей копии игры не нашлось предметов для магазина.");
            return;
        }
        if (giftMode || this.pendingSection == null || !applySection()) {
            if (!giftMode && this.mercShown && this.mercPanel.ready()) {
                showMercs();
                return;
            }
            if (!giftMode && (i = this.page) != 0) {
                showPage(i);
                return;
            }
            Iterator<CatTab> it2 = this.tabs.iterator();
            boolean z = false;
            while (it2.hasNext()) {
                z |= it2.next().idx == this.cat;
            }
            int i5 = TAB_HOME;
            for (CatTab catTab : this.tabs) {
                if (catTab.idx >= 0 && i5 < 0) {
                    i5 = catTab.idx;
                }
            }
            if (i5 < 0) {
                showPage(1);
                return;
            }
            if (z) {
                i5 = this.cat;
            }
            showCat(i5, this.sub, true);
        }
    }

    /* renamed from: lambda$setItems$21$ru-stalker-soc-ShopPage, reason: not valid java name */
    /* synthetic */ void m8763lambda$setItems$21$rustalkersocShopPage() {
        openArmoryCat(102);
    }

    /* renamed from: lambda$setItems$22$ru-stalker-soc-ShopPage, reason: not valid java name */
    /* synthetic */ void m8764lambda$setItems$22$rustalkersocShopPage() {
        if (giftMode()) {
            showPage(1);
        } else {
            openArmoryCat(102);
        }
    }

    /* renamed from: lambda$setItems$23$ru-stalker-soc-ShopPage, reason: not valid java name */
    /* synthetic */ void m8765lambda$setItems$23$rustalkersocShopPage() {
        showPage(2);
    }

    /* renamed from: lambda$setItems$24$ru-stalker-soc-ShopPage, reason: not valid java name */
    /* synthetic */ void m8766lambda$setItems$24$rustalkersocShopPage() {
        showPage(3);
    }

    /* renamed from: lambda$setItems$25$ru-stalker-soc-ShopPage, reason: not valid java name */
    /* synthetic */ void m8767lambda$setItems$25$rustalkersocShopPage() {
        openArmoryCat(100);
    }

    /* renamed from: lambda$setItems$26$ru-stalker-soc-ShopPage, reason: not valid java name */
    /* synthetic */ void m8768lambda$setItems$26$rustalkersocShopPage() {
        openArmoryCat(100);
    }

    /* renamed from: lambda$setItems$27$ru-stalker-soc-ShopPage, reason: not valid java name */
    /* synthetic */ void m8769lambda$setItems$27$rustalkersocShopPage(int i) {
        this.mercShown = NS;
        if (giftMode()) {
            showCat(i, 0, true);
        } else {
            openArmoryCat(i);
        }
    }

    private void showEmpty(String str) {
        this.emptyText.setText(str);
        this.emptyText.setVisibility(0);
        this.gridScroll.setVisibility(CAT_GEAR);
        this.title.setText("Магазин");
        this.subtitle.setText("");
    }

    private void showCat(int i, int i2, boolean z) {
        String str;
        if (this.page != 0) {
            hidePage();
        }
        if (this.mercPanel.getVisibility() == 0) {
            this.mercPanel.onHide();
            this.mercPanel.setVisibility(CAT_GEAR);
        }
        this.filtersRow.setVisibility(0);
        this.gridArea.setVisibility(0);
        boolean z2 = i != this.cat;
        this.cat = i;
        if (i != 0) {
            i2 = 0;
        }
        this.sub = i2;
        this.emptyText.setVisibility(CAT_GEAR);
        this.gridScroll.setVisibility(0);
        for (CatTab catTab : this.tabs) {
            catTab.setSel(catTab.idx == this.cat);
        }
        this.title.setText(CATS[this.cat]);
        ArrayList arrayList = new ArrayList();
        for (Item item : this.shown) {
            if (item.cat == this.cat && (this.sub == 0 || item.sub == this.sub)) {
                arrayList.add(item);
            }
        }
        Collections.sort(arrayList, new Comparator() { // from class: ru.stalker.soc.ShopPage$$ExternalSyntheticLambda42
            @Override // java.util.Comparator
            public final int compare(Object obj, Object obj2) {
                return ShopPage.this.m8770lambda$showCat$28$rustalkersocShopPage((ShopPage.Item) obj, (ShopPage.Item) obj2);
            }
        });
        this.subtitle.setText(CAT_SUB[this.cat] + " · " + arrayList.size() + " " + plural(arrayList.size(), "предмет", "предмета", "предметов"));
        this.chipRow.removeAllViews();
        this.chips.clear();
        if (this.cat == 0) {
            final int i3 = 0;
            while (i3 < WEAPON_SUBS.length) {
                boolean z3 = i3 == 0;
                for (Item item2 : this.shown) {
                    z3 |= item2.cat == 0 && item2.sub == i3;
                }
                if (z3) {
                    TextView chip = chip(WEAPON_SUBS[i3], i3 == this.sub);
                    chip.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.soc.ShopPage$$ExternalSyntheticLambda43
                        @Override // android.view.View.OnClickListener
                        public final void onClick(View view) {
                            ShopPage.this.m8771lambda$showCat$29$rustalkersocShopPage(i3, view);
                        }
                    });
                    LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(TAB_KITS, TAB_KITS);
                    layoutParams.rightMargin = px(6.0f);
                    this.chipRow.addView(chip, layoutParams);
                    this.chips.add(chip);
                }
                i3++;
            }
        } else {
            if (giftMode()) {
                str = "Выберите подарок для «" + this.giftNick + "» — он придёт ему в рюкзак";
            } else {
                str = this.host.inGame() ? "Покупка сразу попадает в рюкзак" : "Покупки придут в рюкзак при входе в игру";
            }
            TextView text = text(str, 12.0f, -6646140, NS);
            text.setGravity(16);
            this.chipRow.addView(text, new LinearLayout.LayoutParams(TAB_KITS, TAB_HOME));
        }
        updateSort();
        this.grid.removeAllViews();
        this.animated.clear();
        Grid grid = this.grid;
        int i4 = this.cat;
        grid.minCell = px(i4 == 0 ? 196.0f : i4 == 2 ? 150.0f : 136.0f);
        for (int i5 = 0; i5 < arrayList.size(); i5++) {
            final Item item3 = (Item) arrayList.get(i5);
            Card card = new Card(this.ctx, item3);
            card.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.soc.ShopPage$$ExternalSyntheticLambda44
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    ShopPage.this.m8772lambda$showCat$30$rustalkersocShopPage(item3, view);
                }
            });
            this.grid.addView(card);
            if (item3.special()) {
                this.animated.add(card);
            }
            if (z) {
                card.setAlpha(0.0f);
                card.setTranslationY(px(16.0f));
                card.animate().alpha(1.0f).translationY(0.0f).setStartDelay(Math.min(i5, 14) * 24).setDuration(260L).setInterpolator(new DecelerateInterpolator(1.6f)).start();
            }
        }
        if (z2) {
            this.gridScroll.scrollTo(0, 0);
        }
    }

    /* renamed from: lambda$showCat$28$ru-stalker-soc-ShopPage, reason: not valid java name */
    /* synthetic */ int m8770lambda$showCat$28$rustalkersocShopPage(Item item, Item item2) {
        return this.cheapFirst ? Integer.compare(item.price, item2.price) : Integer.compare(item2.price, item.price);
    }

    /* renamed from: lambda$showCat$29$ru-stalker-soc-ShopPage, reason: not valid java name */
    /* synthetic */ void m8771lambda$showCat$29$rustalkersocShopPage(int i, View view) {
        showCat(0, i, true);
    }

    /* renamed from: lambda$showCat$30$ru-stalker-soc-ShopPage, reason: not valid java name */
    /* synthetic */ void m8772lambda$showCat$30$rustalkersocShopPage(Item item, View view) {
        if (giftMode()) {
            this.gifter.pick(giftItem(item));
        } else {
            openDetail(item);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showMercs() {
        if (this.mercPanel.ready()) {
            if (this.page != 0) {
                hidePage();
            }
            this.mercShown = true;
            Iterator<CatTab> it = this.tabs.iterator();
            while (true) {
                boolean hasNext = it.hasNext();
                boolean z = NS;
                if (!hasNext) {
                    break;
                }
                CatTab next = it.next();
                if (next.idx == TAB_MERCS) {
                    z = true;
                }
                next.setSel(z);
            }
            this.title.setText("Наёмники");
            this.subtitle.setText("Отряд за жетоны: идут за вами и бьют ваших врагов");
            this.emptyText.setVisibility(CAT_GEAR);
            this.filtersRow.setVisibility(CAT_GEAR);
            this.gridArea.setVisibility(CAT_GEAR);
            if (this.mercPanel.getVisibility() != 0) {
                this.mercPanel.setVisibility(0);
                this.mercPanel.setAlpha(0.0f);
                this.mercPanel.animate().alpha(1.0f).setDuration(220L).start();
            }
            this.mercPanel.onShow();
        }
    }

    private void addTab(int i, String str, String str2, int i2, final Runnable runnable) {
        CatTab catTab = new CatTab(this.ctx, i, str, str2, i2);
        catTab.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.soc.ShopPage$$ExternalSyntheticLambda45
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                runnable.run();
            }
        });
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(TAB_HOME, px(48.0f));
        layoutParams.setMargins(px(6.0f), px(2.0f), px(6.0f), px(3.0f));
        this.tabList.addView(catTab, layoutParams);
        this.tabs.add(catTab);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showPage(int i) {
        String str;
        View kitsPage;
        this.mercShown = NS;
        this.page = i;
        if (this.mercPanel.getVisibility() == 0) {
            this.mercPanel.onHide();
            this.mercPanel.setVisibility(CAT_GEAR);
        }
        this.filtersRow.setVisibility(CAT_GEAR);
        this.gridArea.setVisibility(CAT_GEAR);
        this.emptyText.setVisibility(CAT_GEAR);
        int i2 = i == 1 ? TAB_HOME : i == 2 ? TAB_KITS : TAB_SERVICES;
        for (CatTab catTab : this.tabs) {
            catTab.setSel(catTab.idx == i2);
        }
        this.title.setText(i == 1 ? "Витрина" : i == 2 ? "Наборы" : "Услуги");
        TextView textView = this.subtitle;
        if (i == 1) {
            str = "Лучшее из магазина на одном экране";
        } else {
            str = i == 2 ? "Готовые комплекты со скидкой — сразу в рюкзак" : "Ремонт, лечение, тайники и мир с группировками";
        }
        textView.setText(str);
        this.home.onHide();
        this.pageArea.removeAllViews();
        if (i == 1) {
            kitsPage = this.home.home();
        } else {
            kitsPage = i == 2 ? this.home.kitsPage() : this.home.servicesPage();
        }
        this.pageArea.addView(kitsPage, new FrameLayout.LayoutParams(TAB_HOME, TAB_HOME));
        this.pageArea.setVisibility(0);
        kitsPage.setAlpha(0.0f);
        kitsPage.setTranslationY(px(10.0f));
        kitsPage.animate().alpha(1.0f).translationY(0.0f).setDuration(240L).setInterpolator(new DecelerateInterpolator(1.6f)).start();
        this.home.onShow();
    }

    private void hidePage() {
        this.page = 0;
        this.home.onHide();
        this.pageArea.setVisibility(CAT_GEAR);
        this.pageArea.removeAllViews();
    }

    private ShopHome.Host homeHost() {
        return new ShopHome.Host() { // from class: ru.stalker.soc.ShopPage.4
            @Override // ru.stalker.soc.ShopHome.Host
            public List<Item> priced() {
                return ShopPage.this.shown;
            }

            @Override // ru.stalker.soc.ShopHome.Host
            public Item item(String str) {
                return (Item) ShopPage.this.bySection.get(str);
            }

            @Override // ru.stalker.soc.ShopHome.Host
            public List<ShopHome.Offer> kits() {
                return ShopPage.this.kits;
            }

            @Override // ru.stalker.soc.ShopHome.Host
            public List<ShopHome.Offer> services() {
                return ShopPage.this.services;
            }

            @Override // ru.stalker.soc.ShopHome.Host
            public List<ShopHome.Offer> peace() {
                return ShopPage.this.peace;
            }

            @Override // ru.stalker.soc.ShopHome.Host
            public List<String> popular() {
                return ShopPage.this.popular;
            }

            @Override // ru.stalker.soc.ShopHome.Host
            public JSONArray promos() {
                return ShopPage.this.promos;
            }

            @Override // ru.stalker.soc.ShopHome.Host
            public boolean mercs() {
                if (!ShopPage.this.mercPanel.ready() || ShopPage.this.giftMode()) {
                    return ShopPage.NS;
                }
                return true;
            }

            @Override // ru.stalker.soc.ShopHome.Host
            public int catCount(int i) {
                Iterator it = ShopPage.this.shown.iterator();
                int i2 = 0;
                while (it.hasNext()) {
                    if (((Item) it.next()).cat == i) {
                        i2++;
                    }
                }
                return i2;
            }

            @Override // ru.stalker.soc.ShopHome.Host
            public void openItem(Item item) {
                ShopPage.this.openDetail(item);
            }

            @Override // ru.stalker.soc.ShopHome.Host
            public void openOffer(ShopHome.Offer offer) {
                ShopPage.this.openOfferDetail(offer);
            }

            @Override // ru.stalker.soc.ShopHome.Host
            public void openCat(int i) {
                ShopPage.this.openArmoryCat(i);
            }

            @Override // ru.stalker.soc.ShopHome.Host
            public void openKits() {
                if (ShopPage.this.giftMode()) {
                    ShopPage.this.showPage(2);
                } else {
                    ShopPage.this.openArmoryCat(103);
                }
            }

            @Override // ru.stalker.soc.ShopHome.Host
            public void openServices() {
                if (ShopPage.this.giftMode()) {
                    ShopPage.this.showPage(3);
                } else {
                    ShopPage.this.openArmoryCat(104);
                }
            }

            @Override // ru.stalker.soc.ShopHome.Host
            public void openMercs() {
                if (ShopPage.this.giftMode()) {
                    ShopPage.this.showMercs();
                } else {
                    ShopPage.this.openArmoryCat(105);
                }
            }

            @Override // ru.stalker.soc.ShopHome.Host
            public void drawItem(Canvas canvas, Item item, RectF rectF) {
                ShopPage.this.drawItem(canvas, item, rectF.left, rectF.top, rectF.right, rectF.bottom, Math.max(rectF.width(), rectF.height()) * 0.5f, 3.0f, ShopPage.NS);
            }
        };
    }

    /* JADX INFO: Access modifiers changed from: private */
    public Item offerItem(ShopHome.Offer offer) {
        String str;
        Item item = new Item();
        item.s = offer.s;
        if (offer.kind == 2) {
            str = "Мир: " + offer.name;
        } else {
            str = offer.name;
        }
        item.name = str;
        item.desc = offer.desc;
        item.price = offer.price;
        item.maxQty = offer.maxQty;
        item.cat = TAB_HOME;
        return item;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void openOfferDetail(ShopHome.Offer offer) {
        final Item item;
        int i;
        String str;
        final ShopPage shopPage = this;
        if (shopPage.giftMode()) {
            return;
        }
        shopPage.detailLayer.removeAllViews();
        shopPage.detailStage = null;
        View view = new View(shopPage.ctx);
        view.setBackgroundColor(-1342177280);
        view.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.soc.ShopPage$$ExternalSyntheticLambda28
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                ShopPage.this.m8750lambda$openOfferDetail$32$rustalkersocShopPage(view2);
            }
        });
        shopPage.detailLayer.addView(view, new FrameLayout.LayoutParams(TAB_HOME, TAB_HOME));
        int max = Math.max(shopPage.px(360.0f), Math.min(shopPage.px(480.0f), Math.round(shopPage.ctx.getResources().getDisplayMetrics().widthPixels * 0.5f)));
        LinearLayout linearLayout = new LinearLayout(shopPage.ctx);
        linearLayout.setOrientation(1);
        linearLayout.setClickable(true);
        linearLayout.setBackground(shopPage.new DetailBg(-8656596));
        int px = shopPage.px(5.0f);
        linearLayout.setPadding(px, px, px, px);
        linearLayout.addView(shopPage.home.offerBody(offer, new Runnable() { // from class: ru.stalker.soc.ShopPage$$ExternalSyntheticLambda29
            @Override // java.lang.Runnable
            public final void run() {
                ShopPage.this.closeDetail();
            }
        }), new LinearLayout.LayoutParams(TAB_HOME, 0, 1.0f));
        final Item offerItem = offerItem(offer);
        LinearLayout linearLayout2 = new LinearLayout(shopPage.ctx);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        linearLayout2.setPadding(shopPage.px(12.0f), shopPage.px(8.0f), shopPage.px(12.0f), shopPage.px(4.0f));
        final int[] iArr = {1};
        final TextView buyButton = ShopHome.buyButton(shopPage.ctx);
        if (offer.maxQty > 1) {
            LinearLayout linearLayout3 = new LinearLayout(shopPage.ctx);
            linearLayout3.setOrientation(0);
            linearLayout3.setGravity(16);
            linearLayout3.setBackground(new ShopHome.FrameBg(shopPage.ctx, ShopHome.TAB, 8.0f));
            final TextView text = shopPage.text("1", 18.0f, -1252408, true);
            TextView text2 = shopPage.text("−", 22.0f, -1252408, true);
            text2.setGravity(17);
            TextView text3 = shopPage.text("+", 22.0f, -1252408, true);
            text3.setGravity(17);
            text.setGravity(17);
            linearLayout3.addView(text2, new LinearLayout.LayoutParams(shopPage.px(40.0f), shopPage.px(46.0f)));
            linearLayout3.addView(text, new LinearLayout.LayoutParams(shopPage.px(30.0f), shopPage.px(46.0f)));
            linearLayout3.addView(text3, new LinearLayout.LayoutParams(shopPage.px(40.0f), shopPage.px(46.0f)));
            iArr = iArr;
            text2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.soc.ShopPage$$ExternalSyntheticLambda30
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    ShopPage.this.m8751lambda$openOfferDetail$33$rustalkersocShopPage(iArr, text, buyButton, offerItem, view2);
                }
            });
            shopPage = this;
            View.OnClickListener onClickListener = new View.OnClickListener() { // from class: ru.stalker.soc.ShopPage$$ExternalSyntheticLambda31
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    ShopPage.this.m8752lambda$openOfferDetail$34$rustalkersocShopPage(iArr, offerItem, text, buyButton, view2);
                }
            };
            buyButton = buyButton;
            item = offerItem;
            text3.setOnClickListener(onClickListener);
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(TAB_KITS, TAB_KITS);
            layoutParams.rightMargin = shopPage.px(10.0f);
            linearLayout2.addView(linearLayout3, layoutParams);
            i = 1;
        } else {
            item = offerItem;
            i = 1;
        }
        shopPage.setBuyText(buyButton, item, i);
        buyButton.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.soc.ShopPage$$ExternalSyntheticLambda32
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                ShopPage.this.m8753lambda$openOfferDetail$35$rustalkersocShopPage(item, iArr, buyButton, view2);
            }
        });
        linearLayout2.addView(buyButton, new LinearLayout.LayoutParams(0, TAB_KITS, 1.0f));
        linearLayout.addView(linearLayout2);
        if (offer.kind == 0) {
            str = shopPage.host.inGame() ? "Появится в рюкзаке, когда вернётесь в игру" : "Придёт в рюкзак, как только вы войдёте в игру";
        } else {
            str = shopPage.host.inGame() ? "Сработает, когда вернётесь в игру" : "Сработает, как только вы войдёте в игру";
        }
        TextView text4 = shopPage.text(str.concat(" · сохранитесь после доставки: купленное хранится в сохранении игры"), 11.5f, -6646140, NS);
        text4.setGravity(17);
        text4.setPadding(0, 0, 0, shopPage.px(8.0f));
        linearLayout.addView(text4, new LinearLayout.LayoutParams(TAB_HOME, TAB_KITS));
        shopPage.detailLayer.addView(linearLayout, new FrameLayout.LayoutParams(max, TAB_HOME, 8388613));
        shopPage.detailLayer.setVisibility(0);
        view.setAlpha(0.0f);
        view.animate().alpha(1.0f).setDuration(180L).start();
        linearLayout.setTranslationX(max);
        linearLayout.animate().translationX(0.0f).setDuration(280L).setInterpolator(new DecelerateInterpolator(2.0f)).start();
    }

    /* renamed from: lambda$openOfferDetail$32$ru-stalker-soc-ShopPage, reason: not valid java name */
    /* synthetic */ void m8750lambda$openOfferDetail$32$rustalkersocShopPage(View view) {
        closeDetail();
    }

    /* renamed from: lambda$openOfferDetail$33$ru-stalker-soc-ShopPage, reason: not valid java name */
    /* synthetic */ void m8751lambda$openOfferDetail$33$rustalkersocShopPage(int[] iArr, TextView textView, TextView textView2, Item item, View view) {
        int i = iArr[0];
        if (i > 1) {
            int i2 = i - 1;
            iArr[0] = i2;
            textView.setText(String.valueOf(i2));
            setBuyText(textView2, item, iArr[0]);
        }
    }

    /* renamed from: lambda$openOfferDetail$34$ru-stalker-soc-ShopPage, reason: not valid java name */
    /* synthetic */ void m8752lambda$openOfferDetail$34$rustalkersocShopPage(int[] iArr, Item item, TextView textView, TextView textView2, View view) {
        if (iArr[0] < item.maxQty) {
            int i = iArr[0] + 1;
            iArr[0] = i;
            textView.setText(String.valueOf(i));
            setBuyText(textView2, item, iArr[0]);
        }
    }

    /* renamed from: lambda$openOfferDetail$35$ru-stalker-soc-ShopPage, reason: not valid java name */
    /* synthetic */ void m8753lambda$openOfferDetail$35$rustalkersocShopPage(Item item, int[] iArr, TextView textView, View view) {
        m8717lambda$buy$43$rustalkersocShopPage(item, iArr[0], textView);
    }

    private MercPanel.Host mercHost() {
        return new MercPanel.Host() { // from class: ru.stalker.soc.ShopPage.5
            @Override // ru.stalker.soc.MercPanel.Host
            public long balance() {
                return ShopPage.this.balance;
            }

            @Override // ru.stalker.soc.MercPanel.Host
            public void balanceChanged(long j, long j2) {
                ShopPage.this.balance = j2;
                if (j >= 0 && j != j2) {
                    ShopPage.this.balanceChip.animateTo(j, j2);
                } else {
                    ShopPage.this.balanceChip.set(j2);
                }
            }

            @Override // ru.stalker.soc.MercPanel.Host
            public void toast(String str, boolean z) {
                ShopPage.this.showToast(str, z);
            }

            @Override // ru.stalker.soc.MercPanel.Host
            public void topup() {
                ShopPage.this.openTopup();
            }

            @Override // ru.stalker.soc.MercPanel.Host
            public boolean inGame() {
                return ShopPage.this.host.inGame();
            }

            @Override // ru.stalker.soc.MercPanel.Host
            public File shopDir() {
                return ShopPage.this.host.shopDir();
            }

            @Override // ru.stalker.soc.MercPanel.Host
            public String wallet() {
                return ShopPage.this.host.wallet();
            }

            @Override // ru.stalker.soc.MercPanel.Host
            public void bought(String str, String str2, int i) {
                ShopPage.this.host.bought(str, str2, i);
            }

            @Override // ru.stalker.soc.MercPanel.Host
            public Item item(String str) {
                return (Item) ShopPage.this.bySection.get(str);
            }
        };
    }

    private void updateSort() {
        this.sortChip.setText(this.cheapFirst ? "Цена ↑" : "Цена ↓");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void openDetail(Item item) {
        String str;
        final TextView textView;
        int i;
        final ShopPage shopPage = this;
        final Item item2 = item;
        if (!shopPage.giftMode()) {
            openArmoryItem(item);
            return;
        }
        shopPage.detailLayer.removeAllViews();
        View view = new View(shopPage.ctx);
        view.setBackgroundColor(-1342177280);
        view.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.soc.ShopPage$$ExternalSyntheticLambda47
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                ShopPage.this.m8745lambda$openDetail$36$rustalkersocShopPage(view2);
            }
        });
        shopPage.detailLayer.addView(view, new FrameLayout.LayoutParams(TAB_HOME, TAB_HOME));
        int max = Math.max(shopPage.px(340.0f), Math.min(shopPage.px(460.0f), Math.round(shopPage.ctx.getResources().getDisplayMetrics().widthPixels * 0.46f)));
        LinearLayout linearLayout = new LinearLayout(shopPage.ctx);
        linearLayout.setOrientation(1);
        linearLayout.setClickable(true);
        int[] iArr = TIER_COLOR;
        linearLayout.setBackground(shopPage.new DetailBg(iArr[item2.tier]));
        FrameLayout frameLayout = new FrameLayout(shopPage.ctx);
        Stage stage = shopPage.new Stage(shopPage.ctx, item2);
        shopPage.detailStage = stage;
        frameLayout.addView(stage, new FrameLayout.LayoutParams(TAB_HOME, TAB_HOME));
        TextView text = shopPage.text("✕", 17.0f, -1252408, true);
        text.setGravity(17);
        text.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.soc.ShopPage$$ExternalSyntheticLambda48
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                ShopPage.this.m8746lambda$openDetail$37$rustalkersocShopPage(view2);
            }
        });
        frameLayout.addView(text, new FrameLayout.LayoutParams(shopPage.px(40.0f), shopPage.px(40.0f), 8388661));
        TextView text2 = shopPage.text(TIER_NAME[item2.tier].toUpperCase(Locale.ROOT), 10.5f, iArr[item2.tier], true);
        text2.setLetterSpacing(0.14f);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setCornerRadius(shopPage.px(9.0f));
        gradientDrawable.setColor(SettingsWidgets.alpha(iArr[item2.tier], 0.14f));
        gradientDrawable.setStroke(shopPage.px(1.0f), SettingsWidgets.alpha(iArr[item2.tier], 0.7f));
        text2.setBackground(gradientDrawable);
        text2.setPadding(shopPage.px(9.0f), shopPage.px(2.0f), shopPage.px(9.0f), shopPage.px(3.0f));
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(TAB_KITS, TAB_KITS, 8388659);
        layoutParams.setMargins(shopPage.px(14.0f), shopPage.px(12.0f), 0, 0);
        frameLayout.addView(text2, layoutParams);
        linearLayout.addView(frameLayout, new LinearLayout.LayoutParams(TAB_HOME, shopPage.px(item2.cat == 2 ? 170.0f : 146.0f)));
        SocialViews.Scroll scroll = new SocialViews.Scroll(shopPage.ctx);
        scroll.setVerticalScrollBarEnabled(NS);
        scroll.setFadingEdgeLength(shopPage.px(18.0f));
        scroll.setVerticalFadingEdgeEnabled(true);
        LinearLayout linearLayout2 = new LinearLayout(shopPage.ctx);
        linearLayout2.setOrientation(1);
        linearLayout2.setPadding(shopPage.px(18.0f), shopPage.px(2.0f), shopPage.px(18.0f), shopPage.px(10.0f));
        TextView text3 = shopPage.text(item2.name, 21.0f, -1252408, true);
        text3.setLetterSpacing(0.03f);
        linearLayout2.addView(text3);
        String kind = kind(item2);
        if (item2.weight > 0.0f) {
            str = " · " + fmtWeight(item2.weight);
        } else {
            str = "";
        }
        TextView text4 = shopPage.text(kind + str, 12.5f, -8789968, true);
        text4.setLetterSpacing(0.06f);
        linearLayout2.addView(text4);
        List<Row> rows = rows(item);
        if (!rows.isEmpty()) {
            Stats stats = shopPage.new Stats(shopPage.ctx, rows);
            LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(TAB_HOME, TAB_KITS);
            layoutParams2.topMargin = shopPage.px(10.0f);
            linearLayout2.addView(stats, layoutParams2);
        }
        if (!item2.desc.isEmpty()) {
            TextView text5 = shopPage.text(item2.desc, 12.5f, -4672350, NS);
            text5.setLineSpacing(0.0f, 1.12f);
            LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(TAB_HOME, TAB_KITS);
            layoutParams3.topMargin = shopPage.px(10.0f);
            linearLayout2.addView(text5, layoutParams3);
        }
        scroll.addView(linearLayout2);
        linearLayout.addView(scroll, new LinearLayout.LayoutParams(TAB_HOME, 0, 1.0f));
        View view2 = new View(shopPage.ctx);
        view2.setBackgroundColor(-14409190);
        linearLayout.addView(view2, new LinearLayout.LayoutParams(TAB_HOME, shopPage.px(1.0f)));
        LinearLayout linearLayout3 = new LinearLayout(shopPage.ctx);
        linearLayout3.setOrientation(0);
        linearLayout3.setGravity(16);
        linearLayout3.setPadding(shopPage.px(14.0f), shopPage.px(9.0f), shopPage.px(14.0f), shopPage.px(4.0f));
        final int[] iArr2 = {1};
        final TextView buyButton = ShopHome.buyButton(shopPage.ctx);
        final TextView text6 = shopPage.text("1", 18.0f, -1252408, true);
        if (!item2.stackable() || item2.maxQty <= 1) {
            textView = buyButton;
            i = 1;
        } else {
            LinearLayout linearLayout4 = new LinearLayout(shopPage.ctx);
            linearLayout4.setOrientation(0);
            linearLayout4.setGravity(16);
            GradientDrawable gradientDrawable2 = new GradientDrawable();
            gradientDrawable2.setCornerRadius(shopPage.px(8.0f));
            gradientDrawable2.setColor(-15395825);
            gradientDrawable2.setStroke(shopPage.px(1.0f), -12961748);
            linearLayout4.setBackground(gradientDrawable2);
            TextView text7 = shopPage.text("−", 22.0f, -1252408, true);
            text7.setGravity(17);
            TextView text8 = shopPage.text("+", 22.0f, -1252408, true);
            text8.setGravity(17);
            text6.setGravity(17);
            linearLayout4.addView(text7, new LinearLayout.LayoutParams(shopPage.px(40.0f), shopPage.px(44.0f)));
            linearLayout4.addView(text6, new LinearLayout.LayoutParams(shopPage.px(34.0f), shopPage.px(44.0f)));
            linearLayout4.addView(text8, new LinearLayout.LayoutParams(shopPage.px(40.0f), shopPage.px(44.0f)));
            text7.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.soc.ShopPage$$ExternalSyntheticLambda49
                @Override // android.view.View.OnClickListener
                public final void onClick(View view3) {
                    ShopPage.this.m8747lambda$openDetail$38$rustalkersocShopPage(iArr2, text6, buyButton, item2, view3);
                }
            });
            shopPage = this;
            item2 = item;
            textView = buyButton;
            text8.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.soc.ShopPage$$ExternalSyntheticLambda50
                @Override // android.view.View.OnClickListener
                public final void onClick(View view3) {
                    ShopPage.this.m8748lambda$openDetail$39$rustalkersocShopPage(iArr2, item2, text6, buyButton, view3);
                }
            });
            LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(TAB_KITS, TAB_KITS);
            layoutParams4.rightMargin = shopPage.px(10.0f);
            linearLayout3.addView(linearLayout4, layoutParams4);
            i = 1;
        }
        shopPage.setBuyText(textView, item2, i);
        textView.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.soc.ShopPage$$ExternalSyntheticLambda51
            @Override // android.view.View.OnClickListener
            public final void onClick(View view3) {
                ShopPage.this.m8749lambda$openDetail$40$rustalkersocShopPage(item2, iArr2, textView, view3);
            }
        });
        linearLayout3.addView(textView, new LinearLayout.LayoutParams(0, TAB_KITS, 1.0f));
        linearLayout.addView(linearLayout3);
        TextView text9 = shopPage.text(shopPage.host.inGame() ? "Появится в рюкзаке, когда вернётесь в игру · сохранитесь после доставки: купленное хранится в сохранении игры" : "Придёт в рюкзак, как только вы войдёте в игру · сохранитесь после доставки: купленное хранится в сохранении игры", 11.5f, -6646140, NS);
        text9.setGravity(17);
        text9.setPadding(0, 0, 0, shopPage.px(8.0f));
        linearLayout.addView(text9, new LinearLayout.LayoutParams(TAB_HOME, TAB_KITS));
        shopPage.detailLayer.addView(linearLayout, new FrameLayout.LayoutParams(max, TAB_HOME, 8388613));
        shopPage.detailLayer.setVisibility(0);
        view.setAlpha(0.0f);
        view.animate().alpha(1.0f).setDuration(180L).start();
        linearLayout.setTranslationX(max);
        linearLayout.animate().translationX(0.0f).setDuration(280L).setInterpolator(new DecelerateInterpolator(2.0f)).start();
    }

    /* renamed from: lambda$openDetail$36$ru-stalker-soc-ShopPage, reason: not valid java name */
    /* synthetic */ void m8745lambda$openDetail$36$rustalkersocShopPage(View view) {
        closeDetail();
    }

    /* renamed from: lambda$openDetail$37$ru-stalker-soc-ShopPage, reason: not valid java name */
    /* synthetic */ void m8746lambda$openDetail$37$rustalkersocShopPage(View view) {
        closeDetail();
    }

    /* renamed from: lambda$openDetail$38$ru-stalker-soc-ShopPage, reason: not valid java name */
    /* synthetic */ void m8747lambda$openDetail$38$rustalkersocShopPage(int[] iArr, TextView textView, TextView textView2, Item item, View view) {
        int i = iArr[0];
        if (i > 1) {
            int i2 = i - 1;
            iArr[0] = i2;
            textView.setText(String.valueOf(i2));
            setBuyText(textView2, item, iArr[0]);
        }
    }

    /* renamed from: lambda$openDetail$39$ru-stalker-soc-ShopPage, reason: not valid java name */
    /* synthetic */ void m8748lambda$openDetail$39$rustalkersocShopPage(int[] iArr, Item item, TextView textView, TextView textView2, View view) {
        if (iArr[0] < Math.min(10, item.maxQty)) {
            int i = iArr[0] + 1;
            iArr[0] = i;
            textView.setText(String.valueOf(i));
            setBuyText(textView2, item, iArr[0]);
        }
    }

    /* renamed from: lambda$openDetail$40$ru-stalker-soc-ShopPage, reason: not valid java name */
    /* synthetic */ void m8749lambda$openDetail$40$rustalkersocShopPage(Item item, int[] iArr, TextView textView, View view) {
        m8717lambda$buy$43$rustalkersocShopPage(item, iArr[0], textView);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void closeDetail() {
        if (this.detailLayer.getVisibility() != 0 || this.detailLayer.getChildCount() < 2) {
            return;
        }
        View childAt = this.detailLayer.getChildAt(0);
        View childAt2 = this.detailLayer.getChildAt(1);
        childAt.animate().alpha(0.0f).setDuration(160L).start();
        childAt2.animate().translationX(childAt2.getWidth()).setDuration(200L).setInterpolator(new DecelerateInterpolator()).withEndAction(new Runnable() { // from class: ru.stalker.soc.ShopPage$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                ShopPage.this.m8725lambda$closeDetail$41$rustalkersocShopPage();
            }
        }).start();
    }

    /* renamed from: lambda$closeDetail$41$ru-stalker-soc-ShopPage, reason: not valid java name */
    /* synthetic */ void m8725lambda$closeDetail$41$rustalkersocShopPage() {
        this.detailLayer.setVisibility(CAT_GEAR);
        this.detailLayer.removeAllViews();
        this.detailStage = null;
    }

    private void setBuyText(TextView textView, Item item, int i) {
        long j = item.price * i;
        SpannableStringBuilder spannableStringBuilder = new SpannableStringBuilder();
        long j2 = this.balance;
        if (j2 >= 0 && j > j2) {
            spannableStringBuilder.append((CharSequence) "Пополнить · ");
        } else {
            spannableStringBuilder.append((CharSequence) "Купить за ");
        }
        int length = spannableStringBuilder.length();
        spannableStringBuilder.append((CharSequence) "●");
        TokenDrawable tokenDrawable = new TokenDrawable();
        int round = Math.round(textView.getTextSize() * 0.95f);
        tokenDrawable.setBounds(0, 0, round, round);
        spannableStringBuilder.setSpan(new CenteredImageSpan(tokenDrawable), length, length + 1, 33);
        spannableStringBuilder.append((CharSequence) "\u2009").append((CharSequence) fmt(j));
        textView.setText(spannableStringBuilder);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* renamed from: buy, reason: merged with bridge method [inline-methods] and merged with bridge method [inline-methods] */
    public void m8717lambda$buy$43$rustalkersocShopPage(final Item item, final int i, final TextView textView) {
        if (this.busy) {
            return;
        }
        final long j = item.price * i;
        if (this.demo) {
            if (j > this.balance) {
                openTopup();
                return;
            }
            ShopPacks.Pack packToGet = packToGet(item.s);
            if (packToGet != null) {
                downloadThen(packToGet, textView, new Runnable() { // from class: ru.stalker.soc.ShopPage$$ExternalSyntheticLambda16
                    @Override // java.lang.Runnable
                    public final void run() {
                        ShopPage.this.m8716lambda$buy$42$rustalkersocShopPage(item, i, textView);
                    }
                });
                return;
            }
            long j2 = this.balance;
            long j3 = j2 - j;
            this.balance = j3;
            this.balanceChip.animateTo(j2, j3);
            closeDetail();
            showToast(boughtText(item, i), true);
            return;
        }
        if (this.serverPrices != null) {
            long j4 = this.balance;
            if (j4 >= 0) {
                if (j > j4) {
                    openTopup();
                    return;
                }
                ShopPacks.Pack packToGet2 = packToGet(item.s);
                if (packToGet2 != null) {
                    downloadThen(packToGet2, textView, new Runnable() { // from class: ru.stalker.soc.ShopPage$$ExternalSyntheticLambda17
                        @Override // java.lang.Runnable
                        public final void run() {
                            ShopPage.this.m8717lambda$buy$43$rustalkersocShopPage(item, i, textView);
                        }
                    });
                    return;
                }
                this.busy = true;
                textView.setText("Оформляем…");
                textView.setAlpha(0.7f);
                final File shopDir = this.host.shopDir();
                final String wallet = this.host.wallet();
                this.io.execute(new Runnable() { // from class: ru.stalker.soc.ShopPage$$ExternalSyntheticLambda18
                    @Override // java.lang.Runnable
                    public final void run() {
                        ShopPage.this.m8719lambda$buy$45$rustalkersocShopPage(wallet, item, i, shopDir, textView, j);
                    }
                });
                return;
            }
        }
        showToast("Нет связи с магазином. Проверьте интернет и откройте магазин ещё раз", NS);
        loadServer();
    }

    /* renamed from: lambda$buy$45$ru-stalker-soc-ShopPage, reason: not valid java name */
    /* synthetic */ void m8719lambda$buy$45$rustalkersocShopPage(String str, final Item item, final int i, File file, final TextView textView, final long j) {
        ShopApi.Reply reply;
        try {
            JSONObject jSONObject = new JSONObject();
            jSONObject.put("w", str);
            jSONObject.put("s", item.s);
            jSONObject.put("n", i);
            jSONObject.put("p", item.price);
            reply = ShopApi.post(file, "buy", jSONObject);
        } catch (Exception unused) {
            reply = null;
        }
        final ShopApi.Reply reply2 = reply;
        this.ui.post(new Runnable() { // from class: ru.stalker.soc.ShopPage$$ExternalSyntheticLambda69
            @Override // java.lang.Runnable
            public final void run() {
                ShopPage.this.m8718lambda$buy$44$rustalkersocShopPage(textView, item, i, reply2, j);
            }
        });
    }

    /* renamed from: lambda$buy$44$ru-stalker-soc-ShopPage, reason: not valid java name */
    /* synthetic */ void m8718lambda$buy$44$rustalkersocShopPage(TextView textView, Item item, int i, ShopApi.Reply reply, long j) {
        this.busy = NS;
        textView.setAlpha(1.0f);
        setBuyText(textView, item, i);
        if (reply == null) {
            showToast("Нет связи с магазином — жетоны не списаны", NS);
            return;
        }
        if (reply.ok()) {
            JSONObject optJSONObject = reply.body.optJSONObject("order");
            long j2 = this.balance;
            long optLong = reply.body.optLong("balance", this.balance - j);
            this.balance = optLong;
            this.balanceChip.animateTo(j2, optLong);
            closeDetail();
            showToast(boughtText(item, i), true);
            if (optJSONObject != null) {
                this.host.bought(optJSONObject.optString("id"), optJSONObject.optString("s", item.s), optJSONObject.optInt("n", i));
            }
            if (item.s.startsWith("pack:")) {
                setBagKg(bagKgOf(item.s));
            }
            this.armory.balanceChanged();
            return;
        }
        if (reply.code == 402) {
            long optLong2 = reply.body.optLong("balance", this.balance);
            this.balance = optLong2;
            this.balanceChip.set(optLong2);
            openTopup();
            return;
        }
        if (reply.code == 403) {
            showToast("Кошелёк привязан к другому устройству — напишите в поддержку", NS);
            return;
        }
        if (reply.code == 429) {
            showToast("Слишком часто — подождите минуту", NS);
            return;
        }
        if (reply.code != 409) {
            showToast("Этот товар сейчас недоступен", NS);
            return;
        }
        item.price = reply.body.optInt("price", item.price);
        setBuyText(textView, item, i);
        if (item.cat >= 0) {
            showCat(this.cat, this.sub, NS);
        }
        showToast("Цена обновилась — проверьте и нажмите ещё раз", NS);
    }

    private String boughtText(Item item, int i) {
        String str = "";
        if (item.s.startsWith("merc:")) {
            String str2 = this.host.inGame() ? "Нанят: " : "Встретит вас в игре: ";
            String str3 = item.buyLabel != null ? item.buyLabel : item.name;
            if (i > 1) {
                str = " ×" + i;
            }
            return str2 + str3 + str;
        }
        if (item.s.startsWith("svc:")) {
            return (this.host.inGame() ? "Сработает в игре: " : "Сработает при входе в игру: ") + item.name;
        }
        String str4 = this.host.inGame() ? "Куплено: " : "Ждёт вас в рюкзаке: ";
        String str5 = item.name;
        if (i > 1) {
            str = " ×" + i;
        }
        return str4 + str5 + str;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showToast(String str, boolean z) {
        this.toast.setText(str);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setCornerRadius(px(20.0f));
        gradientDrawable.setColor(z ? -267118064 : -266464754);
        gradientDrawable.setStroke(px(1.0f), z ? -9453750 : BAD);
        this.toast.setBackground(gradientDrawable);
        CheckDrawable checkDrawable = z ? new CheckDrawable() : null;
        if (checkDrawable != null) {
            checkDrawable.setBounds(0, 0, px(20.0f), px(20.0f));
        }
        this.toast.setCompoundDrawablesRelative(checkDrawable, null, null, null);
        this.toast.animate().cancel();
        this.toast.setVisibility(0);
        this.toast.setAlpha(0.0f);
        this.toast.setTranslationY(-px(20.0f));
        this.toast.animate().alpha(1.0f).translationY(0.0f).setDuration(260L).setInterpolator(new OvershootInterpolator(1.4f)).withEndAction(new Runnable() { // from class: ru.stalker.soc.ShopPage$$ExternalSyntheticLambda55
            @Override // java.lang.Runnable
            public final void run() {
                ShopPage.this.m8776lambda$showToast$47$rustalkersocShopPage();
            }
        }).start();
    }

    /* renamed from: lambda$showToast$46$ru-stalker-soc-ShopPage, reason: not valid java name */
    /* synthetic */ void m8775lambda$showToast$46$rustalkersocShopPage() {
        this.toast.setVisibility(CAT_GEAR);
    }

    /* renamed from: lambda$showToast$47$ru-stalker-soc-ShopPage, reason: not valid java name */
    /* synthetic */ void m8776lambda$showToast$47$rustalkersocShopPage() {
        this.toast.animate().alpha(0.0f).setStartDelay(2200L).setDuration(300L).withEndAction(new Runnable() { // from class: ru.stalker.soc.ShopPage$$ExternalSyntheticLambda21
            @Override // java.lang.Runnable
            public final void run() {
                ShopPage.this.m8775lambda$showToast$46$rustalkersocShopPage();
            }
        }).start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* renamed from: setBalance, reason: merged with bridge method [inline-methods] */
    public void m8760lambda$reload$5$rustalkersocShopPage(long j) {
        boolean z = j >= 0 ? true : NS;
        this.demo = z;
        if (z || this.balance < 0) {
            this.balance = j;
            this.balanceChip.set(j);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void openArmoryCat(int i) {
        if (giftMode()) {
            showCat(i, 0, true);
            return;
        }
        this.armory.setVisibility(0);
        this.armory.bringToFront();
        this.detailLayer.bringToFront();
        this.topupLayer.bringToFront();
        this.toast.bringToFront();
        this.armory.openCat(i);
    }

    private void openArmoryItem(Item item) {
        this.armory.setVisibility(0);
        this.armory.bringToFront();
        this.detailLayer.bringToFront();
        this.topupLayer.bringToFront();
        this.toast.bringToFront();
        this.armory.openItem(item);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void closeArmory() {
        this.armory.onHide();
        this.armory.setVisibility(CAT_GEAR);
        this.pendingBuy = null;
    }

    /* renamed from: ru.stalker.soc.ShopPage$6, reason: invalid class name */
    class AnonymousClass6 implements Armory.Host {
        AnonymousClass6() {
        }

        @Override // ru.stalker.soc.Armory.Host
        public void history() {
            ShopPage.this.showHistory();
        }

        @Override // ru.stalker.soc.Armory.Host
        public List<Item> items() {
            return ShopPage.this.shown;
        }

        @Override // ru.stalker.soc.Armory.Host
        public Item item(String str) {
            Item item = (Item) ShopPage.this.bySection.get(str);
            if (item == null || ShopPage.this.serverPrices == null || !ShopPage.this.serverPrices.containsKey(str)) {
                return null;
            }
            return item;
        }

        @Override // ru.stalker.soc.Armory.Host
        public String[] cats() {
            return ShopPage.CATS;
        }

        @Override // ru.stalker.soc.Armory.Host
        public String[] subs(int i) {
            if (i != 0) {
                return new String[0];
            }
            String[] strArr = new String[ShopPage.WEAPON_SUBS.length];
            int i2 = 0;
            while (i2 < ShopPage.WEAPON_SUBS.length) {
                boolean z = i2 == 0;
                for (Item item : ShopPage.this.shown) {
                    z |= item.cat == 0 && item.sub == i2;
                }
                strArr[i2] = z ? ShopPage.WEAPON_SUBS[i2] : null;
                i2++;
            }
            return strArr;
        }

        @Override // ru.stalker.soc.Armory.Host
        public String kind(Item item) {
            return ShopPage.kind(item);
        }

        @Override // ru.stalker.soc.Armory.Host
        public List<Row> rows(Item item) {
            return ShopPage.this.rows(item);
        }

        @Override // ru.stalker.soc.Armory.Host
        public int pop(String str) {
            Integer num = (Integer) ShopPage.this.popMap.get(str);
            if (num == null) {
                return 0;
            }
            return num.intValue();
        }

        @Override // ru.stalker.soc.Armory.Host
        public List<String> together(String str) {
            List<String> list = (List) ShopPage.this.togetherMap.get(str);
            return list == null ? Collections.EMPTY_LIST : list;
        }

        @Override // ru.stalker.soc.Armory.Host
        public int bundleOff() {
            if (ShopPage.this.demo) {
                return 0;
            }
            return ShopPage.this.bundleOff;
        }

        @Override // ru.stalker.soc.Armory.Host
        public long balance() {
            return ShopPage.this.balance;
        }

        @Override // ru.stalker.soc.Armory.Host
        public int rubFor(long j) {
            return ShopPage.this.rubFor(j);
        }

        @Override // ru.stalker.soc.Armory.Host
        public void buy(Item item, int i, TextView textView) {
            ShopPage.this.m8717lambda$buy$43$rustalkersocShopPage(item, i, textView);
        }

        @Override // ru.stalker.soc.Armory.Host
        public void buyBundle(List<Item> list, int[] iArr, int i, TextView textView) {
            ShopPage.this.m8720lambda$buyBundle$51$rustalkersocShopPage(list, iArr, i, textView);
        }

        @Override // ru.stalker.soc.Armory.Host
        public void topupFor(Item item, int i) {
            ShopPage.this.pendingBuy = item;
            ShopPage.this.pendingQty = Math.max(1, i);
            ShopPage.this.openTopup();
        }

        @Override // ru.stalker.soc.Armory.Host
        public List<Item> bags() {
            return ShopPage.NS ? ShopPage.this.nsBags() : ShopPage.this.bagItems();
        }

        @Override // ru.stalker.soc.Armory.Host
        public int bagKg() {
            return Math.max(0, ShopPage.this.bagKg);
        }

        @Override // ru.stalker.soc.Armory.Host
        public boolean inGame() {
            return ShopPage.this.host.inGame();
        }

        @Override // ru.stalker.soc.Armory.Host
        public File gameDir() {
            return ShopPage.this.host.gameDir();
        }

        @Override // ru.stalker.soc.Armory.Host
        public String hit() {
            return ShopPage.this.hitSection;
        }

        @Override // ru.stalker.soc.Armory.Host
        public String download(String str) {
            ShopPacks.Pack packToGet = ShopPage.this.packToGet(str);
            if (packToGet == null) {
                return null;
            }
            return ShopPacks.mb(packToGet.gz());
        }

        @Override // ru.stalker.soc.Armory.Host
        public void openOld(String str) {
            ShopPage.this.closeArmory();
            str.hashCode();
            switch (str) {
                case "kits":
                    ShopPage.this.openArmoryCat(103);
                    break;
                case "mercs":
                    ShopPage shopPage = ShopPage.this;
                    shopPage.openArmoryCat(shopPage.mercPanel.ready() ? 105 : 102);
                    break;
                case "services":
                    ShopPage.this.openArmoryCat(104);
                    break;
                default:
                    ShopPage.this.showPage(1);
                    break;
            }
        }

        @Override // ru.stalker.soc.Armory.Host
        public void close() {
            ShopPage.this.closeArmory();
            ShopPage.this.host.close();
        }

        @Override // ru.stalker.soc.Armory.Host
        public List<String> popular() {
            return ShopPage.this.popular;
        }

        @Override // ru.stalker.soc.Armory.Host
        public JSONObject promo() {
            if (ShopPage.this.promos == null) {
                return null;
            }
            return ShopPage.this.promos.optJSONObject(0);
        }

        @Override // ru.stalker.soc.Armory.Host
        public int[][] packs() {
            return ShopPage.this.packs;
        }

        @Override // ru.stalker.soc.Armory.Host
        public void payPack(int i) {
            ShopPage.this.pendingBuy = null;
            ShopPage.this.topup("pack", i);
        }

        @Override // ru.stalker.soc.Armory.Host
        public String payNote() {
            return ShopPage.this.payNote;
        }

        @Override // ru.stalker.soc.Armory.Host
        public void daily(final boolean z, final Consumer<JSONObject> consumer) {
            final File shopDir = ShopPage.this.host.shopDir();
            final String wallet = ShopPage.this.host.wallet();
            ShopPage.this.io.execute(new Runnable() { // from class: ru.stalker.soc.ShopPage$6$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    ShopPage.AnonymousClass6.this.m8780lambda$daily$1$rustalkersocShopPage$6(z, wallet, shopDir, consumer);
                }
            });
        }

        /* renamed from: lambda$daily$1$ru-stalker-soc-ShopPage$6, reason: not valid java name */
        /* synthetic */ void m8780lambda$daily$1$rustalkersocShopPage$6(final boolean z, String str, File file, final Consumer consumer) {
            ShopApi.Reply reply;
            final JSONObject jSONObject = null;
            try {
                if (z) {
                    JSONObject jSONObject2 = new JSONObject();
                    jSONObject2.put("w", str);
                    jSONObject2.put("g", "soc");
                    reply = ShopApi.post(file, "daily", jSONObject2);
                } else {
                    reply = ShopApi.get(file, "daily?w=" + URLEncoder.encode(str, "UTF-8") + "&g=soc");
                }
            } catch (Exception unused) {
                reply = null;
            }
            if (reply != null && (reply.ok() || reply.code == 409)) {
                jSONObject = reply.body;
            }
            ShopPage.this.ui.post(new Runnable() { // from class: ru.stalker.soc.ShopPage$6$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    ShopPage.AnonymousClass6.this.m8779lambda$daily$0$rustalkersocShopPage$6(consumer, jSONObject, z);
                }
            });
        }

        /* renamed from: lambda$daily$0$ru-stalker-soc-ShopPage$6, reason: not valid java name */
        /* synthetic */ void m8779lambda$daily$0$rustalkersocShopPage$6(Consumer consumer, JSONObject jSONObject, boolean z) {
            consumer.accept(jSONObject);
            if (z && jSONObject != null && jSONObject.has("got")) {
                ShopPage.this.refreshWallet(true);
            }
        }

        @Override // ru.stalker.soc.Armory.Host
        public List<ShopHome.Offer> kits() {
            return ShopPage.this.kits;
        }

        @Override // ru.stalker.soc.Armory.Host
        public List<ShopHome.Offer> services() {
            return ShopPage.this.services;
        }

        @Override // ru.stalker.soc.Armory.Host
        public List<ShopHome.Offer> peace() {
            return ShopPage.this.peace;
        }

        @Override // ru.stalker.soc.Armory.Host
        public Item offerItem(ShopHome.Offer offer) {
            return ShopPage.this.offerItem(offer);
        }

        @Override // ru.stalker.soc.Armory.Host
        public MercPanel merc() {
            if (ShopPage.this.mercPanel.ready()) {
                return ShopPage.this.mercPanel;
            }
            return null;
        }
    }

    private Armory.Host armoryHost() {
        return new AnonymousClass6();
    }

    private void parseArmory(JSONObject jSONObject) {
        final HashMap hashMap = new HashMap();
        final HashMap hashMap2 = new HashMap();
        final ArrayList arrayList = new ArrayList();
        final ArrayList arrayList2 = new ArrayList();
        JSONObject optJSONObject = jSONObject.optJSONObject("pop");
        if (optJSONObject != null) {
            Iterator<String> keys = optJSONObject.keys();
            while (keys.hasNext()) {
                String next = keys.next();
                hashMap.put(next, Integer.valueOf(optJSONObject.optInt(next)));
            }
        }
        JSONObject optJSONObject2 = jSONObject.optJSONObject("together");
        if (optJSONObject2 != null) {
            Iterator<String> keys2 = optJSONObject2.keys();
            while (keys2.hasNext()) {
                String next2 = keys2.next();
                JSONArray optJSONArray = optJSONObject2.optJSONArray(next2);
                if (optJSONArray != null) {
                    ArrayList arrayList3 = new ArrayList();
                    for (int i = 0; i < optJSONArray.length(); i++) {
                        arrayList3.add(optJSONArray.optString(i));
                    }
                    hashMap2.put(next2, arrayList3);
                }
            }
        }
        JSONArray optJSONArray2 = jSONObject.optJSONArray("bags");
        if (optJSONArray2 != null) {
            for (int i2 = 0; i2 < optJSONArray2.length(); i2++) {
                JSONObject optJSONObject3 = optJSONArray2.optJSONObject(i2);
                if (optJSONObject3 != null && optJSONObject3.optInt("id") > 0) {
                    arrayList.add(new int[]{optJSONObject3.optInt("id"), optJSONObject3.optInt("kg"), optJSONObject3.optInt("p")});
                    arrayList2.add(optJSONObject3.optString("n"));
                }
            }
        }
        final int optInt = jSONObject.optInt("bundleOff", 0);
        this.ui.post(new Runnable() { // from class: ru.stalker.soc.ShopPage$$ExternalSyntheticLambda68
            @Override // java.lang.Runnable
            public final void run() {
                ShopPage.this.m8757lambda$parseArmory$48$rustalkersocShopPage(hashMap, hashMap2, optInt, arrayList, arrayList2);
            }
        });
    }

    /* renamed from: lambda$parseArmory$48$ru-stalker-soc-ShopPage, reason: not valid java name */
    /* synthetic */ void m8757lambda$parseArmory$48$rustalkersocShopPage(Map map, Map map2, int i, List list, List list2) {
        this.popMap.clear();
        this.popMap.putAll(map);
        this.togetherMap.clear();
        this.togetherMap.putAll(map2);
        this.bundleOff = i;
        this.bagDefs.clear();
        this.bagDefs.addAll(list);
        this.bagNames.clear();
        this.bagNames.addAll(list2);
        this.armory.dataChanged();
    }

    private static int bagKgOf(String str) {
        int i;
        try {
            i = Integer.parseInt(str.substring(str.indexOf(58) + 1));
        } catch (Exception unused) {
            i = 0;
        }
        if (i == 1) {
            return 10;
        }
        if (i == 2) {
            return 20;
        }
        if (i == 3) {
            return 35;
        }
        return i == 4 ? 50 : 0;
    }

    private void setBagKg(final int i) {
        int i2;
        if (i < 0 || this.demo || i < (i2 = this.bagKg)) {
            return;
        }
        boolean z = i != i2 ? true : NS;
        this.bagKg = i;
        final File shopDir = this.host.shopDir();
        if (shopDir != null) {
            this.io.execute(new Runnable() { // from class: ru.stalker.soc.ShopPage$$ExternalSyntheticLambda71
                @Override // java.lang.Runnable
                public final void run() {
                    ShopPage.lambda$setBagKg$49(shopDir, i);
                }
            });
        }
        if (z) {
            this.armory.dataChanged();
        }
    }

    static /* synthetic */ void lambda$setBagKg$49(File file, int i) {
        try {
            File file2 = new File(file, "pack_kg");
            String valueOf = String.valueOf(i);
            String readText = file2.isFile() ? readText(file2) : null;
            if (readText == null || !readText.trim().equals(valueOf)) {
                file.mkdirs();
                FileOutputStream fileOutputStream = new FileOutputStream(file2);
                fileOutputStream.write(valueOf.getBytes("UTF-8"));
                fileOutputStream.close();
            }
        } catch (Exception unused) {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public List<Item> nsBags() {
        ArrayList arrayList = new ArrayList();
        List<Item> list = this.shown;
        if (list == null) {
            return arrayList;
        }
        for (Item item : list) {
            if ("O_BACKPK".equals(item.cls)) {
                arrayList.add(item);
            }
        }
        Collections.sort(arrayList, new Comparator() { // from class: ru.stalker.soc.ShopPage$$ExternalSyntheticLambda25
            @Override // java.util.Comparator
            public final int compare(Object obj, Object obj2) {
                int compare;
                compare = Integer.compare(((ShopPage.Item) obj).price, ((ShopPage.Item) obj2).price);
                return compare;
            }
        });
        return arrayList;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public List<Item> bagItems() {
        ArrayList arrayList = new ArrayList();
        int max = Math.max(0, this.bagKg);
        int i = 0;
        for (int[] iArr : this.bagDefs) {
            if (iArr[1] <= max) {
                i = Math.max(i, iArr[2]);
            }
        }
        for (int i2 = 0; i2 < this.bagDefs.size(); i2++) {
            int[] iArr2 = this.bagDefs.get(i2);
            Item item = new Item();
            item.s = "pack:" + iArr2[0];
            item.cls = "";
            item.name = this.bagNames.get(i2);
            item.desc = "";
            item.cat = TAB_HOME;
            item.tier = Math.min(4, Math.max(1, iArr2[0]));
            item.price = iArr2[1] <= max ? 0 : Math.max(1, iArr2[2] - i);
            item.maxQty = 1;
            item.icon = ShopHome.bmp(this.ctx, "sh_bp" + iArr2[0]);
            arrayList.add(item);
        }
        return arrayList;
    }

    private void buyPending() {
        Item item = this.pendingBuy;
        int i = this.pendingQty;
        this.pendingBuy = null;
        if (item == null || this.armory.getVisibility() != 0 || item.price * i > this.balance) {
            return;
        }
        m8717lambda$buy$43$rustalkersocShopPage(item, i, new TextView(this.ctx));
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* renamed from: buyBundle, reason: merged with bridge method [inline-methods] */
    public void m8720lambda$buyBundle$51$rustalkersocShopPage(final List<Item> list, final int[] iArr, final int i, final TextView textView) {
        if (this.busy) {
            return;
        }
        if (!this.demo && this.serverPrices != null) {
            long j = this.balance;
            if (j >= 0) {
                if (i > j) {
                    openTopup();
                    return;
                }
                Iterator<Item> it = list.iterator();
                while (it.hasNext()) {
                    ShopPacks.Pack packToGet = packToGet(it.next().s);
                    if (packToGet != null) {
                        downloadThen(packToGet, textView, new Runnable() { // from class: ru.stalker.soc.ShopPage$$ExternalSyntheticLambda66
                            @Override // java.lang.Runnable
                            public final void run() {
                                ShopPage.this.m8720lambda$buyBundle$51$rustalkersocShopPage(list, iArr, i, textView);
                            }
                        });
                        return;
                    }
                }
                this.busy = true;
                final CharSequence text = textView.getText();
                textView.setText("Оформляем…");
                textView.setAlpha(0.7f);
                final File shopDir = this.host.shopDir();
                final String wallet = this.host.wallet();
                this.io.execute(new Runnable() { // from class: ru.stalker.soc.ShopPage$$ExternalSyntheticLambda67
                    @Override // java.lang.Runnable
                    public final void run() {
                        ShopPage.this.m8722lambda$buyBundle$53$rustalkersocShopPage(wallet, list, iArr, i, shopDir, textView, text);
                    }
                });
                return;
            }
        }
        showToast("Нет связи с магазином. Проверьте интернет и откройте магазин ещё раз", NS);
    }

    /* renamed from: lambda$buyBundle$53$ru-stalker-soc-ShopPage, reason: not valid java name */
    /* synthetic */ void m8722lambda$buyBundle$53$rustalkersocShopPage(String str, final List list, int[] iArr, final int i, File file, final TextView textView, final CharSequence charSequence) {
        ShopApi.Reply reply;
        try {
            JSONObject jSONObject = new JSONObject();
            jSONObject.put("w", str);
            JSONArray jSONArray = new JSONArray();
            for (int i2 = 0; i2 < list.size(); i2++) {
                JSONObject jSONObject2 = new JSONObject();
                jSONObject2.put("s", ((Item) list.get(i2)).s);
                jSONObject2.put("n", iArr[i2]);
                jSONObject2.put("p", ((Item) list.get(i2)).price);
                jSONArray.put(jSONObject2);
            }
            jSONObject.put("lines", jSONArray);
            jSONObject.put("t", i);
            reply = ShopApi.post(file, "buy", jSONObject);
        } catch (Exception unused) {
            reply = null;
        }
        final ShopApi.Reply reply2 = reply;
        this.ui.post(new Runnable() { // from class: ru.stalker.soc.ShopPage$$ExternalSyntheticLambda52
            @Override // java.lang.Runnable
            public final void run() {
                ShopPage.this.m8721lambda$buyBundle$52$rustalkersocShopPage(textView, charSequence, reply2, i, list);
            }
        });
    }

    /* renamed from: lambda$buyBundle$52$ru-stalker-soc-ShopPage, reason: not valid java name */
    /* synthetic */ void m8721lambda$buyBundle$52$rustalkersocShopPage(TextView textView, CharSequence charSequence, ShopApi.Reply reply, int i, List list) {
        this.busy = NS;
        textView.setAlpha(1.0f);
        textView.setText(charSequence);
        if (reply == null) {
            showToast("Нет связи с магазином — жетоны не списаны", NS);
            return;
        }
        if (!reply.ok()) {
            if (reply.code == 402) {
                long optLong = reply.body.optLong("balance", this.balance);
                this.balance = optLong;
                this.balanceChip.set(optLong);
                this.armory.balanceChanged();
                openTopup();
                return;
            }
            if (reply.code == 409) {
                showToast("Цены обновились — проверьте комплект и нажмите ещё раз", NS);
                loadServer();
                return;
            } else if (reply.code == 429) {
                showToast("Слишком часто — подождите минуту", NS);
                return;
            } else if (reply.code == 403) {
                showToast("Кошелёк привязан к другому устройству — напишите в поддержку", NS);
                return;
            } else {
                showToast("Комплект сейчас недоступен — вещи можно купить по одной", NS);
                return;
            }
        }
        long j = this.balance;
        long optLong2 = reply.body.optLong("balance", this.balance - i);
        this.balance = optLong2;
        this.balanceChip.animateTo(j, optLong2);
        JSONArray optJSONArray = reply.body.optJSONArray("orders");
        if (optJSONArray != null) {
            for (int i2 = 0; i2 < optJSONArray.length(); i2++) {
                JSONObject optJSONObject = optJSONArray.optJSONObject(i2);
                if (optJSONObject != null) {
                    this.host.bought(optJSONObject.optString("id"), optJSONObject.optString("s"), optJSONObject.optInt("n", 1));
                }
            }
        }
        String str = this.host.inGame() ? "Комплект куплен: " : "Комплект ждёт вас в рюкзаке: ";
        showToast(str + ((Item) list.get(0)).name, true);
        this.armory.balanceChanged();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int rubFor(long j) {
        if (j <= 0) {
            return 0;
        }
        for (int[] iArr : this.packs) {
            if (iArr.length > 1 && iArr[1] >= j) {
                return iArr[0];
            }
        }
        int i = this.customMin;
        while (i <= this.customMax) {
            if (tokensFor(i) >= j) {
                return i;
            }
            i += i < 1000 ? 10 : 50;
        }
        return 0;
    }

    private int bonusFor(int i) {
        for (int[] iArr : this.customBonus) {
            if (i >= iArr[0]) {
                return iArr[1];
            }
        }
        return 0;
    }

    private int tokensFor(int i) {
        return (int) ((i * (bonusFor(i) + 100)) / 100);
    }

    void showTopup() {
        openTopup();
    }

    void showDogonTopup() {
        openTopup();
        checkDogon();
    }

    private void checkDogon() {
        final File shopDir = this.host.shopDir();
        final String wallet = this.host.wallet();
        this.io.execute(new Runnable() { // from class: ru.stalker.soc.ShopPage$$ExternalSyntheticLambda65
            @Override // java.lang.Runnable
            public final void run() {
                ShopPage.this.m8724lambda$checkDogon$55$rustalkersocShopPage(shopDir, wallet);
            }
        });
    }

    /* renamed from: lambda$checkDogon$55$ru-stalker-soc-ShopPage, reason: not valid java name */
    /* synthetic */ void m8724lambda$checkDogon$55$rustalkersocShopPage(File file, String str) {
        ShopApi.Reply reply;
        try {
            reply = ShopApi.get(file, "dogon?w=" + URLEncoder.encode(str, "UTF-8"));
        } catch (Exception unused) {
            reply = null;
        }
        if (reply != null && reply.ok() && reply.body.optBoolean("offer")) {
            final int optInt = reply.body.optInt("bonus", 30);
            final String format = new SimpleDateFormat("HH:mm", new Locale("ru")).format(new Date(reply.body.optLong("until", System.currentTimeMillis())));
            this.ui.post(new Runnable() { // from class: ru.stalker.soc.ShopPage$$ExternalSyntheticLambda26
                @Override // java.lang.Runnable
                public final void run() {
                    ShopPage.this.m8723lambda$checkDogon$54$rustalkersocShopPage(optInt, format);
                }
            });
        }
    }

    /* renamed from: lambda$checkDogon$54$ru-stalker-soc-ShopPage, reason: not valid java name */
    /* synthetic */ void m8723lambda$checkDogon$54$rustalkersocShopPage(int i, String str) {
        showToast("Ваш бонус +" + i + "% к любому пополнению — до " + str + " завтра", true);
    }

    void openSection(String str) {
        this.pendingSection = str;
        if (this.tabs.isEmpty()) {
            return;
        }
        applySection();
    }

    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    private boolean applySection() {
        String str = this.pendingSection;
        this.pendingSection = null;
        if (str == null) {
            return NS;
        }
        str.hashCode();
        char c = 65535;
        switch (str.hashCode()) {
            case 3016043:
                if (str.equals("bags")) {
                    c = 0;
                    break;
                }
                break;
            case 3208415:
                if (str.equals("home")) {
                    c = 1;
                    break;
                }
                break;
            case 3292253:
                if (str.equals("kits")) {
                    c = 2;
                    break;
                }
                break;
            case 103785418:
                if (str.equals("mercs")) {
                    c = 3;
                    break;
                }
                break;
            case 110546608:
                if (str.equals("topup")) {
                    c = 4;
                    break;
                }
                break;
            case 1379209310:
                if (str.equals("services")) {
                    c = 5;
                    break;
                }
                break;
        }
        switch (c) {
            case 0:
                if (this.bagDefs.isEmpty() && (!NS || nsBags().isEmpty())) {
                    openArmoryCat(102);
                    return true;
                }
                showPage(1);
                openArmoryCat(100);
                return true;
            case 1:
                showPage(1);
                openArmoryCat(102);
                return true;
            case 2:
                showPage(1);
                openArmoryCat(103);
                return true;
            case 3:
                showPage(1);
                openArmoryCat(this.mercPanel.ready() ? 105 : 102);
                return true;
            case 4:
                openArmoryCat(102);
                this.ui.post(new Runnable() { // from class: ru.stalker.soc.ShopPage$$ExternalSyntheticLambda27
                    @Override // java.lang.Runnable
                    public final void run() {
                        ShopPage.this.openTopup();
                    }
                });
                return true;
            case CAT_NADE /* 5 */:
                showPage(1);
                openArmoryCat(104);
                return true;
            default:
                for (String[] strArr : SECTION_CATS) {
                    if (strArr[0].equals(str)) {
                        for (CatTab catTab : this.tabs) {
                            if (catTab.idx >= 0) {
                                int i = catTab.idx;
                                String[] strArr2 = CATS;
                                if (i < strArr2.length && strArr2[catTab.idx].equals(strArr[1])) {
                                    this.mercShown = NS;
                                    showPage(1);
                                    openArmoryCat(catTab.idx);
                                    return true;
                                }
                            }
                        }
                    }
                }
                openArmoryCat(102);
                return true;
        }
    }

    private boolean openTopupWeb() {
        if (this.topupUi != null && !this.demo && System.currentTimeMillis() >= this.topupWebOffUntil) {
            dropTopupWeb();
            try {
                TopupWeb topupWeb = new TopupWeb(this.ctx, this.topupUi, topupBridge());
                hideKeyboard();
                this.topupLayer.removeAllViews();
                this.topupLayer.addView(topupWeb, new FrameLayout.LayoutParams(TAB_HOME, TAB_HOME));
                this.topupLayer.setAlpha(1.0f);
                this.topupLayer.setVisibility(0);
                this.topupWeb = topupWeb;
                return true;
            } catch (Throwable unused) {
                this.topupWebOffUntil = Long.MAX_VALUE;
            }
        }
        return NS;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void dropTopupWeb() {
        TopupWeb topupWeb = this.topupWeb;
        if (topupWeb != null) {
            topupWeb.destroy();
            this.topupWeb = null;
        }
    }

    /* renamed from: ru.stalker.soc.ShopPage$7, reason: invalid class name */
    class AnonymousClass7 implements TopupWeb.Host {
        AnonymousClass7() {
        }

        @Override // ru.stalker.soc.TopupWeb.Host
        public String context() {
            JSONObject jSONObject = new JSONObject();
            try {
                jSONObject.put("game", "soc");
                jSONObject.put("w", ShopPage.this.host.wallet());
                jSONObject.put("balance", ShopPage.this.balance);
                jSONObject.put("pv", 2);
                jSONObject.put("vpn", PayActivity.vpnActive(ShopPage.this.ctx));
                if (ShopPage.this.pendingBuy != null) {
                    JSONObject jSONObject2 = new JSONObject();
                    jSONObject2.put("name", ShopPage.this.pendingBuy.name);
                    jSONObject2.put("price", ShopPage.this.pendingBuy.price * Math.max(1, ShopPage.this.pendingQty));
                    jSONObject2.put("qty", Math.max(1, ShopPage.this.pendingQty));
                    jSONObject.put("item", jSONObject2);
                }
            } catch (JSONException unused) {
            }
            return jSONObject.toString();
        }

        @Override // ru.stalker.soc.TopupWeb.Host
        public void get(final String str, final TopupWeb.Reply reply) {
            final File shopDir = ShopPage.this.host.shopDir();
            ShopPage.this.io.execute(new Runnable() { // from class: ru.stalker.soc.ShopPage$7$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    ShopPage.AnonymousClass7.this.m8781lambda$get$1$rustalkersocShopPage$7(shopDir, str, reply);
                }
            });
        }

        /* renamed from: lambda$get$1$ru-stalker-soc-ShopPage$7, reason: not valid java name */
        /* synthetic */ void m8781lambda$get$1$rustalkersocShopPage$7(File file, String str, final TopupWeb.Reply reply) {
            final ShopApi.Reply reply2;
            try {
                reply2 = ShopApi.get(file, str);
            } catch (Exception unused) {
                reply2 = null;
            }
            ShopPage.this.ui.post(new Runnable() { // from class: ru.stalker.soc.ShopPage$7$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    TopupWeb.Reply.this.reply(r3 == null ? 0 : r1.code, (r3 == null || r3.body == null) ? null : reply2.body.toString());
                }
            });
        }

        @Override // ru.stalker.soc.TopupWeb.Host
        public void pay(String str, int i) {
            ShopPage.this.topup(str, i);
        }

        @Override // ru.stalker.soc.TopupWeb.Host
        public void custom() {
            ShopPage.this.dropTopupWeb();
            ShopPage.this.openCustom();
        }

        @Override // ru.stalker.soc.TopupWeb.Host
        public void close() {
            ShopPage.this.closeTopup();
        }

        @Override // ru.stalker.soc.TopupWeb.Host
        public void failed() {
            ShopPage.this.topupWebOffUntil = System.currentTimeMillis() + 600000;
            ShopPage.this.topupWeb = null;
            ShopPage.this.openTopup();
        }
    }

    private TopupWeb.Host topupBridge() {
        return new AnonymousClass7();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void openTopup() {
        String str;
        if (openTopupWeb()) {
            return;
        }
        this.topupLayer.removeAllViews();
        View view = new View(this.ctx);
        view.setBackgroundColor(-939524096);
        view.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.soc.ShopPage$$ExternalSyntheticLambda22
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                ShopPage.this.m8754lambda$openTopup$56$rustalkersocShopPage(view2);
            }
        });
        this.topupLayer.addView(view, new FrameLayout.LayoutParams(TAB_HOME, TAB_HOME));
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        boolean z = true;
        linearLayout.setOrientation(1);
        linearLayout.setClickable(true);
        linearLayout.setBackground(new DetailBg(-8789968));
        linearLayout.setPadding(px(20.0f), px(14.0f), px(20.0f), px(14.0f));
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        TextView text = text("ПОПОЛНЕНИЕ", 20.0f, -1252408, true);
        text.setLetterSpacing(0.14f);
        linearLayout2.addView(text, new LinearLayout.LayoutParams(0, TAB_KITS, 1.0f));
        TextView text2 = text("✕", 17.0f, -1252408, true);
        text2.setGravity(17);
        text2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.soc.ShopPage$$ExternalSyntheticLambda23
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                ShopPage.this.m8755lambda$openTopup$57$rustalkersocShopPage(view2);
            }
        });
        linearLayout2.addView(text2, new LinearLayout.LayoutParams(px(36.0f), px(36.0f)));
        linearLayout.addView(linearLayout2);
        linearLayout.addView(text("Жетоны тратятся в магазине и не сгорают. Баланс привязан к этому телефону.", 12.5f, -6646140, NS));
        LinearLayout linearLayout3 = new LinearLayout(this.ctx);
        linearLayout3.setOrientation(0);
        final int i = 0;
        while (true) {
            int[][] iArr = this.packs;
            if (i > iArr.length) {
                break;
            }
            final boolean z2 = i == iArr.length ? z : false;
            PackTile packTile = new PackTile(this.ctx, z2 ? null : this.packs[i], z2 ? TAB_HOME : i);
            packTile.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.soc.ShopPage$$ExternalSyntheticLambda24
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    ShopPage.this.m8756lambda$openTopup$58$rustalkersocShopPage(z2, i, view2);
                }
            });
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, px(200.0f), 1.0f);
            if (i > 0) {
                layoutParams.leftMargin = px(10.0f);
            }
            linearLayout3.addView(packTile, layoutParams);
            packTile.setAlpha(0.0f);
            packTile.setTranslationY(px(18.0f));
            packTile.animate().alpha(1.0f).translationY(0.0f).setStartDelay((i * 50) + 60).setDuration(260L).setInterpolator(new DecelerateInterpolator(1.6f)).start();
            i++;
            z = true;
        }
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(TAB_HOME, TAB_KITS);
        layoutParams2.topMargin = px(14.0f);
        linearLayout.addView(linearLayout3, layoutParams2);
        String str2 = this.payNote;
        if (str2 != null) {
            str = str2 + " · ";
        } else {
            str = "";
        }
        TextView text3 = text(str + "кошелёк " + this.host.wallet().substring(0, CAT_GEAR), 12.0f, -7567243, NS);
        text3.setGravity(17);
        LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(TAB_HOME, TAB_KITS);
        layoutParams3.topMargin = px(12.0f);
        linearLayout.addView(text3, layoutParams3);
        this.topupLayer.addView(linearLayout, new FrameLayout.LayoutParams(Math.min(px(720.0f), Math.round(this.ctx.getResources().getDisplayMetrics().widthPixels * 0.9f)), TAB_KITS, 17));
        this.topupLayer.setVisibility(0);
        view.setAlpha(0.0f);
        view.animate().alpha(1.0f).setDuration(180L).start();
        linearLayout.setScaleX(0.94f);
        linearLayout.setScaleY(0.94f);
        linearLayout.setAlpha(0.0f);
        linearLayout.animate().scaleX(1.0f).scaleY(1.0f).alpha(1.0f).setDuration(240L).setInterpolator(new DecelerateInterpolator(2.0f)).start();
    }

    /* renamed from: lambda$openTopup$56$ru-stalker-soc-ShopPage, reason: not valid java name */
    /* synthetic */ void m8754lambda$openTopup$56$rustalkersocShopPage(View view) {
        closeTopup();
    }

    /* renamed from: lambda$openTopup$57$ru-stalker-soc-ShopPage, reason: not valid java name */
    /* synthetic */ void m8755lambda$openTopup$57$rustalkersocShopPage(View view) {
        closeTopup();
    }

    /* renamed from: lambda$openTopup$58$ru-stalker-soc-ShopPage, reason: not valid java name */
    /* synthetic */ void m8756lambda$openTopup$58$rustalkersocShopPage(boolean z, int i, View view) {
        if (z) {
            openCustom();
        } else {
            topup("pack", i);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void openCustom() {
        this.topupLayer.removeAllViews();
        View view = new View(this.ctx);
        view.setBackgroundColor(-939524096);
        view.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.soc.ShopPage$$ExternalSyntheticLambda34
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                ShopPage.this.m8740lambda$openCustom$59$rustalkersocShopPage(view2);
            }
        });
        this.topupLayer.addView(view, new FrameLayout.LayoutParams(TAB_HOME, TAB_HOME));
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        linearLayout.setClickable(true);
        linearLayout.setBackground(new DetailBg(-8789968));
        linearLayout.setPadding(px(20.0f), px(10.0f), px(14.0f), px(12.0f));
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        TextView text = text("СВОЯ СУММА", 18.0f, -1252408, true);
        text.setLetterSpacing(0.14f);
        linearLayout2.addView(text, new LinearLayout.LayoutParams(0, TAB_KITS, 1.0f));
        TextView text2 = text("✕", 17.0f, -1252408, true);
        text2.setGravity(17);
        text2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.soc.ShopPage$$ExternalSyntheticLambda35
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                ShopPage.this.m8741lambda$openCustom$60$rustalkersocShopPage(view2);
            }
        });
        linearLayout2.addView(text2, new LinearLayout.LayoutParams(px(36.0f), px(36.0f)));
        linearLayout.addView(linearLayout2);
        LinearLayout linearLayout3 = new LinearLayout(this.ctx);
        linearLayout3.setOrientation(0);
        linearLayout3.setGravity(16);
        final EditText editText = new EditText(this.ctx);
        editText.setInputType(2);
        editText.setFilters(new InputFilter[]{new InputFilter.LengthFilter(CAT_NADE)});
        editText.setImeOptions(301989894);
        editText.setTextSize(24.0f);
        editText.setTypeface(SettingsWidgets.COND);
        editText.setTextColor(-1252408);
        editText.setHint("500");
        editText.setHintTextColor(-10593460);
        editText.setSingleLine(true);
        editText.setGravity(8388629);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setCornerRadius(px(8.0f));
        gradientDrawable.setColor(-15395825);
        gradientDrawable.setStroke(px(1.5f), SettingsWidgets.alpha(-8789968, 0.8f));
        editText.setBackground(gradientDrawable);
        editText.setPadding(px(14.0f), px(4.0f), px(10.0f), px(4.0f));
        linearLayout3.addView(editText, new LinearLayout.LayoutParams(px(130.0f), px(48.0f)));
        View text3 = text("₽", 24.0f, -1252408, true);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(TAB_KITS, TAB_KITS);
        layoutParams.leftMargin = px(8.0f);
        linearLayout3.addView(text3, layoutParams);
        final TextView text4 = text("", 16.0f, -6753704, true);
        text4.setMaxLines(2);
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(0, TAB_KITS, 1.0f);
        layoutParams2.leftMargin = px(14.0f);
        linearLayout3.addView(text4, layoutParams2);
        final TextView text5 = text("ОПЛАТИТЬ", 16.0f, -15066604, true);
        text5.setLetterSpacing(0.1f);
        text5.setGravity(17);
        text5.setBackground(new GradientDrawable(GradientDrawable.Orientation.TOP_BOTTOM, new int[]{-6753704, -10964966}) { // from class: ru.stalker.soc.ShopPage.8
            {
                setCornerRadius(ShopPage.this.px(8.0f));
            }
        });
        text5.setPadding(px(20.0f), 0, px(20.0f), 0);
        LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(TAB_KITS, px(48.0f));
        layoutParams3.leftMargin = px(10.0f);
        linearLayout3.addView(text5, layoutParams3);
        LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(TAB_HOME, TAB_KITS);
        layoutParams4.topMargin = px(6.0f);
        linearLayout.addView(linearLayout3, layoutParams4);
        StringBuilder sb = new StringBuilder("От " + fmt(this.customMin) + " до " + fmt(this.customMax) + " ₽. Бонус:");
        int length = this.customBonus.length - 1;
        while (length >= 0) {
            sb.append(length == this.customBonus.length - 1 ? " от " : ", от ");
            sb.append(fmt(this.customBonus[length][0]));
            sb.append(" ₽ +");
            sb.append(this.customBonus[length][1]);
            sb.append('%');
            length += TAB_HOME;
        }
        View text6 = text(sb.toString(), 12.0f, -6646140, NS);
        LinearLayout.LayoutParams layoutParams5 = new LinearLayout.LayoutParams(TAB_HOME, TAB_KITS);
        layoutParams5.topMargin = px(8.0f);
        linearLayout.addView(text6, layoutParams5);
        final Runnable runnable = new Runnable() { // from class: ru.stalker.soc.ShopPage$$ExternalSyntheticLambda36
            @Override // java.lang.Runnable
            public final void run() {
                ShopPage.this.m8742lambda$openCustom$61$rustalkersocShopPage(editText, text5, text4);
            }
        };
        editText.addTextChangedListener(new TextWatcher() { // from class: ru.stalker.soc.ShopPage.9
            @Override // android.text.TextWatcher
            public void beforeTextChanged(CharSequence charSequence, int i, int i2, int i3) {
            }

            @Override // android.text.TextWatcher
            public void onTextChanged(CharSequence charSequence, int i, int i2, int i3) {
            }

            @Override // android.text.TextWatcher
            public void afterTextChanged(Editable editable) {
                runnable.run();
            }
        });
        final Runnable runnable2 = new Runnable() { // from class: ru.stalker.soc.ShopPage$$ExternalSyntheticLambda37
            @Override // java.lang.Runnable
            public final void run() {
                ShopPage.this.m8743lambda$openCustom$62$rustalkersocShopPage(editText);
            }
        };
        text5.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.soc.ShopPage$$ExternalSyntheticLambda38
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                runnable2.run();
            }
        });
        editText.setOnEditorActionListener(new TextView.OnEditorActionListener() { // from class: ru.stalker.soc.ShopPage$$ExternalSyntheticLambda39
            @Override // android.widget.TextView.OnEditorActionListener
            public final boolean onEditorAction(TextView textView, int i, KeyEvent keyEvent) {
                return ShopPage.lambda$openCustom$64(runnable2, textView, i, keyEvent);
            }
        });
        runnable.run();
        FrameLayout.LayoutParams layoutParams6 = new FrameLayout.LayoutParams(Math.min(px(720.0f), Math.round(this.ctx.getResources().getDisplayMetrics().widthPixels * 0.9f)), TAB_KITS, 49);
        layoutParams6.topMargin = px(10.0f);
        this.topupLayer.addView(linearLayout, layoutParams6);
        this.topupLayer.setVisibility(0);
        linearLayout.setAlpha(0.0f);
        linearLayout.setTranslationY(-px(20.0f));
        linearLayout.animate().alpha(1.0f).translationY(0.0f).setDuration(220L).setInterpolator(new DecelerateInterpolator(2.0f)).start();
        editText.requestFocus();
        editText.postDelayed(new Runnable() { // from class: ru.stalker.soc.ShopPage$$ExternalSyntheticLambda40
            @Override // java.lang.Runnable
            public final void run() {
                ShopPage.this.m8744lambda$openCustom$65$rustalkersocShopPage(editText);
            }
        }, 150L);
    }

    /* renamed from: lambda$openCustom$59$ru-stalker-soc-ShopPage, reason: not valid java name */
    /* synthetic */ void m8740lambda$openCustom$59$rustalkersocShopPage(View view) {
        hideKeyboard();
        openTopup();
    }

    /* renamed from: lambda$openCustom$60$ru-stalker-soc-ShopPage, reason: not valid java name */
    /* synthetic */ void m8741lambda$openCustom$60$rustalkersocShopPage(View view) {
        hideKeyboard();
        openTopup();
    }

    /* renamed from: lambda$openCustom$61$ru-stalker-soc-ShopPage, reason: not valid java name */
    /* synthetic */ void m8742lambda$openCustom$61$rustalkersocShopPage(EditText editText, TextView textView, TextView textView2) {
        String str;
        String fmt;
        StringBuilder sb;
        int parseRub = parseRub(editText.getText().toString());
        boolean z = (parseRub < this.customMin || parseRub > this.customMax) ? NS : true;
        textView.setAlpha(z ? 1.0f : 0.4f);
        textView.setEnabled(z);
        if (parseRub <= 0) {
            textView2.setTextColor(-6646140);
            textView2.setText("Введите сумму");
            return;
        }
        if (!z) {
            textView2.setTextColor(BAD);
            int i = this.customMin;
            if (parseRub < i) {
                fmt = fmt(i);
                sb = new StringBuilder("Не меньше ");
            } else {
                fmt = fmt(this.customMax);
                sb = new StringBuilder("Не больше ");
            }
            sb.append(fmt);
            sb.append(" ₽");
            textView2.setText(sb.toString());
            return;
        }
        int i2 = tokensFor(parseRub);
        int bonusFor = bonusFor(parseRub);
        textView2.setTextColor(-6753704);
        long j = i2;
        String fmt2 = fmt(j);
        String plural = plural(j, "жетон", "жетона", "жетонов");
        if (bonusFor > 0) {
            str = " · бонус +" + bonusFor + "%";
        } else {
            str = "";
        }
        textView2.setText("= " + fmt2 + " " + plural + str);
    }

    /* renamed from: lambda$openCustom$62$ru-stalker-soc-ShopPage, reason: not valid java name */
    /* synthetic */ void m8743lambda$openCustom$62$rustalkersocShopPage(EditText editText) {
        int parseRub = parseRub(editText.getText().toString());
        if (parseRub < this.customMin || parseRub > this.customMax) {
            return;
        }
        hideKeyboard();
        topup("rub", parseRub);
    }

    static /* synthetic */ boolean lambda$openCustom$64(Runnable runnable, TextView textView, int i, KeyEvent keyEvent) {
        if (i != CAT_ADDON) {
            return NS;
        }
        runnable.run();
        return true;
    }

    /* renamed from: lambda$openCustom$65$ru-stalker-soc-ShopPage, reason: not valid java name */
    /* synthetic */ void m8744lambda$openCustom$65$rustalkersocShopPage(EditText editText) {
        InputMethodManager inputMethodManager = (InputMethodManager) this.ctx.getSystemService("input_method");
        if (inputMethodManager != null) {
            inputMethodManager.showSoftInput(editText, 1);
        }
    }

    private static int parseRub(String str) {
        try {
            if (str.trim().isEmpty()) {
                return 0;
            }
            return Integer.parseInt(str.trim());
        } catch (NumberFormatException unused) {
            return TAB_HOME;
        }
    }

    private void hideKeyboard() {
        InputMethodManager inputMethodManager = (InputMethodManager) this.ctx.getSystemService("input_method");
        if (inputMethodManager != null) {
            inputMethodManager.hideSoftInputFromWindow(this.root.getWindowToken(), 0);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void topup(final String str, final int i) {
        if (this.busy) {
            return;
        }
        if (this.demo) {
            showToast("Пробная витрина — оплата отключена", NS);
            return;
        }
        if (this.serverPrices != null && !this.payReady) {
            showToast("Оплата скоро заработает", NS);
            return;
        }
        this.busy = true;
        final File shopDir = this.host.shopDir();
        final String wallet = this.host.wallet();
        showToast("Открываем оплату…", true);
        this.io.execute(new Runnable() { // from class: ru.stalker.soc.ShopPage$$ExternalSyntheticLambda33
            @Override // java.lang.Runnable
            public final void run() {
                ShopPage.this.m8778lambda$topup$67$rustalkersocShopPage(wallet, str, i, shopDir);
            }
        });
    }

    /* renamed from: lambda$topup$67$ru-stalker-soc-ShopPage, reason: not valid java name */
    /* synthetic */ void m8778lambda$topup$67$rustalkersocShopPage(final String str, String str2, int i, File file) {
        final ShopApi.Reply reply;
        try {
            JSONObject jSONObject = new JSONObject();
            jSONObject.put("w", str);
            jSONObject.put(str2, i);
            jSONObject.put("pv", 2);
            reply = ShopApi.post(file, "topup", jSONObject);
        } catch (Exception unused) {
            reply = null;
        }
        this.ui.post(new Runnable() { // from class: ru.stalker.soc.ShopPage$$ExternalSyntheticLambda46
            @Override // java.lang.Runnable
            public final void run() {
                ShopPage.this.m8777lambda$topup$66$rustalkersocShopPage(reply, str);
            }
        });
    }

    /* renamed from: lambda$topup$66$ru-stalker-soc-ShopPage, reason: not valid java name */
    /* synthetic */ void m8777lambda$topup$66$rustalkersocShopPage(ShopApi.Reply reply, String str) {
        this.busy = NS;
        String str2 = "";
        if (reply != null && reply.ok()) {
            str2 = reply.body.optString("url", "");
        }
        if (str2.startsWith("https://")) {
            this.host.openPay(str2, reply.body.optString("title", "Оплата жетонов"));
            scheduleDogon(str);
            if (reply.body.optInt("bonus", 0) > 0) {
                showToast("Бонус +" + reply.body.optInt("bonus") + "% — жетонов придёт больше", NS);
            }
            this.awaitTopupUntil = System.currentTimeMillis() + 1800000;
            this.ui.removeCallbacks(this.topupPoll);
            this.ui.postDelayed(this.topupPoll, 4000L);
            return;
        }
        if (reply != null && reply.code == 503) {
            showToast("Оплата скоро заработает", NS);
            return;
        }
        if (reply != null && reply.code == 400 && "amount".equals(reply.body.optString("error"))) {
            showToast("Сумма — от " + fmt(this.customMin) + " до " + fmt(this.customMax) + " ₽", NS);
            return;
        }
        if (reply != null && reply.code == 429) {
            showToast("Слишком много попыток оплаты — подождите несколько минут", NS);
            return;
        }
        if (reply != null && reply.code == 403) {
            showToast("Кошелёк привязан к другому устройству — напишите в поддержку", NS);
            return;
        }
        if (reply == null) {
            showToast(PayActivity.vpnActive(this.ctx) ? "Нет связи с магазином. Выключите ВПН и попробуйте ещё раз" : "Нет связи с магазином. Проверьте интернет и попробуйте ещё раз", NS);
        } else if (reply.code == 400 && reply.body != null && "used".equals(reply.body.optString("starter"))) {
            showToast("Стартовый набор — только для первого пополнения", NS);
        } else {
            showToast("Не получилось открыть оплату — попробуйте ещё раз", NS);
        }
    }

    private void scheduleDogon(String str) {
        try {
            Class.forName("ru.stalker.hub.DogonJob").getMethod("schedule", Context.class, String.class, String.class, String.class).invoke(null, this.ctx.getApplicationContext(), str, ShopApi.key(), ShopPage.class.getPackage().getName() + ".LauncherActivity");
        } catch (Throwable unused) {
        }
    }

    void onResume() {
        if (this.awaitTopupUntil <= System.currentTimeMillis()) {
            return;
        }
        refreshWallet(true);
        this.ui.removeCallbacks(this.topupPoll);
        this.ui.postDelayed(this.topupPoll, 4000L);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void closeTopup() {
        hideKeyboard();
        this.topupLayer.animate().alpha(0.0f).setDuration(150L).withEndAction(new Runnable() { // from class: ru.stalker.soc.ShopPage$$ExternalSyntheticLambda19
            @Override // java.lang.Runnable
            public final void run() {
                ShopPage.this.m8726lambda$closeTopup$68$rustalkersocShopPage();
            }
        }).start();
    }

    /* renamed from: lambda$closeTopup$68$ru-stalker-soc-ShopPage, reason: not valid java name */
    /* synthetic */ void m8726lambda$closeTopup$68$rustalkersocShopPage() {
        this.topupLayer.setVisibility(CAT_GEAR);
        this.topupLayer.setAlpha(1.0f);
        this.topupLayer.removeAllViews();
        dropTopupWeb();
    }

    static final class Row {
        final int color;
        final float frac;
        final String label;
        final String value;

        Row(String str, String str2, float f, int i) {
            this.label = str;
            this.value = str2;
            this.frac = f;
            this.color = i;
        }
    }

    private float maxOf(int i, String str, boolean z) {
        return maxOf(i, TAB_HOME, str, z);
    }

    private float maxOf(int i, int i2, String str, boolean z) {
        String str2 = i + "/" + i2 + str + z;
        Float f = this.maxCache.get(str2);
        if (f != null) {
            return f.floatValue();
        }
        float f2 = 0.0f;
        for (Item item : this.items) {
            if (item.cat == i && (i2 < 0 || item.sub == i2)) {
                if (i != 0 || i2 >= 0 || (item.sub != CAT_ART && item.sub != CAT_ADDON)) {
                    float num = item.num(str);
                    if (z) {
                        num = Math.abs(num);
                    }
                    f2 = Math.max(f2, num);
                }
            }
        }
        this.maxCache.put(str2, Float.valueOf(f2));
        return f2;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r13v0 */
    /* JADX WARN: Type inference failed for: r13v1, types: [boolean] */
    /* JADX WARN: Type inference failed for: r13v4 */
    public List<Row> rows(Item item) {
        int i;
        boolean z;
        ArrayList arrayList = new ArrayList();
        int i2 = item.cat;
        if (i2 != 0) {
            ?? r13 = 1;
            if (i2 == 1) {
                int round = Math.round(item.num("box_size"));
                if (round > 0) {
                    arrayList.add(new Row("В пачке", round + " шт.", -1.0f, 0));
                }
                if (item.str("k_hit") != null) {
                    arrayList.add(new Row("Урон", "×" + fmt2(item.num("k_hit")), Math.min(1.0f, item.num("k_hit") / 2.0f), -8789968));
                }
                if (item.str("k_pierce") != null) {
                    arrayList.add(new Row("Бронебойность", "×" + fmt2(item.num("k_pierce")), Math.min(1.0f, item.num("k_pierce") / 2.0f), -8789968));
                }
                String gunsFor = gunsFor(item.s);
                if (gunsFor != null) {
                    arrayList.add(new Row("Подходит", gunsFor, -1.0f, 0));
                    return arrayList;
                }
            } else if (i2 == 2) {
                String[][] strArr = {new String[]{"fire_wound_protection", "Пули"}, new String[]{"wound_protection", "Разрыв"}, new String[]{"strike_protection", "Удар"}, new String[]{"explosion_protection", "Взрыв"}, new String[]{"burn_protection", "Огонь"}, new String[]{"shock_protection", "Электричество"}, new String[]{"chemical_burn_protection", "Химия"}, new String[]{"radiation_protection", "Радиация"}, new String[]{"telepatic_protection", "Пси"}};
                for (int i3 = 0; i3 < CAT_PARTS; i3++) {
                    String[] strArr2 = strArr[i3];
                    if (item.str(strArr2[0]) != null) {
                        float num = item.num(strArr2[0]);
                        arrayList.add(new Row(strArr2[1], Math.round(num * 100.0f) + "%", Math.min(1.0f, num), GOOD));
                    }
                }
                float num2 = item.num("additional_inventory_weight");
                if (num2 > 0.0f && num2 < 500.0f) {
                    arrayList.add(new Row("Переносимый вес", "+" + fmt1(num2) + " кг", -1.0f, 0));
                    return arrayList;
                }
            } else {
                if (i2 == 3 || i2 == 4) {
                    addEffect(arrayList, item, "eat_health", "Здоровье", NS);
                    addEffect(arrayList, item, "wounds_heal_perc", "Кровотечение", NS);
                    addEffect(arrayList, item, "eat_radiation", "Радиация", true);
                    addEffect(arrayList, item, "eat_satiety", "Сытость", NS);
                    addEffect(arrayList, item, "eat_power", "Выносливость", NS);
                    addEffect(arrayList, item, "eat_alcohol", "Опьянение", true);
                    return arrayList;
                }
                if (i2 == CAT_ART) {
                    String[][] strArr3 = {new String[]{"health_restore_speed", "Здоровье", "+", "лечит", "ранит"}, new String[]{"radiation_restore_speed", "Радиация", "-", "выводит", "облучает"}, new String[]{"satiety_restore_speed", "Сытость", "+", "насыщает", "вызывает голод"}, new String[]{"power_restore_speed", "Выносливость", "+", "бодрит", "утомляет"}, new String[]{"bleeding_restore_speed", "Кровотечение", "+", "останавливает", "усиливает"}};
                    int i4 = 0;
                    while (i4 < CAT_NADE) {
                        String[] strArr4 = strArr3[i4];
                        float num3 = item.num(strArr4[0]);
                        if (Math.abs(num3) < 1.0E-7f) {
                            z = r13;
                        } else {
                            boolean z2 = (!strArr4[2].equals("+") ? num3 < 0.0f : num3 > 0.0f) ? false : r13;
                            float maxOf = maxOf(CAT_ART, strArr4[0], r13);
                            float min = maxOf <= 0.0f ? 0.0f : Math.min(1.0f, Math.abs(num3) / maxOf);
                            z = r13;
                            arrayList.add(new Row(strArr4[r13], (z2 ? strArr4[3] : strArr4[4]) + " · " + level(min), Math.max(0.12f, min), z2 ? GOOD : BAD));
                        }
                        i4++;
                        r13 = z;
                    }
                    char c = r13;
                    String[][] strArr5 = {new String[]{"i_fire_wound_immunity", "Пули"}, new String[]{"i_wound_immunity", "Разрыв"}, new String[]{"i_strike_immunity", "Удар"}, new String[]{"i_explosion_immunity", "Взрыв"}, new String[]{"i_burn_immunity", "Огонь"}, new String[]{"i_shock_immunity", "Электричество"}, new String[]{"i_chemical_burn_immunity", "Химия"}, new String[]{"i_radiation_immunity", "Радиация"}, new String[]{"i_telepatic_immunity", "Пси"}};
                    for (int i5 = 0; i5 < CAT_PARTS; i5++) {
                        String[] strArr6 = strArr5[i5];
                        if (item.str(strArr6[0]) != null) {
                            float num4 = 1.0f - item.num(strArr6[0]);
                            int round2 = Math.round(num4 * 100.0f);
                            if (round2 != 0) {
                                arrayList.add(new Row(strArr6[c], (round2 > 0 ? "+" : "") + round2 + "%", Math.max(0.12f, Math.min(1.0f, Math.abs(num4) * 2.0f)), round2 > 0 ? GOOD : BAD));
                            }
                        }
                    }
                }
            }
        } else {
            float num5 = item.num("hit_power");
            if (item.sub == CAT_ART) {
                arrayList.add(new Row("Урон", String.valueOf(Math.round(num5 * 100.0f)), Math.min(1.0f, num5 / 2.5f), -8789968));
                return arrayList;
            }
            arrayList.add(new Row("Урон", String.valueOf(Math.round(num5 * 100.0f)), frac(num5, maxOf(0, item.sub, "hit_power", NS)), -8789968));
            float num6 = item.num("rpm");
            if (num6 > 0.0f) {
                arrayList.add(new Row("Скорострельность", Math.round(num6) + " в мин", frac(num6, maxOf(0, "rpm", NS)), -8789968));
            }
            float num7 = item.num("fire_dispersion_base");
            if (item.str("fire_dispersion_base") != null) {
                float f = 1.0f / ((num7 * 3.5f) + 1.0f);
                int round3 = Math.round(f * 100.0f);
                StringBuilder sb = new StringBuilder();
                sb.append(round3);
                arrayList.add(new Row("Точность", sb.toString(), f, -8789968));
            }
            float num8 = item.num("cam_dispersion");
            if (item.str("cam_dispersion") != null) {
                float f2 = 1.0f / ((num8 * 2.5f) + 1.0f);
                int round4 = Math.round(f2 * 100.0f);
                StringBuilder sb2 = new StringBuilder();
                sb2.append(round4);
                arrayList.add(new Row("Устойчивость", sb2.toString(), f2, -8789968));
            }
            float num9 = item.num("fire_distance");
            if (num9 > 0.0f) {
                arrayList.add(new Row("Дальность", Math.round(num9) + " м", frac(num9, maxOf(0, "fire_distance", NS)), -8789968));
            }
            int round5 = Math.round(item.num("ammo_mag_size"));
            if (round5 > 0) {
                i = 0;
                arrayList.add(new Row("Магазин", round5 + " " + plural(round5, "патрон", "патрона", "патронов"), -1.0f, 0));
            } else {
                i = 0;
            }
            String ammoNames = ammoNames(item.str("ammo_class"));
            if (ammoNames != null) {
                arrayList.add(new Row("Патроны", ammoNames, -1.0f, i));
            }
        }
        return arrayList;
    }

    private void addEffect(List<Row> list, Item item, String str, String str2, boolean z) {
        float num = item.num(str);
        if (Math.abs(num) < 1.0E-4f) {
            return;
        }
        boolean z2 = true;
        if (!z ? num <= 0.0f : num >= 0.0f) {
            z2 = false;
        }
        int round = Math.round(100.0f * num);
        list.add(new Row(str2, (round > 0 ? "+" : "") + round + "%", Math.max(0.1f, Math.min(1.0f, Math.abs(num))), z2 ? GOOD : BAD));
    }

    private static String level(float f) {
        if (f > 0.66f) {
            return "сильно";
        }
        return f > 0.33f ? "заметно" : "слабо";
    }

    private static float frac(float f, float f2) {
        if (f2 <= 0.0f) {
            return 0.0f;
        }
        return Math.max(0.04f, Math.min(1.0f, f / f2));
    }

    private String ammoNames(String str) {
        if (str == null) {
            return null;
        }
        ArrayList arrayList = new ArrayList();
        for (String str2 : str.split(",")) {
            Item item = this.bySection.get(str2.trim());
            if (item != null && !arrayList.contains(item.name)) {
                arrayList.add(shortAmmo(item.name));
            }
        }
        if (arrayList.isEmpty()) {
            return null;
        }
        return TextUtils.join(", ", arrayList);
    }

    private static String shortAmmo(String str) {
        return str.replace("Патроны ", "").replace("Заряд ", "");
    }

    private String gunsFor(String str) {
        String str2;
        ArrayList arrayList = new ArrayList();
        Iterator<Item> it = this.items.iterator();
        while (true) {
            if (!it.hasNext()) {
                break;
            }
            Item next = it.next();
            if (next.cat == 0 && (str2 = next.str("ammo_class")) != null) {
                for (String str3 : str2.split(",")) {
                    if (str3.trim().equals(str) && !arrayList.contains(next.name)) {
                        arrayList.add(next.name);
                    }
                }
            }
        }
        if (arrayList.isEmpty()) {
            return null;
        }
        if (arrayList.size() <= 4) {
            return TextUtils.join(", ", arrayList);
        }
        return TextUtils.join(", ", arrayList.subList(0, 4)) + " и ещё " + (arrayList.size() - 4);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void drawItem(Canvas canvas, Item item, float f, float f2, float f3, float f4, float f5, float f6, boolean z) {
        int i;
        Canvas canvas2 = canvas;
        int i2 = TIER_COLOR[item.tier];
        float f7 = (f + f3) / 2.0f;
        float f8 = (f2 + f4) / 2.0f;
        this.paint.setShader(new RadialGradient(f7, f8, f5, SettingsWidgets.alpha(i2, TIER_GLOW[item.tier] + (z ? 0.08f : 0.0f) + (0.1f * (item.special() ? (((float) Math.sin(this.phase * 3.141592653589793d * 2.0d * 3.0d)) * 0.5f) + 0.5f : 0.0f))), 0, Shader.TileMode.CLAMP));
        canvas2.drawCircle(f7, f8, f5, this.paint);
        this.paint.setShader(null);
        if (item.special()) {
            int[] iArr = new int[29];
            for (int i3 = 0; i3 < 28; i3++) {
                if ((i3 & 1) == 0) {
                    i = SettingsWidgets.alpha(i2, z ? 0.22f : 0.16f);
                } else {
                    i = 0;
                }
                iArr[i3] = i;
            }
            iArr[28] = iArr[0];
            float f9 = f5 * 1.05f;
            this.paint.setShader(new ComposeShader(new SweepGradient(f7, f8, iArr, (float[]) null), new RadialGradient(f7, f8, f9, -16777216, 0, Shader.TileMode.CLAMP), PorterDuff.Mode.DST_IN));
            canvas2.save();
            canvas2.rotate(this.phase * 360.0f, f7, f8);
            canvas2.drawCircle(f7, f8, f9, this.paint);
            canvas2.restore();
            this.paint.setShader(null);
        }
        if (item.icon == null) {
            return;
        }
        float width = item.icon.getWidth();
        float height = item.icon.getHeight();
        float min = Math.min(f6, Math.min((f3 - f) / width, (f4 - f2) / height));
        float f10 = width * min;
        float f11 = height * min;
        float f12 = f10 / 2.0f;
        float f13 = f11 / 2.0f;
        this.rf.set(f7 - f12, f8 - f13, f7 + f12, f8 + f13);
        this.paint.setStyle(Paint.Style.STROKE);
        this.paint.setStrokeWidth(Math.max(1.0f, px(0.7f)));
        this.paint.setColor(z ? 385872072 : 285208776);
        float f14 = f10 / item.gw;
        float f15 = f11 / item.gh;
        int i4 = 0;
        while (i4 <= item.gw) {
            float f16 = i4 * f14;
            canvas2.drawLine(this.rf.left + f16, this.rf.top, this.rf.left + f16, this.rf.bottom, this.paint);
            i4++;
            canvas2 = canvas;
        }
        for (int i5 = 0; i5 <= item.gh; i5++) {
            float f17 = i5 * f15;
            canvas.drawLine(this.rf.left, this.rf.top + f17, this.rf.right, this.rf.top + f17, this.paint);
        }
        this.paint.setStyle(Paint.Style.FILL);
        if (item.shadow != null) {
            this.paint.setColor(-1073741824);
            float f18 = this.rf.left + (item.shadowOff[0] * min);
            float px = this.rf.top + (item.shadowOff[1] * min) + px(z ? 5.0f : 3.0f);
            canvas.drawBitmap(item.shadow, new Rect(0, 0, item.shadow.getWidth(), item.shadow.getHeight()), new RectF(f18, px, (item.shadow.getWidth() * min) + f18, (item.shadow.getHeight() * min) + px), this.paint);
        }
        this.paint.setColor(TAB_HOME);
        canvas.drawBitmap(item.icon, (Rect) null, this.rf, this.paint);
    }

    private final class Card extends View {
        final Item it;
        private int layoutW;
        private StaticLayout nameLayout;
        private final TextPaint namePaint;
        private final TextPaint oldPaint;
        private final TextPaint pricePaint;
        private final TextPaint smallPaint;

        Card(Context context, Item item) {
            super(context);
            this.layoutW = ShopPage.TAB_HOME;
            TextPaint textPaint = new TextPaint(1);
            this.namePaint = textPaint;
            TextPaint textPaint2 = new TextPaint(1);
            this.pricePaint = textPaint2;
            TextPaint textPaint3 = new TextPaint(1);
            this.smallPaint = textPaint3;
            this.oldPaint = new TextPaint(1);
            this.it = item;
            setClickable(true);
            textPaint.setTypeface(SettingsWidgets.COND);
            textPaint.setTextSize(ShopPage.this.sp(13.5f));
            textPaint.setColor(-792115);
            textPaint2.setTypeface(SettingsWidgets.COND);
            textPaint2.setTextSize(ShopPage.this.sp(18.0f));
            textPaint2.setColor(-792115);
            textPaint2.setShadowLayer(ShopPage.this.px(2.0f), 0.0f, ShopPage.this.px(1.0f), -1073741824);
            textPaint3.setTypeface(SettingsWidgets.COND_REG);
            textPaint3.setTextSize(ShopPage.this.sp(11.0f));
            textPaint3.setColor(-6646140);
            textPaint3.setTextAlign(Paint.Align.RIGHT);
        }

        @Override // android.view.View
        public void setPressed(boolean z) {
            super.setPressed(z);
            animate().scaleX(z ? 0.965f : 1.0f).scaleY(z ? 0.965f : 1.0f).setDuration(z ? 70L : 160L).start();
            invalidate();
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float f;
            String str;
            ShopPage.this.fresh();
            float width = getWidth();
            float height = getHeight();
            float px = ShopPage.this.px(10.0f);
            int i = ShopPage.TIER_COLOR[this.it.tier];
            float inset = ShopHome.CARD.inset(ShopPage.this.ctx, px, 1);
            float inset2 = ShopHome.CARD.inset(ShopPage.this.ctx, px, 2);
            float inset3 = ShopHome.CARD.inset(ShopPage.this.ctx, px, 3);
            float inset4 = ShopHome.CARD.inset(ShopPage.this.ctx, px, 4) * 0.87f;
            float px2 = ShopPage.this.px(34.0f);
            float f2 = height - inset4;
            float f3 = f2 - px2;
            float f4 = inset2 * 0.55f;
            RectF rectF = new RectF(inset * 0.55f, f4, width - (inset3 * 0.55f), height - f4);
            ShopPage.this.paint.setStyle(Paint.Style.FILL);
            ShopPage.this.paint.setShader(new LinearGradient(0.0f, 0.0f, 0.0f, height, -14669287, -15724789, Shader.TileMode.CLAMP));
            canvas.drawRect(rectF, ShopPage.this.paint);
            RectF rectF2 = new RectF(rectF.left, rectF.top, rectF.right, f3);
            ShopPage.this.paint.setShader(new RadialGradient(rectF2.centerX(), rectF2.top + (rectF2.height() * 0.4f), rectF2.width() * 0.8f, new int[]{SettingsWidgets.alpha(i, 0.42f), SettingsWidgets.alpha(i, 0.12f), 0}, new float[]{0.0f, 0.5f, 1.0f}, Shader.TileMode.CLAMP));
            canvas.drawRect(rectF2, ShopPage.this.paint);
            ShopPage.this.paint.setShader(null);
            canvas.save();
            canvas.clipRect(rectF2);
            ShopPage.this.drawItem(canvas, this.it, rectF2.left + ShopPage.this.px(8.0f), rectF2.top + ShopPage.this.px(8.0f), rectF2.right - ShopPage.this.px(8.0f), rectF2.bottom - ShopPage.this.px(6.0f), Math.max(width, rectF2.height()) * 0.5f, 3.4f, ShopPage.NS);
            canvas.restore();
            ShopPage.this.paint.setColor(-233565424);
            canvas.drawRect(rectF.left, f3, rectF.right, f2, ShopPage.this.paint);
            ShopPage.this.paint.setShader(new LinearGradient(0.0f, 0.0f, width, 0.0f, new int[]{SettingsWidgets.alpha(i, 0.0f), i, SettingsWidgets.alpha(i, 0.0f)}, (float[]) null, Shader.TileMode.CLAMP));
            canvas.drawRect(rectF.left, f3, rectF.right, f3 + ShopPage.this.px(2.0f), ShopPage.this.paint);
            ShopPage.this.paint.setShader(null);
            ShopHome.CARD.draw(ShopPage.this.ctx, canvas, new RectF(0.0f, 0.0f, width, height), px, ShopPage.this.paint);
            int width2 = (int) (rectF.width() - ShopPage.this.px(10.0f));
            if (this.nameLayout == null || this.layoutW != width2) {
                this.layoutW = width2;
                this.nameLayout = StaticLayout.Builder.obtain(this.it.name, 0, this.it.name.length(), this.namePaint, Math.max(1, width2)).setMaxLines(2).setEllipsize(TextUtils.TruncateAt.END).setAlignment(Layout.Alignment.ALIGN_CENTER).setIncludePad(ShopPage.NS).setLineSpacing(0.0f, 0.88f).build();
            }
            canvas.save();
            canvas.translate(rectF.left + ShopPage.this.px(5.0f), f3 + ((px2 - this.nameLayout.getHeight()) / 2.0f));
            this.nameLayout.draw(canvas);
            canvas.restore();
            float descent = ((f2 + (inset4 * 0.5f)) - ((this.pricePaint.descent() + this.pricePaint.ascent()) / 2.0f)) - ShopPage.this.px(2.0f);
            float textSize = this.pricePaint.getTextSize() * 0.42f;
            if (this.it.price == 0) {
                this.pricePaint.setTextAlign(Paint.Align.CENTER);
                canvas.drawText("Бесплатно", width / 2.0f, descent, this.pricePaint);
                this.pricePaint.setTextAlign(Paint.Align.LEFT);
            } else {
                String fmt = ShopPage.fmt(this.it.price);
                String fmt2 = this.it.old > this.it.price ? ShopPage.fmt(this.it.old) : null;
                if (fmt2 != null) {
                    this.oldPaint.set(this.pricePaint);
                    this.oldPaint.setShadowLayer(0.0f, 0.0f, 0.0f, 0);
                    this.oldPaint.setTextSize(this.pricePaint.getTextSize() * 0.72f);
                    this.oldPaint.setColor(-7567755);
                    f = this.oldPaint.measureText(fmt2) + ShopPage.this.px(6.0f);
                } else {
                    f = 0.0f;
                }
                float f5 = textSize * 2.0f;
                float px3 = (width / 2.0f) - ((((ShopPage.this.px(5.0f) + f5) + this.pricePaint.measureText(fmt)) + f) / 2.0f);
                if (fmt2 != null) {
                    canvas.drawText(fmt2, px3, descent, this.oldPaint);
                    float textSize2 = descent - (this.oldPaint.getTextSize() * 0.33f);
                    ShopPage.this.paint.setColor(-1748163);
                    ShopPage.this.paint.setStrokeWidth(ShopPage.this.px(1.4f));
                    px3 += f;
                    str = fmt;
                    canvas.drawLine(px3 - ShopPage.this.px(1.0f), ShopPage.this.px(2.0f) + textSize2, px3 - ShopPage.this.px(5.0f), textSize2 - ShopPage.this.px(2.0f), ShopPage.this.paint);
                    String str2 = "−" + Math.round(((this.it.old - this.it.price) * 100.0f) / this.it.old) + "%";
                    this.oldPaint.setColor(ShopPage.TAB_HOME);
                    this.oldPaint.setTextSize(ShopPage.this.sp(11.0f));
                    RectF rectF3 = new RectF((rectF.right - (this.oldPaint.measureText(str2) + ShopPage.this.px(10.0f))) - ShopPage.this.px(2.0f), rectF.top + ShopPage.this.px(2.0f), rectF.right - ShopPage.this.px(2.0f), rectF.top + ShopPage.this.px(20.0f));
                    ShopPage.this.paint.setColor(-1748163);
                    canvas.drawRoundRect(rectF3, ShopPage.this.px(4.0f), ShopPage.this.px(4.0f), ShopPage.this.paint);
                    canvas.drawText(str2, rectF3.left + ShopPage.this.px(5.0f), rectF3.centerY() - ((this.oldPaint.descent() + this.oldPaint.ascent()) / 2.0f), this.oldPaint);
                } else {
                    str = fmt;
                }
                ShopPage.drawToken(canvas, ShopPage.this.paint, px3 + textSize, descent - (this.pricePaint.getTextSize() * 0.34f), textSize);
                canvas.drawText(str, px3 + f5 + ShopPage.this.px(5.0f), descent, this.pricePaint);
            }
            if (isPressed()) {
                ShopPage.this.paint.setColor(580908896);
                canvas.drawRect(rectF, ShopPage.this.paint);
            }
        }
    }

    private final class Stage extends View {
        final Item it;

        Stage(Context context, Item item) {
            super(context);
            this.it = item;
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            ShopPage.this.fresh();
            float width = getWidth();
            float height = getHeight();
            ShopPage.this.drawItem(canvas, this.it, r2.px(26.0f), ShopPage.this.px(22.0f), width - ShopPage.this.px(26.0f), height - ShopPage.this.px(14.0f), Math.max(width, height) * 0.55f, 5.0f, true);
        }
    }

    private final class Grid extends ViewGroup {
        final int cellH;
        final int gap;
        int minCell;

        Grid(Context context) {
            super(context);
            this.minCell = 140;
            this.gap = ShopPage.this.px(10.0f);
            this.cellH = ShopPage.this.px(184.0f);
        }

        private int cols(int i) {
            int i2 = this.gap;
            return Math.max(2, (i + i2) / (this.minCell + i2));
        }

        @Override // android.view.View
        protected void onMeasure(int i, int i2) {
            int size = View.MeasureSpec.getSize(i);
            int cols = cols(size);
            int i3 = (size - (this.gap * (cols + ShopPage.TAB_HOME))) / cols;
            int childCount = getChildCount();
            for (int i4 = 0; i4 < childCount; i4++) {
                getChildAt(i4).measure(View.MeasureSpec.makeMeasureSpec(i3, 1073741824), View.MeasureSpec.makeMeasureSpec(this.cellH, 1073741824));
            }
            int i5 = ((childCount + cols) + ShopPage.TAB_HOME) / cols;
            setMeasuredDimension(size, i5 != 0 ? (this.cellH * i5) + ((i5 + ShopPage.TAB_HOME) * this.gap) : 0);
        }

        @Override // android.view.ViewGroup, android.view.View
        protected void onLayout(boolean z, int i, int i2, int i3, int i4) {
            int i5 = i3 - i;
            int cols = cols(i5);
            int i6 = (i5 - (this.gap * (cols + ShopPage.TAB_HOME))) / cols;
            for (int i7 = 0; i7 < getChildCount(); i7++) {
                int i8 = this.gap;
                int i9 = (i7 % cols) * (i6 + i8);
                int i10 = (i7 / cols) * (this.cellH + i8);
                getChildAt(i7).layout(i9, i10, i9 + i6, this.cellH + i10);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    final class CatTab extends View {
        final int count;
        final Bitmap icon;
        final int idx;
        final String label;
        private final TextPaint lp;
        private final TextPaint np;
        private float selT;

        CatTab(Context context, int i, String str, String str2, int i2) {
            super(context);
            TextPaint textPaint = new TextPaint(1);
            this.lp = textPaint;
            TextPaint textPaint2 = new TextPaint(1);
            this.np = textPaint2;
            this.idx = i;
            this.label = str.toUpperCase(Locale.ROOT);
            this.count = i2;
            this.icon = ShopHome.bmp(context, str2);
            setClickable(true);
            textPaint.setTypeface(SettingsWidgets.COND);
            textPaint.setTextSize(ShopPage.this.sp(16.0f));
            textPaint.setLetterSpacing(0.05f);
            textPaint.setShadowLayer(ShopPage.this.px(2.0f), 0.0f, ShopPage.this.px(1.0f), -1073741824);
            textPaint2.setTypeface(SettingsWidgets.COND_REG);
            textPaint2.setTextSize(ShopPage.this.sp(11.0f));
            textPaint2.setColor(-7699602);
            textPaint2.setTextAlign(Paint.Align.RIGHT);
        }

        void setSel(boolean z) {
            float f = z ? 1.0f : 0.0f;
            float f2 = this.selT;
            if (f2 == f) {
                return;
            }
            ValueAnimator ofFloat = ValueAnimator.ofFloat(f2, f);
            ofFloat.setDuration(180L);
            ofFloat.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: ru.stalker.soc.ShopPage$CatTab$$ExternalSyntheticLambda0
                @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                    ShopPage.CatTab.this.m8784lambda$setSel$0$rustalkersocShopPage$CatTab(valueAnimator);
                }
            });
            ofFloat.start();
        }

        /* renamed from: lambda$setSel$0$ru-stalker-soc-ShopPage$CatTab, reason: not valid java name */
        /* synthetic */ void m8784lambda$setSel$0$rustalkersocShopPage$CatTab(ValueAnimator valueAnimator) {
            this.selT = ((Float) valueAnimator.getAnimatedValue()).floatValue();
            invalidate();
        }

        @Override // android.view.View
        public void setPressed(boolean z) {
            super.setPressed(z);
            animate().scaleX(z ? 0.97f : 1.0f).scaleY(z ? 0.97f : 1.0f).setDuration(z ? 70L : 160L).start();
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            ShopPage.this.fresh();
            float width = getWidth();
            float height = getHeight();
            ShopPage.this.rf.set(0.0f, 0.0f, width, height);
            ShopHome.TAB.draw(ShopPage.this.ctx, canvas, ShopPage.this.rf, ShopPage.this.px(8.0f), ShopPage.this.paint);
            if (this.selT > 0.0f) {
                ShopHome.TAB_SEL.draw(ShopPage.this.ctx, canvas, new RectF(0.0f, 0.0f, width, height), ShopPage.this.px(8.0f), Math.round(this.selT * 255.0f));
            }
            float f = 0.62f * height;
            float px = ShopPage.this.px(10.0f);
            if (this.icon != null) {
                ShopPage.this.paint.setAlpha(Math.round(((this.selT * 0.45f) + 0.55f) * 255.0f));
                SocialArt.fit(canvas, this.icon, new RectF(px, (height - f) / 2.0f, px + f, (height + f) / 2.0f), ShopPage.this.paint);
                ShopPage.this.paint.setAlpha(255);
            }
            this.lp.setColor(SettingsWidgets.mix(-5660276, -3342424, this.selT));
            float descent = (height / 2.0f) - ((this.lp.descent() + this.lp.ascent()) / 2.0f);
            float px2 = px + f + ShopPage.this.px(9.0f);
            int i = this.count;
            canvas.drawText(TextUtils.ellipsize(this.label, this.lp, (width - px2) - (i > 0 ? this.np.measureText(String.valueOf(i)) + ShopPage.this.px(16.0f) : ShopPage.this.px(10.0f)), TextUtils.TruncateAt.END).toString(), px2, descent, this.lp);
            int i2 = this.count;
            if (i2 > 0) {
                canvas.drawText(String.valueOf(i2), width - ShopPage.this.px(11.0f), descent, this.np);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    final class MercTab extends View {
        private final Paint art;
        private final TextPaint badge;
        private final Bitmap face;
        private final TextPaint label;
        private float selT;
        private final TextPaint sub;

        MercTab(Context context) {
            super(context);
            TextPaint textPaint = new TextPaint(1);
            this.label = textPaint;
            TextPaint textPaint2 = new TextPaint(1);
            this.sub = textPaint2;
            TextPaint textPaint3 = new TextPaint(1);
            this.badge = textPaint3;
            this.art = new Paint(3);
            setClickable(true);
            textPaint.setTypeface(SettingsWidgets.COND);
            textPaint.setTextSize(ShopPage.this.sp(15.5f));
            textPaint.setLetterSpacing(0.1f);
            textPaint2.setTypeface(SettingsWidgets.COND_REG);
            textPaint2.setTextSize(ShopPage.this.sp(10.5f));
            textPaint3.setTypeface(SettingsWidgets.COND);
            textPaint3.setTextSize(ShopPage.this.sp(8.5f));
            textPaint3.setLetterSpacing(0.1f);
            textPaint3.setColor(-15066604);
            textPaint3.setTextAlign(Paint.Align.CENTER);
            this.face = MercPanel.portrait(context, 3);
        }

        void setSel(boolean z) {
            float f = z ? 1.0f : 0.0f;
            float f2 = this.selT;
            if (f2 == f) {
                return;
            }
            ValueAnimator ofFloat = ValueAnimator.ofFloat(f2, f);
            ofFloat.setDuration(180L);
            ofFloat.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: ru.stalker.soc.ShopPage$MercTab$$ExternalSyntheticLambda0
                @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                    ShopPage.MercTab.this.m8785lambda$setSel$0$rustalkersocShopPage$MercTab(valueAnimator);
                }
            });
            ofFloat.start();
        }

        /* renamed from: lambda$setSel$0$ru-stalker-soc-ShopPage$MercTab, reason: not valid java name */
        /* synthetic */ void m8785lambda$setSel$0$rustalkersocShopPage$MercTab(ValueAnimator valueAnimator) {
            this.selT = ((Float) valueAnimator.getAnimatedValue()).floatValue();
            invalidate();
        }

        @Override // android.view.View
        public void setPressed(boolean z) {
            super.setPressed(z);
            animate().scaleX(z ? 0.97f : 1.0f).scaleY(z ? 0.97f : 1.0f).setDuration(z ? 70L : 160L).start();
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float f;
            float f2;
            float f3;
            float f4;
            float f5;
            float f6;
            ShopPage.this.fresh();
            float width = getWidth();
            float height = getHeight();
            float px = ShopPage.this.px(6.0f);
            float px2 = ShopPage.this.px(9.0f);
            float sin = (((float) Math.sin(ShopPage.this.phase * 3.141592653589793d * 4.0d)) * 0.5f) + 0.5f;
            ShopPage.this.rf.set(px, ShopPage.this.px(3.0f), width - px, height - ShopPage.this.px(3.0f));
            ShopPage.this.paint.setShader(new LinearGradient(ShopPage.this.rf.left, 0.0f, ShopPage.this.rf.right, 0.0f, new int[]{SettingsWidgets.mix(-12971509, -10872306, this.selT), -15069943, -15791352}, (float[]) null, Shader.TileMode.CLAMP));
            canvas.drawRoundRect(ShopPage.this.rf, px2, px2, ShopPage.this.paint);
            ShopPage.this.paint.setShader(new RadialGradient(ShopPage.this.px(28.0f) + ShopPage.this.rf.left, ShopPage.this.rf.centerY(), height * 1.2f, new int[]{SettingsWidgets.alpha(-2076630, (0.14f * sin) + 0.18f + (this.selT * 0.1f)), 0}, (float[]) null, Shader.TileMode.CLAMP));
            canvas.drawRoundRect(ShopPage.this.rf, px2, px2, ShopPage.this.paint);
            ShopPage.this.paint.setShader(null);
            float px3 = height - ShopPage.this.px(18.0f);
            float px4 = ShopPage.this.rf.left + ShopPage.this.px(7.0f);
            float f7 = (height - px3) / 2.0f;
            if (this.face != null) {
                canvas.save();
                ShopPage.this.clip.reset();
                float f8 = px4 + px3;
                f3 = 0.5f;
                float f9 = f7 + px3;
                RectF rectF = new RectF(px4, f7, f8, f9);
                f4 = 2.0f;
                f5 = 0.45f;
                f6 = 0.55f;
                ShopPage.this.clip.addRoundRect(rectF, ShopPage.this.px(7.0f), ShopPage.this.px(7.0f), Path.Direction.CW);
                canvas.clipPath(ShopPage.this.clip);
                float width2 = this.face.getWidth();
                float f10 = 0.62f * width2;
                float f11 = (width2 - f10) / 2.0f;
                float height2 = this.face.getHeight() * 0.04f;
                f = px3;
                f2 = height;
                canvas.drawBitmap(this.face, new Rect(Math.round(f11), Math.round(height2), Math.round(f11 + f10), Math.round(height2 + f10)), rectF, this.art);
                canvas.restore();
                ShopPage.this.paint.setStyle(Paint.Style.STROKE);
                ShopPage.this.paint.setStrokeWidth(ShopPage.this.px(1.3f));
                ShopPage.this.paint.setColor(SettingsWidgets.alpha(-6753704, (this.selT * 0.45f) + 0.55f));
                canvas.drawRoundRect(new RectF(px4, f7, f8, f9), ShopPage.this.px(7.0f), ShopPage.this.px(7.0f), ShopPage.this.paint);
                ShopPage.this.paint.setStyle(Paint.Style.FILL);
            } else {
                f = px3;
                f2 = height;
                f3 = 0.5f;
                f4 = 2.0f;
                f5 = 0.45f;
                f6 = 0.55f;
            }
            float px5 = px4 + f + ShopPage.this.px(10.0f);
            this.label.setColor(SettingsWidgets.mix(-1386816, -1252408, this.selT));
            float f12 = f2 / f4;
            canvas.drawText("НАЁМНИКИ", px5, f12 - ShopPage.this.px(1.0f), this.label);
            this.sub.setColor(SettingsWidgets.mix(-4158864, -6753704, this.selT));
            canvas.drawText("отряд за жетоны", px5, f12 + ShopPage.this.px(13.0f), this.sub);
            float measureText = this.badge.measureText("НОВОЕ") + ShopPage.this.px(10.0f);
            float px6 = ShopPage.this.px(13.0f);
            float f13 = (f7 + f) - (px6 * f6);
            float f14 = px4 + (f / f4);
            float f15 = measureText / f4;
            RectF rectF2 = new RectF(f14 - f15, f13, f14 + f15, f13 + px6);
            ShopPage.this.paint.setColor(SettingsWidgets.alpha(-6753704, (0.15f * sin) + 0.85f));
            float f16 = px6 / f4;
            canvas.drawRoundRect(rectF2, f16, f16, ShopPage.this.paint);
            canvas.drawText("НОВОЕ", rectF2.centerX(), rectF2.centerY() - ((this.badge.descent() + this.badge.ascent()) / f4), this.badge);
            ShopPage.this.paint.setStyle(Paint.Style.STROKE);
            ShopPage.this.paint.setStrokeWidth(ShopPage.this.px(this.selT + 1.0f));
            Paint paint = ShopPage.this.paint;
            float f17 = this.selT;
            paint.setColor(SettingsWidgets.alpha(f17 > 0.0f ? -6753704 : -5225430, (Math.max(f17, sin * 0.4f) * f3) + f5));
            canvas.drawRoundRect(ShopPage.this.rf, px2, px2, ShopPage.this.paint);
            ShopPage.this.paint.setStyle(Paint.Style.FILL);
        }
    }

    private final class GiftBanner extends View {
        GiftBanner(Context context) {
            super(context);
            setClickable(true);
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            ShopPage.this.fresh();
            float width = getWidth();
            float height = getHeight();
            float px = ShopPage.this.px(10.0f);
            ShopPage.this.rf.set(0.0f, 0.0f, width, height);
            ShopPage.this.paint.setStyle(Paint.Style.FILL);
            ShopPage.this.paint.setShader(new LinearGradient(0.0f, 0.0f, width, 0.0f, new int[]{-12966896, -14674424, -15593976}, (float[]) null, Shader.TileMode.CLAMP));
            canvas.drawRoundRect(ShopPage.this.rf, px, px, ShopPage.this.paint);
            float sin = (((float) Math.sin(ShopPage.this.phase * 3.141592653589793d * 2.0d)) * 0.5f) + 0.5f;
            float f = height * 0.7f;
            float f2 = height / 2.0f;
            float f3 = height * 1.3f;
            ShopPage.this.paint.setShader(new RadialGradient(f, f2, f3, new int[]{SettingsWidgets.alpha(-2065872, (0.15f * sin) + 0.25f), 14711344}, (float[]) null, Shader.TileMode.CLAMP));
            canvas.drawRoundRect(ShopPage.this.rf, px, px, ShopPage.this.paint);
            ShopPage.this.paint.setShader(null);
            float f4 = height * 0.2f;
            ShopPage.this.paint.setColor(-2065872);
            float f5 = f2 + f4;
            ShopPage.this.rf.set(f - f4, f2 - (f4 * 0.3f), f + f4, f5);
            canvas.drawRoundRect(ShopPage.this.rf, ShopPage.this.px(2.0f), ShopPage.this.px(2.0f), ShopPage.this.paint);
            ShopPage.this.paint.setColor(-1007536);
            float f6 = 1.15f * f4;
            float f7 = f - f6;
            float f8 = f4 * 0.75f;
            float f9 = f2 - f8;
            ShopPage.this.rf.set(f7, f9, f6 + f, f2 - (0.25f * f4));
            canvas.drawRoundRect(ShopPage.this.rf, ShopPage.this.px(2.0f), ShopPage.this.px(2.0f), ShopPage.this.paint);
            ShopPage.this.paint.setColor(-8054);
            float f10 = 0.16f * f4;
            canvas.drawRect(f - f10, f9, f10 + f, f5, ShopPage.this.paint);
            ShopPage.this.paint.setStyle(Paint.Style.STROKE);
            ShopPage.this.paint.setStrokeWidth(ShopPage.this.px(2.0f));
            float f11 = f2 - (1.35f * f4);
            float f12 = f2 - (f4 * 0.65f);
            canvas.drawArc(new RectF(f - f8, f11, f, f12), 180.0f, 230.0f, ShopPage.NS, ShopPage.this.paint);
            canvas.drawArc(new RectF(f, f11, f + f8, f12), -50.0f, 230.0f, ShopPage.NS, ShopPage.this.paint);
            ShopPage.this.paint.setStyle(Paint.Style.FILL);
            TextPaint textPaint = new TextPaint(1);
            textPaint.setTypeface(SettingsWidgets.COND);
            textPaint.setTextSize(ShopPage.this.px(11.0f));
            textPaint.setLetterSpacing(0.14f);
            textPaint.setColor(-2056112);
            canvas.drawText("ПОДАРОК ДЛЯ СТАЛКЕРА", f3, 0.4f * height, textPaint);
            textPaint.setLetterSpacing(0.0f);
            textPaint.setTextSize(ShopPage.this.px(18.0f));
            textPaint.setColor(-1252408);
            TextPaint textPaint2 = new TextPaint(1);
            textPaint2.setTypeface(SettingsWidgets.COND);
            textPaint2.setTextSize(ShopPage.this.px(13.5f));
            float measureText = textPaint2.measureText("Отменить") + ShopPage.this.px(22.0f);
            canvas.drawText(TextUtils.ellipsize(ShopPage.this.giftNick == null ? "" : ShopPage.this.giftNick, textPaint, ((width - f3) - measureText) - ShopPage.this.px(20.0f), TextUtils.TruncateAt.END).toString(), f3, 0.8f * height, textPaint);
            ShopPage.this.rf.set((width - ShopPage.this.px(8.0f)) - measureText, f2 - ShopPage.this.px(14.0f), width - ShopPage.this.px(8.0f), f2 + ShopPage.this.px(14.0f));
            ShopPage.this.paint.setStyle(Paint.Style.STROKE);
            ShopPage.this.paint.setStrokeWidth(ShopPage.this.px(1.0f));
            ShopPage.this.paint.setColor(-9809872);
            canvas.drawRoundRect(ShopPage.this.rf, ShopPage.this.px(14.0f), ShopPage.this.px(14.0f), ShopPage.this.paint);
            ShopPage.this.paint.setStyle(Paint.Style.FILL);
            textPaint2.setColor(-2570072);
            textPaint2.setTextAlign(Paint.Align.CENTER);
            canvas.drawText("Отменить", ShopPage.this.rf.centerX(), ShopPage.this.rf.centerY() - ((textPaint2.descent() + textPaint2.ascent()) / 2.0f), textPaint2);
            ShopPage.this.paint.setStyle(Paint.Style.STROKE);
            ShopPage.this.paint.setStrokeWidth(ShopPage.this.px(1.0f));
            ShopPage.this.paint.setColor(SettingsWidgets.alpha(-2065872, (sin * 0.3f) + 0.55f));
            ShopPage.this.rf.set(ShopPage.this.px(0.5f), ShopPage.this.px(0.5f), width - ShopPage.this.px(0.5f), height - ShopPage.this.px(0.5f));
            canvas.drawRoundRect(ShopPage.this.rf, px, px, ShopPage.this.paint);
            ShopPage.this.paint.setStyle(Paint.Style.FILL);
            if (isShown()) {
                postInvalidateDelayed(50L);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    final class BalanceChip extends View {
        private long shown;
        private final TextPaint tp;

        BalanceChip(Context context) {
            super(context);
            this.shown = -1L;
            TextPaint textPaint = new TextPaint(1);
            this.tp = textPaint;
            setClickable(true);
            textPaint.setTypeface(SettingsWidgets.COND);
            textPaint.setTextSize(ShopPage.this.sp(19.0f));
            textPaint.setColor(-792634);
            textPaint.setTextAlign(Paint.Align.CENTER);
            textPaint.setShadowLayer(ShopPage.this.px(2.0f), 0.0f, ShopPage.this.px(1.0f), -1073741824);
        }

        void set(long j) {
            this.shown = j;
            requestLayout();
            invalidate();
            if (ShopPage.this.mercPanel != null) {
                ShopPage.this.mercPanel.balanceUpdated();
            }
        }

        void animateTo(final long j, final long j2) {
            ValueAnimator ofFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
            ofFloat.setDuration(700L);
            ofFloat.setInterpolator(new DecelerateInterpolator());
            ofFloat.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: ru.stalker.soc.ShopPage$BalanceChip$$ExternalSyntheticLambda0
                @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                    ShopPage.BalanceChip.this.m8782lambda$animateTo$0$rustalkersocShopPage$BalanceChip(j, j2, valueAnimator);
                }
            });
            ofFloat.start();
            animate().scaleX(1.08f).scaleY(1.08f).setDuration(120L).withEndAction(new Runnable() { // from class: ru.stalker.soc.ShopPage$BalanceChip$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    ShopPage.BalanceChip.this.m8783lambda$animateTo$1$rustalkersocShopPage$BalanceChip();
                }
            }).start();
            if (ShopPage.this.mercPanel != null) {
                ShopPage.this.mercPanel.balanceUpdated();
            }
        }

        /* renamed from: lambda$animateTo$0$ru-stalker-soc-ShopPage$BalanceChip, reason: not valid java name */
        /* synthetic */ void m8782lambda$animateTo$0$rustalkersocShopPage$BalanceChip(long j, long j2, ValueAnimator valueAnimator) {
            this.shown = Math.round(j + ((j2 - j) * ((Float) valueAnimator.getAnimatedValue()).floatValue()));
            invalidate();
        }

        /* renamed from: lambda$animateTo$1$ru-stalker-soc-ShopPage$BalanceChip, reason: not valid java name */
        /* synthetic */ void m8783lambda$animateTo$1$rustalkersocShopPage$BalanceChip() {
            animate().scaleX(1.0f).scaleY(1.0f).setDuration(220L).start();
        }

        private String label() {
            long j = this.shown;
            return j < 0 ? "Пополнить" : ShopPage.fmt(j);
        }

        @Override // android.view.View
        protected void onMeasure(int i, int i2) {
            int size = View.MeasureSpec.getSize(i2);
            float f = size * 0.2f;
            float inset = ShopHome.BALANCE.inset(ShopPage.this.ctx, f, 1) + ShopHome.BALANCE.inset(ShopPage.this.ctx, f, 3);
            TextPaint textPaint = this.tp;
            long j = this.shown;
            setMeasuredDimension(Math.round(inset + textPaint.measureText(j < 0 ? "Пополнить" : ShopPage.fmt(Math.max(j, 99999L))) + ShopPage.this.px(16.0f)), size);
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            ShopPage.this.fresh();
            float width = getWidth();
            float height = getHeight();
            float f = height * 0.2f;
            ShopPage.this.rf.set(0.0f, 0.0f, width, height);
            ShopHome.BALANCE.draw(ShopPage.this.ctx, canvas, ShopPage.this.rf, f, ShopPage.this.paint);
            canvas.drawText(label(), ((ShopHome.BALANCE.inset(ShopPage.this.ctx, f, 1) + width) - ShopHome.BALANCE.inset(ShopPage.this.ctx, f, 3)) / 2.0f, (height / 2.0f) - ((this.tp.descent() + this.tp.ascent()) / 2.0f), this.tp);
            if (isPressed()) {
                ShopPage.this.paint.setColor(648017760);
                canvas.drawRect(ShopPage.this.rf, ShopPage.this.paint);
            }
        }

        @Override // android.view.View
        public void setPressed(boolean z) {
            super.setPressed(z);
            invalidate();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    final class Stats extends View {
        float grow;
        private final TextPaint lp;
        private final int rowH;
        final List<Row> rows;
        private final TextPaint vp;

        Stats(Context context, List<Row> list) {
            super(context);
            TextPaint textPaint = new TextPaint(1);
            this.lp = textPaint;
            TextPaint textPaint2 = new TextPaint(1);
            this.vp = textPaint2;
            this.rowH = ShopPage.this.px(23.0f);
            this.rows = list;
            textPaint.setTypeface(SettingsWidgets.COND_REG);
            textPaint.setTextSize(ShopPage.this.sp(13.0f));
            textPaint.setColor(-5856626);
            textPaint2.setTypeface(SettingsWidgets.COND);
            textPaint2.setTextSize(ShopPage.this.sp(13.0f));
            textPaint2.setColor(-1252408);
            textPaint2.setTextAlign(Paint.Align.RIGHT);
            ValueAnimator ofFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
            ofFloat.setStartDelay(160L);
            ofFloat.setDuration(520L);
            ofFloat.setInterpolator(new DecelerateInterpolator(1.8f));
            ofFloat.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: ru.stalker.soc.ShopPage$Stats$$ExternalSyntheticLambda0
                @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                    ShopPage.Stats.this.m8786lambda$new$0$rustalkersocShopPage$Stats(valueAnimator);
                }
            });
            ofFloat.start();
        }

        /* renamed from: lambda$new$0$ru-stalker-soc-ShopPage$Stats, reason: not valid java name */
        /* synthetic */ void m8786lambda$new$0$rustalkersocShopPage$Stats(ValueAnimator valueAnimator) {
            this.grow = ((Float) valueAnimator.getAnimatedValue()).floatValue();
            invalidate();
        }

        @Override // android.view.View
        protected void onMeasure(int i, int i2) {
            setMeasuredDimension(View.MeasureSpec.getSize(i), this.rows.size() * this.rowH);
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float f;
            float f2;
            float f3;
            ShopPage.this.fresh();
            float width = getWidth();
            float px = ShopPage.this.px(112.0f);
            float f4 = width - px;
            float px2 = f4 - ShopPage.this.px(78.0f);
            float px3 = ShopPage.this.px(6.0f);
            int i = 0;
            while (i < this.rows.size()) {
                Row row = this.rows.get(i);
                float f5 = (i * r4) + (this.rowH / 2.0f);
                float descent = f5 - ((this.lp.descent() + this.lp.ascent()) / 2.0f);
                canvas.drawText(row.label, 0.0f, descent, this.lp);
                if (row.frac < 0.0f) {
                    TextPaint textPaint = new TextPaint(this.vp);
                    textPaint.setTextAlign(Paint.Align.LEFT);
                    canvas.drawText(TextUtils.ellipsize(row.value, textPaint, f4, TextUtils.TruncateAt.END).toString(), px, descent, textPaint);
                    f2 = f4;
                    f3 = px2;
                    f = px3;
                } else {
                    float f6 = px3 / 2.0f;
                    float f7 = f5 - f6;
                    float f8 = f5 + f6;
                    ShopPage.this.rf.set(px, f7, px + px2, f8);
                    ShopPage.this.paint.setColor(-14935275);
                    canvas.drawRoundRect(ShopPage.this.rf, f6, f6, ShopPage.this.paint);
                    float max = Math.max(px3, row.frac * px2 * this.grow) + px;
                    ShopPage.this.rf.set(px, f7, max, f8);
                    f = px3;
                    f2 = f4;
                    f3 = px2;
                    ShopPage.this.paint.setShader(new LinearGradient(px, 0.0f, max, 0.0f, SettingsWidgets.alpha(row.color, 0.55f), row.color, Shader.TileMode.CLAMP));
                    canvas.drawRoundRect(ShopPage.this.rf, f6, f6, ShopPage.this.paint);
                    ShopPage.this.paint.setShader(null);
                    this.vp.setColor(row.color == -8789968 ? -1252408 : row.color);
                    canvas.drawText(row.value, width, descent, this.vp);
                }
                i++;
                px2 = f3;
                px3 = f;
                f4 = f2;
            }
        }
    }

    private final class PackTile extends View {
        private final Bitmap art;
        private final TextPaint big;
        final int bonus;
        private final TextPaint btn;
        final int extra;
        final int idx;
        private final TextPaint rib;
        final int rub;
        private final TextPaint small;
        final int tok;

        PackTile(Context context, int[] iArr, int i) {
            super(context);
            String str;
            TextPaint textPaint = new TextPaint(1);
            this.big = textPaint;
            TextPaint textPaint2 = new TextPaint(1);
            this.small = textPaint2;
            TextPaint textPaint3 = new TextPaint(1);
            this.btn = textPaint3;
            TextPaint textPaint4 = new TextPaint(1);
            this.rib = textPaint4;
            int i2 = 0;
            this.rub = iArr == null ? 0 : iArr[0];
            this.tok = iArr == null ? 0 : iArr[1];
            this.bonus = iArr == null ? 0 : iArr[2];
            if (iArr != null && iArr.length >= 4) {
                i2 = iArr[3];
            }
            this.extra = i2;
            this.idx = i;
            if (i < 0) {
                str = "sh_coin";
            } else {
                str = "sh_pack" + Math.min(4, i + 1);
            }
            this.art = ShopHome.bmp(context, str);
            setClickable(true);
            textPaint.setTypeface(SettingsWidgets.COND);
            textPaint.setTextSize(ShopPage.this.sp(25.0f));
            textPaint.setColor(-792634);
            textPaint.setTextAlign(Paint.Align.CENTER);
            textPaint.setShadowLayer(ShopPage.this.px(3.0f), 0.0f, ShopPage.this.px(1.0f), -16777216);
            textPaint2.setTypeface(SettingsWidgets.COND_REG);
            textPaint2.setTextSize(ShopPage.this.sp(12.0f));
            textPaint2.setColor(-5726330);
            textPaint2.setTextAlign(Paint.Align.CENTER);
            textPaint3.setTypeface(SettingsWidgets.COND);
            textPaint3.setTextSize(ShopPage.this.sp(16.0f));
            textPaint3.setColor(-15330806);
            textPaint3.setLetterSpacing(0.04f);
            textPaint3.setTextAlign(Paint.Align.CENTER);
            textPaint4.setTypeface(SettingsWidgets.COND);
            textPaint4.setTextSize(ShopPage.this.sp(11.5f));
            textPaint4.setColor(-2844);
            textPaint4.setTextAlign(Paint.Align.CENTER);
        }

        @Override // android.view.View
        public void setPressed(boolean z) {
            super.setPressed(z);
            animate().scaleX(z ? 0.96f : 1.0f).scaleY(z ? 0.96f : 1.0f).setDuration(z ? 70L : 160L).start();
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            String str;
            Canvas canvas2 = canvas;
            ShopPage.this.fresh();
            float width = getWidth();
            float height = getHeight();
            float px = ShopPage.this.px(10.0f);
            boolean z = this.idx == 2;
            float inset = ShopHome.CARD.inset(ShopPage.this.ctx, px, 1) * 0.55f;
            ShopPage.this.rf.set(inset, inset, width - inset, height - inset);
            ShopPage.this.paint.setShader(new LinearGradient(0.0f, 0.0f, 0.0f, height, z ? -14799342 : -14540774, -15724789, Shader.TileMode.CLAMP));
            canvas2.drawRect(ShopPage.this.rf, ShopPage.this.paint);
            float f = width / 2.0f;
            ShopPage.this.paint.setShader(new RadialGradient(f, height * 0.3f, width * 0.75f, z ? 1436546912 : 815789920, 0, Shader.TileMode.CLAMP));
            canvas2.drawRect(ShopPage.this.rf, ShopPage.this.paint);
            ShopPage.this.paint.setShader(null);
            ShopHome.CARD.draw(ShopPage.this.ctx, canvas2, new RectF(0.0f, 0.0f, width, height), px, 255);
            float min = Math.min(0.62f * width, 0.36f * height);
            float px2 = ShopPage.this.px(12.0f);
            ShopPage.this.paint.setColor(ShopPage.TAB_HOME);
            Bitmap bitmap = this.art;
            if (bitmap != null) {
                float f2 = min / 2.0f;
                SocialArt.fit(canvas2, bitmap, new RectF(f - f2, px2, f2 + f, px2 + min), ShopPage.this.paint);
            }
            float px3 = px2 + min + ShopPage.this.px(30.0f);
            if (this.idx < 0) {
                float f3 = f + (0.32f * min);
                float f4 = px2 + (0.18f * min);
                float f5 = min * 0.17f;
                ShopPage.this.paint.setColor(-15395825);
                canvas2.drawCircle(f3, f4, f5, ShopPage.this.paint);
                ShopPage.this.paint.setColor(-6293664);
                ShopPage.this.paint.setStrokeWidth(ShopPage.this.px(2.2f));
                float f6 = f5 * 0.5f;
                canvas.drawLine(f3 - f6, f4, f3 + f6, f4, ShopPage.this.paint);
                canvas.drawLine(f3, f4 - f6, f3, f4 + f6, ShopPage.this.paint);
                canvas2 = canvas;
                canvas2.drawText("Своя", f, px3, this.big);
                canvas2.drawText("любая сумма", f, px3 + ShopPage.this.px(17.0f), this.small);
            } else {
                canvas2.drawText(ShopPage.fmt(this.tok), f, px3, this.big);
                canvas2.drawText(ShopPage.plural(this.tok, "жетон", "жетона", "жетонов"), f, px3 + ShopPage.this.px(17.0f), this.small);
            }
            RectF rectF = new RectF(ShopPage.this.px(8.0f), height - ShopPage.this.px(52.0f), width - ShopPage.this.px(8.0f), height - ShopPage.this.px(8.0f));
            ShopHome.BUY.draw(ShopPage.this.ctx, canvas2, rectF, ShopPage.this.px(10.0f), 255);
            if (this.idx < 0) {
                str = "ВВЕСТИ";
            } else {
                str = ShopPage.fmt(this.rub) + " ₽";
            }
            canvas2.drawText(str, rectF.centerX(), rectF.centerY() - ((this.btn.descent() + this.btn.ascent()) / 2.0f), this.btn);
            int i = this.bonus;
            if (i > 0 && i != this.extra) {
                String str2 = "+" + i + "%";
                RectF rectF2 = new RectF((width - (this.rib.measureText(str2) + ShopPage.this.px(16.0f))) - ShopPage.this.px(6.0f), ShopPage.this.px(6.0f), width - ShopPage.this.px(6.0f), ShopPage.this.px(6.0f) + ShopPage.this.px(22.0f));
                ShopHome.BADGE.draw(ShopPage.this.ctx, canvas2, rectF2, ShopPage.this.px(5.0f), 255);
                canvas2.drawText(str2, rectF2.centerX(), rectF2.centerY() - ((this.rib.descent() + this.rib.ascent()) / 2.0f), this.rib);
            }
            int i2 = this.extra;
            if (i2 <= 0) {
                if (z) {
                    TextPaint textPaint = new TextPaint(this.rib);
                    textPaint.setColor(-15330806);
                    RectF rectF3 = new RectF(ShopPage.this.px(6.0f), ShopPage.this.px(6.0f), ShopPage.this.px(6.0f) + textPaint.measureText("ВЫГОДНО") + ShopPage.this.px(14.0f), ShopPage.this.px(6.0f) + ShopPage.this.px(20.0f));
                    ShopPage.this.paint.setColor(-6501526);
                    canvas2.drawRoundRect(rectF3, ShopPage.this.px(3.0f), ShopPage.this.px(3.0f), ShopPage.this.paint);
                    canvas2.drawText("ВЫГОДНО", rectF3.centerX(), rectF3.centerY() - ((textPaint.descent() + textPaint.ascent()) / 2.0f), textPaint);
                    return;
                }
                return;
            }
            String str3 = "АКЦИЯ +" + i2 + "%";
            TextPaint textPaint2 = new TextPaint(this.rib);
            textPaint2.setColor(ShopPage.TAB_HOME);
            RectF rectF4 = new RectF(ShopPage.this.px(6.0f), ShopPage.this.px(6.0f), ShopPage.this.px(6.0f) + textPaint2.measureText(str3) + ShopPage.this.px(14.0f), ShopPage.this.px(6.0f) + ShopPage.this.px(20.0f));
            ShopPage.this.paint.setColor(-1748163);
            canvas2.drawRoundRect(rectF4, ShopPage.this.px(3.0f), ShopPage.this.px(3.0f), ShopPage.this.paint);
            canvas2.drawText(str3, rectF4.centerX(), rectF4.centerY() - ((textPaint2.descent() + textPaint2.ascent()) / 2.0f), textPaint2);
        }
    }

    private final class DetailBg extends Drawable {
        final int color;

        @Override // android.graphics.drawable.Drawable
        public int getOpacity() {
            return ShopPage.TAB_SERVICES;
        }

        @Override // android.graphics.drawable.Drawable
        public void setAlpha(int i) {
        }

        @Override // android.graphics.drawable.Drawable
        public void setColorFilter(ColorFilter colorFilter) {
        }

        DetailBg(int i) {
            this.color = i;
        }

        @Override // android.graphics.drawable.Drawable
        public void draw(Canvas canvas) {
            Rect bounds = getBounds();
            Paint paint = new Paint(3);
            paint.setShader(new LinearGradient(0.0f, bounds.top, 0.0f, bounds.bottom, -65596145, -66451193, Shader.TileMode.CLAMP));
            canvas.drawRect(bounds, paint);
            paint.setShader(new LinearGradient(0.0f, bounds.top, 0.0f, bounds.bottom, new int[]{SettingsWidgets.alpha(-8656596, 0.0f), SettingsWidgets.alpha(-8656596, 0.8f), SettingsWidgets.alpha(-8656596, 0.0f)}, (float[]) null, Shader.TileMode.CLAMP));
            canvas.drawRect(bounds.left, bounds.top, bounds.left + ShopPage.this.px(2.0f), bounds.bottom, paint);
            paint.setShader(null);
            ShopHome.CARD.draw(ShopPage.this.ctx, canvas, new RectF(bounds), ShopPage.this.px(12.0f), paint);
        }
    }

    static void drawToken(Canvas canvas, Paint paint, float f, float f2, float f3) {
        if (coinArt != null) {
            Paint.Style style = paint.getStyle();
            paint.setStyle(Paint.Style.FILL);
            float f4 = f3 * 1.12f;
            canvas.drawBitmap(coinArt, (Rect) null, new RectF(f - f4, f2 - f4, f + f4, f2 + f4), paint);
            paint.setStyle(style);
            return;
        }
        Paint.Style style2 = paint.getStyle();
        paint.setStyle(Paint.Style.FILL);
        paint.setShader(new LinearGradient(f, f2 - f3, f, f2 + f3, -5374094, -11029994, Shader.TileMode.CLAMP));
        canvas.drawCircle(f, f2, f3, paint);
        paint.setShader(null);
        paint.setStyle(Paint.Style.STROKE);
        paint.setStrokeWidth(0.1f * f3);
        paint.setColor(-12285422);
        canvas.drawCircle(f, f2, 0.82f * f3, paint);
        paint.setStyle(Paint.Style.FILL);
        paint.setColor(-14464504);
        float f5 = 0.6f * f3;
        RectF rectF = new RectF(f - f5, f2 - f5, f + f5, f5 + f2);
        for (int i = 0; i < 3; i++) {
            canvas.drawArc(rectF, (i * 120) - 180, 60.0f, true, paint);
        }
        paint.setColor(-7935936);
        canvas.drawCircle(f, f2, 0.21f * f3, paint);
        paint.setColor(-14464504);
        canvas.drawCircle(f, f2, f3 * 0.12f, paint);
        paint.setStyle(style2);
    }

    static final class TokenDrawable extends Drawable {
        private final Paint p = new Paint(1);

        @Override // android.graphics.drawable.Drawable
        public int getOpacity() {
            return ShopPage.TAB_SERVICES;
        }

        @Override // android.graphics.drawable.Drawable
        public void setColorFilter(ColorFilter colorFilter) {
        }

        TokenDrawable() {
        }

        @Override // android.graphics.drawable.Drawable
        public void draw(Canvas canvas) {
            Rect bounds = getBounds();
            ShopPage.drawToken(canvas, this.p, bounds.exactCenterX(), bounds.exactCenterY(), Math.min(bounds.width(), bounds.height()) / 2.0f);
        }

        @Override // android.graphics.drawable.Drawable
        public void setAlpha(int i) {
            this.p.setAlpha(i);
        }
    }

    private static final class CheckDrawable extends Drawable {
        private final Paint p;

        @Override // android.graphics.drawable.Drawable
        public int getOpacity() {
            return ShopPage.TAB_SERVICES;
        }

        @Override // android.graphics.drawable.Drawable
        public void setAlpha(int i) {
        }

        @Override // android.graphics.drawable.Drawable
        public void setColorFilter(ColorFilter colorFilter) {
        }

        private CheckDrawable() {
            this.p = new Paint(1);
        }

        @Override // android.graphics.drawable.Drawable
        public void draw(Canvas canvas) {
            Rect bounds = getBounds();
            float min = Math.min(bounds.width(), bounds.height()) / 2.0f;
            float exactCenterX = bounds.exactCenterX();
            float exactCenterY = bounds.exactCenterY();
            this.p.setStyle(Paint.Style.FILL);
            this.p.setColor(-9453750);
            canvas.drawCircle(exactCenterX, exactCenterY, min, this.p);
            this.p.setStyle(Paint.Style.STROKE);
            this.p.setStrokeWidth(0.22f * min);
            this.p.setStrokeCap(Paint.Cap.ROUND);
            this.p.setStrokeJoin(Paint.Join.ROUND);
            this.p.setColor(-15720438);
            Path path = new Path();
            path.moveTo(exactCenterX - (0.45f * min), (0.02f * min) + exactCenterY);
            path.lineTo(exactCenterX - (0.12f * min), (0.34f * min) + exactCenterY);
            path.lineTo(exactCenterX + (0.48f * min), exactCenterY - (min * 0.3f));
            canvas.drawPath(path, this.p);
        }
    }

    static final class CenteredImageSpan extends ImageSpan {
        CenteredImageSpan(Drawable drawable) {
            super(drawable);
        }

        @Override // android.text.style.DynamicDrawableSpan, android.text.style.ReplacementSpan
        public void draw(Canvas canvas, CharSequence charSequence, int i, int i2, float f, int i3, int i4, int i5, Paint paint) {
            Drawable drawable = getDrawable();
            Paint.FontMetricsInt fontMetricsInt = paint.getFontMetricsInt();
            int height = (i4 + ((fontMetricsInt.descent + fontMetricsInt.ascent) / 2)) - (drawable.getBounds().height() / 2);
            canvas.save();
            canvas.translate(f, height);
            drawable.draw(canvas);
            canvas.restore();
        }
    }

    static int iconCell(Bitmap bitmap, int i, int i2) {
        int i3 = 1;
        while (i > 0 && i2 > 0 && i * 50 * i3 * 2 <= bitmap.getWidth() && i2 * 50 * i3 * 2 <= bitmap.getHeight()) {
            i3 *= 2;
        }
        return i3 * 50;
    }

    static Bitmap readDds(byte[] bArr) throws IOException {
        return readDds(bArr, 16777216L);
    }

    static Bitmap readDds(byte[] bArr, long j) throws IOException {
        int i;
        int i2;
        int i3;
        int i4;
        int i5;
        int[] iArr;
        String str;
        int i6;
        int i7 = 128;
        if (bArr.length < 128 || bArr[0] != 68 || bArr[1] != 68 || bArr[2] != 83) {
            throw new IOException("не DDS");
        }
        int le32 = le32(bArr, 12);
        int i8 = 16;
        int le322 = le32(bArr, 16);
        int le323 = le32(bArr, 80);
        String str2 = new String(bArr, 84, 4, "US-ASCII");
        if (str2.equals("DX10")) {
            int le324 = le32(bArr, 128);
            if (le324 == 71 || le324 == 72) {
                str2 = "DXT1";
            } else if (le324 == 74 || le324 == 75) {
                str2 = "DXT3";
            } else {
                str2 = (le324 == 77 || le324 == 78) ? "DXT5" : "?";
            }
            i7 = 148;
        }
        if (le322 <= 0 || le32 <= 0 || le322 > 8192 || le32 > 8192) {
            throw new IOException("размер " + le322 + "x" + le32);
        }
        int i9 = 1;
        while (true) {
            i = le322 / i9;
            i2 = i8;
            i3 = i9;
            i4 = le32 / i3;
            i5 = i7;
            if (i * i4 <= j) {
                break;
            }
            i9 = i3 * 2;
            i8 = i2;
            i7 = i5;
        }
        int[] iArr2 = new int[i * i4];
        if ((le323 & 4) != 0) {
            if (str2.equals("DXT1")) {
                str = "обрезан";
                i6 = 1;
            } else if (str2.equals("DXT3")) {
                str = "обрезан";
                i6 = 3;
            } else if (str2.equals("DXT5")) {
                i6 = CAT_NADE;
                str = "обрезан";
            } else {
                str = "обрезан";
                i6 = 0;
            }
            if (i6 == 0) {
                throw new IOException("формат ".concat(str2));
            }
            if (i5 + (((le322 + 3) / 4) * ((le32 + 3) / 4) * (i6 == 1 ? CAT_GEAR : i2)) > bArr.length) {
                throw new IOException(str);
            }
            dxt(bArr, i5, le322, le32, iArr2, i6, i3);
            iArr = iArr2;
        } else {
            int le325 = le32(bArr, 88);
            int le326 = le32(bArr, 92);
            int le327 = le32(bArr, 96);
            int le328 = le32(bArr, 100);
            int le329 = le32(bArr, 104);
            int i10 = le325 / CAT_GEAR;
            if (i10 != 3 && i10 != 4) {
                throw new IOException("бит " + le325);
            }
            iArr = iArr2;
            int i11 = i5;
            if (i5 + (i10 * le32 * le322) > bArr.length) {
                throw new IOException("обрезан");
            }
            int i12 = 0;
            while (i12 < le322 * le32) {
                int i13 = i12 % le322;
                int i14 = i12 / le322;
                if (i3 <= 1 || (i13 % i3 == 0 && i14 % i3 == 0 && i13 / i3 < i && i14 / i3 < i4)) {
                    int i15 = 255;
                    int i16 = (bArr[i11] & 255) | ((bArr[i11 + 1] & 255) << CAT_GEAR) | ((bArr[i11 + 2] & 255) << 16) | (i10 == 4 ? (bArr[i11 + 3] & 255) << 24 : 0);
                    if (le329 != 0 && (le323 & 1) != 0) {
                        i15 = chan(i16, le329);
                    }
                    iArr[((i14 / i3) * i) + (i13 / i3)] = (i15 << 24) | (chan(i16, le326) << 16) | (chan(i16, le327) << CAT_GEAR) | chan(i16, le328);
                }
                i12++;
                i11 += i10;
            }
        }
        return Bitmap.createBitmap(iArr, i, i4, Bitmap.Config.ARGB_8888);
    }

    private static int chan(int i, int i2) {
        if (i2 == 0) {
            return 0;
        }
        int numberOfTrailingZeros = Integer.numberOfTrailingZeros(i2);
        return (int) ((((i & i2) >>> numberOfTrailingZeros) * 255) / (i2 >>> numberOfTrailingZeros));
    }

    /* JADX WARN: Removed duplicated region for block: B:26:0x00ff  */
    /* JADX WARN: Removed duplicated region for block: B:30:0x012c  */
    /* JADX WARN: Removed duplicated region for block: B:62:0x0117  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private static void dxt(byte[] r29, int r30, int r31, int r32, int[] r33, int r34, int r35) {
        /*
            Method dump skipped, instructions count: 437
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.soc.ShopPage.dxt(byte[], int, int, int, int[], int, int):void");
    }

    private static int lerp(int i, int i2, int i3, int i4) {
        int i5 = i4 - i3;
        int i6 = ((((i >> 16) & 255) * i5) + (((i2 >> 16) & 255) * i3)) / i4;
        int i7 = ((((i >> CAT_GEAR) & 255) * i5) + (((i2 >> CAT_GEAR) & 255) * i3)) / i4;
        return (i6 << 16) | (i7 << CAT_GEAR) | (((i5 * (i & 255)) + (i3 * (i2 & 255))) / i4);
    }

    private static int le32(byte[] bArr, int i) {
        return ((bArr[i + 3] & 255) << 24) | (bArr[i] & 255) | ((bArr[i + 1] & 255) << CAT_GEAR) | ((bArr[i + 2] & 255) << 16);
    }

    static byte[] readAll(File file) throws IOException {
        FileInputStream fileInputStream = new FileInputStream(file);
        try {
            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream((int) Math.max(1024L, file.length()));
            byte[] bArr = new byte[65536];
            while (true) {
                int read = fileInputStream.read(bArr);
                if (read <= 0) {
                    byte[] byteArray = byteArrayOutputStream.toByteArray();
                    fileInputStream.close();
                    return byteArray;
                }
                byteArrayOutputStream.write(bArr, 0, read);
            }
        } catch (Throwable th) {
            try {
                fileInputStream.close();
            } catch (Throwable th2) {
                th.addSuppressed(th2);
            }
            throw th;
        }
    }

    private static String readText(File file) {
        try {
            if (file.isFile()) {
                return new String(readAll(file), "UTF-8").trim();
            }
        } catch (IOException unused) {
        }
        return null;
    }

    static String fmt(long j) {
        String l = Long.toString(Math.abs(j));
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < l.length(); i++) {
            if (i > 0 && (l.length() - i) % 3 == 0) {
                sb.append((char) 8239);
            }
            sb.append(l.charAt(i));
        }
        return (j < 0 ? "−" : "") + String.valueOf(sb);
    }

    private static String fmt1(float f) {
        String format = String.format(Locale.ROOT, "%.1f", Float.valueOf(f));
        if (format.endsWith(".0")) {
            format = format.substring(0, format.length() + TAB_KITS);
        }
        return format.replace('.', ',');
    }

    private static String fmt2(float f) {
        String format = String.format(Locale.ROOT, "%.2f", Float.valueOf(f));
        while (format.contains(".") && (format.endsWith("0") || format.endsWith("."))) {
            format = format.substring(0, format.length() + TAB_HOME);
        }
        return format.replace('.', ',');
    }

    private static String fmtWeight(float f) {
        return fmt2(f) + " кг";
    }

    static String plural(long j, String str, String str2, String str3) {
        long abs = Math.abs(j) % 100;
        long j2 = abs % 10;
        if (abs < 11 || abs > 14) {
            if (j2 == 1) {
                return str;
            }
            if (j2 >= 2 && j2 <= 4) {
                return str2;
            }
        }
        return str3;
    }

    private TextView text(String str, float f, int i, boolean z) {
        TextView textView = new TextView(this.ctx);
        textView.setText(str);
        textView.setTextSize(f);
        textView.setTextColor(i);
        textView.setTypeface(z ? SettingsWidgets.COND : SettingsWidgets.COND_REG);
        return textView;
    }

    private TextView chip(String str, boolean z) {
        TextView text = text(str, 13.0f, z ? -15066604 : -1252408, true);
        text.setLetterSpacing(0.06f);
        text.setGravity(17);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setCornerRadius(px(14.0f));
        if (z) {
            gradientDrawable.setColors(new int[]{-6753704, -10106850});
            gradientDrawable.setOrientation(GradientDrawable.Orientation.TOP_BOTTOM);
        } else {
            gradientDrawable.setColor(-15395825);
            gradientDrawable.setStroke(px(1.0f), -12961748);
        }
        text.setBackground(gradientDrawable);
        text.setPadding(px(13.0f), px(4.0f), px(13.0f), px(5.0f));
        text.setMinHeight(px(28.0f));
        return text;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void fresh() {
        this.paint.setShader(null);
        this.paint.setColorFilter(null);
        this.paint.setStyle(Paint.Style.FILL);
        this.paint.setColor(TAB_HOME);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int px(float f) {
        return Math.round(TypedValue.applyDimension(1, f, this.ctx.getResources().getDisplayMetrics()));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public float sp(float f) {
        return TypedValue.applyDimension(2, f, this.ctx.getResources().getDisplayMetrics());
    }
}
