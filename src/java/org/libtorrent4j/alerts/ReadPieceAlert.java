package org.libtorrent4j.alerts;

import org.libtorrent4j.ErrorCode;
import org.libtorrent4j.swig.read_piece_alert;

/* loaded from: classes.dex */
public final class ReadPieceAlert extends TorrentAlert<read_piece_alert> {
    ReadPieceAlert(read_piece_alert read_piece_alertVar) {
        super(read_piece_alertVar);
    }

    public ErrorCode error() {
        return new ErrorCode(((read_piece_alert) this.alert).getError());
    }

    public long bufferPtr() {
        return ((read_piece_alert) this.alert).buffer_ptr();
    }

    public int piece() {
        return ((read_piece_alert) this.alert).getPiece();
    }

    public int size() {
        return ((read_piece_alert) this.alert).getSize();
    }
}
