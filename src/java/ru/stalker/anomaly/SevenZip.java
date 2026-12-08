package ru.stalker.anomaly;

import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.Objects;

/* loaded from: classes.dex */
final class SevenZip {
    private static final byte[] SIGNATURE = {55, 122, -68, -81, 39, 28};
    final List<Folder> folders = new ArrayList();
    final List<Entry> entries = new ArrayList();

    interface FolderSink {
        default void boundary(long j, LzmaDecoder lzmaDecoder) throws IOException {
        }

        void checkpoint(long j, long j2) throws IOException;

        void data(byte[] bArr, int i, int i2) throws IOException;
    }

    interface Ranges {
        InputStream open(long j, long j2) throws IOException;
    }

    SevenZip() {
    }

    static final class Entry {
        boolean dir;
        String name;
        long offset;
        long size;
        long crc = -1;
        int folder = -1;

        Entry() {
        }
    }

    static final class Folder {
        byte[] coderId;
        int coders;
        final List<Entry> files = new ArrayList();
        int index;
        long packPos;
        long packSize;
        byte[] props;
        long unpackSize;

        Folder() {
        }

        boolean supported() {
            if (this.coders != 1 || this.coderId == null) {
                return false;
            }
            return isCopy() || isLzma() || isLzma2();
        }

        boolean isCopy() {
            byte[] bArr = this.coderId;
            return bArr.length == 1 && bArr[0] == 0;
        }

        boolean isLzma() {
            byte[] bArr = this.coderId;
            return bArr.length == 3 && bArr[0] == 3 && bArr[1] == 1 && bArr[2] == 1;
        }

        boolean isLzma2() {
            byte[] bArr = this.coderId;
            return bArr.length == 1 && bArr[0] == 33;
        }

        int dictSize() throws IOException {
            if (isLzma()) {
                byte[] bArr = this.props;
                if (bArr == null || bArr.length < 5) {
                    throw new IOException("7z: нет свойств LZMA");
                }
                return ((bArr[4] & 255) << 24) | ((bArr[2] & 255) << 8) | (bArr[1] & 255) | ((bArr[3] & 255) << 16);
            }
            byte[] bArr2 = this.props;
            if (bArr2 == null || bArr2.length < 1) {
                throw new IOException("7z: нет свойств LZMA2");
            }
            byte b = bArr2[0];
            int i = b & 255;
            if (i > 40) {
                throw new IOException("7z: неверный словарь LZMA2");
            }
            if (i == 40) {
                return -1;
            }
            return ((b & 1) | 2) << ((i / 2) + 11);
        }
    }

    private static final class Buf {
        final byte[] b;
        int p;

        Buf(byte[] bArr) {
            this.b = bArr;
        }

        int u8() throws IOException {
            int i = this.p;
            byte[] bArr = this.b;
            if (i >= bArr.length) {
                throw new IOException("7z: заголовок оборван");
            }
            this.p = i + 1;
            return bArr[i] & 255;
        }

        long u32() throws IOException {
            long j = 0;
            for (int i = 0; i < 4; i++) {
                j |= u8() << (i * 8);
            }
            return j;
        }

        long u64() throws IOException {
            long j = 0;
            for (int i = 0; i < 8; i++) {
                j |= u8() << (i * 8);
            }
            return j;
        }

        long num() throws IOException {
            int u8 = u8();
            int i = 128;
            long j = 0;
            for (int i2 = 0; i2 < 8; i2++) {
                if ((u8 & i) == 0) {
                    return ((u8 & (i - 1)) << (i2 * 8)) | j;
                }
                j |= u8() << (i2 * 8);
                i >>>= 1;
            }
            return j;
        }

        int count() throws IOException {
            long num = num();
            if (num < 0 || num > 16777216) {
                throw new IOException("7z: неверное число в заголовке");
            }
            return (int) num;
        }

        byte[] bytes(int i) throws IOException {
            if (i >= 0) {
                int i2 = this.p;
                int i3 = i2 + i;
                byte[] bArr = this.b;
                if (i3 <= bArr.length) {
                    byte[] copyOfRange = Arrays.copyOfRange(bArr, i2, i2 + i);
                    this.p += i;
                    return copyOfRange;
                }
            }
            throw new IOException("7z: заголовок оборван");
        }

        void skip(long j) throws IOException {
            if (j >= 0) {
                int i = this.p;
                if (i + j <= this.b.length) {
                    this.p = i + ((int) j);
                    return;
                }
            }
            throw new IOException("7z: заголовок оборван");
        }

        boolean[] bits(int i) throws IOException {
            boolean[] zArr = new boolean[i];
            int i2 = 0;
            int i3 = 0;
            for (int i4 = 0; i4 < i; i4++) {
                if (i2 == 0) {
                    i3 = u8();
                    i2 = 128;
                }
                zArr[i4] = (i3 & i2) != 0;
                i2 >>>= 1;
            }
            return zArr;
        }

        boolean[] defined(int i) throws IOException {
            if (u8() != 0) {
                boolean[] zArr = new boolean[i];
                Arrays.fill(zArr, true);
                return zArr;
            }
            return bits(i);
        }
    }

    private static final class Streams {
        long[] folderCrc;
        final List<Folder> folders;
        long packPos;
        long[] packSizes;
        int[] subCount;
        long[] subCrc;
        long[] subSizes;

        private Streams() {
            this.packSizes = new long[0];
            this.folders = new ArrayList();
        }
    }

    private static final class RawFolder {
        Folder f;
        int mainOut;
        long[] outSizes;
        int packedStreams;

        private RawFolder() {
        }
    }

    private static RawFolder readFolder(Buf buf) throws IOException {
        int i;
        RawFolder rawFolder = new RawFolder();
        Folder folder = new Folder();
        rawFolder.f = folder;
        int count = buf.count();
        folder.coders = count;
        int i2 = 0;
        int i3 = 0;
        int i4 = 0;
        while (true) {
            int i5 = 1;
            if (i2 < count) {
                int u8 = buf.u8();
                byte[] bytes = buf.bytes(u8 & 15);
                if ((u8 & 16) != 0) {
                    i5 = buf.count();
                    i = buf.count();
                } else {
                    i = 1;
                }
                byte[] bytes2 = (u8 & 32) != 0 ? buf.bytes(buf.count()) : null;
                if ((u8 & 128) != 0) {
                    throw new IOException("7z: альтернативные методы не поддерживаются");
                }
                if (i2 == 0) {
                    folder.coderId = bytes;
                    folder.props = bytes2;
                }
                i4 += i5;
                i3 += i;
                i2++;
            } else {
                int i6 = i3 - 1;
                boolean[] zArr = new boolean[i3];
                boolean[] zArr2 = new boolean[i4];
                for (int i7 = 0; i7 < i6; i7++) {
                    int count2 = buf.count();
                    int count3 = buf.count();
                    if (count2 < i4) {
                        zArr2[count2] = true;
                    }
                    if (count3 < i3) {
                        zArr[count3] = true;
                    }
                }
                rawFolder.packedStreams = i4 - i6;
                if (rawFolder.packedStreams > 1) {
                    for (int i8 = 0; i8 < rawFolder.packedStreams; i8++) {
                        buf.num();
                    }
                }
                for (int i9 = 0; i9 < i3; i9++) {
                    if (!zArr[i9]) {
                        rawFolder.mainOut = i9;
                    }
                }
                rawFolder.outSizes = new long[i3];
                return rawFolder;
            }
        }
    }

    private static Streams readStreams(Buf buf) throws IOException {
        long j;
        Streams streams = new Streams();
        ArrayList<RawFolder> arrayList = new ArrayList();
        int u8 = buf.u8();
        if (u8 == 6) {
            streams.packPos = buf.num();
            int count = buf.count();
            streams.packSizes = new long[count];
            while (true) {
                int u82 = buf.u8();
                if (u82 == 0) {
                    u8 = buf.u8();
                    break;
                }
                if (u82 == 9) {
                    for (int i = 0; i < count; i++) {
                        streams.packSizes[i] = buf.num();
                    }
                } else if (u82 == 10) {
                    for (boolean z : buf.defined(count)) {
                        if (z) {
                            buf.u32();
                        }
                    }
                } else {
                    throw new IOException("7z: неизвестное поле в PackInfo " + u82);
                }
            }
        }
        if (u8 != 7) {
            j = 0;
        } else {
            if (buf.u8() != 11) {
                throw new IOException("7z: ожидался список блоков");
            }
            int count2 = buf.count();
            if (buf.u8() != 0) {
                throw new IOException("7z: внешние блоки не поддерживаются");
            }
            for (int i2 = 0; i2 < count2; i2++) {
                arrayList.add(readFolder(buf));
            }
            if (buf.u8() != 12) {
                throw new IOException("7z: ожидались размеры блоков");
            }
            for (RawFolder rawFolder : arrayList) {
                for (int i3 = 0; i3 < rawFolder.outSizes.length; i3++) {
                    rawFolder.outSizes[i3] = buf.num();
                }
            }
            streams.folderCrc = new long[count2];
            Arrays.fill(streams.folderCrc, -1L);
            while (true) {
                int u83 = buf.u8();
                if (u83 == 0) {
                    long j2 = streams.packPos;
                    int i4 = 0;
                    for (int i5 = 0; i5 < arrayList.size(); i5++) {
                        RawFolder rawFolder2 = (RawFolder) arrayList.get(i5);
                        Folder folder = rawFolder2.f;
                        folder.index = i5;
                        folder.unpackSize = rawFolder2.outSizes[rawFolder2.mainOut];
                        folder.packPos = 32 + j2;
                        long j3 = 0;
                        int i6 = 0;
                        while (i6 < rawFolder2.packedStreams) {
                            if (i4 >= streams.packSizes.length) {
                                throw new IOException("7z: не сходятся сжатые потоки");
                            }
                            j3 += streams.packSizes[i4];
                            i6++;
                            i4++;
                        }
                        folder.packSize = j3;
                        j2 += j3;
                        streams.folders.add(folder);
                    }
                    j = 0;
                    u8 = buf.u8();
                } else if (u83 == 10) {
                    boolean[] defined = buf.defined(count2);
                    for (int i7 = 0; i7 < count2; i7++) {
                        if (defined[i7]) {
                            streams.folderCrc[i7] = buf.u32();
                        }
                    }
                } else {
                    throw new IOException("7z: неизвестное поле в UnpackInfo " + u83);
                }
            }
        }
        int size = streams.folders.size();
        streams.subCount = new int[size];
        Arrays.fill(streams.subCount, 1);
        if (u8 == 8) {
            int u84 = buf.u8();
            if (u84 == 13) {
                for (int i8 = 0; i8 < size; i8++) {
                    streams.subCount[i8] = buf.count();
                }
                u84 = buf.u8();
            }
            int i9 = 0;
            for (int i10 : streams.subCount) {
                i9 += i10;
            }
            streams.subSizes = new long[i9];
            int i11 = 0;
            for (int i12 = 0; i12 < size; i12++) {
                int i13 = streams.subCount[i12];
                if (i13 != 0) {
                    long j4 = j;
                    int i14 = 0;
                    while (i14 < i13 - 1) {
                        if (u84 != 9) {
                            throw new IOException("7z: нет размеров файлов в блоке");
                        }
                        long num = buf.num();
                        streams.subSizes[i11] = num;
                        j4 += num;
                        i14++;
                        i11++;
                    }
                    streams.subSizes[i11] = streams.folders.get(i12).unpackSize - j4;
                    i11++;
                }
            }
            if (u84 == 9) {
                u84 = buf.u8();
            }
            streams.subCrc = new long[i9];
            Arrays.fill(streams.subCrc, -1L);
            while (u84 != 0) {
                if (u84 == 10) {
                    int i15 = 0;
                    for (int i16 = 0; i16 < size; i16++) {
                        if (streams.subCount[i16] != 1 || streams.folderCrc[i16] < j) {
                            i15 += streams.subCount[i16];
                        }
                    }
                    boolean[] defined2 = buf.defined(i15);
                    int i17 = 0;
                    int i18 = 0;
                    for (int i19 = 0; i19 < size; i19++) {
                        if (streams.subCount[i19] == 1 && streams.folderCrc[i19] >= j) {
                            streams.subCrc[i17] = streams.folderCrc[i19];
                            i17++;
                        } else {
                            int i20 = 0;
                            while (i20 < streams.subCount[i19]) {
                                int i21 = i18 + 1;
                                if (defined2[i18]) {
                                    streams.subCrc[i17] = buf.u32();
                                }
                                i20++;
                                i17++;
                                i18 = i21;
                            }
                        }
                    }
                    u84 = buf.u8();
                } else {
                    throw new IOException("7z: неизвестное поле в SubStreamsInfo " + u84);
                }
            }
            u8 = buf.u8();
        }
        if (streams.subSizes == null) {
            streams.subSizes = new long[size];
            streams.subCrc = new long[size];
            for (int i22 = 0; i22 < size; i22++) {
                streams.subSizes[i22] = streams.folders.get(i22).unpackSize;
                streams.subCrc[i22] = streams.folderCrc[i22];
            }
        }
        if (u8 == 0) {
            return streams;
        }
        throw new IOException("7z: неожиданное поле в StreamsInfo " + u8);
    }

    private static void skipArchiveProperties(Buf buf) throws IOException {
        while (buf.u8() != 0) {
            buf.skip(buf.num());
        }
    }

    private void readFiles(Buf buf, Streams streams) throws IOException {
        boolean z;
        String replace;
        int count = buf.count();
        boolean[] zArr = new boolean[count];
        String[] strArr = new String[count];
        int u8 = buf.u8();
        boolean[] zArr2 = null;
        int i = 0;
        while (true) {
            boolean z2 = true;
            if (u8 != 0) {
                int num = buf.p + ((int) buf.num());
                if (u8 == 14) {
                    zArr = buf.bits(count);
                    i = 0;
                    for (boolean z3 : zArr) {
                        if (z3) {
                            i++;
                        }
                    }
                } else if (u8 == 15) {
                    zArr2 = buf.bits(i);
                } else if (u8 != 17) {
                    continue;
                } else {
                    if (buf.u8() != 0) {
                        throw new IOException("7z: внешние имена не поддерживаются");
                    }
                    for (int i2 = 0; i2 < count; i2++) {
                        int i3 = buf.p;
                        while (buf.p + 1 < num && (buf.b[buf.p] != 0 || buf.b[buf.p + 1] != 0)) {
                            buf.p += 2;
                        }
                        strArr[i2] = new String(buf.b, i3, buf.p - i3, StandardCharsets.UTF_16LE);
                        buf.p += 2;
                    }
                }
                buf.p = num;
                u8 = buf.u8();
            } else {
                int[] iArr = new int[streams.subSizes.length];
                long[] jArr = new long[streams.subSizes.length];
                int i4 = 0;
                for (int i5 = 0; i5 < streams.folders.size(); i5++) {
                    int i6 = 0;
                    long j = 0;
                    while (i6 < streams.subCount[i5]) {
                        iArr[i4] = i5;
                        jArr[i4] = j;
                        j += streams.subSizes[i4];
                        i6++;
                        i4++;
                    }
                }
                int i7 = 0;
                int i8 = 0;
                int i9 = 0;
                while (i7 < count) {
                    Entry entry = new Entry();
                    String str = strArr[i7];
                    if (str == null) {
                        replace = "";
                        z = z2;
                    } else {
                        z = z2;
                        replace = str.replace('\\', '/');
                    }
                    entry.name = replace;
                    if (zArr[i7]) {
                        boolean z4 = (zArr2 == null || !zArr2[i9]) ? false : z;
                        i9++;
                        entry.dir = !z4;
                        entry.size = 0L;
                    } else {
                        if (i8 >= streams.subSizes.length) {
                            throw new IOException("7z: файлов больше, чем потоков");
                        }
                        entry.size = streams.subSizes[i8];
                        entry.crc = streams.subCrc[i8];
                        entry.folder = iArr[i8];
                        entry.offset = jArr[i8];
                        streams.folders.get(entry.folder).files.add(entry);
                        i8++;
                    }
                    this.entries.add(entry);
                    i7++;
                    z2 = z;
                }
                this.folders.addAll(streams.folders);
                return;
            }
        }
    }

    static SevenZip read(Ranges ranges) throws IOException {
        Buf buf = new Buf(readAll(ranges.open(0L, 32L), 32));
        for (byte b : SIGNATURE) {
            if (((byte) buf.u8()) != b) {
                throw new IOException("Это не архив 7z");
            }
        }
        buf.u8();
        buf.u8();
        buf.u32();
        long u64 = buf.u64();
        long u642 = buf.u64();
        if (u642 <= 0 || u642 > 268435456) {
            throw new IOException("7z: неверный размер оглавления");
        }
        byte[] readAll = readAll(ranges.open(u64 + 32, u642), (int) u642);
        SevenZip sevenZip = new SevenZip();
        for (int i = 0; i < 4; i++) {
            Buf buf2 = new Buf(readAll);
            int u8 = buf2.u8();
            if (u8 != 23) {
                if (u8 != 1) {
                    throw new IOException("7z: неизвестное оглавление " + u8);
                }
                Streams streams = null;
                for (int u82 = buf2.u8(); u82 != 0; u82 = buf2.u8()) {
                    if (u82 == 2) {
                        skipArchiveProperties(buf2);
                    } else if (u82 == 3) {
                        readStreams(buf2);
                    } else if (u82 == 4) {
                        streams = readStreams(buf2);
                    } else if (u82 == 5) {
                        sevenZip.readFiles(buf2, streams != null ? streams : new Streams());
                    } else {
                        throw new IOException("7z: неизвестное поле оглавления " + u82);
                    }
                }
                return sevenZip;
            }
            Streams readStreams = readStreams(buf2);
            if (readStreams.folders.isEmpty()) {
                throw new IOException("7z: пустое сжатое оглавление");
            }
            Folder folder = readStreams.folders.get(0);
            final ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream((int) Math.min(folder.unpackSize, 67108864L));
            decodeFolder(folder, ranges.open(folder.packPos, folder.packSize), 0L, new FolderSink() { // from class: ru.stalker.anomaly.SevenZip.1
                @Override // ru.stalker.anomaly.SevenZip.FolderSink
                public void checkpoint(long j, long j2) {
                }

                @Override // ru.stalker.anomaly.SevenZip.FolderSink
                public void data(byte[] bArr, int i2, int i3) {
                    byteArrayOutputStream.write(bArr, i2, i3);
                }
            });
            readAll = byteArrayOutputStream.toByteArray();
        }
        throw new IOException("7z: оглавление сжато слишком много раз");
    }

    private static byte[] readAll(InputStream inputStream, int i) throws IOException {
        try {
            byte[] bArr = new byte[i];
            int i2 = 0;
            while (i2 < i) {
                int read = inputStream.read(bArr, i2, i - i2);
                if (read <= 0) {
                    throw new IOException("архив оборвался");
                }
                i2 += read;
            }
            return bArr;
        } finally {
            inputStream.close();
        }
    }

    private static int u8(InputStream inputStream) throws IOException {
        int read = inputStream.read();
        if (read >= 0) {
            return read;
        }
        throw new IOException("архив оборвался");
    }

    static void decodeFolder(Folder folder, InputStream inputStream, long j, FolderSink folderSink) throws IOException {
        Objects.requireNonNull(folderSink);
        SevenZip$$ExternalSyntheticLambda0 sevenZip$$ExternalSyntheticLambda0 = new SevenZip$$ExternalSyntheticLambda0(folderSink);
        if (folder.isCopy()) {
            byte[] bArr = new byte[65536];
            long j2 = folder.unpackSize - j;
            while (j2 > 0) {
                int read = inputStream.read(bArr, 0, (int) Math.min(65536, j2));
                if (read <= 0) {
                    throw new IOException("архив оборвался");
                }
                folderSink.data(bArr, 0, read);
                j2 -= read;
            }
            return;
        }
        int dictSize = folder.dictSize();
        if (dictSize == -1 || dictSize > 1073741824) {
            throw new IOException("7z: словарь слишком большой для телефона");
        }
        if (!folder.isLzma()) {
            if (!folder.isLzma2()) {
                throw new IOException("7z: способ сжатия не поддерживается");
            }
            lzma2(inputStream, j, new LzmaDecoder((int) Math.min(dictSize, Math.max(folder.unpackSize, 4096L))), true, true, folderSink);
        } else {
            if (j != 0) {
                throw new IOException("7z: LZMA нельзя продолжить с середины");
            }
            LzmaDecoder lzmaDecoder = new LzmaDecoder((int) Math.min(dictSize, Math.max(folder.unpackSize, 4096L)));
            lzmaDecoder.setProps(folder.props[0] & 255);
            lzmaDecoder.resetDict();
            lzmaDecoder.resetState();
            lzmaDecoder.begin(inputStream, folder.packSize);
            lzmaDecoder.decode(folder.unpackSize, sevenZip$$ExternalSyntheticLambda0);
            lzmaDecoder.flush(sevenZip$$ExternalSyntheticLambda0);
        }
    }

    static LzmaDecoder newDecoder(Folder folder) throws IOException {
        int dictSize = folder.dictSize();
        if (dictSize == -1 || dictSize > 1073741824) {
            throw new IOException("7z: словарь слишком большой для телефона");
        }
        return new LzmaDecoder((int) Math.min(dictSize, Math.max(folder.unpackSize, 4096L)));
    }

    static void resumeFolder(Folder folder, InputStream inputStream, long j, LzmaDecoder lzmaDecoder, FolderSink folderSink) throws IOException {
        if (!folder.isLzma2()) {
            throw new IOException("7z: продолжить можно только LZMA2");
        }
        lzma2(inputStream, j, lzmaDecoder, false, false, folderSink);
    }

    private static void lzma2(InputStream inputStream, long j, LzmaDecoder lzmaDecoder, boolean z, boolean z2, FolderSink folderSink) throws IOException {
        Objects.requireNonNull(folderSink);
        SevenZip$$ExternalSyntheticLambda0 sevenZip$$ExternalSyntheticLambda0 = new SevenZip$$ExternalSyntheticLambda0(folderSink);
        while (true) {
            int u8 = u8(inputStream);
            if (u8 == 0) {
                return;
            }
            boolean z3 = false;
            if (u8 >= 224 || u8 == 1) {
                lzmaDecoder.flush(sevenZip$$ExternalSyntheticLambda0);
                folderSink.checkpoint(j, lzmaDecoder.total);
                lzmaDecoder.resetDict();
                z = false;
                if (u8 == 1) {
                    z2 = true;
                }
            } else if (z) {
                throw new IOException("7z: LZMA2 начинается без сброса словаря");
            }
            if (u8 >= 128) {
                int u82 = ((u8 & 31) << 16) + (u8(inputStream) << 8) + u8(inputStream) + 1;
                int u83 = (u8(inputStream) << 8) + u8(inputStream) + 1;
                long j2 = 5 + j;
                if (u8 >= 192) {
                    lzmaDecoder.setProps(u8(inputStream));
                    j2 = 6 + j;
                } else {
                    if (z2) {
                        throw new IOException("7z: LZMA2 без свойств");
                    }
                    z3 = z2;
                }
                if (u8 >= 160) {
                    lzmaDecoder.resetState();
                }
                long j3 = u83;
                lzmaDecoder.begin(inputStream, j3);
                lzmaDecoder.decode(u82, sevenZip$$ExternalSyntheticLambda0);
                lzmaDecoder.skipRest();
                z2 = z3;
                j = j2 + j3;
            } else if (u8 <= 2) {
                int u84 = (u8(inputStream) << 8) + u8(inputStream) + 1;
                lzmaDecoder.copy(inputStream, u84, sevenZip$$ExternalSyntheticLambda0);
                j = j + 3 + u84;
            } else {
                throw new IOException("7z: повреждённый кусок LZMA2");
            }
            lzmaDecoder.flush(sevenZip$$ExternalSyntheticLambda0);
            folderSink.boundary(j, lzmaDecoder);
        }
    }

    static void decodeFolderFrom(Folder folder, InputStream inputStream, long j, final long j2, final FolderSink folderSink) throws IOException {
        if (j == 0) {
            decodeFolder(folder, inputStream, 0L, folderSink);
        } else {
            decodeFolder(folder, inputStream, j, new FolderSink() { // from class: ru.stalker.anomaly.SevenZip.2
                @Override // ru.stalker.anomaly.SevenZip.FolderSink
                public void data(byte[] bArr, int i, int i2) throws IOException {
                    FolderSink.this.data(bArr, i, i2);
                }

                @Override // ru.stalker.anomaly.SevenZip.FolderSink
                public void checkpoint(long j3, long j4) throws IOException {
                    FolderSink.this.checkpoint(j3, j2 + j4);
                }
            });
        }
    }
}
