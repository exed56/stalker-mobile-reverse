package org.libtorrent4j.swig;

/* loaded from: classes.dex */
public class port_filter {
    protected transient boolean swigCMemOwn;
    private transient long swigCPtr;

    protected port_filter(long j, boolean z) {
        this.swigCMemOwn = z;
        this.swigCPtr = j;
    }

    protected static long getCPtr(port_filter port_filterVar) {
        if (port_filterVar == null) {
            return 0L;
        }
        return port_filterVar.swigCPtr;
    }

    protected static long swigRelease(port_filter port_filterVar) {
        if (port_filterVar == null) {
            return 0L;
        }
        if (!port_filterVar.swigCMemOwn) {
            throw new RuntimeException("Cannot release ownership as memory is not owned");
        }
        long j = port_filterVar.swigCPtr;
        port_filterVar.swigCMemOwn = false;
        port_filterVar.delete();
        return j;
    }

    protected void finalize() {
        delete();
    }

    public synchronized void delete() {
        long j = this.swigCPtr;
        if (j != 0) {
            if (this.swigCMemOwn) {
                this.swigCMemOwn = false;
                libtorrent_jni.delete_port_filter(j);
            }
            this.swigCPtr = 0L;
        }
    }

    public port_filter() {
        this(libtorrent_jni.new_port_filter__SWIG_0(), true);
    }

    public port_filter(port_filter port_filterVar) {
        this(libtorrent_jni.new_port_filter__SWIG_1(getCPtr(port_filterVar), port_filterVar), true);
    }

    public void add_rule(int i, int i2, long j) {
        libtorrent_jni.port_filter_add_rule(this.swigCPtr, this, i, i2, j);
    }

    public long access(int i) {
        return libtorrent_jni.port_filter_access(this.swigCPtr, this, i);
    }

    public static final class access_flags {
        public static final access_flags blocked;
        private static int swigNext;
        private static access_flags[] swigValues;
        private final String swigName;
        private final int swigValue;

        static {
            access_flags access_flagsVar = new access_flags("blocked", libtorrent_jni.port_filter_blocked_get());
            blocked = access_flagsVar;
            swigValues = new access_flags[]{access_flagsVar};
            swigNext = 0;
        }

        public final int swigValue() {
            return this.swigValue;
        }

        public String toString() {
            return this.swigName;
        }

        public static access_flags swigToEnum(int i) {
            access_flags[] access_flagsVarArr = swigValues;
            if (i < access_flagsVarArr.length && i >= 0) {
                access_flags access_flagsVar = access_flagsVarArr[i];
                if (access_flagsVar.swigValue == i) {
                    return access_flagsVar;
                }
            }
            int i2 = 0;
            while (true) {
                access_flags[] access_flagsVarArr2 = swigValues;
                if (i2 < access_flagsVarArr2.length) {
                    access_flags access_flagsVar2 = access_flagsVarArr2[i2];
                    if (access_flagsVar2.swigValue == i) {
                        return access_flagsVar2;
                    }
                    i2++;
                } else {
                    throw new IllegalArgumentException("No enum " + access_flags.class + " with value " + i);
                }
            }
        }

        private access_flags(String str) {
            this.swigName = str;
            int i = swigNext;
            swigNext = i + 1;
            this.swigValue = i;
        }

        private access_flags(String str, int i) {
            this.swigName = str;
            this.swigValue = i;
            swigNext = i + 1;
        }

        private access_flags(String str, access_flags access_flagsVar) {
            this.swigName = str;
            int i = access_flagsVar.swigValue;
            this.swigValue = i;
            swigNext = i + 1;
        }
    }
}
