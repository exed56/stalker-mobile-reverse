package ru.stalker.anomaly;

import android.app.Activity;
import android.content.Intent;
import android.content.SharedPreferences;
import android.os.Build;
import android.os.Bundle;
import android.view.ViewGroup;
import android.view.WindowInsets;
import android.view.WindowInsetsController;
import android.view.WindowManager;
import android.widget.FrameLayout;
import ru.stalker.anomaly.ControlsPanel;

/* loaded from: classes.dex */
public class ControlsActivity extends Activity {
    static final String EXTRA_EDIT = "edit";
    static final String EXTRA_SHEET = "sheet";
    static final String EXTRA_TAB = "tab";
    private static final String GAME_TITLE = "АНОМАЛИЯ";
    private TouchControls controls;
    private boolean directEdit;
    private ControlsPanel panel;
    private FrameLayout root;

    @Override // android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        getWindow().addFlags(1024);
        boolean z = true;
        if (Build.VERSION.SDK_INT >= 28) {
            WindowManager.LayoutParams attributes = getWindow().getAttributes();
            attributes.layoutInDisplayCutoutMode = Build.VERSION.SDK_INT >= 30 ? 3 : 1;
            getWindow().setAttributes(attributes);
        }
        FrameLayout frameLayout = new FrameLayout(this);
        frameLayout.setBackgroundColor(-16053494);
        this.root = frameLayout;
        setContentView(frameLayout);
        Lang.init(this);
        Lang.watch(getWindow().getDecorView());
        hideBars();
        if (!getIntent().getBooleanExtra(EXTRA_SHEET, false) && !getIntent().getBooleanExtra(EXTRA_EDIT, false)) {
            z = false;
        }
        this.directEdit = z;
        if (z) {
            startEditor(getIntent().getBooleanExtra(EXTRA_SHEET, false));
        } else {
            showPanel(getIntent().getIntExtra(EXTRA_TAB, -1));
        }
    }

    private void showPanel(int i) {
        TouchControls touchControls = this.controls;
        if (touchControls != null) {
            this.root.removeView(touchControls);
            this.controls = null;
        }
        if (i >= 0) {
            getSharedPreferences("launcher_anomaly", 4).edit().putInt("ctrl_panel_tab", i).apply();
        }
        ControlsPanel controlsPanel = new ControlsPanel(this, new ControlsPanel.Host() { // from class: ru.stalker.anomaly.ControlsActivity.1
            @Override // ru.stalker.anomaly.ControlsPanel.Host
            public void schemeChanged() {
            }

            @Override // ru.stalker.anomaly.ControlsPanel.Host
            public void settingsChanged() {
            }

            @Override // ru.stalker.anomaly.ControlsPanel.Host
            public void editLayout(boolean z) {
                ControlsActivity.this.startEditor(z);
            }

            @Override // ru.stalker.anomaly.ControlsPanel.Host
            public void close(boolean z) {
                ControlsActivity.this.finish();
            }

            @Override // ru.stalker.anomaly.ControlsPanel.Host
            public void gamepad() {
                ControlsActivity.this.startActivity(new Intent(ControlsActivity.this, (Class<?>) GamepadActivity.class));
            }
        }, null, GAME_TITLE, false);
        this.panel = controlsPanel;
        this.root.addView(controlsPanel, new ViewGroup.LayoutParams(-1, -1));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void startEditor(final boolean z) {
        ControlsPanel controlsPanel = this.panel;
        if (controlsPanel != null) {
            this.root.removeView(controlsPanel);
            this.panel = null;
        }
        TouchControls touchControls = this.controls;
        if (touchControls != null) {
            this.root.removeView(touchControls);
        }
        SharedPreferences sharedPreferences = getSharedPreferences("launcher_anomaly", 4);
        TouchControls touchControls2 = new TouchControls(this, sharedPreferences.getInt("look_sens", 100) / 100.0f, sharedPreferences.getInt("btn_scale", 100) / 100.0f, sharedPreferences.getInt("btn_alpha", 55) / 100.0f, false);
        this.controls = touchControls2;
        touchControls2.setOnEditEnd(new Runnable() { // from class: ru.stalker.anomaly.ControlsActivity$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                ControlsActivity.this.m93lambda$startEditor$0$rustalkeranomalyControlsActivity();
            }
        });
        this.controls.setOnOpenPanel(new Runnable() { // from class: ru.stalker.anomaly.ControlsActivity$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                ControlsActivity.this.m94lambda$startEditor$1$rustalkeranomalyControlsActivity();
            }
        });
        this.controls.setOnSchemeChange(new Runnable() { // from class: ru.stalker.anomaly.ControlsActivity$$ExternalSyntheticLambda2
            @Override // java.lang.Runnable
            public final void run() {
                ControlsActivity.this.m95lambda$startEditor$2$rustalkeranomalyControlsActivity();
            }
        });
        this.controls.setEditBackdrop(ControlsPanel.gameFrame(this));
        this.root.addView(this.controls, new ViewGroup.LayoutParams(-1, -1));
        this.controls.post(new Runnable() { // from class: ru.stalker.anomaly.ControlsActivity$$ExternalSyntheticLambda3
            @Override // java.lang.Runnable
            public final void run() {
                ControlsActivity.this.m96lambda$startEditor$3$rustalkeranomalyControlsActivity(z);
            }
        });
    }

    /* renamed from: lambda$startEditor$0$ru-stalker-anomaly-ControlsActivity, reason: not valid java name */
    /* synthetic */ void m93lambda$startEditor$0$rustalkeranomalyControlsActivity() {
        if (this.directEdit) {
            finish();
        } else {
            showPanel(-1);
        }
    }

    /* renamed from: lambda$startEditor$1$ru-stalker-anomaly-ControlsActivity, reason: not valid java name */
    /* synthetic */ void m94lambda$startEditor$1$rustalkeranomalyControlsActivity() {
        showPanel(-1);
    }

    /* renamed from: lambda$startEditor$2$ru-stalker-anomaly-ControlsActivity, reason: not valid java name */
    /* synthetic */ void m95lambda$startEditor$2$rustalkeranomalyControlsActivity() {
        startEditor(false);
    }

    /* renamed from: lambda$startEditor$3$ru-stalker-anomaly-ControlsActivity, reason: not valid java name */
    /* synthetic */ void m96lambda$startEditor$3$rustalkeranomalyControlsActivity(boolean z) {
        this.controls.startEdit();
        if (z) {
            this.controls.openSheet(true);
        }
    }

    private void hideBars() {
        if (Build.VERSION.SDK_INT >= 30) {
            getWindow().setDecorFitsSystemWindows(false);
            WindowInsetsController insetsController = getWindow().getInsetsController();
            if (insetsController != null) {
                insetsController.hide(WindowInsets.Type.systemBars());
                insetsController.setSystemBarsBehavior(2);
            }
        }
    }

    @Override // android.app.Activity, android.view.Window.Callback
    public void onWindowFocusChanged(boolean z) {
        super.onWindowFocusChanged(z);
        if (z) {
            hideBars();
        }
    }

    @Override // android.app.Activity
    public void onBackPressed() {
        TouchControls touchControls = this.controls;
        if (touchControls == null || !touchControls.isEditing()) {
            super.onBackPressed();
        } else {
            this.controls.endEdit(true);
        }
    }
}
