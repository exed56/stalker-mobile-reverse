package ru.stalker.soc;

import android.content.Context;
import android.os.SystemClock;
import java.io.ByteArrayOutputStream;
import java.io.DataInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.InetAddress;
import java.net.InetSocketAddress;
import java.net.ServerSocket;
import java.net.Socket;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.util.ArrayDeque;
import java.util.Arrays;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Locale;
import java.util.Map;
import java.util.concurrent.atomic.AtomicLong;
import java.util.function.BooleanSupplier;

/* loaded from: classes2.dex */
final class CoopTunnel {
    private static final long DENIED_GIVE_UP_MS = 60000;
    static final int ENGINE_PORT = 5446;
    private static final long HOST_PING_MS = 30000;
    private static final long RESUME_MS = 18000;
    private static final int RING_GUEST = 524288;
    private static final int RING_HOST = 1572864;
    private static final long U32 = 4294967295L;
    private volatile boolean awayClosed;
    private OutputStream curOut;
    private volatile int drops;
    private volatile boolean flowing;
    private final int guestPort;
    private final boolean host;
    private volatile OutputStream hostOut;
    private long incomingAt;
    private final String key;
    private volatile long lastDown;
    private final Listener listener;
    private ServerSocket local;
    private long maxIncomingGap;
    String player;
    private volatile Socket relay;
    private final String relayHost;
    private final int relayPort;
    private final String room;
    private long sampleAt;
    private long sampleDown;
    private long sampleUp;
    private volatile boolean stopped;
    BooleanSupplier ready = new BooleanSupplier() { // from class: ru.stalker.soc.CoopTunnel$$ExternalSyntheticLambda1
        @Override // java.util.function.BooleanSupplier
        public final boolean getAsBoolean() {
            return CoopTunnel.lambda$new$0();
        }
    };
    BooleanSupplier away = new BooleanSupplier() { // from class: ru.stalker.soc.CoopTunnel$$ExternalSyntheticLambda2
        @Override // java.util.function.BooleanSupplier
        public final boolean getAsBoolean() {
            return CoopTunnel.lambda$new$1();
        }
    };
    private final Map<Integer, Socket> channels = new HashMap();
    private final Map<Integer, ByteArrayOutputStream> pending = new HashMap();
    private final Map<Integer, Chan> chanState = new HashMap();
    private final Object outLock = new Object();
    private final AtomicLong up = new AtomicLong();
    private final AtomicLong down = new AtomicLong();

    interface Listener {
        void onState(String str, int i);
    }

    static /* synthetic */ boolean lambda$new$0() {
        return true;
    }

    static /* synthetic */ boolean lambda$new$1() {
        return false;
    }

    static int guestPort(Context context) {
        return context.getPackageName().endsWith(".guest2") ? 5448 : 5447;
    }

    /* JADX INFO: Access modifiers changed from: private */
    static final class Ring {
        private final int cap;
        private long len;
        private final ArrayDeque<byte[]> parts = new ArrayDeque<>();

        Ring(int i) {
            this.cap = i;
        }

        void push(byte[] bArr, int i, int i2) {
            if (i2 <= 0) {
                return;
            }
            this.parts.addLast(Arrays.copyOfRange(bArr, i, i + i2));
            this.len += i2;
            while (this.parts.size() > 1 && this.len - this.parts.peekFirst().length >= this.cap) {
                this.len -= this.parts.pollFirst().length;
            }
        }

        void clear() {
            this.parts.clear();
            this.len = 0L;
        }

        byte[] tail(long j) {
            if (j > this.len) {
                return null;
            }
            int i = (int) j;
            byte[] bArr = new byte[i];
            Iterator<byte[]> descendingIterator = this.parts.descendingIterator();
            while (i > 0 && descendingIterator.hasNext()) {
                byte[] next = descendingIterator.next();
                int min = Math.min(i, next.length);
                i -= min;
                System.arraycopy(next, next.length - min, bArr, i, min);
            }
            return bArr;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    static final class Chan {
        long recv;
        final Ring ring;
        long sent;

        private Chan() {
            this.ring = new Ring(CoopTunnel.RING_HOST);
        }
    }

    CoopTunnel(Context context, boolean z, String str, int i, String str2, String str3, Listener listener) {
        this.guestPort = guestPort(context);
        this.host = z;
        this.relayHost = str;
        this.relayPort = i;
        this.room = str2;
        this.key = str3 == null ? "-" : str3;
        this.listener = listener;
    }

    void start() {
        Thread thread = new Thread(this.host ? new Runnable() { // from class: ru.stalker.soc.CoopTunnel$$ExternalSyntheticLambda5
            @Override // java.lang.Runnable
            public final void run() {
                CoopTunnel.this.runHost();
            }
        } : new Runnable() { // from class: ru.stalker.soc.CoopTunnel$$ExternalSyntheticLambda6
            @Override // java.lang.Runnable
            public final void run() {
                CoopTunnel.this.runGuest();
            }
        }, "coop-tunnel");
        thread.setDaemon(true);
        thread.start();
    }

    void stop() {
        this.stopped = true;
        close(this.relay);
        try {
            ServerSocket serverSocket = this.local;
            if (serverSocket != null) {
                serverSocket.close();
            }
        } catch (IOException unused) {
        }
        dropAllChannels();
    }

    private void dropAllChannels() {
        synchronized (this.channels) {
            Iterator<Socket> it = this.channels.values().iterator();
            while (it.hasNext()) {
                close(it.next());
            }
            this.channels.clear();
            this.pending.clear();
            this.chanState.clear();
        }
    }

    long quietMs() {
        if (this.flowing) {
            return SystemClock.elapsedRealtime() - this.lastDown;
        }
        return 0L;
    }

    String stats() {
        return String.format(Locale.ROOT, "к пересылке %.1f КБ, от пересылки %.1f КБ, обрывов %d, каналов %d", Float.valueOf(this.up.get() / 1024.0f), Float.valueOf(this.down.get() / 1024.0f), Integer.valueOf(this.drops), Integer.valueOf(channelCount()));
    }

    private void sampleIncoming(long j) {
        synchronized (this) {
            if (this.sampleAt == 0) {
                this.incomingAt = j;
                this.sampleAt = j;
                this.sampleUp = this.up.get();
                this.sampleDown = this.down.get();
                return;
            }
            this.maxIncomingGap = Math.max(this.maxIncomingGap, j - this.incomingAt);
            this.incomingAt = j;
            long j2 = j - this.sampleAt;
            if (j2 < 15000) {
                return;
            }
            long j3 = this.up.get();
            long j4 = this.down.get();
            long j5 = j3 - this.sampleUp;
            long j6 = j4 - this.sampleDown;
            this.sampleUp = j3;
            this.sampleDown = j4;
            this.sampleAt = j;
            long j7 = this.maxIncomingGap;
            this.maxIncomingGap = 0L;
            Locale locale = Locale.ROOT;
            String str = this.host ? "командир" : "боец";
            Double valueOf = Double.valueOf(j2 / 1000.0d);
            double d = j2 * 1024;
            CoopLog.ev(String.format(locale, "%s: за %.1f с к пересылке %.1f КБ/с, от пересылки %.1f КБ/с; самый долгий промежуток между входящими данными %d мс", str, valueOf, Double.valueOf((j5 * 1000.0d) / d), Double.valueOf((j6 * 1000.0d) / d), Long.valueOf(j7)));
        }
    }

    private void state(String str, int i) {
        Listener listener = this.listener;
        if (listener != null) {
            listener.onState(str, i);
        }
    }

    private static void close(Socket socket) {
        if (socket != null) {
            try {
                socket.close();
            } catch (IOException unused) {
            }
        }
    }

    private Socket openRelay(String str) throws IOException {
        return openRelay(str, null);
    }

    private Socket openRelay(String str, String str2) throws IOException {
        Socket socket = new Socket();
        long elapsedRealtime = SystemClock.elapsedRealtime();
        try {
            socket.connect(new InetSocketAddress(this.relayHost, this.relayPort), 8000);
            socket.setTcpNoDelay(true);
            String playerMark = "JOIN".equals(str) ? playerMark() : null;
            String str3 = "";
            if (playerMark != null) {
                if (str2 != null) {
                    str3 = " " + str2;
                }
                str3 = " " + playerMark + str3;
            } else if ("HOST".equals(str) && str2 != null) {
                str3 = " " + str2;
            }
            socket.getOutputStream().write((str + " " + this.room + " " + this.key + str3 + "\n").getBytes(StandardCharsets.UTF_8));
            CoopLog.ev("пересылка: соединение " + str + " за " + (SystemClock.elapsedRealtime() - elapsedRealtime) + " мс, " + String.valueOf(socket.getInetAddress()));
            return socket;
        } catch (IOException e) {
            CoopLog.ev("пересылка " + this.relayHost + ":" + this.relayPort + ": нет соединения (" + str + "), " + String.valueOf(e));
            close(socket);
            throw e;
        }
    }

    private String playerMark() {
        String str = this.player;
        if (str != null && !str.isEmpty()) {
            try {
                byte[] digest = MessageDigest.getInstance("SHA-256").digest(("stalker-coop:" + this.room + ":" + this.player).getBytes(StandardCharsets.UTF_8));
                StringBuilder sb = new StringBuilder();
                for (int i = 0; i < 8; i++) {
                    sb.append(String.format(Locale.ROOT, "%02x", Integer.valueOf(digest[i] & 255)));
                }
                return sb.toString();
            } catch (Exception unused) {
            }
        }
        return null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void runHost() {
        long j;
        long j2;
        while (true) {
            j = 1000;
            if (this.stopped || this.ready.getAsBoolean()) {
                break;
            }
            state("Загружаем Зону — отряд откроется после загрузки", 0);
            sleep(1000L);
        }
        Thread thread = new Thread(new Runnable() { // from class: ru.stalker.soc.CoopTunnel$$ExternalSyntheticLambda4
            @Override // java.lang.Runnable
            public final void run() {
                CoopTunnel.this.hostPing();
            }
        }, "coop-ping");
        thread.setDaemon(true);
        thread.start();
        int i = 0;
        long j3 = 0;
        long j4 = 0;
        while (!this.stopped) {
            if (this.away.getAsBoolean()) {
                CoopLog.ev("командир: игра свёрнута надолго — отряд не открыт на пересылке до возврата");
                while (!this.stopped && this.away.getAsBoolean()) {
                    state("Игра свёрнута — отряд откроется, когда командир вернётся", 0);
                    sleep(j);
                }
                if (this.stopped) {
                    return;
                } else {
                    CoopLog.ev("командир вернулся в игру — открываем отряд снова");
                }
            }
            try {
                try {
                    this.relay = openRelay("HOST", j3 > 0 ? "v2r" : "v2");
                    try {
                        DataInputStream dataInputStream = new DataInputStream(this.relay.getInputStream());
                        OutputStream outputStream = this.relay.getOutputStream();
                        if (j3 > 0) {
                            resumeHost(this.relay, dataInputStream, outputStream);
                            j3 = 0;
                        } else {
                            synchronized (this.outLock) {
                                this.curOut = outputStream;
                            }
                            CoopLog.ev("командир: отряд открыт на пересылке");
                            state("Отряд открыт — ждём бойцов", channelCount());
                        }
                        this.hostOut = outputStream;
                        boolean z = true;
                        while (!this.stopped) {
                            int readUnsignedByte = dataInputStream.readUnsignedByte();
                            if (z && readUnsignedByte == 68) {
                                throw new DeniedException();
                            }
                            try {
                                int readUnsignedByte2 = dataInputStream.readUnsignedByte();
                                byte[] bArr = new byte[dataInputStream.readUnsignedShort()];
                                dataInputStream.readFully(bArr);
                                hostFrame(readUnsignedByte, readUnsignedByte2, bArr);
                                z = false;
                                j4 = 0;
                            } catch (IOException e) {
                                e = e;
                                i = 0;
                                j4 = 0;
                                synchronized (this.outLock) {
                                    this.curOut = null;
                                }
                                this.hostOut = null;
                                if (!this.stopped) {
                                    if (e instanceof DeniedException) {
                                        long elapsedRealtime = SystemClock.elapsedRealtime();
                                        if (j4 == 0) {
                                            CoopLog.ev("командир: пересылка не пускает в отряд (DENIED) — отряд распущен на сайте?");
                                            j4 = elapsedRealtime;
                                        }
                                        if (elapsedRealtime - j4 >= DENIED_GIVE_UP_MS) {
                                            CoopLog.ev("командир: пересылка не пускает 60 с — отряд закрыт, больше не подключаемся");
                                            dropAllChannels();
                                            state("Бой закрыт на сервере — вернитесь в лаунчер", 0);
                                        } else {
                                            dropAllChannels();
                                            state("Нет связи с сервером отряда — переподключаемся", 0);
                                            sleep(5000L);
                                        }
                                    } else if (this.awayClosed) {
                                        this.awayClosed = false;
                                        dropAllChannels();
                                    } else {
                                        this.drops++;
                                        long elapsedRealtime2 = SystemClock.elapsedRealtime();
                                        if (channelCount() <= 0 && !hasPending()) {
                                            j2 = j;
                                            i++;
                                            CoopLog.ev("командир: обрыв пересылки (" + String.valueOf(e) + "), бойцов было " + channelCount() + ", попытка " + i);
                                            dropAllChannels();
                                            state("Нет связи с сервером отряда — переподключаемся", 0);
                                            sleep(Math.min(10000L, ((long) i) * j2));
                                            close(this.relay);
                                            j3 = 0;
                                            j = j2;
                                        }
                                        if (j3 == 0) {
                                            String valueOf = String.valueOf(e);
                                            int channelCount = channelCount();
                                            StringBuilder sb = new StringBuilder();
                                            j2 = j;
                                            sb.append("командир: обрыв пересылки (");
                                            sb.append(valueOf);
                                            sb.append("), бойцов ");
                                            sb.append(channelCount);
                                            sb.append(" — держим каналы и возвращаемся");
                                            CoopLog.ev(sb.toString());
                                            j3 = elapsedRealtime2;
                                        } else {
                                            j2 = j;
                                        }
                                        if (elapsedRealtime2 - j3 < RESUME_MS) {
                                            state("Нет связи с сервером отряда — восстанавливаем, игра на паузе", channelCount());
                                            sleep(j2);
                                            j = j2;
                                        } else {
                                            CoopLog.ev("командир: вернуться за 18 с не вышло — отряд начинается заново");
                                            i++;
                                            CoopLog.ev("командир: обрыв пересылки (" + String.valueOf(e) + "), бойцов было " + channelCount() + ", попытка " + i);
                                            dropAllChannels();
                                            state("Нет связи с сервером отряда — переподключаемся", 0);
                                            sleep(Math.min(10000L, ((long) i) * j2));
                                            close(this.relay);
                                            j3 = 0;
                                            j = j2;
                                        }
                                    }
                                    close(this.relay);
                                    j3 = 0;
                                }
                                return;
                            }
                        }
                        close(this.relay);
                        j2 = j;
                        i = 0;
                    } catch (IOException e2) {
                        e = e2;
                        i = 0;
                    }
                } finally {
                    close(this.relay);
                }
            } catch (IOException e3) {
                e = e3;
            }
            j = j2;
        }
    }

    private boolean hasPending() {
        boolean z;
        synchronized (this.channels) {
            z = !this.pending.isEmpty();
        }
        return z;
    }

    private void hostFrame(int i, int i2, byte[] bArr) {
        Socket remove;
        Socket socket;
        if (i == 1) {
            CoopLog.ev("командир: боец подключился, канал " + i2);
            openChannel(i2);
            return;
        }
        if (i != 2) {
            if (i == 3) {
                synchronized (this.channels) {
                    remove = this.channels.remove(Integer.valueOf(i2));
                    this.pending.remove(Integer.valueOf(i2));
                    this.chanState.remove(Integer.valueOf(i2));
                }
                close(remove);
                CoopLog.ev("командир: боец ушёл с пересылки, канал " + i2);
                state("Боец вышел из отряда", channelCount());
                return;
            }
            return;
        }
        this.down.addAndGet(bArr.length);
        if (bArr.length > 0) {
            sampleIncoming(SystemClock.elapsedRealtime());
        }
        synchronized (this.channels) {
            Chan chan = this.chanState.get(Integer.valueOf(i2));
            if (chan != null) {
                chan.recv = (chan.recv + bArr.length) & U32;
            }
            socket = this.channels.get(Integer.valueOf(i2));
            ByteArrayOutputStream byteArrayOutputStream = this.pending.get(Integer.valueOf(i2));
            if (socket == null && byteArrayOutputStream != null) {
                byteArrayOutputStream.write(bArr, 0, bArr.length);
            }
        }
        if (socket != null) {
            try {
                socket.getOutputStream().write(bArr);
            } catch (IOException unused) {
                closeChannel(i2, socket, null);
            }
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:68:0x01f1  */
    /* JADX WARN: Removed duplicated region for block: B:71:0x0223 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:85:0x01f4  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private void resumeHost(java.net.Socket r27, java.io.DataInputStream r28, java.io.OutputStream r29) throws java.io.IOException {
        /*
            Method dump skipped, instructions count: 568
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.soc.CoopTunnel.resumeHost(java.net.Socket, java.io.DataInputStream, java.io.OutputStream):void");
    }

    private void sendData(int i, Chan chan, byte[] bArr, int i2) {
        synchronized (this.outLock) {
            chan.sent = (chan.sent + i2) & U32;
            chan.ring.push(bArr, 0, i2);
            if (this.curOut == null) {
                return;
            }
            try {
                byte[] bArr2 = new byte[i2 + 4];
                bArr2[0] = 2;
                bArr2[1] = (byte) i;
                bArr2[2] = (byte) (i2 >> 8);
                bArr2[3] = (byte) i2;
                System.arraycopy(bArr, 0, bArr2, 4, i2);
                this.curOut.write(bArr2);
            } catch (IOException unused) {
                this.curOut = null;
                close(this.relay);
            }
        }
    }

    private void sendCtl(byte[] bArr) {
        synchronized (this.outLock) {
            OutputStream outputStream = this.curOut;
            if (outputStream == null) {
                return;
            }
            try {
                outputStream.write(bArr);
            } catch (IOException unused) {
                this.curOut = null;
                close(this.relay);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void hostPing() {
        boolean z;
        long elapsedRealtime = SystemClock.elapsedRealtime();
        while (!this.stopped) {
            sleep(1000L);
            if (this.hostOut != null) {
                synchronized (this.channels) {
                    z = this.channels.isEmpty() && this.pending.isEmpty();
                }
                if (z && this.away.getAsBoolean()) {
                    CoopLog.ev("командир: игра свёрнута надолго, бойцов нет — снимаем отряд с пересылки");
                    this.awayClosed = true;
                    this.hostOut = null;
                    close(this.relay);
                } else {
                    long elapsedRealtime2 = SystemClock.elapsedRealtime();
                    if (elapsedRealtime2 - elapsedRealtime >= HOST_PING_MS) {
                        sendCtl(new byte[]{4, 0, 0, 0});
                        elapsedRealtime = elapsedRealtime2;
                    }
                }
            }
        }
    }

    private int channelCount() {
        int size;
        synchronized (this.channels) {
            size = this.channels.size();
        }
        return size;
    }

    private void openChannel(final int i) {
        final ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        final Chan chan = new Chan();
        synchronized (this.channels) {
            this.pending.put(Integer.valueOf(i), byteArrayOutputStream);
            this.chanState.put(Integer.valueOf(i), chan);
        }
        new Thread(new Runnable() { // from class: ru.stalker.soc.CoopTunnel$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                CoopTunnel.this.m7791lambda$openChannel$2$rustalkersocCoopTunnel(i, byteArrayOutputStream, chan);
            }
        }, "coop-chan-" + i).start();
    }

    /* JADX WARN: Code restructure failed: missing block: B:22:0x0040, code lost:
    
        ru.stalker.soc.CoopLog.ev("канал " + r13 + ": движок командира не принял бойца за " + r4 + " попыток");
        closeChannel(r13, null, r14);
     */
    /* JADX WARN: Code restructure failed: missing block: B:23:0x0061, code lost:
    
        return;
     */
    /* renamed from: lambda$openChannel$2$ru-stalker-soc-CoopTunnel, reason: not valid java name */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    /* synthetic */ void m7791lambda$openChannel$2$rustalkersocCoopTunnel(int r13, java.io.ByteArrayOutputStream r14, ru.stalker.soc.CoopTunnel.Chan r15) {
        /*
            Method dump skipped, instructions count: 313
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.soc.CoopTunnel.m7791lambda$openChannel$2$rustalkersocCoopTunnel(int, java.io.ByteArrayOutputStream, ru.stalker.soc.CoopTunnel$Chan):void");
    }

    /* JADX WARN: Code restructure failed: missing block: B:22:0x001e, code lost:
    
        if (r5.pending.get(java.lang.Integer.valueOf(r6)) == r8) goto L11;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private void closeChannel(int r6, java.net.Socket r7, java.io.ByteArrayOutputStream r8) {
        /*
            r5 = this;
            java.util.Map<java.lang.Integer, java.net.Socket> r0 = r5.channels
            monitor-enter(r0)
            r1 = 1
            r2 = 0
            if (r7 == 0) goto L14
            java.util.Map<java.lang.Integer, java.net.Socket> r8 = r5.channels     // Catch: java.lang.Throwable -> L59
            java.lang.Integer r3 = java.lang.Integer.valueOf(r6)     // Catch: java.lang.Throwable -> L59
            java.lang.Object r8 = r8.get(r3)     // Catch: java.lang.Throwable -> L59
            if (r8 != r7) goto L22
            goto L20
        L14:
            java.util.Map<java.lang.Integer, java.io.ByteArrayOutputStream> r3 = r5.pending     // Catch: java.lang.Throwable -> L59
            java.lang.Integer r4 = java.lang.Integer.valueOf(r6)     // Catch: java.lang.Throwable -> L59
            java.lang.Object r3 = r3.get(r4)     // Catch: java.lang.Throwable -> L59
            if (r3 != r8) goto L22
        L20:
            r8 = r1
            goto L23
        L22:
            r8 = r2
        L23:
            if (r8 == 0) goto L40
            java.util.Map<java.lang.Integer, java.net.Socket> r3 = r5.channels     // Catch: java.lang.Throwable -> L59
            java.lang.Integer r4 = java.lang.Integer.valueOf(r6)     // Catch: java.lang.Throwable -> L59
            r3.remove(r4)     // Catch: java.lang.Throwable -> L59
            java.util.Map<java.lang.Integer, java.io.ByteArrayOutputStream> r3 = r5.pending     // Catch: java.lang.Throwable -> L59
            java.lang.Integer r4 = java.lang.Integer.valueOf(r6)     // Catch: java.lang.Throwable -> L59
            r3.remove(r4)     // Catch: java.lang.Throwable -> L59
            java.util.Map<java.lang.Integer, ru.stalker.soc.CoopTunnel$Chan> r3 = r5.chanState     // Catch: java.lang.Throwable -> L59
            java.lang.Integer r4 = java.lang.Integer.valueOf(r6)     // Catch: java.lang.Throwable -> L59
            r3.remove(r4)     // Catch: java.lang.Throwable -> L59
        L40:
            monitor-exit(r0)     // Catch: java.lang.Throwable -> L59
            close(r7)
            if (r8 != 0) goto L47
            return
        L47:
            byte r6 = (byte) r6
            r7 = 4
            byte[] r7 = new byte[r7]
            r8 = 3
            r7[r2] = r8
            r7[r1] = r6
            r6 = 2
            r7[r6] = r2
            r7[r8] = r2
            r5.sendCtl(r7)
            return
        L59:
            r6 = move-exception
            monitor-exit(r0)     // Catch: java.lang.Throwable -> L59
            throw r6
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.soc.CoopTunnel.closeChannel(int, java.net.Socket, java.io.ByteArrayOutputStream):void");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void runGuest() {
        try {
            ServerSocket serverSocket = new ServerSocket();
            this.local = serverSocket;
            serverSocket.setReuseAddress(true);
            this.local.bind(new InetSocketAddress(InetAddress.getByName("127.0.0.1"), this.guestPort));
            CoopLog.ev("боец: порт туннеля " + this.guestPort + " открыт");
            state("Ждём игру", 0);
            while (!this.stopped) {
                Socket socket = null;
                try {
                    socket = this.local.accept();
                    socket.setTcpNoDelay(true);
                    CoopLog.ev("боец: движок подключился к туннелю");
                    serveEngine(socket);
                } catch (IOException e) {
                    if (!this.stopped) {
                        this.drops++;
                        CoopLog.ev("боец: сбой туннеля: " + String.valueOf(e));
                        state("Нет связи с сервером отряда", 0);
                    }
                    sleep(1000L);
                }
                close(socket);
            }
        } catch (IOException e2) {
            CoopLog.ev("боец: порт туннеля " + this.guestPort + " не открылся: " + String.valueOf(e2));
            state("Не удалось открыть порт отряда", 0);
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:43:0x0132, code lost:
    
        r30.flowing = r23 ? 1 : 0;
        r30.down.addAndGet(r5);
        sampleIncoming(r30.lastDown);
        r21 = r21 + r5;
        r10.write(r0, r20, r9);
     */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Removed duplicated region for block: B:56:0x019a  */
    /* JADX WARN: Removed duplicated region for block: B:59:0x01c9  */
    /* JADX WARN: Removed duplicated region for block: B:90:0x019d  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private void serveEngine(final java.net.Socket r31) throws java.io.IOException {
        /*
            Method dump skipped, instructions count: 550
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.soc.CoopTunnel.serveEngine(java.net.Socket):void");
    }

    /* renamed from: lambda$serveEngine$3$ru-stalker-soc-CoopTunnel, reason: not valid java name */
    /* synthetic */ void m7792lambda$serveEngine$3$rustalkersocCoopTunnel(Socket socket, Object obj, boolean[] zArr, ByteArrayOutputStream byteArrayOutputStream, long[] jArr, Ring ring, Socket[] socketArr) {
        byte[] bArr = new byte[16384];
        try {
            InputStream inputStream = socket.getInputStream();
            while (true) {
                int read = inputStream.read(bArr);
                if (read <= 0) {
                    break;
                }
                long j = read;
                this.up.addAndGet(j);
                synchronized (obj) {
                    if (!zArr[0]) {
                        byteArrayOutputStream.write(bArr, 0, read);
                    }
                    jArr[0] = U32 & (jArr[0] + j);
                    ring.push(bArr, 0, read);
                    Socket socket2 = socketArr[0];
                    if (socket2 != null) {
                        try {
                            socket2.getOutputStream().write(bArr, 0, read);
                        } catch (IOException unused) {
                        }
                    }
                }
            }
        } catch (IOException unused2) {
        }
        close(socket);
        synchronized (obj) {
            close(socketArr[0]);
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:22:0x0060, code lost:
    
        r0 = r17.tail((r15[0] - r6) & ru.stalker.soc.CoopTunnel.U32);
     */
    /* JADX WARN: Code restructure failed: missing block: B:23:0x0064, code lost:
    
        if (r0 != null) goto L22;
     */
    /* JADX WARN: Code restructure failed: missing block: B:24:0x0066, code lost:
    
        ru.stalker.soc.CoopLog.ev("боец: вернуться в канал нельзя — нужного куска уже нет");
        close(r5);
     */
    /* JADX WARN: Code restructure failed: missing block: B:26:0x006f, code lost:
    
        return null;
     */
    /* JADX WARN: Code restructure failed: missing block: B:28:0x0070, code lost:
    
        r5.getOutputStream().write(r0);
        r14[0] = r5;
     */
    /* JADX WARN: Code restructure failed: missing block: B:30:0x007a, code lost:
    
        ru.stalker.soc.CoopLog.ev("боец: вернулся в свой канал через " + (android.os.SystemClock.elapsedRealtime() - r1) + " мс");
     */
    /* JADX WARN: Code restructure failed: missing block: B:31:0x0098, code lost:
    
        return r5;
     */
    /* JADX WARN: Code restructure failed: missing block: B:69:0x00df, code lost:
    
        ru.stalker.soc.CoopLog.ev("боец: вернуться в канал за 18 с не вышло");
     */
    /* JADX WARN: Code restructure failed: missing block: B:70:0x00e4, code lost:
    
        return null;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private java.net.Socket resumeGuest(java.lang.Object r13, java.net.Socket[] r14, long[] r15, long[] r16, ru.stalker.soc.CoopTunnel.Ring r17) {
        /*
            r12 = this;
            long r1 = android.os.SystemClock.elapsedRealtime()
            java.lang.String r0 = "Нет связи с сервером отряда — восстанавливаем"
            r3 = 0
            r12.state(r0, r3)
        La:
            boolean r0 = r12.stopped
            r4 = 0
            if (r0 != 0) goto Ldf
            long r5 = android.os.SystemClock.elapsedRealtime()
            long r5 = r5 - r1
            r7 = 18000(0x4650, double:8.893E-320)
            int r0 = (r5 > r7 ? 1 : (r5 == r7 ? 0 : -1))
            if (r0 >= 0) goto Ldf
            monitor-enter(r13)     // Catch: java.lang.Throwable -> Ld3
            r5 = r16[r3]     // Catch: java.lang.Throwable -> Lcc
            monitor-exit(r13)     // Catch: java.lang.Throwable -> Lcc
            java.lang.String r0 = "JOIN"
            java.lang.StringBuilder r7 = new java.lang.StringBuilder     // Catch: java.lang.Throwable -> Ld3 java.lang.Throwable -> Ld3
            r7.<init>()     // Catch: java.lang.Throwable -> Ld3 java.lang.Throwable -> Ld3
            java.lang.String r8 = "v2r "
            r7.append(r8)     // Catch: java.lang.Throwable -> Ld3 java.lang.Throwable -> Ld3
            r7.append(r5)     // Catch: java.lang.Throwable -> Ld3 java.lang.Throwable -> Ld3
            java.lang.String r5 = r7.toString()     // Catch: java.lang.Throwable -> Ld3 java.lang.Throwable -> Ld3
            java.net.Socket r5 = r12.openRelay(r0, r5)     // Catch: java.lang.Throwable -> Ld3 java.lang.Throwable -> Ld3
            java.io.InputStream r0 = r5.getInputStream()     // Catch: java.lang.Throwable -> Lc8
            java.lang.String r0 = readLine(r0)     // Catch: java.lang.Throwable -> Lc8
            java.lang.String r6 = "OK "
            boolean r6 = r0.startsWith(r6)     // Catch: java.lang.Throwable -> Lc8
            if (r6 == 0) goto La0
            r6 = 3
            java.lang.String r0 = r0.substring(r6)     // Catch: java.lang.Throwable -> Lc8
            java.lang.String r0 = r0.trim()     // Catch: java.lang.Throwable -> Lc8
            long r6 = java.lang.Long.parseLong(r0)     // Catch: java.lang.Throwable -> Lc8
            r8 = 4294967295(0xffffffff, double:2.1219957905E-314)
            long r6 = r6 & r8
            monitor-enter(r13)     // Catch: java.lang.Throwable -> Lc8
            r10 = r15[r3]     // Catch: java.lang.Throwable -> L9b
            long r10 = r10 - r6
            long r6 = r10 & r8
            r8 = r17
            byte[] r0 = r8.tail(r6)     // Catch: java.lang.Throwable -> L99
            if (r0 != 0) goto L70
            java.lang.String r0 = "боец: вернуться в канал нельзя — нужного куска уже нет"
            ru.stalker.soc.CoopLog.ev(r0)     // Catch: java.lang.Throwable -> L99
            close(r5)     // Catch: java.lang.Throwable -> L99
            monitor-exit(r13)     // Catch: java.lang.Throwable -> L99
            return r4
        L70:
            java.io.OutputStream r4 = r5.getOutputStream()     // Catch: java.lang.Throwable -> L99
            r4.write(r0)     // Catch: java.lang.Throwable -> L99
            r14[r3] = r5     // Catch: java.lang.Throwable -> L99
            monitor-exit(r13)     // Catch: java.lang.Throwable -> L99
            long r6 = android.os.SystemClock.elapsedRealtime()     // Catch: java.lang.Throwable -> Lca
            long r6 = r6 - r1
            java.lang.StringBuilder r0 = new java.lang.StringBuilder     // Catch: java.lang.Throwable -> Lca
            r0.<init>()     // Catch: java.lang.Throwable -> Lca
            java.lang.String r4 = "боец: вернулся в свой канал через "
            r0.append(r4)     // Catch: java.lang.Throwable -> Lca
            r0.append(r6)     // Catch: java.lang.Throwable -> Lca
            java.lang.String r4 = " мс"
            r0.append(r4)     // Catch: java.lang.Throwable -> Lca
            java.lang.String r0 = r0.toString()     // Catch: java.lang.Throwable -> Lca
            ru.stalker.soc.CoopLog.ev(r0)     // Catch: java.lang.Throwable -> Lca
            return r5
        L99:
            r0 = move-exception
            goto L9e
        L9b:
            r0 = move-exception
            r8 = r17
        L9e:
            monitor-exit(r13)     // Catch: java.lang.Throwable -> L99
            throw r0     // Catch: java.lang.Throwable -> Lca java.lang.Throwable -> Lca
        La0:
            r8 = r17
            close(r5)     // Catch: java.lang.Throwable -> Lca java.lang.Throwable -> Lca
            java.lang.String r6 = "NOROOM"
            boolean r6 = r6.equals(r0)     // Catch: java.lang.Throwable -> Lca java.lang.Throwable -> Lca
            if (r6 != 0) goto Ld8
            boolean r6 = r0.isEmpty()     // Catch: java.lang.Throwable -> Lca java.lang.Throwable -> Lca
            if (r6 != 0) goto Ld8
            java.lang.StringBuilder r6 = new java.lang.StringBuilder     // Catch: java.lang.Throwable -> Lca java.lang.Throwable -> Lca
            r6.<init>()     // Catch: java.lang.Throwable -> Lca java.lang.Throwable -> Lca
            java.lang.String r7 = "боец: вернуться в канал нельзя: "
            r6.append(r7)     // Catch: java.lang.Throwable -> Lca java.lang.Throwable -> Lca
            r6.append(r0)     // Catch: java.lang.Throwable -> Lca java.lang.Throwable -> Lca
            java.lang.String r0 = r6.toString()     // Catch: java.lang.Throwable -> Lca java.lang.Throwable -> Lca
            ru.stalker.soc.CoopLog.ev(r0)     // Catch: java.lang.Throwable -> Lca java.lang.Throwable -> Lca
            return r4
        Lc8:
            r8 = r17
        Lca:
            r4 = r5
            goto Ld5
        Lcc:
            r0 = move-exception
            r8 = r17
        Lcf:
            monitor-exit(r13)     // Catch: java.lang.Throwable -> Ld1
            throw r0     // Catch: java.lang.Throwable -> Ld5
        Ld1:
            r0 = move-exception
            goto Lcf
        Ld3:
            r8 = r17
        Ld5:
            close(r4)
        Ld8:
            r4 = 1000(0x3e8, double:4.94E-321)
            sleep(r4)
            goto La
        Ldf:
            java.lang.String r13 = "боец: вернуться в канал за 18 с не вышло"
            ru.stalker.soc.CoopLog.ev(r13)
            return r4
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.soc.CoopTunnel.resumeGuest(java.lang.Object, java.net.Socket[], long[], long[], ru.stalker.soc.CoopTunnel$Ring):java.net.Socket");
    }

    private Socket joinRelay() throws IOException {
        Socket openRelay;
        String str = "";
        IOException iOException = null;
        int i = 0;
        while (true) {
            if (i >= 90 || this.stopped) {
                break;
            }
            try {
                openRelay = openRelay("JOIN", "v2");
                try {
                    str = readLine(openRelay.getInputStream());
                    if (i == 0 || !"NOROOM".equals(str)) {
                        CoopLog.ev("пересылка ответила бойцу: " + str + " (попытка " + (i + 1) + ")");
                    }
                } catch (IOException e) {
                    e = e;
                    close(openRelay);
                    sleep(2000L);
                    iOException = e;
                    i++;
                }
            } catch (IOException e2) {
                e = e2;
                state("Нет связи с сервером отряда — переподключаемся", 0);
                sleep(2000L);
            }
            if ("OK".equals(str)) {
                return openRelay;
            }
            close(openRelay);
            if (!"NOROOM".equals(str)) {
                iOException = null;
                break;
            }
            state("Ждём, пока командир загрузит Зону", 0);
            sleep(2000L);
            iOException = null;
            i++;
        }
        if (iOException != null && str.isEmpty()) {
            throw iOException;
        }
        state("FULL".equals(str) ? "Отряд уже полный" : "NOROOM".equals(str) ? "Отряд закрыт" : "Нет доступа к отряду", 0);
        return null;
    }

    private static String readLine(InputStream inputStream) throws IOException {
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        while (true) {
            int read = inputStream.read();
            if (read < 0 || read == 10 || byteArrayOutputStream.size() >= 64) {
                break;
            }
            byteArrayOutputStream.write(read);
        }
        return byteArrayOutputStream.toString("UTF-8").trim();
    }

    static long probe(String str) {
        if (str == null) {
            str = "stalker-mobile.ru:5450";
        }
        int lastIndexOf = str.lastIndexOf(58);
        String substring = lastIndexOf > 0 ? str.substring(0, lastIndexOf) : str;
        int i = 5450;
        if (lastIndexOf > 0) {
            try {
                i = Integer.parseInt(str.substring(lastIndexOf + 1));
            } catch (NumberFormatException unused) {
            }
        }
        long j = -1;
        for (int i2 = 0; i2 < 2; i2++) {
            Socket socket = new Socket();
            long elapsedRealtime = SystemClock.elapsedRealtime();
            try {
                socket.connect(new InetSocketAddress(substring, i), 6000);
                long elapsedRealtime2 = SystemClock.elapsedRealtime() - elapsedRealtime;
                if (j < 0 || elapsedRealtime2 < j) {
                    j = elapsedRealtime2;
                }
            } catch (IOException | RuntimeException unused2) {
            } catch (Throwable th) {
                close(socket);
                throw th;
            }
            close(socket);
        }
        return j;
    }

    static String probeText(long j) {
        String str;
        if (j < 0) {
            return "Сервер отряда недоступен с вашей сети — бойцы не смогут соединиться. Отряд идёт напрямую к серверу (порт 5450), «Связь с сервером → Через Яндекс» ему не помогает. Попробуйте другую сеть (вайфай или мобильный интернет) или ВПН.";
        }
        if (j <= 120) {
            str = "хорошая";
        } else {
            str = j <= 300 ? "средняя — НПС у бойцов могут чуть запаздывать" : "плохая — у бойцов НПС и машины будут сильно запаздывать, лучше другая сеть";
        }
        return "Связь с сервером отряда: " + j + " мс, " + str + ". Задержка у бойца — его связь плюс связь командира.";
    }

    private static void sleep(long j) {
        try {
            Thread.sleep(j);
        } catch (InterruptedException unused) {
        }
    }

    private static final class DeniedException extends IOException {
        DeniedException() {
            super("DENIED");
        }
    }
}
