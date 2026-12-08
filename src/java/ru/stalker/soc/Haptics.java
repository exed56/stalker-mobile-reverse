package ru.stalker.soc;

import android.content.Context;
import android.os.VibrationEffect;
import android.os.Vibrator;

/* loaded from: classes2.dex */
final class Haptics {
    static final int BLAST = 5;
    static final int GEIGER = 6;
    static final int HIT = 4;
    static final int MEDAL = 8;
    static final int PISTOL = 0;
    static final int PSI = 7;
    static final int RIFLE = 1;
    static final int SHOTGUN = 2;
    static final int SNIPER = 3;
    private final boolean amp;
    private final Vibrator vib;

    Haptics(Context context) {
        Vibrator vibrator = (Vibrator) context.getSystemService("vibrator");
        this.vib = vibrator;
        this.amp = vibrator != null && vibrator.hasAmplitudeControl();
    }

    boolean available() {
        Vibrator vibrator = this.vib;
        return vibrator != null && vibrator.hasVibrator();
    }

    void event(int i) {
        play(i & 255, ((i >> MEDAL) & 255) / 255.0f);
    }

    void play(int i, float f) {
        if (available()) {
            float max = Math.max(0.0f, Math.min(1.0f, f));
            switch (i) {
                case 0:
                    wave(new long[]{0, 16}, new int[]{0, 170});
                    break;
                case 1:
                    wave(new long[]{0, 12}, new int[]{0, 140});
                    break;
                case 2:
                    wave(new long[]{0, 12, 10, 42}, new int[]{0, 255, 0, 190});
                    break;
                case 3:
                    wave(new long[]{0, 28, 18, 34}, new int[]{0, 255, 0, 110});
                    break;
                case 4:
                    wave(new long[]{0, Math.round((55.0f * max) + 25.0f)}, new int[]{0, Math.round((max * 145.0f) + 110.0f)});
                    break;
                case BLAST /* 5 */:
                    wave(new long[]{0, Math.round((80.0f * max) + 40.0f), 30, Math.round((90.0f * max) + 30.0f)}, new int[]{0, Math.round((135.0f * max) + 120.0f), 0, Math.round((max * 100.0f) + 60.0f)});
                    break;
                case GEIGER /* 6 */:
                    wave(new long[]{0, 6}, new int[]{0, Math.round((max * 130.0f) + 70.0f)});
                    break;
                case PSI /* 7 */:
                    wave(new long[]{0, 90, 110, 80, 130, 70}, new int[]{0, 210, 0, 150, 0, 90});
                    break;
                case MEDAL /* 8 */:
                    wave(new long[]{0, 35, 55, 35, 55, 110}, new int[]{0, 120, 0, 170, 0, 255});
                    break;
            }
        }
    }

    private void wave(long[] jArr, int[] iArr) {
        try {
            if (this.amp) {
                this.vib.vibrate(VibrationEffect.createWaveform(jArr, iArr, -1));
            } else {
                this.vib.vibrate(VibrationEffect.createWaveform(jArr, -1));
            }
        } catch (Exception unused) {
        }
    }
}
