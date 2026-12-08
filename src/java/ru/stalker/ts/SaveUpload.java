package ru.stalker.ts;

import java.io.IOException;
import java.io.OutputStream;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* loaded from: classes2.dex */
final class SaveUpload {
    private long length;
    private final List<byte[]> pieces = new ArrayList();

    SaveUpload(String str, String[] strArr, byte[] bArr, byte[] bArr2, byte[] bArr3) {
        for (int i = 0; i < strArr.length; i += 2) {
            text("--" + str + "\r\nContent-Disposition: form-data; name=\"" + strArr[i] + "\"\r\n\r\n" + strArr[i + 1] + "\r\n");
        }
        file(str, "save", "save.bin", bArr);
        if (bArr2 != null) {
            file(str, "thumb", "thumb.dds", bArr2);
        }
        if (bArr3 != null) {
            file(str, "state", "state.scoc", bArr3);
        }
        text("--" + str + "--\r\n");
    }

    private void file(String str, String str2, String str3, byte[] bArr) {
        text("--" + str + "\r\nContent-Disposition: form-data; name=\"" + str2 + "\"; filename=\"" + str3 + "\"\r\nContent-Type: application/octet-stream\r\n\r\n");
        add(bArr);
        text("\r\n");
    }

    private void text(String str) {
        add(str.getBytes(StandardCharsets.UTF_8));
    }

    private void add(byte[] bArr) {
        this.pieces.add(bArr);
        this.length += bArr.length;
    }

    long length() {
        return this.length;
    }

    void write(OutputStream outputStream) throws IOException {
        Iterator<byte[]> it = this.pieces.iterator();
        while (it.hasNext()) {
            outputStream.write(it.next());
        }
    }
}
