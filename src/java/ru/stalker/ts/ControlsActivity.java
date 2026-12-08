package ru.stalker.ts;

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
import org.json.JSONException;
import org.json.JSONObject;
import ru.stalker.ts.ControlsPanel;

/* loaded from: classes2.dex */
public class ControlsActivity extends Activity {
    static final String EXTRA_EDIT = "edit";
    static final String EXTRA_SHEET = "sheet";
    static final String EXTRA_TAB = "tab";
    private static final String GAME_TITLE = "TRUE STALKER";
    private TouchControls controls;
    private boolean directEdit;
    private ControlsPanel panel;
    private int previewScheme = -1;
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
        hideBars();
        TouchControls.mpPreview = getIntent().getBooleanExtra("mp_preview", false);
        this.previewScheme = getIntent().getIntExtra("scheme_preview", -1);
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
            getSharedPreferences("launcher_ts", 4).edit().putInt("ctrl_panel_tab", i).apply();
        }
        ControlsPanel controlsPanel = new ControlsPanel(this, new ControlsPanel.Host() { // from class: ru.stalker.ts.ControlsActivity.1
            @Override // ru.stalker.ts.ControlsPanel.Host
            public void schemeChanged() {
            }

            @Override // ru.stalker.ts.ControlsPanel.Host
            public void settingsChanged() {
            }

            @Override // ru.stalker.ts.ControlsPanel.Host
            public void editLayout(boolean z) {
                ControlsActivity.this.startEditor(z);
            }

            @Override // ru.stalker.ts.ControlsPanel.Host
            public void close(boolean z) {
                ControlsActivity.this.finish();
            }

            @Override // ru.stalker.ts.ControlsPanel.Host
            public void gamepad() {
                ControlsActivity.this.startActivity(new Intent(ControlsActivity.this, (Class<?>) GamepadActivity.class));
            }
        }, null, GAME_TITLE, false);
        this.panel = controlsPanel;
        this.root.addView(controlsPanel, new ViewGroup.LayoutParams(-1, -1));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void startEditor(final boolean z) {
        TouchControls touchControls;
        ControlsPanel controlsPanel = this.panel;
        if (controlsPanel != null) {
            this.root.removeView(controlsPanel);
            this.panel = null;
        }
        TouchControls touchControls2 = this.controls;
        if (touchControls2 != null) {
            this.root.removeView(touchControls2);
        }
        SharedPreferences sharedPreferences = getSharedPreferences("launcher_ts", 4);
        if (this.previewScheme >= 0) {
            touchControls = new TouchControls(this, sharedPreferences.getInt("look_sens", 100) / 100.0f, sharedPreferences.getInt("btn_scale", 100) / 100.0f, sharedPreferences.getInt("btn_alpha", 55) / 100.0f, false, this.previewScheme, false);
        } else {
            touchControls = new TouchControls(this, sharedPreferences.getInt("look_sens", 100) / 100.0f, sharedPreferences.getInt("btn_scale", 100) / 100.0f, sharedPreferences.getInt("btn_alpha", 55) / 100.0f, false);
        }
        TouchControls touchControls3 = touchControls;
        this.controls = touchControls3;
        touchControls3.setOnEditEnd(new Runnable() { // from class: ru.stalker.ts.ControlsActivity$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                ControlsActivity.this.m9671lambda$startEditor$0$rustalkertsControlsActivity();
            }
        });
        this.controls.setOnOpenPanel(new Runnable() { // from class: ru.stalker.ts.ControlsActivity$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                ControlsActivity.this.m9672lambda$startEditor$1$rustalkertsControlsActivity();
            }
        });
        this.controls.setOnSchemeChange(new Runnable() { // from class: ru.stalker.ts.ControlsActivity$$ExternalSyntheticLambda2
            @Override // java.lang.Runnable
            public final void run() {
                ControlsActivity.this.m9673lambda$startEditor$2$rustalkertsControlsActivity();
            }
        });
        this.controls.setEditBackdrop(ControlsPanel.gameFrame(this));
        this.root.addView(this.controls, new ViewGroup.LayoutParams(-1, -1));
        this.controls.post(new Runnable() { // from class: ru.stalker.ts.ControlsActivity$$ExternalSyntheticLambda3
            @Override // java.lang.Runnable
            public final void run() {
                ControlsActivity.this.m9674lambda$startEditor$3$rustalkertsControlsActivity(z);
            }
        });
        if (getIntent().getBooleanExtra("medal_demo", false)) {
            final MedalToast medalToast = new MedalToast(this);
            this.root.addView(medalToast, new ViewGroup.LayoutParams(-1, -1));
            medalToast.postDelayed(new Runnable() { // from class: ru.stalker.ts.ControlsActivity$$ExternalSyntheticLambda4
                @Override // java.lang.Runnable
                public final void run() {
                    ControlsActivity.lambda$startEditor$4(MedalToast.this);
                }
            }, 1500L);
        }
    }

    /* renamed from: lambda$startEditor$0$ru-stalker-ts-ControlsActivity, reason: not valid java name */
    /* synthetic */ void m9671lambda$startEditor$0$rustalkertsControlsActivity() {
        if (this.directEdit) {
            finish();
        } else {
            showPanel(-1);
        }
    }

    /* renamed from: lambda$startEditor$1$ru-stalker-ts-ControlsActivity, reason: not valid java name */
    /* synthetic */ void m9672lambda$startEditor$1$rustalkertsControlsActivity() {
        showPanel(-1);
    }

    /* renamed from: lambda$startEditor$2$ru-stalker-ts-ControlsActivity, reason: not valid java name */
    /* synthetic */ void m9673lambda$startEditor$2$rustalkertsControlsActivity() {
        startEditor(false);
    }

    /* renamed from: lambda$startEditor$3$ru-stalker-ts-ControlsActivity, reason: not valid java name */
    /* synthetic */ void m9674lambda$startEditor$3$rustalkertsControlsActivity(boolean z) {
        this.controls.startEdit();
        if (z) {
            this.controls.openSheet(true);
        }
    }

    static /* synthetic */ void lambda$startEditor$4(MedalToast medalToast) {
        try {
            medalToast.add(new JSONObject().put("id", "firstblood").put("title", "Первая кровь").put("text", "Первое убийство в Зоне"));
            medalToast.add(new JSONObject().put("id", "hunter").put("title", "Охотник").put("text", "100 убитых мутантов"));
        } catch (JSONException unused) {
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
