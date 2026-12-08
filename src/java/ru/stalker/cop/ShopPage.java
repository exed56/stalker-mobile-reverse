package ru.stalker.cop;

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
import java.util.Objects;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.function.Consumer;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;
import ru.stalker.cop.Armory;
import ru.stalker.cop.GameDownload;
import ru.stalker.cop.MercPanel;
import ru.stalker.cop.ShopApi;
import ru.stalker.cop.ShopHome;
import ru.stalker.cop.ShopMini;
import ru.stalker.cop.ShopPacks;
import ru.stalker.cop.ShopPage;
import ru.stalker.cop.SocialViews;
import ru.stalker.cop.TopupWeb;

/* loaded from: classes.dex */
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
    private static final int[][] PACKS;
    private static final int PAGE_HOME = 1;
    private static final int PAGE_KITS = 2;
    private static final int PAGE_NONE = 0;
    private static final int PAGE_SERVICES = 3;
    private static final String[][] SECTION_CATS;
    static final String SOON = "Покупки в магазине «Зова» откроются совсем скоро";
    private static final int TAB_BAGS = -5;
    private static final int TAB_HOME = -1;
    private static final int TAB_KITS = -2;
    private static final int TAB_MERCS = -4;
    private static final int TAB_SERVICES = -3;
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
    private File loadedDir;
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
    private boolean shopSoon;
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
    private static final String[] CAT_SUB = {"От пистолета до гаусс-пушки", "Патроны, батареи и заряды к гранатомётам", "Костюмы, бронекостюмы и шлемы", "Аптечки, бинты и препараты", "Еда и напитки", "Боевые и дымовые гранаты", "Прицелы, глушители и подствольники", "Находки из аномалий", "Детекторы, фонарик, бинокль и прочее", "Части мутантов"};
    private static final String[] WEAPON_SUBS = {"Все", "Пистолеты", "Компактные", "Автоматы", "Дробовики", "Снайперские", "Тяжёлое", "Нож"};
    private static final int GOOD = -7943846;
    static final int[] TIER_COLOR = {-5724528, GOOD, -11358481, -4291340, -19148};
    static final String[] TIER_NAME = {"Обычное", "Хорошее", "Редкое", "Особое", "Легендарное"};
    private static final float[] TIER_GLOW = {0.07f, 0.13f, 0.2f, 0.26f, 0.32f};
    private static final Map<String, String> HISTORY_GAMES = new HashMap();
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
    private boolean mercShown = false;
    private int cat = 0;
    private int sub = 0;
    private boolean cheapFirst = true;
    private long balance = -1;
    private int[][] packs = PACKS;
    private final Runnable topupPoll = new Runnable() { // from class: ru.stalker.cop.ShopPage.1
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

    private static boolean freeQuestItem(String str) {
        return str.equals("zat_b39_joker_pda");
    }

    private static boolean storyItem(String str) {
        if (freeQuestItem(str)) {
            return false;
        }
        return str.startsWith("pri_") || str.startsWith("zat_") || str.startsWith("jup_") || str.endsWith("_script") || str.endsWith("_snag") || str.endsWith("_barge") || str.endsWith("_heli") || str.endsWith("_joker") || str.endsWith("_luckygun") || str.endsWith("_zulus") || str.endsWith("_specops") || str.equals("wpn_pm_actor") || str.equals("helmet") || str.equals("booster");
    }

    private static boolean medical(String str) {
        return str.startsWith("medkit") || str.startsWith("bandage") || str.startsWith("antirad") || str.startsWith("drug_");
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    private static int classify(String str, String str2) {
        char c;
        if (storyItem(str2)) {
            return TAB_HOME;
        }
        if (freeQuestItem(str2)) {
            return 800;
        }
        if (CocFiles.chosen) {
            if (str2.startsWith("test_")) {
                return TAB_HOME;
            }
            if (str2.equals("wpn_mine")) {
                return 500;
            }
            if (str2.startsWith("itm_") || str2.equals("artefact_container")) {
                return 800;
            }
            if (medical(str2)) {
                return 300;
            }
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
            case -1828849462:
                if (str.equals("S_FOOD")) {
                    c = CAT_ADDON;
                    break;
                }
                c = TAB_HOME;
                break;
            case -1828669766:
                if (str.equals("S_M209")) {
                    c = CAT_ART;
                    break;
                }
                c = TAB_HOME;
                break;
            case -1828589777:
                if (str.equals("S_OG7B")) {
                    c = '\b';
                    break;
                }
                c = TAB_HOME;
                break;
            case -1751881699:
                if (str.equals("II_FOOD")) {
                    c = '\t';
                    break;
                }
                c = TAB_HOME;
                break;
            case -1727438277:
                if (str.equals("WP_RG6")) {
                    c = '\n';
                    break;
                }
                c = TAB_HOME;
                break;
            case -1727436837:
                if (str.equals("WP_SVD")) {
                    c = 11;
                    break;
                }
                c = TAB_HOME;
                break;
            case -1727436820:
                if (str.equals("WP_SVU")) {
                    c = '\f';
                    break;
                }
                c = TAB_HOME;
                break;
            case -1727434597:
                if (str.equals("WP_VAL")) {
                    c = '\r';
                    break;
                }
                c = TAB_HOME;
                break;
            case -888479689:
                if (str.equals("D_SIMDET")) {
                    c = 14;
                    break;
                }
                c = TAB_HOME;
                break;
            case -844990331:
                if (str.equals("S_VOG25")) {
                    c = 15;
                    break;
                }
                c = TAB_HOME;
                break;
            case -449865778:
                if (str.equals("ARTEFACT")) {
                    c = 16;
                    break;
                }
                c = TAB_HOME;
                break;
            case -419602256:
                if (str.equals("TORCH_S")) {
                    c = 17;
                    break;
                }
                c = TAB_HOME;
                break;
            case -398152258:
                if (str.equals("E_HLMET")) {
                    c = 18;
                    break;
                }
                c = TAB_HOME;
                break;
            case 2012878:
                if (str.equals("AMMO")) {
                    c = 19;
                    break;
                }
                c = TAB_HOME;
                break;
            case 2208675:
                if (str.equals("G_F1")) {
                    c = 20;
                    break;
                }
                c = TAB_HOME;
                break;
            case 14226098:
                if (str.equals("G_RGD5_S")) {
                    c = 21;
                    break;
                }
                c = TAB_HOME;
                break;
            case 82823459:
                if (str.equals("WP_PM")) {
                    c = 22;
                    break;
                }
                c = TAB_HOME;
                break;
            case 381613821:
                if (str.equals("SCRPTART")) {
                    c = 23;
                    break;
                }
                c = TAB_HOME;
                break;
            case 1391951094:
                if (str.equals("EQU_STLK")) {
                    c = 24;
                    break;
                }
                c = TAB_HOME;
                break;
            case 1521599825:
                if (str.equals("II_ANTIR")) {
                    c = 25;
                    break;
                }
                c = TAB_HOME;
                break;
            case 1521778375:
                if (str.equals("II_ATTCH")) {
                    c = 26;
                    break;
                }
                c = TAB_HOME;
                break;
            case 1522130131:
                if (str.equals("II_BANDG")) {
                    c = 27;
                    break;
                }
                c = TAB_HOME;
                break;
            case 1522553472:
                if (str.equals("II_BOTTL")) {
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
            case 1819025462:
                if (str.equals("W_GLAUNC")) {
                    c = 30;
                    break;
                }
                c = TAB_HOME;
                break;
            case 1854818010:
                if (str.equals("DET_ADVA")) {
                    c = 31;
                    break;
                }
                c = TAB_HOME;
                break;
            case 1854944478:
                if (str.equals("DET_ELIT")) {
                    c = ' ';
                    break;
                }
                c = TAB_HOME;
                break;
            case 1855352888:
                if (str.equals("DET_SCIE")) {
                    c = '!';
                    break;
                }
                c = TAB_HOME;
                break;
            case 1855358789:
                if (str.equals("DET_SIMP")) {
                    c = '\"';
                    break;
                }
                c = TAB_HOME;
                break;
            case 1934378786:
                if (str.equals("AMMO_S")) {
                    c = '#';
                    break;
                }
                c = TAB_HOME;
                break;
            case 2065701722:
                if (str.equals("E_STLK")) {
                    c = '$';
                    break;
                }
                c = TAB_HOME;
                break;
            case 2068836963:
                if (str.equals("WP_ASHTG")) {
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
            case 2074162863:
                if (str.equals("WP_GLAUN")) {
                    c = '\'';
                    break;
                }
                c = TAB_HOME;
                break;
            case 2074355205:
                if (str.equals("WP_GROZA")) {
                    c = '(';
                    break;
                }
                c = TAB_HOME;
                break;
            case 2077923743:
                if (str.equals("WP_KNIFE")) {
                    c = ')';
                    break;
                }
                c = TAB_HOME;
                break;
            case 2078944583:
                if (str.equals("WP_LR300")) {
                    c = '*';
                    break;
                }
                c = TAB_HOME;
                break;
            case 2084990286:
                if (str.equals("WP_SCOPE")) {
                    c = '+';
                    break;
                }
                c = TAB_HOME;
                break;
            case 2085139367:
                if (str.equals("WP_SHOTG")) {
                    c = ',';
                    break;
                }
                c = TAB_HOME;
                break;
            case 2085165817:
                if (str.equals("WP_SILEN")) {
                    c = '-';
                    break;
                }
                c = TAB_HOME;
                break;
            case 2122539703:
                if (str.equals("G_F1_S")) {
                    c = '.';
                    break;
                }
                c = TAB_HOME;
                break;
            case 2122917470:
                if (str.equals("G_RGD5")) {
                    c = '/';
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
            case 30:
            case '\'':
            case '+':
            case '-':
                return 600;
            case 1:
                if (str2.contains("vintorez")) {
                    return CAT_NADE;
                }
                if (str2.contains("pkm")) {
                    return CAT_ADDON;
                }
                return 3;
            case 2:
            case '%':
            case ',':
                return 4;
            case 3:
            case 22:
                return 1;
            case 4:
            case '\n':
                return CAT_ADDON;
            case CAT_NADE /* 5 */:
            case 11:
            case '\f':
                return CAT_NADE;
            case CAT_ADDON /* 6 */:
            case CAT_PARTS /* 9 */:
            case 28:
                return medical(str2) ? 300 : 400;
            case CAT_ART /* 7 */:
            case CAT_GEAR /* 8 */:
            case 15:
            case 19:
            case '#':
                return 100;
            case '\r':
            case '(':
                return 3;
            case 14:
            case 17:
            case 31:
            case ' ':
            case '!':
            case '\"':
            case '&':
                return 800;
            case 16:
            case 23:
                return 700;
            case 18:
            case 24:
            case '$':
                return 200;
            case 20:
            case 21:
            case '.':
            case '/':
                return 500;
            case 25:
            case 27:
            case 29:
                return 300;
            case 26:
                if (str2.startsWith("mutant_")) {
                    return 900;
                }
                if (str2.equals("guitar_a") || str2.equals("harmonica_a")) {
                    return 800;
                }
                return TAB_HOME;
            case ')':
                return CAT_ART;
            case '*':
                return str2.contains("mp5") ? 2 : 1;
            default:
                return TAB_HOME;
        }
    }

    private static boolean pistolAmmo(String str) {
        String[] strArr = {"9x18", "9x19", "9x21", "5.7x28", "11.43x23", "762x25", "7.62x25", "50ae"};
        for (int i = 0; i < CAT_GEAR; i++) {
            if (str.contains(strArr[i])) {
                return true;
            }
        }
        return false;
    }

    private static int weaponSub(Item item, int i) {
        String str = item.cls;
        str.hashCode();
        switch (str) {
            case "WP_AK74":
            case "WP_VAL":
            case "WP_GROZA":
            case "WP_LR300":
                String str2 = item.str("ammo_class");
                if (str2 != null && !str2.isEmpty()) {
                    String lowerCase = str2.toLowerCase(Locale.ROOT);
                    if (item.s.contains("vintorez")) {
                        return CAT_NADE;
                    }
                    if (lowerCase.contains("pkm")) {
                        return CAT_ADDON;
                    }
                    if (lowerCase.contains("gauss") || lowerCase.contains("7.62x54")) {
                        return CAT_NADE;
                    }
                    if (lowerCase.contains("12x70") || lowerCase.contains("12x76")) {
                        return 4;
                    }
                    if (!lowerCase.matches(".*\\dx\\d.*") && !lowerCase.contains("50ae")) {
                        return CAT_ADDON;
                    }
                    if (pistolAmmo(lowerCase)) {
                        return item.gw <= 2 ? 1 : 2;
                    }
                    return 3;
                }
                break;
            default:
                return i;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    public static String kind(Item item) {
        char c;
        char c2;
        String str = item.s;
        if (freeQuestItem(str)) {
            return "КПК";
        }
        if (item.cat == 0) {
            String str2 = item.cls;
            str2.hashCode();
            switch (str2.hashCode()) {
                case -2011481555:
                    if (str2.equals("WP_AK74")) {
                        c2 = 0;
                        break;
                    }
                    c2 = TAB_HOME;
                    break;
                case -1727434597:
                    if (str2.equals("WP_VAL")) {
                        c2 = 1;
                        break;
                    }
                    c2 = TAB_HOME;
                    break;
                case 2074355205:
                    if (str2.equals("WP_GROZA")) {
                        c2 = 2;
                        break;
                    }
                    c2 = TAB_HOME;
                    break;
                case 2078944583:
                    if (str2.equals("WP_LR300")) {
                        c2 = 3;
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
                case 1:
                case 2:
                case 3:
                    String str3 = item.str("ammo_class") == null ? "" : item.str("ammo_class");
                    switch (item.sub) {
                        case 1:
                            return "Пистолет";
                        case 2:
                            return "Пистолет-пулемёт";
                        case 3:
                            return str.contains("val") ? "Бесшумный автомат" : "Автомат";
                        case 4:
                            return "Дробовик";
                        case CAT_NADE /* 5 */:
                            return str3.contains("gauss") ? "Экспериментальное оружие" : "Снайперская винтовка";
                        case CAT_ADDON /* 6 */:
                            return str3.contains("pkm") ? "Пулемёт" : "Гранатомёт";
                    }
            }
        }
        String str4 = item.cls;
        str4.hashCode();
        switch (str4.hashCode()) {
            case -2134850260:
                if (str4.equals("W_SILENC")) {
                    c = 0;
                    break;
                }
                c = TAB_HOME;
                break;
            case -2011481555:
                if (str4.equals("WP_AK74")) {
                    c = 1;
                    break;
                }
                c = TAB_HOME;
                break;
            case -2011450026:
                if (str4.equals("WP_BM16")) {
                    c = 2;
                    break;
                }
                c = TAB_HOME;
                break;
            case -2011267332:
                if (str4.equals("WP_HPSA")) {
                    c = 3;
                    break;
                }
                c = TAB_HOME;
                break;
            case -2010969804:
                if (str4.equals("WP_RPG7")) {
                    c = 4;
                    break;
                }
                c = TAB_HOME;
                break;
            case -2010857121:
                if (str4.equals("WP_VINT")) {
                    c = 5;
                    break;
                }
                c = TAB_HOME;
                break;
            case -1828849462:
                if (str4.equals("S_FOOD")) {
                    c = 6;
                    break;
                }
                c = TAB_HOME;
                break;
            case -1828669766:
                if (str4.equals("S_M209")) {
                    c = 7;
                    break;
                }
                c = TAB_HOME;
                break;
            case -1828589777:
                if (str4.equals("S_OG7B")) {
                    c = '\b';
                    break;
                }
                c = TAB_HOME;
                break;
            case -1727438277:
                if (str4.equals("WP_RG6")) {
                    c = '\t';
                    break;
                }
                c = TAB_HOME;
                break;
            case -1727436837:
                if (str4.equals("WP_SVD")) {
                    c = '\n';
                    break;
                }
                c = TAB_HOME;
                break;
            case -1727436820:
                if (str4.equals("WP_SVU")) {
                    c = 11;
                    break;
                }
                c = TAB_HOME;
                break;
            case -1727434597:
                if (str4.equals("WP_VAL")) {
                    c = '\f';
                    break;
                }
                c = TAB_HOME;
                break;
            case -888479689:
                if (str4.equals("D_SIMDET")) {
                    c = '\r';
                    break;
                }
                c = TAB_HOME;
                break;
            case -844990331:
                if (str4.equals("S_VOG25")) {
                    c = 14;
                    break;
                }
                c = TAB_HOME;
                break;
            case -449865778:
                if (str4.equals("ARTEFACT")) {
                    c = 15;
                    break;
                }
                c = TAB_HOME;
                break;
            case -419602256:
                if (str4.equals("TORCH_S")) {
                    c = 16;
                    break;
                }
                c = TAB_HOME;
                break;
            case -398152258:
                if (str4.equals("E_HLMET")) {
                    c = 17;
                    break;
                }
                c = TAB_HOME;
                break;
            case 2012878:
                if (str4.equals("AMMO")) {
                    c = 18;
                    break;
                }
                c = TAB_HOME;
                break;
            case 2208675:
                if (str4.equals("G_F1")) {
                    c = 19;
                    break;
                }
                c = TAB_HOME;
                break;
            case 14226098:
                if (str4.equals("G_RGD5_S")) {
                    c = 20;
                    break;
                }
                c = TAB_HOME;
                break;
            case 82823459:
                if (str4.equals("WP_PM")) {
                    c = 21;
                    break;
                }
                c = TAB_HOME;
                break;
            case 381613821:
                if (str4.equals("SCRPTART")) {
                    c = 22;
                    break;
                }
                c = TAB_HOME;
                break;
            case 1391951094:
                if (str4.equals("EQU_STLK")) {
                    c = 23;
                    break;
                }
                c = TAB_HOME;
                break;
            case 1521778375:
                if (str4.equals("II_ATTCH")) {
                    c = 24;
                    break;
                }
                c = TAB_HOME;
                break;
            case 1819025462:
                if (str4.equals("W_GLAUNC")) {
                    c = 25;
                    break;
                }
                c = TAB_HOME;
                break;
            case 1854818010:
                if (str4.equals("DET_ADVA")) {
                    c = 26;
                    break;
                }
                c = TAB_HOME;
                break;
            case 1854944478:
                if (str4.equals("DET_ELIT")) {
                    c = 27;
                    break;
                }
                c = TAB_HOME;
                break;
            case 1855352888:
                if (str4.equals("DET_SCIE")) {
                    c = 28;
                    break;
                }
                c = TAB_HOME;
                break;
            case 1855358789:
                if (str4.equals("DET_SIMP")) {
                    c = 29;
                    break;
                }
                c = TAB_HOME;
                break;
            case 1934378786:
                if (str4.equals("AMMO_S")) {
                    c = 30;
                    break;
                }
                c = TAB_HOME;
                break;
            case 2065701722:
                if (str4.equals("E_STLK")) {
                    c = 31;
                    break;
                }
                c = TAB_HOME;
                break;
            case 2068836963:
                if (str4.equals("WP_ASHTG")) {
                    c = ' ';
                    break;
                }
                c = TAB_HOME;
                break;
            case 2069468181:
                if (str4.equals("WP_BINOC")) {
                    c = '!';
                    break;
                }
                c = TAB_HOME;
                break;
            case 2074162863:
                if (str4.equals("WP_GLAUN")) {
                    c = '\"';
                    break;
                }
                c = TAB_HOME;
                break;
            case 2074355205:
                if (str4.equals("WP_GROZA")) {
                    c = '#';
                    break;
                }
                c = TAB_HOME;
                break;
            case 2077923743:
                if (str4.equals("WP_KNIFE")) {
                    c = '$';
                    break;
                }
                c = TAB_HOME;
                break;
            case 2078944583:
                if (str4.equals("WP_LR300")) {
                    c = '%';
                    break;
                }
                c = TAB_HOME;
                break;
            case 2084990286:
                if (str4.equals("WP_SCOPE")) {
                    c = '&';
                    break;
                }
                c = TAB_HOME;
                break;
            case 2085139367:
                if (str4.equals("WP_SHOTG")) {
                    c = '\'';
                    break;
                }
                c = TAB_HOME;
                break;
            case 2085165817:
                if (str4.equals("WP_SILEN")) {
                    c = '(';
                    break;
                }
                c = TAB_HOME;
                break;
            case 2122539703:
                if (str4.equals("G_F1_S")) {
                    c = ')';
                    break;
                }
                c = TAB_HOME;
                break;
            case 2122917470:
                if (str4.equals("G_RGD5")) {
                    c = '*';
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
            case '(':
                return "Глушитель";
            case 1:
                return str.contains("vintorez") ? "Снайперская винтовка" : str.contains("pkm") ? "Пулемёт" : "Автомат";
            case 2:
            case ' ':
            case '\'':
                return "Дробовик";
            case 3:
            case 21:
                return "Пистолет";
            case 4:
            case CAT_PARTS /* 9 */:
                return "Гранатомёт";
            case CAT_NADE /* 5 */:
            case 11:
                return "Снайперская винтовка";
            case CAT_ADDON /* 6 */:
                return str.startsWith("medkit") ? "Аптечка" : str.startsWith("bandage") ? "Перевязка" : medical(str) ? "Препарат" : (str.startsWith("vodka") || str.startsWith("energy")) ? "Напиток" : "Еда";
            case CAT_ART /* 7 */:
            case CAT_GEAR /* 8 */:
            case 14:
                return "Заряд к гранатомёту";
            case '\n':
                return str.contains("gauss") ? "Экспериментальное оружие" : "Снайперская винтовка";
            case '\f':
                return "Бесшумный автомат";
            case '\r':
            case 26:
            case 27:
            case 28:
            case 29:
                return "Детектор";
            case 15:
            case 22:
                return "Артефакт";
            case 16:
                return "Фонарик";
            case 17:
                return str.contains("respirator") ? "Противогаз" : "Шлем";
            case 18:
            case 30:
                return str.startsWith("ammo_gauss") ? "Батареи" : "Патроны";
            case 19:
            case 20:
            case ')':
            case '*':
                return str.contains("gd-05") ? "Дымовая граната" : "Граната";
            case 23:
            case 31:
                return str.startsWith("exo") ? "Экзоскелет" : (str.contains("heavy") || str.startsWith("military") || str.startsWith("specops")) ? "Бронекостюм" : "Защитный костюм";
            case 24:
                return str.startsWith("mutant_") ? "Часть мутанта" : "Музыкальный инструмент";
            case 25:
            case '\"':
                return "Подствольный гранатомёт";
            case '!':
                return "Бинокль";
            case '#':
                return "Автомат";
            case '$':
                return "Холодное оружие";
            case '%':
                return str.contains("mp5") ? "Пистолет-пулемёт" : "Пистолет";
            case '&':
                return "Оптический прицел";
            default:
                return "Предмет";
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
        int[][] elems;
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
            return this.cat == ShopPage.CAT_ART || this.tier >= 4;
        }

        boolean stackable() {
            int i = this.cat;
            return i == 1 || i == 3 || i == 4 || i == ShopPage.CAT_NADE || i == ShopPage.CAT_PARTS || i == ShopPage.CAT_ART;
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

    private boolean sameDir(File file) {
        return Objects.equals(file, this.host.shopDir());
    }

    void modeChanged() {
        onHide();
        this.loadedDir = null;
        this.loadedStamp = null;
        this.serverPrices = null;
        this.serverLoadedAt = 0L;
        this.atlasLoaded = false;
        this.items.clear();
        this.kits.clear();
        this.services.clear();
        this.peace.clear();
        this.popular.clear();
        this.bagDefs.clear();
        this.bagNames.clear();
        this.bagKg = TAB_HOME;
        this.popMap.clear();
        this.togetherMap.clear();
        this.pendingBuy = null;
        this.detailLayer.setVisibility(CAT_GEAR);
        this.detailLayer.removeAllViews();
        showEmpty("Запустите выбранный мод один раз — появится его витрина");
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
        scroll.setVerticalScrollBarEnabled(false);
        scroll.addView(linearLayout4);
        linearLayout3.addView(scroll, new LinearLayout.LayoutParams(TAB_HOME, 0, 1.0f));
        TextView slat = host.slat(host.inGame() ? "В игру" : "Назад", false, 40.0f);
        slat.setTextSize(15.0f);
        slat.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.ShopPage$$ExternalSyntheticLambda61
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
        TextView text3 = text("", 12.0f, -6646140, false);
        this.subtitle = text3;
        text3.setMaxLines(1);
        text3.setEllipsize(TextUtils.TruncateAt.END);
        linearLayout7.addView(text3);
        linearLayout6.addView(linearLayout7, new LinearLayout.LayoutParams(0, TAB_KITS, 1.0f));
        BalanceChip balanceChip = new BalanceChip(context);
        this.balanceChip = balanceChip;
        balanceChip.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.ShopPage$$ExternalSyntheticLambda62
            @Override // android.view.View.OnClickListener
            public final void onClick(View view3) {
                ShopPage.this.m2937lambda$new$1$rustalkercopShopPage(view3);
            }
        });
        linearLayout6.addView(balanceChip, new LinearLayout.LayoutParams(TAB_KITS, px(36.0f)));
        GiftBanner giftBanner = new GiftBanner(context);
        this.giftBanner = giftBanner;
        giftBanner.setVisibility(CAT_GEAR);
        giftBanner.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.ShopPage$$ExternalSyntheticLambda63
            @Override // android.view.View.OnClickListener
            public final void onClick(View view3) {
                ShopPage.this.m2938lambda$new$2$rustalkercopShopPage(view3);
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
        horizontalScrollView.setHorizontalScrollBarEnabled(false);
        LinearLayout linearLayout9 = new LinearLayout(context);
        this.chipRow = linearLayout9;
        linearLayout9.setOrientation(0);
        horizontalScrollView.addView(linearLayout9);
        linearLayout8.addView(horizontalScrollView, new LinearLayout.LayoutParams(0, TAB_KITS, 1.0f));
        TextView chip = chip("", false);
        this.sortChip = chip;
        chip.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.ShopPage$$ExternalSyntheticLambda64
            @Override // android.view.View.OnClickListener
            public final void onClick(View view3) {
                ShopPage.this.m2939lambda$new$3$rustalkercopShopPage(view3);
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
        scroll2.setVerticalScrollBarEnabled(false);
        scroll2.setClipToPadding(false);
        scroll2.setPadding(0, px(8.0f), 0, px(14.0f));
        Grid grid = new Grid(context);
        this.grid = grid;
        scroll2.addView(grid, new ViewGroup.LayoutParams(TAB_HOME, TAB_KITS));
        frameLayout2.addView(scroll2, new FrameLayout.LayoutParams(TAB_HOME, TAB_HOME));
        TextView text4 = text("", 14.0f, -1514280, false);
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
        ofFloat.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: ru.stalker.cop.ShopPage$$ExternalSyntheticLambda65
            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                ShopPage.this.m2940lambda$new$4$rustalkercopShopPage(valueAnimator);
            }
        });
        updateSort();
        Armory armory = new Armory(context, armoryHost());
        this.armory = armory;
        armory.setVisibility(CAT_GEAR);
        frameLayout.addView(this.armory, 1, new FrameLayout.LayoutParams(TAB_HOME, TAB_HOME));
    }

    /* renamed from: lambda$new$1$ru-stalker-cop-ShopPage, reason: not valid java name */
    /* synthetic */ void m2937lambda$new$1$rustalkercopShopPage(View view) {
        openTopup();
    }

    /* renamed from: lambda$new$2$ru-stalker-cop-ShopPage, reason: not valid java name */
    /* synthetic */ void m2938lambda$new$2$rustalkercopShopPage(View view) {
        GiftSender giftSender = this.gifter;
        if (giftSender != null) {
            giftSender.finished(false);
        }
    }

    /* renamed from: lambda$new$3$ru-stalker-cop-ShopPage, reason: not valid java name */
    /* synthetic */ void m2939lambda$new$3$rustalkercopShopPage(View view) {
        this.cheapFirst = !this.cheapFirst;
        showCat(this.cat, this.sub, true);
    }

    /* renamed from: lambda$new$4$ru-stalker-cop-ShopPage, reason: not valid java name */
    /* synthetic */ void m2940lambda$new$4$rustalkercopShopPage(ValueAnimator valueAnimator) {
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
        return new ShopMini.Host() { // from class: ru.stalker.cop.ShopPage.2
            @Override // ru.stalker.cop.ShopMini.Host
            public List<Item> priced() {
                return ShopPage.this.shown;
            }

            @Override // ru.stalker.cop.ShopMini.Host
            public Item item(String str) {
                return (Item) ShopPage.this.bySection.get(str);
            }

            @Override // ru.stalker.cop.ShopMini.Host
            public List<ShopHome.Offer> kits() {
                return ShopPage.this.kits;
            }

            @Override // ru.stalker.cop.ShopMini.Host
            public List<String> popular() {
                return ShopPage.this.popular;
            }

            @Override // ru.stalker.cop.ShopMini.Host
            public String hit() {
                return ShopPage.this.hitSection;
            }

            @Override // ru.stalker.cop.ShopMini.Host
            public boolean ready() {
                return (ShopPage.this.serverPrices == null || ShopPage.this.shown.isEmpty()) ? false : true;
            }

            @Override // ru.stalker.cop.ShopMini.Host
            public Item offerItem(ShopHome.Offer offer) {
                return ShopPage.this.offerItem(offer);
            }

            @Override // ru.stalker.cop.ShopMini.Host
            public void drawItem(Canvas canvas, Item item, RectF rectF) {
                ShopPage.this.drawItem(canvas, item, rectF.left, rectF.top, rectF.right, rectF.bottom, Math.max(rectF.width(), rectF.height()) * 0.5f, 3.0f, false);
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
        if (!Objects.equals(this.loadedDir, this.host.shopDir())) {
            modeChanged();
            this.loadedDir = this.host.shopDir();
        }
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
        giftItem.stackable = item.stackable() && item.maxQty > 1;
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
        return this.gifter != null;
    }

    boolean back() {
        if (this.topupLayer.getVisibility() == 0) {
            closeTopup();
            return true;
        }
        if (this.armory.getVisibility() == 0) {
            if (this.armory.isHome()) {
                return false;
            }
            this.armory.openCat(102);
            return true;
        }
        if (!giftMode() && !this.items.isEmpty()) {
            openArmoryCat(102);
            return true;
        }
        if (this.detailLayer.getVisibility() != 0) {
            return false;
        }
        closeDetail();
        return true;
    }

    private void reload() {
        final File shopDir = this.host.shopDir();
        this.io.execute(new Runnable() { // from class: ru.stalker.cop.ShopPage$$ExternalSyntheticLambda31
            @Override // java.lang.Runnable
            public final void run() {
                ShopPage.this.m2963lambda$reload$7$rustalkercopShopPage(shopDir);
            }
        });
    }

    /* JADX WARN: Can't wrap try/catch for region: R(14:0|1|(1:3)(1:105)|(1:104)(1:7)|(4:100|101|10|(6:27|(3:50|51|(12:53|54|55|(2:58|56)|59|60|(9:63|64|65|66|(4:80|81|82|79)|77|78|79|61)|90|91|92|41|(1:47)(2:45|46)))|29|30|31|32)(2:16|(2:18|(2:24|25)(1:22))(1:26)))|9|10|(1:12)|27|(0)|29|30|31|32) */
    /* JADX WARN: Code restructure failed: missing block: B:34:0x015c, code lost:
    
        r0 = th;
     */
    /* JADX WARN: Removed duplicated region for block: B:37:0x0160  */
    /* JADX WARN: Removed duplicated region for block: B:43:0x0199  */
    /* JADX WARN: Removed duplicated region for block: B:48:? A[ADDED_TO_REGION, RETURN, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:50:0x0070 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* renamed from: lambda$reload$7$ru-stalker-cop-ShopPage, reason: not valid java name */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    /* synthetic */ void m2963lambda$reload$7$rustalkercopShopPage(final java.io.File r24) {
        /*
            Method dump skipped, instructions count: 417
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.cop.ShopPage.m2963lambda$reload$7$rustalkercopShopPage(java.io.File):void");
    }

    /* renamed from: lambda$reload$6$ru-stalker-cop-ShopPage, reason: not valid java name */
    /* synthetic */ void m2962lambda$reload$6$rustalkercopShopPage(File file, long j, String str, String str2, List list) {
        if (sameDir(file)) {
            m2961lambda$reload$5$rustalkercopShopPage(j);
            if (str != null) {
                showEmpty(str);
                return;
            }
            this.loadedStamp = str2;
            this.atlasLoaded = true;
            setItems(list);
        }
    }

    private void loadServer() {
        final File shopDir = this.host.shopDir();
        this.io.execute(new Runnable() { // from class: ru.stalker.cop.ShopPage$$ExternalSyntheticLambda33
            @Override // java.lang.Runnable
            public final void run() {
                ShopPage.this.m2934lambda$loadServer$14$rustalkercopShopPage(shopDir);
            }
        });
    }

    /* JADX WARN: Can't wrap try/catch for region: R(18:0|1|2|3|(2:5|6)(1:106)|(7:7|8|(1:10)(1:103)|11|12|(1:102)(3:16|(3:18|(2:21|19)|22)|23)|24)|(2:26|(9:28|29|30|(1:97)(17:33|35|36|(4:39|(2:41|42)(2:44|45)|43|37)|46|47|(1:94)(5:51|52|(4:56|57|53|54)|58|59)|60|61|62|63|(1:65)(1:87)|66|(3:68|(4:70|(2:73|71)|74|75)(1:78)|76)|79|80|(2:85|86)(1:83))|96|80|(0)|85|86))|101|29|30|(0)|97|96|80|(0)|85|86|(1:(0))) */
    /* JADX WARN: Code restructure failed: missing block: B:99:0x01fb, code lost:
    
        r11 = null;
     */
    /* JADX WARN: Removed duplicated region for block: B:82:0x0216 A[ADDED_TO_REGION] */
    /* renamed from: lambda$loadServer$14$ru-stalker-cop-ShopPage, reason: not valid java name */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    /* synthetic */ void m2934lambda$loadServer$14$rustalkercopShopPage(final java.io.File r20) {
        /*
            Method dump skipped, instructions count: 540
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.cop.ShopPage.m2934lambda$loadServer$14$rustalkercopShopPage(java.io.File):void");
    }

    /* renamed from: lambda$loadServer$8$ru-stalker-cop-ShopPage, reason: not valid java name */
    /* synthetic */ void m2935lambda$loadServer$8$rustalkercopShopPage(JSONArray jSONArray) {
        this.promos = jSONArray;
    }

    /* renamed from: lambda$loadServer$9$ru-stalker-cop-ShopPage, reason: not valid java name */
    /* synthetic */ void m2936lambda$loadServer$9$rustalkercopShopPage(File file, List list, List list2, List list3, List list4, List list5, List list6, String str) {
        if (sameDir(file)) {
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
    }

    /* renamed from: lambda$loadServer$10$ru-stalker-cop-ShopPage, reason: not valid java name */
    /* synthetic */ void m2930lambda$loadServer$10$rustalkercopShopPage(String str) {
        if (!str.startsWith("https://stalker-mobile.ru/")) {
            str = null;
        }
        this.topupUi = str;
    }

    /* renamed from: lambda$loadServer$11$ru-stalker-cop-ShopPage, reason: not valid java name */
    /* synthetic */ void m2931lambda$loadServer$11$rustalkercopShopPage(String str) {
        if (str.isEmpty()) {
            str = null;
        }
        this.payNote = str;
    }

    /* renamed from: lambda$loadServer$12$ru-stalker-cop-ShopPage, reason: not valid java name */
    /* synthetic */ void m2932lambda$loadServer$12$rustalkercopShopPage(File file, int i, int i2, int[][] iArr) {
        if (sameDir(file)) {
            this.customMin = i;
            this.customMax = i2;
            if (iArr != null) {
                this.customBonus = iArr;
            }
        }
    }

    /* renamed from: lambda$loadServer$13$ru-stalker-cop-ShopPage, reason: not valid java name */
    /* synthetic */ void m2933lambda$loadServer$13$rustalkercopShopPage(File file, boolean z, JSONObject jSONObject, Map map, int[][] iArr, boolean z2) {
        if (sameDir(file)) {
            this.shopSoon = z;
            if (jSONObject != null && this.mercPanel.setCatalog(jSONObject) && map == null && !z) {
                setItems(this.items);
            }
            if (map == null) {
                if (z) {
                    setItems(this.items);
                    return;
                }
                return;
            }
            this.serverPrices = map;
            this.serverLoadedAt = System.currentTimeMillis();
            if (iArr != null) {
                this.packs = iArr;
            }
            this.payReady = z2;
            setItems(this.items);
            if (iArr == null || this.topupLayer.getChildCount() <= 0) {
                return;
            }
            openTopup();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showHistory() {
        final File shopDir = this.host.shopDir();
        final String wallet = this.host.wallet();
        this.io.execute(new Runnable() { // from class: ru.stalker.cop.ShopPage$$ExternalSyntheticLambda30
            @Override // java.lang.Runnable
            public final void run() {
                ShopPage.this.m2974lambda$showHistory$16$rustalkercopShopPage(shopDir, wallet);
            }
        });
    }

    /* renamed from: lambda$showHistory$16$ru-stalker-cop-ShopPage, reason: not valid java name */
    /* synthetic */ void m2974lambda$showHistory$16$rustalkercopShopPage(File file, String str) {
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
        this.ui.post(new Runnable() { // from class: ru.stalker.cop.ShopPage$$ExternalSyntheticLambda12
            @Override // java.lang.Runnable
            public final void run() {
                ShopPage.this.m2973lambda$showHistory$15$rustalkercopShopPage(str2);
            }
        });
    }

    /* renamed from: lambda$showHistory$15$ru-stalker-cop-ShopPage, reason: not valid java name */
    /* synthetic */ void m2973lambda$showHistory$15$rustalkercopShopPage(String str) {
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
        this.io.execute(new Runnable() { // from class: ru.stalker.cop.ShopPage$$ExternalSyntheticLambda60
            @Override // java.lang.Runnable
            public final void run() {
                ShopPage.this.m2960lambda$refreshWallet$18$rustalkercopShopPage(shopDir, wallet, iArr, z);
            }
        });
    }

    /* renamed from: lambda$refreshWallet$18$ru-stalker-cop-ShopPage, reason: not valid java name */
    /* synthetic */ void m2960lambda$refreshWallet$18$rustalkercopShopPage(final File file, String str, int[] iArr, final boolean z) {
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
        this.ui.post(new Runnable() { // from class: ru.stalker.cop.ShopPage$$ExternalSyntheticLambda58
            @Override // java.lang.Runnable
            public final void run() {
                ShopPage.this.m2959lambda$refreshWallet$17$rustalkercopShopPage(file, i, j, z);
            }
        });
    }

    /* renamed from: lambda$refreshWallet$17$ru-stalker-cop-ShopPage, reason: not valid java name */
    /* synthetic */ void m2959lambda$refreshWallet$17$rustalkercopShopPage(File file, int i, long j, boolean z) {
        if (sameDir(file)) {
            setBagKg(i);
            if (j == -2) {
                showToast("Кошелёк привязан к другому устройству — напишите в поддержку", false);
                return;
            }
            if (j < 0) {
                if (z) {
                    return;
                }
                showToast("Нет связи с магазином — баланс не обновился", false);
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
    }

    private List<Item> parse(String str) throws Exception {
        int i;
        JSONArray jSONArray = new JSONObject(str).getJSONArray("items");
        HashMap hashMap = new HashMap();
        ArrayList arrayList = new ArrayList();
        int i2 = 0;
        int i3 = 0;
        while (i3 < jSONArray.length()) {
            JSONObject jSONObject = jSONArray.getJSONObject(i3);
            Item item = new Item();
            item.s = jSONObject.optString("s");
            item.cls = jSONObject.optString("c");
            item.name = jSONObject.optString("n").replace("\"", "").trim();
            item.desc = cleanText(jSONObject.optString("d"));
            item.cost = jSONObject.optInt("p");
            item.weight = (float) jSONObject.optDouble("w", 0.0d);
            JSONArray optJSONArray = jSONObject.optJSONArray("g");
            if (optJSONArray != null && optJSONArray.length() >= 4) {
                item.gx = optJSONArray.getInt(i2);
                item.gy = optJSONArray.getInt(1);
                item.gw = optJSONArray.getInt(2);
                item.gh = optJSONArray.getInt(3);
                JSONArray optJSONArray2 = jSONObject.optJSONArray("e");
                if (optJSONArray2 != null && optJSONArray2.length() > 0) {
                    item.elems = new int[optJSONArray2.length()][];
                    int i4 = i2;
                    while (i4 < optJSONArray2.length()) {
                        JSONArray jSONArray2 = optJSONArray2.getJSONArray(i4);
                        item.elems[i4] = new int[]{jSONArray2.getInt(i2), jSONArray2.getInt(1), jSONArray2.getInt(2), jSONArray2.getInt(3), jSONArray2.getInt(4), jSONArray2.getInt(CAT_NADE)};
                        i4++;
                        i2 = 0;
                    }
                }
                item.t = jSONObject.optJSONObject("t");
                item.visual = jSONObject.optString("v", null);
                item.actorVisual = jSONObject.optString("av", null);
                int classify = classify(item.cls, item.s);
                if (classify >= 0 && item.cost > 0 && realName(item.name) && (((i = classify / 100) != 0 || !item.name.toLowerCase(Locale.ROOT).contains("спец. исполнение")) && !item.s.endsWith("_arena") && !item.s.endsWith("_heli") && !item.s.equals("hunters_toz"))) {
                    item.cat = i;
                    int i5 = classify % 100;
                    if (item.cat == 0) {
                        i5 = weaponSub(item, i5);
                    }
                    item.sub = i5;
                    item.price = tokens(item.cost);
                    item.tier = tier(item.cost);
                    String str2 = item.cat + "|" + (CocFiles.chosen ? item.s : item.name);
                    Item item2 = (Item) hashMap.get(str2);
                    if (item2 != null) {
                        if (item2.s.length() > item.s.length()) {
                            arrayList.remove(item2);
                        }
                    }
                    hashMap.put(str2, item);
                    arrayList.add(item);
                }
            }
            i3++;
            i2 = 0;
        }
        return arrayList;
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
        return false;
    }

    private static boolean realName(String str) {
        if (str == null || str.isEmpty() || str.startsWith("\"")) {
            return false;
        }
        return hasCyrillic(str) || !str.matches("[a-z0-9_.\\-]+");
    }

    private static boolean hasSynth(List<Item> list) {
        Iterator<Item> it = list.iterator();
        while (it.hasNext()) {
            if (it.next().synth) {
                return true;
            }
        }
        return false;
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
        new Thread(new Runnable() { // from class: ru.stalker.cop.ShopPage$$ExternalSyntheticLambda59
            @Override // java.lang.Runnable
            public final void run() {
                ShopPage.this.m2929lambda$downloadThen$20$rustalkercopShopPage(gameDir, pack, textView, text, runnable);
            }
        }, "shop-pack").start();
    }

    /* renamed from: ru.stalker.cop.ShopPage$3, reason: invalid class name */
    class AnonymousClass3 implements GameDownload.Listener {
        final /* synthetic */ TextView val$button;

        @Override // ru.stalker.cop.GameDownload.Listener
        public void onStatus(String str) {
        }

        AnonymousClass3(TextView textView) {
            this.val$button = textView;
        }

        @Override // ru.stalker.cop.GameDownload.Listener
        public void onProgress(String str, long j, long j2) {
            final int min = j2 > 0 ? (int) Math.min(99L, (j * 100) / j2) : 0;
            Handler handler = ShopPage.this.ui;
            final TextView textView = this.val$button;
            handler.post(new Runnable() { // from class: ru.stalker.cop.ShopPage$3$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    textView.setText("ЗАГРУЗКА " + min + " %");
                }
            });
        }
    }

    /* renamed from: lambda$downloadThen$20$ru-stalker-cop-ShopPage, reason: not valid java name */
    /* synthetic */ void m2929lambda$downloadThen$20$rustalkercopShopPage(final File file, final ShopPacks.Pack pack, final TextView textView, final CharSequence charSequence, final Runnable runnable) {
        String message;
        try {
            ShopPacks.ensure(this.ctx, file, pack, new AnonymousClass3(textView), new AtomicBoolean());
            message = null;
        } catch (IOException e) {
            message = e.getMessage();
        }
        final String str = message;
        this.ui.post(new Runnable() { // from class: ru.stalker.cop.ShopPage$$ExternalSyntheticLambda18
            @Override // java.lang.Runnable
            public final void run() {
                ShopPage.this.m2928lambda$downloadThen$19$rustalkercopShopPage(textView, charSequence, str, file, pack, runnable);
            }
        });
    }

    /* renamed from: lambda$downloadThen$19$ru-stalker-cop-ShopPage, reason: not valid java name */
    /* synthetic */ void m2928lambda$downloadThen$19$rustalkercopShopPage(TextView textView, CharSequence charSequence, String str, File file, ShopPacks.Pack pack, Runnable runnable) {
        this.packBusy = false;
        textView.setAlpha(1.0f);
        textView.setText(charSequence);
        if (str != null) {
            showToast("Не удалось скачать модель: " + str + ". Жетоны не списаны", false);
            return;
        }
        if (!ShopPacks.installed(file, pack)) {
            showToast("Модель скачана, но не подключилась — откройте магазин ещё раз", false);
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
        if (this.armoryAuto && this.pendingSection == null && !giftMode() && !this.shown.isEmpty() && this.armory != null) {
            this.armoryAuto = false;
            this.ui.post(new Runnable() { // from class: ru.stalker.cop.ShopPage$$ExternalSyntheticLambda43
                @Override // java.lang.Runnable
                public final void run() {
                    ShopPage.this.m2964lambda$setItems$21$rustalkercopShopPage();
                }
            });
        }
        this.tabList.removeAllViews();
        this.tabs.clear();
        this.mercTab = null;
        boolean giftMode = giftMode();
        if (!giftMode) {
            addTab(TAB_HOME, "Витрина", "sh_i_home", 0, new Runnable() { // from class: ru.stalker.cop.ShopPage$$ExternalSyntheticLambda44
                @Override // java.lang.Runnable
                public final void run() {
                    ShopPage.this.m2965lambda$setItems$22$rustalkercopShopPage();
                }
            });
            if (!this.kits.isEmpty()) {
                addTab(TAB_KITS, "Наборы", "sh_i_kits", this.kits.size(), new Runnable() { // from class: ru.stalker.cop.ShopPage$$ExternalSyntheticLambda45
                    @Override // java.lang.Runnable
                    public final void run() {
                        ShopPage.this.m2966lambda$setItems$23$rustalkercopShopPage();
                    }
                });
            }
            if (!this.services.isEmpty() || !this.peace.isEmpty()) {
                addTab(TAB_SERVICES, "Услуги", "sh_i_services", this.services.size() + this.peace.size(), new Runnable() { // from class: ru.stalker.cop.ShopPage$$ExternalSyntheticLambda46
                    @Override // java.lang.Runnable
                    public final void run() {
                        ShopPage.this.m2967lambda$setItems$24$rustalkercopShopPage();
                    }
                });
            }
            if (this.mercPanel.ready()) {
                addTab(TAB_MERCS, "Наёмники", "sh_i_mercs", 0, new Runnable() { // from class: ru.stalker.cop.ShopPage$$ExternalSyntheticLambda47
                    @Override // java.lang.Runnable
                    public final void run() {
                        ShopPage.this.showMercs();
                    }
                });
            }
            if (!this.bagDefs.isEmpty()) {
                addTab(TAB_BAGS, "Рюкзаки", "sh_bp3", this.bagDefs.size(), new Runnable() { // from class: ru.stalker.cop.ShopPage$$ExternalSyntheticLambda48
                    @Override // java.lang.Runnable
                    public final void run() {
                        ShopPage.this.m2968lambda$setItems$25$rustalkercopShopPage();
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
                addTab(i3, CATS[i3], ShopHome.CAT_ICON[i3], i4, new Runnable() { // from class: ru.stalker.cop.ShopPage$$ExternalSyntheticLambda49
                    @Override // java.lang.Runnable
                    public final void run() {
                        ShopPage.this.m2969lambda$setItems$26$rustalkercopShopPage(i3);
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

    /* renamed from: lambda$setItems$21$ru-stalker-cop-ShopPage, reason: not valid java name */
    /* synthetic */ void m2964lambda$setItems$21$rustalkercopShopPage() {
        if (this.pendingSection != null || this.armory.getVisibility() == 0) {
            return;
        }
        openArmoryCat(102);
    }

    /* renamed from: lambda$setItems$22$ru-stalker-cop-ShopPage, reason: not valid java name */
    /* synthetic */ void m2965lambda$setItems$22$rustalkercopShopPage() {
        if (giftMode()) {
            showPage(1);
        } else {
            openArmoryCat(102);
        }
    }

    /* renamed from: lambda$setItems$23$ru-stalker-cop-ShopPage, reason: not valid java name */
    /* synthetic */ void m2966lambda$setItems$23$rustalkercopShopPage() {
        showPage(2);
    }

    /* renamed from: lambda$setItems$24$ru-stalker-cop-ShopPage, reason: not valid java name */
    /* synthetic */ void m2967lambda$setItems$24$rustalkercopShopPage() {
        showPage(3);
    }

    /* renamed from: lambda$setItems$25$ru-stalker-cop-ShopPage, reason: not valid java name */
    /* synthetic */ void m2968lambda$setItems$25$rustalkercopShopPage() {
        openArmoryCat(100);
    }

    /* renamed from: lambda$setItems$26$ru-stalker-cop-ShopPage, reason: not valid java name */
    /* synthetic */ void m2969lambda$setItems$26$rustalkercopShopPage(int i) {
        this.mercShown = false;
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
        Collections.sort(arrayList, new Comparator() { // from class: ru.stalker.cop.ShopPage$$ExternalSyntheticLambda66
            @Override // java.util.Comparator
            public final int compare(Object obj, Object obj2) {
                return ShopPage.this.m2970lambda$showCat$27$rustalkercopShopPage((ShopPage.Item) obj, (ShopPage.Item) obj2);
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
                    chip.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.ShopPage$$ExternalSyntheticLambda67
                        @Override // android.view.View.OnClickListener
                        public final void onClick(View view) {
                            ShopPage.this.m2971lambda$showCat$28$rustalkercopShopPage(i3, view);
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
            TextView text = text(str, 12.0f, -6646140, false);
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
            card.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.ShopPage$$ExternalSyntheticLambda68
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    ShopPage.this.m2972lambda$showCat$29$rustalkercopShopPage(item3, view);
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

    /* renamed from: lambda$showCat$27$ru-stalker-cop-ShopPage, reason: not valid java name */
    /* synthetic */ int m2970lambda$showCat$27$rustalkercopShopPage(Item item, Item item2) {
        return this.cheapFirst ? Integer.compare(item.price, item2.price) : Integer.compare(item2.price, item.price);
    }

    /* renamed from: lambda$showCat$28$ru-stalker-cop-ShopPage, reason: not valid java name */
    /* synthetic */ void m2971lambda$showCat$28$rustalkercopShopPage(int i, View view) {
        showCat(0, i, true);
    }

    /* renamed from: lambda$showCat$29$ru-stalker-cop-ShopPage, reason: not valid java name */
    /* synthetic */ void m2972lambda$showCat$29$rustalkercopShopPage(Item item, View view) {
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
                boolean z = false;
                if (!it.hasNext()) {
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
        catTab.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.ShopPage$$ExternalSyntheticLambda0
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
        this.mercShown = false;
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
        return new ShopHome.Host() { // from class: ru.stalker.cop.ShopPage.4
            @Override // ru.stalker.cop.ShopHome.Host
            public List<Item> priced() {
                return ShopPage.this.shown;
            }

            @Override // ru.stalker.cop.ShopHome.Host
            public Item item(String str) {
                return (Item) ShopPage.this.bySection.get(str);
            }

            @Override // ru.stalker.cop.ShopHome.Host
            public List<ShopHome.Offer> kits() {
                return ShopPage.this.kits;
            }

            @Override // ru.stalker.cop.ShopHome.Host
            public List<ShopHome.Offer> services() {
                return ShopPage.this.services;
            }

            @Override // ru.stalker.cop.ShopHome.Host
            public List<ShopHome.Offer> peace() {
                return ShopPage.this.peace;
            }

            @Override // ru.stalker.cop.ShopHome.Host
            public List<String> popular() {
                return ShopPage.this.popular;
            }

            @Override // ru.stalker.cop.ShopHome.Host
            public JSONArray promos() {
                return ShopPage.this.promos;
            }

            @Override // ru.stalker.cop.ShopHome.Host
            public boolean mercs() {
                return ShopPage.this.mercPanel.ready() && !ShopPage.this.giftMode();
            }

            @Override // ru.stalker.cop.ShopHome.Host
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

            @Override // ru.stalker.cop.ShopHome.Host
            public void openItem(Item item) {
                ShopPage.this.openDetail(item);
            }

            @Override // ru.stalker.cop.ShopHome.Host
            public void openOffer(ShopHome.Offer offer) {
                ShopPage.this.openOfferDetail(offer);
            }

            @Override // ru.stalker.cop.ShopHome.Host
            public void openCat(int i) {
                ShopPage.this.openArmoryCat(i);
            }

            @Override // ru.stalker.cop.ShopHome.Host
            public void openKits() {
                if (ShopPage.this.giftMode()) {
                    ShopPage.this.showPage(2);
                } else {
                    ShopPage.this.openArmoryCat(103);
                }
            }

            @Override // ru.stalker.cop.ShopHome.Host
            public void openServices() {
                if (ShopPage.this.giftMode()) {
                    ShopPage.this.showPage(3);
                } else {
                    ShopPage.this.openArmoryCat(104);
                }
            }

            @Override // ru.stalker.cop.ShopHome.Host
            public void openMercs() {
                if (ShopPage.this.giftMode()) {
                    ShopPage.this.showMercs();
                } else {
                    ShopPage.this.openArmoryCat(105);
                }
            }

            @Override // ru.stalker.cop.ShopHome.Host
            public void drawItem(Canvas canvas, Item item, RectF rectF) {
                ShopPage.this.drawItem(canvas, item, rectF.left, rectF.top, rectF.right, rectF.bottom, Math.max(rectF.width(), rectF.height()) * 0.5f, 3.0f, false);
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
        view.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.ShopPage$$ExternalSyntheticLambda50
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                ShopPage.this.m2951lambda$openOfferDetail$31$rustalkercopShopPage(view2);
            }
        });
        shopPage.detailLayer.addView(view, new FrameLayout.LayoutParams(TAB_HOME, TAB_HOME));
        int max = Math.max(shopPage.px(360.0f), Math.min(shopPage.px(480.0f), Math.round(shopPage.ctx.getResources().getDisplayMetrics().widthPixels * 0.5f)));
        LinearLayout linearLayout = new LinearLayout(shopPage.ctx);
        linearLayout.setOrientation(1);
        linearLayout.setClickable(true);
        linearLayout.setBackground(shopPage.new DetailBg(-1493716));
        int px = shopPage.px(5.0f);
        linearLayout.setPadding(px, px, px, px);
        linearLayout.addView(shopPage.home.offerBody(offer, new Runnable() { // from class: ru.stalker.cop.ShopPage$$ExternalSyntheticLambda51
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
            text2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.ShopPage$$ExternalSyntheticLambda52
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    ShopPage.this.m2952lambda$openOfferDetail$32$rustalkercopShopPage(iArr, text, buyButton, offerItem, view2);
                }
            });
            shopPage = this;
            View.OnClickListener onClickListener = new View.OnClickListener() { // from class: ru.stalker.cop.ShopPage$$ExternalSyntheticLambda53
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    ShopPage.this.m2953lambda$openOfferDetail$33$rustalkercopShopPage(iArr, offerItem, text, buyButton, view2);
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
        buyButton.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.ShopPage$$ExternalSyntheticLambda54
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                ShopPage.this.m2954lambda$openOfferDetail$34$rustalkercopShopPage(item, iArr, buyButton, view2);
            }
        });
        linearLayout2.addView(buyButton, new LinearLayout.LayoutParams(0, TAB_KITS, 1.0f));
        linearLayout.addView(linearLayout2);
        if (offer.kind == 0) {
            str = shopPage.host.inGame() ? "Появится в рюкзаке, когда вернётесь в игру" : "Придёт в рюкзак, как только вы войдёте в игру";
        } else {
            str = shopPage.host.inGame() ? "Сработает, когда вернётесь в игру" : "Сработает, как только вы войдёте в игру";
        }
        TextView text4 = shopPage.text(str.concat(" · сохранитесь после доставки: купленное хранится в сохранении игры"), 11.5f, -6646140, false);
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

    /* renamed from: lambda$openOfferDetail$31$ru-stalker-cop-ShopPage, reason: not valid java name */
    /* synthetic */ void m2951lambda$openOfferDetail$31$rustalkercopShopPage(View view) {
        closeDetail();
    }

    /* renamed from: lambda$openOfferDetail$32$ru-stalker-cop-ShopPage, reason: not valid java name */
    /* synthetic */ void m2952lambda$openOfferDetail$32$rustalkercopShopPage(int[] iArr, TextView textView, TextView textView2, Item item, View view) {
        int i = iArr[0];
        if (i > 1) {
            int i2 = i - 1;
            iArr[0] = i2;
            textView.setText(String.valueOf(i2));
            setBuyText(textView2, item, iArr[0]);
        }
    }

    /* renamed from: lambda$openOfferDetail$33$ru-stalker-cop-ShopPage, reason: not valid java name */
    /* synthetic */ void m2953lambda$openOfferDetail$33$rustalkercopShopPage(int[] iArr, Item item, TextView textView, TextView textView2, View view) {
        if (iArr[0] < item.maxQty) {
            int i = iArr[0] + 1;
            iArr[0] = i;
            textView.setText(String.valueOf(i));
            setBuyText(textView2, item, iArr[0]);
        }
    }

    /* renamed from: lambda$openOfferDetail$34$ru-stalker-cop-ShopPage, reason: not valid java name */
    /* synthetic */ void m2954lambda$openOfferDetail$34$rustalkercopShopPage(Item item, int[] iArr, TextView textView, View view) {
        m2918lambda$buy$42$rustalkercopShopPage(item, iArr[0], textView);
    }

    private MercPanel.Host mercHost() {
        return new MercPanel.Host() { // from class: ru.stalker.cop.ShopPage.5
            @Override // ru.stalker.cop.MercPanel.Host
            public long balance() {
                return ShopPage.this.balance;
            }

            @Override // ru.stalker.cop.MercPanel.Host
            public void balanceChanged(long j, long j2) {
                ShopPage.this.balance = j2;
                if (j >= 0 && j != j2) {
                    ShopPage.this.balanceChip.animateTo(j, j2);
                } else {
                    ShopPage.this.balanceChip.set(j2);
                }
            }

            @Override // ru.stalker.cop.MercPanel.Host
            public void toast(String str, boolean z) {
                ShopPage.this.showToast(str, z);
            }

            @Override // ru.stalker.cop.MercPanel.Host
            public void topup() {
                ShopPage.this.openTopup();
            }

            @Override // ru.stalker.cop.MercPanel.Host
            public boolean inGame() {
                return ShopPage.this.host.inGame();
            }

            @Override // ru.stalker.cop.MercPanel.Host
            public File shopDir() {
                return ShopPage.this.host.shopDir();
            }

            @Override // ru.stalker.cop.MercPanel.Host
            public String wallet() {
                return ShopPage.this.host.wallet();
            }

            @Override // ru.stalker.cop.MercPanel.Host
            public void bought(String str, String str2, int i) {
                ShopPage.this.host.bought(str, str2, i);
            }

            @Override // ru.stalker.cop.MercPanel.Host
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
        view.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.ShopPage$$ExternalSyntheticLambda1
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                ShopPage.this.m2946lambda$openDetail$35$rustalkercopShopPage(view2);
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
        text.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.ShopPage$$ExternalSyntheticLambda2
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                ShopPage.this.m2947lambda$openDetail$36$rustalkercopShopPage(view2);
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
        scroll.setVerticalScrollBarEnabled(false);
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
        TextView text4 = shopPage.text(kind + str, 12.5f, -2082512, true);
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
            TextView text5 = shopPage.text(item2.desc, 12.5f, -4672350, false);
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
            text7.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.ShopPage$$ExternalSyntheticLambda3
                @Override // android.view.View.OnClickListener
                public final void onClick(View view3) {
                    ShopPage.this.m2948lambda$openDetail$37$rustalkercopShopPage(iArr2, text6, buyButton, item2, view3);
                }
            });
            shopPage = this;
            item2 = item;
            textView = buyButton;
            text8.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.ShopPage$$ExternalSyntheticLambda4
                @Override // android.view.View.OnClickListener
                public final void onClick(View view3) {
                    ShopPage.this.m2949lambda$openDetail$38$rustalkercopShopPage(iArr2, item2, text6, buyButton, view3);
                }
            });
            LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(TAB_KITS, TAB_KITS);
            layoutParams4.rightMargin = shopPage.px(10.0f);
            linearLayout3.addView(linearLayout4, layoutParams4);
            i = 1;
        }
        shopPage.setBuyText(textView, item2, i);
        textView.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.ShopPage$$ExternalSyntheticLambda5
            @Override // android.view.View.OnClickListener
            public final void onClick(View view3) {
                ShopPage.this.m2950lambda$openDetail$39$rustalkercopShopPage(item2, iArr2, textView, view3);
            }
        });
        linearLayout3.addView(textView, new LinearLayout.LayoutParams(0, TAB_KITS, 1.0f));
        linearLayout.addView(linearLayout3);
        TextView text9 = shopPage.text(shopPage.host.inGame() ? "Появится в рюкзаке, когда вернётесь в игру · сохранитесь после доставки: купленное хранится в сохранении игры" : "Придёт в рюкзак, как только вы войдёте в игру · сохранитесь после доставки: купленное хранится в сохранении игры", 11.5f, -6646140, false);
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

    /* renamed from: lambda$openDetail$35$ru-stalker-cop-ShopPage, reason: not valid java name */
    /* synthetic */ void m2946lambda$openDetail$35$rustalkercopShopPage(View view) {
        closeDetail();
    }

    /* renamed from: lambda$openDetail$36$ru-stalker-cop-ShopPage, reason: not valid java name */
    /* synthetic */ void m2947lambda$openDetail$36$rustalkercopShopPage(View view) {
        closeDetail();
    }

    /* renamed from: lambda$openDetail$37$ru-stalker-cop-ShopPage, reason: not valid java name */
    /* synthetic */ void m2948lambda$openDetail$37$rustalkercopShopPage(int[] iArr, TextView textView, TextView textView2, Item item, View view) {
        int i = iArr[0];
        if (i > 1) {
            int i2 = i - 1;
            iArr[0] = i2;
            textView.setText(String.valueOf(i2));
            setBuyText(textView2, item, iArr[0]);
        }
    }

    /* renamed from: lambda$openDetail$38$ru-stalker-cop-ShopPage, reason: not valid java name */
    /* synthetic */ void m2949lambda$openDetail$38$rustalkercopShopPage(int[] iArr, Item item, TextView textView, TextView textView2, View view) {
        if (iArr[0] < Math.min(10, item.maxQty)) {
            int i = iArr[0] + 1;
            iArr[0] = i;
            textView.setText(String.valueOf(i));
            setBuyText(textView2, item, iArr[0]);
        }
    }

    /* renamed from: lambda$openDetail$39$ru-stalker-cop-ShopPage, reason: not valid java name */
    /* synthetic */ void m2950lambda$openDetail$39$rustalkercopShopPage(Item item, int[] iArr, TextView textView, View view) {
        m2918lambda$buy$42$rustalkercopShopPage(item, iArr[0], textView);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void closeDetail() {
        if (this.detailLayer.getVisibility() != 0 || this.detailLayer.getChildCount() < 2) {
            return;
        }
        View childAt = this.detailLayer.getChildAt(0);
        View childAt2 = this.detailLayer.getChildAt(1);
        childAt.animate().alpha(0.0f).setDuration(160L).start();
        childAt2.animate().translationX(childAt2.getWidth()).setDuration(200L).setInterpolator(new DecelerateInterpolator()).withEndAction(new Runnable() { // from class: ru.stalker.cop.ShopPage$$ExternalSyntheticLambda34
            @Override // java.lang.Runnable
            public final void run() {
                ShopPage.this.m2926lambda$closeDetail$40$rustalkercopShopPage();
            }
        }).start();
    }

    /* renamed from: lambda$closeDetail$40$ru-stalker-cop-ShopPage, reason: not valid java name */
    /* synthetic */ void m2926lambda$closeDetail$40$rustalkercopShopPage() {
        this.detailLayer.setVisibility(CAT_GEAR);
        this.detailLayer.removeAllViews();
        this.detailStage = null;
    }

    private void setBuyText(TextView textView, Item item, int i) {
        long j = item.price * i;
        SpannableStringBuilder spannableStringBuilder = new SpannableStringBuilder();
        if (this.shopSoon) {
            textView.setText("Скоро в продаже");
            return;
        }
        if (j == 0) {
            textView.setText("Взять бесплатно");
            return;
        }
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
    public void m2918lambda$buy$42$rustalkercopShopPage(final Item item, final int i, final TextView textView) {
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
                downloadThen(packToGet, textView, new Runnable() { // from class: ru.stalker.cop.ShopPage$$ExternalSyntheticLambda15
                    @Override // java.lang.Runnable
                    public final void run() {
                        ShopPage.this.m2917lambda$buy$41$rustalkercopShopPage(item, i, textView);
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
        if (this.shopSoon) {
            showToast(SOON, false);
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
                    downloadThen(packToGet2, textView, new Runnable() { // from class: ru.stalker.cop.ShopPage$$ExternalSyntheticLambda16
                        @Override // java.lang.Runnable
                        public final void run() {
                            ShopPage.this.m2918lambda$buy$42$rustalkercopShopPage(item, i, textView);
                        }
                    });
                    return;
                }
                this.busy = true;
                textView.setText("Оформляем…");
                textView.setAlpha(0.7f);
                final File shopDir = this.host.shopDir();
                final String wallet = this.host.wallet();
                this.io.execute(new Runnable() { // from class: ru.stalker.cop.ShopPage$$ExternalSyntheticLambda17
                    @Override // java.lang.Runnable
                    public final void run() {
                        ShopPage.this.m2920lambda$buy$44$rustalkercopShopPage(wallet, item, i, shopDir, textView, j);
                    }
                });
                return;
            }
        }
        showToast("Нет связи с магазином. Проверьте интернет и откройте магазин ещё раз", false);
        loadServer();
    }

    /* renamed from: lambda$buy$44$ru-stalker-cop-ShopPage, reason: not valid java name */
    /* synthetic */ void m2920lambda$buy$44$rustalkercopShopPage(String str, final Item item, final int i, File file, final TextView textView, final long j) {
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
        this.ui.post(new Runnable() { // from class: ru.stalker.cop.ShopPage$$ExternalSyntheticLambda9
            @Override // java.lang.Runnable
            public final void run() {
                ShopPage.this.m2919lambda$buy$43$rustalkercopShopPage(textView, item, i, reply2, j);
            }
        });
    }

    /* renamed from: lambda$buy$43$ru-stalker-cop-ShopPage, reason: not valid java name */
    /* synthetic */ void m2919lambda$buy$43$rustalkercopShopPage(TextView textView, Item item, int i, ShopApi.Reply reply, long j) {
        this.busy = false;
        textView.setAlpha(1.0f);
        setBuyText(textView, item, i);
        if (reply == null) {
            showToast("Нет связи с магазином — жетоны не списаны", false);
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
            showToast("Кошелёк привязан к другому устройству — напишите в поддержку", false);
            return;
        }
        if (reply.code == 429) {
            showToast("Слишком часто — подождите минуту", false);
            return;
        }
        if (reply.code != 409) {
            showToast("Этот товар сейчас недоступен", false);
            return;
        }
        item.price = reply.body.optInt("price", item.price);
        setBuyText(textView, item, i);
        if (item.cat >= 0) {
            showCat(this.cat, this.sub, false);
        }
        showToast("Цена обновилась — проверьте и нажмите ещё раз", false);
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
        this.toast.animate().alpha(1.0f).translationY(0.0f).setDuration(260L).setInterpolator(new OvershootInterpolator(1.4f)).withEndAction(new Runnable() { // from class: ru.stalker.cop.ShopPage$$ExternalSyntheticLambda69
            @Override // java.lang.Runnable
            public final void run() {
                ShopPage.this.m2976lambda$showToast$46$rustalkercopShopPage();
            }
        }).start();
    }

    /* renamed from: lambda$showToast$45$ru-stalker-cop-ShopPage, reason: not valid java name */
    /* synthetic */ void m2975lambda$showToast$45$rustalkercopShopPage() {
        this.toast.setVisibility(CAT_GEAR);
    }

    /* renamed from: lambda$showToast$46$ru-stalker-cop-ShopPage, reason: not valid java name */
    /* synthetic */ void m2976lambda$showToast$46$rustalkercopShopPage() {
        this.toast.animate().alpha(0.0f).setStartDelay(2200L).setDuration(300L).withEndAction(new Runnable() { // from class: ru.stalker.cop.ShopPage$$ExternalSyntheticLambda27
            @Override // java.lang.Runnable
            public final void run() {
                ShopPage.this.m2975lambda$showToast$45$rustalkercopShopPage();
            }
        }).start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* renamed from: setBalance, reason: merged with bridge method [inline-methods] */
    public void m2961lambda$reload$5$rustalkercopShopPage(long j) {
        boolean z = j >= 0;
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

    /* renamed from: ru.stalker.cop.ShopPage$6, reason: invalid class name */
    class AnonymousClass6 implements Armory.Host {
        AnonymousClass6() {
        }

        @Override // ru.stalker.cop.Armory.Host
        public void history() {
            ShopPage.this.showHistory();
        }

        @Override // ru.stalker.cop.Armory.Host
        public List<Item> items() {
            return ShopPage.this.shown;
        }

        @Override // ru.stalker.cop.Armory.Host
        public Item item(String str) {
            Item item = (Item) ShopPage.this.bySection.get(str);
            if (item == null || ShopPage.this.serverPrices == null || !ShopPage.this.serverPrices.containsKey(str)) {
                return null;
            }
            return item;
        }

        @Override // ru.stalker.cop.Armory.Host
        public String[] cats() {
            return ShopPage.CATS;
        }

        @Override // ru.stalker.cop.Armory.Host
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

        @Override // ru.stalker.cop.Armory.Host
        public String kind(Item item) {
            return ShopPage.kind(item);
        }

        @Override // ru.stalker.cop.Armory.Host
        public List<Row> rows(Item item) {
            return ShopPage.this.rows(item);
        }

        @Override // ru.stalker.cop.Armory.Host
        public int pop(String str) {
            Integer num = (Integer) ShopPage.this.popMap.get(str);
            if (num == null) {
                return 0;
            }
            return num.intValue();
        }

        @Override // ru.stalker.cop.Armory.Host
        public List<String> together(String str) {
            List<String> list = (List) ShopPage.this.togetherMap.get(str);
            return list == null ? Collections.EMPTY_LIST : list;
        }

        @Override // ru.stalker.cop.Armory.Host
        public int bundleOff() {
            if (ShopPage.this.demo) {
                return 0;
            }
            return ShopPage.this.bundleOff;
        }

        @Override // ru.stalker.cop.Armory.Host
        public long balance() {
            return ShopPage.this.balance;
        }

        @Override // ru.stalker.cop.Armory.Host
        public int rubFor(long j) {
            return ShopPage.this.rubFor(j);
        }

        @Override // ru.stalker.cop.Armory.Host
        public void buy(Item item, int i, TextView textView) {
            ShopPage.this.m2918lambda$buy$42$rustalkercopShopPage(item, i, textView);
        }

        @Override // ru.stalker.cop.Armory.Host
        public void buyBundle(List<Item> list, int[] iArr, int i, TextView textView) {
            ShopPage.this.m2921lambda$buyBundle$49$rustalkercopShopPage(list, iArr, i, textView);
        }

        @Override // ru.stalker.cop.Armory.Host
        public void topupFor(Item item, int i) {
            ShopPage.this.pendingBuy = item;
            ShopPage.this.pendingQty = Math.max(1, i);
            ShopPage.this.openTopup();
        }

        @Override // ru.stalker.cop.Armory.Host
        public List<Item> bags() {
            return ShopPage.this.bagItems();
        }

        @Override // ru.stalker.cop.Armory.Host
        public int bagKg() {
            return Math.max(0, ShopPage.this.bagKg);
        }

        @Override // ru.stalker.cop.Armory.Host
        public boolean inGame() {
            return ShopPage.this.host.inGame();
        }

        @Override // ru.stalker.cop.Armory.Host
        public File gameDir() {
            return ShopPage.this.host.gameDir();
        }

        @Override // ru.stalker.cop.Armory.Host
        public String hit() {
            return ShopPage.this.hitSection;
        }

        @Override // ru.stalker.cop.Armory.Host
        public String download(String str) {
            ShopPacks.Pack packToGet = ShopPage.this.packToGet(str);
            if (packToGet == null) {
                return null;
            }
            return ShopPacks.mb(packToGet.gz());
        }

        @Override // ru.stalker.cop.Armory.Host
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

        @Override // ru.stalker.cop.Armory.Host
        public boolean oldPageAvailable(String str) {
            str.hashCode();
            switch (str) {
                case "services":
                    if (!ShopPage.this.services.isEmpty() || !ShopPage.this.peace.isEmpty()) {
                    }
                    break;
            }
            return false;
        }

        @Override // ru.stalker.cop.Armory.Host
        public void close() {
            ShopPage.this.closeArmory();
            ShopPage.this.host.close();
        }

        @Override // ru.stalker.cop.Armory.Host
        public List<String> popular() {
            return ShopPage.this.popular;
        }

        @Override // ru.stalker.cop.Armory.Host
        public JSONObject promo() {
            if (ShopPage.this.promos == null) {
                return null;
            }
            return ShopPage.this.promos.optJSONObject(0);
        }

        @Override // ru.stalker.cop.Armory.Host
        public int[][] packs() {
            return ShopPage.this.packs;
        }

        @Override // ru.stalker.cop.Armory.Host
        public void payPack(int i) {
            ShopPage.this.pendingBuy = null;
            ShopPage.this.topup("pack", i);
        }

        @Override // ru.stalker.cop.Armory.Host
        public String payNote() {
            return ShopPage.this.payNote;
        }

        @Override // ru.stalker.cop.Armory.Host
        public void daily(final boolean z, final Consumer<JSONObject> consumer) {
            final File shopDir = ShopPage.this.host.shopDir();
            final String wallet = ShopPage.this.host.wallet();
            ShopPage.this.io.execute(new Runnable() { // from class: ru.stalker.cop.ShopPage$6$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    ShopPage.AnonymousClass6.this.m2980lambda$daily$1$rustalkercopShopPage$6(z, wallet, shopDir, consumer);
                }
            });
        }

        /* renamed from: lambda$daily$1$ru-stalker-cop-ShopPage$6, reason: not valid java name */
        /* synthetic */ void m2980lambda$daily$1$rustalkercopShopPage$6(final boolean z, String str, File file, final Consumer consumer) {
            ShopApi.Reply reply;
            final JSONObject jSONObject = null;
            try {
                if (z) {
                    JSONObject jSONObject2 = new JSONObject();
                    jSONObject2.put("w", str);
                    jSONObject2.put("g", "cop");
                    reply = ShopApi.post(file, "daily", jSONObject2);
                } else {
                    reply = ShopApi.get(file, "daily?w=" + URLEncoder.encode(str, "UTF-8") + "&g=cop");
                }
            } catch (Exception unused) {
                reply = null;
            }
            if (reply != null && (reply.ok() || reply.code == 409)) {
                jSONObject = reply.body;
            }
            ShopPage.this.ui.post(new Runnable() { // from class: ru.stalker.cop.ShopPage$6$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    ShopPage.AnonymousClass6.this.m2979lambda$daily$0$rustalkercopShopPage$6(consumer, jSONObject, z);
                }
            });
        }

        /* renamed from: lambda$daily$0$ru-stalker-cop-ShopPage$6, reason: not valid java name */
        /* synthetic */ void m2979lambda$daily$0$rustalkercopShopPage$6(Consumer consumer, JSONObject jSONObject, boolean z) {
            consumer.accept(jSONObject);
            if (z && jSONObject != null && jSONObject.has("got")) {
                ShopPage.this.refreshWallet(true);
            }
        }

        @Override // ru.stalker.cop.Armory.Host
        public List<ShopHome.Offer> kits() {
            return ShopPage.this.kits;
        }

        @Override // ru.stalker.cop.Armory.Host
        public List<ShopHome.Offer> services() {
            return ShopPage.this.services;
        }

        @Override // ru.stalker.cop.Armory.Host
        public List<ShopHome.Offer> peace() {
            return ShopPage.this.peace;
        }

        @Override // ru.stalker.cop.Armory.Host
        public Item offerItem(ShopHome.Offer offer) {
            return ShopPage.this.offerItem(offer);
        }

        @Override // ru.stalker.cop.Armory.Host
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

    private void parseArmory(JSONObject jSONObject, final File file) {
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
        this.ui.post(new Runnable() { // from class: ru.stalker.cop.ShopPage$$ExternalSyntheticLambda19
            @Override // java.lang.Runnable
            public final void run() {
                ShopPage.this.m2958lambda$parseArmory$47$rustalkercopShopPage(file, hashMap, hashMap2, optInt, arrayList, arrayList2);
            }
        });
    }

    /* renamed from: lambda$parseArmory$47$ru-stalker-cop-ShopPage, reason: not valid java name */
    /* synthetic */ void m2958lambda$parseArmory$47$rustalkercopShopPage(File file, Map map, Map map2, int i, List list, List list2) {
        if (sameDir(file)) {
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
        boolean z = i != i2;
        this.bagKg = i;
        final File shopDir = this.host.shopDir();
        if (shopDir != null) {
            this.io.execute(new Runnable() { // from class: ru.stalker.cop.ShopPage$$ExternalSyntheticLambda32
                @Override // java.lang.Runnable
                public final void run() {
                    ShopPage.lambda$setBagKg$48(shopDir, i);
                }
            });
        }
        if (z) {
            this.armory.dataChanged();
        }
    }

    static /* synthetic */ void lambda$setBagKg$48(File file, int i) {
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
        m2918lambda$buy$42$rustalkercopShopPage(item, i, new TextView(this.ctx));
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* renamed from: buyBundle, reason: merged with bridge method [inline-methods] */
    public void m2921lambda$buyBundle$49$rustalkercopShopPage(final List<Item> list, final int[] iArr, final int i, final TextView textView) {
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
                        downloadThen(packToGet, textView, new Runnable() { // from class: ru.stalker.cop.ShopPage$$ExternalSyntheticLambda13
                            @Override // java.lang.Runnable
                            public final void run() {
                                ShopPage.this.m2921lambda$buyBundle$49$rustalkercopShopPage(list, iArr, i, textView);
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
                this.io.execute(new Runnable() { // from class: ru.stalker.cop.ShopPage$$ExternalSyntheticLambda14
                    @Override // java.lang.Runnable
                    public final void run() {
                        ShopPage.this.m2923lambda$buyBundle$51$rustalkercopShopPage(wallet, list, iArr, i, shopDir, textView, text);
                    }
                });
                return;
            }
        }
        showToast("Нет связи с магазином. Проверьте интернет и откройте магазин ещё раз", false);
    }

    /* renamed from: lambda$buyBundle$51$ru-stalker-cop-ShopPage, reason: not valid java name */
    /* synthetic */ void m2923lambda$buyBundle$51$rustalkercopShopPage(String str, final List list, int[] iArr, final int i, File file, final TextView textView, final CharSequence charSequence) {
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
        this.ui.post(new Runnable() { // from class: ru.stalker.cop.ShopPage$$ExternalSyntheticLambda26
            @Override // java.lang.Runnable
            public final void run() {
                ShopPage.this.m2922lambda$buyBundle$50$rustalkercopShopPage(textView, charSequence, reply2, i, list);
            }
        });
    }

    /* renamed from: lambda$buyBundle$50$ru-stalker-cop-ShopPage, reason: not valid java name */
    /* synthetic */ void m2922lambda$buyBundle$50$rustalkercopShopPage(TextView textView, CharSequence charSequence, ShopApi.Reply reply, int i, List list) {
        this.busy = false;
        textView.setAlpha(1.0f);
        textView.setText(charSequence);
        if (reply == null) {
            showToast("Нет связи с магазином — жетоны не списаны", false);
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
                showToast("Цены обновились — проверьте комплект и нажмите ещё раз", false);
                loadServer();
                return;
            } else if (reply.code == 429) {
                showToast("Слишком часто — подождите минуту", false);
                return;
            } else if (reply.code == 403) {
                showToast("Кошелёк привязан к другому устройству — напишите в поддержку", false);
                return;
            } else {
                showToast("Комплект сейчас недоступен — вещи можно купить по одной", false);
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
        this.io.execute(new Runnable() { // from class: ru.stalker.cop.ShopPage$$ExternalSyntheticLambda29
            @Override // java.lang.Runnable
            public final void run() {
                ShopPage.this.m2925lambda$checkDogon$53$rustalkercopShopPage(shopDir, wallet);
            }
        });
    }

    /* renamed from: lambda$checkDogon$53$ru-stalker-cop-ShopPage, reason: not valid java name */
    /* synthetic */ void m2925lambda$checkDogon$53$rustalkercopShopPage(File file, String str) {
        ShopApi.Reply reply;
        try {
            reply = ShopApi.get(file, "dogon?w=" + URLEncoder.encode(str, "UTF-8"));
        } catch (Exception unused) {
            reply = null;
        }
        if (reply != null && reply.ok() && reply.body.optBoolean("offer")) {
            final int optInt = reply.body.optInt("bonus", 30);
            final String format = new SimpleDateFormat("HH:mm", new Locale("ru")).format(new Date(reply.body.optLong("until", System.currentTimeMillis())));
            this.ui.post(new Runnable() { // from class: ru.stalker.cop.ShopPage$$ExternalSyntheticLambda56
                @Override // java.lang.Runnable
                public final void run() {
                    ShopPage.this.m2924lambda$checkDogon$52$rustalkercopShopPage(optInt, format);
                }
            });
        }
    }

    /* renamed from: lambda$checkDogon$52$ru-stalker-cop-ShopPage, reason: not valid java name */
    /* synthetic */ void m2924lambda$checkDogon$52$rustalkercopShopPage(int i, String str) {
        showToast("Ваш бонус +" + i + "% к любому пополнению — до " + str + " завтра", true);
    }

    void openSection(String str) {
        this.pendingSection = str;
        this.armoryAuto = false;
        if (this.tabs.isEmpty()) {
            return;
        }
        applySection();
    }

    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    private boolean applySection() {
        String str = this.pendingSection;
        if (str == null) {
            return false;
        }
        if (this.serverLoadedAt == 0 && !str.equals("home")) {
            return false;
        }
        this.pendingSection = null;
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
                if (this.bagDefs.isEmpty()) {
                    openArmoryCat(102);
                    break;
                } else {
                    showPage(1);
                    openArmoryCat(100);
                    break;
                }
            case 1:
                showPage(1);
                openArmoryCat(102);
                break;
            case 2:
                showPage(1);
                openArmoryCat(103);
                break;
            case 3:
                showPage(1);
                openArmoryCat(this.mercPanel.ready() ? 105 : 102);
                break;
            case 4:
                openArmoryCat(102);
                this.ui.post(new Runnable() { // from class: ru.stalker.cop.ShopPage$$ExternalSyntheticLambda57
                    @Override // java.lang.Runnable
                    public final void run() {
                        ShopPage.this.openTopup();
                    }
                });
                break;
            case CAT_NADE /* 5 */:
                showPage(1);
                openArmoryCat(104);
                break;
            default:
                for (String[] strArr : SECTION_CATS) {
                    if (strArr[0].equals(str)) {
                        for (CatTab catTab : this.tabs) {
                            if (catTab.idx >= 0) {
                                int i = catTab.idx;
                                String[] strArr2 = CATS;
                                if (i < strArr2.length && strArr2[catTab.idx].equals(strArr[1])) {
                                    this.mercShown = false;
                                    showPage(1);
                                    openArmoryCat(catTab.idx);
                                    break;
                                }
                            }
                        }
                    }
                }
                openArmoryCat(102);
                break;
        }
        return false;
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
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void dropTopupWeb() {
        TopupWeb topupWeb = this.topupWeb;
        if (topupWeb != null) {
            topupWeb.destroy();
            this.topupWeb = null;
        }
    }

    /* renamed from: ru.stalker.cop.ShopPage$7, reason: invalid class name */
    class AnonymousClass7 implements TopupWeb.Host {
        AnonymousClass7() {
        }

        @Override // ru.stalker.cop.TopupWeb.Host
        public String context() {
            JSONObject jSONObject = new JSONObject();
            try {
                jSONObject.put("game", "cop");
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

        @Override // ru.stalker.cop.TopupWeb.Host
        public void get(final String str, final TopupWeb.Reply reply) {
            final File shopDir = ShopPage.this.host.shopDir();
            ShopPage.this.io.execute(new Runnable() { // from class: ru.stalker.cop.ShopPage$7$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    ShopPage.AnonymousClass7.this.m2981lambda$get$1$rustalkercopShopPage$7(shopDir, str, reply);
                }
            });
        }

        /* renamed from: lambda$get$1$ru-stalker-cop-ShopPage$7, reason: not valid java name */
        /* synthetic */ void m2981lambda$get$1$rustalkercopShopPage$7(File file, String str, final TopupWeb.Reply reply) {
            final ShopApi.Reply reply2;
            try {
                reply2 = ShopApi.get(file, str);
            } catch (Exception unused) {
                reply2 = null;
            }
            ShopPage.this.ui.post(new Runnable() { // from class: ru.stalker.cop.ShopPage$7$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    TopupWeb.Reply.this.reply(r3 == null ? 0 : r1.code, (r3 == null || r3.body == null) ? null : reply2.body.toString());
                }
            });
        }

        @Override // ru.stalker.cop.TopupWeb.Host
        public void pay(String str, int i) {
            ShopPage.this.topup(str, i);
        }

        @Override // ru.stalker.cop.TopupWeb.Host
        public void custom() {
            ShopPage.this.dropTopupWeb();
            ShopPage.this.openCustom();
        }

        @Override // ru.stalker.cop.TopupWeb.Host
        public void close() {
            ShopPage.this.closeTopup();
        }

        @Override // ru.stalker.cop.TopupWeb.Host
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
        if (this.shopSoon) {
            showToast(SOON, false);
            return;
        }
        if (openTopupWeb()) {
            return;
        }
        this.topupLayer.removeAllViews();
        View view = new View(this.ctx);
        view.setBackgroundColor(-939524096);
        view.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.ShopPage$$ExternalSyntheticLambda6
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                ShopPage.this.m2955lambda$openTopup$54$rustalkercopShopPage(view2);
            }
        });
        this.topupLayer.addView(view, new FrameLayout.LayoutParams(TAB_HOME, TAB_HOME));
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        boolean z = true;
        linearLayout.setOrientation(1);
        linearLayout.setClickable(true);
        linearLayout.setBackground(new DetailBg(-2082512));
        linearLayout.setPadding(px(20.0f), px(14.0f), px(20.0f), px(14.0f));
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        TextView text = text("ПОПОЛНЕНИЕ", 20.0f, -1252408, true);
        text.setLetterSpacing(0.14f);
        linearLayout2.addView(text, new LinearLayout.LayoutParams(0, TAB_KITS, 1.0f));
        TextView text2 = text("✕", 17.0f, -1252408, true);
        text2.setGravity(17);
        text2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.ShopPage$$ExternalSyntheticLambda7
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                ShopPage.this.m2956lambda$openTopup$55$rustalkercopShopPage(view2);
            }
        });
        linearLayout2.addView(text2, new LinearLayout.LayoutParams(px(36.0f), px(36.0f)));
        linearLayout.addView(linearLayout2);
        linearLayout.addView(text("Жетоны тратятся в магазине и не сгорают. Баланс привязан к этому телефону.", 12.5f, -6646140, false));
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
            packTile.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.ShopPage$$ExternalSyntheticLambda8
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    ShopPage.this.m2957lambda$openTopup$56$rustalkercopShopPage(z2, i, view2);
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
        TextView text3 = text(str + "кошелёк " + this.host.wallet().substring(0, CAT_GEAR), 12.0f, -7567243, false);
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

    /* renamed from: lambda$openTopup$54$ru-stalker-cop-ShopPage, reason: not valid java name */
    /* synthetic */ void m2955lambda$openTopup$54$rustalkercopShopPage(View view) {
        closeTopup();
    }

    /* renamed from: lambda$openTopup$55$ru-stalker-cop-ShopPage, reason: not valid java name */
    /* synthetic */ void m2956lambda$openTopup$55$rustalkercopShopPage(View view) {
        closeTopup();
    }

    /* renamed from: lambda$openTopup$56$ru-stalker-cop-ShopPage, reason: not valid java name */
    /* synthetic */ void m2957lambda$openTopup$56$rustalkercopShopPage(boolean z, int i, View view) {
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
        view.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.ShopPage$$ExternalSyntheticLambda35
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                ShopPage.this.m2941lambda$openCustom$57$rustalkercopShopPage(view2);
            }
        });
        this.topupLayer.addView(view, new FrameLayout.LayoutParams(TAB_HOME, TAB_HOME));
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        linearLayout.setClickable(true);
        linearLayout.setBackground(new DetailBg(-2082512));
        linearLayout.setPadding(px(20.0f), px(10.0f), px(14.0f), px(12.0f));
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        TextView text = text("СВОЯ СУММА", 18.0f, -1252408, true);
        text.setLetterSpacing(0.14f);
        linearLayout2.addView(text, new LinearLayout.LayoutParams(0, TAB_KITS, 1.0f));
        TextView text2 = text("✕", 17.0f, -1252408, true);
        text2.setGravity(17);
        text2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.ShopPage$$ExternalSyntheticLambda36
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                ShopPage.this.m2942lambda$openCustom$58$rustalkercopShopPage(view2);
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
        gradientDrawable.setStroke(px(1.5f), SettingsWidgets.alpha(-2082512, 0.8f));
        editText.setBackground(gradientDrawable);
        editText.setPadding(px(14.0f), px(4.0f), px(10.0f), px(4.0f));
        linearLayout3.addView(editText, new LinearLayout.LayoutParams(px(130.0f), px(48.0f)));
        View text3 = text("₽", 24.0f, -1252408, true);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(TAB_KITS, TAB_KITS);
        layoutParams.leftMargin = px(8.0f);
        linearLayout3.addView(text3, layoutParams);
        final TextView text4 = text("", 16.0f, -892840, true);
        text4.setMaxLines(2);
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(0, TAB_KITS, 1.0f);
        layoutParams2.leftMargin = px(14.0f);
        linearLayout3.addView(text4, layoutParams2);
        final TextView text5 = text("ОПЛАТИТЬ", 16.0f, -15066604, true);
        text5.setLetterSpacing(0.1f);
        text5.setGravity(17);
        text5.setBackground(new GradientDrawable(GradientDrawable.Orientation.TOP_BOTTOM, new int[]{-892840, -5234406}) { // from class: ru.stalker.cop.ShopPage.8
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
        View text6 = text(sb.toString(), 12.0f, -6646140, false);
        LinearLayout.LayoutParams layoutParams5 = new LinearLayout.LayoutParams(TAB_HOME, TAB_KITS);
        layoutParams5.topMargin = px(8.0f);
        linearLayout.addView(text6, layoutParams5);
        final Runnable runnable = new Runnable() { // from class: ru.stalker.cop.ShopPage$$ExternalSyntheticLambda37
            @Override // java.lang.Runnable
            public final void run() {
                ShopPage.this.m2943lambda$openCustom$59$rustalkercopShopPage(editText, text5, text4);
            }
        };
        editText.addTextChangedListener(new TextWatcher() { // from class: ru.stalker.cop.ShopPage.9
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
        final Runnable runnable2 = new Runnable() { // from class: ru.stalker.cop.ShopPage$$ExternalSyntheticLambda38
            @Override // java.lang.Runnable
            public final void run() {
                ShopPage.this.m2944lambda$openCustom$60$rustalkercopShopPage(editText);
            }
        };
        text5.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.ShopPage$$ExternalSyntheticLambda39
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                runnable2.run();
            }
        });
        editText.setOnEditorActionListener(new TextView.OnEditorActionListener() { // from class: ru.stalker.cop.ShopPage$$ExternalSyntheticLambda40
            @Override // android.widget.TextView.OnEditorActionListener
            public final boolean onEditorAction(TextView textView, int i, KeyEvent keyEvent) {
                return ShopPage.lambda$openCustom$62(runnable2, textView, i, keyEvent);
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
        editText.postDelayed(new Runnable() { // from class: ru.stalker.cop.ShopPage$$ExternalSyntheticLambda41
            @Override // java.lang.Runnable
            public final void run() {
                ShopPage.this.m2945lambda$openCustom$63$rustalkercopShopPage(editText);
            }
        }, 150L);
    }

    /* renamed from: lambda$openCustom$57$ru-stalker-cop-ShopPage, reason: not valid java name */
    /* synthetic */ void m2941lambda$openCustom$57$rustalkercopShopPage(View view) {
        hideKeyboard();
        openTopup();
    }

    /* renamed from: lambda$openCustom$58$ru-stalker-cop-ShopPage, reason: not valid java name */
    /* synthetic */ void m2942lambda$openCustom$58$rustalkercopShopPage(View view) {
        hideKeyboard();
        openTopup();
    }

    /* renamed from: lambda$openCustom$59$ru-stalker-cop-ShopPage, reason: not valid java name */
    /* synthetic */ void m2943lambda$openCustom$59$rustalkercopShopPage(EditText editText, TextView textView, TextView textView2) {
        String str;
        String fmt;
        StringBuilder sb;
        int parseRub = parseRub(editText.getText().toString());
        boolean z = parseRub >= this.customMin && parseRub <= this.customMax;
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
        textView2.setTextColor(-892840);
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

    /* renamed from: lambda$openCustom$60$ru-stalker-cop-ShopPage, reason: not valid java name */
    /* synthetic */ void m2944lambda$openCustom$60$rustalkercopShopPage(EditText editText) {
        int parseRub = parseRub(editText.getText().toString());
        if (parseRub < this.customMin || parseRub > this.customMax) {
            return;
        }
        hideKeyboard();
        topup("rub", parseRub);
    }

    static /* synthetic */ boolean lambda$openCustom$62(Runnable runnable, TextView textView, int i, KeyEvent keyEvent) {
        if (i != CAT_ADDON) {
            return false;
        }
        runnable.run();
        return true;
    }

    /* renamed from: lambda$openCustom$63$ru-stalker-cop-ShopPage, reason: not valid java name */
    /* synthetic */ void m2945lambda$openCustom$63$rustalkercopShopPage(EditText editText) {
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
            showToast("Пробная витрина — оплата отключена", false);
            return;
        }
        if (this.serverPrices != null && !this.payReady) {
            showToast("Оплата скоро заработает", false);
            return;
        }
        this.busy = true;
        final File shopDir = this.host.shopDir();
        final String wallet = this.host.wallet();
        showToast("Открываем оплату…", true);
        this.io.execute(new Runnable() { // from class: ru.stalker.cop.ShopPage$$ExternalSyntheticLambda42
            @Override // java.lang.Runnable
            public final void run() {
                ShopPage.this.m2978lambda$topup$65$rustalkercopShopPage(wallet, str, i, shopDir);
            }
        });
    }

    /* renamed from: lambda$topup$65$ru-stalker-cop-ShopPage, reason: not valid java name */
    /* synthetic */ void m2978lambda$topup$65$rustalkercopShopPage(final String str, String str2, int i, File file) {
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
        this.ui.post(new Runnable() { // from class: ru.stalker.cop.ShopPage$$ExternalSyntheticLambda55
            @Override // java.lang.Runnable
            public final void run() {
                ShopPage.this.m2977lambda$topup$64$rustalkercopShopPage(reply, str);
            }
        });
    }

    /* renamed from: lambda$topup$64$ru-stalker-cop-ShopPage, reason: not valid java name */
    /* synthetic */ void m2977lambda$topup$64$rustalkercopShopPage(ShopApi.Reply reply, String str) {
        this.busy = false;
        String str2 = "";
        if (reply != null && reply.ok()) {
            str2 = reply.body.optString("url", "");
        }
        if (str2.startsWith("https://")) {
            this.host.openPay(str2, reply.body.optString("title", "Оплата жетонов"));
            scheduleDogon(str);
            if (reply.body.optInt("bonus", 0) > 0) {
                showToast("Бонус +" + reply.body.optInt("bonus") + "% — жетонов придёт больше", false);
            }
            this.awaitTopupUntil = System.currentTimeMillis() + 1800000;
            this.ui.removeCallbacks(this.topupPoll);
            this.ui.postDelayed(this.topupPoll, 4000L);
            return;
        }
        if (reply != null && reply.code == 503) {
            showToast("Оплата скоро заработает", false);
            return;
        }
        if (reply != null && reply.code == 400 && "amount".equals(reply.body.optString("error"))) {
            showToast("Сумма — от " + fmt(this.customMin) + " до " + fmt(this.customMax) + " ₽", false);
            return;
        }
        if (reply != null && reply.code == 429) {
            showToast("Слишком много попыток оплаты — подождите несколько минут", false);
            return;
        }
        if (reply != null && reply.code == 403) {
            showToast("Кошелёк привязан к другому устройству — напишите в поддержку", false);
            return;
        }
        if (reply == null) {
            showToast(PayActivity.vpnActive(this.ctx) ? "Нет связи с магазином. Выключите ВПН и попробуйте ещё раз" : "Нет связи с магазином. Проверьте интернет и попробуйте ещё раз", false);
        } else if (reply.code == 400 && reply.body != null && "used".equals(reply.body.optString("starter"))) {
            showToast("Стартовый набор — только для первого пополнения", false);
        } else {
            showToast("Не получилось открыть оплату — попробуйте ещё раз", false);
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
        this.topupLayer.animate().alpha(0.0f).setDuration(150L).withEndAction(new Runnable() { // from class: ru.stalker.cop.ShopPage$$ExternalSyntheticLambda28
            @Override // java.lang.Runnable
            public final void run() {
                ShopPage.this.m2927lambda$closeTopup$66$rustalkercopShopPage();
            }
        }).start();
    }

    /* renamed from: lambda$closeTopup$66$ru-stalker-cop-ShopPage, reason: not valid java name */
    /* synthetic */ void m2927lambda$closeTopup$66$rustalkercopShopPage() {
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
                    arrayList.add(new Row("Урон", "×" + fmt2(item.num("k_hit")), Math.min(1.0f, item.num("k_hit") / 2.0f), -2082512));
                }
                if (item.str("k_pierce") != null) {
                    arrayList.add(new Row("Бронебойность", "×" + fmt2(item.num("k_pierce")), Math.min(1.0f, item.num("k_pierce") / 2.0f), -2082512));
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
                    addEffect(arrayList, item, "eat_health", "Здоровье", false);
                    addEffect(arrayList, item, "wounds_heal_perc", "Кровотечение", false);
                    addEffect(arrayList, item, "eat_radiation", "Радиация", true);
                    addEffect(arrayList, item, "eat_satiety", "Сытость", false);
                    addEffect(arrayList, item, "eat_power", "Выносливость", false);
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
                            float num4 = item.num(strArr6[0]);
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
                arrayList.add(new Row("Урон", String.valueOf(Math.round(num5 * 100.0f)), Math.min(1.0f, num5 / 2.5f), -2082512));
                return arrayList;
            }
            arrayList.add(new Row("Урон", String.valueOf(Math.round(num5 * 100.0f)), frac(num5, maxOf(0, item.sub, "hit_power", false)), -2082512));
            float num6 = item.num("rpm");
            if (num6 > 0.0f) {
                arrayList.add(new Row("Скорострельность", Math.round(num6) + " в мин", frac(num6, maxOf(0, "rpm", false)), -2082512));
            }
            float num7 = item.num("fire_dispersion_base");
            if (item.str("fire_dispersion_base") != null) {
                float f = 1.0f / ((num7 * 3.5f) + 1.0f);
                int round3 = Math.round(f * 100.0f);
                StringBuilder sb = new StringBuilder();
                sb.append(round3);
                arrayList.add(new Row("Точность", sb.toString(), f, -2082512));
            }
            float num8 = item.num("cam_dispersion");
            if (item.str("cam_dispersion") != null) {
                float f2 = 1.0f / ((num8 * 2.5f) + 1.0f);
                int round4 = Math.round(f2 * 100.0f);
                StringBuilder sb2 = new StringBuilder();
                sb2.append(round4);
                arrayList.add(new Row("Устойчивость", sb2.toString(), f2, -2082512));
            }
            float num9 = item.num("fire_distance");
            if (num9 > 0.0f) {
                arrayList.add(new Row("Дальность", Math.round(num9) + " м", frac(num9, maxOf(0, "fire_distance", false)), -2082512));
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
            ShopPage.this.paint.setShader(new LinearGradient(0.0f, 0.0f, 0.0f, height, -14018023, -15724789, Shader.TileMode.CLAMP));
            canvas.drawRect(rectF, ShopPage.this.paint);
            RectF rectF2 = new RectF(rectF.left, rectF.top, rectF.right, f3);
            ShopPage.this.paint.setShader(new RadialGradient(rectF2.centerX(), rectF2.top + (rectF2.height() * 0.4f), rectF2.width() * 0.8f, new int[]{SettingsWidgets.alpha(i, 0.42f), SettingsWidgets.alpha(i, 0.12f), 0}, new float[]{0.0f, 0.5f, 1.0f}, Shader.TileMode.CLAMP));
            canvas.drawRect(rectF2, ShopPage.this.paint);
            ShopPage.this.paint.setShader(null);
            canvas.save();
            canvas.clipRect(rectF2);
            ShopPage.this.drawItem(canvas, this.it, rectF2.left + ShopPage.this.px(8.0f), rectF2.top + ShopPage.this.px(8.0f), rectF2.right - ShopPage.this.px(8.0f), rectF2.bottom - ShopPage.this.px(6.0f), Math.max(width, rectF2.height()) * 0.5f, 3.4f, false);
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
                this.nameLayout = StaticLayout.Builder.obtain(this.it.name, 0, this.it.name.length(), this.namePaint, Math.max(1, width2)).setMaxLines(2).setEllipsize(TextUtils.TruncateAt.END).setAlignment(Layout.Alignment.ALIGN_CENTER).setIncludePad(false).setLineSpacing(0.0f, 0.88f).build();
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
                ShopPage.this.paint.setColor(586639456);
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
            ofFloat.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: ru.stalker.cop.ShopPage$CatTab$$ExternalSyntheticLambda0
                @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                    ShopPage.CatTab.this.m2984lambda$setSel$0$rustalkercopShopPage$CatTab(valueAnimator);
                }
            });
            ofFloat.start();
        }

        /* renamed from: lambda$setSel$0$ru-stalker-cop-ShopPage$CatTab, reason: not valid java name */
        /* synthetic */ void m2984lambda$setSel$0$rustalkercopShopPage$CatTab(ValueAnimator valueAnimator) {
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
            this.lp.setColor(SettingsWidgets.mix(-5660276, -21336, this.selT));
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
            ofFloat.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: ru.stalker.cop.ShopPage$MercTab$$ExternalSyntheticLambda0
                @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                    ShopPage.MercTab.this.m2985lambda$setSel$0$rustalkercopShopPage$MercTab(valueAnimator);
                }
            });
            ofFloat.start();
        }

        /* renamed from: lambda$setSel$0$ru-stalker-cop-ShopPage$MercTab, reason: not valid java name */
        /* synthetic */ void m2985lambda$setSel$0$rustalkercopShopPage$MercTab(ValueAnimator valueAnimator) {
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
                ShopPage.this.paint.setColor(SettingsWidgets.alpha(-892840, (this.selT * 0.45f) + 0.55f));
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
            this.sub.setColor(SettingsWidgets.mix(-4158864, -892840, this.selT));
            canvas.drawText("отряд за жетоны", px5, f12 + ShopPage.this.px(13.0f), this.sub);
            float measureText = this.badge.measureText("НОВОЕ") + ShopPage.this.px(10.0f);
            float px6 = ShopPage.this.px(13.0f);
            float f13 = (f7 + f) - (px6 * f6);
            float f14 = px4 + (f / f4);
            float f15 = measureText / f4;
            RectF rectF2 = new RectF(f14 - f15, f13, f14 + f15, f13 + px6);
            ShopPage.this.paint.setColor(SettingsWidgets.alpha(-892840, (0.15f * sin) + 0.85f));
            float f16 = px6 / f4;
            canvas.drawRoundRect(rectF2, f16, f16, ShopPage.this.paint);
            canvas.drawText("НОВОЕ", rectF2.centerX(), rectF2.centerY() - ((this.badge.descent() + this.badge.ascent()) / f4), this.badge);
            ShopPage.this.paint.setStyle(Paint.Style.STROKE);
            ShopPage.this.paint.setStrokeWidth(ShopPage.this.px(this.selT + 1.0f));
            Paint paint = ShopPage.this.paint;
            float f17 = this.selT;
            paint.setColor(SettingsWidgets.alpha(f17 > 0.0f ? -892840 : -5225430, (Math.max(f17, sin * 0.4f) * f3) + f5));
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
            canvas.drawArc(new RectF(f - f8, f11, f, f12), 180.0f, 230.0f, false, ShopPage.this.paint);
            canvas.drawArc(new RectF(f, f11, f + f8, f12), -50.0f, 230.0f, false, ShopPage.this.paint);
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
            ofFloat.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: ru.stalker.cop.ShopPage$BalanceChip$$ExternalSyntheticLambda0
                @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                    ShopPage.BalanceChip.this.m2982lambda$animateTo$0$rustalkercopShopPage$BalanceChip(j, j2, valueAnimator);
                }
            });
            ofFloat.start();
            animate().scaleX(1.08f).scaleY(1.08f).setDuration(120L).withEndAction(new Runnable() { // from class: ru.stalker.cop.ShopPage$BalanceChip$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    ShopPage.BalanceChip.this.m2983lambda$animateTo$1$rustalkercopShopPage$BalanceChip();
                }
            }).start();
            if (ShopPage.this.mercPanel != null) {
                ShopPage.this.mercPanel.balanceUpdated();
            }
        }

        /* renamed from: lambda$animateTo$0$ru-stalker-cop-ShopPage$BalanceChip, reason: not valid java name */
        /* synthetic */ void m2982lambda$animateTo$0$rustalkercopShopPage$BalanceChip(long j, long j2, ValueAnimator valueAnimator) {
            this.shown = Math.round(j + ((j2 - j) * ((Float) valueAnimator.getAnimatedValue()).floatValue()));
            invalidate();
        }

        /* renamed from: lambda$animateTo$1$ru-stalker-cop-ShopPage$BalanceChip, reason: not valid java name */
        /* synthetic */ void m2983lambda$animateTo$1$rustalkercopShopPage$BalanceChip() {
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
                ShopPage.this.paint.setColor(653748320);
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
            ofFloat.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: ru.stalker.cop.ShopPage$Stats$$ExternalSyntheticLambda0
                @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                    ShopPage.Stats.this.m2986lambda$new$0$rustalkercopShopPage$Stats(valueAnimator);
                }
            });
            ofFloat.start();
        }

        /* renamed from: lambda$new$0$ru-stalker-cop-ShopPage$Stats, reason: not valid java name */
        /* synthetic */ void m2986lambda$new$0$rustalkercopShopPage$Stats(ValueAnimator valueAnimator) {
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
                    this.vp.setColor(row.color == -2082512 ? -1252408 : row.color);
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
            ShopPage.this.paint.setShader(new LinearGradient(0.0f, 0.0f, 0.0f, height, z ? -13757678 : -14540774, -15724789, Shader.TileMode.CLAMP));
            canvas2.drawRect(ShopPage.this.rf, ShopPage.this.paint);
            float f = width / 2.0f;
            ShopPage.this.paint.setShader(new RadialGradient(f, height * 0.3f, width * 0.75f, z ? 1442277472 : 821520480, 0, Shader.TileMode.CLAMP));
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
                ShopPage.this.paint.setColor(-563104);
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
            paint.setShader(new LinearGradient(0.0f, bounds.top, 0.0f, bounds.bottom, new int[]{SettingsWidgets.alpha(-1493716, 0.0f), SettingsWidgets.alpha(-1493716, 0.8f), SettingsWidgets.alpha(-1493716, 0.0f)}, (float[]) null, Shader.TileMode.CLAMP));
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
        paint.setShader(new LinearGradient(f, f2 - f3, f, f2 + f3, -34446, -5104106, Shader.TileMode.CLAMP));
        canvas.drawCircle(f, f2, f3, paint);
        paint.setShader(null);
        paint.setStyle(Paint.Style.STROKE);
        paint.setStrokeWidth(0.1f * f3);
        paint.setColor(-7727086);
        canvas.drawCircle(f, f2, 0.82f * f3, paint);
        paint.setStyle(Paint.Style.FILL);
        paint.setColor(-11924728);
        float f5 = 0.6f * f3;
        RectF rectF = new RectF(f - f5, f2 - f5, f + f5, f5 + f2);
        for (int i = 0; i < 3; i++) {
            canvas.drawArc(rectF, (i * 120) - 180, 60.0f, true, paint);
        }
        paint.setColor(-1554368);
        canvas.drawCircle(f, f2, 0.21f * f3, paint);
        paint.setColor(-11924728);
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

    static Bitmap composeIcon(Bitmap bitmap, int i, int i2, int i3, int i4, int i5, int[][] iArr) {
        Object obj;
        int i6 = i;
        int i7 = i4 * i6;
        int i8 = i5 * i6;
        Bitmap createBitmap = Bitmap.createBitmap(i7, i8, Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(createBitmap);
        int i9 = i2 * i6;
        int i10 = i3 * i6;
        int min = Math.min(i7, bitmap.getWidth() - i9);
        int min2 = Math.min(i8, bitmap.getHeight() - i10);
        Object obj2 = null;
        char c = 0;
        if (min > 0 && min2 > 0) {
            canvas.drawBitmap(bitmap, new Rect(i9, i10, i9 + min, i10 + min2), new Rect(0, 0, min, min2), (Paint) null);
        }
        if (iArr != null) {
            float f = i6 / 50.0f;
            int length = iArr.length;
            int i11 = 0;
            while (i11 < length) {
                int[] iArr2 = iArr[i11];
                int i12 = iArr2[c] * i6;
                int i13 = iArr2[1] * i6;
                int min3 = Math.min(iArr2[2] * i6, bitmap.getWidth() - i12);
                int min4 = Math.min(iArr2[3] * i6, bitmap.getHeight() - i13);
                if (i12 < 0 || i13 < 0 || min3 <= 0 || min4 <= 0) {
                    obj = obj2;
                } else {
                    float f2 = iArr2[4] * f;
                    float f3 = iArr2[CAT_NADE] * f;
                    Rect rect = new Rect(i12, i13, i12 + min3, i13 + min4);
                    RectF rectF = new RectF(f2, f3, min3 + f2, min4 + f3);
                    obj = null;
                    canvas.drawBitmap(bitmap, rect, rectF, (Paint) null);
                }
                i11++;
                i6 = i;
                obj2 = obj;
                c = 0;
            }
        }
        return createBitmap;
    }

    static int iconCell(Bitmap bitmap, int i, int i2) {
        int i3 = 1;
        while (i > 0 && i2 > 0 && i * 50 * i3 * 2 <= bitmap.getWidth() && i2 * 50 * i3 * 2 <= bitmap.getHeight()) {
            i3 *= 2;
        }
        return i3 * 50;
    }

    static Bitmap readDds(byte[] bArr) throws IOException {
        int i;
        int i2 = 128;
        if (bArr.length < 128 || bArr[0] != 68 || bArr[1] != 68 || bArr[2] != 83) {
            throw new IOException("не DDS");
        }
        int le32 = le32(bArr, 12);
        int le322 = le32(bArr, 16);
        int le323 = le32(bArr, 80);
        String str = new String(bArr, 84, 4, "US-ASCII");
        if (str.equals("DX10")) {
            int le324 = le32(bArr, 128);
            if (le324 == 71 || le324 == 72) {
                str = "DXT1";
            } else if (le324 == 74 || le324 == 75) {
                str = "DXT3";
            } else {
                str = (le324 == 77 || le324 == 78) ? "DXT5" : "?";
            }
            i2 = 148;
        }
        if (le322 <= 0 || le32 <= 0 || le322 > 8192 || le32 > 8192) {
            throw new IOException("размер " + le322 + "x" + le32);
        }
        int i3 = le322 * le32;
        int[] iArr = new int[i3];
        int i4 = 3;
        if ((le323 & 4) != 0) {
            if (str.equals("DXT1")) {
                i4 = 1;
            } else if (!str.equals("DXT3")) {
                i4 = str.equals("DXT5") ? CAT_NADE : 0;
            }
            if (i4 == 0) {
                throw new IOException("формат ".concat(str));
            }
            if (i2 + (((le322 + 3) / 4) * ((le32 + 3) / 4) * (i4 == 1 ? CAT_GEAR : 16)) > bArr.length) {
                throw new IOException("обрезан");
            }
            int i5 = i4;
            int i6 = i2;
            i = le322;
            dxt(bArr, i6, i, le32, iArr, i5);
        } else {
            int i7 = i2;
            i = le322;
            int le325 = le32(bArr, 88);
            int le326 = le32(bArr, 92);
            int le327 = le32(bArr, 96);
            int le328 = le32(bArr, 100);
            int le329 = le32(bArr, 104);
            int i8 = le325 / CAT_GEAR;
            if (i8 != 3 && i8 != 4) {
                throw new IOException("бит " + le325);
            }
            int i9 = i7;
            if (i7 + (i8 * le32 * i) > bArr.length) {
                throw new IOException("обрезан");
            }
            int i10 = 0;
            while (i10 < i3) {
                int i11 = 255;
                int i12 = (bArr[i9] & 255) | ((bArr[i9 + 1] & 255) << CAT_GEAR) | ((bArr[i9 + 2] & 255) << 16) | (i8 == 4 ? (bArr[i9 + 3] & 255) << 24 : 0);
                if (le329 != 0 && (le323 & 1) != 0) {
                    i11 = chan(i12, le329);
                }
                iArr[i10] = chan(i12, le328) | (i11 << 24) | (chan(i12, le326) << 16) | (chan(i12, le327) << CAT_GEAR);
                i10++;
                i9 += i8;
            }
        }
        return Bitmap.createBitmap(iArr, i, le32, Bitmap.Config.ARGB_8888);
    }

    private static int chan(int i, int i2) {
        if (i2 == 0) {
            return 0;
        }
        int numberOfTrailingZeros = Integer.numberOfTrailingZeros(i2);
        return (int) ((((i & i2) >>> numberOfTrailingZeros) * 255) / (i2 >>> numberOfTrailingZeros));
    }

    /* JADX WARN: Removed duplicated region for block: B:27:0x00f6  */
    /* JADX WARN: Removed duplicated region for block: B:31:0x0119  */
    /* JADX WARN: Removed duplicated region for block: B:53:0x0109  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private static void dxt(byte[] r26, int r27, int r28, int r29, int[] r30, int r31) {
        /*
            Method dump skipped, instructions count: 387
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.cop.ShopPage.dxt(byte[], int, int, int, int[], int):void");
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
            gradientDrawable.setColors(new int[]{-892840, -3660258});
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
