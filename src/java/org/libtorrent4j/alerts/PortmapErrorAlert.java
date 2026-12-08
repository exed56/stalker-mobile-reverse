package org.libtorrent4j.alerts;

import org.libtorrent4j.ErrorCode;
import org.libtorrent4j.PortmapTransport;
import org.libtorrent4j.swig.portmap_error_alert;

/* loaded from: classes.dex */
public final class PortmapErrorAlert extends AbstractAlert<portmap_error_alert> {
    PortmapErrorAlert(portmap_error_alert portmap_error_alertVar) {
        super(portmap_error_alertVar);
    }

    public int mapping() {
        return ((portmap_error_alert) this.alert).get_mapping();
    }

    public PortmapTransport mapTransport() {
        return PortmapTransport.fromSwig(((portmap_error_alert) this.alert).getMap_transport().swigValue());
    }

    public ErrorCode error() {
        return new ErrorCode(((portmap_error_alert) this.alert).getError());
    }
}
