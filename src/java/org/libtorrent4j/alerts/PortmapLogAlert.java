package org.libtorrent4j.alerts;

import org.libtorrent4j.PortmapTransport;
import org.libtorrent4j.swig.portmap_log_alert;

/* loaded from: classes.dex */
public final class PortmapLogAlert extends AbstractAlert<portmap_log_alert> {
    PortmapLogAlert(portmap_log_alert portmap_log_alertVar) {
        super(portmap_log_alertVar);
    }

    public PortmapTransport mapType() {
        return PortmapTransport.fromSwig(((portmap_log_alert) this.alert).getMap_transport().swigValue());
    }

    public String logMessage() {
        return ((portmap_log_alert) this.alert).log_message();
    }
}
