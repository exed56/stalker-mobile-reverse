package ru.stalker.anomaly;

import android.content.Context;
import android.database.Cursor;
import android.net.Uri;
import android.os.ParcelFileDescriptor;
import android.util.Log;
import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.RandomAccessFile;
import java.io.SequenceInputStream;
import java.nio.ByteBuffer;
import java.nio.channels.FileChannel;
import java.nio.charset.Charset;
import java.nio.charset.StandardCharsets;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.TreeSet;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import java.util.zip.CRC32;
import java.util.zip.Inflater;
import java.util.zip.InflaterInputStream;
import ru.stalker.anomaly.ModCheck;
import ru.stalker.anomaly.ModLibrary;
import ru.stalker.anomaly.SevenZip;

/* loaded from: classes.dex */
final class ModImport {
    private static final int CAP = 2048;
    private static final long PART_LIMIT = 1900000000;
    private static final int TEXT_LIMIT = 4194304;
    private static final String[] TOP = {"configs", "scripts", "textures", "meshes", "sounds", "anims", "shaders", "spawns", "levels", "ai"};
    private static final Pattern MAIN = Pattern.compile("(?i)^(0+[ ._-]|00|main|core|base|required|основ)");

    interface Progress {
        boolean cancelled();

        void stage(String str, long j, long j2);
    }

    ModImport() {
    }

    static final class Item {
        long csize;
        boolean dir;
        int flags;
        long localHeader;
        int method;
        String name;
        SevenZip.Entry seven;
        long size;

        Item() {
        }
    }

    static final class Option {
        boolean def;
        boolean required;
        String title;
        String about = "";
        String group = "";
        final List<String[]> folders = new ArrayList();

        Option() {
        }
    }

    static final class Archive implements AutoCloseable {
        FileChannel ch;
        String fileName;
        long fileSize;
        boolean fomod;
        final List<Item> items = new ArrayList();
        final List<Option> options = new ArrayList();
        ParcelFileDescriptor pfd;
        boolean rar;
        SevenZip seven;
        String title;
        String unsupported;

        Archive() {
        }

        long unpacked() {
            Iterator<Item> it = this.items.iterator();
            long j = 0;
            while (it.hasNext()) {
                j += it.next().size;
            }
            return j;
        }

        @Override // java.lang.AutoCloseable
        public void close() {
            try {
                FileChannel fileChannel = this.ch;
                if (fileChannel != null) {
                    fileChannel.close();
                }
            } catch (IOException unused) {
            }
            try {
                ParcelFileDescriptor parcelFileDescriptor = this.pfd;
                if (parcelFileDescriptor != null) {
                    parcelFileDescriptor.close();
                }
            } catch (IOException unused2) {
            }
        }
    }

    static final class Result {
        long bytes;
        int capped;
        int files;
        String id;
        int rawDb;
        int rawHeavy;
        long rawHeavyBytes;
        ModCheck.Report report;
        int skippedBin;
        int skippedShaders;
        final Map<String, byte[]> texts = new HashMap();
        final Map<String, Long> sizes = new LinkedHashMap();

        Result() {
        }
    }

    static Archive open(Context context, Uri uri) throws IOException {
        Archive archive = new Archive();
        archive.fileName = displayName(context, uri);
        archive.pfd = context.getContentResolver().openFileDescriptor(uri, "r");
        if (archive.pfd == null) {
            throw new IOException("файл не открывается");
        }
        archive.ch = new FileInputStream(archive.pfd.getFileDescriptor()).getChannel();
        archive.fileSize = archive.ch.size();
        archive.fileName.toLowerCase(Locale.ROOT);
        archive.title = cleanTitle(archive.fileName);
        byte[] bArr = new byte[6];
        readAt(archive.ch, 0L, bArr, 0, 6);
        byte b = bArr[0];
        if (b == 80 && bArr[1] == 75) {
            readZip(archive);
        } else if (b == 55 && bArr[1] == 122) {
            read7z(archive);
        } else {
            if (b != 82 || bArr[1] != 97 || bArr[2] != 114) {
                archive.unsupported = "Это не архив zip, 7z или rar.";
                return archive;
            }
            readRar(archive);
        }
        detectOptions(archive);
        return archive;
    }

    static String displayName(Context context, Uri uri) {
        Uri uri2;
        String string;
        try {
            uri2 = uri;
            try {
                Cursor query = context.getContentResolver().query(uri2, new String[]{"_display_name"}, null, null, null);
                if (query != null) {
                    try {
                        if (query.moveToFirst() && (string = query.getString(0)) != null) {
                            if (!string.isEmpty()) {
                                if (query != null) {
                                    query.close();
                                }
                                return string;
                            }
                        }
                    } finally {
                    }
                }
                if (query != null) {
                    query.close();
                }
            } catch (Exception unused) {
            }
        } catch (Exception unused2) {
            uri2 = uri;
        }
        String lastPathSegment = uri2.getLastPathSegment();
        return lastPathSegment == null ? "мод" : lastPathSegment.substring(lastPathSegment.lastIndexOf(47) + 1);
    }

    static String cleanTitle(String str) {
        String trim = str.replaceAll("\\.(zip|7z|rar)$", "").replaceAll("(?i)\\.(zip|7z)$", "").replace('_', ' ').replaceAll("\\s+", " ").trim();
        return trim.isEmpty() ? "Мой мод" : trim;
    }

    private static void readAt(FileChannel fileChannel, long j, byte[] bArr, int i, int i2) throws IOException {
        ByteBuffer wrap = ByteBuffer.wrap(bArr, i, i2);
        while (wrap.hasRemaining()) {
            if (fileChannel.read(wrap, (wrap.position() - i) + j) < 0) {
                throw new IOException("файл оборвался");
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static InputStream stream(FileChannel fileChannel, long j, long j2) {
        return new InputStream(j, j2, fileChannel) { // from class: ru.stalker.anomaly.ModImport.1
            long left;
            final byte[] one = new byte[1];
            long pos;
            final /* synthetic */ FileChannel val$ch;
            final /* synthetic */ long val$from;
            final /* synthetic */ long val$length;

            {
                this.val$from = j;
                this.val$length = j2;
                this.val$ch = fileChannel;
                this.pos = j;
                this.left = j2;
            }

            @Override // java.io.InputStream
            public int read() throws IOException {
                if (read(this.one, 0, 1) <= 0) {
                    return -1;
                }
                return this.one[0] & 255;
            }

            @Override // java.io.InputStream
            public int read(byte[] bArr, int i, int i2) throws IOException {
                int read;
                long j3 = this.left;
                if (j3 <= 0 || (read = this.val$ch.read(ByteBuffer.wrap(bArr, i, (int) Math.min(i2, j3)), this.pos)) <= 0) {
                    return -1;
                }
                long j4 = read;
                this.pos += j4;
                this.left -= j4;
                return read;
            }
        };
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static long le(byte[] bArr, int i, int i2) {
        long j = 0;
        for (int i3 = i2 - 1; i3 >= 0; i3--) {
            j = (j << 8) | (bArr[i + i3] & 255);
        }
        return j;
    }

    private static void readZip(Archive archive) throws IOException {
        int i;
        int i2;
        long j = archive.fileSize;
        int min = (int) Math.min(j, 65557L);
        byte[] bArr = new byte[min];
        readAt(archive.ch, j - min, bArr, 0, min);
        int i3 = min - 22;
        while (true) {
            if (i3 < 0) {
                i3 = -1;
                break;
            } else if (bArr[i3] == 80 && bArr[i3 + 1] == 75 && bArr[i3 + 2] == 5 && bArr[i3 + 3] == 6) {
                break;
            } else {
                i3--;
            }
        }
        if (i3 < 0) {
            throw new IOException("zip: нет оглавления — архив повреждён или недокачан");
        }
        int i4 = 2;
        long le = le(bArr, i3 + 10, 2);
        int i5 = 4;
        long le2 = le(bArr, i3 + 12, 4);
        long le3 = le(bArr, i3 + 16, 4);
        if (i3 >= 20 && bArr[i3 - 20] == 80 && bArr[i3 - 19] == 75 && bArr[i3 - 18] == 6 && bArr[i3 - 17] == 7) {
            byte[] bArr2 = new byte[56];
            readAt(archive.ch, le(bArr, i3 - 12, 8), bArr2, 0, 56);
            le = le(bArr2, 32, 8);
            le2 = le(bArr2, 40, 8);
            le3 = le(bArr2, 48, 8);
        }
        long j2 = le3;
        if (le2 > 268435456) {
            throw new IOException("zip: оглавление слишком большое");
        }
        int i6 = (int) le2;
        byte[] bArr3 = new byte[i6];
        readAt(archive.ch, j2, bArr3, 0, i6);
        Charset forName = Charset.forName("IBM866");
        int i7 = 0;
        long j3 = 0;
        while (j3 < le && (i = i7 + 46) <= i6) {
            if (le(bArr3, i7, i5) != 33639248) {
                throw new IOException("zip: испорчено оглавление");
            }
            Item item = new Item();
            item.flags = (int) le(bArr3, i7 + 8, i4);
            item.method = (int) le(bArr3, i7 + 10, i4);
            item.csize = le(bArr3, i7 + 20, i5);
            item.size = le(bArr3, i7 + 24, i5);
            int le4 = (int) le(bArr3, i7 + 28, i4);
            long j4 = j3;
            int le5 = (int) le(bArr3, i7 + 30, i4);
            int le6 = (int) le(bArr3, i7 + 32, i4);
            long j5 = le;
            item.localHeader = le(bArr3, i7 + 42, 4);
            item.name = new String(bArr3, i, le4, (item.flags & CAP) != 0 ? StandardCharsets.UTF_8 : forName).replace('\\', '/');
            int i8 = i + le4;
            int i9 = i8 + le5;
            while (true) {
                int i10 = i8 + 4;
                if (i10 <= i9) {
                    Charset charset = forName;
                    int i11 = i7;
                    int le7 = (int) le(bArr3, i8, 2);
                    int i12 = i9;
                    int le8 = (int) le(bArr3, i8 + 2, 2);
                    if (le7 == 1) {
                        i2 = i8;
                        if (item.size == 4294967295L) {
                            item.size = le(bArr3, i10, 8);
                            i10 = i2 + 12;
                        }
                        if (item.csize == 4294967295L) {
                            item.csize = le(bArr3, i10, 8);
                            i10 += 8;
                        }
                        if (item.localHeader == 4294967295L) {
                            item.localHeader = le(bArr3, i10, 8);
                        }
                    } else {
                        i2 = i8;
                    }
                    i8 = i2 + le8 + 4;
                    forName = charset;
                    i7 = i11;
                    i9 = i12;
                }
            }
            item.dir = item.name.endsWith("/");
            archive.items.add(item);
            i7 += le4 + 46 + le5 + le6;
            forName = forName;
            i5 = 4;
            i4 = 2;
            j3 = j4 + 1;
            le = j5;
        }
    }

    private static InputStream zipEntry(Archive archive, Item item) throws IOException {
        if ((item.flags & 1) != 0) {
            throw new IOException("файл в архиве под паролем: " + item.name);
        }
        byte[] bArr = new byte[30];
        readAt(archive.ch, item.localHeader, bArr, 0, 30);
        if (le(bArr, 0, 4) != 67324752) {
            throw new IOException("zip: испорчен файл " + item.name);
        }
        InputStream stream = stream(archive.ch, item.localHeader + 30 + le(bArr, 26, 2) + le(bArr, 28, 2), item.csize);
        if (item.method == 0) {
            return stream;
        }
        if (item.method == 8) {
            return new InflaterInputStream(stream, new Inflater(true), 65536);
        }
        throw new IOException("zip: способ сжатия " + item.method + " не поддерживается (" + item.name + "). Перепакуйте архив обычным zip или 7z.");
    }

    private static void read7z(Archive archive) throws IOException {
        final FileChannel fileChannel = archive.ch;
        archive.seven = SevenZip.read(new SevenZip.Ranges() { // from class: ru.stalker.anomaly.ModImport$$ExternalSyntheticLambda3
            @Override // ru.stalker.anomaly.SevenZip.Ranges
            public final InputStream open(long j, long j2) {
                InputStream stream;
                stream = ModImport.stream(fileChannel, j, j2);
                return stream;
            }
        });
        long j = 0;
        for (SevenZip.Folder folder : archive.seven.folders) {
            j = Math.max(j, folder.packPos + folder.packSize);
        }
        long size = fileChannel.size();
        if (j > size) {
            throw new IOException("Архив скачан не до конца: не хватает около " + Math.max(1L, (j - size) >> 20) + " МБ. Скачайте его заново целиком и добавьте снова.");
        }
        for (SevenZip.Entry entry : archive.seven.entries) {
            Item item = new Item();
            item.name = entry.name.replace('\\', '/');
            item.size = entry.size;
            item.dir = entry.dir;
            item.seven = entry;
            archive.items.add(item);
        }
    }

    private static void readRar(Archive archive) throws IOException {
        archive.rar = true;
        ModRar modRar = new ModRar(archive.pfd);
        while (modRar.next()) {
            try {
                Item item = new Item();
                item.name = modRar.name;
                item.size = Math.max(0L, modRar.size);
                item.dir = modRar.dir;
                if (modRar.encrypted) {
                    throw new IOException("архив под паролем: " + modRar.name);
                }
                archive.items.add(item);
            } catch (Throwable th) {
                try {
                    modRar.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
                throw th;
            }
        }
        modRar.close();
    }

    private static int topIndex(String str) {
        String[] split = str.split("/");
        for (int i = 0; i < split.length - 1; i++) {
            if (split[i].equals("gamedata")) {
                return i;
            }
        }
        return -1;
    }

    private static String rootOf(String str) {
        String lowerCase = str.toLowerCase(Locale.ROOT);
        int indexOf = lowerCase.indexOf("gamedata/");
        while (indexOf > 0 && lowerCase.charAt(indexOf - 1) != '/') {
            indexOf = lowerCase.indexOf("gamedata/", indexOf + 1);
        }
        if (indexOf >= 0) {
            return str.substring(0, indexOf + 9);
        }
        String[] split = lowerCase.split("/");
        int i = 0;
        for (int i2 = 0; i2 < split.length - 1; i2++) {
            for (String str2 : TOP) {
                if (split[i2].equals(str2)) {
                    return str.substring(0, i);
                }
            }
            i += split[i2].length() + 1;
        }
        return null;
    }

    private static void detectOptions(Archive archive) {
        String rootOf;
        String str = null;
        Item item = null;
        for (Item item2 : archive.items) {
            if (item2.name.toLowerCase(Locale.ROOT).endsWith("fomod/moduleconfig.xml")) {
                item = item2;
            }
        }
        if (item != null) {
            try {
                readFomod(archive, item);
                if (!archive.options.isEmpty()) {
                    archive.fomod = true;
                    return;
                }
            } catch (Exception e) {
                Log.w("ModImport", "fomod: " + String.valueOf(e));
                archive.options.clear();
            }
        }
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        for (Item item3 : archive.items) {
            if (!item3.dir && (rootOf = rootOf(item3.name)) != null) {
                Integer num = (Integer) linkedHashMap.get(rootOf);
                linkedHashMap.put(rootOf, Integer.valueOf(num == null ? 1 : num.intValue() + 1));
            }
        }
        ArrayList<String> arrayList = new ArrayList(linkedHashMap.keySet());
        Collections.sort(arrayList, new Comparator() { // from class: ru.stalker.anomaly.ModImport$$ExternalSyntheticLambda0
            @Override // java.util.Comparator
            public final int compare(Object obj, Object obj2) {
                return ((String) obj).compareToIgnoreCase((String) obj2);
            }
        });
        char c = '/';
        int i = 0;
        if (arrayList.size() > 1) {
            str = (String) arrayList.get(0);
            for (String str2 : arrayList) {
                while (!str2.startsWith(str)) {
                    str = str.substring(0, Math.max(0, str.lastIndexOf(47, str.length() - 2) + 1));
                }
            }
        }
        Iterator it = arrayList.iterator();
        while (true) {
            String str3 = "Мод целиком";
            if (!it.hasNext()) {
                break;
            }
            String str4 = (String) it.next();
            Option option = new Option();
            String replaceAll = (str != null ? str4.substring(str.length()) : str4).replaceAll("(?i)/?gamedata/$", "");
            if (!replaceAll.isEmpty()) {
                str3 = replaceAll.replace(c, ' ').replace('_', ' ').trim();
            }
            option.title = str3;
            option.about = String.valueOf(linkedHashMap.get(str4)) + " " + ShopPage.plural(((Integer) linkedHashMap.get(str4)).intValue(), "файл", "файла", "файлов");
            option.folders.add(new String[]{str4, ""});
            archive.options.add(option);
            c = '/';
        }
        if (archive.options.size() == 1) {
            archive.options.get(0).required = true;
            archive.options.get(0).def = true;
        } else {
            boolean z = false;
            for (Option option2 : archive.options) {
                if (MAIN.matcher(option2.title).find() || "Мод целиком".equals(option2.title)) {
                    option2.def = true;
                    z = true;
                }
            }
            if (!z && !archive.options.isEmpty()) {
                archive.options.get(0).def = true;
            }
        }
        for (Item item4 : archive.items) {
            if (!item4.dir && isDb(item4.name)) {
                i++;
            }
        }
        if (i > 0) {
            Option option3 = new Option();
            option3.title = "Архивы игры (.db)";
            option3.about = i + " " + ShopPage.plural(i, "архив", "архива", "архивов");
            option3.folders.add(new String[]{"@db", "@db"});
            option3.def = true;
            if (archive.options.isEmpty()) {
                option3.required = true;
            }
            archive.options.add(option3);
        }
        if (archive.options.isEmpty()) {
            archive.unsupported = "В архиве нет файлов игры (папки gamedata, configs, scripts, textures…). Возможно, это не мод для «Аномалии» или он упакован внутрь ещё одного архива — распакуйте его.";
        }
    }

    private static byte[] readSmall(Archive archive, Item item) throws IOException {
        if (item.size > 4194304) {
            throw new IOException("слишком большой");
        }
        if (archive.rar) {
            ModRar modRar = new ModRar(archive.pfd);
            do {
                try {
                    if (!modRar.next()) {
                        modRar.close();
                        throw new IOException("нет файла " + item.name);
                    }
                } catch (Throwable th) {
                    try {
                        modRar.close();
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                    }
                    throw th;
                }
            } while (!modRar.name.equals(item.name));
            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream((int) item.size);
            InputStream stream = modRar.stream();
            byte[] bArr = new byte[32768];
            while (true) {
                int read = stream.read(bArr);
                if (read <= 0) {
                    byte[] byteArray = byteArrayOutputStream.toByteArray();
                    modRar.close();
                    return byteArray;
                }
                byteArrayOutputStream.write(bArr, 0, read);
            }
        } else {
            if (archive.seven != null) {
                final ByteArrayOutputStream byteArrayOutputStream2 = new ByteArrayOutputStream();
                final SevenZip.Entry entry = item.seven;
                SevenZip.Folder folder = archive.seven.folders.get(entry.folder);
                try {
                    SevenZip.decodeFolder(folder, stream(archive.ch, folder.packPos, folder.packSize), 0L, new SevenZip.FolderSink() { // from class: ru.stalker.anomaly.ModImport.2
                        long pos = 0;

                        @Override // ru.stalker.anomaly.SevenZip.FolderSink
                        public void checkpoint(long j, long j2) {
                        }

                        @Override // ru.stalker.anomaly.SevenZip.FolderSink
                        public void data(byte[] bArr2, int i, int i2) throws IOException {
                            long max = Math.max(this.pos, SevenZip.Entry.this.offset);
                            long j = i2;
                            long min = Math.min(this.pos + j, SevenZip.Entry.this.offset + SevenZip.Entry.this.size);
                            if (min > max) {
                                byteArrayOutputStream2.write(bArr2, i + ((int) (max - this.pos)), (int) (min - max));
                            }
                            long j2 = this.pos + j;
                            this.pos = j2;
                            if (j2 >= SevenZip.Entry.this.offset + SevenZip.Entry.this.size) {
                                throw new StopDecode();
                            }
                        }
                    });
                } catch (StopDecode unused) {
                }
                return byteArrayOutputStream2.toByteArray();
            }
            InputStream zipEntry = zipEntry(archive, item);
            try {
                ByteArrayOutputStream byteArrayOutputStream3 = new ByteArrayOutputStream((int) item.size);
                byte[] bArr2 = new byte[32768];
                while (true) {
                    int read2 = zipEntry.read(bArr2);
                    if (read2 <= 0) {
                        break;
                    }
                    byteArrayOutputStream3.write(bArr2, 0, read2);
                }
                byte[] byteArray2 = byteArrayOutputStream3.toByteArray();
                if (zipEntry != null) {
                    zipEntry.close();
                }
                return byteArray2;
            } catch (Throwable th3) {
                if (zipEntry != null) {
                    try {
                        zipEntry.close();
                    } catch (Throwable th4) {
                        th3.addSuppressed(th4);
                    }
                }
                throw th3;
            }
        }
    }

    private static final class StopDecode extends IOException {
        private StopDecode() {
        }
    }

    private static void readFomod(Archive archive, Item item) throws Exception {
        String decode = decode(readSmall(archive, item));
        String substring = item.name.substring(0, item.name.toLowerCase(Locale.ROOT).lastIndexOf("fomod/"));
        Option option = new Option();
        option.title = "Основа";
        option.def = true;
        option.required = true;
        Matcher matcher = Pattern.compile("(?s)<requiredInstallFiles>(.*?)</requiredInstallFiles>").matcher(decode);
        if (matcher.find()) {
            folders(matcher.group(1), substring, option);
        }
        if (!option.folders.isEmpty()) {
            archive.options.add(option);
        }
        Matcher matcher2 = Pattern.compile("(?s)<group\\s+([^>]*)>(.*?)</group>").matcher(decode);
        while (matcher2.find()) {
            String attr = attr(matcher2.group(1), "name");
            String attr2 = attr(matcher2.group(1), "type");
            Matcher matcher3 = Pattern.compile("(?s)<plugin\\s+([^>]*)>(.*?)</plugin>").matcher(matcher2.group(2));
            boolean z = true;
            while (matcher3.find()) {
                Option option2 = new Option();
                option2.title = attr(matcher3.group(1), "name");
                option2.group = attr;
                Matcher matcher4 = Pattern.compile("(?s)<description>(.*?)</description>").matcher(matcher3.group(2));
                if (matcher4.find()) {
                    option2.about = matcher4.group(1).replaceAll("<[^>]+>", "").replaceAll("\\s+", " ").trim();
                }
                Matcher matcher5 = Pattern.compile("<type\\s+name=\"([A-Za-z]+)\"").matcher(matcher3.group(2));
                String group = matcher5.find() ? matcher5.group(1) : "Optional";
                option2.required = group.equals("Required");
                option2.def = option2.required || group.equals("Recommended") || (z && ("SelectExactlyOne".equals(attr2) || "SelectAtLeastOne".equals(attr2)));
                folders(matcher3.group(2), substring, option2);
                if (!option2.folders.isEmpty()) {
                    archive.options.add(option2);
                }
                z = false;
            }
        }
    }

    private static void folders(String str, String str2, Option option) {
        Matcher matcher = Pattern.compile("<(folder|file)\\s+([^>]*?)/?>").matcher(str);
        while (matcher.find()) {
            String replace = attr(matcher.group(2), "source").replace('\\', '/');
            String replace2 = attr(matcher.group(2), "destination").replace('\\', '/');
            if (!replace.isEmpty()) {
                String str3 = str2 + replace;
                if (matcher.group(1).equals("folder") && !str3.endsWith("/")) {
                    str3 = str3 + "/";
                }
                if (replace2.toLowerCase(Locale.ROOT).startsWith("gamedata")) {
                    replace2 = replace2.substring(8);
                }
                String replaceAll = replace2.replaceAll("^/+", "");
                if (!replaceAll.isEmpty() && matcher.group(1).equals("folder") && !replaceAll.endsWith("/")) {
                    replaceAll = replaceAll + "/";
                }
                option.folders.add(new String[]{str3, replaceAll});
            }
        }
    }

    private static String attr(String str, String str2) {
        Matcher matcher = Pattern.compile(str2 + "\\s*=\\s*\"([^\"]*)\"").matcher(str);
        return matcher.find() ? matcher.group(1) : "";
    }

    private static String decode(byte[] bArr) {
        return (bArr.length >= 2 && (bArr[0] & 255) == 255 && (bArr[1] & 255) == 254) ? new String(bArr, 2, bArr.length - 2, StandardCharsets.UTF_16LE) : (bArr.length >= 2 && (bArr[0] & 255) == 254 && (bArr[1] & 255) == 255) ? new String(bArr, 2, bArr.length - 2, StandardCharsets.UTF_16BE) : (bArr.length < 3 || (bArr[0] & 255) != 239) ? new String(bArr, StandardCharsets.UTF_8) : new String(bArr, 3, bArr.length - 3, StandardCharsets.UTF_8);
    }

    static boolean isDb(String str) {
        String lowerCase = str.toLowerCase(Locale.ROOT);
        String substring = lowerCase.substring(lowerCase.lastIndexOf(47) + 1);
        return (substring.startsWith(".") || !substring.matches(".*\\.(x?db[0-9a-z]?)$") || substring.endsWith(".dbf")) ? false : true;
    }

    private static String target(String str, List<Option> list, int[] iArr) {
        boolean regionMatches;
        String str2 = null;
        for (int i = 0; i < list.size(); i++) {
            for (String[] strArr : list.get(i).folders) {
                if (strArr[0].equals("@db")) {
                    if (isDb(str)) {
                        str2 = "@db/" + str.substring(str.lastIndexOf(47) + 1).toLowerCase(Locale.ROOT);
                        iArr[0] = i;
                    }
                } else {
                    String str3 = strArr[0];
                    if (str3.endsWith("/") || str3.isEmpty()) {
                        regionMatches = str.regionMatches(true, 0, str3, 0, str3.length());
                    } else {
                        regionMatches = str.equalsIgnoreCase(str3);
                    }
                    if (regionMatches) {
                        String substring = str.substring((str3.endsWith("/") || str3.isEmpty()) ? str3.length() : str.lastIndexOf(47) + 1);
                        if (substring.toLowerCase(Locale.ROOT).startsWith("gamedata/")) {
                            substring = substring.substring(9);
                        }
                        String replaceAll = (strArr[1] + substring).toLowerCase(Locale.ROOT).replaceAll("^/+", "");
                        if (!replaceAll.isEmpty() && !replaceAll.endsWith("/")) {
                            iArr[0] = i;
                            str2 = replaceAll;
                        }
                    }
                }
            }
        }
        return str2;
    }

    private static final class DbWriter {
        File cur;
        long dataStart;
        final File dir;
        final String id;
        RandomAccessFile out;
        int part = 0;
        final List<Object[]> toc = new ArrayList();
        final Map<String, Integer> tocIndex = new HashMap();
        final Map<String, Integer> tocPrio = new HashMap();
        final List<File> done = new ArrayList();
        final byte[] buf = new byte[65536];

        DbWriter(File file, String str) {
            this.dir = file;
            this.id = str;
        }

        private void begin() throws IOException {
            String str;
            this.part++;
            File file = this.dir;
            String str2 = this.id;
            int i = this.part;
            if (i == 1) {
                str = "";
            } else {
                str = "_" + i;
            }
            this.cur = new File(file, str2 + str + ".db.part");
            RandomAccessFile randomAccessFile = new RandomAccessFile(this.cur, "rw");
            this.out = randomAccessFile;
            randomAccessFile.setLength(0L);
            byte[] bytes = "[header]\r\nauto_load = true\r\ncreator = \"stalker-mobile.ru (телефон)\"\r\nentry_point = $fs_root$\\gamedata\\\r\n".getBytes(ModLibrary.CP1251);
            this.out.write(ModImport.le32(666));
            this.out.write(ModImport.le32(bytes.length));
            this.out.write(bytes);
            this.dataStart = this.out.getFilePointer();
            this.out.write(ModImport.le32(0));
            this.out.write(ModImport.le32(0));
            this.toc.clear();
            this.tocIndex.clear();
            this.tocPrio.clear();
        }

        void add(String str, InputStream inputStream, long j, int i, Result result) throws IOException {
            DbWriter dbWriter;
            long copy;
            Integer num = this.tocPrio.get(str);
            if (num != null && num.intValue() > i) {
                skip(inputStream, j);
                return;
            }
            RandomAccessFile randomAccessFile = this.out;
            if (randomAccessFile == null || (randomAccessFile.getFilePointer() + j > ModImport.PART_LIMIT && !this.toc.isEmpty())) {
                if (this.out != null) {
                    finish();
                }
                begin();
            }
            long filePointer = this.out.getFilePointer();
            CRC32 crc32 = new CRC32();
            if (!str.endsWith(".dds") || j <= 128) {
                dbWriter = this;
                copy = copy(inputStream, j, crc32);
            } else {
                dbWriter = this;
                copy = dbWriter.writeDds(inputStream, j, crc32, result);
            }
            Object[] objArr = {str, Long.valueOf(copy), Integer.valueOf((int) crc32.getValue()), Long.valueOf(filePointer)};
            Integer num2 = dbWriter.tocIndex.get(str);
            if (num2 != null) {
                dbWriter.toc.set(num2.intValue(), objArr);
            } else {
                dbWriter.tocIndex.put(str, Integer.valueOf(dbWriter.toc.size()));
                dbWriter.toc.add(objArr);
            }
            dbWriter.tocPrio.put(str, Integer.valueOf(i));
        }

        private long copy(InputStream inputStream, long j, CRC32 crc32) throws IOException {
            long j2 = j;
            while (j2 > 0) {
                int read = inputStream.read(this.buf, 0, (int) Math.min(r2.length, j2));
                if (read <= 0) {
                    throw new IOException("архив оборвался");
                }
                crc32.update(this.buf, 0, read);
                this.out.write(this.buf, 0, read);
                j2 -= read;
            }
            return j;
        }

        private static void skip(InputStream inputStream, long j) throws IOException {
            int read;
            byte[] bArr = new byte[32768];
            while (j > 0 && (read = inputStream.read(bArr, 0, (int) Math.min(32768, j))) > 0) {
                j -= read;
            }
        }

        private long writeDds(InputStream inputStream, long j, CRC32 crc32, Result result) throws IOException {
            byte[] bArr = new byte[148];
            int readFully = ModImport.readFully(inputStream, bArr, 0, (int) Math.min(148L, j));
            long j2 = readFully;
            long j3 = j - j2;
            DdsCap plan = readFully >= 128 ? DdsCap.plan(bArr, readFully, j) : null;
            if (plan == null && DdsCap.rawHeavy(bArr, readFully, j)) {
                result.rawHeavy++;
                result.rawHeavyBytes += j;
            }
            if (plan == null) {
                crc32.update(bArr, 0, readFully);
                this.out.write(bArr, 0, readFully);
                return j2 + copy(inputStream, j3, crc32);
            }
            result.capped++;
            byte[] bArr2 = plan.header;
            crc32.update(bArr2, 0, bArr2.length);
            this.out.write(bArr2);
            SequenceInputStream sequenceInputStream = new SequenceInputStream(new ByteArrayInputStream(bArr, plan.head, readFully - plan.head), inputStream);
            skip(sequenceInputStream, plan.skip);
            copy(sequenceInputStream, plan.keep, crc32);
            skip(sequenceInputStream, ((j - plan.head) - plan.skip) - plan.keep);
            return bArr2.length + plan.keep;
        }

        void finish() throws IOException {
            RandomAccessFile randomAccessFile = this.out;
            if (randomAccessFile == null) {
                return;
            }
            long filePointer = randomAccessFile.getFilePointer();
            this.out.seek(this.dataStart);
            this.out.write(ModImport.le32(0));
            this.out.write(ModImport.le32((int) ((filePointer - this.dataStart) - 8)));
            this.out.seek(filePointer);
            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
            TreeSet treeSet = new TreeSet();
            Iterator<Object[]> it = this.toc.iterator();
            while (it.hasNext()) {
                String[] split = ((String) it.next()[0]).split("/");
                StringBuilder sb = new StringBuilder();
                for (int i = 0; i < split.length - 1; i++) {
                    sb.append(split[i]);
                    sb.append('/');
                    treeSet.add(sb.toString());
                }
            }
            Iterator it2 = treeSet.iterator();
            while (it2.hasNext()) {
                entry(byteArrayOutputStream, ((String) it2.next()).replace('/', '\\'), 0L, 0, 0L);
            }
            for (Object[] objArr : this.toc) {
                entry(byteArrayOutputStream, ((String) objArr[0]).replace('/', '\\'), ((Long) objArr[1]).longValue(), ((Integer) objArr[2]).intValue(), ((Long) objArr[3]).longValue());
            }
            byte[] byteArray = byteArrayOutputStream.toByteArray();
            this.out.write(ModImport.le32(1));
            this.out.write(ModImport.le32(byteArray.length));
            this.out.write(byteArray);
            this.out.close();
            this.out = null;
            File file = new File(this.dir, this.cur.getName().replace(".db.part", ".db"));
            if (!this.cur.renameTo(file)) {
                throw new IOException("не удалось сохранить " + file.getName());
            }
            this.done.add(file);
        }

        private static void entry(ByteArrayOutputStream byteArrayOutputStream, String str, long j, int i, long j2) {
            byte[] bytes = str.getBytes(ModLibrary.CP1251);
            int length = bytes.length + 16;
            byteArrayOutputStream.write(length & 255);
            byteArrayOutputStream.write((length >> 8) & 255);
            int i2 = (int) j;
            byteArrayOutputStream.write(ModImport.le32(i2), 0, 4);
            byteArrayOutputStream.write(ModImport.le32(i2), 0, 4);
            byteArrayOutputStream.write(ModImport.le32(i), 0, 4);
            byteArrayOutputStream.write(bytes, 0, bytes.length);
            byteArrayOutputStream.write(ModImport.le32((int) j2), 0, 4);
        }

        void abort() {
            try {
                RandomAccessFile randomAccessFile = this.out;
                if (randomAccessFile != null) {
                    randomAccessFile.close();
                }
            } catch (IOException unused) {
            }
            File file = this.cur;
            if (file != null) {
                file.delete();
            }
            Iterator<File> it = this.done.iterator();
            while (it.hasNext()) {
                it.next().delete();
            }
        }
    }

    static int readFully(InputStream inputStream, byte[] bArr, int i, int i2) throws IOException {
        int i3 = 0;
        while (i3 < i2) {
            int read = inputStream.read(bArr, i + i3, i2 - i3);
            if (read <= 0) {
                break;
            }
            i3 += read;
        }
        return i3;
    }

    static byte[] le32(int i) {
        return new byte[]{(byte) i, (byte) (i >> 8), (byte) (i >> 16), (byte) (i >> 24)};
    }

    static final class DdsCap {
        int head;
        byte[] header;
        long keep;
        long skip;

        DdsCap() {
        }

        static boolean rawHeavy(byte[] bArr, int i, long j) {
            if (i >= 128 && j >= 4194304 && bArr[0] == 68 && bArr[1] == 68 && bArr[2] == 83 && bArr[3] == 32) {
                int le = (((int) ModImport.le(bArr, 8, 4)) & 131072) != 0 ? (int) ModImport.le(bArr, 28, 4) : 1;
                int le2 = (int) ModImport.le(bArr, 80, 4);
                if (le <= 1 && (le2 & 4) == 0) {
                    return true;
                }
            }
            return false;
        }

        static DdsCap plan(byte[] bArr, int i, long j) {
            DdsCap ddsCap;
            int i2;
            int i3;
            int i4;
            int i5;
            int i6;
            if (bArr[0] != 68 || bArr[1] != 68 || bArr[2] != 83 || bArr[3] != 32) {
                return null;
            }
            int le = (int) ModImport.le(bArr, 8, 4);
            long le2 = ModImport.le(bArr, 12, 4);
            long le3 = ModImport.le(bArr, 16, 4);
            if ((131072 & le) != 0) {
                ddsCap = null;
                i2 = (int) ModImport.le(bArr, 28, 4);
            } else {
                ddsCap = null;
                i2 = 1;
            }
            DdsCap ddsCap2 = ddsCap;
            int le4 = (int) ModImport.le(bArr, 80, 4);
            String str = new String(bArr, 84, 4, StandardCharsets.ISO_8859_1);
            int le5 = (int) ModImport.le(bArr, 88, 4);
            if ((ModImport.le(bArr, 112, 4) & 2097664) == 0 && i2 > 1) {
                long j2 = le3;
                if (Math.max(j2, le2) > 2048) {
                    int i7 = 128;
                    if ((le4 & 4) != 0) {
                        if (str.equals("DX10")) {
                            if (i < 148) {
                                return ddsCap2;
                            }
                            long le6 = ModImport.le(bArr, 128, 4);
                            long le7 = ModImport.le(bArr, 132, 4);
                            long le8 = ModImport.le(bArr, 136, 4);
                            long le9 = ModImport.le(bArr, 140, 4);
                            if (le7 == 3 && (le8 & 4) == 0 && le9 <= 1) {
                                if ((le6 < 70 || le6 > 72) && (le6 < 79 || le6 > 81)) {
                                    i6 = ((le6 >= 73 && le6 <= 78) || (le6 >= 82 && le6 <= 84) || (le6 >= 94 && le6 <= 99)) ? 16 : 8;
                                }
                                i7 = 148;
                                i4 = i6;
                            }
                            return ddsCap2;
                        }
                        if (str.equals("DXT1") || str.equals("BC1 ") || str.equals("ATI1") || str.startsWith("BC4")) {
                            i4 = 8;
                        } else {
                            if (!str.startsWith("DXT") && !str.equals("ATI2") && !str.startsWith("BC5")) {
                                return ddsCap2;
                            }
                            i4 = 16;
                        }
                        i3 = 0;
                    } else {
                        if (le5 != 8 && le5 != 16 && le5 != 24 && le5 != 32) {
                            return ddsCap2;
                        }
                        i3 = le5;
                        i4 = 0;
                    }
                    long j3 = 0;
                    int i8 = 0;
                    while (Math.max(j2, le2) > 2048 && i2 - i8 > 1) {
                        long j4 = le2;
                        j3 += level(j2, j4, i4, i3);
                        j2 = Math.max(1L, j2 / 2);
                        le2 = Math.max(1L, j4 / 2);
                        i8++;
                    }
                    long j5 = le2;
                    long j6 = 0;
                    int i9 = 0;
                    while (true) {
                        i5 = i2 - i8;
                        if (i9 >= i5) {
                            break;
                        }
                        j6 += level(Math.max(1L, j2 >> i9), Math.max(1L, j5 >> i9), i4, i3);
                        i9++;
                        i2 = i2;
                        i8 = i8;
                    }
                    if ((j - i7) - j3 < j6) {
                        return ddsCap2;
                    }
                    DdsCap ddsCap3 = new DdsCap();
                    byte[] bArr2 = new byte[i7];
                    ddsCap3.header = bArr2;
                    System.arraycopy(bArr, 0, bArr2, 0, i7);
                    put(ddsCap3.header, 12, (int) j5);
                    put(ddsCap3.header, 16, (int) j2);
                    put(ddsCap3.header, 28, i5);
                    if ((524288 & le) != 0) {
                        put(ddsCap3.header, 20, (int) level(j2, j5, i4, i3));
                    }
                    ddsCap3.head = i7;
                    ddsCap3.skip = j3;
                    ddsCap3.keep = j6;
                    return ddsCap3;
                }
            }
            return ddsCap2;
        }

        private static long level(long j, long j2, int i, int i2) {
            if (i > 0) {
                return Math.max(1L, (j + 3) / 4) * Math.max(1L, (j2 + 3) / 4) * i;
            }
            return ((j * j2) * i2) / 8;
        }

        private static void put(byte[] bArr, int i, int i2) {
            bArr[i] = (byte) i2;
            bArr[i + 1] = (byte) (i2 >> 8);
            bArr[i + 2] = (byte) (i2 >> 16);
            bArr[i + 3] = (byte) (i2 >> 24);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static boolean textual(String str) {
        return str.endsWith(".script") || str.endsWith(".ltx") || str.endsWith(".xml");
    }

    private static boolean skipped(String str, Result result) {
        if (str.startsWith("shaders/") && !str.startsWith("shaders/gl")) {
            result.skippedShaders++;
            return true;
        }
        if (!str.startsWith("bin/") && !str.endsWith(".dll") && !str.endsWith(".exe") && !str.endsWith(".pdb")) {
            return str.equals("fsgame.ltx") || str.startsWith("appdata/");
        }
        result.skippedBin++;
        return true;
    }

    static Result install(Context context, Archive archive, List<Option> list, ModLibrary modLibrary, String str, Progress progress) throws IOException {
        return install(context, archive, list, modLibrary, str, null, null, progress);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Removed duplicated region for block: B:81:0x04d6  */
    /* JADX WARN: Removed duplicated region for block: B:84:0x04db  */
    /* JADX WARN: Type inference failed for: r8v12 */
    /* JADX WARN: Type inference failed for: r8v2 */
    /* JADX WARN: Type inference failed for: r8v3, types: [boolean, int] */
    /* JADX WARN: Type inference failed for: r8v6 */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    static ru.stalker.anomaly.ModImport.Result install(android.content.Context r29, ru.stalker.anomaly.ModImport.Archive r30, java.util.List<ru.stalker.anomaly.ModImport.Option> r31, ru.stalker.anomaly.ModLibrary r32, java.lang.String r33, java.lang.String r34, org.json.JSONObject r35, ru.stalker.anomaly.ModImport.Progress r36) throws java.io.IOException {
        /*
            Method dump skipped, instructions count: 1277
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.anomaly.ModImport.install(android.content.Context, ru.stalker.anomaly.ModImport$Archive, java.util.List, ru.stalker.anomaly.ModLibrary, java.lang.String, java.lang.String, org.json.JSONObject, ru.stalker.anomaly.ModImport$Progress):ru.stalker.anomaly.ModImport$Result");
    }

    private static void put(DbWriter dbWriter, String str, InputStream inputStream, long j, int i, Result result) throws IOException {
        if (str.startsWith("@db/")) {
            FileOutputStream fileOutputStream = new FileOutputStream(new File(dbWriter.dir, str.substring(4)));
            try {
                byte[] bArr = new byte[65536];
                long j2 = j;
                while (j2 > 0) {
                    int read = inputStream.read(bArr, 0, (int) Math.min(65536, j2));
                    if (read <= 0) {
                        throw new IOException("архив оборвался на " + str);
                    }
                    fileOutputStream.write(bArr, 0, read);
                    j2 -= read;
                }
                fileOutputStream.close();
                result.rawDb++;
                result.files++;
                result.bytes += j;
                result.sizes.put(str, Long.valueOf(j));
            } finally {
            }
        } else {
            if (textual(str) && j <= 4194304) {
                int i2 = (int) j;
                byte[] bArr2 = new byte[i2];
                if (readFully(inputStream, bArr2, 0, i2) != i2) {
                    throw new IOException("архив оборвался на " + str);
                }
                result.texts.put(str, bArr2);
                dbWriter.add(str, new ByteArrayInputStream(bArr2), j, i, result);
            } else {
                dbWriter.add(str, inputStream, j, i, result);
            }
            if (!result.sizes.containsKey(str)) {
                result.files++;
            }
            result.sizes.put(str, Long.valueOf(j));
            result.bytes += j;
        }
    }

    private static void decodeSevenFolder(final Archive archive, final SevenZip.Folder folder, List<Option> list, DbWriter dbWriter, Result result, Progress progress, long[] jArr, long j) throws IOException {
        long j2;
        long j3;
        SevenZip.Entry entry;
        ArrayList<SevenZip.Entry> arrayList = new ArrayList();
        for (SevenZip.Entry entry2 : folder.files) {
            if (!entry2.dir) {
                arrayList.add(entry2);
            }
        }
        Collections.sort(arrayList, new Comparator() { // from class: ru.stalker.anomaly.ModImport$$ExternalSyntheticLambda1
            @Override // java.util.Comparator
            public final int compare(Object obj, Object obj2) {
                int compare;
                compare = Long.compare(((SevenZip.Entry) obj).offset, ((SevenZip.Entry) obj2).offset);
                return compare;
            }
        });
        int[] iArr = new int[1];
        final ChunkFeeder chunkFeeder = new ChunkFeeder();
        final Progress progress2 = progress;
        Thread thread = new Thread(new Runnable() { // from class: ru.stalker.anomaly.ModImport$$ExternalSyntheticLambda2
            @Override // java.lang.Runnable
            public final void run() {
                ModImport.lambda$decodeSevenFolder$2(SevenZip.Folder.this, archive, progress2, chunkFeeder);
            }
        }, "mod-7z");
        thread.start();
        long j4 = 5000;
        try {
            long j5 = 0;
            for (SevenZip.Entry entry3 : arrayList) {
                if (entry3.offset > j5) {
                    chunkFeeder.skip(entry3.offset - j5);
                }
                long j6 = entry3.offset;
                String target = target(entry3.name.replace('\\', '/'), list, iArr);
                InputStream limited = chunkFeeder.limited(entry3.size);
                if (target != null && !skipped(target, result)) {
                    progress2.stage("Распаковываю: " + target, jArr[0], j);
                    long j7 = j4;
                    try {
                        j3 = j6;
                        j2 = j7;
                        entry = entry3;
                        try {
                            put(dbWriter, target, limited, entry3.size, iArr[0], result);
                            jArr[0] = jArr[0] + entry.size;
                            j5 = entry.size + j3;
                            progress2 = progress;
                            j4 = j2;
                        } catch (Throwable th) {
                            th = th;
                            chunkFeeder.cancel();
                            try {
                                thread.join(j2);
                            } catch (InterruptedException unused) {
                            }
                            throw th;
                        }
                    } catch (Throwable th2) {
                        th = th2;
                        j2 = j7;
                        chunkFeeder.cancel();
                        thread.join(j2);
                        throw th;
                    }
                }
                j3 = j6;
                j2 = j4;
                entry = entry3;
                if (target != null) {
                    result.sizes.put(target, Long.valueOf(entry.size));
                }
                chunkFeeder.skip(entry.size);
                j5 = entry.size + j3;
                progress2 = progress;
                j4 = j2;
            }
            j2 = j4;
            chunkFeeder.drain();
            chunkFeeder.cancel();
            try {
                thread.join(j2);
            } catch (InterruptedException unused2) {
            }
            if (chunkFeeder.error != null) {
                String th3 = chunkFeeder.error.getMessage() == null ? chunkFeeder.error.toString() : chunkFeeder.error.getMessage();
                if (th3.startsWith("LZMA") || th3.startsWith("7z: LZMA2") || th3.contains("повреждённ")) {
                    th3 = "Архив повреждён: распаковка сбилась внутри сжатых данных (" + th3 + "). Так бывает, когда архив скачан с обрывом или качалкой в несколько потоков. Скачайте его заново (лучше браузером или с ModDB) и добавьте снова.";
                }
                throw new IOException(th3);
            }
        } catch (Throwable th4) {
            th = th4;
            j2 = j4;
        }
    }

    static /* synthetic */ void lambda$decodeSevenFolder$2(SevenZip.Folder folder, Archive archive, final Progress progress, final ChunkFeeder chunkFeeder) {
        try {
            SevenZip.decodeFolder(folder, stream(archive.ch, folder.packPos, folder.packSize), 0L, new SevenZip.FolderSink() { // from class: ru.stalker.anomaly.ModImport.3
                @Override // ru.stalker.anomaly.SevenZip.FolderSink
                public void checkpoint(long j, long j2) {
                }

                @Override // ru.stalker.anomaly.SevenZip.FolderSink
                public void data(byte[] bArr, int i, int i2) throws IOException {
                    if (Progress.this.cancelled()) {
                        throw new IOException("отменено");
                    }
                    chunkFeeder.push(bArr, i, i2);
                }
            });
            chunkFeeder.end(null);
        } catch (Throwable th) {
            chunkFeeder.end(th);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    static final class ChunkFeeder {
        private boolean cancelled;
        private byte[] cur;
        private int curPos;
        private boolean ended;
        Throwable error;
        private final ArrayDeque<byte[]> q;
        private long queued;

        private ChunkFeeder() {
            this.q = new ArrayDeque<>();
        }

        synchronized void push(byte[] bArr, int i, int i2) throws IOException {
            while (this.queued > 8388608 && !this.cancelled) {
                try {
                    wait();
                } catch (InterruptedException unused) {
                    throw new IOException("прервано");
                }
            }
            if (this.cancelled) {
                throw new IOException("отменено");
            }
            byte[] bArr2 = new byte[i2];
            System.arraycopy(bArr, i, bArr2, 0, i2);
            this.q.add(bArr2);
            this.queued += i2;
            notifyAll();
        }

        synchronized void end(Throwable th) {
            this.error = th;
            this.ended = true;
            notifyAll();
        }

        synchronized void cancel() {
            this.cancelled = true;
            this.q.clear();
            notifyAll();
        }

        private synchronized boolean fill() throws IOException {
            while (true) {
                byte[] bArr = this.cur;
                if (bArr != null && this.curPos < bArr.length) {
                    return true;
                }
                if (!this.q.isEmpty()) {
                    this.cur = this.q.poll();
                    this.curPos = 0;
                    this.queued -= r0.length;
                    notifyAll();
                } else {
                    if (this.ended) {
                        if (this.error != null) {
                            throw new IOException(this.error.getMessage() == null ? this.error.toString() : this.error.getMessage());
                        }
                        return false;
                    }
                    try {
                        wait();
                    } catch (InterruptedException unused) {
                        throw new IOException("прервано");
                    }
                }
            }
        }

        int read(byte[] bArr, int i, int i2) throws IOException {
            if (!fill()) {
                return -1;
            }
            int min = Math.min(i2, this.cur.length - this.curPos);
            System.arraycopy(this.cur, this.curPos, bArr, i, min);
            this.curPos += min;
            return min;
        }

        void skip(long j) throws IOException {
            byte[] bArr = new byte[65536];
            while (j > 0) {
                int read = read(bArr, 0, (int) Math.min(65536, j));
                if (read <= 0) {
                    throw new IOException("архив оборвался");
                }
                j -= read;
            }
        }

        void drain() throws IOException {
            while (read(new byte[65536], 0, 65536) > 0) {
            }
        }

        InputStream limited(long j) {
            return new InputStream(j) { // from class: ru.stalker.anomaly.ModImport.ChunkFeeder.1
                long left;
                final /* synthetic */ long val$size;

                {
                    this.val$size = j;
                    this.left = j;
                }

                @Override // java.io.InputStream
                public int read() throws IOException {
                    byte[] bArr = new byte[1];
                    if (read(bArr, 0, 1) <= 0) {
                        return -1;
                    }
                    return bArr[0] & 255;
                }

                @Override // java.io.InputStream
                public int read(byte[] bArr, int i, int i2) throws IOException {
                    long j2 = this.left;
                    if (j2 <= 0) {
                        return -1;
                    }
                    int read = ChunkFeeder.this.read(bArr, i, (int) Math.min(i2, j2));
                    if (read > 0) {
                        this.left -= read;
                    }
                    return read;
                }
            };
        }
    }

    static ModCheck.Files files(final Result result) {
        return new ModCheck.Files() { // from class: ru.stalker.anomaly.ModImport.4
            @Override // ru.stalker.anomaly.ModCheck.Files
            public List<String> paths() {
                return new ArrayList(Result.this.sizes.keySet());
            }

            @Override // ru.stalker.anomaly.ModCheck.Files
            public long size(String str) {
                Long l = Result.this.sizes.get(str);
                if (l == null) {
                    return 0L;
                }
                return l.longValue();
            }

            @Override // ru.stalker.anomaly.ModCheck.Files
            public byte[] text(String str) {
                return Result.this.texts.get(str);
            }
        };
    }

    static ModCheck.Files files(ModLibrary modLibrary, ModLibrary.Mod mod) {
        List<ModLibrary.Entry> index = modLibrary.index(mod);
        final HashMap hashMap = new HashMap();
        for (ModLibrary.Entry entry : index) {
            hashMap.put(entry.path, entry);
        }
        return new ModCheck.Files() { // from class: ru.stalker.anomaly.ModImport.5
            @Override // ru.stalker.anomaly.ModCheck.Files
            public List<String> paths() {
                return new ArrayList(hashMap.keySet());
            }

            @Override // ru.stalker.anomaly.ModCheck.Files
            public long size(String str) {
                ModLibrary.Entry entry2 = (ModLibrary.Entry) hashMap.get(str);
                if (entry2 == null) {
                    return 0L;
                }
                return entry2.size;
            }

            @Override // ru.stalker.anomaly.ModCheck.Files
            public byte[] text(String str) {
                ModLibrary.Entry entry2 = (ModLibrary.Entry) hashMap.get(str);
                if (entry2 == null || !ModImport.textual(str)) {
                    return null;
                }
                return ModLibrary.read(entry2, ModImport.TEXT_LIMIT);
            }
        };
    }

    static void deleteTree(File file) {
        if (file == null || !file.exists()) {
            return;
        }
        File[] listFiles = file.listFiles();
        if (listFiles != null) {
            for (File file2 : listFiles) {
                deleteTree(file2);
            }
        }
        file.delete();
    }
}
