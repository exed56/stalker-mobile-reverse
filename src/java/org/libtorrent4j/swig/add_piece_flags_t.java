package org.libtorrent4j.swig;

/* loaded from: classes.dex */
public class add_piece_flags_t {
    protected transient boolean swigCMemOwn;
    private transient long swigCPtr;

    protected add_piece_flags_t(long j, boolean z) {
        this.swigCMemOwn = z;
        this.swigCPtr = j;
    }

    protected static long getCPtr(add_piece_flags_t add_piece_flags_tVar) {
        if (add_piece_flags_tVar == null) {
            return 0L;
        }
        return add_piece_flags_tVar.swigCPtr;
    }

    protected static long swigRelease(add_piece_flags_t add_piece_flags_tVar) {
        if (add_piece_flags_tVar == null) {
            return 0L;
        }
        if (!add_piece_flags_tVar.swigCMemOwn) {
            throw new RuntimeException("Cannot release ownership as memory is not owned");
        }
        long j = add_piece_flags_tVar.swigCPtr;
        add_piece_flags_tVar.swigCMemOwn = false;
        add_piece_flags_tVar.delete();
        return j;
    }

    protected void finalize() {
        delete();
    }

    public synchronized void delete() {
        long j = this.swigCPtr;
        if (j != 0) {
            if (this.swigCMemOwn) {
                this.swigCMemOwn = false;
                libtorrent_jni.delete_add_piece_flags_t(j);
            }
            this.swigCPtr = 0L;
        }
    }

    public add_piece_flags_t() {
        this(libtorrent_jni.new_add_piece_flags_t(), true);
    }

    public static add_piece_flags_t all() {
        return new add_piece_flags_t(libtorrent_jni.add_piece_flags_t_all(), true);
    }

    public boolean non_zero() {
        return libtorrent_jni.add_piece_flags_t_non_zero(this.swigCPtr, this);
    }

    public boolean eq(add_piece_flags_t add_piece_flags_tVar) {
        return libtorrent_jni.add_piece_flags_t_eq(this.swigCPtr, this, getCPtr(add_piece_flags_tVar), add_piece_flags_tVar);
    }

    public boolean ne(add_piece_flags_t add_piece_flags_tVar) {
        return libtorrent_jni.add_piece_flags_t_ne(this.swigCPtr, this, getCPtr(add_piece_flags_tVar), add_piece_flags_tVar);
    }

    public add_piece_flags_t or_(add_piece_flags_t add_piece_flags_tVar) {
        return new add_piece_flags_t(libtorrent_jni.add_piece_flags_t_or_(this.swigCPtr, this, getCPtr(add_piece_flags_tVar), add_piece_flags_tVar), true);
    }

    public add_piece_flags_t and_(add_piece_flags_t add_piece_flags_tVar) {
        return new add_piece_flags_t(libtorrent_jni.add_piece_flags_t_and_(this.swigCPtr, this, getCPtr(add_piece_flags_tVar), add_piece_flags_tVar), true);
    }

    public add_piece_flags_t xor_(add_piece_flags_t add_piece_flags_tVar) {
        return new add_piece_flags_t(libtorrent_jni.add_piece_flags_t_xor_(this.swigCPtr, this, getCPtr(add_piece_flags_tVar), add_piece_flags_tVar), true);
    }

    public add_piece_flags_t inv() {
        return new add_piece_flags_t(libtorrent_jni.add_piece_flags_t_inv(this.swigCPtr, this), true);
    }

    public int to_int() {
        return libtorrent_jni.add_piece_flags_t_to_int(this.swigCPtr, this);
    }

    public static add_piece_flags_t from_int(int i) {
        return new add_piece_flags_t(libtorrent_jni.add_piece_flags_t_from_int(i), true);
    }
}
