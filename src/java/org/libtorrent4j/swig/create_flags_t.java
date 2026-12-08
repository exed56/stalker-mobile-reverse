package org.libtorrent4j.swig;

/* loaded from: classes.dex */
public class create_flags_t {
    protected transient boolean swigCMemOwn;
    private transient long swigCPtr;

    protected create_flags_t(long j, boolean z) {
        this.swigCMemOwn = z;
        this.swigCPtr = j;
    }

    protected static long getCPtr(create_flags_t create_flags_tVar) {
        if (create_flags_tVar == null) {
            return 0L;
        }
        return create_flags_tVar.swigCPtr;
    }

    protected static long swigRelease(create_flags_t create_flags_tVar) {
        if (create_flags_tVar == null) {
            return 0L;
        }
        if (!create_flags_tVar.swigCMemOwn) {
            throw new RuntimeException("Cannot release ownership as memory is not owned");
        }
        long j = create_flags_tVar.swigCPtr;
        create_flags_tVar.swigCMemOwn = false;
        create_flags_tVar.delete();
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
                libtorrent_jni.delete_create_flags_t(j);
            }
            this.swigCPtr = 0L;
        }
    }

    public create_flags_t() {
        this(libtorrent_jni.new_create_flags_t(), true);
    }

    public static create_flags_t all() {
        return new create_flags_t(libtorrent_jni.create_flags_t_all(), true);
    }

    public boolean non_zero() {
        return libtorrent_jni.create_flags_t_non_zero(this.swigCPtr, this);
    }

    public boolean eq(create_flags_t create_flags_tVar) {
        return libtorrent_jni.create_flags_t_eq(this.swigCPtr, this, getCPtr(create_flags_tVar), create_flags_tVar);
    }

    public boolean ne(create_flags_t create_flags_tVar) {
        return libtorrent_jni.create_flags_t_ne(this.swigCPtr, this, getCPtr(create_flags_tVar), create_flags_tVar);
    }

    public create_flags_t or_(create_flags_t create_flags_tVar) {
        return new create_flags_t(libtorrent_jni.create_flags_t_or_(this.swigCPtr, this, getCPtr(create_flags_tVar), create_flags_tVar), true);
    }

    public create_flags_t and_(create_flags_t create_flags_tVar) {
        return new create_flags_t(libtorrent_jni.create_flags_t_and_(this.swigCPtr, this, getCPtr(create_flags_tVar), create_flags_tVar), true);
    }

    public create_flags_t xor_(create_flags_t create_flags_tVar) {
        return new create_flags_t(libtorrent_jni.create_flags_t_xor_(this.swigCPtr, this, getCPtr(create_flags_tVar), create_flags_tVar), true);
    }

    public create_flags_t inv() {
        return new create_flags_t(libtorrent_jni.create_flags_t_inv(this.swigCPtr, this), true);
    }

    public int to_int() {
        return libtorrent_jni.create_flags_t_to_int(this.swigCPtr, this);
    }

    public static create_flags_t from_int(int i) {
        return new create_flags_t(libtorrent_jni.create_flags_t_from_int(i), true);
    }
}
