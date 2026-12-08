package ru.stalker.soc;

import android.app.Activity;
import android.content.Context;
import android.media.AudioAttributes;
import android.media.AudioFormat;
import android.media.AudioRecord;
import android.media.AudioTrack;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.view.View;
import android.widget.Toast;
import java.io.EOFException;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.Socket;
import java.net.SocketTimeoutException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.util.HashMap;
import java.util.Map;
import java.util.Objects;
import java.util.Random;
import java.util.concurrent.ConcurrentHashMap;
import org.json.JSONArray;
import org.json.JSONObject;
import ru.stalker.cop.VoiceChat$Talker$$ExternalSyntheticLambda0;

/* loaded from: classes2.dex */
final class VoiceChat {
    static final int FRAME = 320;
    static final int PORT = 5460;
    static final int RATE = 8000;
    private static final int REQ_MIC = 7301;
    private static volatile VoiceChat cur;
    static volatile View overlay;
    static volatile boolean pressed;
    static volatile String talking;
    static volatile long talkingAt;
    private final boolean dm;
    private final String host;
    private final String key;
    private Thread mic;
    private final File mpDir;
    private final String nick;
    private volatile OutputStream out;
    private final String room;
    private volatile Socket sock;
    private volatile boolean stop;
    private volatile int team;
    private final Map<Integer, String> names = new ConcurrentHashMap();
    private final Map<Integer, Talker> talkers = new HashMap();

    private VoiceChat(String str, String str2, String str3, String str4, File file, boolean z) {
        this.host = str;
        this.room = str2;
        this.key = str3;
        this.nick = str4 == null ? "" : str4;
        this.mpDir = file;
        this.dm = z;
        this.team = z ? 0 : 255;
    }

    static synchronized void start(String str, String str2, String str3, String str4, File file, String str5) {
        boolean z;
        String str6;
        String str7;
        String str8;
        File file2;
        String str9;
        synchronized (VoiceChat.class) {
            stopAll();
            if (str != null && str2 != null && str3 != null) {
                int lastIndexOf = str.lastIndexOf(58);
                if (lastIndexOf > 0) {
                    str = str.substring(0, lastIndexOf);
                }
                if (str5 == null || !str5.startsWith("dm:")) {
                    z = false;
                    str6 = str2;
                    str7 = str3;
                    str8 = str4;
                    file2 = file;
                    str9 = str;
                } else {
                    z = true;
                    str9 = str;
                    str6 = str2;
                    str7 = str3;
                    str8 = str4;
                    file2 = file;
                }
                final VoiceChat voiceChat = new VoiceChat(str9, str6, str7, str8, file2, z);
                cur = voiceChat;
                Thread thread = new Thread(new Runnable() { // from class: ru.stalker.soc.VoiceChat$$ExternalSyntheticLambda0
                    @Override // java.lang.Runnable
                    public final void run() {
                        VoiceChat.this.run();
                    }
                }, "voice-net");
                thread.setDaemon(true);
                thread.start();
            }
        }
    }

    static synchronized void stopAll() {
        synchronized (VoiceChat.class) {
            VoiceChat voiceChat = cur;
            cur = null;
            pressed = false;
            if (voiceChat == null) {
                return;
            }
            voiceChat.stop = true;
            try {
                if (voiceChat.sock != null) {
                    voiceChat.sock.close();
                }
            } catch (Exception unused) {
            }
        }
    }

    static void ptt(Context context, boolean z) {
        VoiceChat voiceChat = cur;
        if (!z) {
            pressed = false;
            return;
        }
        if (voiceChat == null) {
            return;
        }
        if (context.checkSelfPermission("android.permission.RECORD_AUDIO") != 0) {
            if (context instanceof Activity) {
                ((Activity) context).requestPermissions(new String[]{"android.permission.RECORD_AUDIO"}, REQ_MIC);
            }
            Toast.makeText(context, "Разрешите микрофон — и голосовой чат заработает", 1).show();
        } else {
            pressed = true;
            voiceChat.startMic();
            View view = overlay;
            if (view != null) {
                view.postInvalidate();
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Removed duplicated region for block: B:75:0x01bc A[Catch: all -> 0x01b3, TRY_LEAVE, TryCatch #9 {all -> 0x01b3, blocks: (B:6:0x000a, B:69:0x01af, B:100:0x01ac, B:73:0x01b8, B:75:0x01bc, B:122:0x011e, B:26:0x0171), top: B:5:0x000a }] */
    /* JADX WARN: Removed duplicated region for block: B:78:0x01dd A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:88:0x0201 A[SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:91:0x0005 A[SYNTHETIC] */
    /* JADX WARN: Unreachable blocks removed: 2, instructions: 3 */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public void run() {
        /*
            Method dump skipped, instructions count: 563
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.soc.VoiceChat.run():void");
    }

    private void onFrame(byte[] bArr) {
        Talker talker;
        int i = bArr[0] & 255;
        if (bArr.length < 2) {
            return;
        }
        int i2 = bArr[1] & 255;
        if (i == 2) {
            this.names.put(Integer.valueOf(i2), new String(bArr, 2, bArr.length - 2, StandardCharsets.UTF_8));
            return;
        }
        if (i == 3) {
            this.names.remove(Integer.valueOf(i2));
            synchronized (this.talkers) {
                Talker remove = this.talkers.remove(Integer.valueOf(i2));
                if (remove != null) {
                    remove.release();
                }
            }
            return;
        }
        if (i != 1 || bArr.length < 5) {
            return;
        }
        short[] decode = Adpcm.decode(bArr, 2, bArr.length - 2);
        synchronized (this.talkers) {
            talker = this.talkers.get(Integer.valueOf(i2));
            if (talker == null) {
                Map<Integer, Talker> map = this.talkers;
                Integer valueOf = Integer.valueOf(i2);
                Talker talker2 = new Talker();
                map.put(valueOf, talker2);
                talker = talker2;
            }
        }
        talker.play(decode);
        talking = this.names.containsKey(Integer.valueOf(i2)) ? this.names.get(Integer.valueOf(i2)) : "сталкер";
        long j = talkingAt;
        talkingAt = SystemClock.uptimeMillis();
        View view = overlay;
        if (view == null || talkingAt - j <= 400) {
            return;
        }
        view.postInvalidate();
    }

    private synchronized void send(byte[] bArr) {
        OutputStream outputStream = this.out;
        if (outputStream == null) {
            return;
        }
        try {
            try {
                byte[] bArr2 = new byte[bArr.length + 2];
                bArr2[0] = (byte) (bArr.length >> 8);
                bArr2[1] = (byte) bArr.length;
                System.arraycopy(bArr, 0, bArr2, 2, bArr.length);
                outputStream.write(bArr2);
                outputStream.flush();
            } catch (Exception unused) {
            }
        } catch (Exception unused2) {
            if (this.sock != null) {
                this.sock.close();
            }
        }
    }

    private int myTeam() {
        try {
            File file = new File(this.mpDir, "mp.json");
            if (!file.isFile()) {
                return 255;
            }
            JSONObject jSONObject = new JSONObject(new String(Files.readAllBytes(file.toPath()), StandardCharsets.UTF_8));
            if ("dm".equals(jSONObject.optString("m"))) {
                return 0;
            }
            JSONArray optJSONArray = jSONObject.optJSONArray("p");
            int optInt = jSONObject.optInt("mi", -1);
            JSONObject optJSONObject = (optJSONArray == null || optInt < 0 || optInt >= optJSONArray.length()) ? null : optJSONArray.optJSONObject(optInt);
            if (optJSONObject == null) {
                return 255;
            }
            return Math.min(254, optJSONObject.optInt("t") + 1);
        } catch (Exception unused) {
            return 255;
        }
    }

    private static String readLine(InputStream inputStream) throws IOException {
        int read;
        StringBuilder sb = new StringBuilder();
        long uptimeMillis = SystemClock.uptimeMillis() + 15000;
        while (SystemClock.uptimeMillis() < uptimeMillis) {
            try {
                read = inputStream.read();
            } catch (SocketTimeoutException unused) {
            }
            if (read < 0) {
                return null;
            }
            if (read == 10) {
                return sb.toString();
            }
            if (sb.length() < 64) {
                sb.append((char) read);
            }
        }
        return null;
    }

    private static boolean readFully(InputStream inputStream, byte[] bArr, int i, boolean z) throws IOException {
        int read;
        int i2 = 0;
        while (i2 < i) {
            try {
                read = inputStream.read(bArr, i2, i - i2);
            } catch (SocketTimeoutException unused) {
                if (!z) {
                    continue;
                } else if (i2 == 0) {
                    return false;
                }
            }
            if (read < 0) {
                throw new EOFException();
            }
            i2 += read;
        }
        return true;
    }

    private static void sleep(long j) {
        try {
            Thread.sleep(j);
        } catch (InterruptedException unused) {
        }
    }

    private synchronized void startMic() {
        Thread thread = this.mic;
        if (thread == null || !thread.isAlive()) {
            Thread thread2 = new Thread(new Runnable() { // from class: ru.stalker.soc.VoiceChat$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    VoiceChat.this.micLoop();
                }
            }, "voice-mic");
            this.mic = thread2;
            thread2.start();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void micLoop() {
        View view;
        AudioRecord audioRecord;
        AudioRecord audioRecord2 = null;
        try {
            try {
                audioRecord = new AudioRecord(7, RATE, 16, 2, Math.max(AudioRecord.getMinBufferSize(RATE, 16, 2), 2560));
            } catch (Throwable th) {
                th = th;
            }
        } catch (Exception e) {
            e = e;
        }
        try {
            if (audioRecord.getState() != 1) {
                GameActivity.note("голос: микрофон не открылся");
                try {
                    audioRecord.stop();
                } catch (Exception unused) {
                }
                audioRecord.release();
                view = overlay;
                if (view == null) {
                    return;
                }
            } else {
                audioRecord.startRecording();
                short[] sArr = new short[FRAME];
                Talker.click();
                long j = 0;
                while (!this.stop) {
                    int i = 0;
                    while (i < FRAME) {
                        int read = audioRecord.read(sArr, i, 320 - i);
                        if (read <= 0) {
                            break;
                        } else {
                            i += read;
                        }
                    }
                    if (i < FRAME) {
                        break;
                    }
                    byte[] encode = Adpcm.encode(sArr);
                    byte[] bArr = new byte[encode.length + 1];
                    bArr[0] = 1;
                    System.arraycopy(encode, 0, bArr, 1, encode.length);
                    send(bArr);
                    if (!pressed) {
                        if (j == 0) {
                            j = SystemClock.uptimeMillis();
                        } else if (SystemClock.uptimeMillis() - j <= 120) {
                        }
                    }
                }
                try {
                    audioRecord.stop();
                } catch (Exception unused2) {
                }
                audioRecord.release();
                view = overlay;
                if (view == null) {
                    return;
                }
            }
        } catch (Exception e2) {
            e = e2;
            audioRecord2 = audioRecord;
            GameActivity.note("голос: микрофон " + e.getClass().getSimpleName());
            if (audioRecord2 != null) {
                try {
                    audioRecord2.stop();
                } catch (Exception unused3) {
                }
                audioRecord2.release();
            }
            view = overlay;
            if (view == null) {
                return;
            }
            view.postInvalidate();
        } catch (Throwable th2) {
            th = th2;
            audioRecord2 = audioRecord;
            if (audioRecord2 != null) {
                try {
                    audioRecord2.stop();
                } catch (Exception unused4) {
                }
                audioRecord2.release();
            }
            View view2 = overlay;
            if (view2 == null) {
                throw th;
            }
            view2.postInvalidate();
            throw th;
        }
        view.postInvalidate();
    }

    private static final class Talker {
        private static final short[] CLICK = new short[400];
        private long lastAt;
        private final AudioTrack track;

        Talker() {
            AudioTrack make = make(4000);
            this.track = make;
            make.play();
        }

        static AudioTrack make(int i) {
            return new AudioTrack.Builder().setAudioAttributes(new AudioAttributes.Builder().setUsage(14).setContentType(1).build()).setAudioFormat(new AudioFormat.Builder().setSampleRate(VoiceChat.RATE).setChannelMask(4).setEncoding(2).build()).setBufferSizeInBytes(Math.max(AudioTrack.getMinBufferSize(VoiceChat.RATE, 4, 2), i * 2)).setTransferMode(1).build();
        }

        void play(short[] sArr) {
            long uptimeMillis = SystemClock.uptimeMillis();
            if (uptimeMillis - this.lastAt > 700) {
                AudioTrack audioTrack = this.track;
                short[] sArr2 = CLICK;
                audioTrack.write(sArr2, 0, sArr2.length, 1);
            }
            this.lastAt = uptimeMillis;
            this.track.write(sArr, 0, sArr.length, 1);
        }

        void release() {
            try {
                this.track.stop();
            } catch (Exception unused) {
            }
            this.track.release();
        }

        static {
            Random random = new Random(7L);
            int i = 0;
            while (true) {
                short[] sArr = CLICK;
                if (i >= sArr.length) {
                    return;
                }
                sArr[i] = (short) ((random.nextInt(2400) - 1200) * (1.0f - (i / sArr.length)));
                i++;
            }
        }

        static void click() {
            try {
                short[] sArr = CLICK;
                AudioTrack make = make(sArr.length);
                make.write(sArr, 0, sArr.length);
                make.play();
                Handler handler = new Handler(Looper.getMainLooper());
                Objects.requireNonNull(make);
                handler.postDelayed(new VoiceChat$Talker$$ExternalSyntheticLambda0(make), 400L);
            } catch (Exception unused) {
            }
        }
    }

    static final class Adpcm {
        private static final int[] STEP = {7, 8, 9, 10, 11, 12, 13, 14, 16, 17, 19, 21, 23, 25, 28, 31, 34, 37, 41, 45, 50, 55, 60, 66, 73, 80, 88, 97, 107, 118, 130, 143, 157, 173, 190, 209, 230, 253, 279, 307, 337, 371, 408, 449, 494, 544, 598, 658, 724, 796, 876, 963, 1060, 1166, 1282, 1411, 1552, 1707, 1878, 2066, 2272, 2499, 2749, 3024, 3327, 3660, 4026, 4428, 4871, 5358, 5894, 6484, 7132, 7845, 8630, 9493, 10442, 11487, 12635, 13899, 15289, 16818, 18500, 20350, 22385, 24623, 27086, 29794, 32767};
        private static final int[] INDEX = {-1, -1, -1, -1, 2, 4, 6, 8, -1, -1, -1, -1, 2, 4, 6, 8};

        Adpcm() {
        }

        static byte[] encode(short[] sArr) {
            int i;
            byte[] bArr = new byte[(sArr.length / 2) + 3];
            short s = sArr[0];
            int i2 = 0;
            for (int i3 = 1; i3 < Math.min(8, sArr.length); i3++) {
                i2 = Math.max(i2, Math.abs(sArr[i3] - sArr[i3 - 1]));
            }
            int i4 = 0;
            while (i4 < 88 && STEP[i4] < i2 / 2) {
                i4++;
            }
            bArr[0] = (byte) (s >> 8);
            bArr[1] = (byte) s;
            bArr[2] = (byte) i4;
            int i5 = 0;
            int i6 = s;
            while (i5 < sArr.length) {
                int i7 = STEP[i4];
                int i8 = sArr[i5] - i6;
                if (i8 < 0) {
                    i8 = -i8;
                    i = 8;
                } else {
                    i = 0;
                }
                int i9 = i7 >> 3;
                if (i8 >= i7) {
                    i |= 4;
                    i8 -= i7;
                    i9 += i7;
                }
                int i10 = i7 >> 1;
                if (i8 >= i10) {
                    i |= 2;
                    i8 -= i10;
                    i9 += i10;
                }
                int i11 = i7 >> 2;
                if (i8 >= i11) {
                    i |= 1;
                    i9 += i11;
                }
                if ((i & 8) != 0) {
                    i9 = -i9;
                }
                int max = Math.max(-32768, Math.min(32767, i6 + i9));
                i4 = Math.max(0, Math.min(88, i4 + INDEX[i]));
                if ((i5 & 1) == 0) {
                    bArr[(i5 / 2) + 3] = (byte) i;
                } else {
                    int i12 = (i5 / 2) + 3;
                    bArr[i12] = (byte) (bArr[i12] | ((byte) (i << 4)));
                }
                i5++;
                i6 = max;
            }
            return bArr;
        }

        static short[] decode(byte[] bArr, int i, int i2) {
            int i3 = (i2 - 3) * 2;
            short[] sArr = new short[Math.max(0, i3)];
            int i4 = (short) (((bArr[i] & 255) << 8) | (bArr[i + 1] & 255));
            int min = Math.min(88, bArr[i + 2] & 255);
            for (int i5 = 0; i5 < i3; i5++) {
                int i6 = bArr[(i + 3) + (i5 / 2)] >> ((i5 & 1) * 4);
                int i7 = i6 & 15;
                int i8 = STEP[min];
                int i9 = i8 >> 3;
                if ((i6 & 4) != 0) {
                    i9 += i8;
                }
                if ((i6 & 2) != 0) {
                    i9 += i8 >> 1;
                }
                if ((i6 & 1) != 0) {
                    i9 += i8 >> 2;
                }
                if ((i6 & 8) != 0) {
                    i9 = -i9;
                }
                i4 = Math.max(-32768, Math.min(32767, i4 + i9));
                min = Math.max(0, Math.min(88, min + INDEX[i7]));
                sArr[i5] = (short) i4;
            }
            return sArr;
        }
    }
}
