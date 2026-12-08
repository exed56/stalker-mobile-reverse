package org.libtorrent4j.alerts;

import org.libtorrent4j.Entry;
import org.libtorrent4j.Vectors;
import org.libtorrent4j.swig.dht_mutable_item_alert;

/* loaded from: classes.dex */
public final class DhtMutableItemAlert extends AbstractAlert<dht_mutable_item_alert> {
    DhtMutableItemAlert(dht_mutable_item_alert dht_mutable_item_alertVar) {
        super(dht_mutable_item_alertVar);
    }

    public byte[] key() {
        return Vectors.byte_array2bytes(((dht_mutable_item_alert) this.alert).get_key());
    }

    public byte[] signature() {
        return Vectors.byte_array2bytes(((dht_mutable_item_alert) this.alert).get_signature());
    }

    public long seq() {
        return ((dht_mutable_item_alert) this.alert).get_seq();
    }

    public byte[] salt() {
        return Vectors.byte_vector2bytes(((dht_mutable_item_alert) this.alert).get_salt());
    }

    public Entry item() {
        return new Entry(((dht_mutable_item_alert) this.alert).getItem());
    }
}
