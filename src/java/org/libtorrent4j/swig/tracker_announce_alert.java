package org.libtorrent4j.swig;

/* loaded from: classes.dex */
public class tracker_announce_alert extends tracker_alert {
    private transient long swigCPtr;
    public static final alert_priority priority = alert_priority.swigToEnum(libtorrent_jni.tracker_announce_alert_priority_get());
    public static final int alert_type = libtorrent_jni.tracker_announce_alert_alert_type_get();
    public static final alert_category_t static_category = new alert_category_t(libtorrent_jni.tracker_announce_alert_static_category_get(), false);

    protected tracker_announce_alert(long j, boolean z) {
        super(libtorrent_jni.tracker_announce_alert_SWIGUpcast(j), z);
        this.swigCPtr = j;
    }

    protected static long getCPtr(tracker_announce_alert tracker_announce_alertVar) {
        if (tracker_announce_alertVar == null) {
            return 0L;
        }
        return tracker_announce_alertVar.swigCPtr;
    }

    protected static long swigRelease(tracker_announce_alert tracker_announce_alertVar) {
        if (tracker_announce_alertVar == null) {
            return 0L;
        }
        if (!tracker_announce_alertVar.swigCMemOwn) {
            throw new RuntimeException("Cannot release ownership as memory is not owned");
        }
        long j = tracker_announce_alertVar.swigCPtr;
        tracker_announce_alertVar.swigCMemOwn = false;
        tracker_announce_alertVar.delete();
        return j;
    }

    @Override // org.libtorrent4j.swig.tracker_alert, org.libtorrent4j.swig.torrent_alert, org.libtorrent4j.swig.alert
    protected void finalize() {
        delete();
    }

    @Override // org.libtorrent4j.swig.tracker_alert, org.libtorrent4j.swig.torrent_alert, org.libtorrent4j.swig.alert
    public synchronized void delete() {
        if (this.swigCPtr != 0) {
            if (this.swigCMemOwn) {
                this.swigCMemOwn = false;
                libtorrent_jni.delete_tracker_announce_alert(this.swigCPtr);
            }
            this.swigCPtr = 0L;
        }
        super.delete();
    }

    @Override // org.libtorrent4j.swig.alert
    public int type() {
        return libtorrent_jni.tracker_announce_alert_type(this.swigCPtr, this);
    }

    @Override // org.libtorrent4j.swig.alert
    public alert_category_t category() {
        return new alert_category_t(libtorrent_jni.tracker_announce_alert_category(this.swigCPtr, this), true);
    }

    @Override // org.libtorrent4j.swig.alert
    public String what() {
        return libtorrent_jni.tracker_announce_alert_what(this.swigCPtr, this);
    }

    @Override // org.libtorrent4j.swig.tracker_alert, org.libtorrent4j.swig.torrent_alert, org.libtorrent4j.swig.alert
    public String message() {
        return libtorrent_jni.tracker_announce_alert_message(this.swigCPtr, this);
    }

    public event_t getEvent() {
        return event_t.swigToEnum(libtorrent_jni.tracker_announce_alert_event_get(this.swigCPtr, this));
    }
}
