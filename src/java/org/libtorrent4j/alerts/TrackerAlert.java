package org.libtorrent4j.alerts;

import org.libtorrent4j.TcpEndpoint;
import org.libtorrent4j.swig.protocol_version;
import org.libtorrent4j.swig.tracker_alert;

/* loaded from: classes.dex */
public class TrackerAlert<T extends tracker_alert> extends TorrentAlert<T> {
    TrackerAlert(T t) {
        super(t);
    }

    public TcpEndpoint localEndpoint() {
        return new TcpEndpoint(((tracker_alert) this.alert).get_local_endpoint());
    }

    public String trackerUrl() {
        return ((tracker_alert) this.alert).tracker_url();
    }

    public protocol_version getVersion() {
        return ((tracker_alert) this.alert).getVersion();
    }
}
