package org.libtorrent4j.swig;

import org.libtorrent4j.swig.torrent_status;

/* loaded from: classes.dex */
public class state_changed_alert extends torrent_alert {
    private transient long swigCPtr;
    public static final alert_priority priority = alert_priority.swigToEnum(libtorrent_jni.state_changed_alert_priority_get());
    public static final int alert_type = libtorrent_jni.state_changed_alert_alert_type_get();
    public static final alert_category_t static_category = new alert_category_t(libtorrent_jni.state_changed_alert_static_category_get(), false);

    protected state_changed_alert(long j, boolean z) {
        super(libtorrent_jni.state_changed_alert_SWIGUpcast(j), z);
        this.swigCPtr = j;
    }

    protected static long getCPtr(state_changed_alert state_changed_alertVar) {
        if (state_changed_alertVar == null) {
            return 0L;
        }
        return state_changed_alertVar.swigCPtr;
    }

    protected static long swigRelease(state_changed_alert state_changed_alertVar) {
        if (state_changed_alertVar == null) {
            return 0L;
        }
        if (!state_changed_alertVar.swigCMemOwn) {
            throw new RuntimeException("Cannot release ownership as memory is not owned");
        }
        long j = state_changed_alertVar.swigCPtr;
        state_changed_alertVar.swigCMemOwn = false;
        state_changed_alertVar.delete();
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
                libtorrent_jni.delete_state_changed_alert(this.swigCPtr);
            }
            this.swigCPtr = 0L;
        }
        super.delete();
    }

    @Override // org.libtorrent4j.swig.alert
    public int type() {
        return libtorrent_jni.state_changed_alert_type(this.swigCPtr, this);
    }

    @Override // org.libtorrent4j.swig.alert
    public alert_category_t category() {
        return new alert_category_t(libtorrent_jni.state_changed_alert_category(this.swigCPtr, this), true);
    }

    @Override // org.libtorrent4j.swig.alert
    public String what() {
        return libtorrent_jni.state_changed_alert_what(this.swigCPtr, this);
    }

    @Override // org.libtorrent4j.swig.torrent_alert, org.libtorrent4j.swig.alert
    public String message() {
        return libtorrent_jni.state_changed_alert_message(this.swigCPtr, this);
    }

    public torrent_status.state_t getState() {
        return torrent_status.state_t.swigToEnum(libtorrent_jni.state_changed_alert_state_get(this.swigCPtr, this));
    }

    public torrent_status.state_t getPrev_state() {
        return torrent_status.state_t.swigToEnum(libtorrent_jni.state_changed_alert_prev_state_get(this.swigCPtr, this));
    }
}
