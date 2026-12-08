package org.libtorrent4j;

import org.libtorrent4j.swig.bitfield;
import org.libtorrent4j.swig.torrent_status;

/* loaded from: classes.dex */
public final class PieceIndexBitfield {
    private final bitfield f;
    private final torrent_status ts;

    public PieceIndexBitfield(bitfield bitfieldVar) {
        this(bitfieldVar, null);
    }

    PieceIndexBitfield(bitfield bitfieldVar, torrent_status torrent_statusVar) {
        this.f = bitfieldVar;
        this.ts = torrent_statusVar;
    }

    public bitfield swig() {
        return this.f;
    }

    public torrent_status ts() {
        return this.ts;
    }

    public boolean getBit(int i) {
        return this.f.get_bit(i);
    }

    public void clearBit(int i) {
        this.f.clear_bit(i);
    }

    public void setBit(int i) {
        this.f.set_bit(i);
    }

    public boolean isAllSet() {
        return this.f.all_set();
    }

    public boolean isNoneSet() {
        return this.f.none_set();
    }

    public int size() {
        return this.f.size();
    }

    public boolean isEmpty() {
        return this.f.empty();
    }

    public int count() {
        return this.f.count();
    }

    public int findFirstSet() {
        return this.f.find_first_set();
    }

    public int findLastClear() {
        return this.f.find_last_clear();
    }

    public void resize(int i, boolean z) {
        this.f.resize(i, z);
    }

    public void resize(int i) {
        this.f.resize(i);
    }

    public void setAll() {
        this.f.set_all();
    }

    public void clearAll() {
        this.f.clear_all();
    }

    public void clear() {
        this.f.clear();
    }
}
