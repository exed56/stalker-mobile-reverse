package org.libtorrent4j.swig;

/* loaded from: classes.dex */
public class session extends session_handle {
    private transient long swigCPtr;

    protected session(long j, boolean z) {
        super(libtorrent_jni.session_SWIGUpcast(j), z);
        this.swigCPtr = j;
    }

    protected static long getCPtr(session sessionVar) {
        if (sessionVar == null) {
            return 0L;
        }
        return sessionVar.swigCPtr;
    }

    protected static long swigRelease(session sessionVar) {
        if (sessionVar == null) {
            return 0L;
        }
        if (!sessionVar.swigCMemOwn) {
            throw new RuntimeException("Cannot release ownership as memory is not owned");
        }
        long j = sessionVar.swigCPtr;
        sessionVar.swigCMemOwn = false;
        sessionVar.delete();
        return j;
    }

    @Override // org.libtorrent4j.swig.session_handle
    protected void finalize() {
        delete();
    }

    @Override // org.libtorrent4j.swig.session_handle
    public synchronized void delete() {
        if (this.swigCPtr != 0) {
            if (this.swigCMemOwn) {
                this.swigCMemOwn = false;
                libtorrent_jni.delete_session(this.swigCPtr);
            }
            this.swigCPtr = 0L;
        }
        super.delete();
    }

    public session(session_params session_paramsVar) {
        this(libtorrent_jni.new_session__SWIG_0(session_params.getCPtr(session_paramsVar), session_paramsVar), true);
    }

    public session() {
        this(libtorrent_jni.new_session__SWIG_1(), true);
    }

    public session(session sessionVar) {
        this(libtorrent_jni.new_session__SWIG_2(swigRelease(sessionVar), sessionVar), true);
    }

    public session_proxy abort() {
        return new session_proxy(libtorrent_jni.session_abort(this.swigCPtr, this), true);
    }
}
