package ru.stalker.hub;

import android.system.ErrnoException;
import android.system.Os;
import java.io.File;
import java.io.FileFilter;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.RandomAccessFile;
import java.net.ConnectException;
import java.net.HttpURLConnection;
import java.net.SocketTimeoutException;
import java.net.URL;
import java.net.UnknownHostException;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.concurrent.atomic.AtomicLong;
import java.util.regex.Pattern;
import javax.net.ssl.SSLException;
import org.json.JSONArray;
import org.json.JSONObject;

/* loaded from: classes.dex */
public final class NsGithub {
    static final long CHUNK = 2000000000;
    public static final long EXTRA = 4000000000L;
    static final long FAST = 1000000;
    static final String GH = "https://github.com/D1m0n93/NS_OGSR_Resourses/releases/download/latest/";
    static final String PART = ".download_";
    static final long PROBE_MS = 45000;
    static final String REPO = "D1m0n93/NS_OGSR_Resourses";
    public static final long RESERVE = 314572800;
    static final String STATE = ".download_ns_github.json";
    static final int THREADS = 4;
    public static final long TOTAL = 33775951872L;
    private final File dir;
    private volatile String fatal;
    private final Listener listener;
    private long probeAt;
    private long probeDone;
    private int probed;
    private boolean settled;
    private long speed;
    private long speedAt;
    private long speedDone;
    private final AtomicBoolean stop;
    private final boolean verify;
    static final String[] MIRRORS = {"", "https://ghfast.top/", "https://gh-proxy.com/", "https://ghproxy.net/", "https://gh.llkk.cc/"};
    private static final String[] BASE_SHA = {"7fdd62f1fd6db6272d913c81d069da8e260b2a63b5a0d2357fe80ed54d514a0b", "c561f1640e2a2263062a3baeb115e90e3fd38936a959657c4749ac8bce3fcb71", "26bc98fca4011437ebdd31cedfe5e336c42bac7f9ee3eaba8e484141ab486cc6", "fa1d461957bd8511994f45ee5f64b5b0359da6f7838d525f1ba8fa2e8a88e122", "b9ad1dbd10d8bb4300410675809d6c2b07cead2ca7f72657db30e126d46deb51", "e20c81f5f5f1c816fcd26b2be735af381641b3ce2f78ba03600f4bcf8531a66d", "c83060aa2a441fcc73039a7867e2c5d2dd2023ed472452714d8e9dfdc7b08f7f", "d45baba63bb119faccd597c1d05fd6086b1ba57ade7b7959dbfa45f8c7b2acd8", "fd3a2165c1131041814d5474c146a5a7ab27137e5c48ed5031b9557bc207c47c", "b4af8ef902a0adb23d8e419dcfd2d1ec33e311c952defa81a61a5f8c02e67769", "272be3075ec2ec592c95c730594144bdcc874a7080c892f4f700efe598f666fd", "d82275423a085ef67d1d5b8aa1e085af262a1f0b4ace1933f17f1062057c5c62", "719ae62e38d256983850b4c6546036c65a8126279a5810838469b6ae4ba281e1", "006283e4da15e1aadb7974c7a33b188e84ea01807ec657d1b01742ce10efa46a", "a2793fd324107e706a901e52b1fde941546b8f2553d1cad2d64926d632928907", "3bdd046125e52de355d12f6142a9b1deb1afdf87e4f4d7bd40528c170685f771", "feed375199dc8134868340c9ec351bf2ceafe9635bbda894838e586fe00048b6"};
    public static final String[] FILES = {"gamedata.sq_base", "gamedata.sq_base_configs", "gamedata.sq_patch", "gamedata.sq_patch_2"};
    static final long BASE_SIZE = 32610357248L;
    public static final long[] SIZES = {BASE_SIZE, 16809984, 646078464, 502706176};
    private final AtomicLong done = new AtomicLong();
    private final Set<HttpURLConnection> open = Collections.synchronizedSet(new HashSet());
    private final Set<Integer> ok = Collections.synchronizedSet(new HashSet());
    private final Map<Integer, Long> pos = Collections.synchronizedMap(new HashMap());
    private final AtomicInteger mirror = new AtomicInteger();
    private volatile String current = "";
    private final AtomicInteger gen = new AtomicInteger();
    private final long[] mirrorRate = new long[MIRRORS.length];

    public interface Listener {
        void onProgress(String str, long j, long j2, long j3);

        void onStatus(String str);
    }

    static final class Piece {
        final String asset;
        final String file;
        final int idx;
        final long offset;
        final String sha;
        final long size;

        Piece(int i, String str, String str2, long j, long j2, String str3) {
            this.idx = i;
            this.file = str;
            this.asset = str2;
            this.offset = j;
            this.size = j2;
            this.sha = str3;
        }
    }

    static List<Piece> pieces() {
        ArrayList arrayList = new ArrayList();
        int i = 0;
        while (true) {
            String[] strArr = BASE_SHA;
            if (i < strArr.length) {
                long j = i * CHUNK;
                int i2 = i + 1;
                arrayList.add(new Piece(i, FILES[0], String.format(Locale.ROOT, "gamedata.sq_base.part_%03d", Integer.valueOf(i2)), j, Math.min(CHUNK, BASE_SIZE - j), strArr[i]));
                i = i2;
            } else {
                String[] strArr2 = FILES;
                String str = strArr2[1];
                long[] jArr = SIZES;
                arrayList.add(new Piece(17, str, str, 0L, jArr[1], "8e99e5f3854e53b184dce7f66a18b55a056c7b1ca3a5ba36e50f8a1bc93a73c9"));
                String str2 = strArr2[2];
                arrayList.add(new Piece(18, str2, str2, 0L, jArr[2], "4d6d0a119eb97bddb96b33fb094acca5f079c65fe64bb7ab1775b6657548927a"));
                String str3 = strArr2[3];
                arrayList.add(new Piece(19, str3, str3, 0L, jArr[3], "a3213c044d2342db9b93a61e65b4af72df77330eb4d51cea497806ea888ab46d"));
                return arrayList;
            }
        }
    }

    public static final class Fatal extends IOException {
        public Fatal(String str) {
            super(str);
        }
    }

    public NsGithub(File file, boolean z, Listener listener, AtomicBoolean atomicBoolean) {
        this.dir = file;
        this.verify = z;
        this.listener = listener;
        this.stop = atomicBoolean;
    }

    public File gameDir() {
        return this.dir;
    }

    public void abort() {
        this.stop.set(true);
        synchronized (this.open) {
            Iterator<HttpURLConnection> it = this.open.iterator();
            while (it.hasNext()) {
                try {
                    it.next().disconnect();
                } catch (Throwable unused) {
                }
            }
        }
    }

    public static boolean complete(File file) {
        int i = 0;
        while (true) {
            String[] strArr = FILES;
            if (i >= strArr.length) {
                return true;
            }
            File file2 = new File(file, strArr[i]);
            if (!file2.isFile() || file2.length() != SIZES[i] || holes(file2)) {
                break;
            }
            i++;
        }
        return false;
    }

    public static boolean holes(File file) {
        long length;
        try {
            length = file.length();
        } catch (Throwable unused) {
        }
        if (length < 67108864) {
            return false;
        }
        long j = Os.stat(file.getAbsolutePath()).st_blocks;
        if (j > 0) {
            if (j * 512 < length - (length / 20)) {
                return true;
            }
        }
        return false;
    }

    public static long allocated(File file) {
        if (file == null || !file.isFile()) {
            return 0L;
        }
        long length = file.length();
        try {
            long j = Os.stat(file.getAbsolutePath()).st_blocks;
            if (j > 0) {
                return Math.min(length, j * 512);
            }
        } catch (Throwable unused) {
        }
        return length;
    }

    public static long spaceNeeded(File file) {
        int i = 0;
        long j = 0;
        while (true) {
            String[] strArr = FILES;
            if (i >= strArr.length) {
                return j;
            }
            long max = Math.max(allocated(new File(file, PART + strArr[i])), allocated(new File(file, strArr[i])));
            long[] jArr = SIZES;
            long j2 = jArr[i];
            if (max < j2 && sameSizeCopy(file, strArr[i], j2) != null) {
                max = jArr[i];
            }
            j += Math.max(0L, jArr[i] - max);
            i++;
        }
    }

    public static long usable(File file) {
        while (file != null) {
            if (file.isDirectory()) {
                return file.getUsableSpace();
            }
            file = file.getParentFile();
        }
        return 0L;
    }

    public static String noSpaceText(long j, long j2, File file) {
        String str;
        long j3 = RESERVE + j;
        String gb = gb(j3);
        if (j < TOTAL) {
            str = " (часть файлов уже скачана)";
        } else {
            str = " (файлы игры — " + gb(TOTAL) + " ГБ)";
        }
        return "Не хватает места для «Народной солянки»: нужно ещё " + gb + " ГБ" + str + ", а свободно " + gb(j2) + " ГБ.\n\nПапка: " + file.getAbsolutePath() + "\n\nОсвободите ещё " + gb(Math.max(0L, j3 - j2)) + " ГБ (видео, кэш приложений, ненужные игры) или выберите другую папку — «Папка скачивания», например карту памяти, — и нажмите «Скачать»: загрузка продолжится с того же места. Для игры потом оставьте ещё " + gb(EXTRA) + " ГБ свободными в памяти телефона — под кэш текстур и сохранения.";
    }

    static File sameSizeCopy(File file, String str, final long j) {
        int lastIndexOf = str.lastIndexOf(46);
        final Pattern compile = Pattern.compile(Pattern.quote(str) + " ?\\(\\d+\\)|" + Pattern.quote(str.substring(0, lastIndexOf)) + " ?\\(\\d+\\)" + Pattern.quote(str.substring(lastIndexOf)), 2);
        File[] listFiles = file == null ? null : file.listFiles(new FileFilter() { // from class: ru.stalker.hub.NsGithub$$ExternalSyntheticLambda2
            @Override // java.io.FileFilter
            public final boolean accept(File file2) {
                return NsGithub.lambda$sameSizeCopy$0(j, compile, file2);
            }
        });
        if (listFiles == null || listFiles.length == 0) {
            return null;
        }
        return listFiles[0];
    }

    static /* synthetic */ boolean lambda$sameSizeCopy$0(long j, Pattern pattern, File file) {
        return file.isFile() && file.length() == j && pattern.matcher(file.getName()).matches();
    }

    static boolean diskError(Throwable th) {
        String lowerCase = String.valueOf(th.getMessage()).toLowerCase(Locale.ROOT);
        return lowerCase.contains("enospc") || lowerCase.contains("no space left") || lowerCase.contains("erofs") || lowerCase.contains("read-only file system") || lowerCase.contains("eacces") || lowerCase.contains("permission denied") || lowerCase.contains("eio") || lowerCase.contains("i/o error");
    }

    public static String explain(Throwable th) {
        String th2 = th.getMessage() == null ? th.toString() : th.getMessage();
        String lowerCase = th2.toLowerCase(Locale.ROOT);
        if (lowerCase.contains("enospc") || lowerCase.contains("no space left")) {
            return "Память закончилась во время записи. Освободите место (нужно около " + gb(TOTAL) + " ГБ под файлы игры) и нажмите «Скачать» — уже скачанное не пропадёт.";
        }
        if (lowerCase.contains("erofs") || lowerCase.contains("read-only file system")) {
            return "Носитель доступен только для чтения — карта памяти извлечена, повреждена или защищена от записи. Вставьте её заново или выберите папку в памяти телефона («Папка скачивания»).";
        }
        if (lowerCase.contains("eacces") || lowerCase.contains("permission denied")) {
            return "Нет доступа к папке загрузки. Разрешите лаунчеру доступ ко всем файлам (Настройки телефона → Приложения → этот лаунчер → Разрешения → Файлы) или выберите другую папку («Папка скачивания»).";
        }
        if (lowerCase.contains("eio") || lowerCase.contains("i/o error")) {
            return "Ошибка чтения или записи носителя (" + th2 + "). Если игра на карте памяти — карта сбоит: попробуйте папку в памяти телефона.";
        }
        if ((th instanceof UnknownHostException) || lowerCase.contains("unable to resolve host")) {
            return "Нет интернета или у провайдера не открывается адрес GitHub. Проверьте сеть; если сайты открываются, а GitHub нет — включите VPN или переключитесь между Wi-Fi и мобильным интернетом. Загрузка продолжится с того же места.";
        }
        if ((th instanceof SocketTimeoutException) || lowerCase.contains("timeout") || lowerCase.contains("timed out")) {
            return "Сервер долго не отвечает — сеть слабая или перегружена. Нажмите «Скачать» ещё раз, лучше по Wi-Fi; загрузка продолжится с того же места.";
        }
        if ((th instanceof SSLException) || lowerCase.contains("certificate") || lowerCase.contains("handshake")) {
            return "Не удалось установить защищённое соединение. Проверьте, что дата и время на телефоне верные; если не помогло — подключитесь через другую сеть или VPN.";
        }
        if (lowerCase.contains("ответ 403") || lowerCase.contains("ответ 429")) {
            return "GitHub временно ограничил скачивание с вашего адреса. Подождите час и нажмите «Скачать» — продолжится с того же места.";
        }
        if (lowerCase.contains("ответ 404")) {
            return "У автора сборки не нашлось нужного файла — вероятно, вышло обновление сборки. Напишите в поддержку на сайте.";
        }
        return ((th instanceof ConnectException) || lowerCase.contains("connection reset") || lowerCase.contains("оборвалось") || lowerCase.contains("broken pipe") || lowerCase.contains("unexpected end of stream") || lowerCase.contains("connection abort")) ? "Связь всё время обрывается. Проверьте интернет, лучше подключитесь к Wi-Fi и не давайте телефону экономить заряд на лаунчере. Нажмите «Скачать» — загрузка продолжится с того же места." : th2;
    }

    public static String zeroHoles(File file) {
        try {
            RandomAccessFile randomAccessFile = new RandomAccessFile(file, "r");
            try {
                randomAccessFile.readFully(new byte[96]);
                long j = 0;
                for (int i = 0; i < 8; i++) {
                    j |= (r0[i + 40] & 255) << (i * 8);
                }
                long min = Math.min(j, file.length());
                String str = null;
                if (min > 65536) {
                    int max = (int) Math.max(2L, Math.min(128L, min / 65536));
                    byte[] bArr = new byte[65536];
                    long j2 = -1;
                    int i2 = 0;
                    int i3 = 0;
                    while (i2 < max) {
                        String str2 = str;
                        long j3 = ((min - 65536) * i2) / (max - 1);
                        long j4 = j3 - (j3 % 4096);
                        randomAccessFile.seek(j4);
                        randomAccessFile.readFully(bArr);
                        boolean z = true;
                        for (int i4 = 0; i4 < 65536 && z; i4 += 8) {
                            z = bArr[i4] == 0 && bArr[i4 + 1] == 0 && bArr[i4 + 2] == 0 && bArr[i4 + 3] == 0 && bArr[i4 + 4] == 0 && bArr[i4 + 5] == 0 && bArr[i4 + 6] == 0 && bArr[i4 + 7] == 0;
                        }
                        if (z) {
                            i3++;
                            if (j2 < 0) {
                                j2 = j4;
                            }
                        }
                        i2++;
                        str = str2;
                    }
                    String str3 = str;
                    if (i3 != 0) {
                        String str4 = "пустые места (" + i3 + " из " + max + " проверенных, первое — на " + gb(j2) + " ГБ от начала)";
                        randomAccessFile.close();
                        return str4;
                    }
                    randomAccessFile.close();
                    return str3;
                }
                randomAccessFile.close();
                return null;
            } finally {
            }
        } catch (IOException e) {
            return "не читается (" + e.getMessage() + ")";
        }
    }

    public void run() throws Exception {
        try {
            run0();
        } catch (Fatal e) {
            throw e;
        } catch (IOException e2) {
            if (!this.stop.get()) {
                throw new Fatal(explain(e2));
            }
            throw e2;
        }
    }

    private void run0() throws Exception {
        if (!this.dir.isDirectory() && !this.dir.mkdirs()) {
            throw new Fatal("Не удалось создать папку " + this.dir.getAbsolutePath() + ". Если это карта памяти — проверьте, что она вставлена и доступна для записи, или выберите папку в памяти телефона («Папка скачивания»).");
        }
        boolean z = this.verify;
        long j = TOTAL;
        if (!z && complete(this.dir)) {
            this.listener.onStatus("«Народная солянка» уже скачана");
            this.done.set(TOTAL);
            progress(true);
            return;
        }
        long spaceNeeded = spaceNeeded(this.dir);
        long usable = usable(this.dir);
        if (spaceNeeded > 0 && usable > 0 && usable < RESERVE + spaceNeeded) {
            throw new Fatal(noSpaceText(spaceNeeded, usable, this.dir));
        }
        List<Piece> pieces = pieces();
        String[] strArr = FILES;
        int length = strArr.length;
        int i = 0;
        int i2 = 0;
        while (i2 < length) {
            String str = strArr[i2];
            File file = new File(this.dir, str);
            long j2 = j;
            File file2 = new File(this.dir, PART + str);
            if (file.isFile() && !file2.exists() && !file.renameTo(file2)) {
                throw new Fatal("Не удалось переименовать " + str);
            }
            i2++;
            j = j2;
        }
        long j3 = j;
        loadState();
        if (this.verify) {
            this.ok.clear();
            this.pos.clear();
        }
        int i3 = 0;
        while (true) {
            String[] strArr2 = FILES;
            if (i3 >= strArr2.length) {
                break;
            }
            File file3 = new File(this.dir, strArr2[i3]);
            File file4 = new File(this.dir, PART + strArr2[i3]);
            if (!file3.exists() && !file4.exists()) {
                acceptVerifiedCopy(file3, file4, SIZES[i3], pieces);
            }
            i3++;
            pieces = pieces;
        }
        List<Piece> list = pieces;
        this.listener.onStatus("Сверяю уже скачанное с контрольными суммами…");
        for (Piece piece : list) {
            if (this.stop.get()) {
                throw new IOException("остановлено");
            }
            File file5 = new File(this.dir, PART + piece.file);
            if (this.ok.contains(Integer.valueOf(piece.idx)) && file5.length() >= piece.offset + piece.size) {
                this.done.addAndGet(piece.size);
            } else {
                this.ok.remove(Integer.valueOf(piece.idx));
                if (file5.length() >= piece.offset + piece.size && (this.verify || !this.pos.containsKey(Integer.valueOf(piece.idx)))) {
                    this.current = piece.asset + " — сверка";
                    if (piece.sha.equals(hashRange(file5, piece.offset, piece.size, true))) {
                        this.ok.add(Integer.valueOf(piece.idx));
                        this.pos.remove(Integer.valueOf(piece.idx));
                        saveState();
                    } else {
                        this.done.addAndGet(-piece.size);
                        this.pos.put(Integer.valueOf(piece.idx), 0L);
                    }
                }
                Long l = this.pos.get(Integer.valueOf(piece.idx));
                if (l != null) {
                    long max = Math.max(0L, Math.min(l.longValue(), Math.min(Math.max(0L, file5.length() - piece.offset), piece.size)));
                    this.pos.put(Integer.valueOf(piece.idx), Long.valueOf(max));
                    this.done.addAndGet(max);
                }
            }
        }
        progress(true);
        final ArrayList arrayList = new ArrayList();
        for (Piece piece2 : list) {
            if (!this.ok.contains(Integer.valueOf(piece2.idx))) {
                arrayList.add(piece2);
            }
        }
        if (!arrayList.isEmpty()) {
            this.listener.onStatus("Осталось скачать около " + gb(j3 - this.done.get()) + " ГБ");
            final AtomicInteger atomicInteger = new AtomicInteger();
            int min = Math.min(4, arrayList.size());
            Thread[] threadArr = new Thread[min];
            for (int i4 = 0; i4 < min; i4++) {
                Thread thread = new Thread(new Runnable() { // from class: ru.stalker.hub.NsGithub$$ExternalSyntheticLambda1
                    @Override // java.lang.Runnable
                    public final void run() {
                        NsGithub.this.m5717lambda$run0$1$rustalkerhubNsGithub(atomicInteger, arrayList);
                    }
                }, "ns-github-" + i4);
                threadArr[i4] = thread;
                thread.start();
            }
            synchronized (this) {
                this.probeAt = System.currentTimeMillis();
                this.probeDone = this.done.get();
            }
            while (true) {
                boolean z2 = false;
                for (int i5 = 0; i5 < min; i5++) {
                    if (threadArr[i5].isAlive()) {
                        z2 = true;
                    }
                }
                if (!z2) {
                    break;
                }
                progress(false);
                probeSpeed();
                try {
                    Thread.sleep(500L);
                } catch (InterruptedException unused) {
                }
                if (this.fatal != null) {
                    abort();
                }
            }
            saveState();
            if (this.stop.get() && this.fatal == null) {
                throw new IOException("остановлено");
            }
            if (this.fatal != null) {
                throw new Fatal(this.fatal);
            }
        }
        if (this.stop.get()) {
            throw new IOException("остановлено");
        }
        Iterator<Piece> it = list.iterator();
        while (it.hasNext()) {
            if (!this.ok.contains(Integer.valueOf(it.next().idx))) {
                throw new Fatal("Не все куски скачаны — нажмите «Скачать» ещё раз");
            }
        }
        this.listener.onStatus("Собираю образы игры…");
        while (true) {
            String[] strArr3 = FILES;
            if (i < strArr3.length) {
                File file6 = new File(this.dir, PART + strArr3[i]);
                File file7 = new File(this.dir, strArr3[i]);
                long length2 = file6.length();
                long[] jArr = SIZES;
                if (length2 > jArr[i]) {
                    RandomAccessFile randomAccessFile = new RandomAccessFile(file6, "rw");
                    try {
                        randomAccessFile.setLength(jArr[i]);
                        randomAccessFile.close();
                    } finally {
                    }
                }
                if (file6.length() != jArr[i]) {
                    throw new Fatal("Файл " + strArr3[i] + " собран не полностью — нажмите «Скачать» ещё раз");
                }
                try {
                    Os.rename(file6.getAbsolutePath(), file7.getAbsolutePath());
                    i++;
                } catch (ErrnoException e) {
                    throw new Fatal("Не удалось сохранить образ " + FILES[i] + ": " + e.getMessage());
                }
            } else {
                new File(this.dir, STATE).delete();
                this.done.set(j3);
                progress(true);
                return;
            }
        }
    }

    /* renamed from: lambda$run0$1$ru-stalker-hub-NsGithub, reason: not valid java name */
    /* synthetic */ void m5717lambda$run0$1$rustalkerhubNsGithub(AtomicInteger atomicInteger, List list) {
        while (true) {
            try {
                int andIncrement = atomicInteger.getAndIncrement();
                if (andIncrement >= list.size() || this.stop.get() || this.fatal != null) {
                    return;
                } else {
                    piece((Piece) list.get(andIncrement));
                }
            } catch (Fatal e) {
                this.fatal = e.getMessage();
                return;
            } catch (Exception e2) {
                if (this.stop.get() || this.fatal != null) {
                    return;
                }
                this.fatal = "Загрузка прервалась. " + explain(e2);
                return;
            }
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:24:0x011d, code lost:
    
        r4 = r4 + 1;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private void acceptVerifiedCopy(java.io.File r15, java.io.File r16, final long r17, java.util.List<ru.stalker.hub.NsGithub.Piece> r19) throws java.lang.Exception {
        /*
            Method dump skipped, instructions count: 290
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.hub.NsGithub.acceptVerifiedCopy(java.io.File, java.io.File, long, java.util.List):void");
    }

    static /* synthetic */ boolean lambda$acceptVerifiedCopy$2(long j, String str, Pattern pattern, File file) {
        if (file.isFile() && file.length() == j) {
            return file.getName().equalsIgnoreCase(str) || pattern.matcher(file.getName()).matches();
        }
        return false;
    }

    /* JADX WARN: Can't wrap try/catch for region: R(12:6|(1:8)(1:69)|(1:68)(2:14|(7:16|17|18|19|21|22|(3:33|34|35)(2:24|(3:26|27|28)(3:29|30|31))))|62|(2:64|(1:66)(1:67))|17|18|19|21|22|(0)(0)|2) */
    /* JADX WARN: Code restructure failed: missing block: B:36:0x01a3, code lost:
    
        r0 = move-exception;
     */
    /* JADX WARN: Code restructure failed: missing block: B:37:0x01a4, code lost:
    
        throw r0;
     */
    /* JADX WARN: Code restructure failed: missing block: B:38:0x011e, code lost:
    
        r0 = move-exception;
     */
    /* JADX WARN: Code restructure failed: missing block: B:40:0x0125, code lost:
    
        if (r19.stop.get() != false) goto L69;
     */
    /* JADX WARN: Code restructure failed: missing block: B:41:0x0129, code lost:
    
        r19.pos.put(java.lang.Integer.valueOf(r20.idx), java.lang.Long.valueOf(r4[r18]));
        saveState();
        r12 = r4[r18];
     */
    /* JADX WARN: Code restructure failed: missing block: B:42:0x0143, code lost:
    
        if (diskError(r0) == false) goto L43;
     */
    /* JADX WARN: Code restructure failed: missing block: B:44:0x014b, code lost:
    
        if (r5 == r19.gen.get()) goto L46;
     */
    /* JADX WARN: Code restructure failed: missing block: B:45:0x014d, code lost:
    
        r0 = r2;
     */
    /* JADX WARN: Code restructure failed: missing block: B:47:0x0150, code lost:
    
        r15 = r15 + 1;
     */
    /* JADX WARN: Code restructure failed: missing block: B:48:0x0154, code lost:
    
        if (r15 < 60) goto L48;
     */
    /* JADX WARN: Code restructure failed: missing block: B:49:0x0156, code lost:
    
        nextMirror();
     */
    /* JADX WARN: Code restructure failed: missing block: B:51:0x015f, code lost:
    
        java.lang.Thread.sleep(java.lang.Math.min(30000L, r15 * 2000));
     */
    /* JADX WARN: Code restructure failed: missing block: B:56:0x017e, code lost:
    
        throw new ru.stalker.hub.NsGithub.Fatal("Не получается скачать с GitHub автора сборки и зеркал. " + explain(r0));
     */
    /* JADX WARN: Code restructure failed: missing block: B:59:0x01a2, code lost:
    
        throw new ru.stalker.hub.NsGithub.Fatal(explain(r0) + "\nПапка: " + r19.dir.getAbsolutePath());
     */
    /* JADX WARN: Code restructure failed: missing block: B:61:?, code lost:
    
        return;
     */
    /* JADX WARN: Removed duplicated region for block: B:24:0x00df  */
    /* JADX WARN: Removed duplicated region for block: B:33:0x00c5 A[SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private void piece(ru.stalker.hub.NsGithub.Piece r20) throws java.lang.Exception {
        /*
            Method dump skipped, instructions count: 422
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.hub.NsGithub.piece(ru.stalker.hub.NsGithub$Piece):void");
    }

    private void fetch(Piece piece, File file, MessageDigest messageDigest, long[] jArr) throws IOException {
        String str;
        int read;
        String str2 = GH + piece.asset;
        int i = this.mirror.get();
        String[] strArr = MIRRORS;
        int floorMod = Math.floorMod(i, strArr.length);
        String str3 = strArr[floorMod] + str2;
        String str4 = piece.asset;
        String str5 = "";
        if (floorMod == 0) {
            str = "";
        } else {
            str = " · зеркало " + host(strArr[floorMod]);
        }
        this.current = str4 + str;
        HttpURLConnection open = open(str3, jArr[0]);
        this.open.add(open);
        try {
            int responseCode = open.getResponseCode();
            if (responseCode != 416 || jArr[0] < piece.size) {
                if (responseCode != 200 && responseCode != 206) {
                    if (floorMod != 0) {
                        str5 = " (" + host(strArr[floorMod]) + ")";
                    }
                    throw new IOException("ответ " + responseCode + str5);
                }
                if (responseCode == 200) {
                    long j = jArr[0];
                    if (j > 0) {
                        this.done.addAndGet(-j);
                        jArr[0] = 0;
                        messageDigest.reset();
                    }
                }
                if (floorMod > 0 && looksLikePage(open)) {
                    throw new IOException("зеркало " + host(strArr[floorMod]) + " вернуло страницу вместо файла");
                }
                byte[] bArr = new byte[1048576];
                long j2 = jArr[0];
                InputStream inputStream = open.getInputStream();
                try {
                    RandomAccessFile randomAccessFile = new RandomAccessFile(file, "rw");
                    try {
                        randomAccessFile.seek(piece.offset + jArr[0]);
                        while (jArr[0] < piece.size && (read = inputStream.read(bArr, 0, (int) Math.min(1048576, piece.size - jArr[0]))) > 0) {
                            if (this.stop.get()) {
                                throw new IOException("остановлено");
                            }
                            randomAccessFile.write(bArr, 0, read);
                            messageDigest.update(bArr, 0, read);
                            long j3 = read;
                            jArr[0] = jArr[0] + j3;
                            this.done.addAndGet(j3);
                            if (jArr[0] - j2 >= 67108864) {
                                randomAccessFile.getFD().sync();
                                j2 = jArr[0];
                                this.pos.put(Integer.valueOf(piece.idx), Long.valueOf(jArr[0]));
                                saveState();
                            }
                        }
                        randomAccessFile.getFD().sync();
                        randomAccessFile.close();
                        if (inputStream != null) {
                            inputStream.close();
                        }
                        if (jArr[0] < piece.size) {
                            throw new IOException("соединение оборвалось");
                        }
                    } finally {
                    }
                } finally {
                }
            }
        } finally {
            this.open.remove(open);
            open.disconnect();
        }
    }

    private synchronized void nextMirror() {
        this.mirror.incrementAndGet();
        this.probeAt = System.currentTimeMillis();
        this.probeDone = this.done.get();
    }

    private synchronized void probeSpeed() {
        String[] strArr;
        String str;
        if (!this.settled && this.probeAt != 0) {
            long currentTimeMillis = System.currentTimeMillis();
            long j = currentTimeMillis - this.probeAt;
            if (j < PROBE_MS) {
                return;
            }
            long max = (Math.max(0L, this.done.get() - this.probeDone) * 1000) / j;
            int i = this.mirror.get();
            String[] strArr2 = MIRRORS;
            int floorMod = Math.floorMod(i, strArr2.length);
            long[] jArr = this.mirrorRate;
            jArr[floorMod] = Math.max(jArr[floorMod], max);
            if (max >= FAST) {
                this.settled = true;
                return;
            }
            int i2 = floorMod + 1;
            int i3 = this.probed + 1;
            this.probed = i3;
            if (i3 >= strArr2.length) {
                this.settled = true;
                int i4 = 0;
                int i5 = floorMod;
                while (true) {
                    strArr = MIRRORS;
                    if (i4 >= strArr.length) {
                        break;
                    }
                    long[] jArr2 = this.mirrorRate;
                    if (jArr2[i4] > jArr2[i5]) {
                        i5 = i4;
                    }
                    i4++;
                }
                Listener listener = this.listener;
                if (i5 == 0) {
                    str = "GitHub напрямую";
                } else {
                    str = "зеркало " + host(strArr[i5]);
                }
                listener.onStatus("Источники проверены, качаю через " + str + " — он быстрее остальных (" + String.format(Locale.ROOT, "%.1f", Double.valueOf(this.mirrorRate[i5] / 1000000.0d)).replace('.', ',') + " МБ/с)");
                if (i5 == floorMod) {
                    return;
                } else {
                    i2 = i5;
                }
            }
            this.mirror.set(i2);
            this.gen.incrementAndGet();
            this.probeAt = currentTimeMillis;
            this.probeDone = this.done.get();
            synchronized (this.open) {
                Iterator<HttpURLConnection> it = this.open.iterator();
                while (it.hasNext()) {
                    try {
                        it.next().disconnect();
                    } catch (Throwable unused) {
                    }
                }
            }
        }
    }

    private static boolean looksLikePage(HttpURLConnection httpURLConnection) {
        String contentType = httpURLConnection.getContentType();
        return contentType != null && contentType.toLowerCase(Locale.ROOT).startsWith("text/html");
    }

    private static HttpURLConnection open(String str, long j) throws IOException {
        for (int i = 0; i < 8; i++) {
            HttpURLConnection open = Channel.open(str);
            open.setInstanceFollowRedirects(false);
            open.setConnectTimeout(20000);
            open.setReadTimeout(45000);
            open.setRequestProperty("User-Agent", "StalkerMobile-NS/1.0");
            open.setRequestProperty("Accept", "application/octet-stream");
            if (j > 0) {
                open.setRequestProperty("Range", "bytes=" + j + "-");
            }
            int responseCode = open.getResponseCode();
            if (responseCode < 300 || responseCode >= 400) {
                return open;
            }
            String headerField = open.getHeaderField("Location");
            open.disconnect();
            if (headerField == null) {
                throw new IOException("переадресация без адреса");
            }
            str = new URL(new URL(str), headerField).toString();
        }
        throw new IOException("слишком много переадресаций");
    }

    private String hashRange(File file, long j, long j2, boolean z) throws Exception {
        MessageDigest messageDigest = MessageDigest.getInstance("SHA-256");
        hashInto(messageDigest, file, j, j2, z);
        return hex(messageDigest.digest());
    }

    private void hashInto(MessageDigest messageDigest, File file, long j, long j2, boolean z) throws IOException {
        byte[] bArr = new byte[1048576];
        RandomAccessFile randomAccessFile = new RandomAccessFile(file, "r");
        try {
            randomAccessFile.seek(j);
            while (j2 > 0) {
                if (this.stop.get()) {
                    throw new IOException("остановлено");
                }
                int read = randomAccessFile.read(bArr, 0, (int) Math.min(1048576, j2));
                if (read < 0) {
                    throw new IOException("файл короче ожидаемого");
                }
                messageDigest.update(bArr, 0, read);
                long j3 = read;
                j2 -= j3;
                if (z) {
                    this.done.addAndGet(j3);
                    progress(false);
                }
            }
            randomAccessFile.close();
        } catch (Throwable th) {
            try {
                randomAccessFile.close();
            } catch (Throwable th2) {
                th.addSuppressed(th2);
            }
            throw th;
        }
    }

    private synchronized void progress(boolean z) {
        long j;
        long currentTimeMillis = System.currentTimeMillis();
        long j2 = this.done.get();
        if (z || currentTimeMillis - this.speedAt >= 500) {
            long j3 = this.speedAt;
            if (currentTimeMillis - j3 >= 2000) {
                long j4 = j2 - this.speedDone;
                if (j3 != 0 && j4 >= 0) {
                    long j5 = this.speed;
                    long j6 = j4 * 1000;
                    long j7 = currentTimeMillis - j3;
                    j = j5 == 0 ? j6 / j7 : (j5 + (j6 / j7)) / 2;
                    this.speed = j;
                    this.speedAt = currentTimeMillis;
                    this.speedDone = j2;
                }
                j = 0;
                this.speed = j;
                this.speedAt = currentTimeMillis;
                this.speedDone = j2;
            }
            this.listener.onProgress(this.current, Math.max(0L, j2), TOTAL, this.speed);
        }
    }

    private void loadState() {
        try {
            File file = new File(this.dir, STATE);
            if (file.isFile()) {
                int min = (int) Math.min(file.length(), 65536L);
                byte[] bArr = new byte[min];
                FileInputStream fileInputStream = new FileInputStream(file);
                int i = 0;
                while (i < min) {
                    try {
                        int read = fileInputStream.read(bArr, i, min - i);
                        if (read <= 0) {
                            break;
                        } else {
                            i += read;
                        }
                    } finally {
                    }
                }
                fileInputStream.close();
                JSONObject jSONObject = new JSONObject(new String(bArr, StandardCharsets.UTF_8));
                if (BASE_SHA[0].equals(jSONObject.optString("v"))) {
                    JSONArray optJSONArray = jSONObject.optJSONArray("ok");
                    if (optJSONArray != null) {
                        for (int i2 = 0; i2 < optJSONArray.length(); i2++) {
                            this.ok.add(Integer.valueOf(optJSONArray.getInt(i2)));
                        }
                    }
                    JSONObject optJSONObject = jSONObject.optJSONObject("pos");
                    if (optJSONObject != null) {
                        Iterator<String> keys = optJSONObject.keys();
                        while (keys.hasNext()) {
                            String next = keys.next();
                            this.pos.put(Integer.valueOf(Integer.parseInt(next)), Long.valueOf(optJSONObject.getLong(next)));
                        }
                    }
                }
            }
        } catch (Exception unused) {
            this.ok.clear();
            this.pos.clear();
        }
    }

    private synchronized void saveState() {
        try {
            JSONObject jSONObject = new JSONObject();
            jSONObject.put("v", BASE_SHA[0]);
            JSONArray jSONArray = new JSONArray();
            synchronized (this.ok) {
                Iterator<Integer> it = this.ok.iterator();
                while (it.hasNext()) {
                    jSONArray.put(it.next().intValue());
                }
            }
            jSONObject.put("ok", jSONArray);
            JSONObject jSONObject2 = new JSONObject();
            synchronized (this.pos) {
                for (Map.Entry<Integer, Long> entry : this.pos.entrySet()) {
                    jSONObject2.put(String.valueOf(entry.getKey()), entry.getValue());
                }
            }
            jSONObject.put("pos", jSONObject2);
            File file = new File(this.dir, ".download_ns_github.json.tmp");
            FileOutputStream fileOutputStream = new FileOutputStream(file);
            try {
                fileOutputStream.write(jSONObject.toString().getBytes(StandardCharsets.UTF_8));
                fileOutputStream.getFD().sync();
                fileOutputStream.close();
                file.renameTo(new File(this.dir, STATE));
            } finally {
            }
        } catch (Exception unused) {
        }
    }

    private static String host(String str) {
        return str.replace("https://", "").replace("/", "");
    }

    private static String hex(byte[] bArr) {
        StringBuilder sb = new StringBuilder(bArr.length * 2);
        for (byte b : bArr) {
            sb.append(String.format(Locale.ROOT, "%02x", Integer.valueOf(b & 255)));
        }
        return sb.toString();
    }

    private static String gb(long j) {
        return String.format(Locale.ROOT, "%.1f", Double.valueOf(j / 1.0E9d)).replace('.', ',');
    }
}
