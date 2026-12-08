package org.libtorrent4j.alerts;

import org.libtorrent4j.swig.tracker_warning_alert;

/* loaded from: classes.dex */
public final class TrackerWarningAlert extends TrackerAlert<tracker_warning_alert> {
    TrackerWarningAlert(tracker_warning_alert tracker_warning_alertVar) {
        super(tracker_warning_alertVar);
    }

    public String warningMessage() {
        return ((tracker_warning_alert) this.alert).warning_message();
    }
}
