package org.libtorrent4j.alerts;

import org.libtorrent4j.PortmapProtocol;
import org.libtorrent4j.PortmapTransport;
import org.libtorrent4j.swig.portmap_alert;

/* loaded from: classes.dex */
public final class PortmapAlert extends AbstractAlert<portmap_alert> {
    PortmapAlert(portmap_alert portmap_alertVar) {
        super(portmap_alertVar);
    }

    public int mapping() {
        return ((portmap_alert) this.alert).get_mapping();
    }

    public int externalPort() {
        return ((portmap_alert) this.alert).getExternal_port();
    }

    public PortmapTransport mapTransport() {
        return PortmapTransport.fromSwig(((portmap_alert) this.alert).getMap_transport().swigValue());
    }

    public PortmapProtocol mapProtocol() {
        return PortmapProtocol.fromSwig(((portmap_alert) this.alert).getMap_protocol().swigValue());
    }
}
