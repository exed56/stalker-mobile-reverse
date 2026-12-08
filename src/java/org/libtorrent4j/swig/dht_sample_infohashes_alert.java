package org.libtorrent4j.swig;

/* loaded from: classes.dex */
public class dht_sample_infohashes_alert extends alert {
    private transient long swigCPtr;
    public static final alert_category_t static_category = new alert_category_t(libtorrent_jni.dht_sample_infohashes_alert_static_category_get(), false);
    public static final alert_priority priority = alert_priority.swigToEnum(libtorrent_jni.dht_sample_infohashes_alert_priority_get());
    public static final int alert_type = libtorrent_jni.dht_sample_infohashes_alert_alert_type_get();

    protected dht_sample_infohashes_alert(long j, boolean z) {
        super(libtorrent_jni.dht_sample_infohashes_alert_SWIGUpcast(j), z);
        this.swigCPtr = j;
    }

    protected static long getCPtr(dht_sample_infohashes_alert dht_sample_infohashes_alertVar) {
        if (dht_sample_infohashes_alertVar == null) {
            return 0L;
        }
        return dht_sample_infohashes_alertVar.swigCPtr;
    }

    protected static long swigRelease(dht_sample_infohashes_alert dht_sample_infohashes_alertVar) {
        if (dht_sample_infohashes_alertVar == null) {
            return 0L;
        }
        if (!dht_sample_infohashes_alertVar.swigCMemOwn) {
            throw new RuntimeException("Cannot release ownership as memory is not owned");
        }
        long j = dht_sample_infohashes_alertVar.swigCPtr;
        dht_sample_infohashes_alertVar.swigCMemOwn = false;
        dht_sample_infohashes_alertVar.delete();
        return j;
    }

    @Override // org.libtorrent4j.swig.alert
    protected void finalize() {
        delete();
    }

    @Override // org.libtorrent4j.swig.alert
    public synchronized void delete() {
        if (this.swigCPtr != 0) {
            if (this.swigCMemOwn) {
                this.swigCMemOwn = false;
                libtorrent_jni.delete_dht_sample_infohashes_alert(this.swigCPtr);
            }
            this.swigCPtr = 0L;
        }
        super.delete();
    }

    @Override // org.libtorrent4j.swig.alert
    public int type() {
        return libtorrent_jni.dht_sample_infohashes_alert_type(this.swigCPtr, this);
    }

    @Override // org.libtorrent4j.swig.alert
    public alert_category_t category() {
        return new alert_category_t(libtorrent_jni.dht_sample_infohashes_alert_category(this.swigCPtr, this), true);
    }

    @Override // org.libtorrent4j.swig.alert
    public String what() {
        return libtorrent_jni.dht_sample_infohashes_alert_what(this.swigCPtr, this);
    }

    @Override // org.libtorrent4j.swig.alert
    public String message() {
        return libtorrent_jni.dht_sample_infohashes_alert_message(this.swigCPtr, this);
    }

    public void setNode_id(sha1_hash sha1_hashVar) {
        libtorrent_jni.dht_sample_infohashes_alert_node_id_set(this.swigCPtr, this, sha1_hash.getCPtr(sha1_hashVar), sha1_hashVar);
    }

    public sha1_hash getNode_id() {
        long dht_sample_infohashes_alert_node_id_get = libtorrent_jni.dht_sample_infohashes_alert_node_id_get(this.swigCPtr, this);
        if (dht_sample_infohashes_alert_node_id_get == 0) {
            return null;
        }
        return new sha1_hash(dht_sample_infohashes_alert_node_id_get, false);
    }

    public int getNum_infohashes() {
        return libtorrent_jni.dht_sample_infohashes_alert_num_infohashes_get(this.swigCPtr, this);
    }

    public int num_samples() {
        return libtorrent_jni.dht_sample_infohashes_alert_num_samples(this.swigCPtr, this);
    }

    public sha1_hash_vector samples() {
        return new sha1_hash_vector(libtorrent_jni.dht_sample_infohashes_alert_samples(this.swigCPtr, this), true);
    }

    public int num_nodes() {
        return libtorrent_jni.dht_sample_infohashes_alert_num_nodes(this.swigCPtr, this);
    }

    public sha1_hash_udp_endpoint_pair_vector nodes() {
        return new sha1_hash_udp_endpoint_pair_vector(libtorrent_jni.dht_sample_infohashes_alert_nodes(this.swigCPtr, this), true);
    }

    public udp_endpoint get_endpoint() {
        return new udp_endpoint(libtorrent_jni.dht_sample_infohashes_alert_get_endpoint(this.swigCPtr, this), true);
    }

    public long get_interval() {
        return libtorrent_jni.dht_sample_infohashes_alert_get_interval(this.swigCPtr, this);
    }
}
