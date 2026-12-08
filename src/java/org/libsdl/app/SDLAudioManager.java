package org.libsdl.app;

import android.content.Context;
import android.media.AudioDeviceCallback;
import android.media.AudioDeviceInfo;
import android.media.AudioManager;
import android.media.AudioRecord;
import android.media.AudioTrack;
import android.os.Build;
import android.os.Process;
import android.util.Log;
import java.util.Arrays;
import java.util.function.Consumer;
import java.util.function.Predicate;
import org.libtorrent4j.SessionHandle;

/* loaded from: classes.dex */
public class SDLAudioManager {
    private static final int[] NO_DEVICES = new int[0];
    protected static final String TAG = "SDLAudio";
    private static AudioDeviceCallback mAudioDeviceCallback;
    protected static AudioRecord mAudioRecord;
    protected static AudioTrack mAudioTrack;
    protected static Context mContext;

    public static native void addAudioDevice(boolean z, int i);

    public static native int nativeSetupJNI();

    public static native void removeAudioDevice(boolean z, int i);

    public static void initialize() {
        mAudioTrack = null;
        mAudioRecord = null;
        mAudioDeviceCallback = null;
        mAudioDeviceCallback = new AnonymousClass1();
    }

    /* renamed from: org.libsdl.app.SDLAudioManager$1, reason: invalid class name */
    class AnonymousClass1 extends AudioDeviceCallback {
        AnonymousClass1() {
        }

        @Override // android.media.AudioDeviceCallback
        public void onAudioDevicesAdded(AudioDeviceInfo[] audioDeviceInfoArr) {
            Arrays.stream(audioDeviceInfoArr).forEach(new Consumer() { // from class: org.libsdl.app.SDLAudioManager$1$$ExternalSyntheticLambda1
                @Override // java.util.function.Consumer
                public final void accept(Object obj) {
                    SDLAudioManager.addAudioDevice(r1.isSink(), ((AudioDeviceInfo) obj).getId());
                }
            });
        }

        @Override // android.media.AudioDeviceCallback
        public void onAudioDevicesRemoved(AudioDeviceInfo[] audioDeviceInfoArr) {
            Arrays.stream(audioDeviceInfoArr).forEach(new Consumer() { // from class: org.libsdl.app.SDLAudioManager$1$$ExternalSyntheticLambda0
                @Override // java.util.function.Consumer
                public final void accept(Object obj) {
                    SDLAudioManager.removeAudioDevice(r1.isSink(), ((AudioDeviceInfo) obj).getId());
                }
            });
        }
    }

    public static void setContext(Context context) {
        mContext = context;
        if (context != null) {
            registerAudioDeviceCallback();
        }
    }

    public static void release(Context context) {
        unregisterAudioDeviceCallback(context);
    }

    protected static String getAudioFormatString(int i) {
        if (i == 2) {
            return "16-bit";
        }
        if (i == 3) {
            return "8-bit";
        }
        if (i == 4) {
            return "float";
        }
        return Integer.toString(i);
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    protected static int[] open(boolean z, int i, int i2, int i3, int i4, int i5) {
        int i6;
        int i7;
        int i8;
        int i9;
        int minBufferSize;
        int[] iArr;
        String str;
        char c;
        int i10;
        char c2;
        int[] iArr2;
        int i11;
        int i12 = i3;
        String str2 = z ? "capture" : "playback";
        Log.v(TAG, "Opening " + str2 + ", requested " + i4 + " frames of " + i12 + " channel " + getAudioFormatString(i2) + " audio at " + i + " Hz");
        int i13 = i2;
        if (i13 == 4) {
            if (Build.VERSION.SDK_INT < (z ? 23 : 21)) {
                i13 = 2;
            }
        }
        if (i13 == 2) {
            i6 = 2;
        } else if (i13 == 3) {
            i6 = 1;
        } else if (i13 != 4) {
            Log.v(TAG, "Requested format " + i13 + ", getting ENCODING_PCM_16BIT");
            i6 = 2;
            i13 = 2;
        } else {
            i6 = 4;
        }
        int i14 = 12;
        if (!z) {
            i7 = 1;
            switch (i12) {
                case 1:
                    i8 = i6;
                    i9 = 4;
                    break;
                case 2:
                    i8 = i6;
                    i9 = i14;
                    break;
                case 3:
                    i14 = 28;
                    i8 = i6;
                    i9 = i14;
                    break;
                case SessionHandle.DHT_ANNOUNCE_SSL_TORRENT /* 4 */:
                    i14 = 204;
                    i8 = i6;
                    i9 = i14;
                    break;
                case 5:
                    i14 = 220;
                    i8 = i6;
                    i9 = i14;
                    break;
                case 6:
                    i14 = 252;
                    i8 = i6;
                    i9 = i14;
                    break;
                case 7:
                    i14 = 1276;
                    i8 = i6;
                    i9 = i14;
                    break;
                case 8:
                    i14 = 6396;
                    i8 = i6;
                    i9 = i14;
                    break;
                default:
                    Log.v(TAG, "Requested " + i12 + " channels, getting stereo");
                    i8 = i6;
                    i9 = 12;
                    i12 = 2;
                    break;
            }
        } else {
            if (i12 != 1) {
                i7 = 1;
                if (i12 != 2) {
                    Log.v(TAG, "Requested " + i12 + " channels, getting stereo");
                    i8 = i6;
                    i9 = 12;
                    i12 = 2;
                }
            } else {
                i7 = 1;
                i14 = 16;
            }
            i8 = i6;
            i9 = i14;
        }
        int i15 = i12 * i8;
        if (z) {
            minBufferSize = AudioRecord.getMinBufferSize(i, i9, i13);
        } else {
            minBufferSize = AudioTrack.getMinBufferSize(i, i9, i13);
        }
        int max = Math.max(i4, ((minBufferSize + i15) - 1) / i15);
        int[] iArr3 = new int[4];
        if (z) {
            if (mAudioRecord == null) {
                iArr2 = iArr3;
                i11 = i7;
                AudioRecord audioRecord = new AudioRecord(0, i, i9, i13, i15 * max);
                mAudioRecord = audioRecord;
                if (audioRecord.getState() != i11) {
                    Log.e(TAG, "Failed during initialization of AudioRecord");
                    mAudioRecord.release();
                    mAudioRecord = null;
                    return null;
                }
                if (i5 != 0) {
                    mAudioRecord.setPreferredDevice(getOutputAudioDeviceInfo(i5));
                }
                mAudioRecord.startRecording();
            } else {
                iArr2 = iArr3;
                i11 = i7;
            }
            iArr2[0] = mAudioRecord.getSampleRate();
            iArr2[i11] = mAudioRecord.getAudioFormat();
            iArr2[2] = mAudioRecord.getChannelCount();
            iArr = iArr2;
            str = "capture";
            c2 = 2;
            c = 3;
            i10 = i11;
        } else {
            int i16 = i7;
            if (mAudioTrack == null) {
                str = "capture";
                i10 = i16;
                c = 3;
                iArr = iArr3;
                AudioTrack audioTrack = new AudioTrack(3, i, i9, i13, i15 * max, 1);
                mAudioTrack = audioTrack;
                if (audioTrack.getState() != i10) {
                    Log.e(TAG, "Failed during initialization of Audio Track");
                    mAudioTrack.release();
                    mAudioTrack = null;
                    return null;
                }
                if (i5 != 0) {
                    mAudioTrack.setPreferredDevice(getInputAudioDeviceInfo(i5));
                }
                mAudioTrack.play();
            } else {
                iArr = iArr3;
                str = "capture";
                c = 3;
                i10 = i16;
            }
            iArr[0] = mAudioTrack.getSampleRate();
            iArr[i10] = mAudioTrack.getAudioFormat();
            c2 = 2;
            iArr[2] = mAudioTrack.getChannelCount();
        }
        iArr[c] = max;
        String str3 = z ? str : "playback";
        Log.v(TAG, "Opening " + str3 + ", got " + max + " frames of " + iArr[c2] + " channel " + getAudioFormatString(iArr[i10]) + " audio at " + iArr[0] + " Hz");
        return iArr;
    }

    private static AudioDeviceInfo getInputAudioDeviceInfo(final int i) {
        return (AudioDeviceInfo) Arrays.stream(((AudioManager) mContext.getSystemService("audio")).getDevices(1)).filter(new Predicate() { // from class: org.libsdl.app.SDLAudioManager$$ExternalSyntheticLambda2
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return SDLAudioManager.lambda$getInputAudioDeviceInfo$0(i, (AudioDeviceInfo) obj);
            }
        }).findFirst().orElse(null);
    }

    static /* synthetic */ boolean lambda$getInputAudioDeviceInfo$0(int i, AudioDeviceInfo audioDeviceInfo) {
        return audioDeviceInfo.getId() == i;
    }

    private static AudioDeviceInfo getOutputAudioDeviceInfo(final int i) {
        return (AudioDeviceInfo) Arrays.stream(((AudioManager) mContext.getSystemService("audio")).getDevices(2)).filter(new Predicate() { // from class: org.libsdl.app.SDLAudioManager$$ExternalSyntheticLambda1
            @Override // java.util.function.Predicate
            public final boolean test(Object obj) {
                return SDLAudioManager.lambda$getOutputAudioDeviceInfo$1(i, (AudioDeviceInfo) obj);
            }
        }).findFirst().orElse(null);
    }

    static /* synthetic */ boolean lambda$getOutputAudioDeviceInfo$1(int i, AudioDeviceInfo audioDeviceInfo) {
        return audioDeviceInfo.getId() == i;
    }

    private static void registerAudioDeviceCallback() {
        ((AudioManager) mContext.getSystemService("audio")).registerAudioDeviceCallback(mAudioDeviceCallback, null);
    }

    private static void unregisterAudioDeviceCallback(Context context) {
        ((AudioManager) context.getSystemService("audio")).unregisterAudioDeviceCallback(mAudioDeviceCallback);
    }

    public static int[] getAudioOutputDevices() {
        return Arrays.stream(((AudioManager) mContext.getSystemService("audio")).getDevices(2)).mapToInt(new SDLAudioManager$$ExternalSyntheticLambda0()).toArray();
    }

    public static int[] getAudioInputDevices() {
        return Arrays.stream(((AudioManager) mContext.getSystemService("audio")).getDevices(1)).mapToInt(new SDLAudioManager$$ExternalSyntheticLambda0()).toArray();
    }

    public static int[] audioOpen(int i, int i2, int i3, int i4, int i5) {
        return open(false, i, i2, i3, i4, i5);
    }

    public static void audioWriteFloatBuffer(float[] fArr) {
        if (mAudioTrack == null) {
            Log.e(TAG, "Attempted to make audio call with uninitialized audio!");
            return;
        }
        int i = 0;
        while (i < fArr.length) {
            int write = mAudioTrack.write(fArr, i, fArr.length - i, 0);
            if (write > 0) {
                i += write;
            } else if (write == 0) {
                try {
                    Thread.sleep(1L);
                } catch (InterruptedException unused) {
                }
            } else {
                Log.w(TAG, "SDL audio: error return from write(float)");
                return;
            }
        }
    }

    public static void audioWriteShortBuffer(short[] sArr) {
        if (mAudioTrack == null) {
            Log.e(TAG, "Attempted to make audio call with uninitialized audio!");
            return;
        }
        int i = 0;
        while (i < sArr.length) {
            int write = mAudioTrack.write(sArr, i, sArr.length - i);
            if (write > 0) {
                i += write;
            } else if (write == 0) {
                try {
                    Thread.sleep(1L);
                } catch (InterruptedException unused) {
                }
            } else {
                Log.w(TAG, "SDL audio: error return from write(short)");
                return;
            }
        }
    }

    public static void audioWriteByteBuffer(byte[] bArr) {
        if (mAudioTrack == null) {
            Log.e(TAG, "Attempted to make audio call with uninitialized audio!");
            return;
        }
        int i = 0;
        while (i < bArr.length) {
            int write = mAudioTrack.write(bArr, i, bArr.length - i);
            if (write > 0) {
                i += write;
            } else if (write == 0) {
                try {
                    Thread.sleep(1L);
                } catch (InterruptedException unused) {
                }
            } else {
                Log.w(TAG, "SDL audio: error return from write(byte)");
                return;
            }
        }
    }

    public static int[] captureOpen(int i, int i2, int i3, int i4, int i5) {
        return open(true, i, i2, i3, i4, i5);
    }

    public static int captureReadFloatBuffer(float[] fArr, boolean z) {
        return mAudioRecord.read(fArr, 0, fArr.length, !z ? 1 : 0);
    }

    public static int captureReadShortBuffer(short[] sArr, boolean z) {
        return mAudioRecord.read(sArr, 0, sArr.length, !z ? 1 : 0);
    }

    public static int captureReadByteBuffer(byte[] bArr, boolean z) {
        return mAudioRecord.read(bArr, 0, bArr.length, !z ? 1 : 0);
    }

    public static void audioClose() {
        AudioTrack audioTrack = mAudioTrack;
        if (audioTrack != null) {
            audioTrack.stop();
            mAudioTrack.release();
            mAudioTrack = null;
        }
    }

    public static void captureClose() {
        AudioRecord audioRecord = mAudioRecord;
        if (audioRecord != null) {
            audioRecord.stop();
            mAudioRecord.release();
            mAudioRecord = null;
        }
    }

    public static void audioSetThreadPriority(boolean z, int i) {
        try {
            if (z) {
                Thread.currentThread().setName("SDLAudioC" + i);
            } else {
                Thread.currentThread().setName("SDLAudioP" + i);
            }
            Process.setThreadPriority(-16);
        } catch (Exception e) {
            Log.v(TAG, "modify thread properties failed " + e.toString());
        }
    }
}
