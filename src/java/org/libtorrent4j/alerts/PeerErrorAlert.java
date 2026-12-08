package org.libtorrent4j.alerts;

import org.libtorrent4j.ErrorCode;
import org.libtorrent4j.Operation;
import org.libtorrent4j.swig.peer_error_alert;

/* loaded from: classes.dex */
public final class PeerErrorAlert extends PeerAlert<peer_error_alert> {
    PeerErrorAlert(peer_error_alert peer_error_alertVar) {
        super(peer_error_alertVar);
    }

    public Operation operation() {
        return Operation.fromSwig(((peer_error_alert) this.alert).getOp());
    }

    public ErrorCode error() {
        return new ErrorCode(((peer_error_alert) this.alert).getError());
    }
}
