package org.libtorrent4j.alerts;

import org.libtorrent4j.swig.log_alert;

/* loaded from: classes.dex */
public final class LogAlert extends AbstractAlert<log_alert> {
    LogAlert(log_alert log_alertVar) {
        super(log_alertVar);
    }

    public String logMessage() {
        return ((log_alert) this.alert).log_message();
    }
}
