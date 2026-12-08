package ru.stalker.anomaly;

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
import java.util.HashMap;
import java.util.Iterator;
import java.util.Locale;
import java.util.Map;
import java.util.concurrent.atomic.AtomicLong;
import java.util.function.BooleanSupplier;

/* loaded from: classes.dex */
final class CoopTunnel {
    static final int ENGINE_PORT = 5446;
    private volatile int drops;
    private final int guestPort;
    private final boolean host;
    private final String key;
    private final Listener listener;
    private ServerSocket local;
    private Socket relay;
    private final String relayHost;
    private final int relayPort;
    private final String room;
    private volatile boolean stopped;
    BooleanSupplier ready = new BooleanSupplier() { // from class: ru.stalker.anomaly.CoopTunnel$$ExternalSyntheticLambda3
        @Override // java.util.function.BooleanSupplier
        public final boolean getAsBoolean() {
            return CoopTunnel.lambda$new$0();
        }
    };
    private final Map<Integer, Socket> channels = new HashMap();
    private final Map<Integer, ByteArrayOutputStream> pending = new HashMap();
    private final AtomicLong up = new AtomicLong();
    private final AtomicLong down = new AtomicLong();

    interface Listener {
        void onState(String str, int i);
    }

    static /* synthetic */ boolean lambda$new$0() {
        return true;
    }

    static int guestPort(Context context) {
        return context.getPackageName().endsWith(".guest2") ? 5448 : 5447;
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
        Thread thread = new Thread(this.host ? new Runnable() { // from class: ru.stalker.anomaly.CoopTunnel$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                CoopTunnel.this.runHost();
            }
        } : new Runnable() { // from class: ru.stalker.anomaly.CoopTunnel$$ExternalSyntheticLambda1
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
        synchronized (this.channels) {
            Iterator<Socket> it = this.channels.values().iterator();
            while (it.hasNext()) {
                close(it.next());
            }
            this.channels.clear();
        }
    }

    String stats() {
        return String.format(Locale.ROOT, "к пересылке %.1f КБ, от пересылки %.1f КБ, обрывов %d, каналов %d", Float.valueOf(this.up.get() / 1024.0f), Float.valueOf(this.down.get() / 1024.0f), Integer.valueOf(this.drops), Integer.valueOf(channelCount()));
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
        Socket socket = new Socket();
        long elapsedRealtime = SystemClock.elapsedRealtime();
        try {
            socket.connect(new InetSocketAddress(this.relayHost, this.relayPort), 8000);
            socket.setTcpNoDelay(true);
            socket.getOutputStream().write((str + " " + this.room + " " + this.key + "\n").getBytes(StandardCharsets.UTF_8));
            CoopLog.ev("пересылка: соединение " + str + " за " + (SystemClock.elapsedRealtime() - elapsedRealtime) + " мс, " + String.valueOf(socket.getInetAddress()));
            return socket;
        } catch (IOException e) {
            CoopLog.ev("пересылка " + this.relayHost + ":" + this.relayPort + ": нет соединения (" + str + "), " + String.valueOf(e));
            close(socket);
            throw e;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void runHost() {
        int i;
        IOException e;
        Socket socket;
        Socket remove;
        while (!this.stopped && !this.ready.getAsBoolean()) {
            state("Загружаем Зону — отряд откроется после загрузки", 0);
            sleep(1000L);
        }
        while (true) {
            int i2 = 0;
            while (!this.stopped) {
                try {
                    try {
                        this.relay = openRelay("HOST");
                        try {
                            CoopLog.ev("командир: отряд открыт на пересылке");
                            state("Отряд открыт — ждём бойцов", channelCount());
                            DataInputStream dataInputStream = new DataInputStream(this.relay.getInputStream());
                            OutputStream outputStream = this.relay.getOutputStream();
                            while (!this.stopped) {
                                int readUnsignedByte = dataInputStream.readUnsignedByte();
                                int readUnsignedByte2 = dataInputStream.readUnsignedByte();
                                int readUnsignedShort = dataInputStream.readUnsignedShort();
                                byte[] bArr = new byte[readUnsignedShort];
                                dataInputStream.readFully(bArr);
                                if (readUnsignedByte == 1) {
                                    CoopLog.ev("командир: боец подключился, канал " + readUnsignedByte2);
                                    openChannel(readUnsignedByte2, outputStream);
                                } else if (readUnsignedByte == 2) {
                                    this.down.addAndGet(readUnsignedShort);
                                    synchronized (this.channels) {
                                        socket = this.channels.get(Integer.valueOf(readUnsignedByte2));
                                        ByteArrayOutputStream byteArrayOutputStream = this.pending.get(Integer.valueOf(readUnsignedByte2));
                                        if (socket == null && byteArrayOutputStream != null) {
                                            byteArrayOutputStream.write(bArr, 0, readUnsignedShort);
                                        }
                                    }
                                    if (socket != null) {
                                        try {
                                            socket.getOutputStream().write(bArr);
                                        } catch (IOException unused) {
                                            closeChannel(readUnsignedByte2, outputStream);
                                        }
                                    }
                                } else if (readUnsignedByte == 3) {
                                    synchronized (this.channels) {
                                        remove = this.channels.remove(Integer.valueOf(readUnsignedByte2));
                                        this.pending.remove(Integer.valueOf(readUnsignedByte2));
                                    }
                                    close(remove);
                                    CoopLog.ev("командир: боец ушёл с пересылки, канал " + readUnsignedByte2);
                                    state("Боец вышел из отряда", channelCount());
                                } else {
                                    continue;
                                }
                            }
                        } catch (IOException e2) {
                            e = e2;
                            i = 0;
                            if (this.stopped) {
                                return;
                            }
                            this.drops++;
                            int i3 = i + 1;
                            CoopLog.ev("командир: обрыв пересылки (" + String.valueOf(e) + "), бойцов было " + channelCount() + ", попытка " + i3);
                            synchronized (this.channels) {
                                Iterator<Socket> it = this.channels.values().iterator();
                                while (it.hasNext()) {
                                    close(it.next());
                                }
                                this.channels.clear();
                                this.pending.clear();
                            }
                            state("Нет связи с сервером отряда — переподключаемся", 0);
                            sleep(Math.min(10000L, i3 * 1000));
                            close(this.relay);
                            i2 = i3;
                        }
                    } catch (IOException e3) {
                        i = i2;
                        e = e3;
                    }
                } finally {
                    close(this.relay);
                }
            }
            return;
        }
    }

    private int channelCount() {
        int size;
        synchronized (this.channels) {
            size = this.channels.size();
        }
        return size;
    }

    private void openChannel(final int i, final OutputStream outputStream) {
        synchronized (this.channels) {
            this.pending.put(Integer.valueOf(i), new ByteArrayOutputStream());
        }
        new Thread(new Runnable() { // from class: ru.stalker.anomaly.CoopTunnel$$ExternalSyntheticLambda2
            @Override // java.lang.Runnable
            public final void run() {
                CoopTunnel.this.m130lambda$openChannel$1$rustalkeranomalyCoopTunnel(i, outputStream);
            }
        }, "coop-chan-" + i).start();
    }

    /* JADX WARN: Code restructure failed: missing block: B:22:0x0047, code lost:
    
        ru.stalker.anomaly.CoopLog.ev("канал " + r19 + ": движок командира не принял бойца за " + r9 + " попыток");
        closeChannel(r19, r20);
     */
    /* JADX WARN: Code restructure failed: missing block: B:23:0x0068, code lost:
    
        return;
     */
    /* renamed from: lambda$openChannel$1$ru-stalker-anomaly-CoopTunnel, reason: not valid java name */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    /* synthetic */ void m130lambda$openChannel$1$rustalkeranomalyCoopTunnel(int r19, java.io.OutputStream r20) {
        /*
            Method dump skipped, instructions count: 344
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.anomaly.CoopTunnel.m130lambda$openChannel$1$rustalkeranomalyCoopTunnel(int, java.io.OutputStream):void");
    }

    private void closeChannel(int i, OutputStream outputStream) {
        Socket remove;
        synchronized (this.channels) {
            remove = this.channels.remove(Integer.valueOf(i));
            this.pending.remove(Integer.valueOf(i));
        }
        close(remove);
        try {
            synchronized (outputStream) {
                outputStream.write(new byte[]{3, (byte) i, 0, 0});
            }
        } catch (IOException unused) {
        }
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

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Removed duplicated region for block: B:41:0x0132  */
    /* JADX WARN: Removed duplicated region for block: B:44:0x0161  */
    /* JADX WARN: Removed duplicated region for block: B:65:0x0135  */
    /* JADX WARN: Type inference failed for: r7v0 */
    /* JADX WARN: Type inference failed for: r7v1, types: [int] */
    /* JADX WARN: Type inference failed for: r7v2 */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private void serveEngine(final java.net.Socket r23) throws java.io.IOException {
        /*
            Method dump skipped, instructions count: 417
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.anomaly.CoopTunnel.serveEngine(java.net.Socket):void");
    }

    /* renamed from: lambda$serveEngine$2$ru-stalker-anomaly-CoopTunnel, reason: not valid java name */
    /* synthetic */ void m131lambda$serveEngine$2$rustalkeranomalyCoopTunnel(Socket socket, Object obj, boolean[] zArr, ByteArrayOutputStream byteArrayOutputStream, Socket[] socketArr) {
        byte[] bArr = new byte[16384];
        try {
            InputStream inputStream = socket.getInputStream();
            while (true) {
                int read = inputStream.read(bArr);
                if (read <= 0) {
                    break;
                }
                this.up.addAndGet(read);
                synchronized (obj) {
                    if (!zArr[0]) {
                        byteArrayOutputStream.write(bArr, 0, read);
                    }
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
                openRelay = openRelay("JOIN");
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

    private static void sleep(long j) {
        try {
            Thread.sleep(j);
        } catch (InterruptedException unused) {
        }
    }
}
