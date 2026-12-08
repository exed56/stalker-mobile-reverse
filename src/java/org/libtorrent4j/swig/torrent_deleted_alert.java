package org.libtorrent4j.swig;

/* loaded from: classes.dex */
public class torrent_deleted_alert extends torrent_alert {
    private transient long swigCPtr;
    public static final alert_priority priority = alert_priority.swigToEnum(libtorrent_jni.torrent_deleted_alert_priority_get());
    public static final int alert_type = libtorrent_jni.torrent_deleted_alert_alert_type_get();
    public static final alert_category_t static_category = new alert_category_t(libtorrent_jni.torrent_deleted_alert_static_category_get(), false);

    protected torrent_deleted_alert(long j, boolean z) {
        super(libtorrent_jni.torrent_deleted_alert_SWIGUpcast(j), z);
        this.swigCPtr = j;
    }

    protected static long getCPtr(torrent_deleted_alert torrent_deleted_alertVar) {
        if (torrent_deleted_alertVar == null) {
            return 0L;
        }
        return torrent_deleted_alertVar.swigCPtr;
    }

    protected static long swigRelease(torrent_deleted_alert torrent_deleted_alertVar) {
        if (torrent_deleted_alertVar == null) {
            return 0L;
        }
        if (!torrent_deleted_alertVar.swigCMemOwn) {
            throw new RuntimeException("Cannot release ownership as memory is not owned");
        }
        long j = torrent_deleted_alertVar.swigCPtr;
        torrent_deleted_alertVar.swigCMemOwn = false;
        torrent_deleted_alertVar.delete();
        return j;
    }

    @Override // org.libtorrent4j.swig.torrent_alert, org.libtorrent4j.swig.alert
    protected void finalize() {
        delete();
    }

    @Override // org.libtorrent4j.swig.torrent_alert, org.libtorrent4j.swig.alert
    public synchronized void delete() {
        if (this.swigCPtr != 0) {
            if (this.swigCMemOwn) {
                this.swigCMemOwn = false;
                libtorrent_jni.delete_torrent_deleted_alert(this.swigCPtr);
            }
            this.swigCPtr = 0L;
        }
        super.delete();
    }

    @Override // org.libtorrent4j.swig.alert
    public int type() {
        return libtorrent_jni.torrent_deleted_alert_type(this.swigCPtr, this);
    }

    @Override // org.libtorrent4j.swig.alert
    public alert_category_t category() {
        return new alert_category_t(libtorrent_jni.torrent_deleted_alert_category(this.swigCPtr, this), true);
    }

    @Override // org.libtorrent4j.swig.alert
    public String what() {
        return libtorrent_jni.torrent_deleted_alert_what(this.swigCPtr, this);
    }

    @Override // org.libtorrent4j.swig.torrent_alert, org.libtorrent4j.swig.alert
    public String message() {
        return libtorrent_jni.torrent_deleted_alert_message(this.swigCPtr, this);
    }

    public void setInfo_hashes(info_hash_t info_hash_tVar) {
        libtorrent_jni.torrent_deleted_alert_info_hashes_set(this.swigCPtr, this, info_hash_t.getCPtr(info_hash_tVar), info_hash_tVar);
    }

    public info_hash_t getInfo_hashes() {
        long j = libtorrent_jni.torrent_deleted_alert_info_hashes_get(this.swigCPtr, this);
        if (j == 0) {
            return null;
        }
        return new info_hash_t(j, false);
    }
}
