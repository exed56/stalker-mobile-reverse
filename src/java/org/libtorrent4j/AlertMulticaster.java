package org.libtorrent4j;

import org.libtorrent4j.alerts.Alert;

/* loaded from: classes.dex */
final class AlertMulticaster implements AlertListener {
    private final AlertListener a;
    private final AlertListener b;

    @Override // org.libtorrent4j.AlertListener
    public int[] types() {
        return null;
    }

    public AlertMulticaster(AlertListener alertListener, AlertListener alertListener2) {
        this.a = alertListener;
        this.b = alertListener2;
    }

    @Override // org.libtorrent4j.AlertListener
    public void alert(Alert<?> alert) {
        this.a.alert(alert);
        this.b.alert(alert);
    }

    public static AlertListener add(AlertListener alertListener, AlertListener alertListener2) {
        return addInternal(alertListener, alertListener2);
    }

    public static AlertListener remove(AlertListener alertListener, AlertListener alertListener2) {
        return removeInternal(alertListener, alertListener2);
    }

    private AlertListener remove(AlertListener alertListener) {
        AlertListener alertListener2 = this.a;
        if (alertListener == alertListener2) {
            return this.b;
        }
        if (alertListener == this.b) {
            return alertListener2;
        }
        AlertListener removeInternal = removeInternal(alertListener2, alertListener);
        AlertListener removeInternal2 = removeInternal(this.b, alertListener);
        return (removeInternal == this.a && removeInternal2 == this.b) ? this : addInternal(removeInternal, removeInternal2);
    }

    private static AlertListener addInternal(AlertListener alertListener, AlertListener alertListener2) {
        return alertListener == null ? alertListener2 : alertListener2 == null ? alertListener : new AlertMulticaster(alertListener, alertListener2);
    }

    private static AlertListener removeInternal(AlertListener alertListener, AlertListener alertListener2) {
        if (alertListener == alertListener2 || alertListener == null) {
            return null;
        }
        return alertListener instanceof AlertMulticaster ? ((AlertMulticaster) alertListener).remove(alertListener2) : alertListener;
    }
}
