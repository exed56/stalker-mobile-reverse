package ru.stalker.cop;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.SharedPreferences;
import android.content.res.ColorStateList;
import android.content.res.Configuration;
import android.graphics.Typeface;
import android.os.Build;
import android.os.Bundle;
import android.view.InputDevice;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;
import android.view.Window;
import android.view.WindowInsets;
import android.view.WindowInsetsController;
import android.widget.CheckBox;
import android.widget.CompoundButton;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.SeekBar;
import android.widget.TextView;
import java.io.File;
import java.util.HashMap;
import java.util.Map;

/* loaded from: classes.dex */
public class GamepadActivity extends Activity {
    private static final int ACCENT = -2082512;
    private static final int BG = -15395313;
    private static final int DIM = -6646140;
    private static final int TEXT = -1514280;
    private LinearLayout list;
    private SharedPreferences prefs;
    private TextView status;
    static final String[][] ACTIONS = {new String[]{"wpn_fire", "Огонь", "gpAXIS_TRIGGER_RIGHT"}, new String[]{"wpn_zoom", "Прицел", "gpAXIS_TRIGGER_LEFT"}, new String[]{"jump", "Прыжок", "gpA"}, new String[]{"crouch_toggle", "Присесть", "gpB"}, new String[]{"wpn_reload", "Перезарядка", "gpX"}, new String[]{"use", "Взять / говорить", "gpY"}, new String[]{"inventory", "Рюкзак", "gpRIGHT_SHOULDER"}, new String[]{"active_jobs", "ПДА", "gpLEFT_SHOULDER"}, new String[]{"sprint_toggle", "Бег", "gpLEFT_STICK"}, new String[]{"torch", "Фонарь", "gpRIGHT_STICK"}, new String[]{"quick_use_1", "Аптечка", "gpDPAD_UP"}, new String[]{"quick_use_2", "Бинт", "gpDPAD_LEFT"}, new String[]{"quick_use_3", "Антирад или водка", "gpDPAD_RIGHT"}, new String[]{"quick_use_4", "Еда или энергетик", "gpDPAD_DOWN"}, new String[]{"quit", "Меню (пауза)", "gpBACK"}, new String[]{"next_slot", "Следующее оружие", "gpSTART"}, new String[]{"prev_slot", "Предыдущее оружие", ""}, new String[]{"wpn_4", "Граната", ""}, new String[]{"wpn_6", "Болт", ""}, new String[]{"night_vision", "Прибор ночного видения", ""}, new String[]{"map", "Карта", ""}, new String[]{"wpn_firemode_next", "Режим огня", ""}, new String[]{"wpn_func", "Подствольник", ""}, new String[]{"llookout", "Выглянуть влево", ""}, new String[]{"rlookout", "Выглянуть вправо", ""}, new String[]{"wpn_next", "Сменить тип патронов", ""}, new String[]{"quick_save", "Быстрое сохранение", ""}, new String[]{"quick_load", "Быстрая загрузка", ""}};
    private static final Object[][] KEYS = {new Object[]{96, "gpA", "A"}, new Object[]{97, "gpB", "B"}, new Object[]{99, "gpX", "X"}, new Object[]{100, "gpY", "Y"}, new Object[]{102, "gpLEFT_SHOULDER", "левый бампер"}, new Object[]{103, "gpRIGHT_SHOULDER", "правый бампер"}, new Object[]{104, "gpAXIS_TRIGGER_LEFT", "левый курок"}, new Object[]{105, "gpAXIS_TRIGGER_RIGHT", "правый курок"}, new Object[]{106, "gpLEFT_STICK", "нажатие левого стика"}, new Object[]{107, "gpRIGHT_STICK", "нажатие правого стика"}, new Object[]{19, "gpDPAD_UP", "крестовина вверх"}, new Object[]{20, "gpDPAD_DOWN", "крестовина вниз"}, new Object[]{21, "gpDPAD_LEFT", "крестовина влево"}, new Object[]{22, "gpDPAD_RIGHT", "крестовина вправо"}, new Object[]{108, "gpSTART", "Старт"}, new Object[]{109, "gpBACK", "Назад (Select)"}, new Object[]{110, "gpGUIDE", "центральная кнопка"}};

    @Override // android.app.Activity, android.view.ContextThemeWrapper, android.content.ContextWrapper
    protected void attachBaseContext(Context context) {
        super.attachBaseContext(context);
        Configuration config = Stage.config(context);
        if (config != null) {
            applyOverrideConfiguration(config);
        }
    }

    static String binding(SharedPreferences sharedPreferences, String[] strArr) {
        return sharedPreferences.getString("gpad_" + strArr[0], strArr[2]);
    }

    static String buttonName(String str) {
        if (str == null || str.isEmpty()) {
            return "—";
        }
        for (Object[] objArr : KEYS) {
            if (objArr[1].equals(str)) {
                return (String) objArr[2];
            }
        }
        return str;
    }

    private static String fromKeyCode(int i) {
        for (Object[] objArr : KEYS) {
            if (((Integer) objArr[0]).intValue() == i) {
                return (String) objArr[1];
            }
        }
        return null;
    }

    @Override // android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        this.prefs = getSharedPreferences("launcher_cop", 4);
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(1);
        linearLayout.setBackgroundColor(BG);
        int dp = dp(16);
        linearLayout.setPadding(dp, dp(10), dp, dp(10));
        ScrollView scrollView = new ScrollView(this);
        LinearLayout linearLayout2 = new LinearLayout(this);
        linearLayout2.setOrientation(1);
        scrollView.addView(linearLayout2);
        linearLayout.addView(scrollView, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        TextView text = text("Геймпад", 22, ACCENT);
        text.setTypeface(Typeface.DEFAULT_BOLD);
        linearLayout2.addView(text);
        TextView text2 = text("", 13, DIM);
        this.status = text2;
        linearLayout2.addView(text2);
        CheckBox checkBox = new CheckBox(this);
        checkBox.setText("Прятать сенсорные кнопки, когда подключён геймпад");
        checkBox.setTextColor(TEXT);
        checkBox.setButtonTintList(ColorStateList.valueOf(ACCENT));
        checkBox.setChecked(this.prefs.getBoolean("pad_hide", true));
        checkBox.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: ru.stalker.cop.GamepadActivity$$ExternalSyntheticLambda0
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public final void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                GamepadActivity.this.m2150lambda$onCreate$0$rustalkercopGamepadActivity(compoundButton, z);
            }
        });
        linearLayout2.addView(checkBox);
        CheckBox checkBox2 = new CheckBox(this);
        checkBox2.setText("Прятать только джойстик движения: ходить левым стиком, остальные сенсорные кнопки остаются");
        checkBox2.setTextColor(TEXT);
        checkBox2.setButtonTintList(ColorStateList.valueOf(ACCENT));
        checkBox2.setChecked(this.prefs.getBoolean("pad_hide_joy", false));
        checkBox2.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: ru.stalker.cop.GamepadActivity$$ExternalSyntheticLambda1
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public final void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                GamepadActivity.this.m2151lambda$onCreate$1$rustalkercopGamepadActivity(compoundButton, z);
            }
        });
        checkBox2.setTag("pad_hide_joy");
        checkBox2.setEnabled(!checkBox.isChecked());
        checkBox2.setAlpha(checkBox.isChecked() ? 0.45f : 1.0f);
        linearLayout2.addView(checkBox2);
        CheckBox checkBox3 = new CheckBox(this);
        checkBox3.setText("Прятать сенсорные кнопки всегда — если геймпад, клавиатура или мышь работают, а кнопки не прячутся (телефон не узнал устройство). В меню игры касания работают как обычно; вернуть кнопки — снять галочку");
        checkBox3.setTextColor(TEXT);
        checkBox3.setButtonTintList(ColorStateList.valueOf(ACCENT));
        checkBox3.setChecked(this.prefs.getBoolean("pad_force", false));
        checkBox3.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: ru.stalker.cop.GamepadActivity$$ExternalSyntheticLambda2
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public final void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                GamepadActivity.this.m2152lambda$onCreate$2$rustalkercopGamepadActivity(compoundButton, z);
            }
        });
        linearLayout2.addView(checkBox3);
        CheckBox checkBox4 = new CheckBox(this);
        checkBox4.setText("Колёса на бамперах: удержание правого — оружие, левого — предметы (выбор правым стиком). Короткое нажатие — как назначено ниже");
        checkBox4.setTextColor(TEXT);
        checkBox4.setButtonTintList(ColorStateList.valueOf(ACCENT));
        checkBox4.setChecked(this.prefs.getBoolean("pad_wheels", true));
        checkBox4.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: ru.stalker.cop.GamepadActivity$$ExternalSyntheticLambda3
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public final void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                GamepadActivity.this.m2153lambda$onCreate$3$rustalkercopGamepadActivity(compoundButton, z);
            }
        });
        linearLayout2.addView(checkBox4);
        String string = this.prefs.getString("game_dir", null);
        final File file = string != null ? new File(string) : null;
        linearLayout2.addView(stickSlider("Обзор стиком по горизонтали", "gamepad_stick_sens_x", 0.12f, file));
        linearLayout2.addView(stickSlider("Обзор стиком по вертикали", "gamepad_stick_sens_y", 0.16f, file));
        CheckBox checkBox5 = new CheckBox(this);
        checkBox5.setText("Инверсия по вертикали");
        checkBox5.setTextColor(TEXT);
        checkBox5.setButtonTintList(ColorStateList.valueOf(ACCENT));
        checkBox5.setChecked("on".equalsIgnoreCase(GameSettings.current(this, file, "gamepad_invert_y", "off")));
        checkBox5.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: ru.stalker.cop.GamepadActivity$$ExternalSyntheticLambda4
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public final void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                GamepadActivity.this.m2154lambda$onCreate$4$rustalkercopGamepadActivity(file, compoundButton, z);
            }
        });
        linearLayout2.addView(checkBox5);
        CheckBox checkBox6 = new CheckBox(this);
        checkBox6.setText("Бег, когда левый стик до упора вперёд");
        checkBox6.setTextColor(TEXT);
        checkBox6.setButtonTintList(ColorStateList.valueOf(ACCENT));
        checkBox6.setChecked(!"0".equals(GameSettings.current(this, file, "g_stick_sprint", "1")));
        checkBox6.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: ru.stalker.cop.GamepadActivity$$ExternalSyntheticLambda5
            @Override // android.widget.CompoundButton.OnCheckedChangeListener
            public final void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                GamepadActivity.this.m2155lambda$onCreate$5$rustalkercopGamepadActivity(file, compoundButton, z);
            }
        });
        linearLayout2.addView(checkBox6);
        linearLayout2.addView(text("Тап по действию — затем нажмите кнопку на геймпаде. Стики: левый — ходьба, правый — обзор.", 12, DIM));
        LinearLayout linearLayout3 = new LinearLayout(this);
        this.list = linearLayout3;
        linearLayout3.setOrientation(1);
        linearLayout2.addView(this.list);
        LinearLayout linearLayout4 = new LinearLayout(this);
        linearLayout4.setGravity(8388613);
        TextView button = button("Сбросить");
        button.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.GamepadActivity$$ExternalSyntheticLambda6
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                GamepadActivity.this.m2156lambda$onCreate$6$rustalkercopGamepadActivity(view);
            }
        });
        TextView button2 = button("Готово");
        button2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.GamepadActivity$$ExternalSyntheticLambda7
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                GamepadActivity.this.m2157lambda$onCreate$7$rustalkercopGamepadActivity(view);
            }
        });
        linearLayout4.addView(button);
        linearLayout4.addView(button2);
        linearLayout.addView(linearLayout4);
        setContentView(linearLayout);
        hideBars();
        refresh();
    }

    /* renamed from: lambda$onCreate$0$ru-stalker-cop-GamepadActivity, reason: not valid java name */
    /* synthetic */ void m2150lambda$onCreate$0$rustalkercopGamepadActivity(CompoundButton compoundButton, boolean z) {
        this.prefs.edit().putBoolean("pad_hide", z).apply();
        View findViewWithTag = ((View) compoundButton.getParent()).findViewWithTag("pad_hide_joy");
        if (findViewWithTag != null) {
            findViewWithTag.setEnabled(!z);
            findViewWithTag.setAlpha(z ? 0.45f : 1.0f);
        }
    }

    /* renamed from: lambda$onCreate$1$ru-stalker-cop-GamepadActivity, reason: not valid java name */
    /* synthetic */ void m2151lambda$onCreate$1$rustalkercopGamepadActivity(CompoundButton compoundButton, boolean z) {
        this.prefs.edit().putBoolean("pad_hide_joy", z).apply();
    }

    /* renamed from: lambda$onCreate$2$ru-stalker-cop-GamepadActivity, reason: not valid java name */
    /* synthetic */ void m2152lambda$onCreate$2$rustalkercopGamepadActivity(CompoundButton compoundButton, boolean z) {
        this.prefs.edit().putBoolean("pad_force", z).apply();
    }

    /* renamed from: lambda$onCreate$3$ru-stalker-cop-GamepadActivity, reason: not valid java name */
    /* synthetic */ void m2153lambda$onCreate$3$rustalkercopGamepadActivity(CompoundButton compoundButton, boolean z) {
        this.prefs.edit().putBoolean("pad_wheels", z).apply();
    }

    /* renamed from: lambda$onCreate$4$ru-stalker-cop-GamepadActivity, reason: not valid java name */
    /* synthetic */ void m2154lambda$onCreate$4$rustalkercopGamepadActivity(File file, CompoundButton compoundButton, boolean z) {
        saveStick(file, "gamepad_invert_y", z ? "on" : "off");
    }

    /* renamed from: lambda$onCreate$5$ru-stalker-cop-GamepadActivity, reason: not valid java name */
    /* synthetic */ void m2155lambda$onCreate$5$rustalkercopGamepadActivity(File file, CompoundButton compoundButton, boolean z) {
        saveStick(file, "g_stick_sprint", z ? "1" : "0");
    }

    /* renamed from: lambda$onCreate$6$ru-stalker-cop-GamepadActivity, reason: not valid java name */
    /* synthetic */ void m2156lambda$onCreate$6$rustalkercopGamepadActivity(View view) {
        SharedPreferences.Editor edit = this.prefs.edit();
        for (String[] strArr : ACTIONS) {
            edit.remove("gpad_" + strArr[0]);
        }
        edit.putBoolean("gpad_custom", true).apply();
        refresh();
    }

    /* renamed from: lambda$onCreate$7$ru-stalker-cop-GamepadActivity, reason: not valid java name */
    /* synthetic */ void m2157lambda$onCreate$7$rustalkercopGamepadActivity(View view) {
        finish();
    }

    private LinearLayout stickSlider(final String str, final String str2, final float f, final File file) {
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(1);
        final TextView text = text("", 14, TEXT);
        SeekBar seekBar = new SeekBar(this);
        seekBar.setMax(275);
        int max = Math.max(25, Math.min(300, Math.round((GameSettings.parse(GameSettings.current(this, file, str2, Float.toString(f)), f) / f) * 100.0f)));
        seekBar.setProgress(max - 25);
        seekBar.setProgressTintList(ColorStateList.valueOf(ACCENT));
        seekBar.setThumbTintList(ColorStateList.valueOf(ACCENT));
        text.setText(str + ": " + max + "%");
        seekBar.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() { // from class: ru.stalker.cop.GamepadActivity.1
            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStartTrackingTouch(SeekBar seekBar2) {
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onProgressChanged(SeekBar seekBar2, int i, boolean z) {
                text.setText(str + ": " + (i + 25) + "%");
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStopTrackingTouch(SeekBar seekBar2) {
                GamepadActivity.this.saveStick(file, str2, GameSettings.fmt((f * (seekBar2.getProgress() + 25)) / 100.0f));
            }
        });
        linearLayout.addView(text);
        linearLayout.addView(seekBar);
        linearLayout.setPadding(0, dp(4), 0, 0);
        return linearLayout;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void saveStick(final File file, String str, String str2) {
        final HashMap hashMap = new HashMap();
        hashMap.put(str, str2);
        new Thread(new Runnable() { // from class: ru.stalker.cop.GamepadActivity$$ExternalSyntheticLambda11
            @Override // java.lang.Runnable
            public final void run() {
                GamepadActivity.this.m2159lambda$saveStick$8$rustalkercopGamepadActivity(file, hashMap);
            }
        }, "gpad-sens").start();
    }

    /* renamed from: lambda$saveStick$8$ru-stalker-cop-GamepadActivity, reason: not valid java name */
    /* synthetic */ void m2159lambda$saveStick$8$rustalkercopGamepadActivity(File file, Map map) {
        GameSettings.set(getApplicationContext(), file, map);
    }

    @Override // android.app.Activity
    protected void onResume() {
        super.onResume();
        String str = null;
        for (int i : InputDevice.getDeviceIds()) {
            InputDevice device = InputDevice.getDevice(i);
            if (device != null && !device.isVirtual() && (Build.VERSION.SDK_INT < 29 || device.isExternal())) {
                int sources = device.getSources();
                if ((sources & 16777232) == 16777232 && (sources & 1025) == 1025) {
                    str = device.getName();
                }
            }
        }
        this.status.setText(str != null ? "Подключён: " + str : "Геймпад не найден — подключите по проводу или блютусу");
    }

    private void refresh() {
        this.list.removeAllViews();
        for (final String[] strArr : ACTIONS) {
            LinearLayout linearLayout = new LinearLayout(this);
            linearLayout.setPadding(dp(6), dp(9), dp(6), dp(9));
            TextView text = text(strArr[1], 15, TEXT);
            TextView text2 = text(buttonName(binding(this.prefs, strArr)), 15, ACCENT);
            text2.setGravity(8388613);
            linearLayout.addView(text, new LinearLayout.LayoutParams(0, -2, 1.0f));
            linearLayout.addView(text2, new LinearLayout.LayoutParams(0, -2, 1.0f));
            linearLayout.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.cop.GamepadActivity$$ExternalSyntheticLambda12
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    GamepadActivity.this.m2158lambda$refresh$9$rustalkercopGamepadActivity(strArr, view);
                }
            });
            this.list.addView(linearLayout);
            View view = new View(this);
            view.setBackgroundColor(870900952);
            this.list.addView(view, new LinearLayout.LayoutParams(-1, 1));
        }
    }

    /* renamed from: lambda$refresh$9$ru-stalker-cop-GamepadActivity, reason: not valid java name */
    /* synthetic */ void m2158lambda$refresh$9$rustalkercopGamepadActivity(String[] strArr, View view) {
        capture(strArr);
    }

    private void capture(final String[] strArr) {
        final AlertDialog create = new AlertDialog.Builder(this, android.R.style.Theme.DeviceDefault.Dialog.Alert).setTitle(strArr[1]).setMessage("Нажмите кнопку на геймпаде").setNeutralButton("Убрать назначение", new DialogInterface.OnClickListener() { // from class: ru.stalker.cop.GamepadActivity$$ExternalSyntheticLambda8
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                GamepadActivity.this.m2147lambda$capture$10$rustalkercopGamepadActivity(strArr, dialogInterface, i);
            }
        }).setNegativeButton("Отмена", (DialogInterface.OnClickListener) null).create();
        create.setOnKeyListener(new DialogInterface.OnKeyListener() { // from class: ru.stalker.cop.GamepadActivity$$ExternalSyntheticLambda9
            @Override // android.content.DialogInterface.OnKeyListener
            public final boolean onKey(DialogInterface dialogInterface, int i, KeyEvent keyEvent) {
                return GamepadActivity.this.m2148lambda$capture$11$rustalkercopGamepadActivity(strArr, dialogInterface, i, keyEvent);
            }
        });
        create.show();
        View decorView = create.getWindow() != null ? create.getWindow().getDecorView() : null;
        if (decorView != null) {
            decorView.setOnGenericMotionListener(new View.OnGenericMotionListener() { // from class: ru.stalker.cop.GamepadActivity$$ExternalSyntheticLambda10
                @Override // android.view.View.OnGenericMotionListener
                public final boolean onGenericMotion(View view, MotionEvent motionEvent) {
                    return GamepadActivity.this.m2149lambda$capture$12$rustalkercopGamepadActivity(strArr, create, view, motionEvent);
                }
            });
        }
    }

    /* renamed from: lambda$capture$10$ru-stalker-cop-GamepadActivity, reason: not valid java name */
    /* synthetic */ void m2147lambda$capture$10$rustalkercopGamepadActivity(String[] strArr, DialogInterface dialogInterface, int i) {
        assign(strArr, "");
    }

    /* renamed from: lambda$capture$11$ru-stalker-cop-GamepadActivity, reason: not valid java name */
    /* synthetic */ boolean m2148lambda$capture$11$rustalkercopGamepadActivity(String[] strArr, DialogInterface dialogInterface, int i, KeyEvent keyEvent) {
        String fromKeyCode = fromKeyCode(i);
        if (fromKeyCode == null) {
            return false;
        }
        if (keyEvent.getAction() == 1) {
            assign(strArr, fromKeyCode);
            dialogInterface.dismiss();
        }
        return true;
    }

    /* renamed from: lambda$capture$12$ru-stalker-cop-GamepadActivity, reason: not valid java name */
    /* synthetic */ boolean m2149lambda$capture$12$rustalkercopGamepadActivity(String[] strArr, AlertDialog alertDialog, View view, MotionEvent motionEvent) {
        if ((motionEvent.getSource() & 16777232) == 0 || motionEvent.getAction() != 2) {
            return false;
        }
        float max = Math.max(motionEvent.getAxisValue(17), motionEvent.getAxisValue(23));
        float max2 = Math.max(motionEvent.getAxisValue(18), motionEvent.getAxisValue(22));
        if (max <= 0.6f && max2 <= 0.6f) {
            return false;
        }
        assign(strArr, max > max2 ? "gpAXIS_TRIGGER_LEFT" : "gpAXIS_TRIGGER_RIGHT");
        alertDialog.dismiss();
        return true;
    }

    private void assign(String[] strArr, String str) {
        SharedPreferences.Editor edit = this.prefs.edit();
        if (!str.isEmpty()) {
            for (String[] strArr2 : ACTIONS) {
                if (strArr2 != strArr && str.equals(binding(this.prefs, strArr2))) {
                    edit.putString("gpad_" + strArr2[0], "");
                }
            }
        }
        edit.putString("gpad_" + strArr[0], str).putBoolean("gpad_custom", true).apply();
        refresh();
    }

    private TextView text(String str, int i, int i2) {
        TextView textView = new TextView(this);
        textView.setText(str);
        textView.setTextColor(i2);
        textView.setTextSize(2, i);
        return textView;
    }

    private TextView button(String str) {
        TextView text = text(str, 16, BG);
        text.setTypeface(Typeface.DEFAULT_BOLD);
        text.setBackgroundColor(ACCENT);
        text.setPadding(dp(18), dp(8), dp(18), dp(8));
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        layoutParams.setMarginStart(dp(10));
        text.setLayoutParams(layoutParams);
        return text;
    }

    private int dp(int i) {
        return Math.round(i * getResources().getDisplayMetrics().density);
    }

    @Override // android.app.Activity, android.view.Window.Callback
    public void onWindowFocusChanged(boolean z) {
        super.onWindowFocusChanged(z);
        if (z) {
            hideBars();
        }
    }

    private void hideBars() {
        Window window = getWindow();
        window.addFlags(1024);
        if (Build.VERSION.SDK_INT >= 30) {
            window.setDecorFitsSystemWindows(false);
            WindowInsetsController insetsController = window.getInsetsController();
            if (insetsController != null) {
                insetsController.hide(WindowInsets.Type.statusBars() | WindowInsets.Type.navigationBars());
                insetsController.setSystemBarsBehavior(2);
                return;
            }
            return;
        }
        window.getDecorView().setSystemUiVisibility(5894);
    }
}
