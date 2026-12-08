package ru.stalker.anomaly;

import java.io.DataInputStream;
import java.io.DataOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.util.Arrays;

/* loaded from: classes.dex */
final class LzmaDecoder {
    private static final int ALIGN_BITS = 4;
    private static final int END_POS_MODEL = 14;
    private static final int FULL_DISTANCES = 128;
    private static final int LEN_TO_POS_STATES = 4;
    private static final int MATCH_MIN = 2;
    private static final int POS_BITS_MAX = 4;
    private static final short PROB_INIT = 1024;
    private static final int STATES = 12;
    private int code;
    private final int dictSize;
    private int flushed;
    private boolean full;
    private InputStream in;
    private long inLeft;
    private int inLen;
    private int inPos;
    private int lc;
    private final Len len;
    private int lp;
    private int pb;
    private long pos;
    private int range;
    private int rep0;
    private int rep1;
    private int rep2;
    private int rep3;
    private final Len repLen;
    private int state;
    long total;
    private final byte[] win;
    private int winPos;
    private final byte[] inBuf = new byte[65536];
    private final short[] isMatch = new short[192];
    private final short[] isRep = new short[STATES];
    private final short[] isRepG0 = new short[STATES];
    private final short[] isRepG1 = new short[STATES];
    private final short[] isRepG2 = new short[STATES];
    private final short[] isRep0Long = new short[192];
    private short[] literal = new short[0];
    private final short[] posSlot = new short[256];
    private final short[] posSpec = new short[115];
    private final short[] align = new short[16];

    interface Sink {
        void write(byte[] bArr, int i, int i2) throws IOException;
    }

    private final class Len {
        final short[] choice;
        final short[] high;
        final short[] low;
        final short[] mid;

        private Len() {
            this.choice = new short[2];
            this.low = new short[LzmaDecoder.FULL_DISTANCES];
            this.mid = new short[LzmaDecoder.FULL_DISTANCES];
            this.high = new short[256];
        }

        int decode(int i) throws IOException {
            return LzmaDecoder.this.bit(this.choice, 0) == 0 ? LzmaDecoder.this.tree(this.low, i << 3, 3) : LzmaDecoder.this.bit(this.choice, 1) == 0 ? LzmaDecoder.this.tree(this.mid, i << 3, 3) + 8 : LzmaDecoder.this.tree(this.high, 0, 8) + 16;
        }
    }

    LzmaDecoder(int i) throws IOException {
        byte[] bArr;
        this.len = new Len();
        this.repLen = new Len();
        int max = Math.max(i, 4096);
        this.dictSize = max;
        try {
            bArr = new byte[max];
        } catch (OutOfMemoryError unused) {
            System.gc();
            try {
                bArr = new byte[this.dictSize];
            } catch (OutOfMemoryError unused2) {
                throw new IOException("Не хватает памяти для распаковки (" + (this.dictSize >> 20) + " МБ). Закройте другие приложения и нажмите «Продолжить».");
            }
        }
        this.win = bArr;
    }

    void setProps(int i) throws IOException {
        if (i < 0 || i >= 225) {
            throw new IOException("LZMA: неверные свойства потока");
        }
        int i2 = i % 9;
        this.lc = i2;
        int i3 = (i / 9) % 5;
        this.lp = i3;
        this.pb = i / 45;
        int i4 = 768 << (i2 + i3);
        if (this.literal.length != i4) {
            this.literal = new short[i4];
        }
    }

    void resetState() {
        short[][] sArr = {this.isMatch, this.isRep, this.isRepG0, this.isRepG1, this.isRepG2, this.isRep0Long, this.literal, this.posSlot, this.posSpec, this.align, this.len.choice, this.len.low, this.len.mid, this.len.high, this.repLen.choice, this.repLen.low, this.repLen.mid, this.repLen.high};
        for (int i = 0; i < 18; i++) {
            Arrays.fill(sArr[i], PROB_INIT);
        }
        this.rep3 = 0;
        this.rep2 = 0;
        this.rep1 = 0;
        this.rep0 = 0;
        this.state = 0;
    }

    void resetDict() {
        this.flushed = 0;
        this.winPos = 0;
        this.full = false;
        this.pos = 0L;
    }

    void begin(InputStream inputStream, long j) throws IOException {
        this.in = inputStream;
        this.inLeft = j;
        this.inLen = 0;
        this.inPos = 0;
        this.range = -1;
        this.code = 0;
        if (readByte() != 0) {
            throw new IOException("LZMA: повреждённое начало потока");
        }
        for (int i = 0; i < 4; i++) {
            this.code = (this.code << 8) | readByte();
        }
    }

    private short[][] model() {
        return new short[][]{this.isMatch, this.isRep, this.isRepG0, this.isRepG1, this.isRepG2, this.isRep0Long, this.literal, this.posSlot, this.posSpec, this.align, this.len.choice, this.len.low, this.len.mid, this.len.high, this.repLen.choice, this.repLen.low, this.repLen.mid, this.repLen.high};
    }

    void save(DataOutputStream dataOutputStream) throws IOException {
        dataOutputStream.writeInt(1);
        dataOutputStream.writeInt(this.dictSize);
        dataOutputStream.writeInt(this.lc);
        dataOutputStream.writeInt(this.lp);
        dataOutputStream.writeInt(this.pb);
        dataOutputStream.writeInt(this.winPos);
        dataOutputStream.writeBoolean(this.full);
        dataOutputStream.writeLong(this.total);
        dataOutputStream.writeLong(this.pos);
        dataOutputStream.writeInt(this.state);
        dataOutputStream.writeInt(this.rep0);
        dataOutputStream.writeInt(this.rep1);
        dataOutputStream.writeInt(this.rep2);
        dataOutputStream.writeInt(this.rep3);
        for (short[] sArr : model()) {
            dataOutputStream.writeInt(sArr.length);
            for (short s : sArr) {
                dataOutputStream.writeShort(s);
            }
        }
        dataOutputStream.write(this.win, 0, this.full ? this.dictSize : this.winPos);
    }

    void load(DataInputStream dataInputStream) throws IOException {
        int i;
        if (dataInputStream.readInt() != 1) {
            throw new IOException("LZMA: состояние другой версии");
        }
        if (dataInputStream.readInt() != this.dictSize) {
            throw new IOException("LZMA: состояние для другого словаря");
        }
        this.lc = dataInputStream.readInt();
        this.lp = dataInputStream.readInt();
        int readInt = dataInputStream.readInt();
        this.pb = readInt;
        setProps(this.lc + (this.lp * 9) + (readInt * 45));
        int readInt2 = dataInputStream.readInt();
        this.flushed = readInt2;
        this.winPos = readInt2;
        this.full = dataInputStream.readBoolean();
        this.total = dataInputStream.readLong();
        this.pos = dataInputStream.readLong();
        this.state = dataInputStream.readInt();
        this.rep0 = dataInputStream.readInt();
        this.rep1 = dataInputStream.readInt();
        this.rep2 = dataInputStream.readInt();
        this.rep3 = dataInputStream.readInt();
        for (short[] sArr : model()) {
            if (dataInputStream.readInt() != sArr.length) {
                throw new IOException("LZMA: состояние не сходится");
            }
            for (int i2 = 0; i2 < sArr.length; i2++) {
                sArr[i2] = dataInputStream.readShort();
            }
        }
        int i3 = this.winPos;
        if (i3 < 0 || i3 > (i = this.dictSize)) {
            throw new IOException("LZMA: состояние не сходится");
        }
        byte[] bArr = this.win;
        if (this.full) {
            i3 = i;
        }
        dataInputStream.readFully(bArr, 0, i3);
    }

    void skipRest() throws IOException {
        this.inLeft -= this.inLen - this.inPos;
        this.inLen = 0;
        this.inPos = 0;
        while (true) {
            long j = this.inLeft;
            if (j <= 0) {
                return;
            }
            int read = this.in.read(this.inBuf, 0, (int) Math.min(r4.length, j));
            if (read <= 0) {
                throw new IOException("архив оборвался");
            }
            this.inLeft -= read;
        }
    }

    long unread() {
        return this.inLeft + (this.inLen - this.inPos);
    }

    private int readByte() throws IOException {
        if (this.inPos == this.inLen) {
            long j = this.inLeft;
            if (j <= 0) {
                throw new IOException("LZMA: сжатые данные кончились раньше времени");
            }
            int read = this.in.read(this.inBuf, 0, (int) Math.min(r3.length, j));
            if (read <= 0) {
                throw new IOException("архив оборвался");
            }
            this.inLeft -= read;
            this.inPos = 0;
            this.inLen = read;
        }
        byte[] bArr = this.inBuf;
        int i = this.inPos;
        this.inPos = i + 1;
        return bArr[i] & 255;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int bit(short[] sArr, int i) throws IOException {
        int i2;
        short s = sArr[i];
        int i3 = (this.range >>> 11) * s;
        if (Integer.compareUnsigned(this.code, i3) < 0) {
            this.range = i3;
            sArr[i] = (short) (s + ((2048 - s) >>> 5));
            i2 = 0;
        } else {
            this.range -= i3;
            this.code -= i3;
            sArr[i] = (short) (s - (s >>> 5));
            i2 = 1;
        }
        int i4 = this.range;
        if ((i4 >>> 24) == 0) {
            this.range = i4 << 8;
            this.code = (this.code << 8) | readByte();
        }
        return i2;
    }

    private int direct(int i) throws IOException {
        int i2 = 0;
        while (true) {
            int i3 = i - 1;
            if (i <= 0) {
                return i2;
            }
            int i4 = this.range;
            int i5 = i4 >>> 1;
            this.range = i5;
            int i6 = this.code;
            int i7 = (i6 - i5) >>> 31;
            int i8 = i6 - ((i7 - 1) & i5);
            this.code = i8;
            i2 = (i2 << 1) | (1 - i7);
            if ((i4 >>> 25) == 0) {
                this.range = i5 << 8;
                this.code = (i8 << 8) | readByte();
            }
            i = i3;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int tree(short[] sArr, int i, int i2) throws IOException {
        int i3 = 1;
        for (int i4 = 0; i4 < i2; i4++) {
            i3 = bit(sArr, i3 + i) | (i3 << 1);
        }
        return i3 - (1 << i2);
    }

    private int reverse(short[] sArr, int i, int i2) throws IOException {
        int i3 = 1;
        int i4 = 0;
        for (int i5 = 0; i5 < i2; i5++) {
            int bit = bit(sArr, i + i3);
            i3 = (i3 << 1) | bit;
            i4 |= bit << i5;
        }
        return i4;
    }

    private void put(byte b, Sink sink) throws IOException {
        byte[] bArr = this.win;
        int i = this.winPos;
        int i2 = i + 1;
        this.winPos = i2;
        bArr[i] = b;
        this.total++;
        this.pos++;
        int i3 = this.dictSize;
        if (i2 == i3) {
            int i4 = this.flushed;
            sink.write(bArr, i4, i3 - i4);
            this.flushed = 0;
            this.winPos = 0;
            this.full = true;
        }
    }

    private byte get(int i) {
        int i2 = (this.winPos - i) - 1;
        if (i2 < 0) {
            i2 += this.dictSize;
        }
        return this.win[i2];
    }

    void flush(Sink sink) throws IOException {
        int i = this.winPos;
        int i2 = this.flushed;
        if (i > i2) {
            sink.write(this.win, i2, i - i2);
        }
        this.flushed = this.winPos;
    }

    void copy(InputStream inputStream, int i, Sink sink) throws IOException {
        int min = Math.min(i, 65536);
        byte[] bArr = new byte[min];
        while (i > 0) {
            int read = inputStream.read(bArr, 0, Math.min(min, i));
            if (read <= 0) {
                throw new IOException("архив оборвался");
            }
            for (int i2 = 0; i2 < read; i2++) {
                put(bArr[i2], sink);
            }
            i -= read;
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    boolean decode(long j, Sink sink) throws IOException {
        int i;
        int decode;
        int direct;
        int i2;
        int i3;
        int i4 = 1;
        int i5 = (1 << this.pb) - 1;
        int i6 = (1 << this.lp) - 1;
        long j2 = j < 0 ? Long.MAX_VALUE : this.total + j;
        while (this.total < j2) {
            int i7 = ((int) this.pos) & i5;
            if (bit(this.isMatch, (this.state << 4) + i7) == 0) {
                int i8 = (this.full || this.winPos > 0) ? get(0) & 255 : 0;
                int i9 = ((int) this.pos) & i6;
                int i10 = this.lc;
                int i11 = ((i9 << i10) + (i8 >>> (8 - i10))) * 768;
                if (this.state >= 7) {
                    int i12 = get(this.rep0) & 255;
                    i3 = i4;
                    while (true) {
                        int i13 = (i12 >>> 7) & i4;
                        i12 <<= i4;
                        i = i4;
                        int bit = bit(this.literal, i11 + ((i13 + 1) << 8) + i3);
                        i3 = (i3 << 1) | bit;
                        if (i13 != bit || i3 >= 256) {
                            break;
                        }
                        i4 = i;
                    }
                } else {
                    i = i4;
                    i3 = i;
                }
                while (i3 < 256) {
                    i3 = (i3 << 1) | bit(this.literal, i3 + i11);
                }
                put((byte) i3, sink);
                int i14 = this.state;
                this.state = i14 >= 4 ? i14 < 10 ? i14 - 3 : i14 - 6 : 0;
            } else {
                i = i4;
                if (bit(this.isRep, this.state) != 0) {
                    if (!this.full && this.winPos == 0) {
                        throw new IOException("LZMA: повтор в начале потока");
                    }
                    if (bit(this.isRepG0, this.state) == 0) {
                        if (bit(this.isRep0Long, (this.state << 4) + i7) == 0) {
                            this.state = this.state < 7 ? 9 : 11;
                            put(get(this.rep0), sink);
                        }
                    } else {
                        if (bit(this.isRepG1, this.state) == 0) {
                            i2 = this.rep1;
                        } else {
                            if (bit(this.isRepG2, this.state) == 0) {
                                i2 = this.rep2;
                            } else {
                                i2 = this.rep3;
                                this.rep3 = this.rep2;
                            }
                            this.rep2 = this.rep1;
                        }
                        this.rep1 = this.rep0;
                        this.rep0 = i2;
                    }
                    decode = this.repLen.decode(i7);
                    this.state = this.state < 7 ? 8 : 11;
                } else {
                    this.rep3 = this.rep2;
                    this.rep2 = this.rep1;
                    this.rep1 = this.rep0;
                    decode = this.len.decode(i7);
                    this.state = this.state < 7 ? 7 : 10;
                    int tree = tree(this.posSlot, Math.min(decode, 3) << 6, 6);
                    if (tree < 4) {
                        this.rep0 = tree;
                    } else {
                        int i15 = tree >>> 1;
                        int i16 = i15 - 1;
                        int i17 = ((tree & 1) | 2) << i16;
                        if (tree < END_POS_MODEL) {
                            direct = reverse(this.posSpec, i17 - tree, i16);
                        } else {
                            direct = (direct(i15 - 5) << 4) + reverse(this.align, 0, 4);
                        }
                        this.rep0 = i17 + direct;
                    }
                    int i18 = this.rep0;
                    if (i18 == -1) {
                        return false;
                    }
                    if (Integer.compareUnsigned(i18, this.dictSize) >= 0 || (!this.full && this.rep0 >= this.winPos)) {
                        throw new IOException("LZMA: ссылка за пределы окна");
                    }
                }
                int min = (int) Math.min(decode + 2, j2 - this.total);
                while (r12 < min) {
                    put(get(this.rep0), sink);
                    r12++;
                }
            }
            i4 = i;
        }
        return i4;
    }
}
