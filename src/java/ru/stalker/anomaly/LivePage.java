package ru.stalker.anomaly;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BlurMaskFilter;
import android.graphics.Canvas;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.drawable.GradientDrawable;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.text.Editable;
import android.text.InputFilter;
import android.text.Layout;
import android.text.SpannableStringBuilder;
import android.text.TextPaint;
import android.text.TextUtils;
import android.text.TextWatcher;
import android.text.style.ForegroundColorSpan;
import android.text.style.MetricAffectingSpan;
import android.text.style.RelativeSizeSpan;
import android.text.style.SuperscriptSpan;
import android.util.Log;
import android.view.KeyEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.inputmethod.InputMethodManager;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import java.io.File;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.Date;
import java.util.HashSet;
import java.util.List;
import java.util.Locale;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;
import ru.stalker.anomaly.LiveArt;
import ru.stalker.anomaly.LivePage;
import ru.stalker.anomaly.ShopApi;

/* loaded from: classes.dex */
final class LivePage {
    private static final int GO_FOES = 2;
    private static final int GO_HIRE = 4;
    private static final int GO_MODE = 1;
    private static final int GO_NONE = 0;
    private static final int GO_WANTED = 3;
    static final int MEET_MIN_RAIDS = 1;
    private TextView balanceView;
    private final FrameLayout body;
    private boolean busy;
    private Runnable confirmRearm;
    private final Context ctx;
    private Runnable current;
    private JSONObject data;
    private int guideIdx;
    private final Host host;
    private boolean killShown;
    private boolean kitRaid;
    private int kitTab;
    private final FrameLayout layer;
    private JSONObject lootData;
    private int lootTab;
    private JSONObject marketData;
    private int raidGren;
    private int raidMeds;
    private boolean rateAsked;
    private JSONObject ratings;
    private final FrameLayout root;
    private int seq;
    private Runnable shownScreen;
    private TextView toast;
    private static final int[] RANK_AT = {0, 25, 120, 400, 1200};
    private static final String[] RANK_NAMES = {"ТЕНЬ", "БРОДЯГА", "ХИЩНИК", "ГРОЗА ЗОНЫ", "ЛЕГЕНДА"};
    private static final String[] MERC_NAMES = {"НОВОБРАНЕЦ", "БОЕЦ", "ВЕТЕРАН", "ЭЛИТА"};
    private static final int[] MERC_SHARE = {10, 15, 20, 25};
    private static final int[] MERC_MAX = {150, 250, 400, 500};
    private static final int[] MERC_AT = {0, 50, 200, 600};
    private static final String[][] SKILLS = {new String[]{"aim", "МЕТКОСТЬ", "aim", "Точнее стреляет"}, new String[]{"tough", "ЖИВУЧЕСТЬ", "shield", "Держит больше урона"}, new String[]{"tactic", "ТАКТИКА", "binoc", "Больше аптечек и гранат, держится рядом"}, new String[]{"charm", "ХАРИЗМА", "talk", "Интереснее в разговоре, выше в найме"}};
    private static final int GO_MERC = 5;
    private static final int GO_RAID = 6;
    private static final int GO_MARKET = 9;
    private static final int GO_ARSENAL = 7;
    private static final int GO_LOOK = 8;
    private static final GuideCh[] GUIDE = {new GuideCh("ЧТО ЭТО ТАКОЕ", "Зона, в которой ходят настоящие игроки — их копии", "lv_g_main", new String[]{"Пока ты играешь, лаунчер запоминает твой облик: **костюм, оружие, звание и место**[1]. По этому снимку собирается твой **двойник** — он появляется в играх других людей, а их двойники — в твоей.", "Двойник — обычный сталкер в мире игры с ником игрока, в его снаряжении и с его характером: **снайпер, налётчик, штурмовик, тень**… От характера зависит, нападёт ли он при встрече.", "Всё работает во всех пяти играх: **«Тень Чернобыля», «Зов Припяти», «Чистое небо», Anomaly и «Народная солянка»**."}, "Слева в разделе — твой двойник: звание и счёт (встречи, убил, убит, нанят, заработал). Справа — все действия.", new String[]{"Снимок обновляется раз в две минуты и только пока идёт игра. Место — это уровень, на котором ты играл."}, null, 0), new GuideCh("УЧАСТИЕ", "Один переключатель — во всех играх сразу", "lv_g_mode", new String[]{"**Открытая Зона** — двойник ходит у всех: его встречают, нанимают, на него охотятся. Ты встречаешь чужих двойников.", "**Мирный** — двойник не нападает, и на тебя не охотятся: ни мести, ни розыска, ни рейдов. Чужих двойников встречаешь мирными.", "**Выключить всё** — ни твоего двойника у других, ни чужих у тебя. Награды за твою голову ждут своего срока[1]."}, "Переключатель есть и здесь (кнопка «УЧАСТВУЮ» вверху), и в «Настройках» → «Управление».", new String[]{"Награду нельзя «снять» сменой режима: она ждёт 7 дней, охотники вернутся, если снова включишь Открытую Зону."}, "ОТКРЫТЬ УЧАСТИЕ", 1), new GuideCh("ВСТРЕЧИ В ИГРЕ", "Что происходит, когда в твою ходку приходит живой сталкер", "lv_g_meet", new String[]{"Двойник выходит **сзади-сбоку в 45–70 метрах**, через 2–7 минут после начала ходки. Сверху на **10 секунд** появляется плашка с аватаром и ником — кто он тебе: охотник, кровник, напарник или просто живой сталкер.", "Он **сильный боец**: метко стреляет и держит удар лучше обычного сталкера[1]. Подойди поближе к мирному — появится **«Говорить»**: двойник отвечает от лица своего хозяина.", "Убил двойника — он попадает к хозяину в кровники; двойник убил тебя — кровник уже у тебя."}, "Плашку не нужно ловить: всё, что случилось, остаётся в «Пока тебя не было» на главной раздела.", new String[]{"Звание мастера и треть урона мимо; бронежилет — ещё вдвое меньше; здоровье наёмника или рейда — в 1,5, 2 или 3 раза больше."}, null, 0), new GuideCh("МЕСТЬ И КРОВНИКИ", "Кто убил тебя или твоего двойника — тот кровник на неделю", "lv_g_kill", new String[]{"**Отомстить — 50** (первая бесплатно): кровник придёт в твою следующую ходку врагом, не позже чем через полминуту после начала. Убьёшь — очко во вражде.", "**Выследить — 80**: ещё один кровник в следующую ходку, когда месть уже потрачена или идёт.", "**Натравить — 120**: наоборот, **твой** двойник в бронежилете приходит в игру обидчика. Не встретились — 120 вернутся тебе."}, "Пока оплаченная месть не случилась, на кнопке написано «УЖЕ ИДЁТ» — второй раз платить не нужно.", new String[0], "ОТКРЫТЬ КРОВНИКОВ", 2), new GuideCh("РОЗЫСК И ОХОТНИКИ", "Награда за голову — и за целью пойдут клоны всех игроков", "lv_g_wanted", new String[]{"Назначь награду от **100 до 20 000** за любого сталкера. Клоны других игроков становятся **охотниками** и приходят прямо в его игру. Убьёт охотник — награда хозяину охотника.", "Доля Зоны — **10 %**[1]. Не заберут за **7 дней** — остальное вернётся. Награды разных игроков складываются: чем больше сумма, тем больше охотников за раз.", "За тебя назначили награду? Отбивайся или **выкупи голову** за полторы суммы — назначившим вернётся их часть."}, "Самые разыскиваемые — на «Доске розыска». Цель с самой большой наградой — «Охота дня» на главной раздела.", new String[]{"Доля Зоны не возвращается ни при выкупе, ни по сроку, ни при выходе цели из охоты."}, "ОТКРЫТЬ РОЗЫСК", 3), new GuideCh("НАЁМ КЛОНОВ", "Клон живого игрока идёт с тобой напарником на одну ходку", "lv_g_hire", new String[]{"Цену ставит **хозяин клона**: от 100 до 500 — потолок зависит от уровня клона. Хозяину — **от 10 до 25 % платы**, тоже по уровню.", "Напарник выходит рядом через полминуты, **идёт за тобой** и воюет на твоей стороне. Одновременно — не больше двух. Не пришёл — жетоны вернутся.", "После ходки лаунчер попросит **оценить напарника** от 1 до 5 звёзд — оценки видят все."}, "Слева на экране найма — лучшие наёмники недели: их хозяева получают до 500, 300 и 150 жетонов (нужны наймы от трёх разных игроков).", new String[0], "ОТКРЫТЬ НАЁМ", 4), new GuideCh("МОЙ КЛОН-НАЁМНИК", "Прокачай своего клона — и на нём можно зарабатывать", "lv_g_merc", new String[]{"Клон копит **очки службы**: найм +5, оценки нанявших (звёзды ×4), победа в рейде +10. Уровни: **боец** с 50, **ветеран** с 200, **элита** с 600 — растут доля с найма (до 25 %) и потолок цены (до 500).", "**Навыки** навсегда: Меткость — точнее стреляет, Живучесть — держит урон, Тактика — больше аптечек и гранат, Харизма — интереснее в разговоре и выше в списке. Ступени: 200, 500, 1000.", "Цену найма ставишь сам в пределах уровня — бесплатно."}, "Хороший набор в арсенале + навыки + высокие оценки = тебя нанимают чаще, а ты зарабатываешь больше.", new String[0], "МОЙ КЛОН", GO_MERC), new GuideCh("РЕЙД: ВЫХОДИ ЗА ДОБЫЧЕЙ", "3 часа клон охотится на живых сталкеров — и возвращается с рюкзаком трофеев", "lv_g_raid", new String[]{"**Первый рейд — бесплатно**, дальше 120 за 3 часа. Клон с **рейдовым набором** приходит ко всем игрокам врагом и в бронежилете. Можно взять **аптечки, гранаты и запас здоровья**.", "**Добыча:** клон уходит с вещью в рюкзаке. Встретил игрок — **+1 очко**, клон убил — **+2**; каждые 2 очка — ещё вещь, до трёх за рейд. Попадается всё — от аптечек до **экзоскелета**[1]. После рейда рюкзак ложится на склад: забери в игру или продай на **барахолке**.", "**Риск:** убьют клона — победитель может забрать одну добытую вещь (не больше двух за рейд, первую — никогда). **Фонд недели:** часть цены рейда идёт в фонд, в понедельник он делится по очкам — убил игрока **3**, отбился от рейдера **1**. Убил разыскиваемого — награда за голову твоя."}, "Загляни в «Топ рейдеров»: там видно, сколько сейчас в фонде и сколько получит каждый из десятки.", new String[]{"Каждый игрок даёт очки добычи раз за рейд, в фонде одна жертва засчитывается раз в сутки. Редкие вещи выпадают нечасто, но один такой рюкзак окупает несколько рейдов."}, "ТОП РЕЙДЕРОВ", GO_RAID), new GuideCh("БАРАХОЛКА И СКЛАД", "Добыча рейдеров на 20 % дешевле магазина — продавай и покупай", "lv_g_market", new String[]{"**Склад:** всё, что принёс клон, и трофеи, снятые с чужих рейдеров. Вещь можно **забрать в игру** (бесплатно, придёт как покупка), **выставить на барахолку** или **сдать скупщику** сразу за мелочь. Склад хранит вещи 14 дней.", "**Прилавок:** вещи, которые выставили другие рейдеры, — на **20 % дешевле**, чем в магазине. Цена одна для всех. Купленное сразу приходит в игру.", "**Продавцу:** до 5 лотов бесплатно, лот висит 3 дня. Продалось — **20 % цены** тебе на счёт; не продалось — вещь вернётся на склад."}, "Барахолка у каждой игры своя: вещи «Тени» продаются в «Тени», Anomaly — в Anomaly.", new String[]{"Покупки на барахолке открываются после первого пополнения жетонов. У одного продавца — не больше двух вещей в сутки."}, "ОТКРЫТЬ БАРАХОЛКУ", GO_MARKET), new GuideCh("АРСЕНАЛ", "Оружие и броня — один раз и навсегда, во всех играх", "lv_g_arsenal", new String[]{"Только то, что есть **во всех пяти играх**: 22 ствола — от ПМ за 10 до Гаусс-пушки за 165, и 10 костюмов — от кожанки за 20 до экзоскелета за 240[1].", "Два набора из своих вещей, менять бесплатно: **«Наём»** — с ним клон ходит у всех (встречи, наём, охота), собрал один раз — и всё; **«Рейд»** — с ним клон идёт в рейд.", "**Здоровье наёмника** ×1,5 / ×2 / ×3 — навсегда (150 / 300 / 600). Наёмник всегда берёт 3 аптечки и гранату, патроны у клонов не кончаются."}, "Нажми на свою вещь слева — она встанет в набор или снимется. Купленное сразу встаёт в набор найма.", new String[]{"В каждой игре у вещи своё название и модель: экзоскелет в «Солянке» — «Экзоскелет сталкеров»."}, "ОТКРЫТЬ АРСЕНАЛ", GO_ARSENAL), new GuideCh("ОБЛИК И УСЛУГИ", "Чем выделить своего двойника", "lv_g_look", new String[]{"**Своя фраза** — 50, двойник говорит её при встрече. **Последние слова** — 50, когда его убивают. **Нашивка** легенды у имени — 300 навсегда.", "**Бронежилет** — 100 в сутки (вдвое крепче), **охрана** — 200 в сутки (двое бойцов рядом), **витрина найма** — 100 в сутки (3 места на игру).", "**Живой разговор** без предела — 150 на 7 дней. **«Легенда Зоны»** — 990 на 30 дней: золотая рамка и нашивка, разговоры, ряд «Легенды» в найме, бронежилет."}, "Фразы проверяет сервер: без мата, политики, религии, рекламы и личных данных.", new String[0], "ОТКРЫТЬ ОБЛИК", GO_LOOK)};
    private static final int[] TIER_COLOR = {-3555156, -8600321, -14262};
    private static final String[] TIER_NAME = {"ОБЫЧНАЯ", "ЦЕННАЯ", "РЕДКАЯ"};
    private final Handler ui = new Handler(Looper.getMainLooper());
    private final ExecutorService io = Executors.newSingleThreadExecutor();
    private final ArrayList<Runnable> stack = new ArrayList<>();
    private long balance = -1;
    private final HashSet<Integer> rated = new HashSet<>();
    private int mercPrice = -1;
    private int raidHp = 100;
    private String ratingsPeriod = "week";
    private String ratingsBoard = "hunters";

    /* JADX INFO: Access modifiers changed from: private */
    interface Done {
        void run(ShopApi.Reply reply);
    }

    interface Host {
        void close();

        Bitmap icon(String str);

        void openDossier(String str);

        File shopDir();
    }

    /* JADX INFO: Access modifiers changed from: private */
    interface IntGet {
        int get();
    }

    /* JADX INFO: Access modifiers changed from: private */
    interface IntSet {
        void set(int i);
    }

    static /* synthetic */ void lambda$lootAct$107() {
    }

    LivePage(Context context, Host host) {
        this.ctx = context;
        this.host = host;
        FrameLayout frameLayout = new FrameLayout(context);
        this.root = frameLayout;
        frameLayout.setClickable(true);
        frameLayout.setBackgroundColor(-16054009);
        FrameLayout frameLayout2 = new FrameLayout(context);
        this.body = frameLayout2;
        frameLayout.addView(frameLayout2, mm());
        FrameLayout frameLayout3 = new FrameLayout(context);
        this.layer = frameLayout3;
        frameLayout3.setVisibility(GO_LOOK);
        frameLayout3.setClickable(true);
        frameLayout3.setBackgroundColor(-872415232);
        frameLayout.addView(frameLayout3, mm());
        TextView text = text("", 14.0f, -923953, true);
        this.toast = text;
        text.setPadding(px(18.0f), px(10.0f), px(18.0f), px(10.0f));
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(-267055096);
        gradientDrawable.setStroke(px(1.0f), -1711308002);
        gradientDrawable.setCornerRadius(px(8.0f));
        this.toast.setBackground(gradientDrawable);
        this.toast.setVisibility(GO_LOOK);
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-2, -2, 49);
        layoutParams.topMargin = px(12.0f);
        frameLayout.addView(this.toast, layoutParams);
    }

    View view() {
        return this.root;
    }

    void open() {
        this.stack.clear();
        this.current = null;
        this.killShown = false;
        this.rateAsked = false;
        go(new Runnable() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda126
            @Override // java.lang.Runnable
            public final void run() {
                LivePage.this.buildHub();
            }
        });
        if (guideSeen()) {
            return;
        }
        openGuide(0);
    }

    boolean back() {
        if (this.layer.getVisibility() == 0) {
            closeLayer();
            return true;
        }
        if (this.stack.isEmpty()) {
            return false;
        }
        ArrayList<Runnable> arrayList = this.stack;
        Runnable remove = arrayList.remove(arrayList.size() - 1);
        this.current = remove;
        remove.run();
        return true;
    }

    private void go(Runnable runnable) {
        hideKeyboard();
        Runnable runnable2 = this.current;
        if (runnable2 != null) {
            this.stack.add(runnable2);
        }
        this.current = runnable;
        runnable.run();
    }

    private void call(final boolean z, final String str, final JSONObject jSONObject, final Done done) {
        if (z) {
            if (this.busy) {
                return;
            } else {
                setBusy(true);
            }
        }
        final int i = this.seq;
        this.io.execute(new Runnable() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda44
            @Override // java.lang.Runnable
            public final void run() {
                LivePage.this.m521lambda$call$1$rustalkeranomalyLivePage(z, str, jSONObject, i, done);
            }
        });
    }

    /* renamed from: lambda$call$1$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m521lambda$call$1$rustalkeranomalyLivePage(final boolean z, String str, JSONObject jSONObject, final int i, final Done done) {
        final ShopApi.Reply reply;
        String str2;
        String str3 = null;
        try {
            reply = z ? SocialApi.post(str, jSONObject) : SocialApi.get(str);
        } catch (Exception e) {
            reply = null;
            str3 = String.valueOf(e);
        }
        if (z) {
            File file = SocialApi.shopDir;
            String optString = jSONObject == null ? "?" : jSONObject.optString("action");
            String str4 = "";
            String replaceAll = jSONObject == null ? "" : jSONObject.toString().replaceAll("\"(key|sig|id)\":\"[^\"]*\",?", "");
            if (reply == null) {
                if (str3 != null) {
                    str4 = " (" + str3 + ")";
                }
                str2 = "нет связи" + str4;
            } else if (reply.ok()) {
                str2 = "ок";
            } else {
                str2 = "код " + reply.code + " " + SocialApi.error(reply);
            }
            LiveSync.log(file, "action " + optString + " " + replaceAll + " → " + str2);
        }
        this.ui.post(new Runnable() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda38
            @Override // java.lang.Runnable
            public final void run() {
                LivePage.this.m520lambda$call$0$rustalkeranomalyLivePage(z, i, done, reply);
            }
        });
    }

    /* renamed from: lambda$call$0$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m520lambda$call$0$rustalkeranomalyLivePage(boolean z, int i, Done done, ShopApi.Reply reply) {
        if (z) {
            setBusy(false);
        }
        if (i == this.seq || z) {
            done.run(reply);
        }
    }

    private void load(final Runnable runnable) {
        final int i = this.seq;
        final String str = "live?me=" + SocialApi.id(this.ctx) + "&g=anomaly";
        this.io.execute(new Runnable() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda86
            @Override // java.lang.Runnable
            public final void run() {
                LivePage.this.m540lambda$load$3$rustalkeranomalyLivePage(str, i, runnable);
            }
        });
        this.io.execute(new Runnable() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda87
            @Override // java.lang.Runnable
            public final void run() {
                LivePage.this.m542lambda$load$5$rustalkeranomalyLivePage();
            }
        });
    }

    /* renamed from: lambda$load$3$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m540lambda$load$3$rustalkeranomalyLivePage(String str, final int i, final Runnable runnable) {
        final ShopApi.Reply reply;
        String str2;
        try {
            reply = SocialApi.get(str);
        } catch (Exception unused) {
            reply = null;
        }
        if (reply == null || !reply.ok()) {
            File file = SocialApi.shopDir;
            if (reply == null) {
                str2 = "нет связи";
            } else {
                str2 = "код " + reply.code + " " + SocialApi.error(reply);
            }
            LiveSync.log(file, "раздел не загрузился: " + str2);
        }
        this.ui.post(new Runnable() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda152
            @Override // java.lang.Runnable
            public final void run() {
                LivePage.this.m539lambda$load$2$rustalkeranomalyLivePage(reply, i, runnable);
            }
        });
    }

    /* renamed from: lambda$load$2$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m539lambda$load$2$rustalkeranomalyLivePage(ShopApi.Reply reply, int i, Runnable runnable) {
        if (reply == null || !reply.ok()) {
            if (this.data == null && i == this.seq) {
                error(reply == null ? "Нет связи с сервером" : SocialApi.error(reply));
                return;
            }
            return;
        }
        this.data = reply.body;
        if (i == this.seq) {
            runnable.run();
        }
    }

    /* renamed from: lambda$load$5$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m542lambda$load$5$rustalkeranomalyLivePage() {
        final long j = -1;
        try {
            ShopApi.Reply reply = ShopApi.get(this.host.shopDir(), "wallet?w=" + ShopApi.wallet(this.ctx));
            if (reply.ok()) {
                j = reply.body.optLong("balance", -1L);
            }
        } catch (Exception unused) {
        }
        this.ui.post(new Runnable() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda47
            @Override // java.lang.Runnable
            public final void run() {
                LivePage.this.m541lambda$load$4$rustalkeranomalyLivePage(j);
            }
        });
    }

    /* renamed from: lambda$load$4$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m541lambda$load$4$rustalkeranomalyLivePage(long j) {
        if (j >= 0) {
            this.balance = j;
            TextView textView = this.balanceView;
            if (textView != null) {
                textView.setText(ShopPage.fmt(j));
            }
        }
    }

    private void buy(String str, String str2, int i, final JSONObject jSONObject, final String str3) {
        if (this.busy) {
            show("Подожди — предыдущая покупка ещё идёт", false);
        } else {
            try {
                jSONObject.put("price", Math.max(0, i));
            } catch (JSONException unused) {
            }
            confirm(str, str2, i, new Runnable() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda135
                @Override // java.lang.Runnable
                public final void run() {
                    LivePage.this.m519lambda$buy$9$rustalkeranomalyLivePage(jSONObject, str3);
                }
            });
        }
    }

    /* renamed from: lambda$buy$9$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m519lambda$buy$9$rustalkeranomalyLivePage(JSONObject jSONObject, final String str) {
        call(true, "live", jSONObject, new Done() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda139
            @Override // ru.stalker.anomaly.LivePage.Done
            public final void run(ShopApi.Reply reply) {
                LivePage.this.m518lambda$buy$8$rustalkeranomalyLivePage(str, reply);
            }
        });
    }

    /* renamed from: lambda$buy$8$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m518lambda$buy$8$rustalkeranomalyLivePage(String str, ShopApi.Reply reply) {
        if (reply == null) {
            show("Нет связи с сервером", false);
            rearm();
            return;
        }
        if (reply.code == 409) {
            closeLayer();
            show(conflictText(reply), false);
            load(new Runnable() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    LivePage.this.m516lambda$buy$6$rustalkeranomalyLivePage();
                }
            });
        } else {
            if (!reply.ok()) {
                show(reply.code == 402 ? "Не хватает жетонов — пополните в магазине" : SocialApi.error(reply), false);
                rearm();
                return;
            }
            if (reply.body.has("balance")) {
                long optLong = reply.body.optLong("balance");
                this.balance = optLong;
                TextView textView = this.balanceView;
                if (textView != null) {
                    textView.setText(ShopPage.fmt(optLong));
                }
            }
            closeLayer();
            show(str, true);
            load(new Runnable() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    LivePage.this.m517lambda$buy$7$rustalkeranomalyLivePage();
                }
            });
        }
    }

    /* renamed from: lambda$buy$6$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m516lambda$buy$6$rustalkeranomalyLivePage() {
        Runnable runnable = this.current;
        if (runnable != null) {
            runnable.run();
        }
    }

    /* renamed from: lambda$buy$7$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m517lambda$buy$7$rustalkeranomalyLivePage() {
        Runnable runnable = this.current;
        if (runnable != null) {
            runnable.run();
        }
    }

    private JSONObject body(Object... objArr) {
        return LiveSync.body(objArr);
    }

    private static String conflictText(ShopApi.Reply reply) {
        String optString = reply.body != null ? reply.body.optString("error", "") : "";
        return (optString.isEmpty() || optString.charAt(0) <= 127) ? "Цена изменилась — обнови раздел" : optString;
    }

    private void rearm() {
        Runnable runnable = this.confirmRearm;
        if (runnable != null) {
            runnable.run();
        }
    }

    private boolean peace() {
        JSONObject jSONObject = this.data;
        return jSONObject != null && "peace".equals(jSONObject.optString("mode"));
    }

    private LiveArt.Plate peaceLock(LiveArt.Plate plate) {
        plate.setEnabled(false);
        plate.setOnClickListener(null);
        plate.pulse = false;
        plate.price = -1;
        plate.badge = 0;
        plate.sub = "недоступно в мирном режиме";
        return plate;
    }

    private static boolean legendOn(JSONObject jSONObject) {
        return jSONObject != null && jSONObject.optLong("passUntil", 0L) > System.currentTimeMillis();
    }

    private static boolean badgeOwn(JSONObject jSONObject) {
        if (jSONObject == null) {
            return false;
        }
        return jSONObject.has("badgeOwn") ? jSONObject.optBoolean("badgeOwn") : jSONObject.optBoolean("badge");
    }

    private static String clock(long j) {
        Calendar calendar = Calendar.getInstance();
        Calendar calendar2 = Calendar.getInstance();
        calendar2.setTimeInMillis(j);
        return new SimpleDateFormat(calendar.get(1) == calendar2.get(1) && calendar.get(GO_RAID) == calendar2.get(GO_RAID) ? "HH:mm" : "dd.MM HH:mm", Locale.getDefault()).format(new Date(j));
    }

    private static String day(long j) {
        return new SimpleDateFormat("dd.MM", Locale.getDefault()).format(new Date(j));
    }

    private static String left(long j) {
        StringBuilder sb;
        String str;
        long max = Math.max(1L, j / 60000);
        if (max >= 60) {
            sb = new StringBuilder();
            sb.append(max / 60);
            str = " ч";
        } else {
            sb = new StringBuilder();
            sb.append(max);
            str = " мин";
        }
        sb.append(str);
        return sb.toString();
    }

    private static String promoFull(JSONObject jSONObject) {
        String str;
        long optLong = jSONObject.optLong("nextFreeAt", 0L);
        if (optLong > 0) {
            str = " · освободится в " + clock(optLong);
        } else {
            str = "";
        }
        return "Мест нет" + str;
    }

    private static boolean promoClosed(JSONObject jSONObject) {
        return jSONObject != null && jSONObject.optLong("mine", 0L) <= 0 && jSONObject.optInt("taken") >= jSONObject.optInt("slots", 3);
    }

    private static String places(int i) {
        int i2 = i % 100;
        int i3 = i % 10;
        String str = " мест";
        if (i2 < 11 || i2 > 14) {
            if (i3 == 1) {
                str = " место";
            } else if (i3 >= 2 && i3 <= 4) {
                str = " места";
            }
        }
        return i + str;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void buildHub() {
        if (this.data == null) {
            loading();
            load(new Runnable() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda43
                @Override // java.lang.Runnable
                public final void run() {
                    LivePage.this.renderHub();
                }
            });
        } else {
            renderHub();
            load(new Runnable() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda43
                @Override // java.lang.Runnable
                public final void run() {
                    LivePage.this.renderHub();
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void renderHub() {
        JSONObject pendingRate;
        FrameLayout screen = screen("bg_hub", "ЖИВЫЕ СТАЛКЕРЫ", "radio");
        JSONObject optJSONObject = this.data.optJSONObject("me");
        boolean equals = "off".equals(this.data.optString("mode"));
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        boolean z = false;
        linearLayout.setOrientation(0);
        int i = this.ctx.getResources().getDisplayMetrics().widthPixels;
        ScrollView scrollView = new ScrollView(this.ctx);
        scrollView.setVerticalScrollBarEnabled(false);
        scrollView.setFillViewport(true);
        View dossier = dossier(optJSONObject);
        scrollView.setBackground(dossier.getBackground());
        dossier.setBackground(null);
        scrollView.addView(dossier);
        float f = i;
        linearLayout.addView(scrollView, new LinearLayout.LayoutParams((int) (0.3f * f), -1));
        if (equals) {
            linearLayout.addView(offPanel(), lpw(1.0f, GO_LOOK));
        } else {
            View feedPanel = feedPanel();
            View meetGate = meetGate(optJSONObject);
            if (meetGate != null) {
                LinearLayout linearLayout2 = new LinearLayout(this.ctx);
                linearLayout2.setOrientation(1);
                linearLayout2.addView(meetGate, new LinearLayout.LayoutParams(-1, -2));
                LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, 0, 1.0f);
                layoutParams.topMargin = px(6.0f);
                linearLayout2.addView(feedPanel, layoutParams);
                feedPanel = linearLayout2;
            }
            linearLayout.addView(feedPanel, lpw(1.0f, GO_LOOK));
            linearLayout.addView(actions(), new LinearLayout.LayoutParams((int) (f * 0.24f), -1));
            ((LinearLayout.LayoutParams) linearLayout.getChildAt(2).getLayoutParams()).leftMargin = px(8.0f);
        }
        FrameLayout.LayoutParams mm = mm();
        mm.topMargin = px(90.0f);
        int px = px(10.0f);
        mm.rightMargin = px;
        mm.leftMargin = px;
        mm.bottomMargin = px(10.0f);
        screen.addView(linearLayout, mm);
        LiveArt.Ticker ticker = new LiveArt.Ticker(this.ctx);
        JSONArray optJSONArray = this.data.optJSONArray("air");
        for (int i2 = 0; optJSONArray != null && i2 < optJSONArray.length(); i2++) {
            JSONObject optJSONObject2 = optJSONArray.optJSONObject(i2);
            String airText = airText(optJSONObject2);
            if (airText != null) {
                ticker.add(airText, optJSONObject2.optJSONObject("a") == null ? 1 : optJSONObject2.optJSONObject("a").optInt("portrait", 1));
            }
        }
        JSONObject optJSONObject3 = this.data.optJSONObject("zone");
        if (optJSONObject3 != null) {
            ticker.add("В розыске " + optJSONObject3.optInt("wanted") + " · награды " + ShopPage.fmt(optJSONObject3.optInt("pot")) + " жетонов · двойников в Зоне " + ShopPage.fmt(optJSONObject3.optInt("twins")), 1);
        }
        FrameLayout.LayoutParams layoutParams2 = new FrameLayout.LayoutParams(-1, px(32.0f), 48);
        layoutParams2.topMargin = px(52.0f);
        screen.addView(ticker, layoutParams2);
        set(screen);
        if (!equals && !this.killShown) {
            JSONArray optJSONArray2 = this.data.optJSONArray("feed");
            int i3 = 0;
            while (true) {
                if (optJSONArray2 == null || i3 >= optJSONArray2.length()) {
                    break;
                }
                final JSONObject optJSONObject4 = optJSONArray2.optJSONObject(i3);
                String optString = optJSONObject4.optString("kind");
                if (optJSONObject4.optBoolean("fresh") && (("slain".equals(optString) || "down".equals(optString)) && optJSONObject4.optJSONObject("who") != null)) {
                    this.killShown = true;
                    go(new Runnable() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda59
                        @Override // java.lang.Runnable
                        public final void run() {
                            LivePage.this.m592lambda$renderHub$10$rustalkeranomalyLivePage(optJSONObject4);
                        }
                    });
                    z = true;
                    break;
                }
                i3++;
            }
        }
        if (equals || z || this.rateAsked || this.layer.getVisibility() == 0 || (pendingRate = pendingRate()) == null) {
            return;
        }
        this.rateAsked = true;
        rateDialog(pendingRate);
    }

    /*  JADX ERROR: ConcurrentModificationException in pass: ConstructorVisitor
        java.util.ConcurrentModificationException
        	at java.base/java.util.ArrayList$Itr.checkForComodification(ArrayList.java:1013)
        	at java.base/java.util.ArrayList$Itr.next(ArrayList.java:967)
        	at jadx.core.dex.visitors.ConstructorVisitor.insertPhiInsn(ConstructorVisitor.java:139)
        	at jadx.core.dex.visitors.ConstructorVisitor.processInvoke(ConstructorVisitor.java:91)
        	at jadx.core.dex.visitors.ConstructorVisitor.replaceInvoke(ConstructorVisitor.java:56)
        	at jadx.core.dex.visitors.ConstructorVisitor.visit(ConstructorVisitor.java:42)
        */
    private java.lang.String airText(
    /*  JADX ERROR: ConcurrentModificationException in pass: ConstructorVisitor
        java.util.ConcurrentModificationException
        	at java.base/java.util.ArrayList$Itr.checkForComodification(ArrayList.java:1013)
        	at java.base/java.util.ArrayList$Itr.next(ArrayList.java:967)
        	at jadx.core.dex.visitors.ConstructorVisitor.insertPhiInsn(ConstructorVisitor.java:139)
        	at jadx.core.dex.visitors.ConstructorVisitor.processInvoke(ConstructorVisitor.java:91)
        	at jadx.core.dex.visitors.ConstructorVisitor.replaceInvoke(ConstructorVisitor.java:56)
        */
    /*  JADX ERROR: Method generation error
        jadx.core.utils.exceptions.JadxRuntimeException: Code variable not set in r8v0 ??
        	at jadx.core.dex.instructions.args.SSAVar.getCodeVar(SSAVar.java:238)
        	at jadx.core.codegen.MethodGen.addMethodArguments(MethodGen.java:223)
        	at jadx.core.codegen.MethodGen.addDefinition(MethodGen.java:168)
        	at jadx.core.codegen.ClassGen.addMethodCode(ClassGen.java:401)
        	at jadx.core.codegen.ClassGen.addMethod(ClassGen.java:335)
        	at jadx.core.codegen.ClassGen.lambda$addInnerClsAndMethods$3(ClassGen.java:301)
        	at java.base/java.util.stream.ForEachOps$ForEachOp$OfRef.accept(ForEachOps.java:183)
        	at java.base/java.util.ArrayList.forEach(ArrayList.java:1511)
        	at java.base/java.util.stream.SortedOps$RefSortingSink.end(SortedOps.java:395)
        	at java.base/java.util.stream.Sink$ChainedReference.end(Sink.java:258)
        */

    private View rankBar(JSONObject jSONObject) {
        int[] iArr;
        int optInt = jSONObject == null ? 0 : (jSONObject.optInt("kills") * GO_MERC) + (jSONObject.optInt("met") / 4) + (jSONObject.optInt("hired") * 3);
        int i = 0;
        int i2 = 0;
        while (true) {
            iArr = RANK_AT;
            if (i >= iArr.length) {
                break;
            }
            if (optInt >= iArr[i]) {
                i2 = i;
            }
            i++;
        }
        int i3 = iArr[i2];
        int i4 = i2 + 1;
        final float f = (i4 < iArr.length ? iArr[i4] : i3) > i3 ? (optInt - i3) / (r3 - i3) : 1.0f;
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(0, px(6.0f), 0, px(2.0f));
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        String[] strArr = RANK_NAMES;
        TextView text = text("ЗВАНИЕ: " + strArr[i2], 12.0f, -868018, true);
        fit(text, 9.0f);
        linearLayout2.addView(text, new LinearLayout.LayoutParams(0, -2, 1.0f));
        if (i4 < strArr.length) {
            linearLayout2.addView(text("→ " + strArr[i4], 10.5f, -5792634, true));
        }
        linearLayout.addView(linearLayout2, wide());
        View view = new View(this.ctx) { // from class: ru.stalker.anomaly.LivePage.1
            @Override // android.view.View
            protected void onDraw(Canvas canvas) {
                float width = getWidth();
                float height = getHeight();
                Paint paint = new Paint(1);
                paint.setColor(-14016746);
                float f2 = height / 2.0f;
                canvas.drawRoundRect(0.0f, 0.0f, width, height, f2, f2, paint);
                paint.setShader(new LinearGradient(0.0f, 0.0f, width, 0.0f, -4693734, -25782, Shader.TileMode.CLAMP));
                canvas.drawRoundRect(0.0f, 0.0f, Math.max(height, width * Math.min(1.0f, f)), height, f2, f2, paint);
            }
        };
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, px(6.0f));
        layoutParams.topMargin = px(3.0f);
        linearLayout.addView(view, layoutParams);
        return linearLayout;
    }

    private View huntCard() {
        final JSONObject jSONObject;
        JSONArray optJSONArray = this.data.optJSONArray("wanted");
        JSONObject profile = profile();
        for (int i = 0; optJSONArray != null && i < optJSONArray.length(); i++) {
            jSONObject = optJSONArray.optJSONObject(i);
            if (profile == null || !jSONObject.optString("id").equals(profile.optString("id"))) {
                break;
            }
        }
        jSONObject = null;
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        linearLayout.setBackground(new LiveArt.PanelBg(this.ctx));
        linearLayout.setPadding(px(20.0f), px(20.0f), px(20.0f), px(14.0f));
        if (jSONObject == null) {
            TextView text = text("ОХОТА ДНЯ: целей нет — назначь награду в «Розыске»", 13.0f, -5792634, true);
            fit(text, 9.0f);
            linearLayout.addView(text, new LinearLayout.LayoutParams(0, -2, 1.0f));
            return linearLayout;
        }
        LiveArt.Portrait portrait = new LiveArt.Portrait(this.ctx);
        portrait.of(jSONObject);
        portrait.red = true;
        linearLayout.addView(portrait, new LinearLayout.LayoutParams(px(54.0f), px(54.0f)));
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(1);
        linearLayout2.setPadding(px(10.0f), 0, px(8.0f), 0);
        linearLayout2.addView(fit(label("ОХОТА ДНЯ", 10.5f, -42424), 8.0f), wide());
        linearLayout2.addView(fit(text(LiveArt.who(jSONObject), 16.0f, -923953, true), 10.0f), wide());
        linearLayout2.addView(fit(text("награда " + ShopPage.fmt(jSONObject.optInt("sum")) + " жетонов · ещё не забрана", 11.5f, -868018, true), 8.0f), wide());
        linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(0, -2, 1.0f));
        LiveArt.Plate size = new LiveArt.Plate(this.ctx, "red", "ДОБАВИТЬ К НАГРАДЕ").size(13.0f);
        if (peace()) {
            peaceLock(size);
        } else {
            size.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda133
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    LivePage.this.m537lambda$huntCard$11$rustalkeranomalyLivePage(jSONObject, view);
                }
            });
        }
        linearLayout.addView(size, new LinearLayout.LayoutParams(px(150.0f), px(50.0f)));
        return linearLayout;
    }

    /* renamed from: lambda$huntCard$11$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m537lambda$huntCard$11$rustalkeranomalyLivePage(JSONObject jSONObject, View view) {
        bountyDialog(jSONObject);
    }

    private View dossier(JSONObject jSONObject) {
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        linearLayout.setBackground(new LiveArt.PanelBg(this.ctx));
        linearLayout.setPadding(px(22.0f), px(20.0f), px(24.0f), px(14.0f));
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        LiveArt.Portrait portrait = new LiveArt.Portrait(this.ctx);
        JSONObject profile = profile();
        portrait.of(profile);
        portrait.gold = jSONObject != null && jSONObject.optBoolean("gold");
        linearLayout2.addView(portrait, new LinearLayout.LayoutParams(px(62.0f), px(62.0f)));
        LinearLayout linearLayout3 = new LinearLayout(this.ctx);
        linearLayout3.setOrientation(1);
        linearLayout3.setPadding(px(10.0f), 0, 0, 0);
        linearLayout3.addView(fit(text(profile == null ? "Сталкер" : profile.optString("nick"), 18.0f, (jSONObject == null || !jSONObject.optBoolean("gold")) ? -923953 : -868018, true), 11.0f), wide());
        JSONObject optJSONObject = jSONObject == null ? null : jSONObject.optJSONObject("twin");
        linearLayout3.addView(fit(text("✦ " + LiveArt.styleName(optJSONObject == null ? null : optJSONObject.optString("style")), 13.0f, -19641, true), 9.0f), wide());
        TextView text = text(("off".equals(this.data.optString("mode")) ? "НЕ УЧАСТВУЕТ" : "peace".equals(this.data.optString("mode")) ? "МИРНЫЙ" : "ОТКРЫТАЯ ЗОНА").concat("  ›"), 11.0f, "off".equals(this.data.optString("mode")) ? -42424 : -7351158, true);
        text.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda57
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                LivePage.this.m525lambda$dossier$12$rustalkeranomalyLivePage(view);
            }
        });
        linearLayout3.addView(fit(text, 8.0f), wide());
        linearLayout2.addView(linearLayout3, new LinearLayout.LayoutParams(0, -2, 1.0f));
        linearLayout.addView(linearLayout2);
        JSONObject optJSONObject2 = jSONObject != null ? jSONObject.optJSONObject("total") : null;
        linearLayout.addView(rankBar(optJSONObject2), wide());
        linearLayout.addView(statRow(stat("radio", "ВСТРЕЧ", optJSONObject2 == null ? 0 : optJSONObject2.optInt("met")), stat("aim", "УБИЛ", optJSONObject2 == null ? 0 : optJSONObject2.optInt("kills"))));
        linearLayout.addView(statRow(stat("skull", "УБИТ", optJSONObject2 == null ? 0 : optJSONObject2.optInt("died")), stat("hand", "НАНЯТ", optJSONObject2 == null ? 0 : optJSONObject2.optInt("hired"))));
        linearLayout.addView(statRow(stat("coin", "ЗАРАБОТАЛ", optJSONObject2 == null ? 0 : optJSONObject2.optInt("earned")), skinLink()));
        int optInt = jSONObject == null ? 0 : jSONObject.optInt("bountyOnMe");
        if (optInt <= 0) {
            if (optJSONObject == null) {
                TextView text2 = text("Сыграйте в эту игру — двойник возьмёт ваш костюм и оружие.", 11.0f, -5792634, false);
                text2.setPadding(0, px(6.0f), 0, 0);
                linearLayout.addView(text2);
            }
            return linearLayout;
        }
        TextView fit = fit(text("ЗА ТВОЮ ГОЛОВУ: " + ShopPage.fmt(optInt) + "  ·  ВЫКУПИТЬ ›", 11.5f, -42424, true), 8.0f);
        fit.setPadding(0, px(6.0f), 0, 0);
        final int optInt2 = jSONObject.optInt("ransom");
        fit.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda58
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                LivePage.this.m526lambda$dossier$13$rustalkeranomalyLivePage(optInt2, view);
            }
        });
        linearLayout.addView(fit, wide());
        return linearLayout;
    }

    /* renamed from: lambda$dossier$12$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m525lambda$dossier$12$rustalkeranomalyLivePage(View view) {
        modeDialog();
    }

    /* renamed from: lambda$dossier$13$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m526lambda$dossier$13$rustalkeranomalyLivePage(int i, View view) {
        buy("ВЫКУП ГОЛОВЫ", "Снять все награды за вашу голову. Назначившим вернётся их ставка без доли Зоны.", i, body("action", "ransom"), "Голова выкуплена — розыск снят");
    }

    private int meetNeed() {
        JSONObject jSONObject = this.data;
        if (jSONObject == null) {
            return 1;
        }
        return jSONObject.optInt("meetMinRaids", jSONObject.optInt("raidsNeed", 1));
    }

    private static int raidsDone(JSONObject jSONObject) {
        if (jSONObject == null || !jSONObject.has("raidsDone")) {
            return -1;
        }
        return jSONObject.optInt("raidsDone", -1);
    }

    private View meetGate(JSONObject jSONObject) {
        if (peace()) {
            return null;
        }
        if (raidsDone(jSONObject) >= meetNeed()) {
            return null;
        }
        TextView text = text("", 12.0f, -923953, false);
        text.setText(guideText("Рейдеры других игроков уже приходят к тебе. Все остальные двойники — после твоего первого **платного** рейда: кнопка «В рейд» справа, твой двойник уходит на 3 часа к другим игрокам. Бесплатный первый рейд и обычные вылазки не считаются."));
        text.setPadding(px(12.0f), px(8.0f), px(12.0f), px(8.0f));
        text.setBackground(new LiveArt.PanelBg(this.ctx));
        text.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda140
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                LivePage.this.m556lambda$meetGate$14$rustalkeranomalyLivePage(view);
            }
        });
        return text;
    }

    /* renamed from: lambda$meetGate$14$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m556lambda$meetGate$14$rustalkeranomalyLivePage(View view) {
        raidDialog();
    }

    private View raidPlate(JSONObject jSONObject) {
        String str;
        if (peace()) {
            return peaceLock(new LiveArt.Plate(this.ctx, "red", "РЕЙД").icon("skull").size(15.0f));
        }
        long optLong = jSONObject != null ? jSONObject.optLong("raidUntil", 0L) : 0L;
        JSONObject optJSONObject = jSONObject == null ? null : jSONObject.optJSONObject("raid");
        boolean z = optLong > System.currentTimeMillis();
        LiveArt.Plate size = new LiveArt.Plate(this.ctx, "red", z ? "ДВОЙНИК В РЕЙДЕ" : "В РЕЙД НА 3 ЧАСА").icon("skull").size(15.0f);
        if (z) {
            long currentTimeMillis = (optLong - System.currentTimeMillis()) / 60000;
            long j = currentTimeMillis / 60;
            long j2 = currentTimeMillis % 60;
            size.sub = "ещё " + j + " ч " + j2 + " мин · убил " + (optJSONObject == null ? 0 : optJSONObject.optInt("kills")) + " · пал " + (optJSONObject == null ? 0 : optJSONObject.optInt("died"));
            JSONObject jSONObject2 = this.data;
            JSONObject optJSONObject2 = jSONObject2 == null ? null : jSONObject2.optJSONObject("loot");
            if (optJSONObject2 != null) {
                size.sub = "ещё " + j + " ч " + j2 + " мин · в рюкзаке " + optJSONObject2.optInt("bag") + " · убил " + (optJSONObject == null ? 0 : optJSONObject.optInt("kills"));
            }
            size.pulse = true;
        } else {
            priced(size, "raid");
            if (isFree("raid")) {
                size.pulse = true;
            } else if (optJSONObject != null && optJSONObject.optInt("met") > 0) {
                size.sub = "прошлый: убил " + optJSONObject.optInt("kills") + ", пал " + optJSONObject.optInt("died");
            }
        }
        JSONObject jSONObject3 = this.data;
        JSONObject optJSONObject3 = jSONObject3 == null ? null : jSONObject3.optJSONObject("raidFund");
        if (!z && optJSONObject3 != null && optJSONObject3.optInt("pool") > 0 && !isFree("raid")) {
            size.sub = "фонд недели " + ShopPage.fmt(optJSONObject3.optInt("pool"));
        }
        if (optJSONObject3 != null && optJSONObject3.has("top")) {
            int optInt = optJSONObject3.optInt("myPlace");
            if (!z && !isFree("raid")) {
                String fmt = ShopPage.fmt(optJSONObject3.optInt("pool"));
                if (optInt > 0) {
                    str = " · ты #" + optInt;
                } else {
                    str = " · топ рейдеров";
                }
                size.sub = "фонд " + fmt + str;
            }
            size.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda22
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    LivePage.this.m582lambda$raidPlate$15$rustalkeranomalyLivePage(view);
                }
            });
        } else {
            size.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda23
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    LivePage.this.m583lambda$raidPlate$16$rustalkeranomalyLivePage(view);
                }
            });
        }
        int raidsDone = raidsDone(jSONObject);
        int meetNeed = meetNeed();
        if (!z && raidsDone >= 0 && raidsDone < meetNeed && !isFree("raid")) {
            size.sub = "первый платный — и придут все двойники";
        }
        return size;
    }

    /* renamed from: lambda$raidPlate$15$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m582lambda$raidPlate$15$rustalkeranomalyLivePage(View view) {
        go(new LivePage$$ExternalSyntheticLambda12(this));
    }

    /* renamed from: lambda$raidPlate$16$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m583lambda$raidPlate$16$rustalkeranomalyLivePage(View view) {
        raidDialog();
    }

    private View stat(String str, String str2, int i) {
        return statS(str, str2, ShopPage.fmt(i));
    }

    private View statS(String str, String str2, String str3) {
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        linearLayout.addView(icon(str), new LinearLayout.LayoutParams(px(20.0f), px(20.0f)));
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(1);
        linearLayout2.setPadding(px(6.0f), 0, 0, 0);
        linearLayout2.addView(fit(text(str3, 16.0f, -19641, true), 9.0f), wide());
        linearLayout2.addView(fit(text(str2, 9.5f, -5792634, true), 7.0f), wide());
        linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(0, -2, 1.0f));
        return linearLayout;
    }

    private View statRow(View view, View view2) {
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(0);
        linearLayout.setPadding(0, px(4.0f), 0, 0);
        linearLayout.addView(view, new LinearLayout.LayoutParams(0, -2, 1.0f));
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, -2, 1.0f);
        layoutParams.leftMargin = px(6.0f);
        linearLayout.addView(view2, layoutParams);
        return linearLayout;
    }

    private View skinLink() {
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        linearLayout.addView(icon("mask"), new LinearLayout.LayoutParams(px(20.0f), px(20.0f)));
        TextView text = text("ОБЛИК ›", 13.0f, -19641, true);
        text.setPadding(px(6.0f), 0, 0, 0);
        linearLayout.addView(fit(text, 8.0f), new LinearLayout.LayoutParams(0, -2, 1.0f));
        linearLayout.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda83
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                LivePage.this.m610lambda$skinLink$17$rustalkeranomalyLivePage(view);
            }
        });
        return linearLayout;
    }

    /* renamed from: lambda$skinLink$17$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m610lambda$skinLink$17$rustalkeranomalyLivePage(View view) {
        go(new LivePage$$ExternalSyntheticLambda52(this));
    }

    private View feedPanel() {
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        linearLayout.addView(huntCard(), new LinearLayout.LayoutParams(-1, px(80.0f)));
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, 0, 1.0f);
        layoutParams.topMargin = px(6.0f);
        linearLayout.addView(feedList(), layoutParams);
        return linearLayout;
    }

    private View feedList() {
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        linearLayout.setBackground(new LiveArt.PanelBg(this.ctx));
        linearLayout.setPadding(px(22.0f), px(20.0f), px(22.0f), px(14.0f));
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setGravity(16);
        linearLayout2.addView(icon("radio"), new LinearLayout.LayoutParams(px(20.0f), px(20.0f)));
        TextView text = text("ПОКА ТЕБЯ НЕ БЫЛО", 17.0f, -19641, true);
        text.setPadding(px(8.0f), 0, 0, 0);
        linearLayout2.addView(text);
        linearLayout.addView(linearLayout2);
        ScrollView scrollView = new ScrollView(this.ctx);
        scrollView.setVerticalScrollBarEnabled(false);
        LinearLayout linearLayout3 = new LinearLayout(this.ctx);
        linearLayout3.setOrientation(1);
        JSONArray optJSONArray = this.data.optJSONArray("feed");
        if (optJSONArray == null || optJSONArray.length() == 0) {
            TextView text2 = text("Тихо. Пока твоего двойника никто не встречал.\nСыграй — и он пойдёт по чужим Зонам: его встретят, наймут, объявят в розыск.", 13.0f, -5792634, false);
            text2.setPadding(0, px(14.0f), 0, 0);
            linearLayout3.addView(text2);
        }
        for (int i = 0; optJSONArray != null && i < optJSONArray.length() && i < 30; i++) {
            linearLayout3.addView(feedRow(optJSONArray.optJSONObject(i)));
        }
        scrollView.addView(linearLayout3);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, 0, 1.0f);
        layoutParams.topMargin = px(6.0f);
        linearLayout.addView(scrollView, layoutParams);
        return linearLayout;
    }

    private View feedRow(JSONObject jSONObject) {
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        linearLayout.setPadding(px(4.0f), px(6.0f), px(4.0f), px(6.0f));
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(jSONObject.optBoolean("fresh") ? 1145049096 : 570425344);
        gradientDrawable.setStroke(px(1.0f), 587176519);
        gradientDrawable.setCornerRadius(px(6.0f));
        linearLayout.setBackground(gradientDrawable);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.topMargin = px(5.0f);
        linearLayout.setLayoutParams(layoutParams);
        final JSONObject optJSONObject = jSONObject.optJSONObject("who");
        String optString = jSONObject.optString("kind");
        LiveArt.Portrait portrait = new LiveArt.Portrait(this.ctx);
        portrait.of(optJSONObject);
        portrait.red = "slain".equals(optString) || "down".equals(optString) || "bounty_set".equals(optString);
        linearLayout.addView(portrait, new LinearLayout.LayoutParams(px(42.0f), px(42.0f)));
        TextView text = text("", 13.5f, -923953, false);
        text.setIncludeFontPadding(true);
        text.setLineSpacing(0.0f, 1.0f);
        text.setMaxLines(3);
        text.setEllipsize(TextUtils.TruncateAt.END);
        text.setText(feedText(jSONObject, optJSONObject));
        text.setPadding(px(10.0f), 0, px(6.0f), 0);
        linearLayout.addView(text, new LinearLayout.LayoutParams(0, -2, 1.0f));
        if (optJSONObject != null && ("slain".equals(optString) || "down".equals(optString))) {
            LiveArt.Plate revengePlate = revengePlate(optJSONObject, 12.0f);
            revengePlate.sub = null;
            linearLayout.addView(revengePlate, new LinearLayout.LayoutParams(px(108.0f), px(34.0f)));
        } else if ("bounty_set".equals(optString) && this.data.optJSONObject("me") != null && this.data.optJSONObject("me").optInt("bountyOnMe") > 0) {
            LiveArt.Plate size = new LiveArt.Plate(this.ctx, "steel", "ВЫКУПИТЬ").size(12.0f);
            final int optInt = this.data.optJSONObject("me").optInt("ransom");
            size.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda77
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    LivePage.this.m528lambda$feedRow$18$rustalkeranomalyLivePage(optInt, view);
                }
            });
            linearLayout.addView(size, new LinearLayout.LayoutParams(px(108.0f), px(34.0f)));
        }
        if (optJSONObject != null) {
            linearLayout.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda78
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    LivePage.this.m529lambda$feedRow$19$rustalkeranomalyLivePage(optJSONObject, view);
                }
            });
        }
        return linearLayout;
    }

    /* renamed from: lambda$feedRow$18$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m528lambda$feedRow$18$rustalkeranomalyLivePage(int i, View view) {
        buy("ВЫКУП ГОЛОВЫ", "Снять все награды за вашу голову.", i, body("action", "ransom"), "Голова выкуплена");
    }

    /* renamed from: lambda$feedRow$19$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m529lambda$feedRow$19$rustalkeranomalyLivePage(JSONObject jSONObject, View view) {
        this.host.openDossier(jSONObject.optString("id"));
    }

    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    private CharSequence feedText(JSONObject jSONObject, JSONObject jSONObject2) {
        SpannableStringBuilder spannableStringBuilder = new SpannableStringBuilder();
        String who = jSONObject2 == null ? "кто-то" : LiveArt.who(jSONObject2);
        String optString = jSONObject.optString("levelName", "");
        String str = "null".equals(optString) ? "" : optString;
        int optInt = jSONObject.optInt("amount");
        String optString2 = jSONObject.optString("kind");
        optString2.hashCode();
        char c = 65535;
        switch (optString2.hashCode()) {
            case -2048610393:
                if (optString2.equals("loot_trophy")) {
                    c = 0;
                    break;
                }
                break;
            case -953532961:
                if (optString2.equals("meet_back")) {
                    c = 1;
                    break;
                }
                break;
            case -938271470:
                if (optString2.equals("ransom")) {
                    c = 2;
                    break;
                }
                break;
            case -815229234:
                if (optString2.equals("bounty_set")) {
                    c = 3;
                    break;
                }
                break;
            case -515983257:
                if (optString2.equals("merc_award")) {
                    c = 4;
                    break;
                }
                break;
            case 117724:
                if (optString2.equals("win")) {
                    c = GO_MERC;
                    break;
                }
                break;
            case 3089570:
                if (optString2.equals("down")) {
                    c = 6;
                    break;
                }
                break;
            case 99287024:
                if (optString2.equals("hired")) {
                    c = 7;
                    break;
                }
                break;
            case 106787239:
                if (optString2.equals("raid_win")) {
                    c = '\b';
                    break;
                }
                break;
            case 108285828:
                if (optString2.equals("rated")) {
                    c = '\t';
                    break;
                }
                break;
            case 109518925:
                if (optString2.equals("slain")) {
                    c = '\n';
                    break;
                }
                break;
            case 183679830:
                if (optString2.equals("sic_lost")) {
                    c = 11;
                    break;
                }
                break;
            case 497186811:
                if (optString2.equals("bounty_back")) {
                    c = '\f';
                    break;
                }
                break;
            case 497260182:
                if (optString2.equals("bounty_done")) {
                    c = '\r';
                    break;
                }
                break;
            case 497604064:
                if (optString2.equals("bounty_paid")) {
                    c = 14;
                    break;
                }
                break;
            case 586679786:
                if (optString2.equals("hunt_won")) {
                    c = 15;
                    break;
                }
                break;
            case 1006876752:
                if (optString2.equals("hunt_lost")) {
                    c = 16;
                    break;
                }
                break;
            case 1099842154:
                if (optString2.equals("revenge")) {
                    c = 17;
                    break;
                }
                break;
            case 1387569755:
                if (optString2.equals("loot_lost")) {
                    c = 18;
                    break;
                }
                break;
            case 1387735001:
                if (optString2.equals("loot_rare")) {
                    c = 19;
                    break;
                }
                break;
            case 1387778059:
                if (optString2.equals("loot_sold")) {
                    c = 20;
                    break;
                }
                break;
            case 2084145700:
                if (optString2.equals("sic_won")) {
                    c = 21;
                    break;
                }
                break;
        }
        switch (c) {
            case 0:
                spannableStringBuilder.append((CharSequence) "Ты убил рейдера ");
                hl(spannableStringBuilder, who, -19641);
                spannableStringBuilder.append((CharSequence) " и забрал трофей: ");
                hl(spannableStringBuilder, jSONObject.optString("weapon", "вещь"), -868018);
                spannableStringBuilder.append((CharSequence) " — на складе");
                break;
            case 1:
                spannableStringBuilder.append((CharSequence) "Встреча не состоялась — жетоны вернулись: ");
                hl(spannableStringBuilder, "+" + ShopPage.fmt(optInt), -868018);
                break;
            case 2:
                hl(spannableStringBuilder, who, -19641);
                spannableStringBuilder.append((CharSequence) " выкупил голову — тебе вернулось ");
                hl(spannableStringBuilder, "+" + ShopPage.fmt(optInt), -868018);
                break;
            case 3:
                hl(spannableStringBuilder, who, -19641);
                spannableStringBuilder.append((CharSequence) " назначил награду ");
                hl(spannableStringBuilder, ShopPage.fmt(optInt), -42424);
                spannableStringBuilder.append((CharSequence) " за твою голову — охотники идут к тебе в игру");
                break;
            case 4:
                int optInt2 = jSONObject.optInt("place");
                spannableStringBuilder.append((CharSequence) "Лучший наёмник недели: ");
                if (optInt2 > 0) {
                    spannableStringBuilder.append((CharSequence) (optInt2 + " место, "));
                }
                hl(spannableStringBuilder, "+" + ShopPage.fmt(optInt), -868018);
                break;
            case GO_MERC /* 5 */:
                spannableStringBuilder.append((CharSequence) "Твой двойник убил ");
                hl(spannableStringBuilder, who, -19641);
                spannableStringBuilder.append((CharSequence) " в его Зоне");
                break;
            case GO_RAID /* 6 */:
                spannableStringBuilder.append((CharSequence) "Твоего двойника убил ");
                hl(spannableStringBuilder, who, -42424);
                if (!str.isEmpty()) {
                    spannableStringBuilder.append((CharSequence) " — ").append((CharSequence) str);
                    break;
                }
                break;
            case GO_ARSENAL /* 7 */:
                hl(spannableStringBuilder, who, -19641);
                spannableStringBuilder.append((CharSequence) " нанял твой клон");
                if (optInt > 0) {
                    spannableStringBuilder.append((CharSequence) " · ");
                    hl(spannableStringBuilder, "+" + ShopPage.fmt(optInt), -868018);
                    break;
                }
                break;
            case GO_LOOK /* 8 */:
                spannableStringBuilder.append((CharSequence) "Рейд: твой двойник убил ");
                hl(spannableStringBuilder, who, -19641);
                if (!str.isEmpty()) {
                    spannableStringBuilder.append((CharSequence) " — ").append((CharSequence) str);
                    break;
                }
                break;
            case GO_MARKET /* 9 */:
                hl(spannableStringBuilder, who, -19641);
                spannableStringBuilder.append((CharSequence) " оценил твоего клона: ");
                hl(spannableStringBuilder, Math.max(1, Math.min(GO_MERC, optInt)) + "★", -868018);
                break;
            case '\n':
                spannableStringBuilder.append((CharSequence) "Тебя убил двойник ");
                hl(spannableStringBuilder, who, -42424);
                if (!str.isEmpty()) {
                    spannableStringBuilder.append((CharSequence) " — ").append((CharSequence) str);
                    break;
                }
                break;
            case 11:
                hl(spannableStringBuilder, who, -42424);
                spannableStringBuilder.append((CharSequence) " отбился от твоего двойника");
                break;
            case '\f':
                spannableStringBuilder.append((CharSequence) "Награда за ");
                hl(spannableStringBuilder, who, -19641);
                spannableStringBuilder.append((CharSequence) " вернулась: ");
                hl(spannableStringBuilder, "+" + ShopPage.fmt(optInt), -868018);
                break;
            case '\r':
                spannableStringBuilder.append((CharSequence) "Награду за ");
                hl(spannableStringBuilder, who, -19641);
                spannableStringBuilder.append((CharSequence) " забрали: ");
                spannableStringBuilder.append((CharSequence) ShopPage.fmt(optInt));
                break;
            case 14:
                spannableStringBuilder.append((CharSequence) "Награда за голову ");
                hl(spannableStringBuilder, who, -19641);
                spannableStringBuilder.append((CharSequence) " твоя: ");
                hl(spannableStringBuilder, "+" + ShopPage.fmt(optInt), -868018);
                break;
            case 15:
                spannableStringBuilder.append((CharSequence) "Твой клон-охотник убил ");
                hl(spannableStringBuilder, who, -19641);
                spannableStringBuilder.append((CharSequence) " и забрал его голову");
                break;
            case 16:
                hl(spannableStringBuilder, who, -42424);
                spannableStringBuilder.append((CharSequence) " отбился от твоего клона-охотника");
                break;
            case 17:
                hl(spannableStringBuilder, who, -42424);
                spannableStringBuilder.append((CharSequence) " отомстил — твой двойник пал");
                break;
            case 18:
                hl(spannableStringBuilder, who, -42424);
                spannableStringBuilder.append((CharSequence) " убил твоего рейдера и забрал из рюкзака: ");
                spannableStringBuilder.append((CharSequence) jSONObject.optString("weapon", "вещь"));
                break;
            case 19:
                spannableStringBuilder.append((CharSequence) "Редкая добыча в рюкзаке рейда: ");
                hl(spannableStringBuilder, jSONObject.optString("weapon", "трофей"), -868018);
                break;
            case 20:
                hl(spannableStringBuilder, who, -19641);
                spannableStringBuilder.append((CharSequence) " купил на барахолке ");
                spannableStringBuilder.append((CharSequence) jSONObject.optString("weapon", "твою вещь"));
                spannableStringBuilder.append((CharSequence) " — тебе ");
                hl(spannableStringBuilder, "+" + ShopPage.fmt(optInt), -868018);
                break;
            case 21:
                spannableStringBuilder.append((CharSequence) "Твой двойник настиг ");
                hl(spannableStringBuilder, who, -19641);
                spannableStringBuilder.append((CharSequence) " и убил");
                break;
            default:
                spannableStringBuilder.append((CharSequence) "Событие в Зоне");
                break;
        }
        spannableStringBuilder.append((CharSequence) "\n");
        int length = spannableStringBuilder.length();
        spannableStringBuilder.append((CharSequence) ago(jSONObject.optLong("at")));
        spannableStringBuilder.setSpan(new ForegroundColorSpan(-5792634), length, spannableStringBuilder.length(), 33);
        spannableStringBuilder.setSpan(new RelativeSizeSpan(0.82f), length, spannableStringBuilder.length(), 33);
        return spannableStringBuilder;
    }

    private static void hl(SpannableStringBuilder spannableStringBuilder, String str, int i) {
        int length = spannableStringBuilder.length();
        spannableStringBuilder.append((CharSequence) str);
        spannableStringBuilder.setSpan(new ForegroundColorSpan(i), length, spannableStringBuilder.length(), 33);
        spannableStringBuilder.setSpan(new BoldFace(), length, spannableStringBuilder.length(), 33);
    }

    private static final class BoldFace extends MetricAffectingSpan {
        private BoldFace() {
        }

        @Override // android.text.style.CharacterStyle
        public void updateDrawState(TextPaint textPaint) {
            textPaint.setTypeface(SocialArt.COND);
        }

        @Override // android.text.style.MetricAffectingSpan
        public void updateMeasureState(TextPaint textPaint) {
            textPaint.setTypeface(SocialArt.COND);
        }
    }

    private View actions() {
        String str;
        String str2;
        String str3;
        String str4;
        String str5;
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        JSONArray optJSONArray = this.data.optJSONArray("foes");
        LiveArt.Plate size = new LiveArt.Plate(this.ctx, "red", "ОТОМСТИТЬ").icon("aim").size(18.0f);
        size.badge = optJSONArray == null ? 0 : optJSONArray.length();
        size.pulse = size.badge > 0;
        if (size.badge > 0) {
            str = "кровников: " + size.badge;
        } else {
            str = "кровников нет";
        }
        size.sub = str;
        size.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda99
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                LivePage.this.m482lambda$actions$20$rustalkeranomalyLivePage(view);
            }
        });
        linearLayout.addView(size, lpw(1.0f, 0, true));
        linearLayout.addView(raidPlate(this.data.optJSONObject("me")), lpw(1.0f, GO_MERC, true));
        linearLayout.addView(marketPlate(), lpw(1.0f, GO_MERC, true));
        LiveArt.Plate size2 = new LiveArt.Plate(this.ctx, "amber", "НАНЯТЬ").icon("hand").size(18.0f);
        size2.sub = "напарника в ходку";
        size2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda100
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                LivePage.this.m483lambda$actions$21$rustalkeranomalyLivePage(view);
            }
        });
        linearLayout.addView(size2, lpw(1.0f, GO_MERC, true));
        JSONObject optJSONObject = this.data.optJSONObject("merc");
        LiveArt.Plate size3 = new LiveArt.Plate(this.ctx, "amber", "МОЙ КЛОН").icon("star").size(18.0f);
        if (optJSONObject == null) {
            str3 = "наёмник: уровень и навыки";
        } else {
            int mercLevel = mercLevel(optJSONObject);
            if (optJSONObject.optInt("starsN") > 0) {
                str2 = " · ★ " + one(optJSONObject.optDouble("stars"));
            } else {
                str2 = "";
            }
            str3 = "наёмник ур. " + mercLevel + str2;
        }
        size3.sub = str3;
        size3.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda101
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                LivePage.this.m484lambda$actions$22$rustalkeranomalyLivePage(view);
            }
        });
        linearLayout.addView(size3, lpw(1.0f, GO_MERC, true));
        LiveArt.Plate size4 = new LiveArt.Plate(this.ctx, "amber", "АРСЕНАЛ").icon("shield").size(18.0f);
        int ownedCount = ownedCount();
        if (ownedCount > 0) {
            str4 = "твоих вещей: " + ownedCount + " · навсегда";
        } else {
            str4 = "оружие и броня навсегда";
        }
        size4.sub = str4;
        size4.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda102
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                LivePage.this.m485lambda$actions$23$rustalkeranomalyLivePage(view);
            }
        });
        linearLayout.addView(size4, lpw(1.0f, GO_MERC, true));
        LiveArt.Plate size5 = new LiveArt.Plate(this.ctx, "amber", "РОЗЫСК").icon("binoc").size(18.0f);
        JSONArray optJSONArray2 = this.data.optJSONArray("wanted");
        if (optJSONArray2 == null || optJSONArray2.length() == 0) {
            str5 = "назначь награду";
        } else {
            str5 = "в розыске: " + optJSONArray2.length();
        }
        size5.sub = str5;
        size5.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda103
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                LivePage.this.m486lambda$actions$24$rustalkeranomalyLivePage(view);
            }
        });
        linearLayout.addView(size5, lpw(1.0f, GO_MERC, true));
        return linearLayout;
    }

    /* renamed from: lambda$actions$20$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m482lambda$actions$20$rustalkeranomalyLivePage(View view) {
        go(new LivePage$$ExternalSyntheticLambda61(this));
    }

    /* renamed from: lambda$actions$21$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m483lambda$actions$21$rustalkeranomalyLivePage(View view) {
        go(new LivePage$$ExternalSyntheticLambda62(this));
    }

    /* renamed from: lambda$actions$22$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m484lambda$actions$22$rustalkeranomalyLivePage(View view) {
        openMerc();
    }

    /* renamed from: lambda$actions$23$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m485lambda$actions$23$rustalkeranomalyLivePage(View view) {
        go(new LivePage$$ExternalSyntheticLambda63(this));
    }

    /* renamed from: lambda$actions$24$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m486lambda$actions$24$rustalkeranomalyLivePage(View view) {
        go(new LivePage$$ExternalSyntheticLambda6(this));
    }

    private View offPanel() {
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        linearLayout.setGravity(17);
        linearLayout.setBackground(new LiveArt.PanelBg(this.ctx));
        linearLayout.setPadding(px(30.0f), px(22.0f), px(30.0f), px(22.0f));
        linearLayout.addView(text("ТЫ ВНЕ ИГРЫ", 26.0f, -42424, true));
        TextView text = text("Твоего двойника нет в чужих Зонах, а у тебя не появляются двойники других игроков. Розыск, месть и наём выключены.", 14.0f, -923953, false);
        text.setGravity(17);
        text.setPadding(0, px(8.0f), 0, px(14.0f));
        linearLayout.addView(text);
        LiveArt.Plate size = new LiveArt.Plate(this.ctx, "amber", "ВКЛЮЧИТЬ").size(20.0f);
        size.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda41
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                LivePage.this.m559lambda$offPanel$25$rustalkeranomalyLivePage(view);
            }
        });
        linearLayout.addView(size, new LinearLayout.LayoutParams(px(260.0f), px(62.0f)));
        return linearLayout;
    }

    /* renamed from: lambda$offPanel$25$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m559lambda$offPanel$25$rustalkeranomalyLivePage(View view) {
        setMode("open");
    }

    private void modeDialog() {
        LinearLayout dialog = dialog("УЧАСТИЕ", "Действует во всех играх сразу. Выключить можно в любой момент — и здесь, и в «Настройках».");
        String optString = this.data.optString("mode");
        String[][] strArr = {new String[]{"open", "ОТКРЫТАЯ ЗОНА", "Двойник ходит у всех: его встречают, нанимают, на него охотятся. Рейдеров встречаешь сразу, остальных чужих двойников — после своего первого платного рейда."}, new String[]{"peace", "МИРНЫЙ", "Двойник не нападает и на тебя не охотятся: ни мести, ни розыска, ни натравленных, ни рейдов — ни от тебя, ни на тебя. Чужих двойников встречаешь мирными."}, new String[]{"off", "ВЫКЛЮЧИТЬ ВСЁ", "Ни твоего двойника у других, ни чужих у тебя. Награды за твою голову не исчезают: они ждут своего срока, охотники вернутся, если снова включишь Открытую Зону."}};
        for (int i = 0; i < 3; i++) {
            final String[] strArr2 = strArr[i];
            LiveArt.Plate size = new LiveArt.Plate(this.ctx, strArr2[0].equals(optString) ? "amber" : "steel", strArr2[1]).size(16.0f);
            size.sub = strArr2[0].equals(optString) ? "выбрано" : null;
            size.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda33
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    LivePage.this.m558lambda$modeDialog$26$rustalkeranomalyLivePage(strArr2, view);
                }
            });
            dialog.addView(size, new LinearLayout.LayoutParams(-1, px(52.0f)));
            TextView text = text(strArr2[2], 11.5f, -5792634, false);
            text.setPadding(px(6.0f), 0, px(6.0f), px(8.0f));
            dialog.addView(text);
        }
    }

    /* renamed from: lambda$modeDialog$26$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m558lambda$modeDialog$26$rustalkeranomalyLivePage(String[] strArr, View view) {
        closeLayer();
        setMode(strArr[0]);
    }

    private void setMode(final String str) {
        if (this.busy) {
            return;
        }
        call(true, "live", body("action", "mode", "mode", str, "price", 0), new Done() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda142
            @Override // ru.stalker.anomaly.LivePage.Done
            public final void run(ShopApi.Reply reply) {
                LivePage.this.m606lambda$setMode$28$rustalkeranomalyLivePage(str, reply);
            }
        });
    }

    /* renamed from: lambda$setMode$28$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m606lambda$setMode$28$rustalkeranomalyLivePage(String str, ShopApi.Reply reply) {
        if (reply == null || !reply.ok()) {
            show(reply == null ? "Нет связи с сервером" : SocialApi.error(reply), false);
            return;
        }
        LiveSync.setOn(this.ctx, !"off".equals(str));
        show("off".equals(str) ? "Ты вне игры: двойников больше не будет" : "peace".equals(str) ? "Мирный режим" : "Ты в Открытой Зоне", true);
        load(new Runnable() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda55
            @Override // java.lang.Runnable
            public final void run() {
                LivePage.this.m605lambda$setMode$27$rustalkeranomalyLivePage();
            }
        });
    }

    /* renamed from: lambda$setMode$27$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m605lambda$setMode$27$rustalkeranomalyLivePage() {
        Runnable runnable = this.current;
        if (runnable != null) {
            runnable.run();
        }
    }

    private boolean coming(JSONObject jSONObject) {
        JSONObject jSONObject2 = this.data;
        JSONArray optJSONArray = jSONObject2 == null ? null : jSONObject2.optJSONArray("foes");
        for (int i = 0; jSONObject != null && optJSONArray != null && i < optJSONArray.length(); i++) {
            if (optJSONArray.optJSONObject(i).optString("id").equals(jSONObject.optString("id"))) {
                return optJSONArray.optJSONObject(i).optBoolean("coming");
            }
        }
        return false;
    }

    private LiveArt.Plate revengePlate(final JSONObject jSONObject, float f) {
        if (coming(jSONObject)) {
            LiveArt.Plate size = new LiveArt.Plate(this.ctx, "steel", "УЖЕ ИДЁТ").size(f);
            size.sub = "в твою следующую ходку";
            size.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda89
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    LivePage.this.m595lambda$revengePlate$29$rustalkeranomalyLivePage(jSONObject, view);
                }
            });
            return size;
        }
        LiveArt.Plate priced = priced(new LiveArt.Plate(this.ctx, "red", "ОТОМСТИТЬ").size(f), "revenge");
        priced.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda90
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                LivePage.this.m596lambda$revengePlate$30$rustalkeranomalyLivePage(jSONObject, view);
            }
        });
        return priced;
    }

    /* renamed from: lambda$revengePlate$29$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m595lambda$revengePlate$29$rustalkeranomalyLivePage(JSONObject jSONObject, View view) {
        show(LiveArt.who(jSONObject) + " придёт в твою следующую ходку врагом — сыграй, и встретишь его", true);
    }

    /* renamed from: lambda$revengePlate$30$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m596lambda$revengePlate$30$rustalkeranomalyLivePage(JSONObject jSONObject, View view) {
        revengeDialog(jSONObject);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* renamed from: buildKill, reason: merged with bridge method [inline-methods] */
    public void m592lambda$renderHub$10$rustalkeranomalyLivePage(JSONObject jSONObject) {
        JSONArray optJSONArray;
        final JSONObject optJSONObject = jSONObject.optJSONObject("who");
        boolean equals = "slain".equals(jSONObject.optString("kind"));
        FrameLayout screen = screen("bg_kill", null, null);
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(px(26.0f), px(58.0f), px(10.0f), px(16.0f));
        TextView text = text(equals ? "ТЕБЯ УБИЛ" : "ТВОЕГО ДВОЙНИКА", 34.0f, -923953, true);
        text.setShadowLayer(px(4.0f), 0.0f, px(2.0f), -16777216);
        linearLayout.addView(fit(text, 18.0f), wide());
        TextView text2 = text(equals ? "ЖИВОЙ ИГРОК" : "УБИЛ ЖИВОЙ ИГРОК", 38.0f, -42424, true);
        text2.setShadowLayer(px(6.0f), 0.0f, 0.0f, -1428147669);
        linearLayout.addView(fit(text2, 20.0f), wide());
        String optString = jSONObject.optString("levelName", "");
        if ("null".equals(optString)) {
            optString = "";
        }
        TextView text3 = text((optString.isEmpty() ? "" : optString + "  ·  ") + ago(jSONObject.optLong("at")), 15.0f, -1517384, true);
        text3.setPadding(0, px(8.0f), 0, px(12.0f));
        linearLayout.addView(text3);
        JSONArray optJSONArray2 = this.data.optJSONArray("foes");
        for (int i = 0; optJSONArray2 != null && i < optJSONArray2.length(); i++) {
            JSONObject optJSONObject2 = optJSONArray2.optJSONObject(i);
            if (optJSONObject != null && optJSONObject2.optString("id").equals(optJSONObject.optString("id")) && (optJSONArray = optJSONObject2.optJSONArray("score")) != null && optJSONArray.optInt(0) + optJSONArray.optInt(1) > 0) {
                linearLayout.addView(text("СЧЁТ  " + optJSONArray.optInt(1) + " : " + optJSONArray.optInt(0), 22.0f, -42424, true));
                linearLayout.addView(text("ты : он", 11.0f, -5792634, false));
            }
        }
        if (optJSONObject != null) {
            JSONArray optJSONArray3 = this.data.optJSONArray("hire");
            JSONArray optJSONArray4 = this.data.optJSONArray("wanted");
            int i2 = -1;
            String str = null;
            for (int i3 = 0; optJSONArray3 != null && i3 < optJSONArray3.length(); i3++) {
                if (optJSONArray3.optJSONObject(i3).optString("id").equals(optJSONObject.optString("id"))) {
                    String optString2 = optJSONArray3.optJSONObject(i3).optString("style");
                    i2 = optJSONArray3.optJSONObject(i3).optInt("kills");
                    str = optString2;
                }
            }
            int i4 = 0;
            for (int i5 = 0; optJSONArray4 != null && i5 < optJSONArray4.length(); i5++) {
                if (optJSONArray4.optJSONObject(i5).optString("id").equals(optJSONObject.optString("id"))) {
                    i4 = optJSONArray4.optJSONObject(i5).optInt("sum");
                }
            }
            StringBuilder sb = new StringBuilder();
            if (str != null) {
                sb.append(LiveArt.styleName(str));
                sb.append(i2 >= 0 ? " · убил живых: " + i2 : "");
            }
            if (i4 > 0) {
                sb.append(sb.length() > 0 ? "\n" : "");
                sb.append("За его голову уже ");
                sb.append(ShopPage.fmt(i4));
                sb.append(" — охотники идут к нему");
            } else {
                sb.append(sb.length() > 0 ? "\n" : "");
                sb.append("Назначь награду — и за ним пойдёт вся Зона");
            }
            TextView text4 = text(sb.toString(), 15.0f, -1517384, true);
            text4.setPadding(0, px(10.0f), 0, 0);
            linearLayout.addView(text4, wide());
        }
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setGravity(80);
        LiveArt.Plate revengePlate = revengePlate(optJSONObject, 22.0f);
        revengePlate.pulse = !coming(optJSONObject);
        linearLayout2.addView(revengePlate, new LinearLayout.LayoutParams(0, px(72.0f), 1.5f));
        LiveArt.Plate size = new LiveArt.Plate(this.ctx, "steel", "НАГРАДА").size(15.0f);
        size.sub = "за голову";
        if (peace()) {
            peaceLock(size);
        } else {
            size.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda18
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    LivePage.this.m505lambda$buildKill$31$rustalkeranomalyLivePage(optJSONObject, view);
                }
            });
        }
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, px(60.0f), 1.0f);
        layoutParams.leftMargin = px(8.0f);
        linearLayout2.addView(size, layoutParams);
        LiveArt.Plate size2 = new LiveArt.Plate(this.ctx, "steel", "ПРОСТИТЬ").size(15.0f);
        size2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda19
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                LivePage.this.m506lambda$buildKill$32$rustalkeranomalyLivePage(view);
            }
        });
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(0, px(60.0f), 1.0f);
        layoutParams2.leftMargin = px(8.0f);
        linearLayout2.addView(size2, layoutParams2);
        linearLayout.addView(new View(this.ctx), new LinearLayout.LayoutParams(-1, 0, 1.0f));
        linearLayout.addView(linearLayout2);
        float f = this.ctx.getResources().getDisplayMetrics().widthPixels;
        screen.addView(linearLayout, new FrameLayout.LayoutParams((int) (0.66f * f), -1, 8388611));
        LinearLayout linearLayout3 = new LinearLayout(this.ctx);
        linearLayout3.setOrientation(1);
        linearLayout3.setGravity(1);
        linearLayout3.setPadding(0, px(58.0f), px(24.0f), px(16.0f));
        LiveArt.Portrait portrait = new LiveArt.Portrait(this.ctx);
        portrait.of(optJSONObject);
        portrait.red = true;
        portrait.stamp = "blood";
        linearLayout3.addView(portrait, new LinearLayout.LayoutParams(px(180.0f), px(180.0f)));
        TextView text5 = text(optJSONObject == null ? "" : optJSONObject.optString("nick").toUpperCase(), 26.0f, -923953, true);
        text5.setGravity(17);
        linearLayout3.addView(fit(text5, 12.0f), wide());
        String optString3 = optJSONObject != null ? optJSONObject.optString("tag", "") : "";
        if (!optString3.isEmpty() && !"null".equals(optString3)) {
            linearLayout3.addView(text("[" + optString3 + "]", 15.0f, -5792634, true));
        }
        if (optJSONObject != null) {
            linearLayout3.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda20
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    LivePage.this.m507lambda$buildKill$33$rustalkeranomalyLivePage(optJSONObject, view);
                }
            });
        }
        screen.addView(linearLayout3, new FrameLayout.LayoutParams((int) (f * 0.34f), -1, 8388613));
        set(screen);
    }

    /* renamed from: lambda$buildKill$31$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m505lambda$buildKill$31$rustalkeranomalyLivePage(JSONObject jSONObject, View view) {
        bountyDialog(jSONObject);
    }

    /* renamed from: lambda$buildKill$32$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m506lambda$buildKill$32$rustalkeranomalyLivePage(View view) {
        back();
    }

    /* renamed from: lambda$buildKill$33$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m507lambda$buildKill$33$rustalkeranomalyLivePage(JSONObject jSONObject, View view) {
        this.host.openDossier(jSONObject.optString("id"));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void buildFoes() {
        FrameLayout screen = screen("bg_kill", "КРОВНИКИ", "skull");
        JSONArray optJSONArray = this.data.optJSONArray("foes");
        ScrollView scrollView = new ScrollView(this.ctx);
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        if (optJSONArray == null || optJSONArray.length() == 0) {
            TextView text = text("Кровников нет: за неделю тебя и твоего двойника никто не трогал.\nКогда тебя убьёт живой игрок — он появится здесь, и за ним можно будет пойти.", 15.0f, -923953, false);
            text.setGravity(17);
            text.setPadding(px(30.0f), px(40.0f), px(30.0f), 0);
            linearLayout.addView(text);
        }
        LinearLayout linearLayout2 = null;
        int i = 0;
        while (true) {
            float f = 8.0f;
            if (optJSONArray == null || i >= optJSONArray.length()) {
                break;
            }
            int i2 = i % 2;
            if (i2 == 0) {
                linearLayout2 = new LinearLayout(this.ctx);
                linearLayout2.setOrientation(0);
                linearLayout.addView(linearLayout2, lpTop(GO_LOOK));
            }
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, -2, 1.0f);
            if (i2 == 0) {
                f = 0.0f;
            }
            layoutParams.leftMargin = px(f);
            linearLayout2.addView(foeCard(optJSONArray.optJSONObject(i)), layoutParams);
            i++;
        }
        if (optJSONArray != null && optJSONArray.length() % 2 == 1 && linearLayout2 != null) {
            linearLayout2.addView(new View(this.ctx), lpw(1.0f, GO_LOOK));
        }
        scrollView.addView(linearLayout);
        FrameLayout.LayoutParams mm = mm();
        mm.topMargin = px(52.0f);
        int px = px(12.0f);
        mm.rightMargin = px;
        mm.leftMargin = px;
        mm.bottomMargin = px(8.0f);
        screen.addView(scrollView, mm);
        set(screen);
    }

    private View foeCard(final JSONObject jSONObject) {
        String str;
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        linearLayout.setBackground(new LiveArt.PanelBg(this.ctx));
        linearLayout.setPadding(px(20.0f), px(20.0f), px(20.0f), px(16.0f));
        LiveArt.Portrait portrait = new LiveArt.Portrait(this.ctx);
        portrait.of(jSONObject);
        portrait.red = true;
        portrait.stamp = "blood";
        portrait.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda15
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                LivePage.this.m532lambda$foeCard$34$rustalkeranomalyLivePage(jSONObject, view);
            }
        });
        linearLayout.addView(portrait, new LinearLayout.LayoutParams(px(92.0f), px(92.0f)));
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(1);
        linearLayout2.setPadding(px(10.0f), 0, 0, 0);
        linearLayout2.addView(fit(text(LiveArt.who(jSONObject), 17.0f, -923953, true), 10.0f), wide());
        JSONArray optJSONArray = jSONObject.optJSONArray("score");
        if (optJSONArray == null || optJSONArray.optInt(0) + optJSONArray.optInt(1) <= 0) {
            str = "";
        } else {
            str = "СЧЁТ  " + optJSONArray.optInt(1) + " : " + optJSONArray.optInt(0) + "   ·   ";
        }
        linearLayout2.addView(text(str + ago(jSONObject.optLong("at")), 12.5f, -42424, true));
        LinearLayout linearLayout3 = new LinearLayout(this.ctx);
        linearLayout3.setPadding(0, px(6.0f), 0, 0);
        linearLayout3.addView(revengePlate(jSONObject, 13.0f), lpw(1.0f, 0, px(46.0f)));
        LiveArt.Plate price = new LiveArt.Plate(this.ctx, "steel", "НАТРАВИТЬ").size(12.0f).price(price("sic"));
        if (peace()) {
            peaceLock(price);
        } else {
            price.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda16
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    LivePage.this.m533lambda$foeCard$35$rustalkeranomalyLivePage(jSONObject, view);
                }
            });
        }
        linearLayout3.addView(price, lpw(1.0f, GO_RAID, px(46.0f)));
        linearLayout2.addView(linearLayout3);
        boolean peace = peace();
        TextView text = text(peace ? "РОЗЫСК — недоступно в мирном режиме" : "НАЗНАЧИТЬ НАГРАДУ ЗА ГОЛОВУ ›", 11.5f, peace ? -5792634 : -19641, true);
        text.setPadding(0, px(6.0f), 0, 0);
        if (!peace) {
            text.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda17
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    LivePage.this.m534lambda$foeCard$36$rustalkeranomalyLivePage(jSONObject, view);
                }
            });
        }
        linearLayout2.addView(fit(text, 8.0f), wide());
        linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(0, -2, 1.0f));
        return linearLayout;
    }

    /* renamed from: lambda$foeCard$34$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m532lambda$foeCard$34$rustalkeranomalyLivePage(JSONObject jSONObject, View view) {
        this.host.openDossier(jSONObject.optString("id"));
    }

    /* renamed from: lambda$foeCard$35$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m533lambda$foeCard$35$rustalkeranomalyLivePage(JSONObject jSONObject, View view) {
        buy("НАТРАВИТЬ ДВОЙНИКА", "Твой двойник в бронежилете придёт врагом прямо в игру к сталкеру " + LiveArt.who(jSONObject) + ". Убьёт — очко тебе во вражде.", price("sic"), body("action", "sic", "target", jSONObject.optString("id")), "Двойник вышел на охоту");
    }

    /* renamed from: lambda$foeCard$36$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m534lambda$foeCard$36$rustalkeranomalyLivePage(JSONObject jSONObject, View view) {
        bountyDialog(jSONObject);
    }

    private void revengeDialog(JSONObject jSONObject) {
        if (jSONObject == null) {
            return;
        }
        buy("ОТОМСТИТЬ", LiveArt.who(jSONObject) + " придёт в твою следующую ходку врагом — не позже чем через полминуты после начала. Убьёшь — очко во вражде.", price("revenge"), body("action", "revenge", "target", jSONObject.optString("id")), "Кровник уже идёт к тебе. Заходи в игру");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void buildWanted() {
        String str;
        LinearLayout linearLayout;
        FrameLayout screen = screen("bg_board", "РОЗЫСК", "binoc");
        JSONArray optJSONArray = this.data.optJSONArray("wanted");
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        int i = 0;
        linearLayout2.setOrientation(0);
        ScrollView scrollView = new ScrollView(this.ctx);
        scrollView.setVerticalScrollBarEnabled(false);
        LinearLayout linearLayout3 = new LinearLayout(this.ctx);
        linearLayout3.setOrientation(1);
        int i2 = (int) (this.ctx.getResources().getDisplayMetrics().widthPixels * 0.68f);
        int i3 = GO_LOOK;
        if (optJSONArray == null || optJSONArray.length() == 0) {
            TextView text = text("Доска пуста. Назначь награду за голову обидчика — и охотники, клоны живых игроков, пойдут к нему в игру убивать его.", 15.0f, -923953, false);
            text.setPadding(px(20.0f), px(30.0f), px(20.0f), 0);
            linearLayout3.addView(text);
        } else {
            int px = (i2 - (px(8.0f) * GO_MERC)) / 4;
            int i4 = (int) (px * 1.36f);
            LinearLayout linearLayout4 = null;
            int i5 = 0;
            while (i5 < optJSONArray.length()) {
                if (i5 % 4 == 0) {
                    linearLayout = new LinearLayout(this.ctx);
                    linearLayout.setOrientation(i);
                    linearLayout3.addView(linearLayout, lpTop(i3));
                } else {
                    linearLayout = linearLayout4;
                }
                final JSONObject optJSONObject = optJSONArray.optJSONObject(i5);
                LiveArt.Poster poster = new LiveArt.Poster(this.ctx);
                poster.who = optJSONObject;
                poster.sum = optJSONObject.optInt("sum");
                poster.legend = i5 == 0;
                poster.setRotation((((i5 * 37) % GO_ARSENAL) - 3) * 0.6f);
                poster.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda48
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        LivePage.this.m512lambda$buildWanted$37$rustalkeranomalyLivePage(optJSONObject, view);
                    }
                });
                LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(px, i4);
                layoutParams.leftMargin = px(8.0f);
                linearLayout.addView(poster, layoutParams);
                i5++;
                linearLayout4 = linearLayout;
                i = 0;
                i3 = GO_LOOK;
            }
        }
        scrollView.addView(linearLayout3);
        linearLayout2.addView(scrollView, new LinearLayout.LayoutParams(i2, -1));
        LinearLayout linearLayout5 = new LinearLayout(this.ctx);
        linearLayout5.setOrientation(1);
        linearLayout5.setBackground(new LiveArt.PanelBg(this.ctx));
        linearLayout5.setPadding(px(20.0f), px(20.0f), px(20.0f), px(14.0f));
        final JSONObject optJSONObject2 = this.data.optJSONObject("me");
        int optInt = optJSONObject2 == null ? 0 : optJSONObject2.optInt("bountyOnMe");
        linearLayout5.addView(label("ЗА ТВОЮ ГОЛОВУ", 11.0f, -5792634));
        if (optInt > 0) {
            str = ShopPage.fmt(optInt) + " жетонов";
        } else {
            str = "чисто";
        }
        linearLayout5.addView(text(str, 19.0f, optInt > 0 ? -42424 : -7351158, true));
        if (optInt > 0) {
            LiveArt.Plate price = new LiveArt.Plate(this.ctx, "steel", "ВЫКУПИТЬ").size(13.0f).price(optJSONObject2.optInt("ransom"));
            price.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda49
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    LivePage.this.m513lambda$buildWanted$38$rustalkeranomalyLivePage(optJSONObject2, view);
                }
            });
            linearLayout5.addView(price, lpTopH(4, 46));
        }
        LiveArt.Plate size = new LiveArt.Plate(this.ctx, "amber", "НАЗНАЧИТЬ").size(16.0f);
        size.sub = "награду за голову";
        if (peace()) {
            peaceLock(size);
        } else {
            size.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda50
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    LivePage.this.m514lambda$buildWanted$39$rustalkeranomalyLivePage(view);
                }
            });
        }
        linearLayout5.addView(size, lpTopH(10, 58));
        linearLayout5.addView(label("ЛЕГЕНДЫ ЗОНЫ", 11.0f, -5792634), lpTop(12));
        JSONArray optJSONArray2 = this.data.optJSONArray("legends");
        int i6 = 0;
        while (optJSONArray2 != null && i6 < optJSONArray2.length() && i6 < 4) {
            final JSONObject optJSONObject3 = optJSONArray2.optJSONObject(i6);
            int i7 = i6 + 1;
            TextView text2 = text(i7 + ". " + optJSONObject3.optString("nick") + "  ·  убил " + optJSONObject3.optInt("kills"), 12.5f, i6 == 0 ? -868018 : -923953, i6 == 0);
            text2.setSingleLine(true);
            text2.setEllipsize(TextUtils.TruncateAt.END);
            text2.setPadding(0, px(3.0f), 0, 0);
            text2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda51
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    LivePage.this.m515lambda$buildWanted$40$rustalkeranomalyLivePage(optJSONObject3, view);
                }
            });
            linearLayout5.addView(text2);
            i6 = i7;
        }
        ScrollView scrollView2 = new ScrollView(this.ctx);
        scrollView2.setVerticalScrollBarEnabled(false);
        scrollView2.setFillViewport(true);
        scrollView2.addView(linearLayout5);
        linearLayout2.addView(scrollView2, lpw(1.0f, GO_LOOK));
        FrameLayout.LayoutParams mm = mm();
        mm.topMargin = px(52.0f);
        int px2 = px(10.0f);
        mm.rightMargin = px2;
        mm.leftMargin = px2;
        mm.bottomMargin = px(8.0f);
        screen.addView(linearLayout2, mm);
        set(screen);
    }

    /* renamed from: lambda$buildWanted$37$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m512lambda$buildWanted$37$rustalkeranomalyLivePage(JSONObject jSONObject, View view) {
        posterDialog(jSONObject);
    }

    /* renamed from: lambda$buildWanted$38$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m513lambda$buildWanted$38$rustalkeranomalyLivePage(JSONObject jSONObject, View view) {
        buy("ВЫКУП ГОЛОВЫ", "Снять все награды за вашу голову. Назначившим вернётся ставка без доли Зоны.", jSONObject.optInt("ransom"), body("action", "ransom"), "Голова выкуплена — розыск снят");
    }

    /* renamed from: lambda$buildWanted$39$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m514lambda$buildWanted$39$rustalkeranomalyLivePage(View view) {
        bountyDialog(null);
    }

    /* renamed from: lambda$buildWanted$40$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m515lambda$buildWanted$40$rustalkeranomalyLivePage(JSONObject jSONObject, View view) {
        this.host.openDossier(jSONObject.optString("id"));
    }

    private void posterDialog(final JSONObject jSONObject) {
        LinearLayout dialog = dialog(LiveArt.who(jSONObject), "Награда за голову: " + ShopPage.fmt(jSONObject.optInt("sum")) + " жетонов. Охотники — клоны живых игроков — приходят к нему в игру. Чей клон его убьёт — тому и награда: снаряди двойника в «Арсенале».");
        LiveArt.Plate size = new LiveArt.Plate(this.ctx, "red", "ДОБАВИТЬ К НАГРАДЕ").size(18.0f);
        if (peace()) {
            peaceLock(size);
        } else {
            size.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda9
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    LivePage.this.m562lambda$posterDialog$41$rustalkeranomalyLivePage(jSONObject, view);
                }
            });
        }
        dialog.addView(size, new LinearLayout.LayoutParams(-1, px(60.0f)));
        LiveArt.Plate size2 = new LiveArt.Plate(this.ctx, "steel", "АРСЕНАЛ ДВОЙНИКА").size(14.0f);
        size2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda10
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                LivePage.this.m563lambda$posterDialog$42$rustalkeranomalyLivePage(view);
            }
        });
        dialog.addView(size2, lpTopH(GO_RAID, 50));
        LiveArt.Plate size3 = new LiveArt.Plate(this.ctx, "steel", "ЛИЧНОЕ ДЕЛО").size(14.0f);
        size3.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda11
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                LivePage.this.m564lambda$posterDialog$43$rustalkeranomalyLivePage(jSONObject, view);
            }
        });
        dialog.addView(size3, lpTopH(GO_RAID, 50));
    }

    /* renamed from: lambda$posterDialog$41$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m562lambda$posterDialog$41$rustalkeranomalyLivePage(JSONObject jSONObject, View view) {
        closeLayer();
        bountyDialog(jSONObject);
    }

    /* renamed from: lambda$posterDialog$42$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m563lambda$posterDialog$42$rustalkeranomalyLivePage(View view) {
        closeLayer();
        go(new LivePage$$ExternalSyntheticLambda63(this));
    }

    /* renamed from: lambda$posterDialog$43$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m564lambda$posterDialog$43$rustalkeranomalyLivePage(JSONObject jSONObject, View view) {
        closeLayer();
        this.host.openDossier(jSONObject.optString("id"));
    }

    private void bountyDialog(JSONObject jSONObject) {
        final LivePage livePage;
        if (peace()) {
            show("Розыск недоступен в мирном режиме", false);
            return;
        }
        LinearLayout dialog = dialog("НАГРАДА ЗА ГОЛОВУ", "Охотники — клоны живых игроков — пойдут в игру цели и будут её убивать. Убьёт охотник — награда его хозяину. Доля Зоны — " + Math.round(this.data.optDouble("bountyFee", 0.1d) * 100.0d) + " %; не заберут за " + this.data.optInt("bountyDays", GO_ARSENAL) + " дней — остальное вернётся.");
        final JSONObject[] jSONObjectArr = {jSONObject};
        final int[] iArr = {500};
        final TextView text = text(jSONObject == null ? "Цель не выбрана" : "Цель: " + LiveArt.who(jSONObject), 16.0f, jSONObject == null ? -5792634 : -923953, true);
        dialog.addView(text);
        if (jSONObject == null) {
            LinearLayout linearLayout = new LinearLayout(this.ctx);
            linearLayout.setOrientation(1);
            JSONArray optJSONArray = this.data.optJSONArray("foes");
            for (int i = 0; optJSONArray != null && i < optJSONArray.length() && i < 4; i++) {
                final JSONObject optJSONObject = optJSONArray.optJSONObject(i);
                TextView text2 = text("☠  " + LiveArt.who(optJSONObject), 14.0f, -42424, true);
                text2.setPadding(0, px(4.0f), 0, px(4.0f));
                text2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda121
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        LivePage.lambda$bountyDialog$44(jSONObjectArr, optJSONObject, text, view);
                    }
                });
                linearLayout.addView(text2);
            }
            final EditText input = input("Ник сталкера");
            final LinearLayout linearLayout2 = new LinearLayout(this.ctx);
            linearLayout2.setOrientation(1);
            livePage = this;
            input.setOnEditorActionListener(new TextView.OnEditorActionListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda122
                @Override // android.widget.TextView.OnEditorActionListener
                public final boolean onEditorAction(TextView textView, int i2, KeyEvent keyEvent) {
                    return LivePage.this.m491lambda$bountyDialog$47$rustalkeranomalyLivePage(input, linearLayout2, jSONObjectArr, text, textView, i2, keyEvent);
                }
            });
            dialog.addView(linearLayout);
            dialog.addView(input, lpTopH(GO_RAID, 44));
            dialog.addView(linearLayout2);
        } else {
            livePage = this;
        }
        LinearLayout linearLayout3 = new LinearLayout(livePage.ctx);
        linearLayout3.setGravity(16);
        linearLayout3.setPadding(0, px(10.0f), 0, px(6.0f));
        LiveArt.Plate size = new LiveArt.Plate(livePage.ctx, "steel", "−").size(22.0f);
        LiveArt.Plate size2 = new LiveArt.Plate(livePage.ctx, "steel", "+").size(22.0f);
        final TextView text3 = text(ShopPage.fmt(iArr[0]), 26.0f, -868018, true);
        text3.setGravity(17);
        final int[] iArr2 = {100, 200, 300, 500, 1000, 2000, 5000, 10000};
        size.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda123
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                LivePage.lambda$bountyDialog$48(iArr2, iArr, text3, view);
            }
        });
        size2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda124
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                LivePage.lambda$bountyDialog$49(iArr2, iArr, text3, view);
            }
        });
        linearLayout3.addView(size, new LinearLayout.LayoutParams(px(70.0f), px(48.0f)));
        linearLayout3.addView(text3, lpw(1.0f, 0));
        linearLayout3.addView(size2, new LinearLayout.LayoutParams(px(70.0f), px(48.0f)));
        dialog.addView(linearLayout3);
        LiveArt.Plate size3 = new LiveArt.Plate(livePage.ctx, "amber", "ОБЪЯВИТЬ").size(20.0f);
        size3.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda125
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                LivePage.this.m492lambda$bountyDialog$50$rustalkeranomalyLivePage(jSONObjectArr, iArr, view);
            }
        });
        dialog.addView(size3, new LinearLayout.LayoutParams(-1, px(60.0f)));
    }

    static /* synthetic */ void lambda$bountyDialog$44(JSONObject[] jSONObjectArr, JSONObject jSONObject, TextView textView, View view) {
        jSONObjectArr[0] = jSONObject;
        textView.setText("Цель: " + LiveArt.who(jSONObject));
        textView.setTextColor(-923953);
    }

    /* renamed from: lambda$bountyDialog$47$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ boolean m491lambda$bountyDialog$47$rustalkeranomalyLivePage(EditText editText, final LinearLayout linearLayout, final JSONObject[] jSONObjectArr, final TextView textView, TextView textView2, int i, KeyEvent keyEvent) {
        String trim = editText.getText().toString().trim();
        if (trim.length() < 2) {
            return true;
        }
        call(false, "search?q=" + SocialApi.q(trim), null, new Done() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda46
            @Override // ru.stalker.anomaly.LivePage.Done
            public final void run(ShopApi.Reply reply) {
                LivePage.this.m490lambda$bountyDialog$46$rustalkeranomalyLivePage(linearLayout, jSONObjectArr, textView, reply);
            }
        });
        return true;
    }

    /* JADX WARN: Code restructure failed: missing block: B:14:0x005e, code lost:
    
        if (r11.length() != 0) goto L17;
     */
    /* JADX WARN: Code restructure failed: missing block: B:15:0x0061, code lost:
    
        return;
     */
    /* renamed from: lambda$bountyDialog$46$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    /* synthetic */ void m490lambda$bountyDialog$46$rustalkeranomalyLivePage(android.widget.LinearLayout r8, final org.json.JSONObject[] r9, final android.widget.TextView r10, ru.stalker.anomaly.ShopApi.Reply r11) {
        /*
            r7 = this;
            r8.removeAllViews()
            if (r11 != 0) goto L7
            r11 = 0
            goto Lf
        L7:
            org.json.JSONObject r11 = r11.body
            java.lang.String r0 = "list"
            org.json.JSONArray r11 = r11.optJSONArray(r0)
        Lf:
            r0 = 0
            r1 = r0
        L11:
            if (r11 == 0) goto L58
            int r2 = r11.length()
            if (r1 >= r2) goto L58
            r2 = 5
            if (r1 >= r2) goto L58
            org.json.JSONObject r2 = r11.optJSONObject(r1)
            java.lang.String r3 = "nick"
            java.lang.String r3 = r2.optString(r3)
            java.lang.StringBuilder r4 = new java.lang.StringBuilder
            java.lang.String r5 = "›  "
            r4.<init>(r5)
            r4.append(r3)
            java.lang.String r3 = r4.toString()
            r4 = 1096810496(0x41600000, float:14.0)
            r5 = -19641(0xffffffffffffb347, float:NaN)
            r6 = 1
            android.widget.TextView r3 = r7.text(r3, r4, r5, r6)
            r4 = 1082130432(0x40800000, float:4.0)
            int r5 = r7.px(r4)
            int r4 = r7.px(r4)
            r3.setPadding(r0, r5, r0, r4)
            ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda35 r4 = new ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda35
            r4.<init>()
            r3.setOnClickListener(r4)
            r8.addView(r3)
            int r1 = r1 + 1
            goto L11
        L58:
            if (r11 == 0) goto L62
            int r9 = r11.length()
            if (r9 != 0) goto L61
            goto L62
        L61:
            return
        L62:
            r9 = 1094713344(0x41400000, float:12.0)
            r10 = -5792634(0xffffffffffa79c86, float:NaN)
            java.lang.String r11 = "Никого не нашлось"
            android.widget.TextView r9 = r7.text(r11, r9, r10, r0)
            r8.addView(r9)
            return
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.anomaly.LivePage.m490lambda$bountyDialog$46$rustalkeranomalyLivePage(android.widget.LinearLayout, org.json.JSONObject[], android.widget.TextView, ru.stalker.anomaly.ShopApi$Reply):void");
    }

    /* renamed from: lambda$bountyDialog$45$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m489lambda$bountyDialog$45$rustalkeranomalyLivePage(JSONObject[] jSONObjectArr, JSONObject jSONObject, TextView textView, View view) {
        jSONObjectArr[0] = jSONObject;
        textView.setText("Цель: " + jSONObject.optString("nick"));
        textView.setTextColor(-923953);
        hideKeyboard();
    }

    static /* synthetic */ void lambda$bountyDialog$48(int[] iArr, int[] iArr2, TextView textView, View view) {
        int length = iArr.length;
        while (true) {
            length--;
            if (length < 0) {
                break;
            }
            int i = iArr[length];
            if (i < iArr2[0]) {
                iArr2[0] = i;
                break;
            }
        }
        textView.setText(ShopPage.fmt(iArr2[0]));
    }

    static /* synthetic */ void lambda$bountyDialog$49(int[] iArr, int[] iArr2, TextView textView, View view) {
        int length = iArr.length;
        int i = 0;
        while (true) {
            if (i >= length) {
                break;
            }
            int i2 = iArr[i];
            if (i2 > iArr2[0]) {
                iArr2[0] = i2;
                break;
            }
            i++;
        }
        textView.setText(ShopPage.fmt(iArr2[0]));
    }

    /* renamed from: lambda$bountyDialog$50$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m492lambda$bountyDialog$50$rustalkeranomalyLivePage(JSONObject[] jSONObjectArr, int[] iArr, View view) {
        if (jSONObjectArr[0] == null) {
            show("Выберите цель", false);
            return;
        }
        closeLayer();
        buy("ОБЪЯВИТЬ РОЗЫСК", "Награда " + ShopPage.fmt(iArr[0]) + " за голову " + LiveArt.who(jSONObjectArr[0]) + ". Охотники пойдут к нему в игру.", iArr[0], body("action", "bounty", "target", jSONObjectArr[0].optString("id"), "amount", Integer.valueOf(iArr[0])), "Розыск объявлен — охотники пошли за ним");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void buildHire() {
        char c;
        LinearLayout linearLayout;
        String str;
        String str2;
        LinearLayout linearLayout2;
        String str3;
        int i;
        int i2;
        String str4;
        FrameLayout screen = screen("bg_camp", "НАНЯТЬ КЛОН ЖИВОГО СТАЛКЕРА", "hand");
        JSONArray optJSONArray = this.data.optJSONArray("hire");
        final JSONObject[] jSONObjectArr = {null};
        LiveArt.HireCard[] hireCardArr = {null};
        LinearLayout linearLayout3 = new LinearLayout(this.ctx);
        linearLayout3.setOrientation(1);
        final ScrollView scrollView = new ScrollView(this.ctx);
        scrollView.setVerticalScrollBarEnabled(false);
        final LinearLayout linearLayout4 = new LinearLayout(this.ctx);
        linearLayout4.setOrientation(1);
        int i3 = this.ctx.getResources().getDisplayMetrics().widthPixels;
        int i4 = this.ctx.getResources().getDisplayMetrics().heightPixels;
        boolean has = this.data.has("mercTop");
        int px = i3 - px(24.0f);
        if (has) {
            px = (int) (px * 0.73f);
        }
        int i5 = has ? 4 : GO_MERC;
        int px2 = (px - (px(10.0f) * (i5 - 1))) / i5;
        int min = Math.min((int) (px2 * 1.62f), (i4 - px(142.0f)) - px(26.0f));
        if (optJSONArray == null || optJSONArray.length() == 0) {
            TextView text = text("Пока нанять некого: клоны появляются, когда сталкеры играют в эту игру.", 15.0f, -923953, false);
            c = 1;
            text.setPadding(px(20.0f), px(30.0f), px(20.0f), 0);
            linearLayout4.addView(text);
        } else {
            c = 1;
        }
        final LiveArt.Plate size = new LiveArt.Plate(this.ctx, "amber", "НАНЯТЬ НА ХОДКУ").size(20.0f);
        size.sub = "выбери клона";
        size.setEnabled(false);
        String str5 = "merc";
        if (this.data.has("merc")) {
            str = "Хозяину клона — от 10 до 25 % платы, по уровню клона.";
            linearLayout = linearLayout3;
        } else {
            linearLayout = linearLayout3;
            str = Math.round(this.data.optDouble("hireShare", 0.1d) * 100.0d) + " % платы — хозяину клона.";
        }
        final TextView text2 = text("Клон настоящего игрока пойдёт с тобой напарником одну ходку. " + str, 12.0f, -923953, false);
        int i6 = 0;
        char c2 = 0;
        while (true) {
            str2 = "row";
            if (optJSONArray == null || i6 >= optJSONArray.length()) {
                break;
            }
            if (optJSONArray.optJSONObject(i6).has("row")) {
                c2 = c;
            }
            i6++;
        }
        int i7 = px2;
        char c3 = c2;
        LiveArt.HireCard[] hireCardArr2 = hireCardArr;
        String str6 = "";
        String[][] strArr = {new String[]{"promo", "ВИТРИНА"}, new String[]{"legend", "ЛЕГЕНДЫ ЗОНЫ"}, new String[]{"", "ВСЕ КЛОНЫ"}};
        int i8 = 0;
        while (i8 < 3) {
            String[] strArr2 = strArr[i8];
            String str7 = str5;
            ArrayList arrayList = new ArrayList();
            int i9 = 0;
            while (true) {
                i = i8;
                if (optJSONArray == null || i9 >= optJSONArray.length()) {
                    break;
                }
                JSONObject optJSONObject = optJSONArray.optJSONObject(i9);
                if (c3 != 0) {
                    i2 = i9;
                    str4 = optJSONObject.optString(str2, str6);
                } else {
                    i2 = i9;
                    str4 = str6;
                }
                if (!"promo".equals(str4) && !"legend".equals(str4)) {
                    str4 = str6;
                }
                int i10 = min;
                if (str4.equals(strArr2[0])) {
                    arrayList.add(optJSONObject);
                }
                i9 = i2 + 1;
                i8 = i;
                min = i10;
            }
            int i11 = min;
            if (!arrayList.isEmpty()) {
                if (c3 != 0) {
                    linearLayout4.addView(label(strArr2[c], 12.0f, strArr2[0].isEmpty() ? -5792634 : -868018), lpTop(linearLayout4.getChildCount() == 0 ? 2 : 12));
                }
                int i12 = 0;
                LinearLayout linearLayout5 = null;
                while (i12 < arrayList.size()) {
                    int i13 = i12 % i5;
                    if (i13 == 0) {
                        linearLayout5 = new LinearLayout(this.ctx);
                        linearLayout5.setOrientation(0);
                        linearLayout4.addView(linearLayout5, lpTop(GO_RAID));
                    }
                    final JSONObject jSONObject = (JSONObject) arrayList.get(i12);
                    int i14 = i12;
                    final LiveArt.HireCard hireCard = new LiveArt.HireCard(this.ctx, jSONObject);
                    hireCard.price = hirePrice(jSONObject);
                    String str8 = str6;
                    JSONArray jSONArray = optJSONArray;
                    ArrayList arrayList2 = arrayList;
                    String str9 = str2;
                    int i15 = i7;
                    int i16 = i11;
                    LinearLayout linearLayout6 = linearLayout5;
                    final LiveArt.HireCard[] hireCardArr3 = hireCardArr2;
                    hireCard.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda67
                        @Override // android.view.View.OnClickListener
                        public final void onClick(View view) {
                            LivePage.this.m501lambda$buildHire$51$rustalkeranomalyLivePage(hireCardArr3, hireCard, jSONObjectArr, jSONObject, size, text2, view);
                        }
                    });
                    LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(i15, i16);
                    if (i13 != 0) {
                        layoutParams.leftMargin = px(10.0f);
                    }
                    linearLayout6.addView(hireCard, layoutParams);
                    i12 = i14 + 1;
                    hireCardArr2 = hireCardArr3;
                    linearLayout5 = linearLayout6;
                    i7 = i15;
                    i11 = i16;
                    optJSONArray = jSONArray;
                    arrayList = arrayList2;
                    str2 = str9;
                    str6 = str8;
                }
            }
            i8 = i + 1;
            hireCardArr2 = hireCardArr2;
            i7 = i7;
            min = i11;
            optJSONArray = optJSONArray;
            str2 = str2;
            str5 = str7;
            str6 = str6;
        }
        String str10 = str5;
        final int i17 = min;
        scrollView.addView(linearLayout4);
        if (has) {
            LinearLayout linearLayout7 = new LinearLayout(this.ctx);
            linearLayout7.setOrientation(0);
            ScrollView scrollView2 = new ScrollView(this.ctx);
            scrollView2.setVerticalScrollBarEnabled(false);
            scrollView2.addView(mercTopBlock());
            linearLayout7.addView(scrollView2, new LinearLayout.LayoutParams(0, -1, 0.27f));
            LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(0, -1, 0.73f);
            layoutParams2.leftMargin = px(10.0f);
            linearLayout7.addView(scrollView, layoutParams2);
            LinearLayout linearLayout8 = linearLayout;
            linearLayout8.addView(linearLayout7, new LinearLayout.LayoutParams(-1, 0, 1.0f));
            linearLayout2 = linearLayout8;
        } else {
            LinearLayout linearLayout9 = linearLayout;
            linearLayout9.addView(scrollView, new LinearLayout.LayoutParams(-1, 0, 1.0f));
            linearLayout2 = linearLayout9;
        }
        scrollView.post(new Runnable() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda68
            @Override // java.lang.Runnable
            public final void run() {
                LivePage.this.m502lambda$buildHire$52$rustalkeranomalyLivePage(linearLayout4, scrollView, i17);
            }
        });
        LinearLayout linearLayout10 = new LinearLayout(this.ctx);
        linearLayout10.setGravity(16);
        text2.setMaxLines(2);
        text2.setEllipsize(TextUtils.TruncateAt.END);
        linearLayout10.addView(text2, new LinearLayout.LayoutParams(0, -2, 1.0f));
        size.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda69
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                LivePage.this.m503lambda$buildHire$53$rustalkeranomalyLivePage(jSONObjectArr, view);
            }
        });
        LiveArt.Plate size2 = new LiveArt.Plate(this.ctx, "steel", "МОЙ КЛОН").size(16.0f);
        JSONObject optJSONObject2 = this.data.optJSONObject(str10);
        if (optJSONObject2 == null) {
            str3 = "наёмник";
        } else {
            str3 = "ур. " + mercLevel(optJSONObject2) + " · " + ShopPage.fmt(optJSONObject2.optInt("price"));
        }
        size2.sub = str3;
        size2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda70
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                LivePage.this.m504lambda$buildHire$54$rustalkeranomalyLivePage(view);
            }
        });
        LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(px(150.0f), px(64.0f));
        layoutParams3.leftMargin = px(8.0f);
        layoutParams3.rightMargin = px(8.0f);
        linearLayout10.addView(size2, layoutParams3);
        linearLayout10.addView(size, new LinearLayout.LayoutParams(px(300.0f), px(64.0f)));
        linearLayout2.addView(linearLayout10, lpTop(4));
        FrameLayout.LayoutParams mm = mm();
        mm.topMargin = px(50.0f);
        int px3 = px(12.0f);
        mm.rightMargin = px3;
        mm.leftMargin = px3;
        mm.bottomMargin = px(6.0f);
        screen.addView(linearLayout2, mm);
        set(screen);
    }

    /* renamed from: lambda$buildHire$51$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m501lambda$buildHire$51$rustalkeranomalyLivePage(LiveArt.HireCard[] hireCardArr, LiveArt.HireCard hireCard, JSONObject[] jSONObjectArr, JSONObject jSONObject, LiveArt.Plate plate, TextView textView, View view) {
        LiveArt.HireCard hireCard2 = hireCardArr[0];
        if (hireCard2 != null) {
            hireCard2.sel = false;
            hireCardArr[0].invalidate();
        }
        hireCard.sel = true;
        hireCard.invalidate();
        hireCardArr[0] = hireCard;
        jSONObjectArr[0] = jSONObject;
        plate.setEnabled(true);
        plate.label = "НАНЯТЬ " + jSONObject.optString("nick").toUpperCase();
        plate.sub = null;
        plate.price(hirePrice(jSONObject));
        if (jSONObject.has("level")) {
            textView.setText("Клон " + jSONObject.optString("nick") + " — уровень " + mercLevel(jSONObject) + ", " + LiveArt.stars(jSONObject.optDouble("stars", 0.0d), jSONObject.optInt("starsN")) + ". Хозяину — " + Math.round(hireShare(jSONObject) * 100.0d) + " % платы. После ходки оцени напарника.");
        }
    }

    /* renamed from: lambda$buildHire$52$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m502lambda$buildHire$52$rustalkeranomalyLivePage(LinearLayout linearLayout, ScrollView scrollView, int i) {
        View view;
        int height;
        int i2 = 0;
        while (true) {
            if (i2 >= linearLayout.getChildCount()) {
                view = null;
                break;
            } else {
                if ((linearLayout.getChildAt(i2) instanceof LinearLayout) && ((LinearLayout) linearLayout.getChildAt(i2)).getChildCount() > 0 && (((LinearLayout) linearLayout.getChildAt(i2)).getChildAt(0) instanceof LiveArt.HireCard)) {
                    view = linearLayout.getChildAt(i2);
                    break;
                }
                i2++;
            }
        }
        if (view != null && (height = (scrollView.getHeight() - view.getTop()) - px(4.0f)) < i && height >= px(110.0f)) {
            for (int i3 = 0; i3 < linearLayout.getChildCount(); i3++) {
                if (linearLayout.getChildAt(i3) instanceof LinearLayout) {
                    LinearLayout linearLayout2 = (LinearLayout) linearLayout.getChildAt(i3);
                    for (int i4 = 0; i4 < linearLayout2.getChildCount(); i4++) {
                        if (linearLayout2.getChildAt(i4) instanceof LiveArt.HireCard) {
                            ViewGroup.LayoutParams layoutParams = linearLayout2.getChildAt(i4).getLayoutParams();
                            layoutParams.height = height;
                            linearLayout2.getChildAt(i4).setLayoutParams(layoutParams);
                        }
                    }
                }
            }
        }
    }

    /* renamed from: lambda$buildHire$53$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m503lambda$buildHire$53$rustalkeranomalyLivePage(JSONObject[] jSONObjectArr, View view) {
        JSONObject jSONObject = jSONObjectArr[0];
        if (jSONObject == null) {
            return;
        }
        String str = "";
        if (jSONObject.has("level")) {
            int mercLevel = mercLevel(jSONObject);
            if (jSONObject.optInt("starsN") > 0) {
                str = ", ★ " + one(jSONObject.optDouble("stars"));
            }
            str = ", уровень " + mercLevel + str;
        }
        buy("НАНЯТЬ КЛОН", LiveArt.who(jSONObject) + " — " + LiveArt.styleName(jSONObject.optString("style")).toLowerCase() + str + ". Появится рядом в следующей ходке.", hirePrice(jSONObject), body("action", "hire", "target", jSONObject.optString("id")), "Клон нанят — заходи в игру. После ходки оцени напарника");
    }

    /* renamed from: lambda$buildHire$54$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m504lambda$buildHire$54$rustalkeranomalyLivePage(View view) {
        openMerc();
    }

    private static int mercLevel(JSONObject jSONObject) {
        return Math.max(1, Math.min(4, jSONObject == null ? 1 : jSONObject.optInt("level", 1)));
    }

    private static String one(double d) {
        return String.format(Locale.US, "%.1f", Double.valueOf(d)).replace('.', ',');
    }

    private int hirePrice(JSONObject jSONObject) {
        int optInt = jSONObject != null ? jSONObject.optInt("price", 0) : 0;
        return optInt > 0 ? optInt : price("hire");
    }

    private static double hireShare(JSONObject jSONObject) {
        double optDouble = jSONObject != null ? jSONObject.optDouble("share", -1.0d) : -1.0d;
        return optDouble > 0.0d ? optDouble : MERC_SHARE[mercLevel(jSONObject) - 1] / 100.0d;
    }

    private void openMerc() {
        this.mercPrice = -1;
        go(new Runnable() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda32
            @Override // java.lang.Runnable
            public final void run() {
                LivePage.this.buildMerc();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void buildMerc() {
        int i;
        int optInt;
        String str;
        FrameLayout screen = screen("bg_camp", "МОЙ КЛОН-НАЁМНИК", "hand");
        JSONObject optJSONObject = this.data.optJSONObject("merc");
        int i2 = this.ctx.getResources().getDisplayMetrics().widthPixels;
        FrameLayout.LayoutParams mm = mm();
        mm.topMargin = px(52.0f);
        int px = px(12.0f);
        mm.rightMargin = px;
        mm.leftMargin = px;
        mm.bottomMargin = px(8.0f);
        if (optJSONObject == null) {
            LinearLayout linearLayout = new LinearLayout(this.ctx);
            linearLayout.setOrientation(1);
            linearLayout.setGravity(17);
            linearLayout.setBackground(new LiveArt.PanelBg(this.ctx));
            linearLayout.setPadding(px(30.0f), px(24.0f), px(30.0f), px(26.0f));
            TextView text = text("КЛОНА ЕЩЁ НЕТ", 24.0f, -19641, true);
            text.setGravity(17);
            linearLayout.addView(text);
            if (this.data.has("merc")) {
                str = "Сыграйте в эту игру, чтобы у клона появился облик. Потом его можно прокачивать и сдавать в наём — с каждого найма вам доля.";
            } else {
                str = "Ремесло наёмника заработает после обновления сервера.";
            }
            TextView text2 = text(str, 15.0f, -923953, false);
            text2.setGravity(17);
            text2.setPadding(0, px(10.0f), 0, 0);
            linearLayout.addView(text2, wide());
            screen.addView(linearLayout, new FrameLayout.LayoutParams(Math.min(px(560.0f), (int) (i2 * 0.7f)), -2, 17));
            set(screen);
            return;
        }
        int mercLevel = mercLevel(optJSONObject);
        int[] iArr = (int[]) MERC_AT.clone();
        JSONArray optJSONArray = optJSONObject.optJSONArray("levelAt");
        for (int i3 = 0; optJSONArray != null && i3 < iArr.length && i3 < optJSONArray.length(); i3++) {
            iArr[i3] = optJSONArray.optInt(i3, iArr[i3]);
        }
        int optInt2 = optJSONObject.optInt("service");
        double hireShare = hireShare(optJSONObject);
        int max = Math.max(1, optJSONObject.optInt("priceMin", 100));
        int i4 = mercLevel - 1;
        int max2 = Math.max(max, optJSONObject.optInt("priceMax", MERC_MAX[i4]));
        int optInt3 = optJSONObject.optInt("price", 0);
        if (optInt3 <= 0) {
            optInt3 = max;
        }
        if (this.mercPrice < 0) {
            this.mercPrice = optInt3;
        }
        this.mercPrice = Math.max(max, Math.min(max2, this.mercPrice));
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(0);
        LinearLayout linearLayout3 = new LinearLayout(this.ctx);
        linearLayout3.setOrientation(1);
        int i5 = optInt3;
        linearLayout3.setPadding(px(22.0f), px(18.0f), px(22.0f), px(14.0f));
        LinearLayout linearLayout4 = new LinearLayout(this.ctx);
        linearLayout4.setGravity(16);
        LiveArt.Portrait portrait = new LiveArt.Portrait(this.ctx);
        JSONObject profile = profile();
        JSONObject optJSONObject2 = this.data.optJSONObject("me");
        portrait.of(profile);
        portrait.gold = mercLevel >= 4 || (optJSONObject2 != null && optJSONObject2.optBoolean("gold"));
        linearLayout4.addView(portrait, new LinearLayout.LayoutParams(px(62.0f), px(62.0f)));
        LinearLayout linearLayout5 = new LinearLayout(this.ctx);
        linearLayout5.setOrientation(1);
        linearLayout5.setPadding(px(10.0f), 0, 0, 0);
        linearLayout5.addView(fit(text(profile == null ? "Сталкер" : profile.optString("nick"), 18.0f, -923953, true), 11.0f), wide());
        linearLayout5.addView(fit(text("УРОВЕНЬ " + mercLevel + " · " + MERC_NAMES[i4], 14.0f, mercLevel >= 4 ? -868018 : -19641, true), 9.0f), wide());
        linearLayout4.addView(linearLayout5, new LinearLayout.LayoutParams(0, -2, 1.0f));
        linearLayout3.addView(linearLayout4, wide());
        int i6 = iArr[i4];
        int i7 = mercLevel < 4 ? iArr[mercLevel] : i6;
        float max3 = (mercLevel >= 4 || i7 <= i6) ? 1.0f : Math.max(0.0f, Math.min(1.0f, (optInt2 - i6) / (i7 - i6)));
        LinearLayout linearLayout6 = new LinearLayout(this.ctx);
        linearLayout6.setPadding(0, px(10.0f), 0, 0);
        linearLayout6.addView(fit(text("ОЧКИ СЛУЖБЫ: " + ShopPage.fmt(optInt2) + (mercLevel < 4 ? " / " + ShopPage.fmt(i7) : ""), 12.0f, -868018, true), 8.0f), new LinearLayout.LayoutParams(0, -2, 1.0f));
        linearLayout6.addView(text(mercLevel < 4 ? "→ УР " + (mercLevel + 1) : "ВЫСШИЙ", 11.0f, -5792634, true));
        linearLayout3.addView(linearLayout6, wide());
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, px(8.0f));
        layoutParams.topMargin = px(4.0f);
        linearLayout3.addView(bar(max3), layoutParams);
        TextView text3 = text("Очки дают наймы, оценки нанявших и победы в рейдах", 11.0f, -5792634, false);
        text3.setPadding(0, px(4.0f), 0, 0);
        linearLayout3.addView(text3, wide());
        int optInt4 = optJSONObject.optInt("starsN");
        LinearLayout linearLayout7 = new LinearLayout(this.ctx);
        linearLayout7.setGravity(80);
        linearLayout7.setPadding(0, px(10.0f), 0, 0);
        linearLayout7.addView(text(optInt4 > 0 ? "★ " + one(optJSONObject.optDouble("stars")) : "★ —", 28.0f, optInt4 > 0 ? -868018 : -5792634, true));
        TextView text4 = text(optInt4 > 0 ? "  оценок: " + optInt4 : "  оценок пока нет", 13.0f, -5792634, true);
        text4.setPadding(0, 0, 0, px(3.0f));
        linearLayout7.addView(fit(text4, 9.0f), new LinearLayout.LayoutParams(0, -2, 1.0f));
        linearLayout3.addView(linearLayout7, wide());
        linearLayout3.addView(statRow(statS("coin", "ЗА НЕДЕЛЮ", "+" + ShopPage.fmt(optJSONObject.optInt("earnedWeek"))), statS("hand", "ДОЛЯ С НАЙМА", Math.round(100.0d * hireShare) + " %")));
        linearLayout3.addView(label("УРОВНИ", 11.0f, -5792634), lpTop(10));
        int i8 = 0;
        while (i8 < 4) {
            boolean z = i8 == i4;
            int i9 = i8 + 1;
            TextView text5 = text(i9 + " · " + MERC_NAMES[i8].toLowerCase() + " · от " + iArr[i8] + " очков · " + MERC_SHARE[i8] + " % · цена до " + (z ? max2 : MERC_MAX[i8]), 11.5f, z ? -868018 : -5792634, z);
            text5.setPadding(0, px(3.0f), 0, 0);
            linearLayout3.addView(fit(text5, 8.0f), wide());
            i8 = i9;
        }
        TextView text6 = text("Лучшие наёмники недели — до 500 / 300 / 150 жетонов (наймы от трёх разных игроков).", 11.5f, -19641, false);
        text6.setPadding(0, px(8.0f), 0, 0);
        linearLayout3.addView(text6, wide());
        ScrollView scrollView = new ScrollView(this.ctx);
        scrollView.setVerticalScrollBarEnabled(false);
        scrollView.setFillViewport(true);
        scrollView.setBackground(new LiveArt.PanelBg(this.ctx));
        scrollView.addView(linearLayout3);
        linearLayout2.addView(scrollView, new LinearLayout.LayoutParams((int) (i2 * 0.36f), -1));
        LinearLayout linearLayout8 = new LinearLayout(this.ctx);
        linearLayout8.setOrientation(1);
        linearLayout8.addView(priceRow(optJSONObject, max, max2, i5, hireShare), wide());
        ScrollView scrollView2 = new ScrollView(this.ctx);
        scrollView2.setVerticalScrollBarEnabled(false);
        LinearLayout linearLayout9 = new LinearLayout(this.ctx);
        linearLayout9.setOrientation(1);
        JSONObject optJSONObject3 = optJSONObject.optJSONObject("skills");
        JSONArray optJSONArray2 = optJSONObject.optJSONArray("skillPrices");
        LinearLayout linearLayout10 = null;
        int i10 = 0;
        while (true) {
            String[][] strArr = SKILLS;
            if (i10 < strArr.length) {
                int i11 = i10 % 2;
                if (i11 == 0) {
                    linearLayout10 = new LinearLayout(this.ctx);
                    i = 0;
                    linearLayout10.setOrientation(0);
                    linearLayout9.addView(linearLayout10, lpTop(GO_LOOK));
                } else {
                    i = 0;
                }
                int max4 = optJSONObject3 == null ? i : Math.max(i, Math.min(3, optJSONObject3.optInt(strArr[i10][i])));
                if (max4 >= 3) {
                    optInt = -1;
                } else {
                    optInt = (optJSONArray2 == null || optJSONArray2.length() <= max4) ? new int[]{200, 500, 1000}[max4] : optJSONArray2.optInt(max4);
                }
                JSONArray jSONArray = optJSONArray2;
                JSONObject jSONObject = optJSONObject3;
                LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(0, -1, 1.0f);
                if (i11 == 1) {
                    layoutParams2.leftMargin = px(8.0f);
                }
                linearLayout10.addView(skillTile(strArr[i10], max4, optInt), layoutParams2);
                i10++;
                optJSONArray2 = jSONArray;
                optJSONObject3 = jSONObject;
            } else {
                scrollView2.addView(linearLayout9);
                linearLayout8.addView(scrollView2, new LinearLayout.LayoutParams(-1, 0, 1.0f));
                linearLayout2.addView(linearLayout8, lpw(1.0f, 10));
                screen.addView(linearLayout2, mm);
                set(screen);
                return;
            }
        }
    }

    private View priceRow(JSONObject jSONObject, final int i, final int i2, final int i3, final double d) {
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setGravity(16);
        linearLayout.setBackground(new LiveArt.PanelBg(this.ctx));
        linearLayout.setPadding(px(20.0f), px(20.0f), px(20.0f), px(14.0f));
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(1);
        linearLayout2.addView(fit(text("ЦЕНА НАЙМА", 16.0f, -923953, true), 10.0f), wide());
        final TextView text = text("", 11.5f, -5792634, false);
        text.setMaxLines(3);
        linearLayout2.addView(text, wide());
        linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(0, -2, 1.0f));
        final LiveArt.Plate size = new LiveArt.Plate(this.ctx, "steel", "−").size(22.0f);
        final TextView text2 = text("", 24.0f, -868018, true);
        text2.setGravity(17);
        fit(text2, 14.0f);
        final LiveArt.Plate size2 = new LiveArt.Plate(this.ctx, "steel", "+").size(22.0f);
        final LiveArt.Plate size3 = new LiveArt.Plate(this.ctx, "amber", "СОХРАНИТЬ").size(15.0f);
        final Runnable runnable = new Runnable() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda129
            @Override // java.lang.Runnable
            public final void run() {
                LivePage.this.m565lambda$priceRow$55$rustalkeranomalyLivePage(text2, text, i, i2, d, i3, size3, size, size2);
            }
        };
        size.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda130
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                LivePage.this.m566lambda$priceRow$56$rustalkeranomalyLivePage(i, runnable, view);
            }
        });
        size2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda131
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                LivePage.this.m567lambda$priceRow$57$rustalkeranomalyLivePage(i2, runnable, view);
            }
        });
        size3.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda132
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                LivePage.this.m568lambda$priceRow$58$rustalkeranomalyLivePage(view);
            }
        });
        linearLayout.addView(size, new LinearLayout.LayoutParams(px(50.0f), px(48.0f)));
        linearLayout.addView(text2, new LinearLayout.LayoutParams(px(64.0f), -2));
        linearLayout.addView(size2, new LinearLayout.LayoutParams(px(50.0f), px(48.0f)));
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(px(124.0f), px(54.0f));
        layoutParams.leftMargin = px(8.0f);
        linearLayout.addView(size3, layoutParams);
        runnable.run();
        return linearLayout;
    }

    /* renamed from: lambda$priceRow$55$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m565lambda$priceRow$55$rustalkeranomalyLivePage(TextView textView, TextView textView2, int i, int i2, double d, int i3, LiveArt.Plate plate, LiveArt.Plate plate2, LiveArt.Plate plate3) {
        textView.setText(ShopPage.fmt(this.mercPrice));
        textView2.setText("от " + i + " до " + i2 + " на твоём уровне · тебе с найма ≈ " + ShopPage.fmt(Math.round(this.mercPrice * d)));
        boolean z = this.mercPrice != i3;
        plate.setEnabled(z);
        plate.sub = z ? null : "сохранено";
        plate.invalidate();
        plate2.setEnabled(this.mercPrice > i);
        plate2.invalidate();
        plate3.setEnabled(this.mercPrice < i2);
        plate3.invalidate();
    }

    /* renamed from: lambda$priceRow$56$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m566lambda$priceRow$56$rustalkeranomalyLivePage(int i, Runnable runnable, View view) {
        this.mercPrice = Math.max(i, this.mercPrice - 10);
        runnable.run();
    }

    /* renamed from: lambda$priceRow$57$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m567lambda$priceRow$57$rustalkeranomalyLivePage(int i, Runnable runnable, View view) {
        this.mercPrice = Math.min(i, this.mercPrice + 10);
        runnable.run();
    }

    /* renamed from: lambda$priceRow$58$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m568lambda$priceRow$58$rustalkeranomalyLivePage(View view) {
        savePrice(this.mercPrice);
    }

    private void savePrice(final int i) {
        if (this.busy) {
            show("Подожди — предыдущий запрос ещё идёт", false);
        } else {
            call(true, "live", body("action", "hireprice", "price", Integer.valueOf(i)), new Done() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda66
                @Override // ru.stalker.anomaly.LivePage.Done
                public final void run(ShopApi.Reply reply) {
                    LivePage.this.m599lambda$savePrice$61$rustalkeranomalyLivePage(i, reply);
                }
            });
        }
    }

    /* renamed from: lambda$savePrice$61$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m599lambda$savePrice$61$rustalkeranomalyLivePage(int i, ShopApi.Reply reply) {
        if (reply == null) {
            show("Нет связи с сервером", false);
            return;
        }
        if (reply.code == 409) {
            show(conflictText(reply), false);
            this.mercPrice = -1;
            load(new Runnable() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda7
                @Override // java.lang.Runnable
                public final void run() {
                    LivePage.this.m597lambda$savePrice$59$rustalkeranomalyLivePage();
                }
            });
        } else {
            if (!reply.ok()) {
                show(SocialApi.error(reply), false);
                return;
            }
            show("Цена найма: " + ShopPage.fmt(i), true);
            this.mercPrice = -1;
            load(new Runnable() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda8
                @Override // java.lang.Runnable
                public final void run() {
                    LivePage.this.m598lambda$savePrice$60$rustalkeranomalyLivePage();
                }
            });
        }
    }

    /* renamed from: lambda$savePrice$59$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m597lambda$savePrice$59$rustalkeranomalyLivePage() {
        Runnable runnable = this.current;
        if (runnable != null) {
            runnable.run();
        }
    }

    /* renamed from: lambda$savePrice$60$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m598lambda$savePrice$60$rustalkeranomalyLivePage() {
        Runnable runnable = this.current;
        if (runnable != null) {
            runnable.run();
        }
    }

    private View skillTile(final String[] strArr, final int i, final int i2) {
        LiveArt.Plate plate;
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setGravity(16);
        linearLayout.setBackground(new LiveArt.PanelBg(this.ctx));
        linearLayout.setPadding(px(20.0f), px(20.0f), px(20.0f), px(14.0f));
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(1);
        LinearLayout linearLayout3 = new LinearLayout(this.ctx);
        linearLayout3.setGravity(16);
        linearLayout3.addView(icon(strArr[2]), new LinearLayout.LayoutParams(px(22.0f), px(22.0f)));
        TextView text = text(strArr[1], 16.0f, -923953, true);
        text.setPadding(px(6.0f), 0, px(4.0f), 0);
        linearLayout3.addView(fit(text, 10.0f), new LinearLayout.LayoutParams(0, -2, 1.0f));
        linearLayout2.addView(linearLayout3, wide());
        SpannableStringBuilder spannableStringBuilder = new SpannableStringBuilder();
        int i3 = 0;
        while (true) {
            if (i3 >= 3) {
                break;
            }
            int length = spannableStringBuilder.length();
            spannableStringBuilder.append((CharSequence) (i3 < i ? "●" : "○"));
            spannableStringBuilder.setSpan(new ForegroundColorSpan(i3 < i ? -868018 : -5792634), length, spannableStringBuilder.length(), 33);
            if (i3 < 2) {
                spannableStringBuilder.append(' ');
            }
            i3++;
        }
        TextView text2 = text("", 15.0f, -868018, true);
        text2.setText(spannableStringBuilder);
        text2.append("  " + i + " из 3");
        text2.setPadding(0, px(4.0f), 0, 0);
        linearLayout2.addView(fit(text2, 9.0f), wide());
        TextView text3 = text(strArr[3], 11.5f, -5792634, false);
        text3.setMaxLines(3);
        text3.setEllipsize(TextUtils.TruncateAt.END);
        text3.setPadding(0, px(3.0f), 0, 0);
        linearLayout2.addView(text3, wide());
        linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(0, -2, 1.0f));
        if (i2 < 0) {
            plate = new LiveArt.Plate(this.ctx, "steel", "МАКСИМУМ").size(14.0f);
            plate.sub = "3 из 3";
            plate.setEnabled(false);
        } else {
            LiveArt.Plate price = new LiveArt.Plate(this.ctx, "amber", "СТУПЕНЬ " + (i + 1)).size(15.0f).price(i2);
            final String str = strArr[1].charAt(0) + strArr[1].substring(1).toLowerCase();
            price.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda105
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    LivePage.this.m609lambda$skillTile$62$rustalkeranomalyLivePage(strArr, str, i, i2, view);
                }
            });
            plate = price;
        }
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(px(108.0f), px(56.0f));
        layoutParams.leftMargin = px(6.0f);
        linearLayout.addView(plate, layoutParams);
        return linearLayout;
    }

    /* renamed from: lambda$skillTile$62$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m609lambda$skillTile$62$rustalkeranomalyLivePage(String[] strArr, String str, int i, int i2, View view) {
        int i3 = i + 1;
        buy("НАВЫК: " + strArr[1], str + ", ступень " + i3 + " из 3. " + strArr[3] + " — клон станет сильнее у тех, кто его встретит или наймёт.", i2, body("action", "skill", "skill", strArr[0]), str + ": ступень " + i3);
    }

    private View bar(final float f) {
        return new View(this.ctx) { // from class: ru.stalker.anomaly.LivePage.2
            @Override // android.view.View
            protected void onDraw(Canvas canvas) {
                float width = getWidth();
                float height = getHeight();
                Paint paint = new Paint(1);
                paint.setColor(-14016746);
                float f2 = height / 2.0f;
                canvas.drawRoundRect(0.0f, 0.0f, width, height, f2, f2, paint);
                paint.setShader(new LinearGradient(0.0f, 0.0f, width, 0.0f, -4693734, -25782, Shader.TileMode.CLAMP));
                canvas.drawRoundRect(0.0f, 0.0f, Math.max(height, width * Math.min(1.0f, f)), height, f2, f2, paint);
            }
        };
    }

    private View mercTopBlock() {
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        linearLayout.setBackground(new LiveArt.PanelBg(this.ctx));
        linearLayout.setPadding(px(20.0f), px(20.0f), px(20.0f), px(14.0f));
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setGravity(16);
        linearLayout2.addView(icon("star"), new LinearLayout.LayoutParams(px(20.0f), px(20.0f)));
        TextView label = label("НАЁМНИКИ НЕДЕЛИ", 13.0f, -868018);
        label.setLetterSpacing(0.08f);
        label.setPadding(px(8.0f), 0, px(8.0f), 0);
        linearLayout2.addView(fit(label, 9.0f), new LinearLayout.LayoutParams(0, -2, 1.0f));
        linearLayout.addView(linearLayout2, wide());
        linearLayout.addView(fit(text("лучшие по заработку · награды до 500 · 300 · 150", 11.0f, -5792634, true), 7.0f), wide());
        JSONArray optJSONArray = this.data.optJSONArray("mercTop");
        if (optJSONArray == null || optJSONArray.length() == 0) {
            TextView text = text("Неделя только началась: кто больше всех заработает на наймах за 7 дней — получит награду.", 12.0f, -5792634, false);
            text.setPadding(0, px(6.0f), 0, 0);
            linearLayout.addView(text, wide());
        } else {
            int i = 0;
            while (i < GO_MERC && i < optJSONArray.length()) {
                JSONObject optJSONObject = optJSONArray.optJSONObject(i);
                i++;
                linearLayout.addView(mercCell(optJSONObject, i), lpTop(GO_RAID));
            }
        }
        JSONArray optJSONArray2 = this.data.optJSONArray("mercAwards");
        if (optJSONArray2 != null && optJSONArray2.length() > 0) {
            SpannableStringBuilder spannableStringBuilder = new SpannableStringBuilder("Прошлая неделя: ");
            int i2 = 0;
            while (i2 < optJSONArray2.length()) {
                JSONObject optJSONObject2 = optJSONArray2.optJSONObject(i2);
                if (i2 > 0) {
                    spannableStringBuilder.append((CharSequence) "  ·  ");
                }
                i2++;
                spannableStringBuilder.append((CharSequence) (optJSONObject2.optInt("place", i2) + " — "));
                hl(spannableStringBuilder, optJSONObject2.optString("nick"), -19641);
                spannableStringBuilder.append((CharSequence) " ");
                hl(spannableStringBuilder, "+" + ShopPage.fmt((long) optJSONObject2.optInt("amount")), -868018);
            }
            TextView text2 = text("", 12.0f, -923953, false);
            text2.setText(spannableStringBuilder);
            text2.setMaxLines(4);
            text2.setEllipsize(TextUtils.TruncateAt.END);
            text2.setPadding(0, px(8.0f), 0, 0);
            linearLayout.addView(text2, wide());
        }
        return linearLayout;
    }

    private View mercCell(final JSONObject jSONObject, int i) {
        String str;
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setGravity(16);
        linearLayout.setPadding(px(6.0f), px(6.0f), px(6.0f), px(6.0f));
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(i == 1 ? 871536718 : 570425344);
        gradientDrawable.setStroke(px(1.0f), i == 1 ? -1712154546 : 587176519);
        gradientDrawable.setCornerRadius(px(6.0f));
        linearLayout.setBackground(gradientDrawable);
        TextView text = text(String.valueOf(i), 22.0f, i == 1 ? -868018 : i <= 3 ? -19641 : -5792634, true);
        text.setPadding(0, 0, px(6.0f), 0);
        linearLayout.addView(text);
        LiveArt.Portrait portrait = new LiveArt.Portrait(this.ctx);
        portrait.of(jSONObject);
        portrait.gold = i == 1;
        linearLayout.addView(portrait, new LinearLayout.LayoutParams(px(36.0f), px(36.0f)));
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(1);
        linearLayout2.setPadding(px(6.0f), 0, 0, 0);
        linearLayout2.addView(fit(text(jSONObject.optString("nick"), 13.5f, -923953, true), 8.0f), wide());
        int optInt = jSONObject.optInt("starsN");
        SpannableStringBuilder spannableStringBuilder = new SpannableStringBuilder();
        hl(spannableStringBuilder, "+" + ShopPage.fmt(jSONObject.optInt("earned")), -868018);
        int mercLevel = mercLevel(jSONObject);
        if (optInt > 0) {
            str = " · ★ " + one(jSONObject.optDouble("stars"));
        } else {
            str = "";
        }
        spannableStringBuilder.append((CharSequence) ("  ур. " + mercLevel + str));
        TextView text2 = text("", 11.5f, -5792634, true);
        text2.setText(spannableStringBuilder);
        linearLayout2.addView(fit(text2, 7.0f), wide());
        linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(0, -2, 1.0f));
        linearLayout.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda76
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                LivePage.this.m557lambda$mercCell$63$rustalkeranomalyLivePage(jSONObject, view);
            }
        });
        return linearLayout;
    }

    /* renamed from: lambda$mercCell$63$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m557lambda$mercCell$63$rustalkeranomalyLivePage(JSONObject jSONObject, View view) {
        this.host.openDossier(jSONObject.optString("id"));
    }

    private JSONObject pendingRate() {
        JSONObject jSONObject = this.data;
        JSONArray optJSONArray = jSONObject == null ? null : jSONObject.optJSONArray("pendingRate");
        for (int i = 0; optJSONArray != null && i < optJSONArray.length(); i++) {
            JSONObject optJSONObject = optJSONArray.optJSONObject(i);
            if (optJSONObject != null && !this.rated.contains(Integer.valueOf(optJSONObject.optInt("meet")))) {
                return optJSONObject;
            }
        }
        return null;
    }

    private void rateDialog(JSONObject jSONObject) {
        String str;
        LinearLayout dialog = dialog("ОЦЕНИ НАПАРНИКА", null);
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setGravity(16);
        linearLayout.setPadding(0, px(8.0f), 0, px(4.0f));
        LiveArt.Portrait portrait = new LiveArt.Portrait(this.ctx);
        portrait.of(jSONObject);
        linearLayout.addView(portrait, new LinearLayout.LayoutParams(px(84.0f), px(84.0f)));
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(1);
        linearLayout2.setPadding(px(12.0f), 0, 0, 0);
        linearLayout2.addView(fit(text(LiveArt.who(jSONObject), 20.0f, -923953, true), 11.0f), wide());
        String ago = ago(jSONObject.optLong("at"));
        if (ago.isEmpty()) {
            str = "";
        } else {
            str = " · " + ago;
        }
        TextView text = text("ходил с тобой напарником" + str, 12.5f, -5792634, false);
        text.setMaxLines(2);
        linearLayout2.addView(text, wide());
        linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(0, -2, 1.0f));
        dialog.addView(linearLayout, wide());
        TextView text2 = text("Как он себя показал? Хорошая оценка поднимет его в найме.", 13.0f, -923953, false);
        text2.setPadding(0, px(6.0f), 0, 0);
        dialog.addView(text2, wide());
        LinearLayout linearLayout3 = new LinearLayout(this.ctx);
        linearLayout3.setGravity(17);
        final TextView[] textViewArr = new TextView[GO_MERC];
        final boolean[] zArr = {false};
        final int optInt = jSONObject.optInt("meet");
        int i = 0;
        while (i < GO_MERC) {
            final int i2 = i + 1;
            TextView text3 = text("★", 46.0f, -5792634, true);
            text3.setGravity(17);
            text3.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda64
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    LivePage.this.m588lambda$rateDialog$67$rustalkeranomalyLivePage(zArr, textViewArr, i2, optInt, view);
                }
            });
            textViewArr[i] = text3;
            linearLayout3.addView(text3, new LinearLayout.LayoutParams(0, px(70.0f), 1.0f));
            i = i2;
        }
        dialog.addView(linearLayout3, lpTop(GO_RAID));
        TextView text4 = text("1 — плохо   ·   5 — отлично", 11.5f, -5792634, true);
        text4.setGravity(17);
        dialog.addView(text4, wide());
        LiveArt.Plate size = new LiveArt.Plate(this.ctx, "steel", "ПОЗЖЕ").size(15.0f);
        size.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda65
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                LivePage.this.m589lambda$rateDialog$68$rustalkeranomalyLivePage(view);
            }
        });
        dialog.addView(size, lpTopH(12, 52));
    }

    /* renamed from: lambda$rateDialog$67$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m588lambda$rateDialog$67$rustalkeranomalyLivePage(final boolean[] zArr, TextView[] textViewArr, final int i, final int i2, View view) {
        int i3 = 0;
        if (zArr[0]) {
            return;
        }
        if (this.busy) {
            show("Подожди — предыдущий запрос ещё идёт", false);
            return;
        }
        zArr[0] = true;
        while (i3 < GO_MERC) {
            textViewArr[i3].setTextColor(i3 < i ? -868018 : -5792634);
            i3++;
        }
        call(true, "live", body("action", "rate", "meet", Integer.valueOf(i2), "stars", Integer.valueOf(i)), new Done() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda107
            @Override // ru.stalker.anomaly.LivePage.Done
            public final void run(ShopApi.Reply reply) {
                LivePage.this.m587lambda$rateDialog$66$rustalkeranomalyLivePage(zArr, i2, i, reply);
            }
        });
    }

    /* renamed from: lambda$rateDialog$66$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m587lambda$rateDialog$66$rustalkeranomalyLivePage(boolean[] zArr, int i, int i2, ShopApi.Reply reply) {
        if (reply == null) {
            zArr[0] = false;
            show("Нет связи с сервером", false);
            return;
        }
        if (reply.code == 409) {
            this.rated.add(Integer.valueOf(i));
            closeLayer();
            show(conflictText(reply), false);
            this.rateAsked = false;
            load(new Runnable() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda71
                @Override // java.lang.Runnable
                public final void run() {
                    LivePage.this.m585lambda$rateDialog$64$rustalkeranomalyLivePage();
                }
            });
            return;
        }
        if (!reply.ok()) {
            zArr[0] = false;
            show(SocialApi.error(reply), false);
            return;
        }
        this.rated.add(Integer.valueOf(i));
        closeLayer();
        show("Оценка принята: " + i2 + "★", true);
        this.rateAsked = false;
        load(new Runnable() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda72
            @Override // java.lang.Runnable
            public final void run() {
                LivePage.this.m586lambda$rateDialog$65$rustalkeranomalyLivePage();
            }
        });
    }

    /* renamed from: lambda$rateDialog$64$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m585lambda$rateDialog$64$rustalkeranomalyLivePage() {
        Runnable runnable = this.current;
        if (runnable != null) {
            runnable.run();
        }
    }

    /* renamed from: lambda$rateDialog$65$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m586lambda$rateDialog$65$rustalkeranomalyLivePage() {
        Runnable runnable = this.current;
        if (runnable != null) {
            runnable.run();
        }
    }

    /* renamed from: lambda$rateDialog$68$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m589lambda$rateDialog$68$rustalkeranomalyLivePage(View view) {
        closeLayer();
    }

    private JSONObject ars() {
        JSONObject jSONObject = this.data;
        if (jSONObject == null) {
            return null;
        }
        return jSONObject.optJSONObject("arsenal");
    }

    private JSONObject kitSet() {
        JSONObject optJSONObject;
        JSONObject ars = ars();
        if (ars == null) {
            optJSONObject = null;
        } else {
            optJSONObject = ars.optJSONObject(this.kitRaid ? "raid" : "hire");
        }
        return optJSONObject == null ? new JSONObject() : optJSONObject;
    }

    private static String sid(JSONObject jSONObject, String str) {
        String optString = jSONObject != null ? jSONObject.optString(str, "") : "";
        if (optString.isEmpty() || "null".equals(optString)) {
            return null;
        }
        return optString;
    }

    private static JSONObject byId(JSONObject jSONObject, String str, String str2) {
        if (jSONObject != null && str2 != null) {
            JSONArray optJSONArray = jSONObject.optJSONArray(str);
            for (int i = 0; optJSONArray != null && i < optJSONArray.length(); i++) {
                if (str2.equals(optJSONArray.optJSONObject(i).optString("id"))) {
                    return optJSONArray.optJSONObject(i);
                }
            }
        }
        return null;
    }

    private int ownedCount() {
        JSONObject ars = ars();
        String[] strArr = {"weapons", "outfits"};
        int i = 0;
        for (int i2 = 0; i2 < 2; i2++) {
            JSONArray optJSONArray = ars == null ? null : ars.optJSONArray(strArr[i2]);
            for (int i3 = 0; optJSONArray != null && i3 < optJSONArray.length(); i3++) {
                if (optJSONArray.optJSONObject(i3).optBoolean("own")) {
                    i++;
                }
            }
        }
        return i;
    }

    private void putKit(String str, String str2) {
        JSONObject kitSet = kitSet();
        String sid = "weapon".equals(str) ? str2 : sid(kitSet, "weapon");
        String sid2 = "outfit".equals(str) ? str2 : sid(kitSet, "outfit");
        call(true, "live", body("action", "loadout", "kind", this.kitRaid ? "raid" : "hire", "weapon", sid == null ? "" : sid, "outfit", sid2 == null ? "" : sid2, "hp", Integer.valueOf("hp".equals(str) ? Integer.parseInt(str2) : kitSet.optInt("hp", 100))), new Done() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda88
            @Override // ru.stalker.anomaly.LivePage.Done
            public final void run(ShopApi.Reply reply) {
                LivePage.this.m570lambda$putKit$70$rustalkeranomalyLivePage(reply);
            }
        });
    }

    /* renamed from: lambda$putKit$70$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m570lambda$putKit$70$rustalkeranomalyLivePage(ShopApi.Reply reply) {
        if (reply == null || !reply.ok()) {
            show(reply == null ? "Нет связи с сервером" : SocialApi.error(reply), false);
        } else {
            load(new Runnable() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda106
                @Override // java.lang.Runnable
                public final void run() {
                    LivePage.this.m569lambda$putKit$69$rustalkeranomalyLivePage();
                }
            });
        }
    }

    /* renamed from: lambda$putKit$69$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m569lambda$putKit$69$rustalkeranomalyLivePage() {
        Runnable runnable = this.current;
        if (runnable != null) {
            runnable.run();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void buildArsenal() {
        int i;
        FrameLayout frameLayout;
        LinearLayout linearLayout;
        int i2;
        LivePage livePage;
        int i3;
        boolean z;
        LinearLayout linearLayout2;
        String str;
        final LivePage livePage2 = this;
        FrameLayout screen = livePage2.screen("bg_hub", "АРСЕНАЛ ДВОЙНИКА", "shield");
        JSONObject ars = livePage2.ars();
        LinearLayout linearLayout3 = new LinearLayout(livePage2.ctx);
        boolean z2 = false;
        linearLayout3.setOrientation(0);
        int i4 = livePage2.ctx.getResources().getDisplayMetrics().widthPixels;
        LinearLayout linearLayout4 = new LinearLayout(livePage2.ctx);
        int i5 = 1;
        linearLayout4.setOrientation(1);
        LinearLayout linearLayout5 = new LinearLayout(livePage2.ctx);
        String[][] strArr = {new String[]{"ОРУЖИЕ", "aim"}, new String[]{"КОСТЮМЫ", "mask"}, new String[]{"ЗДОРОВЬЕ", "star"}};
        final int i6 = 0;
        while (true) {
            if (i6 >= 3) {
                break;
            }
            int i7 = i5;
            boolean z3 = z2;
            LiveArt.Plate size = new LiveArt.Plate(livePage2.ctx, livePage2.kitTab != i6 ? "steel" : "amber", strArr[i6][z3 ? 1 : 0]).icon(strArr[i6][i7]).size(14.0f);
            size.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda79
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    LivePage.this.m493lambda$buildArsenal$71$rustalkeranomalyLivePage(i6, view);
                }
            });
            linearLayout5.addView(size, livePage2.lpw(1.0f, i6 == 0 ? z3 ? 1 : 0 : GO_RAID, livePage2.px(46.0f)));
            i6++;
            i5 = i7;
            z2 = z3 ? 1 : 0;
        }
        boolean z4 = z2;
        int i8 = i5;
        linearLayout4.addView(linearLayout5, wide());
        ScrollView scrollView = new ScrollView(livePage2.ctx);
        scrollView.setVerticalScrollBarEnabled(z4);
        LinearLayout linearLayout6 = new LinearLayout(livePage2.ctx);
        linearLayout6.setOrientation(i8);
        int i9 = (int) (i4 * 0.6f);
        JSONObject kitSet = livePage2.kitSet();
        if (ars != null) {
            String str2 = "weapons";
            if (ars.optJSONArray("weapons") != null && ars.has("hireHp")) {
                int i10 = livePage2.kitTab;
                if (i10 == 0 || i10 == 1) {
                    i = i9;
                    frameLayout = screen;
                    linearLayout = linearLayout3;
                    if (i10 != 0) {
                        str2 = "outfits";
                    }
                    JSONArray optJSONArray = ars.optJSONArray(str2);
                    final String str3 = livePage2.kitTab == 0 ? "weapon" : "outfit";
                    int px = ((i - (livePage2.px(8.0f) * 3)) - livePage2.px(4.0f)) / 4;
                    int i11 = (int) (px * 0.92f);
                    LinearLayout linearLayout7 = null;
                    int i12 = 0;
                    while (optJSONArray != null && i12 < optJSONArray.length()) {
                        int i13 = i12 % 4;
                        if (i13 == 0) {
                            linearLayout7 = new LinearLayout(livePage2.ctx);
                            linearLayout6.addView(linearLayout7, livePage2.lpTop(GO_LOOK));
                        }
                        LinearLayout linearLayout8 = linearLayout7;
                        final JSONObject optJSONObject = optJSONArray.optJSONObject(i12);
                        final String optString = optJSONObject.optString("id");
                        final boolean optBoolean = optJSONObject.optBoolean("own");
                        int i14 = i11;
                        final boolean equals = optString.equals(sid(kitSet, str3));
                        JSONArray jSONArray = optJSONArray;
                        View itemCard = livePage2.itemCard(optJSONObject, equals, optBoolean);
                        int i15 = i12;
                        JSONObject jSONObject = kitSet;
                        itemCard.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda80
                            @Override // android.view.View.OnClickListener
                            public final void onClick(View view) {
                                LivePage.this.m494lambda$buildArsenal$72$rustalkeranomalyLivePage(optBoolean, str3, equals, optString, optJSONObject, view);
                            }
                        });
                        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(px, i14);
                        if (i13 != 0) {
                            layoutParams.leftMargin = livePage2.px(8.0f);
                        }
                        linearLayout8.addView(itemCard, layoutParams);
                        i12 = i15 + 1;
                        i11 = i14;
                        linearLayout7 = linearLayout8;
                        kitSet = jSONObject;
                        optJSONArray = jSONArray;
                    }
                } else {
                    JSONArray optJSONArray2 = ars.optJSONArray("hireHp");
                    String[] strArr2 = {"ЗДОРОВЬЕ ×1,5", "ЗДОРОВЬЕ ×2", "ЗДОРОВЬЕ ×3"};
                    String str4 = "hp";
                    int optInt = livePage2.kitSet().optInt("hp", 100);
                    LinearLayout linearLayout9 = new LinearLayout(livePage2.ctx);
                    int i16 = 0;
                    livePage2 = livePage2;
                    while (optJSONArray2 != null && i16 < optJSONArray2.length() && i16 < 3) {
                        JSONObject optJSONObject2 = optJSONArray2.optJSONObject(i16);
                        final int optInt2 = optJSONObject2.optInt("lv");
                        int i17 = i9;
                        final int optInt3 = optJSONObject2.optInt("p");
                        final boolean optBoolean2 = optJSONObject2.optBoolean("own");
                        JSONArray jSONArray2 = optJSONArray2;
                        if (livePage2.kitRaid || optInt != optInt2) {
                            i3 = optInt;
                            z = false;
                        } else {
                            i3 = optInt;
                            z = true;
                        }
                        final boolean z5 = z;
                        Context context = livePage2.ctx;
                        if (z5) {
                            str = "red";
                            linearLayout2 = linearLayout9;
                        } else {
                            linearLayout2 = linearLayout9;
                            str = optBoolean2 ? "amber" : "steel";
                        }
                        LiveArt.Plate size2 = new LiveArt.Plate(context, str, strArr2[i16]).size(15.0f);
                        if (optBoolean2) {
                            size2.sub = z5 ? "в наборе найма" : "твоё · нажми — в набор";
                        } else {
                            size2.price(optInt3);
                        }
                        final String str5 = str4 + optInt2;
                        String str6 = str4;
                        final String str7 = strArr2[i16];
                        int i18 = i16;
                        FrameLayout frameLayout2 = screen;
                        LinearLayout linearLayout10 = linearLayout3;
                        LinearLayout linearLayout11 = linearLayout2;
                        final LivePage livePage3 = this;
                        size2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda81
                            @Override // android.view.View.OnClickListener
                            public final void onClick(View view) {
                                LivePage.this.m495lambda$buildArsenal$73$rustalkeranomalyLivePage(optBoolean2, z5, optInt2, str7, optInt3, str5, view);
                            }
                        });
                        linearLayout11.addView(size2, livePage3.lpw(1.0f, i18 == 0 ? 0 : GO_LOOK, livePage3.px(70.0f)));
                        i16 = i18 + 1;
                        linearLayout9 = linearLayout11;
                        screen = frameLayout2;
                        linearLayout3 = linearLayout10;
                        str4 = str6;
                        i9 = i17;
                        optJSONArray2 = jSONArray2;
                        optInt = i3;
                        livePage2 = livePage3;
                    }
                    i = i9;
                    frameLayout = screen;
                    linearLayout = linearLayout3;
                    linearLayout6.addView(linearLayout9, livePage2.lpTop(10));
                    TextView text = livePage2.text("Здоровье наёмника покупается один раз и остаётся навсегда: клона труднее убить — за его голову придётся попотеть, а нанявшему он дольше прикрывает спину. В рейд запас здоровья выбирается в окне рейда — на эти 3 часа.", 13.0f, -923953, false);
                    text.setPadding(0, livePage2.px(10.0f), 0, 0);
                    linearLayout6.addView(text, wide());
                }
                i2 = 0;
                livePage = livePage2;
                scrollView.addView(linearLayout6);
                LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, i2, 1.0f);
                layoutParams2.topMargin = livePage.px(6.0f);
                linearLayout4.addView(scrollView, layoutParams2);
                LinearLayout linearLayout12 = linearLayout;
                linearLayout12.addView(linearLayout4, new LinearLayout.LayoutParams(i, -1));
                linearLayout12.addView(livePage.loadout(ars), livePage.lpw(1.0f, 10));
                FrameLayout.LayoutParams mm = mm();
                mm.topMargin = livePage.px(52.0f);
                int px2 = livePage.px(12.0f);
                mm.rightMargin = px2;
                mm.leftMargin = px2;
                mm.bottomMargin = livePage.px(8.0f);
                FrameLayout frameLayout3 = frameLayout;
                frameLayout3.addView(linearLayout12, mm);
                livePage.set(frameLayout3);
            }
        }
        i = i9;
        frameLayout = screen;
        linearLayout = linearLayout3;
        i2 = 0;
        linearLayout6.addView(livePage2.text("Арсенал обновляется: вещи навсегда и наборы «Наём» и «Рейд» заработают после обновления сервера.", 14.0f, -5792634, false));
        livePage = livePage2;
        scrollView.addView(linearLayout6);
        LinearLayout.LayoutParams layoutParams22 = new LinearLayout.LayoutParams(-1, i2, 1.0f);
        layoutParams22.topMargin = livePage.px(6.0f);
        linearLayout4.addView(scrollView, layoutParams22);
        LinearLayout linearLayout122 = linearLayout;
        linearLayout122.addView(linearLayout4, new LinearLayout.LayoutParams(i, -1));
        linearLayout122.addView(livePage.loadout(ars), livePage.lpw(1.0f, 10));
        FrameLayout.LayoutParams mm2 = mm();
        mm2.topMargin = livePage.px(52.0f);
        int px22 = livePage.px(12.0f);
        mm2.rightMargin = px22;
        mm2.leftMargin = px22;
        mm2.bottomMargin = livePage.px(8.0f);
        FrameLayout frameLayout32 = frameLayout;
        frameLayout32.addView(linearLayout122, mm2);
        livePage.set(frameLayout32);
    }

    /* renamed from: lambda$buildArsenal$71$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m493lambda$buildArsenal$71$rustalkeranomalyLivePage(int i, View view) {
        this.kitTab = i;
        buildArsenal();
    }

    /* renamed from: lambda$buildArsenal$72$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m494lambda$buildArsenal$72$rustalkeranomalyLivePage(boolean z, String str, boolean z2, String str2, JSONObject jSONObject, View view) {
        if (z) {
            if (z2) {
                str2 = null;
            }
            putKit(str, str2);
            return;
        }
        buy("КУПИТЬ НАВСЕГДА", jSONObject.optString("n") + " — твой навсегда и во всех играх: трилогия, Anomaly, «Солянка». Сразу встанет в набор найма; в рейдовый набор — одним нажатием.", jSONObject.optInt("p"), body("action", "gear", "item", str2), jSONObject.optString("n") + " — теперь твой");
    }

    /* renamed from: lambda$buildArsenal$73$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m495lambda$buildArsenal$73$rustalkeranomalyLivePage(boolean z, boolean z2, int i, String str, int i2, String str2, View view) {
        if (z) {
            this.kitRaid = false;
            if (z2) {
                i = 100;
            }
            putKit("hp", String.valueOf(i));
            return;
        }
        buy("ЗДОРОВЬЕ НАВСЕГДА", str + " — наёмник навсегда выходит крепче: в найм и на встречи у всех. В рейд здоровье берётся отдельно — при запуске рейда.", i2, body("action", "gear", "item", str2), "Клон стал крепче — навсегда");
    }

    private View itemCard(final JSONObject jSONObject, final boolean z, final boolean z2) {
        final Bitmap icon = this.host.icon(jSONObject.optString("s"));
        View view = new View(this.ctx) { // from class: ru.stalker.anomaly.LivePage.3
            final Paint p = new Paint(3);
            final TextPaint tp = new TextPaint(1);

            @Override // android.view.View
            protected void onDraw(Canvas canvas) {
                Canvas canvas2;
                String str;
                float width = getWidth();
                float height = getHeight();
                float px = LiveArt.px(LivePage.this.ctx, 1.0f);
                if (z) {
                    Paint paint = new Paint(1);
                    paint.setColor(-19641);
                    paint.setAlpha(170);
                    float f = px * 8.0f;
                    paint.setMaskFilter(new BlurMaskFilter(f, BlurMaskFilter.Blur.NORMAL));
                    float f2 = 3.0f * px;
                    canvas2 = canvas;
                    canvas2.drawRoundRect(f2, f2, width - f2, height - f2, f, f, paint);
                } else {
                    canvas2 = canvas;
                }
                LiveArt.PanelBg panelBg = new LiveArt.PanelBg(LivePage.this.ctx);
                panelBg.setBounds(0, 0, (int) width, (int) height);
                panelBg.draw(canvas2);
                float min = Math.min(width, height) * 0.17f;
                float f3 = min * 0.8f;
                RectF rectF = new RectF(f3, 0.75f * min, width - f3, 0.53f * height);
                String str2 = null;
                if (icon != null) {
                    float min2 = Math.min(rectF.width() / icon.getWidth(), rectF.height() / icon.getHeight());
                    float width2 = icon.getWidth() * min2;
                    float height2 = icon.getHeight() * min2;
                    this.p.setAlpha(z2 ? 255 : 200);
                    float f4 = width2 / 2.0f;
                    float f5 = height2 / 2.0f;
                    canvas2.drawBitmap(icon, (Rect) null, new RectF(rectF.centerX() - f4, rectF.centerY() - f5, rectF.centerX() + f4, rectF.centerY() + f5), this.p);
                    this.p.setAlpha(255);
                } else {
                    Bitmap bmp = LiveArt.bmp(LivePage.this.ctx, LivePage.this.kitTab == 0 ? "ic_aim" : "ic_mask");
                    if (bmp != null) {
                        float height3 = rectF.height() * 0.8f;
                        this.p.setAlpha(110);
                        float f6 = height3 / 2.0f;
                        canvas2.drawBitmap(bmp, (Rect) null, new RectF(rectF.centerX() - f6, rectF.centerY() - f6, rectF.centerX() + f6, rectF.centerY() + f6), this.p);
                        this.p.setAlpha(255);
                    }
                }
                this.tp.setTypeface(SocialArt.COND);
                this.tp.setTextAlign(Paint.Align.CENTER);
                this.tp.setColor(z ? -19641 : -923953);
                String optString = jSONObject.optString("n");
                this.tp.setTextSize(Math.min(width * 0.088f, 0.088f * height));
                float f7 = width - (min * 2.0f);
                if (this.tp.measureText(optString) > f7) {
                    int lastIndexOf = optString.lastIndexOf(32, (optString.length() / 2) + 4);
                    if (lastIndexOf <= 0) {
                        lastIndexOf = optString.indexOf(32);
                    }
                    if (lastIndexOf > 0) {
                        String substring = optString.substring(0, lastIndexOf);
                        str2 = optString.substring(lastIndexOf + 1);
                        optString = substring;
                    }
                }
                String[] strArr = {optString, str2};
                for (int i = 0; i < 2; i++) {
                    String str3 = strArr[i];
                    if (str3 != null) {
                        while (this.tp.measureText(str3) > f7 && this.tp.getTextSize() > 7.0f) {
                            TextPaint textPaint = this.tp;
                            textPaint.setTextSize(textPaint.getTextSize() * 0.93f);
                        }
                    }
                }
                TextPaint textPaint2 = new TextPaint(this.tp);
                textPaint2.setColor(z ? -19641 : z2 ? -7351158 : -868018);
                textPaint2.setTextSize(Math.min(width * 0.095f, 0.095f * height));
                float f8 = height - (min * 1.05f);
                float textSize = this.tp.getTextSize() * 1.08f;
                float textSize2 = f8 - (textPaint2.getTextSize() * 1.25f);
                if (str2 != null) {
                    float f9 = width / 2.0f;
                    canvas2.drawText(optString, f9, textSize2 - textSize, this.tp);
                    canvas2.drawText(str2, f9, textSize2, this.tp);
                } else {
                    canvas2.drawText(optString, width / 2.0f, textSize2, this.tp);
                }
                if (z) {
                    str = "В НАБОРЕ";
                } else if (z2) {
                    str = "ТВОЁ";
                } else {
                    str = ShopPage.fmt(jSONObject.optInt("p")) + " навсегда";
                }
                canvas2.drawText(str, width / 2.0f, f8, textPaint2);
            }
        };
        view.setClickable(true);
        return view;
    }

    private View loadout(JSONObject jSONObject) {
        JSONObject jSONObject2;
        String str;
        String str2;
        String str3;
        String str4;
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        linearLayout.setBackground(new LiveArt.PanelBg(this.ctx));
        linearLayout.setPadding(px(20.0f), px(20.0f), px(20.0f), px(14.0f));
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        LiveArt.Plate size = new LiveArt.Plate(this.ctx, !this.kitRaid ? "amber" : "steel", "НАЁМ").icon("hand").size(15.0f);
        size.sub = "навсегда";
        size.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda145
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                LivePage.this.m545lambda$loadout$74$rustalkeranomalyLivePage(view);
            }
        });
        LiveArt.Plate size2 = new LiveArt.Plate(this.ctx, this.kitRaid ? "red" : "steel", "РЕЙД").icon("skull").size(15.0f);
        size2.sub = "на 3 часа";
        size2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda146
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                LivePage.this.m546lambda$loadout$75$rustalkeranomalyLivePage(view);
            }
        });
        linearLayout2.addView(size, lpw(1.0f, 0, px(50.0f)));
        linearLayout2.addView(size2, lpw(1.0f, GO_LOOK, px(50.0f)));
        linearLayout.addView(linearLayout2, wide());
        JSONObject kitSet = kitSet();
        LinearLayout linearLayout3 = new LinearLayout(this.ctx);
        linearLayout3.setOrientation(1);
        linearLayout3.setPadding(0, px(8.0f), 0, 0);
        JSONObject byId = byId(jSONObject, "weapons", sid(kitSet, "weapon"));
        JSONObject byId2 = byId(jSONObject, "outfits", sid(kitSet, "outfit"));
        JSONObject optJSONObject = jSONObject == null ? null : jSONObject.optJSONObject("hire");
        boolean z = this.kitRaid;
        String str5 = z ? "как в найме" : "своё из игры";
        if (byId != null) {
            str = byId.optString("n");
            jSONObject2 = byId;
        } else {
            if (z) {
                jSONObject2 = byId;
                if (byId(jSONObject, "weapons", sid(optJSONObject, "weapon")) != null) {
                    str = byId(jSONObject, "weapons", sid(optJSONObject, "weapon")).optString("n") + " (как в найме)";
                }
            } else {
                jSONObject2 = byId;
            }
            str = str5;
        }
        linearLayout3.addView(kitRow("Оружие", str, jSONObject2 != null));
        if (byId2 != null) {
            str5 = byId2.optString("n");
        } else if (this.kitRaid && byId(jSONObject, "outfits", sid(optJSONObject, "outfit")) != null) {
            str5 = byId(jSONObject, "outfits", sid(optJSONObject, "outfit")).optString("n") + " (как в найме)";
        }
        linearLayout3.addView(kitRow("Костюм", str5, byId2 != null));
        if (!this.kitRaid) {
            int optInt = kitSet.optInt("hp", 100);
            if (optInt > 100) {
                str4 = "×" + (optInt == 150 ? "1,5" : String.valueOf(optInt / 100));
            } else {
                str4 = "обычное";
            }
            linearLayout3.addView(kitRow("Здоровье", str4, optInt > 100));
            JSONObject optJSONObject2 = jSONObject != null ? jSONObject.optJSONObject("base") : null;
            linearLayout3.addView(kitRow("Всегда с собой", (optJSONObject2 == null ? 3 : optJSONObject2.optInt("meds")) + " аптечки, " + (optJSONObject2 == null ? 1 : optJSONObject2.optInt("grenades")) + " граната", false));
        }
        if (this.kitRaid) {
            str2 = "С этим клон идёт в рейд. Пусто — берёт из набора найма. Аптечки, гранаты и здоровье — в окне рейда, на эти 3 часа.";
        } else {
            str2 = "С этим клон ходит у всех: встречи, наём, охота за головой. Собрал один раз — и всё. Нажми на свою вещь слева, чтобы надеть или снять.";
        }
        TextView text = text(str2, 11.5f, -5792634, false);
        text.setPadding(0, px(8.0f), 0, 0);
        linearLayout3.addView(text, wide());
        ScrollView scrollView = new ScrollView(this.ctx);
        scrollView.setVerticalScrollBarEnabled(false);
        scrollView.addView(linearLayout3);
        linearLayout.addView(scrollView, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        if (this.kitRaid) {
            JSONObject optJSONObject3 = this.data.optJSONObject("me");
            long optLong = optJSONObject3 == null ? 0L : optJSONObject3.optLong("raidUntil", 0L);
            boolean z2 = optLong > System.currentTimeMillis();
            LiveArt.Plate size3 = new LiveArt.Plate(this.ctx, "red", z2 ? "ПРОДЛИТЬ РЕЙД" : "В РЕЙД").icon("skull").size(17.0f);
            long max = Math.max(0L, (optLong - System.currentTimeMillis()) / 60000);
            if (z2) {
                str3 = "идёт · ещё " + (max / 60) + " ч " + (max % 60) + " мин";
            } else {
                str3 = "выбрать расходники";
            }
            size3.sub = str3;
            size3.pulse = z2;
            size3.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda147
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    LivePage.this.m547lambda$loadout$76$rustalkeranomalyLivePage(view);
                }
            });
            if (peace()) {
                peaceLock(size3);
            }
            linearLayout.addView(size3, lpTopH(GO_RAID, 58));
            return linearLayout;
        }
        TextView text2 = text("Твоих вещей: " + ownedCount() + " · годятся во всех играх", 12.0f, -7351158, true);
        text2.setPadding(0, px(6.0f), 0, 0);
        linearLayout.addView(fit(text2, 9.0f), wide());
        return linearLayout;
    }

    /* renamed from: lambda$loadout$74$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m545lambda$loadout$74$rustalkeranomalyLivePage(View view) {
        if (this.kitRaid) {
            this.kitRaid = false;
            buildArsenal();
        }
    }

    /* renamed from: lambda$loadout$75$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m546lambda$loadout$75$rustalkeranomalyLivePage(View view) {
        if (this.kitRaid) {
            return;
        }
        this.kitRaid = true;
        if (this.kitTab == 2) {
            this.kitTab = 0;
        }
        buildArsenal();
    }

    /* renamed from: lambda$loadout$76$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m547lambda$loadout$76$rustalkeranomalyLivePage(View view) {
        raidDialog();
    }

    private View kitRow(String str, String str2, boolean z) {
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setGravity(16);
        linearLayout.setPadding(0, px(4.0f), 0, px(4.0f));
        linearLayout.addView(fit(text(str, 12.5f, -5792634, true), 8.0f), new LinearLayout.LayoutParams(px(96.0f), -2));
        linearLayout.addView(fit(text(str2, 13.5f, z ? -19641 : -923953, true), 8.0f), new LinearLayout.LayoutParams(0, -2, 1.0f));
        return linearLayout;
    }

    private void raidDialog() {
        int i;
        int i2;
        if (peace()) {
            show("В мирном режиме рейдов нет — переключись на «Открытую Зону»", false);
            return;
        }
        JSONObject optJSONObject = this.data.optJSONObject("me");
        boolean z = optJSONObject != null && optJSONObject.optLong("raidUntil", 0L) > System.currentTimeMillis();
        if (!this.data.has("raidFund")) {
            buy(z ? "ПРОДЛИТЬ РЕЙД" : "РЕЙД НА 3 ЧАСА", "Твой двойник в бронежилете 3 часа ходит по чужим Зонам врагом и нападает на всех. Убьёт разыскиваемого — награда за его голову твоя.", price("raid"), body("action", "buy", "item", "raid"), z ? "Рейд продлён на 3 часа" : "Двойник ушёл в рейд");
            return;
        }
        JSONObject ars = ars();
        JSONObject optJSONObject2 = ars == null ? null : ars.optJSONObject("raidPrices");
        JSONObject optJSONObject3 = this.data.optJSONObject("raidFund");
        int price = price("raid");
        int optInt = optJSONObject2 == null ? GO_RAID : optJSONObject2.optInt("med", GO_RAID);
        int optInt2 = optJSONObject2 == null ? GO_LOOK : optJSONObject2.optInt("grenade", GO_LOOK);
        JSONObject optJSONObject4 = optJSONObject2 == null ? null : optJSONObject2.optJSONObject("hp");
        JSONObject optJSONObject5 = ars == null ? null : ars.optJSONObject("max");
        final int optInt3 = optJSONObject5 != null ? optJSONObject5.optInt("meds", 10) : 10;
        int i3 = GO_MERC;
        if (optJSONObject5 != null) {
            i3 = optJSONObject5.optInt("grenades", GO_MERC);
        }
        final int i4 = i3;
        LinearLayout dialog = dialog(z ? "ПРОДЛИТЬ РЕЙД" : "РЕЙД НА 3 ЧАСА", "Клон с рейдовым набором 3 часа охотится на живых игроков и приносит добычу — в игру или на барахолку.");
        if (optJSONObject3 != null) {
            LinearLayout linearLayout = new LinearLayout(this.ctx);
            linearLayout.setOrientation(1);
            linearLayout.setBackground(new LiveArt.PanelBg(this.ctx));
            linearLayout.setPadding(px(18.0f), px(16.0f), px(18.0f), px(12.0f));
            LinearLayout linearLayout2 = new LinearLayout(this.ctx);
            linearLayout2.setGravity(16);
            i = price;
            linearLayout2.addView(fit(text("РЕЙДОВЫЙ ФОНД НЕДЕЛИ", 12.5f, -19641, true), 9.0f), new LinearLayout.LayoutParams(0, -2, 1.0f));
            linearLayout2.addView(icon("coin"), new LinearLayout.LayoutParams(px(16.0f), px(16.0f)));
            linearLayout2.addView(text(" " + ShopPage.fmt(optJSONObject3.optInt("pool")), 17.0f, -868018, true));
            linearLayout.addView(linearLayout2, wide());
            int round = Math.round(((float) optJSONObject3.optDouble("poolShare", 0.3d)) * 100.0f);
            TextView text = text("Твои очки: " + optJSONObject3.optInt("mine") + " · доля ≈ " + ShopPage.fmt(optJSONObject3.optInt("share")) + " · убил игрока — 3 очка · " + round + " % цены рейда — в фонд", 11.0f, -923953, false);
            text.setMaxLines(2);
            text.setPadding(0, px(4.0f), 0, 0);
            linearLayout.addView(text, wide());
            JSONObject optJSONObject6 = optJSONObject3.optJSONObject("last");
            if (optJSONObject6 == null || optJSONObject6.optInt("amount") <= 0) {
                i2 = 1;
            } else {
                i2 = 1;
                linearLayout.addView(text("Прошлая неделя: тебе " + ShopPage.fmt(optJSONObject6.optInt("amount")) + " за " + optJSONObject6.optInt("points") + " очк.", 11.0f, -7351158, true), wide());
            }
            dialog.addView(linearLayout, wide());
        } else {
            i = price;
            i2 = 1;
        }
        final JSONObject jSONObject = optJSONObject4;
        final TextView[] textViewArr = new TextView[i2];
        textViewArr[0] = null;
        final LiveArt.Plate[] plateArr = new LiveArt.Plate[i2];
        plateArr[0] = null;
        final int i5 = optInt;
        final int i6 = optInt2;
        final int i7 = i;
        final Runnable runnable = new Runnable() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda24
            @Override // java.lang.Runnable
            public final void run() {
                LivePage.this.m571lambda$raidDialog$77$rustalkeranomalyLivePage(jSONObject, i7, i5, i6, plateArr, textViewArr);
            }
        };
        LinearLayout linearLayout3 = new LinearLayout(this.ctx);
        linearLayout3.addView(miniStepper("Аптечки", optInt, new IntGet() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda25
            @Override // ru.stalker.anomaly.LivePage.IntGet
            public final int get() {
                return LivePage.this.m572lambda$raidDialog$78$rustalkeranomalyLivePage();
            }
        }, new IntSet() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda26
            @Override // ru.stalker.anomaly.LivePage.IntSet
            public final void set(int i8) {
                LivePage.this.m573lambda$raidDialog$79$rustalkeranomalyLivePage(optInt3, runnable, i8);
            }
        }), lpw(1.0f, 0));
        linearLayout3.addView(miniStepper("Гранаты", i6, new IntGet() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda27
            @Override // ru.stalker.anomaly.LivePage.IntGet
            public final int get() {
                return LivePage.this.m574lambda$raidDialog$80$rustalkeranomalyLivePage();
            }
        }, new IntSet() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda28
            @Override // ru.stalker.anomaly.LivePage.IntSet
            public final void set(int i8) {
                LivePage.this.m575lambda$raidDialog$81$rustalkeranomalyLivePage(i4, runnable, i8);
            }
        }), lpw(1.0f, GO_LOOK));
        dialog.addView(linearLayout3, lpTop(GO_LOOK));
        LinearLayout linearLayout4 = new LinearLayout(this.ctx);
        final int[] iArr = {100, 150, 200, 300};
        String[] strArr = {"ОБЫЧНОЕ", "×1,5", "×2", "×3"};
        int i8 = 4;
        final LiveArt.Plate[] plateArr2 = new LiveArt.Plate[4];
        int i9 = 0;
        while (true) {
            if (i9 < i8) {
                int i10 = i8;
                final int i11 = iArr[i9];
                final Runnable runnable2 = runnable;
                LiveArt.Plate[] plateArr3 = plateArr2;
                int[] iArr2 = iArr;
                LiveArt.Plate size = new LiveArt.Plate(this.ctx, this.raidHp == i11 ? "red" : "steel", strArr[i9]).size(13.0f);
                if (i11 > 100 && jSONObject != null) {
                    size.price(jSONObject.optInt(String.valueOf(i11)));
                } else {
                    size.sub = "здоровье";
                }
                plateArr3[i9] = size;
                int i12 = i9;
                plateArr2 = plateArr3;
                iArr = iArr2;
                size.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda29
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        LivePage.this.m576lambda$raidDialog$82$rustalkeranomalyLivePage(i11, plateArr2, iArr, runnable2, view);
                    }
                });
                linearLayout4.addView(size, lpw(1.0f, i12 == 0 ? 0 : GO_RAID, px(42.0f)));
                i9 = i12 + 1;
                i8 = i10;
                runnable = runnable2;
            } else {
                Runnable runnable3 = runnable;
                dialog.addView(linearLayout4, lpTop(GO_LOOK));
                TextView text2 = text("", 11.5f, -5792634, false);
                text2.setPadding(0, px(6.0f), 0, 0);
                textViewArr[0] = text2;
                dialog.addView(text2, wide());
                LinearLayout linearLayout5 = new LinearLayout(this.ctx);
                final LiveArt.Plate size2 = new LiveArt.Plate(this.ctx, "red", "В РЕЙД").icon("skull").size(17.0f);
                plateArr[0] = size2;
                final boolean[] zArr = {false};
                final boolean z2 = z;
                final int i13 = optInt;
                final int i14 = i;
                size2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda30
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        LivePage.this.m580lambda$raidDialog$86$rustalkeranomalyLivePage(zArr, jSONObject, i14, i13, i6, size2, z2, view);
                    }
                });
                linearLayout5.addView(size2, lpw(1.0f, 0, px(54.0f)));
                LiveArt.Plate size3 = new LiveArt.Plate(this.ctx, "steel", "ОТМЕНА").size(15.0f);
                size3.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda31
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        LivePage.this.m581lambda$raidDialog$87$rustalkeranomalyLivePage(view);
                    }
                });
                linearLayout5.addView(size3, lpw(0.55f, GO_LOOK, px(54.0f)));
                dialog.addView(linearLayout5, lpTop(GO_LOOK));
                runnable3.run();
                return;
            }
        }
    }

    /* renamed from: lambda$raidDialog$77$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m571lambda$raidDialog$77$rustalkeranomalyLivePage(JSONObject jSONObject, int i, int i2, int i3, LiveArt.Plate[] plateArr, TextView[] textViewArr) {
        String str;
        String str2;
        int i4 = this.raidHp;
        int optInt = (i4 <= 100 || jSONObject == null) ? 0 : jSONObject.optInt(String.valueOf(i4));
        int i5 = (this.raidMeds * i2) + i + (this.raidGren * i3) + optInt;
        LiveArt.Plate plate = plateArr[0];
        if (plate != null) {
            plate.price = -1;
            if (i5 > 0) {
                plateArr[0].price(i5);
                plateArr[0].sub = i == 0 ? "сам рейд — в подарок" : null;
            } else {
                plateArr[0].sub = "первый — в подарок";
            }
            plateArr[0].label = i5 > 0 ? "В РЕЙД" : "В РЕЙД БЕСПЛАТНО";
            plateArr[0].invalidate();
        }
        TextView textView = textViewArr[0];
        if (textView != null) {
            String fmt = i > 0 ? ShopPage.fmt(i) : "бесплатно";
            String str3 = "";
            if (this.raidMeds > 0) {
                str = " · аптечки " + ShopPage.fmt(r10 * i2);
            } else {
                str = "";
            }
            if (this.raidGren > 0) {
                str2 = " · гранаты " + ShopPage.fmt(r10 * i3);
            } else {
                str2 = "";
            }
            if (optInt > 0) {
                str3 = " · здоровье " + ShopPage.fmt(optInt);
            }
            textView.setText("Рейд " + fmt + str + str2 + str3);
        }
    }

    /* renamed from: lambda$raidDialog$78$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ int m572lambda$raidDialog$78$rustalkeranomalyLivePage() {
        return this.raidMeds;
    }

    /* renamed from: lambda$raidDialog$79$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m573lambda$raidDialog$79$rustalkeranomalyLivePage(int i, Runnable runnable, int i2) {
        this.raidMeds = Math.max(0, Math.min(i, i2));
        runnable.run();
    }

    /* renamed from: lambda$raidDialog$80$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ int m574lambda$raidDialog$80$rustalkeranomalyLivePage() {
        return this.raidGren;
    }

    /* renamed from: lambda$raidDialog$81$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m575lambda$raidDialog$81$rustalkeranomalyLivePage(int i, Runnable runnable, int i2) {
        this.raidGren = Math.max(0, Math.min(i, i2));
        runnable.run();
    }

    /* renamed from: lambda$raidDialog$82$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m576lambda$raidDialog$82$rustalkeranomalyLivePage(int i, LiveArt.Plate[] plateArr, int[] iArr, Runnable runnable, View view) {
        this.raidHp = i;
        for (int i2 = 0; i2 < plateArr.length; i2++) {
            LiveArt.Plate plate = plateArr[i2];
            plate.kind = iArr[i2] == this.raidHp ? "red" : "steel";
            plate.reload();
        }
        runnable.run();
    }

    /* renamed from: lambda$raidDialog$86$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m580lambda$raidDialog$86$rustalkeranomalyLivePage(final boolean[] zArr, JSONObject jSONObject, int i, int i2, int i3, final LiveArt.Plate plate, final boolean z, View view) {
        if (zArr[0] || this.busy) {
            return;
        }
        int i4 = this.raidHp;
        int optInt = i + (this.raidMeds * i2) + (this.raidGren * i3) + ((i4 <= 100 || jSONObject == null) ? 0 : jSONObject.optInt(String.valueOf(i4)));
        if (optInt > 0) {
            long j = this.balance;
            if (j >= 0 && j < optInt) {
                show("Не хватает жетонов — пополните в магазине", false);
                return;
            }
        }
        zArr[0] = true;
        plate.setEnabled(false);
        call(true, "live", body("action", "raid", "meds", Integer.valueOf(this.raidMeds), "grenades", Integer.valueOf(this.raidGren), "hp", Integer.valueOf(this.raidHp), "price", Integer.valueOf(optInt)), new Done() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda73
            @Override // ru.stalker.anomaly.LivePage.Done
            public final void run(ShopApi.Reply reply) {
                LivePage.this.m579lambda$raidDialog$85$rustalkeranomalyLivePage(zArr, plate, z, reply);
            }
        });
    }

    /* renamed from: lambda$raidDialog$85$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m579lambda$raidDialog$85$rustalkeranomalyLivePage(boolean[] zArr, LiveArt.Plate plate, boolean z, ShopApi.Reply reply) {
        if (reply == null || !reply.ok()) {
            zArr[0] = false;
            plate.setEnabled(true);
            show(reply == null ? "Нет связи с сервером" : reply.code == 402 ? "Не хватает жетонов — пополните в магазине" : reply.code == 409 ? conflictText(reply) : SocialApi.error(reply), false);
            if (reply == null || reply.code != 409) {
                return;
            }
            closeLayer();
            load(new Runnable() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda136
                @Override // java.lang.Runnable
                public final void run() {
                    LivePage.this.m577lambda$raidDialog$83$rustalkeranomalyLivePage();
                }
            });
            return;
        }
        if (reply.body.has("balance")) {
            long optLong = reply.body.optLong("balance");
            this.balance = optLong;
            TextView textView = this.balanceView;
            if (textView != null) {
                textView.setText(ShopPage.fmt(optLong));
            }
        }
        this.raidGren = 0;
        this.raidMeds = 0;
        this.raidHp = 100;
        closeLayer();
        show(z ? "Рейд продлён на 3 часа" : "Клон ушёл в рейд — удачной охоты", true);
        load(new Runnable() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda137
            @Override // java.lang.Runnable
            public final void run() {
                LivePage.this.m578lambda$raidDialog$84$rustalkeranomalyLivePage();
            }
        });
    }

    /* renamed from: lambda$raidDialog$83$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m577lambda$raidDialog$83$rustalkeranomalyLivePage() {
        Runnable runnable = this.current;
        if (runnable != null) {
            runnable.run();
        }
    }

    /* renamed from: lambda$raidDialog$84$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m578lambda$raidDialog$84$rustalkeranomalyLivePage() {
        Runnable runnable = this.current;
        if (runnable != null) {
            runnable.run();
        }
    }

    /* renamed from: lambda$raidDialog$87$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m581lambda$raidDialog$87$rustalkeranomalyLivePage(View view) {
        closeLayer();
    }

    private View miniStepper(String str, int i, final IntGet intGet, final IntSet intSet) {
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setGravity(16);
        linearLayout.setBackground(new LiveArt.PanelBg(this.ctx));
        linearLayout.setPadding(px(20.0f), px(20.0f), px(20.0f), px(14.0f));
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(1);
        linearLayout2.addView(fit(text(str.toUpperCase(), 13.0f, -923953, true), 9.0f), wide());
        linearLayout2.addView(fit(text(i + " за штуку", 10.5f, -5792634, false), 8.0f), wide());
        linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(0, -2, 1.0f));
        final TextView text = text(String.valueOf(intGet.get()), 18.0f, -868018, true);
        text.setGravity(17);
        LiveArt.Plate size = new LiveArt.Plate(this.ctx, "steel", "−").size(18.0f);
        LiveArt.Plate size2 = new LiveArt.Plate(this.ctx, "steel", "+").size(18.0f);
        size.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda150
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                LivePage.lambda$miniStepper$88(LivePage.IntSet.this, intGet, text, view);
            }
        });
        size2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda151
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                LivePage.lambda$miniStepper$89(LivePage.IntSet.this, intGet, text, view);
            }
        });
        linearLayout.addView(size, new LinearLayout.LayoutParams(px(38.0f), px(36.0f)));
        linearLayout.addView(text, new LinearLayout.LayoutParams(px(32.0f), -2));
        linearLayout.addView(size2, new LinearLayout.LayoutParams(px(38.0f), px(36.0f)));
        return linearLayout;
    }

    static /* synthetic */ void lambda$miniStepper$88(IntSet intSet, IntGet intGet, TextView textView, View view) {
        intSet.set(intGet.get() - 1);
        textView.setText(String.valueOf(intGet.get()));
    }

    static /* synthetic */ void lambda$miniStepper$89(IntSet intSet, IntGet intGet, TextView textView, View view) {
        intSet.set(intGet.get() + 1);
        textView.setText(String.valueOf(intGet.get()));
    }

    /* JADX INFO: Access modifiers changed from: private */
    static final class GuideCh {
        final String action;
        final int go;
        final String img;
        final String[] notes;
        final String sub;
        final String[] text;
        final String tip;
        final String title;

        GuideCh(String str, String str2, String str3, String[] strArr, String str4, String[] strArr2, String str5, int i) {
            this.title = str;
            this.sub = str2;
            this.img = str3;
            this.text = strArr;
            this.tip = str4;
            this.notes = strArr2;
            this.action = str5;
            this.go = i;
        }
    }

    private void openGuide(int i) {
        this.guideIdx = Math.max(0, Math.min(GUIDE.length - 1, i));
        try {
            this.ctx.getSharedPreferences("live", 0).edit().putBoolean("guide_seen", true).apply();
        } catch (Exception unused) {
        }
        go(new Runnable() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda134
            @Override // java.lang.Runnable
            public final void run() {
                LivePage.this.buildGuide();
            }
        });
    }

    private boolean guideSeen() {
        try {
            return this.ctx.getSharedPreferences("live", 0).getBoolean("guide_seen", false);
        } catch (Exception unused) {
            return true;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void buildGuide() {
        FrameLayout screen = screen("bg_hub", "ГАЙД", "radio");
        final GuideCh guideCh = GUIDE[this.guideIdx];
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(0);
        ScrollView scrollView = new ScrollView(this.ctx);
        scrollView.setVerticalScrollBarEnabled(false);
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        boolean z = true;
        linearLayout2.setOrientation(1);
        final int i = 0;
        while (true) {
            GuideCh[] guideChArr = GUIDE;
            if (i >= guideChArr.length) {
                break;
            }
            boolean z2 = i == this.guideIdx ? z : false;
            LinearLayout linearLayout3 = new LinearLayout(this.ctx);
            linearLayout3.setGravity(16);
            linearLayout3.setPadding(px(10.0f), px(8.0f), px(10.0f), px(8.0f));
            GradientDrawable gradientDrawable = new GradientDrawable();
            gradientDrawable.setColor(z2 ? -432397552 : -1341125624);
            gradientDrawable.setStroke(Math.max(1, px(z2 ? 1.5f : 1.0f)), z2 ? -19641 : 872389191);
            gradientDrawable.setCornerRadius(px(6.0f));
            linearLayout3.setBackground(gradientDrawable);
            int i2 = i + 1;
            linearLayout3.addView(text(String.format(Locale.ROOT, "%02d", Integer.valueOf(i2)), 13.0f, z2 ? -868018 : -5792634, true), new LinearLayout.LayoutParams(px(26.0f), -2));
            linearLayout3.addView(fit(text(guideChArr[i].title, 12.5f, z2 ? -923953 : -2502728, true), 8.0f), new LinearLayout.LayoutParams(0, -2, 1.0f));
            linearLayout3.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda111
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    LivePage.this.m496lambda$buildGuide$90$rustalkeranomalyLivePage(i, view);
                }
            });
            linearLayout2.addView(linearLayout3, lpTop(i == 0 ? 0 : GO_MERC));
            i = i2;
            z = true;
        }
        scrollView.addView(linearLayout2);
        linearLayout.addView(scrollView, new LinearLayout.LayoutParams(0, -1, 0.27f));
        LinearLayout linearLayout4 = new LinearLayout(this.ctx);
        linearLayout4.setOrientation(1);
        linearLayout4.setBackground(new LiveArt.PanelBg(this.ctx));
        linearLayout4.setPadding(px(22.0f), px(20.0f), px(22.0f), px(14.0f));
        ScrollView scrollView2 = new ScrollView(this.ctx);
        scrollView2.setVerticalScrollBarEnabled(false);
        LinearLayout linearLayout5 = new LinearLayout(this.ctx);
        linearLayout5.setOrientation(1);
        LinearLayout linearLayout6 = new LinearLayout(this.ctx);
        linearLayout6.setGravity(16);
        TextView text = text(String.format(Locale.ROOT, "%02d", Integer.valueOf(this.guideIdx + 1)), 26.0f, -868018, true);
        text.setPadding(0, 0, px(12.0f), 0);
        linearLayout6.addView(text);
        LinearLayout linearLayout7 = new LinearLayout(this.ctx);
        linearLayout7.setOrientation(1);
        TextView text2 = text(guideCh.title, 20.0f, -19641, true);
        text2.setLetterSpacing(0.06f);
        linearLayout7.addView(fit(text2, 12.0f), wide());
        linearLayout7.addView(text(guideCh.sub, 12.5f, -5792634, false), wide());
        linearLayout6.addView(linearLayout7, new LinearLayout.LayoutParams(0, -2, 1.0f));
        linearLayout5.addView(linearLayout6, wide());
        LinearLayout linearLayout8 = new LinearLayout(this.ctx);
        linearLayout8.setOrientation(0);
        final Bitmap bmp = LiveArt.bmp(this.ctx, guideCh.img.substring(3));
        if (bmp != null) {
            View view = new View(this.ctx) { // from class: ru.stalker.anomaly.LivePage.4
                final Paint p = new Paint(3);

                @Override // android.view.View
                protected void onMeasure(int i3, int i4) {
                    setMeasuredDimension(View.MeasureSpec.getSize(i3), Math.round((bmp.getHeight() * r2) / bmp.getWidth()));
                }

                @Override // android.view.View
                protected void onDraw(Canvas canvas) {
                    float width = getWidth();
                    float height = getHeight();
                    float px = LiveArt.px(LivePage.this.ctx, 6.0f);
                    Path path = new Path();
                    path.addRoundRect(new RectF(0.0f, 0.0f, width, height), px, px, Path.Direction.CW);
                    canvas.save();
                    canvas.clipPath(path);
                    canvas.drawBitmap(bmp, (Rect) null, new RectF(0.0f, 0.0f, width, height), this.p);
                    canvas.restore();
                    Paint paint = new Paint(1);
                    paint.setStyle(Paint.Style.STROKE);
                    paint.setStrokeWidth(LiveArt.px(LivePage.this.ctx, 1.5f));
                    paint.setColor(-1711302073);
                    canvas.drawRoundRect(new RectF(1.0f, 1.0f, width - 1.0f, height - 1.0f), px, px, paint);
                }
            };
            view.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda112
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    LivePage.this.m497lambda$buildGuide$91$rustalkeranomalyLivePage(bmp, view2);
                }
            });
            linearLayout8.addView(view, new LinearLayout.LayoutParams(0, -2, 0.46f));
        }
        LinearLayout linearLayout9 = new LinearLayout(this.ctx);
        linearLayout9.setOrientation(1);
        String[] strArr = guideCh.text;
        int length = strArr.length;
        int i3 = 0;
        while (i3 < length) {
            String str = strArr[i3];
            Bitmap bitmap = bmp;
            String[] strArr2 = strArr;
            TextView text3 = text("", 13.5f, -923953, false);
            text3.setText(guideText(str));
            text3.setLineSpacing(px(3.0f), 1.0f);
            linearLayout9.addView(text3, lpTop(linearLayout9.getChildCount() == 0 ? 0 : GO_LOOK));
            i3++;
            bmp = bitmap;
            strArr = strArr2;
        }
        Bitmap bitmap2 = bmp;
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, -2, bitmap2 != null ? 0.54f : 1.0f);
        if (bitmap2 != null) {
            layoutParams.leftMargin = px(16.0f);
        }
        linearLayout8.addView(linearLayout9, layoutParams);
        linearLayout5.addView(linearLayout8, lpTop(12));
        if (guideCh.tip != null) {
            LinearLayout linearLayout10 = new LinearLayout(this.ctx);
            linearLayout10.setGravity(16);
            linearLayout10.setPadding(px(12.0f), px(10.0f), px(12.0f), px(10.0f));
            GradientDrawable gradientDrawable2 = new GradientDrawable();
            gradientDrawable2.setColor(858820672);
            gradientDrawable2.setStroke(Math.max(1, px(1.0f)), -2004886650);
            gradientDrawable2.setCornerRadius(px(6.0f));
            linearLayout10.setBackground(gradientDrawable2);
            TextView text4 = text("✓", 16.0f, -8397946, true);
            text4.setPadding(0, 0, px(10.0f), 0);
            linearLayout10.addView(text4);
            linearLayout10.addView(text(guideCh.tip, 12.5f, -3280951, false), new LinearLayout.LayoutParams(0, -2, 1.0f));
            linearLayout5.addView(linearLayout10, lpTop(12));
        }
        int i4 = 0;
        while (i4 < guideCh.notes.length) {
            TextView text5 = text("", 11.0f, -5792634, false);
            SpannableStringBuilder spannableStringBuilder = new SpannableStringBuilder();
            int i5 = i4 + 1;
            hl(spannableStringBuilder, i5 + "  ", -868018);
            spannableStringBuilder.append((CharSequence) guideCh.notes[i4]);
            text5.setText(spannableStringBuilder);
            linearLayout5.addView(text5, lpTop(i4 == 0 ? 10 : 4));
            i4 = i5;
        }
        scrollView2.addView(linearLayout5);
        linearLayout4.addView(scrollView2, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        LinearLayout linearLayout11 = new LinearLayout(this.ctx);
        linearLayout11.setGravity(16);
        LiveArt.Plate size = new LiveArt.Plate(this.ctx, "steel", "‹  НАЗАД").size(13.0f);
        size.setEnabled(this.guideIdx > 0);
        size.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda113
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                LivePage.this.m498lambda$buildGuide$92$rustalkeranomalyLivePage(view2);
            }
        });
        linearLayout11.addView(size, lpw(0.8f, 0, px(46.0f)));
        if (guideCh.action != null) {
            LiveArt.Plate size2 = new LiveArt.Plate(this.ctx, guideCh.go == GO_RAID ? "red" : "amber", guideCh.action).size(14.0f);
            size2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda114
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    LivePage.this.m499lambda$buildGuide$93$rustalkeranomalyLivePage(guideCh, view2);
                }
            });
            linearLayout11.addView(size2, lpw(1.3f, GO_LOOK, px(46.0f)));
        } else {
            linearLayout11.addView(new View(this.ctx), lpw(1.3f, GO_LOOK, px(46.0f)));
        }
        final boolean z3 = this.guideIdx == GUIDE.length + (-1);
        LiveArt.Plate size3 = new LiveArt.Plate(this.ctx, z3 ? "amber" : "steel", z3 ? "В РАЗДЕЛ" : "ДАЛЕЕ  ›").size(13.0f);
        size3.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda115
            @Override // android.view.View.OnClickListener
            public final void onClick(View view2) {
                LivePage.this.m500lambda$buildGuide$94$rustalkeranomalyLivePage(z3, view2);
            }
        });
        linearLayout11.addView(size3, lpw(0.8f, GO_LOOK, px(46.0f)));
        linearLayout4.addView(linearLayout11, lpTop(GO_LOOK));
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(0, -1, 0.73f);
        layoutParams2.leftMargin = px(10.0f);
        linearLayout.addView(linearLayout4, layoutParams2);
        FrameLayout.LayoutParams mm = mm();
        mm.topMargin = px(52.0f);
        int px = px(12.0f);
        mm.rightMargin = px;
        mm.leftMargin = px;
        mm.bottomMargin = px(8.0f);
        screen.addView(linearLayout, mm);
        set(screen);
    }

    /* renamed from: lambda$buildGuide$90$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m496lambda$buildGuide$90$rustalkeranomalyLivePage(int i, View view) {
        if (i != this.guideIdx) {
            this.guideIdx = i;
            buildGuide();
        }
    }

    /* renamed from: lambda$buildGuide$91$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m497lambda$buildGuide$91$rustalkeranomalyLivePage(Bitmap bitmap, View view) {
        guidePicture(bitmap);
    }

    /* renamed from: lambda$buildGuide$92$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m498lambda$buildGuide$92$rustalkeranomalyLivePage(View view) {
        int i = this.guideIdx;
        if (i > 0) {
            this.guideIdx = i - 1;
            buildGuide();
        }
    }

    /* renamed from: lambda$buildGuide$93$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m499lambda$buildGuide$93$rustalkeranomalyLivePage(GuideCh guideCh, View view) {
        m535lambda$guideGo$96$rustalkeranomalyLivePage(guideCh.go);
    }

    /* renamed from: lambda$buildGuide$94$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m500lambda$buildGuide$94$rustalkeranomalyLivePage(boolean z, View view) {
        if (z) {
            back();
        } else {
            this.guideIdx++;
            buildGuide();
        }
    }

    private CharSequence guideText(String str) {
        SpannableStringBuilder spannableStringBuilder = new SpannableStringBuilder();
        String[] split = str.split("\\*\\*", -1);
        for (int i = 0; i < split.length; i++) {
            String str2 = split[i];
            Matcher matcher = Pattern.compile("\\[(\\d)\\]").matcher(str2);
            int i2 = 0;
            while (true) {
                if (!matcher.find()) {
                    break;
                }
                int length = spannableStringBuilder.length();
                spannableStringBuilder.append((CharSequence) str2, i2, matcher.start());
                if (i % 2 == 1) {
                    spannableStringBuilder.setSpan(new ForegroundColorSpan(-19641), length, spannableStringBuilder.length(), 33);
                    spannableStringBuilder.setSpan(new BoldFace(), length, spannableStringBuilder.length(), 33);
                }
                int length2 = spannableStringBuilder.length();
                spannableStringBuilder.append((CharSequence) matcher.group(1));
                spannableStringBuilder.setSpan(new SuperscriptSpan(), length2, spannableStringBuilder.length(), 33);
                spannableStringBuilder.setSpan(new RelativeSizeSpan(0.75f), length2, spannableStringBuilder.length(), 33);
                spannableStringBuilder.setSpan(new ForegroundColorSpan(-868018), length2, spannableStringBuilder.length(), 33);
                i2 = matcher.end();
            }
            int length3 = spannableStringBuilder.length();
            spannableStringBuilder.append((CharSequence) str2, i2, str2.length());
            if (i % 2 == 1) {
                spannableStringBuilder.setSpan(new ForegroundColorSpan(-19641), length3, spannableStringBuilder.length(), 33);
                spannableStringBuilder.setSpan(new BoldFace(), length3, spannableStringBuilder.length(), 33);
            }
        }
        return spannableStringBuilder;
    }

    private void guidePicture(Bitmap bitmap) {
        hideKeyboard();
        this.layer.removeAllViews();
        ImageView imageView = new ImageView(this.ctx);
        imageView.setImageBitmap(bitmap);
        imageView.setScaleType(ImageView.ScaleType.FIT_CENTER);
        this.layer.addView(imageView, new FrameLayout.LayoutParams(-1, -1));
        this.layer.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda144
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                LivePage.this.m536lambda$guidePicture$95$rustalkeranomalyLivePage(view);
            }
        });
        this.layer.setVisibility(0);
        this.layer.setAlpha(0.0f);
        this.layer.animate().alpha(1.0f).setDuration(150L).start();
    }

    /* renamed from: lambda$guidePicture$95$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m536lambda$guidePicture$95$rustalkeranomalyLivePage(View view) {
        closeLayer();
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* renamed from: guideGo, reason: merged with bridge method [inline-methods] */
    public void m535lambda$guideGo$96$rustalkeranomalyLivePage(final int i) {
        if (this.data == null) {
            show("Загружаю раздел…", true);
            load(new Runnable() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda60
                @Override // java.lang.Runnable
                public final void run() {
                    LivePage.this.m535lambda$guideGo$96$rustalkeranomalyLivePage(i);
                }
            });
        }
        switch (i) {
            case 1:
                modeDialog();
                break;
            case 2:
                go(new LivePage$$ExternalSyntheticLambda61(this));
                break;
            case 3:
                go(new LivePage$$ExternalSyntheticLambda6(this));
                break;
            case 4:
                go(new LivePage$$ExternalSyntheticLambda62(this));
                break;
            case GO_MERC /* 5 */:
                openMerc();
                break;
            case GO_RAID /* 6 */:
                go(new LivePage$$ExternalSyntheticLambda12(this));
                break;
            case GO_ARSENAL /* 7 */:
                go(new LivePage$$ExternalSyntheticLambda63(this));
                break;
            case GO_LOOK /* 8 */:
                go(new LivePage$$ExternalSyntheticLambda52(this));
                break;
            case GO_MARKET /* 9 */:
                openMarket(0);
                break;
        }
    }

    private static int len(JSONArray jSONArray) {
        if (jSONArray == null) {
            return 0;
        }
        return jSONArray.length();
    }

    private static String gameName(String str) {
        str.hashCode();
        switch (str) {
            case "anomaly":
                return "Anomaly";
            case "cs":
                return "«Чистое небо»";
            case "ns":
                return "«Народная солянка»";
            case "ts":
                return "True Stalker";
            case "cop":
                return "«Зов Припяти»";
            case "soc":
                return "«Тень Чернобыля»";
            default:
                return "другая игра";
        }
    }

    private void openMarket(int i) {
        this.lootTab = i;
        go(new Runnable() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda104
            @Override // java.lang.Runnable
            public final void run() {
                LivePage.this.buildMarket();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void buildMarket() {
        if (this.lootData == null || this.marketData == null) {
            FrameLayout screen = screen("bg_market", "БАРАХОЛКА", "trade");
            TextView text = text("Раскладываю товар…", 16.0f, -5792634, true);
            text.setGravity(17);
            screen.addView(text, mm());
            set(screen);
            fetchLoot(new LivePage$$ExternalSyntheticLambda36(this));
            return;
        }
        renderMarket();
        fetchLoot(new LivePage$$ExternalSyntheticLambda36(this));
    }

    private void fetchLoot(final Runnable runnable) {
        final int i = this.seq;
        final String str = "live?me=" + SocialApi.id(this.ctx) + "&g=anomaly";
        this.io.execute(new Runnable() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda75
            @Override // java.lang.Runnable
            public final void run() {
                LivePage.this.m531lambda$fetchLoot$98$rustalkeranomalyLivePage(str, i, runnable);
            }
        });
    }

    /* renamed from: lambda$fetchLoot$98$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m531lambda$fetchLoot$98$rustalkeranomalyLivePage(String str, final int i, final Runnable runnable) {
        ShopApi.Reply reply;
        ShopApi.Reply reply2 = null;
        try {
            reply = SocialApi.get(str + "&loot=1");
            try {
                reply2 = SocialApi.get(str + "&market=1");
            } catch (Exception unused) {
            }
        } catch (Exception unused2) {
            reply = null;
        }
        final ShopApi.Reply reply3 = reply2;
        final ShopApi.Reply reply4 = reply;
        this.ui.post(new Runnable() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda108
            @Override // java.lang.Runnable
            public final void run() {
                LivePage.this.m530lambda$fetchLoot$97$rustalkeranomalyLivePage(reply4, reply3, i, runnable);
            }
        });
    }

    /* renamed from: lambda$fetchLoot$97$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m530lambda$fetchLoot$97$rustalkeranomalyLivePage(ShopApi.Reply reply, ShopApi.Reply reply2, int i, Runnable runnable) {
        String str;
        if (reply != null && reply.ok() && reply2 != null && reply2.ok()) {
            this.lootData = reply.body;
            this.marketData = reply2.body;
            if (i == this.seq) {
                runnable.run();
                return;
            }
            return;
        }
        if (i == this.seq && this.lootData == null) {
            if (reply == null || reply2 == null) {
                str = "Нет связи с сервером";
            } else {
                if (reply.ok()) {
                    reply = reply2;
                }
                str = SocialApi.error(reply);
            }
            error(str);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void renderMarket() {
        int i;
        FrameLayout frameLayout;
        int i2;
        ScrollView scrollView;
        String str;
        String str2;
        FrameLayout screen = screen(this.lootTab == 0 ? "bg_market" : "bg_stash", "БАРАХОЛКА", "trade");
        int i3 = this.ctx.getResources().getDisplayMetrics().widthPixels;
        JSONArray optJSONArray = this.marketData.optJSONArray("lots");
        JSONArray optJSONArray2 = this.lootData.optJSONArray("bag");
        JSONArray optJSONArray3 = this.lootData.optJSONArray("stash");
        JSONArray optJSONArray4 = this.lootData.optJSONArray("lots");
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(0);
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        int i4 = 1;
        linearLayout2.setOrientation(1);
        LinearLayout linearLayout3 = new LinearLayout(this.ctx);
        String[][] strArr = {new String[]{"ПРИЛАВОК", "trade"}, new String[]{"СКЛАД", "bag"}, new String[]{"МОИ ЛОТЫ", "hand"}};
        int[] iArr = {len(optJSONArray), len(optJSONArray2) + len(optJSONArray3), len(optJSONArray4)};
        final int i5 = 0;
        while (true) {
            i = i4;
            if (i5 >= 3) {
                break;
            }
            String[][] strArr2 = strArr;
            int[] iArr2 = iArr;
            LiveArt.Plate size = new LiveArt.Plate(this.ctx, this.lootTab == i5 ? "amber" : "steel", strArr2[i5][0]).icon(strArr2[i5][i]).size(14.0f);
            size.badge = iArr2[i5];
            size.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda53
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    LivePage.this.m594lambda$renderMarket$99$rustalkeranomalyLivePage(i5, view);
                }
            });
            linearLayout3.addView(size, lpw(1.0f, i5 == 0 ? 0 : GO_RAID, px(46.0f)));
            i5++;
            i4 = i;
            strArr = strArr2;
            iArr = iArr2;
        }
        linearLayout2.addView(linearLayout3, wide());
        ArrayList arrayList = new ArrayList();
        int i6 = this.lootTab;
        if (i6 == 0) {
            for (int i7 = 0; i7 < len(optJSONArray); i7++) {
                arrayList.add(optJSONArray.optJSONObject(i7));
            }
        } else if (i6 == i) {
            for (int i8 = 0; i8 < len(optJSONArray2); i8++) {
                arrayList.add(optJSONArray2.optJSONObject(i8));
            }
            for (int i9 = 0; i9 < len(optJSONArray3); i9++) {
                arrayList.add(optJSONArray3.optJSONObject(i9));
            }
        } else {
            for (int i10 = 0; i10 < len(optJSONArray4); i10++) {
                arrayList.add(optJSONArray4.optJSONObject(i10));
            }
        }
        ScrollView scrollView2 = new ScrollView(this.ctx);
        scrollView2.setVerticalScrollBarEnabled(false);
        LinearLayout linearLayout4 = new LinearLayout(this.ctx);
        linearLayout4.setOrientation(1);
        int i11 = (int) (i3 * 0.6f);
        if (arrayList.isEmpty()) {
            int i12 = this.lootTab;
            if (i12 == 0) {
                str2 = "Прилавок пока пуст — рейдеры ещё не выставили добычу. Отправь своего клона в рейд и стань первым продавцом: хорошее здесь разбирают быстро.";
            } else if (i12 == 1) {
                str2 = "Склад пуст. Каждый рейд приносит добычу: клон уходит с вещью в рюкзаке, а за встречи и победы набирает ещё — от аптечек до экзоскелета.";
            } else {
                str2 = "Ты ничего не продаёшь. Выставить вещь на прилавок — на вкладке «Склад».";
            }
            TextView text = text(str2, 14.0f, -923953, false);
            text.setPadding(px(4.0f), px(14.0f), px(4.0f), 0);
            linearLayout4.addView(text, wide());
        }
        int px = ((i11 - (px(8.0f) * 3)) - px(4.0f)) / 4;
        int i13 = (int) (px * 0.92f);
        int i14 = 0;
        LinearLayout linearLayout5 = null;
        while (i14 < arrayList.size()) {
            int i15 = i14 % 4;
            if (i15 == 0) {
                linearLayout5 = new LinearLayout(this.ctx);
                linearLayout4.addView(linearLayout5, lpTop(GO_LOOK));
            }
            final JSONObject jSONObject = (JSONObject) arrayList.get(i14);
            int i16 = this.lootTab;
            int i17 = -868018;
            ArrayList arrayList2 = arrayList;
            if (i16 == 0) {
                frameLayout = screen;
                i2 = i11;
                scrollView = scrollView2;
                str = ShopPage.fmt(jSONObject.optInt("lot")) + " · −" + Math.round((1.0d - lootRule("lotShare", 0.8d)) * 100.0d) + " %";
            } else {
                frameLayout = screen;
                i2 = i11;
                scrollView = scrollView2;
                if (i16 == 2) {
                    str = "ЛОТ · " + ShopPage.fmt(jSONObject.optInt("lot"));
                } else if (jSONObject.optBoolean("bag")) {
                    str = "В РЮКЗАКЕ";
                    i17 = -42424;
                } else if ("anomaly".equals(jSONObject.optString("game"))) {
                    str = "НА СКЛАДЕ";
                    i17 = -7351158;
                } else {
                    str = gameName(jSONObject.optString("game")).replace("«", "").replace("»", "");
                    i17 = -5792634;
                }
            }
            View lootCard = lootCard(jSONObject, str, i17);
            lootCard.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda54
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    LivePage.this.m593lambda$renderMarket$100$rustalkeranomalyLivePage(jSONObject, view);
                }
            });
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(px, i13);
            if (i15 != 0) {
                layoutParams.leftMargin = px(8.0f);
            }
            linearLayout5.addView(lootCard, layoutParams);
            i14++;
            arrayList = arrayList2;
            screen = frameLayout;
            i11 = i2;
            scrollView2 = scrollView;
        }
        FrameLayout frameLayout2 = screen;
        int i18 = i11;
        ScrollView scrollView3 = scrollView2;
        scrollView3.addView(linearLayout4);
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, 0, 1.0f);
        layoutParams2.topMargin = px(6.0f);
        linearLayout2.addView(scrollView3, layoutParams2);
        linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(i18, -1));
        ScrollView scrollView4 = new ScrollView(this.ctx);
        scrollView4.setVerticalScrollBarEnabled(false);
        scrollView4.setFillViewport(true);
        View lootInfo = lootInfo();
        scrollView4.setBackground(lootInfo.getBackground());
        lootInfo.setBackground(null);
        scrollView4.addView(lootInfo);
        linearLayout.addView(scrollView4, lpw(1.0f, 10));
        FrameLayout.LayoutParams mm = mm();
        mm.topMargin = px(52.0f);
        int px2 = px(12.0f);
        mm.rightMargin = px2;
        mm.leftMargin = px2;
        mm.bottomMargin = px(8.0f);
        frameLayout2.addView(linearLayout, mm);
        set(frameLayout2);
    }

    /* renamed from: lambda$renderMarket$99$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m594lambda$renderMarket$99$rustalkeranomalyLivePage(int i, View view) {
        this.lootTab = i;
        renderMarket();
    }

    /* renamed from: lambda$renderMarket$100$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m593lambda$renderMarket$100$rustalkeranomalyLivePage(JSONObject jSONObject, View view) {
        lootTap(jSONObject);
    }

    private double lootRule(String str, double d) {
        JSONObject jSONObject = this.lootData;
        JSONObject optJSONObject = jSONObject == null ? null : jSONObject.optJSONObject("rules");
        return optJSONObject == null ? d : optJSONObject.optDouble(str, d);
    }

    private View lootInfo() {
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        linearLayout.setBackground(new LiveArt.PanelBg(this.ctx));
        linearLayout.setPadding(px(18.0f), px(14.0f), px(18.0f), px(14.0f));
        ImageView imageView = new ImageView(this.ctx);
        imageView.setScaleType(ImageView.ScaleType.FIT_CENTER);
        Context context = this.ctx;
        int i = this.lootTab;
        imageView.setImageBitmap(LiveArt.bmp(context, i == 0 ? "it_market" : i == 1 ? "it_loot" : "it_loot2"));
        linearLayout.addView(imageView, new LinearLayout.LayoutParams(-1, px(104.0f)));
        int round = (int) Math.round(lootRule("sellerShare", 0.2d) * 100.0d);
        int round2 = (int) Math.round((1.0d - lootRule("lotShare", 0.8d)) * 100.0d);
        int i2 = this.lootTab;
        boolean z = false;
        if (i2 == 0) {
            linearLayout.addView(fit(text("БАРАХОЛКА ЗОНЫ", 17.0f, -19641, true), 11.0f), wide());
            linearLayout.addView(para("Добыча рейдеров — на **" + round2 + " %** дешевле, чем в магазине. Купленное приходит в игру сразу, как покупка."));
            linearLayout.addView(para("Сделок за сутки: **" + this.marketData.optInt("soldDay") + "**. Каждый день новый товар — что вынесли рейдеры, то и на прилавке."));
            if (!this.marketData.optBoolean("canBuy")) {
                TextView text = text("Покупки на барахолке открываются после первого пополнения жетонов.", 12.5f, -42424, true);
                text.setPadding(0, px(8.0f), 0, 0);
                linearLayout.addView(text, wide());
            }
            return linearLayout;
        }
        if (i2 == 1) {
            JSONObject optJSONObject = this.lootData.optJSONObject("raid");
            if (optJSONObject != null && optJSONObject.optBoolean("on")) {
                z = true;
            }
            linearLayout.addView(fit(text(z ? "РЕЙД ИДЁТ" : "РЮКЗАК РЕЙДЕРА", 17.0f, z ? -42424 : -19641, true), 11.0f), wide());
            if (z) {
                int optInt = optJSONObject.optInt("points");
                int optInt2 = optJSONObject.optInt("rolls");
                int optInt3 = optJSONObject.optInt("rollMax", 3);
                int max = Math.max(1, optJSONObject.optInt("perRoll", 2));
                linearLayout.addView(para("Очков: **" + optInt + "** · добыча **" + optInt2 + " из " + optInt3 + "** сверх первой вещи"));
                linearLayout.addView(bar(optInt2 >= optInt3 ? 1.0f : (optInt % max) / max), lpTopH(GO_RAID, GO_LOOK));
                linearLayout.addView(para("Встретил игрок — **+1**, твой клон убил — **+2**. Каждые " + max + " очка — ещё вещь. Убьют клона — победитель может забрать одну добытую вещь (первую — никогда)."));
            } else {
                linearLayout.addView(para("Отправь клона в рейд: он уходит с вещью в рюкзаке и за 3 часа может принести ещё до " + ((int) lootRule("rollMax", 3.0d)) + " — от аптечек до экзоскелета. Чем больше встреч и побед — тем больше добычи."));
                if (!peace()) {
                    LiveArt.Plate size = new LiveArt.Plate(this.ctx, "red", "В РЕЙД").icon("skull").size(16.0f);
                    size.sub = "за добычей";
                    size.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda143
                        @Override // android.view.View.OnClickListener
                        public final void onClick(View view) {
                            LivePage.this.m549lambda$lootInfo$101$rustalkeranomalyLivePage(view);
                        }
                    });
                    linearLayout.addView(size, lpTopH(GO_LOOK, 58));
                }
            }
            JSONObject optJSONObject2 = this.lootData.optJSONObject("soldWeek");
            if (optJSONObject2 != null && optJSONObject2.optInt("n") > 0) {
                linearLayout.addView(para("Продано за неделю: **" + optJSONObject2.optInt("n") + "** · тебе **+" + ShopPage.fmt(optJSONObject2.optInt("s")) + "**"));
            }
            linearLayout.addView(para("Вещь со склада можно **забрать в игру**, **выставить на барахолку** или **сдать скупщику**. Склад хранит " + ((int) lootRule("stashDays", 14.0d)) + " дней."));
            return linearLayout;
        }
        linearLayout.addView(fit(text("МОИ ЛОТЫ", 17.0f, -19641, true), 11.0f), wide());
        linearLayout.addView(para("На прилавке **" + len(this.lootData.optJSONArray("lots")) + " из " + ((int) lootRule("lotMax", 5.0d)) + "**. Лот висит " + ((int) lootRule("lotDays", 3.0d)) + " дня; не купят — вернётся на склад."));
        StringBuilder sb = new StringBuilder("Цена — на **");
        sb.append(round2);
        sb.append(" %** ниже магазинной, одна для всех. Продалось — **");
        sb.append(round);
        sb.append(" %** цены тебе на счёт.");
        linearLayout.addView(para(sb.toString()));
        return linearLayout;
    }

    /* renamed from: lambda$lootInfo$101$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m549lambda$lootInfo$101$rustalkeranomalyLivePage(View view) {
        raidDialog();
    }

    private TextView para(String str) {
        TextView text = text("", 12.5f, -923953, false);
        text.setText(guideText(str));
        text.setPadding(0, px(6.0f), 0, 0);
        return text;
    }

    private View lootCard(final JSONObject jSONObject, final String str, final int i) {
        final Bitmap icon = this.host.icon(jSONObject.optString("s"));
        final int max = Math.max(0, Math.min(2, jSONObject.optInt("tier")));
        final int i2 = TIER_COLOR[max];
        View view = new View(this.ctx) { // from class: ru.stalker.anomaly.LivePage.5
            final Paint p = new Paint(3);
            final TextPaint tp = new TextPaint(1);

            @Override // android.view.View
            protected void onDraw(Canvas canvas) {
                Canvas canvas2;
                float f;
                float width = getWidth();
                float height = getHeight();
                float px = LiveArt.px(LivePage.this.ctx, 1.0f);
                if (max > 0) {
                    Paint paint = new Paint(1);
                    paint.setColor(i2);
                    paint.setAlpha(max == 2 ? 200 : 120);
                    paint.setMaskFilter(new BlurMaskFilter((max == 2 ? 10 : LivePage.GO_RAID) * px, BlurMaskFilter.Blur.NORMAL));
                    float f2 = 3.0f * px;
                    float f3 = px * 8.0f;
                    canvas2 = canvas;
                    canvas2.drawRoundRect(f2, f2, width - f2, height - f2, f3, f3, paint);
                } else {
                    canvas2 = canvas;
                }
                LiveArt.PanelBg panelBg = new LiveArt.PanelBg(LivePage.this.ctx);
                panelBg.setBounds(0, 0, (int) width, (int) height);
                panelBg.draw(canvas2);
                float min = Math.min(width, height) * 0.17f;
                this.tp.setTypeface(SocialArt.COND);
                this.tp.setTextAlign(Paint.Align.LEFT);
                this.tp.setColor(i2);
                this.tp.setTextSize(Math.min(width, height) * 0.075f);
                float f4 = 0.75f * min;
                canvas2.drawText(LivePage.TIER_NAME[max], f4, this.tp.getTextSize() + f4, this.tp);
                float f5 = min * 0.8f;
                RectF rectF = new RectF(f5, f4 + (this.tp.getTextSize() * 1.1f), width - f5, 0.56f * height);
                String str2 = null;
                if (icon != null) {
                    float min2 = Math.min(rectF.width() / icon.getWidth(), rectF.height() / icon.getHeight());
                    float width2 = (icon.getWidth() * min2) / 2.0f;
                    float height2 = (icon.getHeight() * min2) / 2.0f;
                    f = 2.0f;
                    canvas2.drawBitmap(icon, (Rect) null, new RectF(rectF.centerX() - width2, rectF.centerY() - height2, rectF.centerX() + width2, rectF.centerY() + height2), this.p);
                } else {
                    f = 2.0f;
                    Bitmap bmp = LiveArt.bmp(LivePage.this.ctx, "ic_bag");
                    if (bmp != null) {
                        float height3 = rectF.height() * 0.8f;
                        this.p.setAlpha(110);
                        float f6 = height3 / 2.0f;
                        canvas2.drawBitmap(bmp, (Rect) null, new RectF(rectF.centerX() - f6, rectF.centerY() - f6, rectF.centerX() + f6, rectF.centerY() + f6), this.p);
                        this.p.setAlpha(255);
                    }
                }
                this.tp.setTextAlign(Paint.Align.CENTER);
                this.tp.setColor(-923953);
                String optString = jSONObject.optString("n");
                this.tp.setTextSize(Math.min(width * 0.088f, 0.088f * height));
                float f7 = width - (min * f);
                if (this.tp.measureText(optString) > f7) {
                    int lastIndexOf = optString.lastIndexOf(32, (optString.length() / 2) + 4);
                    if (lastIndexOf <= 0) {
                        lastIndexOf = optString.indexOf(32);
                    }
                    if (lastIndexOf > 0) {
                        String substring = optString.substring(0, lastIndexOf);
                        str2 = optString.substring(lastIndexOf + 1);
                        optString = substring;
                    }
                }
                String[] strArr = {optString, str2};
                for (int i3 = 0; i3 < 2; i3++) {
                    String str3 = strArr[i3];
                    if (str3 != null) {
                        while (this.tp.measureText(str3) > f7 && this.tp.getTextSize() > 7.0f) {
                            TextPaint textPaint = this.tp;
                            textPaint.setTextSize(textPaint.getTextSize() * 0.93f);
                        }
                    }
                }
                TextPaint textPaint2 = new TextPaint(this.tp);
                textPaint2.setColor(i);
                textPaint2.setTextSize(Math.min(width * 0.09f, 0.09f * height));
                while (textPaint2.measureText(str) > f7 && textPaint2.getTextSize() > 7.0f) {
                    textPaint2.setTextSize(textPaint2.getTextSize() * 0.93f);
                }
                float f8 = height - (min * 1.05f);
                float textSize = this.tp.getTextSize() * 1.08f;
                float textSize2 = f8 - (textPaint2.getTextSize() * 1.25f);
                if (str2 != null) {
                    float f9 = width / f;
                    canvas2.drawText(optString, f9, textSize2 - textSize, this.tp);
                    canvas2.drawText(str2, f9, textSize2, this.tp);
                } else {
                    canvas2.drawText(optString, width / f, textSize2, this.tp);
                }
                canvas2.drawText(str, width / f, f8, textPaint2);
            }
        };
        view.setClickable(true);
        return view;
    }

    private void lootTap(final JSONObject jSONObject) {
        String str;
        final String optString = jSONObject.optString("n");
        int max = Math.max(0, Math.min(2, jSONObject.optInt("tier")));
        final long optLong = jSONObject.optLong("id");
        if (this.lootTab == 0) {
            if (!this.marketData.optBoolean("canBuy")) {
                show("Барахолка открывается после первого пополнения жетонов", false);
                return;
            }
            JSONObject optJSONObject = jSONObject.optJSONObject("seller");
            int optInt = jSONObject.optInt("lot");
            buy("КУПИТЬ НА БАРАХОЛКЕ", optString + " — " + TIER_NAME[max].toLowerCase() + " вещь. В магазине " + ShopPage.fmt(jSONObject.optInt("shop")) + ", здесь " + ShopPage.fmt(optInt) + ". Продаёт " + (optJSONObject == null ? "сталкер" : optJSONObject.optString("nick")) + ". Вещь сразу придёт в игру, как покупка из магазина.", optInt, body("action", "market_buy", "item", Long.valueOf(optLong)), optString + " — твоя, ищи в игре");
            return;
        }
        String str2 = "";
        String optString2 = jSONObject.optString("from", "");
        if ("null".equals(optString2)) {
            optString2 = "";
        }
        String lowerCase = TIER_NAME[max].toLowerCase();
        String fmt = ShopPage.fmt(jSONObject.optInt("base"));
        if ("trophy".equals(jSONObject.optString("source"))) {
            if (!optString2.isEmpty()) {
                str2 = " у " + optString2;
            }
            str = " · трофей" + str2;
        } else {
            str = " · добыча рейда";
        }
        LinearLayout dialog = dialog(optString, lowerCase + " · в магазине " + fmt + str);
        if (jSONObject.optBoolean("bag")) {
            dialog.addView(para("Вещь в **рюкзаке идущего рейда**. Убьют клона — победитель может забрать одну добытую вещь; первую вещь рейда не отнять. Рейд закончится — вещь ляжет на склад."));
            LiveArt.Plate size = new LiveArt.Plate(this.ctx, "steel", "ПОНЯТНО").size(15.0f);
            size.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda116
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    LivePage.this.m550lambda$lootTap$102$rustalkeranomalyLivePage(view);
                }
            });
            dialog.addView(size, lpTopH(12, 56));
            return;
        }
        if ("lot".equals(jSONObject.optString("state"))) {
            dialog.addView(para("На прилавке за **" + ShopPage.fmt(jSONObject.optInt("lot")) + "** — тебе при продаже **+" + ShopPage.fmt(jSONObject.optInt("sell")) + "**."));
            LiveArt.Plate size2 = new LiveArt.Plate(this.ctx, "steel", "СНЯТЬ С ПРИЛАВКА").size(15.0f);
            size2.sub = "вернётся на склад";
            size2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda117
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    LivePage.this.m551lambda$lootTap$103$rustalkeranomalyLivePage(optLong, view);
                }
            });
            dialog.addView(size2, lpTopH(12, 58));
            return;
        }
        if ("anomaly".equals(jSONObject.optString("game"))) {
            LiveArt.Plate size3 = new LiveArt.Plate(this.ctx, "amber", "ЗАБРАТЬ В ИГРУ").icon("bag").size(16.0f);
            size3.sub = "бесплатно, как покупка";
            size3.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda118
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    LivePage.this.m552lambda$lootTap$104$rustalkeranomalyLivePage(optLong, optString, view);
                }
            });
            dialog.addView(size3, lpTopH(10, 58));
            LiveArt.Plate size4 = new LiveArt.Plate(this.ctx, "amber", "НА БАРАХОЛКУ").icon("trade").size(16.0f);
            size4.sub = "за " + ShopPage.fmt(jSONObject.optInt("lot")) + " · тебе +" + ShopPage.fmt(jSONObject.optInt("sell"));
            size4.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda119
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    LivePage.this.m553lambda$lootTap$105$rustalkeranomalyLivePage(optLong, view);
                }
            });
            dialog.addView(size4, lpTopH(GO_RAID, 58));
        } else {
            dialog.addView(para("Вещь из игры " + gameName(jSONObject.optString("game")) + " — забрать её в игру или выставить на барахолку можно только там."));
        }
        LiveArt.Plate size5 = new LiveArt.Plate(this.ctx, "steel", "СКУПЩИКУ").size(15.0f);
        size5.sub = "сразу +" + ShopPage.fmt(jSONObject.optInt("scrap"));
        size5.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda120
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                LivePage.this.m554lambda$lootTap$106$rustalkeranomalyLivePage(optLong, jSONObject, view);
            }
        });
        dialog.addView(size5, lpTopH(GO_RAID, 54));
        long optLong2 = jSONObject.optLong("until") - System.currentTimeMillis();
        if (optLong2 > 0) {
            TextView text = text("На складе ещё " + Math.max(1L, (optLong2 + 86399999) / 86400000) + " дн. — потом вещь сама уйдёт скупщику.", 11.5f, -5792634, false);
            text.setPadding(0, px(8.0f), 0, 0);
            dialog.addView(text, wide());
        }
    }

    /* renamed from: lambda$lootTap$102$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m550lambda$lootTap$102$rustalkeranomalyLivePage(View view) {
        closeLayer();
    }

    /* renamed from: lambda$lootTap$103$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m551lambda$lootTap$103$rustalkeranomalyLivePage(long j, View view) {
        lootAct("loot_unlist", j, "Вещь вернулась на склад");
    }

    /* renamed from: lambda$lootTap$104$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m552lambda$lootTap$104$rustalkeranomalyLivePage(long j, String str, View view) {
        lootAct("loot_take", j, str + " — ищи в игре");
    }

    /* renamed from: lambda$lootTap$105$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m553lambda$lootTap$105$rustalkeranomalyLivePage(long j, View view) {
        lootAct("loot_list", j, "Выставлено на " + ((int) lootRule("lotDays", 3.0d)) + " дня");
    }

    /* renamed from: lambda$lootTap$106$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m554lambda$lootTap$106$rustalkeranomalyLivePage(long j, JSONObject jSONObject, View view) {
        lootAct("loot_scrap", j, "Скупщик заплатил +" + ShopPage.fmt(jSONObject.optInt("scrap")));
    }

    private void lootAct(String str, long j, final String str2) {
        if (this.busy) {
            show("Подожди — предыдущий запрос ещё идёт", false);
        } else {
            call(true, "live", body("action", str, "item", Long.valueOf(j)), new Done() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda128
                @Override // ru.stalker.anomaly.LivePage.Done
                public final void run(ShopApi.Reply reply) {
                    LivePage.this.m548lambda$lootAct$108$rustalkeranomalyLivePage(str2, reply);
                }
            });
        }
    }

    /* renamed from: lambda$lootAct$108$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m548lambda$lootAct$108$rustalkeranomalyLivePage(String str, ShopApi.Reply reply) {
        if (reply == null) {
            show("Нет связи с сервером", false);
            return;
        }
        if (!reply.ok()) {
            show(SocialApi.error(reply), false);
            return;
        }
        if (reply.body.has("balance")) {
            long optLong = reply.body.optLong("balance");
            this.balance = optLong;
            TextView textView = this.balanceView;
            if (textView != null) {
                textView.setText(ShopPage.fmt(optLong));
            }
        }
        closeLayer();
        show(str, true);
        fetchLoot(new LivePage$$ExternalSyntheticLambda36(this));
        load(new Runnable() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda148
            @Override // java.lang.Runnable
            public final void run() {
                LivePage.lambda$lootAct$107();
            }
        });
    }

    private View marketPlate() {
        String str;
        String str2;
        StringBuilder sb;
        LiveArt.Plate size = new LiveArt.Plate(this.ctx, "amber", "БАРАХОЛКА").icon("trade").size(18.0f);
        JSONObject optJSONObject = this.data.optJSONObject("loot");
        int optInt = optJSONObject == null ? 0 : optJSONObject.optInt("bag");
        int optInt2 = optJSONObject == null ? 0 : optJSONObject.optInt("stash");
        int optInt3 = optJSONObject == null ? 0 : optJSONObject.optInt("lots");
        int optInt4 = optJSONObject == null ? 0 : optJSONObject.optInt("market");
        int optInt5 = optJSONObject == null ? 0 : optJSONObject.optInt("rare");
        size.badge = optInt2;
        size.pulse = optInt2 > 0 || optInt5 > 0;
        if (optInt > 0) {
            sb = new StringBuilder("в рюкзаке рейда: ");
            sb.append(optInt);
        } else {
            if (optInt2 <= 0) {
                if (optInt3 > 0) {
                    str = "твоих лотов: " + optInt3;
                } else if (optInt4 > 0) {
                    if (optInt5 > 0) {
                        str2 = " · редких " + optInt5;
                    } else {
                        str2 = "";
                    }
                    str = "на прилавке: " + optInt4 + str2;
                } else {
                    str = "добыча рейдов";
                }
                size.sub = str;
                final int i = (optInt2 <= 0 || optInt > 0) ? 1 : 0;
                size.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda74
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        LivePage.this.m555lambda$marketPlate$109$rustalkeranomalyLivePage(i, view);
                    }
                });
                return size;
            }
            sb = new StringBuilder("на складе: ");
            sb.append(optInt2);
            sb.append(" · продай или забери");
        }
        str = sb.toString();
        size.sub = str;
        if (optInt2 <= 0) {
        }
        size.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda74
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                LivePage.this.m555lambda$marketPlate$109$rustalkeranomalyLivePage(i, view);
            }
        });
        return size;
    }

    /* renamed from: lambda$marketPlate$109$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m555lambda$marketPlate$109$rustalkeranomalyLivePage(int i, View view) {
        openMarket(i);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void buildRaidTop() {
        int i;
        if (this.data == null) {
            loading();
            load(new LivePage$$ExternalSyntheticLambda12(this));
            return;
        }
        FrameLayout screen = screen("bg_kill", "ТОП РЕЙДЕРОВ", "skull");
        JSONObject optJSONObject = this.data.optJSONObject("raidFund");
        if (optJSONObject == null) {
            set(screen);
            raidDialog();
            return;
        }
        JSONObject optJSONObject2 = this.data.optJSONObject("me");
        long optLong = optJSONObject2 == null ? 0L : optJSONObject2.optLong("raidUntil", 0L);
        boolean z = optLong > System.currentTimeMillis();
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(0);
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(1);
        linearLayout2.setBackground(new LiveArt.PanelBg(this.ctx));
        linearLayout2.setPadding(px(20.0f), px(20.0f), px(20.0f), px(14.0f));
        linearLayout2.addView(label("РЕЙДОВЫЙ ФОНД НЕДЕЛИ", 12.0f, -19641), wide());
        LinearLayout linearLayout3 = new LinearLayout(this.ctx);
        linearLayout3.setGravity(16);
        linearLayout3.addView(icon("coin"), new LinearLayout.LayoutParams(px(30.0f), px(30.0f)));
        TextView text = text(" " + ShopPage.fmt(optJSONObject.optInt("pool")), 34.0f, -868018, true);
        text.setShadowLayer((float) px(6.0f), 0.0f, 0.0f, -1997367218);
        boolean z2 = z;
        linearLayout3.addView(fit(text, 18.0f), new LinearLayout.LayoutParams(0, -2, 1.0f));
        linearLayout2.addView(linearLayout3, lpTop(4));
        long max = Math.max(0L, optJSONObject.optLong("ends") - System.currentTimeMillis());
        long j = max / 86400000;
        long j2 = (max / 3600000) % 24;
        long j3 = (max / 60000) % 60;
        long j4 = optLong;
        linearLayout2.addView(fit(text("раздача через " + (j > 0 ? j + " д " : "") + j2 + " ч " + (j == 0 ? j3 + " мин" : ""), 13.0f, -923953, true), 9.0f), wide());
        int optInt = optJSONObject.optInt("myPlace");
        int optInt2 = optJSONObject.optInt("mine");
        TextView text2 = text("", 13.0f, -923953, false);
        SpannableStringBuilder spannableStringBuilder = new SpannableStringBuilder();
        if (optInt > 0) {
            spannableStringBuilder.append((CharSequence) "Твоё место: ");
            hl(spannableStringBuilder, "#" + optInt, -19641);
            spannableStringBuilder.append((CharSequence) (" · очков " + optInt2 + " · доля ≈ "));
            hl(spannableStringBuilder, ShopPage.fmt((long) optJSONObject.optInt("share")), -868018);
        } else {
            spannableStringBuilder.append((CharSequence) "Тебя ещё нет в таблице — один удачный рейд, и ты в доле.");
        }
        text2.setText(spannableStringBuilder);
        linearLayout2.addView(text2, lpTop(10));
        View view = new View(this.ctx);
        view.setBackgroundColor(872389191);
        linearLayout2.addView(view, lpTopH(10, 1));
        String[] strArr = {"Клон в рейде убил игрока — **3 очка**", "Ты отбился от чужого рейдера — **1 очко**", "**" + Math.round(optJSONObject.optDouble("poolShare", 0.3d) * 100.0d) + " %** цены каждого рейда — в фонд", "В понедельник фонд делится **по очкам**"};
        for (int i2 = 0; i2 < 4; i2++) {
            String str = strArr[i2];
            TextView text3 = text("", 12.0f, -2502728, false);
            SpannableStringBuilder spannableStringBuilder2 = new SpannableStringBuilder("•  ");
            spannableStringBuilder2.append(guideText(str));
            text3.setText(spannableStringBuilder2);
            linearLayout2.addView(text3, lpTop(4));
        }
        linearLayout2.addView(new View(this.ctx), new LinearLayout.LayoutParams(1, 0, 1.0f));
        LiveArt.Plate size = new LiveArt.Plate(this.ctx, "red", z2 ? "ПРОДЛИТЬ РЕЙД" : "В РЕЙД").icon("skull").size(18.0f);
        if (z2) {
            long currentTimeMillis = (j4 - System.currentTimeMillis()) / 60000;
            size.sub = "идёт · ещё " + (currentTimeMillis / 60) + " ч " + (currentTimeMillis % 60) + " мин";
        } else {
            priced(size, "raid");
        }
        size.pulse = !z2;
        if (peace()) {
            peaceLock(size);
        } else {
            size.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda13
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    LivePage.this.m508lambda$buildRaidTop$110$rustalkeranomalyLivePage(view2);
                }
            });
        }
        linearLayout2.addView(size, lpTopH(GO_LOOK, 60));
        linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(0, -1, 0.36f));
        LinearLayout linearLayout4 = new LinearLayout(this.ctx);
        linearLayout4.setOrientation(1);
        linearLayout4.setBackground(new LiveArt.PanelBg(this.ctx));
        linearLayout4.setPadding(px(18.0f), px(20.0f), px(18.0f), px(14.0f));
        JSONArray optJSONArray = optJSONObject.optJSONArray("top");
        if (optJSONArray == null || optJSONArray.length() == 0) {
            TextView text4 = text("НЕДЕЛЯ ТОЛЬКО НАЧАЛАСЬ", 20.0f, -19641, true);
            text4.setGravity(17);
            linearLayout4.addView(text4, lpTop(30));
            TextView text5 = text("Первый рейдер с победой заберёт " + (optJSONObject.optInt("pool") > 0 ? "весь фонд — " + ShopPage.fmt(optJSONObject.optInt("pool")) : "весь фонд недели") + ". Выходи в рейд, пока в таблице пусто.", 14.0f, -923953, false);
            text5.setGravity(17);
            linearLayout4.addView(text5, lpTop(GO_LOOK));
        } else {
            LinearLayout linearLayout5 = new LinearLayout(this.ctx);
            int i3 = 0;
            linearLayout5.setOrientation(0);
            linearLayout5.setGravity(80);
            int i4 = 1;
            int[] iArr = {1, 0, 2};
            int i5 = 0;
            while (i5 < 3) {
                int i6 = iArr[i5];
                LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(i3, -2, 1.0f);
                int i7 = i5;
                if (i6 != i4) {
                    layoutParams.leftMargin = px(8.0f);
                }
                if (i6 < optJSONArray.length()) {
                    linearLayout5.addView(podium(optJSONArray.optJSONObject(i6), i6), layoutParams);
                } else {
                    linearLayout5.addView(new View(this.ctx), layoutParams);
                }
                i5 = i7 + 1;
                i4 = 1;
                i3 = 0;
            }
            linearLayout4.addView(linearLayout5, wide());
            ScrollView scrollView = new ScrollView(this.ctx);
            scrollView.setVerticalScrollBarEnabled(false);
            LinearLayout linearLayout6 = new LinearLayout(this.ctx);
            linearLayout6.setOrientation(1);
            int i8 = 3;
            while (i8 < optJSONArray.length()) {
                linearLayout6.addView(raiderRow(optJSONArray.optJSONObject(i8)), lpTop(i8 == 3 ? 0 : 4));
                i8++;
            }
            scrollView.addView(linearLayout6);
            linearLayout4.addView(scrollView, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        }
        JSONArray optJSONArray2 = optJSONObject.optJSONArray("lastTop");
        if (optJSONArray2 == null || optJSONArray2.length() <= 0) {
            i = 0;
        } else {
            SpannableStringBuilder spannableStringBuilder3 = new SpannableStringBuilder();
            hl(spannableStringBuilder3, "ПРОШЛАЯ НЕДЕЛЯ:  ", -5792634);
            int i9 = 0;
            while (i9 < optJSONArray2.length()) {
                JSONObject optJSONObject3 = optJSONArray2.optJSONObject(i9);
                if (i9 > 0) {
                    spannableStringBuilder3.append((CharSequence) "   ·   ");
                }
                i9++;
                hl(spannableStringBuilder3, i9 + ". " + optJSONObject3.optString("nick"), -923953);
                spannableStringBuilder3.append((CharSequence) " ");
                hl(spannableStringBuilder3, "+" + ShopPage.fmt((long) optJSONObject3.optInt("amount")), -868018);
            }
            i = 0;
            TextView text6 = text("", 12.0f, -923953, false);
            text6.setText(spannableStringBuilder3);
            linearLayout4.addView(fit(text6, 8.0f), lpTop(GO_RAID));
        }
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(i, -1, 0.64f);
        layoutParams2.leftMargin = px(10.0f);
        linearLayout.addView(linearLayout4, layoutParams2);
        FrameLayout.LayoutParams mm = mm();
        mm.topMargin = px(52.0f);
        int px = px(12.0f);
        mm.rightMargin = px;
        mm.leftMargin = px;
        mm.bottomMargin = px(8.0f);
        screen.addView(linearLayout, mm);
        set(screen);
    }

    /* renamed from: lambda$buildRaidTop$110$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m508lambda$buildRaidTop$110$rustalkeranomalyLivePage(View view) {
        raidDialog();
    }

    private View podium(JSONObject jSONObject, int i) {
        String str;
        int[] iArr = {-868018, -2565928, -3110322};
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        linearLayout.setGravity(1);
        linearLayout.setPadding(px(6.0f), px(8.0f), px(6.0f), px(8.0f));
        GradientDrawable gradientDrawable = new GradientDrawable(GradientDrawable.Orientation.TOP_BOTTOM, new int[]{(iArr[i] & 16777215) | 1073741824, 268435456});
        gradientDrawable.setStroke(Math.max(1, px(i == 0 ? 2.0f : 1.0f)), (iArr[i] & 16777215) | (-1442840576));
        gradientDrawable.setCornerRadius(px(8.0f));
        linearLayout.setBackground(gradientDrawable);
        if (i == 0) {
            str = "1 МЕСТО";
        } else {
            str = (i + 1) + " МЕСТО";
        }
        TextView text = text(str, 12.0f, iArr[i], true);
        text.setLetterSpacing(0.12f);
        linearLayout.addView(text);
        LiveArt.Portrait portrait = new LiveArt.Portrait(this.ctx);
        portrait.of(jSONObject);
        portrait.gold = i == 0;
        float f = i == 0 ? 78 : 62;
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(px(f), px(f));
        layoutParams.topMargin = px(4.0f);
        linearLayout.addView(portrait, layoutParams);
        TextView text2 = text(jSONObject.optString("nick"), 15.0f, -923953, true);
        text2.setGravity(17);
        linearLayout.addView(fit(text2, 9.0f), new LinearLayout.LayoutParams(-1, -2));
        TextView text3 = text(jSONObject.optInt("points") + " очк. · побед " + jSONObject.optInt("wins"), 11.5f, -5792634, true);
        text3.setGravity(17);
        linearLayout.addView(fit(text3, 8.0f), new LinearLayout.LayoutParams(-1, -2));
        TextView text4 = text("≈ " + ShopPage.fmt((long) jSONObject.optInt("share")), i == 0 ? 20.0f : 17.0f, -868018, true);
        text4.setGravity(17);
        linearLayout.addView(fit(text4, 10.0f), new LinearLayout.LayoutParams(-1, -2));
        final String optString = jSONObject.optString("id");
        if (!optString.isEmpty()) {
            linearLayout.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda149
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    LivePage.this.m561lambda$podium$111$rustalkeranomalyLivePage(optString, view);
                }
            });
        }
        return linearLayout;
    }

    /* renamed from: lambda$podium$111$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m561lambda$podium$111$rustalkeranomalyLivePage(String str, View view) {
        this.host.openDossier(str);
    }

    private View raiderRow(JSONObject jSONObject) {
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setGravity(16);
        linearLayout.setPadding(px(8.0f), px(5.0f), px(10.0f), px(5.0f));
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(855638016);
        gradientDrawable.setStroke(Math.max(1, px(1.0f)), 587176519);
        gradientDrawable.setCornerRadius(px(6.0f));
        linearLayout.setBackground(gradientDrawable);
        linearLayout.addView(text(String.valueOf(jSONObject.optInt("place")), 15.0f, -5792634, true), new LinearLayout.LayoutParams(px(26.0f), -2));
        LiveArt.Portrait portrait = new LiveArt.Portrait(this.ctx);
        portrait.of(jSONObject);
        linearLayout.addView(portrait, new LinearLayout.LayoutParams(px(30.0f), px(30.0f)));
        TextView text = text(jSONObject.optString("nick"), 13.5f, -923953, true);
        text.setPadding(px(8.0f), 0, px(6.0f), 0);
        linearLayout.addView(fit(text, 8.0f), new LinearLayout.LayoutParams(0, -2, 1.0f));
        linearLayout.addView(text(jSONObject.optInt("points") + " очк.", 12.0f, -5792634, true));
        TextView text2 = text("≈ " + ShopPage.fmt((long) jSONObject.optInt("share")), 14.0f, -868018, true);
        text2.setPadding(px(12.0f), 0, 0, 0);
        linearLayout.addView(text2);
        final String optString = jSONObject.optString("id");
        if (!optString.isEmpty()) {
            linearLayout.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda56
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    LivePage.this.m584lambda$raiderRow$112$rustalkeranomalyLivePage(optString, view);
                }
            });
        }
        return linearLayout;
    }

    /* renamed from: lambda$raiderRow$112$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m584lambda$raiderRow$112$rustalkeranomalyLivePage(String str, View view) {
        this.host.openDossier(str);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void buildRatings() {
        JSONObject jSONObject = this.ratings;
        if (jSONObject == null || !this.ratingsPeriod.equals(jSONObject.optString("period"))) {
            loading();
            loadRatings();
            return;
        }
        FrameLayout screen = screen("bg_kill", "РЕЙТИНГИ", "aim");
        JSONArray optJSONArray = this.ratings.optJSONArray("boards");
        JSONObject jSONObject2 = null;
        if (optJSONArray != null) {
            for (int i = 0; i < optJSONArray.length(); i++) {
                if (this.ratingsBoard.equals(optJSONArray.optJSONObject(i).optString("id"))) {
                    jSONObject2 = optJSONArray.optJSONObject(i);
                }
            }
        }
        if (jSONObject2 == null && optJSONArray != null && optJSONArray.length() > 0) {
            jSONObject2 = optJSONArray.optJSONObject(0);
        }
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(0);
        LinearLayout linearLayout2 = new LinearLayout(this.ctx);
        linearLayout2.setOrientation(1);
        linearLayout2.setBackground(new LiveArt.PanelBg(this.ctx));
        linearLayout2.setPadding(px(14.0f), px(14.0f), px(14.0f), px(10.0f));
        LinearLayout linearLayout3 = new LinearLayout(this.ctx);
        linearLayout3.setOrientation(0);
        float f = 1.0f;
        linearLayout3.addView(periodChip("НЕДЕЛЯ", "week"), new LinearLayout.LayoutParams(0, px(34.0f), 1.0f));
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, px(34.0f), 1.0f);
        layoutParams.leftMargin = px(6.0f);
        linearLayout3.addView(periodChip("ВСЁ ВРЕМЯ", "all"), layoutParams);
        linearLayout2.addView(linearLayout3, wide());
        ScrollView scrollView = new ScrollView(this.ctx);
        scrollView.setVerticalScrollBarEnabled(false);
        LinearLayout linearLayout4 = new LinearLayout(this.ctx);
        linearLayout4.setOrientation(1);
        if (optJSONArray != null) {
            int i2 = 0;
            while (i2 < optJSONArray.length()) {
                JSONObject optJSONObject = optJSONArray.optJSONObject(i2);
                linearLayout4.addView(boardRow(optJSONObject, optJSONObject == jSONObject2), lpTop(i2 == 0 ? 0 : 4));
                i2++;
            }
        }
        scrollView.addView(linearLayout4);
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, 0, 1.0f);
        layoutParams2.topMargin = px(8.0f);
        linearLayout2.addView(scrollView, layoutParams2);
        linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(0, -1, 0.38f));
        LinearLayout linearLayout5 = new LinearLayout(this.ctx);
        linearLayout5.setOrientation(1);
        linearLayout5.setBackground(new LiveArt.PanelBg(this.ctx));
        linearLayout5.setPadding(px(18.0f), px(14.0f), px(18.0f), px(12.0f));
        if (jSONObject2 != null) {
            linearLayout5.addView(fit(label(jSONObject2.optString("title"), 15.0f, -19641), 9.0f), wide());
            linearLayout5.addView(fit(text(jSONObject2.optString("text") + ("week".equals(this.ratingsPeriod) ? " · эта неделя" : " · всё время"), 11.5f, -5792634, false), 8.0f), wide());
            JSONArray optJSONArray2 = jSONObject2.optJSONArray("top");
            String optString = jSONObject2.optString("unit");
            if (optJSONArray2 == null || optJSONArray2.length() == 0) {
                TextView text = text("ПОКА ПУСТО", 20.0f, -19641, true);
                text.setGravity(17);
                linearLayout5.addView(text, lpTop(30));
                TextView text2 = text("В этой таблице ещё никого нет — займи первое место.", 14.0f, -923953, false);
                text2.setGravity(17);
                linearLayout5.addView(text2, lpTop(GO_LOOK));
                linearLayout5.addView(new View(this.ctx), new LinearLayout.LayoutParams(1, 0, 1.0f));
            } else {
                LinearLayout linearLayout6 = new LinearLayout(this.ctx);
                linearLayout6.setOrientation(0);
                linearLayout6.setGravity(80);
                int[] iArr = {1, 0, 2};
                int i3 = 0;
                while (i3 < 3) {
                    int i4 = iArr[i3];
                    LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(0, -2, f);
                    if (i4 != 1) {
                        layoutParams3.leftMargin = px(8.0f);
                    }
                    if (i4 < optJSONArray2.length()) {
                        linearLayout6.addView(ratePodium(optJSONArray2.optJSONObject(i4), i4, optString), layoutParams3);
                    } else {
                        linearLayout6.addView(new View(this.ctx), layoutParams3);
                    }
                    i3++;
                    f = 1.0f;
                }
                linearLayout5.addView(linearLayout6, lpTop(GO_LOOK));
                ScrollView scrollView2 = new ScrollView(this.ctx);
                scrollView2.setVerticalScrollBarEnabled(false);
                LinearLayout linearLayout7 = new LinearLayout(this.ctx);
                linearLayout7.setOrientation(1);
                int i5 = 3;
                while (i5 < optJSONArray2.length()) {
                    linearLayout7.addView(rateRow(optJSONArray2.optJSONObject(i5), optString), lpTop(i5 == 3 ? 0 : 4));
                    i5++;
                }
                scrollView2.addView(linearLayout7);
                LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(-1, 0, 1.0f);
                layoutParams4.topMargin = px(6.0f);
                linearLayout5.addView(scrollView2, layoutParams4);
            }
            JSONObject optJSONObject2 = jSONObject2.optJSONObject("me");
            TextView text3 = text("", 13.0f, -923953, false);
            SpannableStringBuilder spannableStringBuilder = new SpannableStringBuilder();
            if (optJSONObject2 != null) {
                spannableStringBuilder.append((CharSequence) "Твоё место: ");
                hl(spannableStringBuilder, "#" + optJSONObject2.optInt("place"), -19641);
                spannableStringBuilder.append((CharSequence) "  ·  ");
                hl(spannableStringBuilder, ShopPage.fmt((long) optJSONObject2.optInt("value")), -868018);
                spannableStringBuilder.append((CharSequence) (" " + optString));
            } else {
                spannableStringBuilder.append((CharSequence) "Тебя пока нет в этой таблице");
            }
            text3.setText(spannableStringBuilder);
            linearLayout5.addView(fit(text3, 9.0f), lpTop(GO_RAID));
        }
        LinearLayout.LayoutParams layoutParams5 = new LinearLayout.LayoutParams(0, -1, 0.62f);
        layoutParams5.leftMargin = px(10.0f);
        linearLayout.addView(linearLayout5, layoutParams5);
        FrameLayout.LayoutParams mm = mm();
        mm.topMargin = px(52.0f);
        int px = px(12.0f);
        mm.rightMargin = px;
        mm.leftMargin = px;
        mm.bottomMargin = px(8.0f);
        screen.addView(linearLayout, mm);
        set(screen);
    }

    private void loadRatings() {
        final Runnable runnable = this.current;
        final String str = "live?me=" + SocialApi.id(this.ctx) + "&g=anomaly&ratings=" + this.ratingsPeriod;
        this.io.execute(new Runnable() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda14
            @Override // java.lang.Runnable
            public final void run() {
                LivePage.this.m544lambda$loadRatings$114$rustalkeranomalyLivePage(str, runnable);
            }
        });
    }

    /* renamed from: lambda$loadRatings$114$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m544lambda$loadRatings$114$rustalkeranomalyLivePage(String str, final Runnable runnable) {
        final ShopApi.Reply reply;
        String str2;
        try {
            reply = SocialApi.get(str);
        } catch (Exception unused) {
            reply = null;
        }
        if (reply == null || !reply.ok()) {
            File file = SocialApi.shopDir;
            if (reply == null) {
                str2 = "нет связи";
            } else {
                str2 = "код " + reply.code + " " + SocialApi.error(reply);
            }
            LiveSync.log(file, "рейтинги не загрузились: " + str2);
        }
        this.ui.post(new Runnable() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda141
            @Override // java.lang.Runnable
            public final void run() {
                LivePage.this.m543lambda$loadRatings$113$rustalkeranomalyLivePage(runnable, reply);
            }
        });
    }

    /* renamed from: lambda$loadRatings$113$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m543lambda$loadRatings$113$rustalkeranomalyLivePage(Runnable runnable, ShopApi.Reply reply) {
        if (this.current != runnable) {
            return;
        }
        if (reply == null || !reply.ok()) {
            error(reply == null ? "Нет связи с сервером" : SocialApi.error(reply));
        } else if (reply.body.optJSONArray("boards") == null) {
            error("Рейтинги появятся после обновления сервера");
        } else {
            this.ratings = reply.body;
            buildRatings();
        }
    }

    private View periodChip(String str, final String str2) {
        boolean equals = str2.equals(this.ratingsPeriod);
        TextView text = text(str, 12.5f, equals ? -15396085 : -923953, true);
        text.setGravity(17);
        text.setLetterSpacing(0.08f);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setCornerRadius(px(6.0f));
        if (equals) {
            gradientDrawable.setColors(new int[]{-616630, -3577573});
        } else {
            gradientDrawable.setColor(855638016);
            gradientDrawable.setStroke(Math.max(1, px(1.0f)), 1157601863);
        }
        text.setBackground(gradientDrawable);
        fit(text, 8.0f);
        text.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda95
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                LivePage.this.m560lambda$periodChip$115$rustalkeranomalyLivePage(str2, view);
            }
        });
        return text;
    }

    /* renamed from: lambda$periodChip$115$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m560lambda$periodChip$115$rustalkeranomalyLivePage(String str, View view) {
        if (str.equals(this.ratingsPeriod)) {
            return;
        }
        this.ratingsPeriod = str;
        buildRatings();
    }

    private View boardRow(JSONObject jSONObject, boolean z) {
        String str;
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setGravity(16);
        linearLayout.setPadding(px(8.0f), px(6.0f), px(8.0f), px(6.0f));
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(z ? 1439263003 : 855638016);
        gradientDrawable.setStroke(Math.max(1, px(z ? 2.0f : 1.0f)), z ? -856254646 : 587176519);
        gradientDrawable.setCornerRadius(px(6.0f));
        linearLayout.setBackground(gradientDrawable);
        linearLayout.addView(icon(jSONObject.optString("icon", "aim")), new LinearLayout.LayoutParams(px(20.0f), px(20.0f)));
        TextView text = text(jSONObject.optString("title"), 12.0f, z ? -868018 : -923953, true);
        text.setPadding(px(8.0f), 0, px(6.0f), 0);
        linearLayout.addView(fit(text, 8.0f), new LinearLayout.LayoutParams(0, -2, 1.0f));
        JSONObject optJSONObject = jSONObject.optJSONObject("me");
        if (optJSONObject == null) {
            str = "—";
        } else {
            str = "#" + optJSONObject.optInt("place") + " · " + ShopPage.fmt(optJSONObject.optInt("value"));
        }
        linearLayout.addView(text(str, 12.0f, optJSONObject == null ? -5792634 : -19641, true));
        final String optString = jSONObject.optString("id");
        linearLayout.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda21
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                LivePage.this.m488lambda$boardRow$116$rustalkeranomalyLivePage(optString, view);
            }
        });
        return linearLayout;
    }

    /* renamed from: lambda$boardRow$116$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m488lambda$boardRow$116$rustalkeranomalyLivePage(String str, View view) {
        if (str.equals(this.ratingsBoard)) {
            return;
        }
        this.ratingsBoard = str;
        buildRatings();
    }

    private View ratePodium(JSONObject jSONObject, int i, String str) {
        int max = Math.max(1, Math.min(3, jSONObject.optInt("place", i + 1)));
        int i2 = new int[]{-868018, -2565928, -3110322}[max - 1];
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        linearLayout.setGravity(1);
        linearLayout.setPadding(px(6.0f), px(8.0f), px(6.0f), px(8.0f));
        int i3 = 16777215 & i2;
        GradientDrawable gradientDrawable = new GradientDrawable(GradientDrawable.Orientation.TOP_BOTTOM, new int[]{1073741824 | i3, 268435456});
        gradientDrawable.setStroke(Math.max(1, px(i == 0 ? 2.0f : 1.0f)), i3 | (-1442840576));
        gradientDrawable.setCornerRadius(px(8.0f));
        linearLayout.setBackground(gradientDrawable);
        TextView text = text(max + " МЕСТО", 12.0f, i2, true);
        text.setLetterSpacing(0.12f);
        linearLayout.addView(text);
        LiveArt.Portrait portrait = new LiveArt.Portrait(this.ctx);
        portrait.of(jSONObject);
        portrait.gold = max == 1;
        float f = i == 0 ? 70 : 56;
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(px(f), px(f));
        layoutParams.topMargin = px(4.0f);
        linearLayout.addView(portrait, layoutParams);
        TextView text2 = text(jSONObject.optString("nick"), 14.0f, -923953, true);
        text2.setGravity(17);
        linearLayout.addView(fit(text2, 9.0f), new LinearLayout.LayoutParams(-1, -2));
        TextView text3 = text(ShopPage.fmt(jSONObject.optInt("value")), i == 0 ? 20.0f : 17.0f, -868018, true);
        text3.setGravity(17);
        linearLayout.addView(fit(text3, 10.0f), new LinearLayout.LayoutParams(-1, -2));
        TextView text4 = text(str, 10.5f, -5792634, true);
        text4.setGravity(17);
        linearLayout.addView(fit(text4, 7.0f), new LinearLayout.LayoutParams(-1, -2));
        final String optString = jSONObject.optString("id");
        if (!optString.isEmpty()) {
            linearLayout.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda45
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    LivePage.this.m590lambda$ratePodium$117$rustalkeranomalyLivePage(optString, view);
                }
            });
        }
        return linearLayout;
    }

    /* renamed from: lambda$ratePodium$117$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m590lambda$ratePodium$117$rustalkeranomalyLivePage(String str, View view) {
        this.host.openDossier(str);
    }

    private View rateRow(JSONObject jSONObject, String str) {
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setGravity(16);
        linearLayout.setPadding(px(8.0f), px(5.0f), px(10.0f), px(5.0f));
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(855638016);
        gradientDrawable.setStroke(Math.max(1, px(1.0f)), 587176519);
        gradientDrawable.setCornerRadius(px(6.0f));
        linearLayout.setBackground(gradientDrawable);
        linearLayout.addView(text(String.valueOf(jSONObject.optInt("place")), 15.0f, -5792634, true), new LinearLayout.LayoutParams(px(26.0f), -2));
        LiveArt.Portrait portrait = new LiveArt.Portrait(this.ctx);
        portrait.of(jSONObject);
        linearLayout.addView(portrait, new LinearLayout.LayoutParams(px(30.0f), px(30.0f)));
        TextView text = text(jSONObject.optString("nick"), 13.5f, -923953, true);
        text.setPadding(px(8.0f), 0, px(6.0f), 0);
        linearLayout.addView(fit(text, 8.0f), new LinearLayout.LayoutParams(0, -2, 1.0f));
        linearLayout.addView(text(ShopPage.fmt(jSONObject.optInt("value")), 14.0f, -868018, true));
        linearLayout.addView(fit(text(" " + str, 11.0f, -5792634, true), 7.0f));
        final String optString = jSONObject.optString("id");
        if (!optString.isEmpty()) {
            linearLayout.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda85
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    LivePage.this.m591lambda$rateRow$118$rustalkeranomalyLivePage(optString, view);
                }
            });
        }
        return linearLayout;
    }

    /* renamed from: lambda$rateRow$118$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m591lambda$rateRow$118$rustalkeranomalyLivePage(String str, View view) {
        this.host.openDossier(str);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Removed duplicated region for block: B:101:0x05f3  */
    /* JADX WARN: Removed duplicated region for block: B:104:0x05f5 A[SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:129:0x04ac  */
    /* JADX WARN: Removed duplicated region for block: B:85:0x0429  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public void buildSkin() {
        /*
            Method dump skipped, instructions count: 1608
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.anomaly.LivePage.buildSkin():void");
    }

    /* renamed from: lambda$buildSkin$119$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m509lambda$buildSkin$119$rustalkeranomalyLivePage(View view) {
        textBuy("phrase", "ФРАЗА ПРИ ВСТРЕЧЕ", "Не стреляй, свой.");
    }

    /* renamed from: lambda$buildSkin$120$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m510lambda$buildSkin$120$rustalkeranomalyLivePage(String[] strArr, String str, View view) {
        if (strArr[0].equals(str)) {
            return;
        }
        setMode(strArr[0]);
    }

    /* renamed from: lambda$buildSkin$121$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m511lambda$buildSkin$121$rustalkeranomalyLivePage(String str, View view) {
        skinBuy(str);
    }

    private View legendBanner(JSONObject jSONObject, boolean z) {
        String str;
        FrameLayout frameLayout = new FrameLayout(this.ctx);
        frameLayout.addView(new View(this.ctx) { // from class: ru.stalker.anomaly.LivePage.6
            final Paint p = new Paint(3);

            @Override // android.view.View
            protected void onDraw(Canvas canvas) {
                float width = getWidth();
                float height = getHeight();
                float px = LiveArt.px(LivePage.this.ctx, 10.0f);
                Path path = new Path();
                path.addRoundRect(0.0f, 0.0f, width, height, px, px, Path.Direction.CW);
                canvas.save();
                canvas.clipPath(path);
                Bitmap bmp = LiveArt.bmp(LivePage.this.ctx, "legend_card");
                if (bmp != null) {
                    LiveArt.cover(canvas, bmp, new RectF(0.0f, 0.0f, width, height), 0.5f, this.p);
                } else {
                    canvas.drawColor(-14017520);
                }
                canvas.restore();
                Paint paint = new Paint(1);
                paint.setStyle(Paint.Style.STROKE);
                paint.setStrokeWidth(LiveArt.px(LivePage.this.ctx, 1.5f));
                paint.setColor(-571303858);
                canvas.drawRoundRect(1.0f, 1.0f, width - 1.0f, height - 1.0f, px, px, paint);
            }
        }, mm());
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(px(18.0f), px(10.0f), px(8.0f), px(8.0f));
        TextView text = text("ЛЕГЕНДА ЗОНЫ", 22.0f, -868018, true);
        text.setShadowLayer(px(4.0f), 0.0f, px(1.0f), -16777216);
        linearLayout.addView(fit(text, 12.0f), wide());
        long optLong = jSONObject != null ? jSONObject.optLong("passUntil", 0L) : 0L;
        if (z && optLong > System.currentTimeMillis()) {
            str = "действует ещё " + Math.max(1L, (optLong - System.currentTimeMillis()) / 86400000) + " дн · можно продлить";
        } else {
            str = "золотая рамка и нашивка · разговоры без предела · в ряду «Легенды Зоны» в найме · бронежилет";
        }
        TextView text2 = text(str, 12.0f, -923953, false);
        text2.setMaxLines(2);
        text2.setEllipsize(TextUtils.TruncateAt.END);
        linearLayout.addView(text2, wide());
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-1, -1);
        layoutParams.rightMargin = px(170.0f);
        frameLayout.addView(linearLayout, layoutParams);
        LiveArt.Plate price = new LiveArt.Plate(this.ctx, "amber", z ? "ПРОДЛИТЬ" : "СТАТЬ ЛЕГЕНДОЙ").size(15.0f).price(price("pass"));
        price.sub = "30 дней";
        price.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda84
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                LivePage.this.m538lambda$legendBanner$122$rustalkeranomalyLivePage(view);
            }
        });
        FrameLayout.LayoutParams layoutParams2 = new FrameLayout.LayoutParams(px(160.0f), px(58.0f), 8388629);
        layoutParams2.rightMargin = px(10.0f);
        frameLayout.addView(price, layoutParams2);
        return frameLayout;
    }

    /* renamed from: lambda$legendBanner$122$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m538lambda$legendBanner$122$rustalkeranomalyLivePage(View view) {
        buy("ЛЕГЕНДА ЗОНЫ", "30 дней: золотая рамка и нашивка, разговоры без предела, твой клон в ряду «Легенды Зоны» в найме, двойник в бронежилете.", price("pass"), body("action", "buy", "item", "pass"), "Ты — Легенда Зоны");
    }

    private void skinBuy(String str) {
        String str2;
        str.hashCode();
        switch (str) {
            case "escort":
                buy("ОХРАНА", "Сутки с твоим двойником ходят двое бойцов твоей группировки.", price("escort"), body("action", "buy", "item", "escort"), "Охрана нанята");
                break;
            case "phrase":
                textBuy("phrase", "ФРАЗА ПРИ ВСТРЕЧЕ", "Не стреляй, свой.");
                break;
            case "ai":
                if (!legendOn(this.data.optJSONObject("me"))) {
                    buy("ЖИВОЙ РАЗГОВОР", "7 дней разговоров с двойниками без дневного предела.", price("ai"), body("action", "buy", "item", "ai"), "Разговоры без предела");
                    break;
                } else {
                    show("Разговоры входят в «Легенду Зоны» до " + day(this.data.optJSONObject("me").optLong("passUntil")), true);
                    break;
                }
            case "raid":
                if (!peace()) {
                    raidDialog();
                    break;
                } else {
                    show("Рейд недоступен в мирном режиме", false);
                    break;
                }
            case "armor":
                if (!legendOn(this.data.optJSONObject("me"))) {
                    buy("БРОНЕЖИЛЕТ", "Сутки твой двойник вдвое крепче.", price("armor"), body("action", "buy", "item", "armor"), "Бронежилет надет");
                    break;
                } else {
                    show("Бронежилет входит в «Легенду Зоны» до " + day(this.data.optJSONObject("me").optLong("passUntil")), true);
                    break;
                }
            case "badge":
                if (!badgeOwn(this.data.optJSONObject("me"))) {
                    buy("НАШИВКА ЛЕГЕНДЫ", "Значок над именем твоего двойника — навсегда.", price("badge"), body("action", "buy", "item", "badge"), "Нашивка пришита");
                    break;
                } else {
                    show("Нашивка уже пришита", true);
                    break;
                }
            case "promo":
                JSONObject optJSONObject = this.data.optJSONObject("promo");
                if (!promoClosed(optJSONObject)) {
                    long optLong = optJSONObject == null ? 0L : optJSONObject.optLong("mine", 0L);
                    int optInt = optJSONObject != null ? optJSONObject.optInt("slots", 3) : 3;
                    String str3 = optLong > 0 ? "ПРОДЛИТЬ ВИТРИНУ" : "В ВИТРИНЕ НАЙМА";
                    String places = places(optInt);
                    if (optLong > 0) {
                        str2 = " Сейчас в витрине ещё " + left(optLong) + ".";
                    } else {
                        str2 = "";
                    }
                    buy(str3, "Сутки твой клон в витрине найма (" + places + " на игру), над остальными." + str2, price("promo"), body("action", "buy", "item", "promo"), optLong > 0 ? "Витрина продлена" : "Клон в витрине найма");
                    break;
                } else {
                    show(promoFull(optJSONObject), false);
                    break;
                }
            case "lastWords":
                textBuy("lastWords", "ПОСЛЕДНИЕ СЛОВА", "Ещё встретимся.");
                break;
        }
    }

    private String until(JSONObject jSONObject, String str, String str2) {
        StringBuilder sb;
        long optLong = jSONObject != null ? jSONObject.optLong(str, 0L) : 0L;
        if (optLong <= System.currentTimeMillis()) {
            return str2;
        }
        long currentTimeMillis = (optLong - System.currentTimeMillis()) / 3600000;
        if (currentTimeMillis >= 24) {
            long j = currentTimeMillis / 24;
            currentTimeMillis %= 24;
            sb = new StringBuilder();
            sb.append(j);
            sb.append(" дн. ");
        } else {
            sb = new StringBuilder();
        }
        sb.append(currentTimeMillis);
        sb.append(" ч");
        return "Действует ещё " + sb.toString() + " — можно продлить";
    }

    private void textBuy(final String str, final String str2, String str3) {
        LinearLayout dialog = dialog(str2, "До 80 знаков, без мата.");
        final EditText input = input(str3);
        dialog.addView(input, new LinearLayout.LayoutParams(-1, px(48.0f)));
        LiveArt.Plate price = new LiveArt.Plate(this.ctx, "amber", "КУПИТЬ").size(18.0f).price(price(str));
        price.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda34
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                LivePage.this.m611lambda$textBuy$123$rustalkeranomalyLivePage(input, str2, str, view);
            }
        });
        dialog.addView(price, lpTopH(GO_LOOK, 58));
    }

    /* renamed from: lambda$textBuy$123$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m611lambda$textBuy$123$rustalkeranomalyLivePage(EditText editText, String str, String str2, View view) {
        String trim = editText.getText().toString().trim();
        if (trim.isEmpty()) {
            show("Напишите текст", false);
            return;
        }
        hideKeyboard();
        closeLayer();
        buy(str, "«" + trim + "»", price(str2), body("action", "buy", "item", str2, "text", trim), "Готово — двойник запомнил");
    }

    private int price(String str) {
        if (isFree(str)) {
            return 0;
        }
        JSONObject jSONObject = this.data;
        JSONObject optJSONObject = jSONObject == null ? null : jSONObject.optJSONObject("prices");
        if (optJSONObject == null) {
            return 0;
        }
        return optJSONObject.optInt(str);
    }

    private boolean isFree(String str) {
        JSONObject jSONObject = this.data;
        JSONObject optJSONObject = jSONObject == null ? null : jSONObject.optJSONObject("free");
        return optJSONObject != null && optJSONObject.optBoolean(str);
    }

    private LiveArt.Plate priced(LiveArt.Plate plate, String str) {
        if (!isFree(str)) {
            plate.price(price(str));
            return plate;
        }
        plate.price = -1;
        plate.sub = "БЕСПЛАТНО · первая";
        return plate;
    }

    private JSONObject profile() {
        return SocialPage.myProfile();
    }

    private FrameLayout screen(String str, String str2, String str3) {
        this.seq++;
        FrameLayout frameLayout = new FrameLayout(this.ctx);
        frameLayout.addView(new LiveArt.Backdrop(this.ctx, str), mm());
        frameLayout.addView(new LiveArt.Embers(this.ctx, "bg_kill".equals(str) ? -46544 : -27072), mm());
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        linearLayout.setPadding(px(10.0f), px(6.0f), px(14.0f), 0);
        LiveArt.Plate size = new LiveArt.Plate(this.ctx, "steel", "‹  НАЗАД").size(13.0f);
        size.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda2
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                LivePage.this.m600lambda$screen$124$rustalkeranomalyLivePage(view);
            }
        });
        linearLayout.addView(size, new LinearLayout.LayoutParams(px(112.0f), px(40.0f)));
        if (str2 != null) {
            if (str3 != null) {
                LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(px(26.0f), px(26.0f));
                layoutParams.leftMargin = px(14.0f);
                linearLayout.addView(icon(str3), layoutParams);
            }
            TextView text = text(str2, 24.0f, -923953, true);
            text.setLetterSpacing(0.06f);
            text.setShadowLayer(px(4.0f), 0.0f, px(2.0f), -16777216);
            text.setPadding(px(10.0f), 0, px(8.0f), 0);
            fit(text, 13.0f);
            linearLayout.addView(text, new LinearLayout.LayoutParams(0, -2, 1.0f));
        } else {
            linearLayout.addView(new View(this.ctx), lpw(1.0f, 0));
        }
        if ("ЖИВЫЕ СТАЛКЕРЫ".equals(str2)) {
            LiveArt.Plate size2 = new LiveArt.Plate(this.ctx, "amber", "РЕЙТИНГИ").size(13.0f);
            size2.sub = "кто лучший";
            size2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda3
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    LivePage.this.m601lambda$screen$125$rustalkeranomalyLivePage(view);
                }
            });
            LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(px(122.0f), px(42.0f));
            layoutParams2.rightMargin = px(8.0f);
            linearLayout.addView(size2, layoutParams2);
            LiveArt.Plate size3 = new LiveArt.Plate(this.ctx, "amber", "ГАЙД").size(13.0f);
            size3.sub = "как всё устроено";
            size3.pulse = !guideSeen();
            size3.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda4
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    LivePage.this.m602lambda$screen$126$rustalkeranomalyLivePage(view);
                }
            });
            LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(px(122.0f), px(42.0f));
            layoutParams3.rightMargin = px(8.0f);
            linearLayout.addView(size3, layoutParams3);
        }
        JSONObject jSONObject = this.data;
        if (jSONObject != null) {
            boolean equals = "off".equals(jSONObject.optString("mode"));
            LiveArt.Plate size4 = new LiveArt.Plate(this.ctx, equals ? "red" : "steel", equals ? "ВЫКЛЮЧЕНО" : "УЧАСТВУЮ").size(12.0f);
            size4.sub = equals ? "включить" : "выключить";
            size4.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda5
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    LivePage.this.m603lambda$screen$127$rustalkeranomalyLivePage(view);
                }
            });
            LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(px(132.0f), px(42.0f));
            layoutParams4.rightMargin = px(12.0f);
            linearLayout.addView(size4, layoutParams4);
        }
        linearLayout.addView(icon("coin"), new LinearLayout.LayoutParams(px(22.0f), px(22.0f)));
        long j = this.balance;
        TextView text2 = text(j >= 0 ? ShopPage.fmt(j) : "…", 18.0f, -868018, true);
        this.balanceView = text2;
        text2.setPadding(px(6.0f), 0, 0, 0);
        linearLayout.addView(this.balanceView);
        frameLayout.addView(linearLayout, new FrameLayout.LayoutParams(-1, px(48.0f), 48));
        return frameLayout;
    }

    /* renamed from: lambda$screen$124$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m600lambda$screen$124$rustalkeranomalyLivePage(View view) {
        if (back()) {
            return;
        }
        this.host.close();
    }

    /* renamed from: lambda$screen$125$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m601lambda$screen$125$rustalkeranomalyLivePage(View view) {
        go(new Runnable() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda138
            @Override // java.lang.Runnable
            public final void run() {
                LivePage.this.buildRatings();
            }
        });
    }

    /* renamed from: lambda$screen$126$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m602lambda$screen$126$rustalkeranomalyLivePage(View view) {
        openGuide(this.guideIdx);
    }

    /* renamed from: lambda$screen$127$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m603lambda$screen$127$rustalkeranomalyLivePage(View view) {
        modeDialog();
    }

    private void audit(final View view) {
        if (ShopApi.devDevice()) {
            view.postDelayed(new Runnable() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda37
                @Override // java.lang.Runnable
                public final void run() {
                    LivePage.this.m487lambda$audit$128$rustalkeranomalyLivePage(view);
                }
            }, 700L);
        }
    }

    /* renamed from: lambda$audit$128$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m487lambda$audit$128$rustalkeranomalyLivePage(View view) {
        audit(view, view);
    }

    private void audit(View view, View view2) {
        TextView textView;
        Layout layout;
        if (view2 instanceof ViewGroup) {
            ViewGroup viewGroup = (ViewGroup) view2;
            for (int i = 0; i < viewGroup.getChildCount(); i++) {
                audit(view, viewGroup.getChildAt(i));
            }
        }
        if (!(view2 instanceof TextView) || view2.getVisibility() != 0 || view2.getWidth() == 0 || (layout = (textView = (TextView) view2).getLayout()) == null) {
            return;
        }
        int width = (textView.getWidth() - textView.getTotalPaddingLeft()) - textView.getTotalPaddingRight();
        int height = (textView.getHeight() - textView.getTotalPaddingTop()) - textView.getTotalPaddingBottom();
        String str = null;
        for (int i2 = 0; i2 < layout.getLineCount(); i2++) {
            if (layout.getLineWidth(i2) > width + GO_RAID) {
                str = "шире на " + Math.round(layout.getLineWidth(i2) - width) + " px";
            }
            if (layout.getEllipsisCount(i2) > 0) {
                str = "обрезан многоточием";
            }
        }
        if (str == null && layout.getHeight() > height + 2) {
            str = "выше на " + (layout.getHeight() - height) + " px";
        }
        if (str == null && (view2.getParent() instanceof View)) {
            View view3 = (View) view2.getParent();
            if ((view2.getLeft() < -1 || view2.getTop() < -1 || view2.getRight() > view3.getWidth() + 1 || view2.getBottom() > view3.getHeight() + 1) && !(view3.getParent() instanceof ScrollView) && !(view3 instanceof ScrollView)) {
                str = "вылезает за родителя";
            }
        }
        if (str != null) {
            Log.w("LIVE-FIT", "«" + textView.getText().toString().replace('\n', ' ') + "» — " + str);
        }
    }

    private void set(final View view) {
        Runnable runnable = this.current;
        boolean z = runnable == this.shownScreen;
        this.shownScreen = runnable;
        int childCount = this.body.getChildCount();
        this.body.addView(view, mm());
        audit(view);
        if (childCount != 0 && !z) {
            view.setAlpha(0.0f);
            view.animate().alpha(1.0f).setDuration(150L).withEndAction(new Runnable() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda40
                @Override // java.lang.Runnable
                public final void run() {
                    LivePage.this.m604lambda$set$130$rustalkeranomalyLivePage(view);
                }
            }).start();
            return;
        }
        if (z && childCount > 0) {
            final ArrayList arrayList = new ArrayList();
            scrolls(this.body.getChildAt(childCount - 1), arrayList, null);
            if (!arrayList.isEmpty()) {
                view.post(new Runnable() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda39
                    @Override // java.lang.Runnable
                    public final void run() {
                        LivePage.scrolls(view, null, arrayList);
                    }
                });
            }
        }
        for (int i = 0; i < childCount; i++) {
            this.body.getChildAt(i).animate().cancel();
        }
        if (childCount > 0) {
            this.body.removeViews(0, childCount);
        }
    }

    /* renamed from: lambda$set$130$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m604lambda$set$130$rustalkeranomalyLivePage(View view) {
        if (view.getParent() != this.body) {
            return;
        }
        while (this.body.getChildCount() > 0 && this.body.getChildAt(0) != view) {
            this.body.removeViewAt(0);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void scrolls(View view, List<Integer> list, List<Integer> list2) {
        if (view instanceof ScrollView) {
            if (list != null) {
                list.add(Integer.valueOf(view.getScrollY()));
            } else if (!list2.isEmpty()) {
                view.scrollTo(0, list2.remove(0).intValue());
            }
        }
        if (view instanceof ViewGroup) {
            ViewGroup viewGroup = (ViewGroup) view;
            for (int i = 0; i < viewGroup.getChildCount(); i++) {
                scrolls(viewGroup.getChildAt(i), list, list2);
            }
        }
    }

    private void loading() {
        FrameLayout screen = screen("bg_hub", "ЖИВЫЕ СТАЛКЕРЫ", "radio");
        TextView text = text("Слушаю эфир Зоны…", 16.0f, -5792634, true);
        text.setGravity(17);
        screen.addView(text, mm());
        set(screen);
    }

    private void error(String str) {
        FrameLayout screen = screen("bg_hub", "ЖИВЫЕ СТАЛКЕРЫ", "radio");
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        linearLayout.setGravity(17);
        linearLayout.addView(text(str, 16.0f, -923953, true));
        LiveArt.Plate size = new LiveArt.Plate(this.ctx, "amber", "ПОВТОРИТЬ").size(16.0f);
        size.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda91
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                LivePage.this.m527lambda$error$131$rustalkeranomalyLivePage(view);
            }
        });
        linearLayout.addView(size, lpTopH(12, 56));
        ((LinearLayout.LayoutParams) size.getLayoutParams()).width = px(220.0f);
        screen.addView(linearLayout, mm());
        set(screen);
    }

    /* renamed from: lambda$error$131$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m527lambda$error$131$rustalkeranomalyLivePage(View view) {
        this.data = null;
        this.current.run();
    }

    private LinearLayout dialog(String str, String str2) {
        hideKeyboard();
        this.layer.removeAllViews();
        ScrollView scrollView = new ScrollView(this.ctx);
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        linearLayout.setOrientation(1);
        linearLayout.setBackground(new LiveArt.PanelBg(this.ctx));
        linearLayout.setPadding(px(30.0f), px(24.0f), px(30.0f), px(26.0f));
        linearLayout.setClickable(true);
        linearLayout.addView(text(str, 21.0f, -19641, true));
        if (str2 != null) {
            TextView text = text(str2, 13.0f, -923953, false);
            text.setPadding(0, px(4.0f), 0, px(10.0f));
            linearLayout.addView(text);
        }
        scrollView.addView(linearLayout);
        this.layer.addView(scrollView, new FrameLayout.LayoutParams(Math.min(px(460.0f), (int) (this.ctx.getResources().getDisplayMetrics().widthPixels * 0.62f)), -2, 17));
        this.layer.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda82
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                LivePage.this.m524lambda$dialog$132$rustalkeranomalyLivePage(view);
            }
        });
        this.layer.setVisibility(0);
        audit(this.layer);
        this.layer.setAlpha(0.0f);
        this.layer.animate().alpha(1.0f).setDuration(150L).start();
        return linearLayout;
    }

    /* renamed from: lambda$dialog$132$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m524lambda$dialog$132$rustalkeranomalyLivePage(View view) {
        closeLayer();
    }

    private void confirm(String str, String str2, int i, final Runnable runnable) {
        LinearLayout dialog = dialog(str, str2);
        LinearLayout linearLayout = new LinearLayout(this.ctx);
        final LiveArt.Plate size = new LiveArt.Plate(this.ctx, "amber", i > 0 ? "ЗАПЛАТИТЬ" : "БЕСПЛАТНО").size(18.0f);
        if (i > 0) {
            size.price(i);
        } else {
            size.sub = "первая — в подарок";
        }
        final boolean[] zArr = {false};
        size.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda96
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                LivePage.this.m522lambda$confirm$133$rustalkeranomalyLivePage(zArr, size, runnable, view);
            }
        });
        this.confirmRearm = new Runnable() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda97
            @Override // java.lang.Runnable
            public final void run() {
                LivePage.lambda$confirm$134(zArr, size);
            }
        };
        linearLayout.addView(size, lpw(1.0f, 0, px(62.0f)));
        LiveArt.Plate size2 = new LiveArt.Plate(this.ctx, "steel", "ОТМЕНА").size(15.0f);
        size2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda98
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                LivePage.this.m523lambda$confirm$135$rustalkeranomalyLivePage(view);
            }
        });
        linearLayout.addView(size2, lpw(0.6f, GO_LOOK, px(62.0f)));
        dialog.addView(linearLayout);
        if (i > 0) {
            long j = this.balance;
            if (j >= 0) {
                long j2 = i;
                if (j < j2) {
                    TextView text = text("На счету " + ShopPage.fmt(j) + " — не хватает " + ShopPage.fmt(j2 - this.balance) + ". Жетоны — в магазине.", 12.0f, -42424, true);
                    text.setPadding(0, px(6.0f), 0, 0);
                    dialog.addView(text);
                }
            }
        }
    }

    /* renamed from: lambda$confirm$133$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m522lambda$confirm$133$rustalkeranomalyLivePage(boolean[] zArr, LiveArt.Plate plate, Runnable runnable, View view) {
        if (zArr[0]) {
            return;
        }
        if (this.busy) {
            show("Подожди — предыдущий запрос ещё идёт", false);
            return;
        }
        zArr[0] = true;
        plate.setEnabled(false);
        plate.invalidate();
        runnable.run();
    }

    static /* synthetic */ void lambda$confirm$134(boolean[] zArr, LiveArt.Plate plate) {
        zArr[0] = false;
        plate.setEnabled(true);
        plate.invalidate();
    }

    /* renamed from: lambda$confirm$135$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m523lambda$confirm$135$rustalkeranomalyLivePage(View view) {
        closeLayer();
    }

    private void closeLayer() {
        hideKeyboard();
        this.layer.setVisibility(GO_LOOK);
        this.layer.removeAllViews();
    }

    private void setBusy(boolean z) {
        this.busy = z;
        this.layer.setEnabled(!z);
    }

    private void show(String str, boolean z) {
        this.toast.setText(str);
        this.toast.setTextColor(z ? -6561654 : -30088);
        this.toast.setVisibility(0);
        this.toast.setAlpha(1.0f);
        this.ui.removeCallbacksAndMessages(this.toast);
        this.ui.postAtTime(new Runnable() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda127
            @Override // java.lang.Runnable
            public final void run() {
                LivePage.this.m608lambda$show$137$rustalkeranomalyLivePage();
            }
        }, this.toast, SystemClock.uptimeMillis() + 2800);
    }

    /* renamed from: lambda$show$136$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m607lambda$show$136$rustalkeranomalyLivePage() {
        this.toast.setVisibility(GO_LOOK);
    }

    /* renamed from: lambda$show$137$ru-stalker-anomaly-LivePage, reason: not valid java name */
    /* synthetic */ void m608lambda$show$137$rustalkeranomalyLivePage() {
        this.toast.animate().alpha(0.0f).setDuration(300L).withEndAction(new Runnable() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda42
            @Override // java.lang.Runnable
            public final void run() {
                LivePage.this.m607lambda$show$136$rustalkeranomalyLivePage();
            }
        }).start();
    }

    private String ago(long j) {
        if (j <= 0) {
            return "";
        }
        long currentTimeMillis = (System.currentTimeMillis() - j) / 60000;
        if (currentTimeMillis < 1) {
            return "только что";
        }
        if (currentTimeMillis < 60) {
            return currentTimeMillis + " мин назад";
        }
        long j2 = currentTimeMillis / 60;
        if (j2 < 24) {
            return j2 + " ч назад";
        }
        return (j2 / 24) + " дн назад";
    }

    private View icon(String str) {
        ImageView imageView = new ImageView(this.ctx);
        imageView.setScaleType(ImageView.ScaleType.FIT_CENTER);
        Context context = this.ctx;
        String str2 = "coin";
        if (!"coin".equals(str)) {
            str2 = "ic_" + str;
        }
        imageView.setImageBitmap(LiveArt.bmp(context, str2));
        return imageView;
    }

    private TextView text(String str, float f, int i, boolean z) {
        TextView textView = new TextView(this.ctx);
        textView.setText(str);
        textView.setTextSize(1, f);
        textView.setTextColor(i);
        textView.setTypeface(z ? SocialArt.COND : SocialArt.COND_REG);
        textView.setIncludeFontPadding(false);
        textView.setLineSpacing(px(2.0f), 1.0f);
        return textView;
    }

    private TextView fit(final TextView textView, float f) {
        textView.setSingleLine(true);
        textView.setMaxLines(1);
        textView.setEllipsize(TextUtils.TruncateAt.END);
        final float textSize = textView.getTextSize();
        final float px = px(f);
        final Runnable runnable = new Runnable() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda109
            @Override // java.lang.Runnable
            public final void run() {
                LivePage.lambda$fit$138(textView, textSize, px);
            }
        };
        textView.addOnLayoutChangeListener(new View.OnLayoutChangeListener() { // from class: ru.stalker.anomaly.LivePage$$ExternalSyntheticLambda110
            @Override // android.view.View.OnLayoutChangeListener
            public final void onLayoutChange(View view, int i, int i2, int i3, int i4, int i5, int i6, int i7, int i8) {
                LivePage.lambda$fit$139(runnable, view, i, i2, i3, i4, i5, i6, i7, i8);
            }
        });
        textView.addTextChangedListener(new TextWatcher() { // from class: ru.stalker.anomaly.LivePage.7
            @Override // android.text.TextWatcher
            public void beforeTextChanged(CharSequence charSequence, int i, int i2, int i3) {
            }

            @Override // android.text.TextWatcher
            public void onTextChanged(CharSequence charSequence, int i, int i2, int i3) {
            }

            @Override // android.text.TextWatcher
            public void afterTextChanged(Editable editable) {
                textView.post(runnable);
            }
        });
        return textView;
    }

    static /* synthetic */ void lambda$fit$138(TextView textView, float f, float f2) {
        int width = (textView.getWidth() - textView.getPaddingLeft()) - textView.getPaddingRight();
        if (width <= 0) {
            return;
        }
        TextPaint textPaint = new TextPaint(textView.getPaint());
        textPaint.setTextSize(f);
        CharSequence text = textView.getText();
        while (f > f2 && textPaint.measureText(text, 0, text.length()) > width) {
            f = Math.max(f2, f * 0.94f);
            textPaint.setTextSize(f);
        }
        if (Math.abs(f - textView.getTextSize()) > 0.5f) {
            textView.setTextSize(0, f);
        }
    }

    static /* synthetic */ void lambda$fit$139(Runnable runnable, View view, int i, int i2, int i3, int i4, int i5, int i6, int i7, int i8) {
        if (i3 - i != i7 - i5) {
            view.post(runnable);
        }
    }

    private static LinearLayout.LayoutParams wide() {
        return new LinearLayout.LayoutParams(-1, -2);
    }

    private TextView label(String str, float f, int i) {
        TextView text = text(str, f, i, true);
        text.setLetterSpacing(0.14f);
        return text;
    }

    private EditText input(String str) {
        EditText editText = new EditText(this.ctx);
        editText.setHint(str);
        editText.setHintTextColor(-1997412657);
        editText.setTextColor(-923953);
        editText.setTextSize(1, 15.0f);
        editText.setSingleLine(true);
        editText.setInputType(16385);
        editText.setImeOptions(301989894);
        editText.setFilters(new InputFilter[]{new InputFilter.LengthFilter(80)});
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(-15856889);
        gradientDrawable.setStroke(px(1.0f), -1996514745);
        gradientDrawable.setCornerRadius(px(6.0f));
        editText.setBackground(gradientDrawable);
        editText.setPadding(px(10.0f), 0, px(10.0f), 0);
        return editText;
    }

    private void hideKeyboard() {
        InputMethodManager inputMethodManager = (InputMethodManager) this.ctx.getSystemService("input_method");
        if (inputMethodManager != null) {
            inputMethodManager.hideSoftInputFromWindow(this.root.getWindowToken(), 0);
        }
    }

    private int px(float f) {
        return Math.round(LiveArt.px(this.ctx, f));
    }

    private static FrameLayout.LayoutParams mm() {
        return new FrameLayout.LayoutParams(-1, -1);
    }

    private LinearLayout.LayoutParams lpw(float f, int i) {
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, -1, f);
        layoutParams.leftMargin = px(i);
        return layoutParams;
    }

    private LinearLayout.LayoutParams lpw(float f, int i, int i2) {
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, i2, f);
        layoutParams.leftMargin = px(i);
        return layoutParams;
    }

    private LinearLayout.LayoutParams lpw(float f, int i, boolean z) {
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, 0, f);
        layoutParams.topMargin = px(i);
        return layoutParams;
    }

    private LinearLayout.LayoutParams lpTop(int i) {
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.topMargin = px(i);
        return layoutParams;
    }

    private LinearLayout.LayoutParams lpTopH(int i, int i2) {
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, px(i2));
        layoutParams.topMargin = px(i);
        return layoutParams;
    }
}
