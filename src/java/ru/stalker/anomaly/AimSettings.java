package ru.stalker.anomaly;

import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.SharedPreferences;
import android.content.res.ColorStateList;
import android.hardware.SensorManager;
import android.widget.CheckBox;
import android.widget.CompoundButton;
import android.widget.LinearLayout;
import android.widget.RadioButton;
import android.widget.RadioGroup;
import android.widget.ScrollView;
import android.widget.SeekBar;
import android.widget.TextView;
import ru.stalker.anomaly.Lang;

/* loaded from: classes.dex */
final class AimSettings {
    private static final int ACCENT = -2523081;
    static final int GYRO_AIM = 1;
    static final int GYRO_ALWAYS = 2;
    static final int GYRO_OFF = 0;
    private static final int TEXT = -1910297;

    /* JADX INFO: Access modifiers changed from: private */
    interface IntCb {
        void on(int i);
    }

    AimSettings() {
    }

    static SharedPreferences prefs(Context context) {
        return context.getSharedPreferences("launcher_anomaly", 4);
    }

    static int gyroMode(SharedPreferences sharedPreferences) {
        return sharedPreferences.getInt("gyro_mode", 1);
    }

    static boolean gyroOn(SharedPreferences sharedPreferences) {
        return sharedPreferences.getBoolean("gyro_on", false);
    }

    static float gyroSens(SharedPreferences sharedPreferences) {
        return sharedPreferences.getInt("gyro_sens", 100) / 100.0f;
    }

    static boolean gyroInvertY(SharedPreferences sharedPreferences) {
        return sharedPreferences.getBoolean("gyro_inv_y", false);
    }

    static boolean assistOn(SharedPreferences sharedPreferences) {
        return sharedPreferences.getBoolean("assist_on", false);
    }

    static boolean fireLook(SharedPreferences sharedPreferences) {
        return sharedPreferences.getBoolean("fire_look", true);
    }

    static boolean aimLook(SharedPreferences sharedPreferences) {
        return sharedPreferences.getBoolean("aim_look", false);
    }

    static float assistStrength(SharedPreferences sharedPreferences) {
        return sharedPreferences.getInt("assist_str", 60) / 100.0f;
    }

    static boolean hasGyro(Context context) {
        SensorManager sensorManager = (SensorManager) context.getSystemService("sensor");
        if (sensorManager != null) {
            return (sensorManager.getDefaultSensor(4) == null && sensorManager.getDefaultSensor(16) == null) ? false : true;
        }
        return false;
    }

    static AlertDialog show(Context context, final Runnable runnable) {
        final SharedPreferences prefs = prefs(context);
        LinearLayout linearLayout = new LinearLayout(context);
        linearLayout.setOrientation(1);
        int round = Math.round(context.getResources().getDisplayMetrics().density * 16.0f);
        linearLayout.setPadding(round, round / 2, round, 0);
        final CheckBox check = check(context, "Кнопка «ОГОНЬ» поворачивает камеру, если вести по ней пальцем", fireLook(prefs));
        linearLayout.addView(check);
        final CheckBox check2 = check(context, Lang.english() ? "The AIM button turns the camera when you slide a finger on it (instead of leaning and zooming)" : "Кнопка «ПРИЦЕЛ» поворачивает камеру, если вести по ней пальцем (вместо выглядывания и приближения)", aimLook(prefs));
        linearLayout.addView(check2);
        final CheckBox check3 = check(context, "Курки на корпусе телефона: левый — огонь, правый — прицел (для левшей)", prefs.getBoolean("triggers_swap", false));
        linearLayout.addView(check3);
        final CheckBox check4 = check(context, hasGyro(context) ? "Гироскоп: камера поворачивается вместе с телефоном" : "Гироскоп: на этом телефоне датчика гироскопа нет — поворот телефоном работать не будет", gyroOn(prefs));
        linearLayout.addView(check4);
        final RadioGroup radioGroup = new RadioGroup(context);
        radioGroup.setOrientation(0);
        RadioButton radio = radio(context, "только в прицеле", 1);
        RadioButton radio2 = radio(context, "всегда", 2);
        radioGroup.addView(radio);
        radioGroup.addView(radio2);
        radioGroup.check(gyroMode(prefs) == 2 ? 2 : 1);
        linearLayout.addView(radioGroup);
        final TextView label = label(context, "");
        final SeekBar slider = slider(context, 10, 300, prefs.getInt("gyro_sens", 100), new IntCb() { // from class: ru.stalker.anomaly.AimSettings$$ExternalSyntheticLambda0
            @Override // ru.stalker.anomaly.AimSettings.IntCb
            public final void on(int i) {
                label.setText("Чувствительность гироскопа: " + i + "%");
            }
        });
        label.setText("Чувствительность гироскопа: " + prefs.getInt("gyro_sens", 100) + "%");
        linearLayout.addView(label);
        linearLayout.addView(slider);
        final CheckBox check5 = check(context, "Инвертировать по вертикали", gyroInvertY(prefs));
        linearLayout.addView(check5);
        final CheckBox check6 = check(context, "Помощь в наведении: прицел притормаживает на враге и помогает вести его, при входе в прицел мягко доводится, пули чуть доворачивают в тело — управление всегда у вас", assistOn(prefs));
        linearLayout.addView(check6);
        final TextView label2 = label(context, "");
        final SeekBar slider2 = slider(context, 10, 100, prefs.getInt("assist_str", 60), new IntCb() { // from class: ru.stalker.anomaly.AimSettings$$ExternalSyntheticLambda2
            @Override // ru.stalker.anomaly.AimSettings.IntCb
            public final void on(int i) {
                label2.setText("Сила помощи: " + i + "%");
            }
        });
        label2.setText("Сила помощи: " + prefs.getInt("assist_str", 60) + "%");
        linearLayout.addView(label2);
        linearLayout.addView(slider2);
        linearLayout.addView(label(context, "В игре их можно быстро включать и выключать кнопками «ГИРО» и «ПОМОЩЬ» (добавьте в раскладке, «Кнопки…»)."));
        final Runnable runnable2 = new Runnable() { // from class: ru.stalker.anomaly.AimSettings$$ExternalSyntheticLambda3
            @Override // java.lang.Runnable
            public final void run() {
                AimSettings.lambda$show$2(prefs, check4, radioGroup, slider, check5, check6, check, check2, check3, slider2, runnable);
            }
        };
        check4.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: ru.stalker.anomaly.AimSettings$$ExternalSyntheticLambda4
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public final void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                runnable2.run();
            }
        });
        check.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: ru.stalker.anomaly.AimSettings$$ExternalSyntheticLambda5
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public final void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                runnable2.run();
            }
        });
        check2.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: ru.stalker.anomaly.AimSettings$$ExternalSyntheticLambda6
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public final void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                runnable2.run();
            }
        });
        check3.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: ru.stalker.anomaly.AimSettings$$ExternalSyntheticLambda7
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public final void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                runnable2.run();
            }
        });
        radioGroup.setOnCheckedChangeListener(new RadioGroup.OnCheckedChangeListener() { // from class: ru.stalker.anomaly.AimSettings$$ExternalSyntheticLambda8
            @Override // android.widget.RadioGroup.OnCheckedChangeListener
            public final void onCheckedChanged(RadioGroup radioGroup2, int i) {
                runnable2.run();
            }
        });
        check5.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: ru.stalker.anomaly.AimSettings$$ExternalSyntheticLambda9
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public final void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                runnable2.run();
            }
        });
        check6.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: ru.stalker.anomaly.AimSettings$$ExternalSyntheticLambda10
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public final void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                runnable2.run();
            }
        });
        SeekBar.OnSeekBarChangeListener onSeekBarChangeListener = new SeekBar.OnSeekBarChangeListener() { // from class: ru.stalker.anomaly.AimSettings.1
            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onProgressChanged(SeekBar seekBar, int i, boolean z) {
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStartTrackingTouch(SeekBar seekBar) {
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStopTrackingTouch(SeekBar seekBar) {
                runnable2.run();
            }
        };
        slider.setTag(onSeekBarChangeListener);
        slider2.setTag(onSeekBarChangeListener);
        ScrollView scrollView = new ScrollView(context);
        scrollView.addView(linearLayout);
        return new Lang.Builder(context, android.R.style.Theme.DeviceDefault.Dialog.Alert).setTitle("Гироскоп и помощь в наведении").setView(scrollView).setPositiveButton("Готово", new DialogInterface.OnClickListener() { // from class: ru.stalker.anomaly.AimSettings$$ExternalSyntheticLambda1
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                runnable2.run();
            }
        }).show();
    }

    static /* synthetic */ void lambda$show$2(SharedPreferences sharedPreferences, CheckBox checkBox, RadioGroup radioGroup, SeekBar seekBar, CheckBox checkBox2, CheckBox checkBox3, CheckBox checkBox4, CheckBox checkBox5, CheckBox checkBox6, SeekBar seekBar2, Runnable runnable) {
        sharedPreferences.edit().putBoolean("gyro_on", checkBox.isChecked()).putInt("gyro_mode", radioGroup.getCheckedRadioButtonId() != 2 ? 1 : 2).putInt("gyro_sens", seekBar.getProgress() + 10).putBoolean("gyro_inv_y", checkBox2.isChecked()).putBoolean("assist_on", checkBox3.isChecked()).putBoolean("fire_look", checkBox4.isChecked()).putBoolean("aim_look", checkBox5.isChecked()).putBoolean("triggers_swap", checkBox6.isChecked()).putInt("assist_str", seekBar2.getProgress() + 10).commit();
        if (runnable != null) {
            runnable.run();
        }
    }

    private static SeekBar slider(Context context, final int i, int i2, int i3, final IntCb intCb) {
        SeekBar seekBar = new SeekBar(context);
        int i4 = i2 - i;
        seekBar.setMax(i4);
        seekBar.setProgress(Math.max(0, Math.min(i4, i3 - i)));
        seekBar.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() { // from class: ru.stalker.anomaly.AimSettings.2
            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStartTrackingTouch(SeekBar seekBar2) {
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onProgressChanged(SeekBar seekBar2, int i5, boolean z) {
                IntCb.this.on(i5 + i);
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStopTrackingTouch(SeekBar seekBar2) {
                Object tag = seekBar2.getTag();
                if (tag instanceof SeekBar.OnSeekBarChangeListener) {
                    ((SeekBar.OnSeekBarChangeListener) tag).onStopTrackingTouch(seekBar2);
                }
            }
        });
        return seekBar;
    }

    private static CheckBox check(Context context, String str, boolean z) {
        CheckBox checkBox = new CheckBox(context);
        checkBox.setText(str);
        checkBox.setTextColor(TEXT);
        checkBox.setButtonTintList(ColorStateList.valueOf(ACCENT));
        checkBox.setChecked(z);
        return checkBox;
    }

    private static RadioButton radio(Context context, String str, int i) {
        RadioButton radioButton = new RadioButton(context);
        radioButton.setId(i);
        radioButton.setText(str);
        radioButton.setTextColor(TEXT);
        radioButton.setButtonTintList(ColorStateList.valueOf(ACCENT));
        return radioButton;
    }

    private static TextView label(Context context, String str) {
        TextView textView = new TextView(context);
        textView.setText(str);
        textView.setTextColor(-6646140);
        textView.setPadding(0, Math.round(context.getResources().getDisplayMetrics().density * 8.0f), 0, 0);
        return textView;
    }
}
