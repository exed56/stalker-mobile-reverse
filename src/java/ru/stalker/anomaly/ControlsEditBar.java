package ru.stalker.anomaly;

import android.content.Context;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.util.TypedValue;
import android.view.MotionEvent;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.HorizontalScrollView;
import android.widget.LinearLayout;
import android.widget.TextView;
import java.util.Locale;

/* loaded from: classes.dex */
final class ControlsEditBar extends FrameLayout {
    private static final int ACCENT = -4792262;
    private static final int DIM = -5659759;
    private static final int INK = -15396085;
    private static final int PANEL = -233959924;
    private static final int TEXT = -1251366;
    private boolean bottomPlaced;
    private final TextView copy;
    private float grabX;
    private float grabY;
    private final TextView hide;
    private final TextView hint;
    private final TextView keyChip;
    private final TextView label;
    private final TextView nameChip;
    private final TextView opacity;
    private final LinearLayout panel;
    private TextView place;
    private HorizontalScrollView scroll;
    private final TextView size;
    private final View sizeMinus;
    private final View sizePlus;
    private TextView snapChip;
    private final TouchControls tc;
    private int topMargin;
    private final TextView undo;
    private final TextView wheel;

    ControlsEditBar(Context context, final TouchControls touchControls) {
        super(context);
        this.tc = touchControls;
        LinearLayout linearLayout = new LinearLayout(context);
        this.panel = linearLayout;
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        linearLayout.setPadding(dp(6.0f), dp(5.0f), dp(6.0f), dp(5.0f));
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setCornerRadius(dp(12.0f));
        gradientDrawable.setColor(PANEL);
        gradientDrawable.setStroke(dp(1.0f), 871163866);
        linearLayout.setBackground(gradientDrawable);
        linearLayout.setElevation(dp(8.0f));
        View.OnTouchListener onTouchListener = new View.OnTouchListener() { // from class: ru.stalker.anomaly.ControlsEditBar$$ExternalSyntheticLambda0
            @Override // android.view.View.OnTouchListener
            public final boolean onTouch(View view, MotionEvent motionEvent) {
                return ControlsEditBar.this.m97lambda$new$0$rustalkeranomalyControlsEditBar(view, motionEvent);
            }
        };
        linearLayout.setOnTouchListener(onTouchListener);
        TextView chip = chip("✥", false);
        chip.setTextSize(16.0f);
        chip.setTextColor(DIM);
        chip.setOnTouchListener(onTouchListener);
        linearLayout.addView(chip);
        TextView chip2 = chip("＋ КНОПКИ", false);
        chip2.setTextColor(ACCENT);
        chip2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ControlsEditBar$$ExternalSyntheticLambda9
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                TouchControls.this.chooseButtons();
            }
        });
        linearLayout.addView(chip2);
        linearLayout.addView(divider());
        TextView square = square("−");
        this.sizeMinus = square;
        square.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ControlsEditBar$$ExternalSyntheticLambda10
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                TouchControls.this.resizeSelected(0.9090909f);
            }
        });
        linearLayout.addView(square);
        TextView textView = new TextView(context);
        this.size = textView;
        textView.setTypeface(Typeface.MONOSPACE);
        textView.setTextSize(13.0f);
        textView.setTextColor(ACCENT);
        textView.setGravity(17);
        linearLayout.addView(textView, new LinearLayout.LayoutParams(dp(46.0f), dp(36.0f)));
        TextView square2 = square("+");
        this.sizePlus = square2;
        square2.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ControlsEditBar$$ExternalSyntheticLambda11
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                TouchControls.this.resizeSelected(1.1f);
            }
        });
        linearLayout.addView(square2);
        linearLayout.addView(divider());
        TextView chip3 = chip("◐ 100%", false);
        this.opacity = chip3;
        chip3.setTypeface(Typeface.MONOSPACE);
        chip3.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ControlsEditBar$$ExternalSyntheticLambda12
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                TouchControls.this.cycleSelectedOpacity();
            }
        });
        linearLayout.addView(chip3);
        linearLayout.addView(divider());
        TextView chip4 = chip("ПОДПИСЬ", false);
        this.label = chip4;
        chip4.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ControlsEditBar$$ExternalSyntheticLambda13
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                TouchControls.this.toggleSelectedLabel();
            }
        });
        linearLayout.addView(chip4);
        TextView chip5 = chip("КОПИЯ", false);
        this.copy = chip5;
        chip5.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ControlsEditBar$$ExternalSyntheticLambda14
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                TouchControls.this.copySelected();
            }
        });
        linearLayout.addView(chip5);
        TextView chip6 = chip("СКРЫТЬ", false);
        this.hide = chip6;
        chip6.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ControlsEditBar$$ExternalSyntheticLambda15
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                TouchControls.this.hideSelected();
            }
        });
        linearLayout.addView(chip6);
        TextView chip7 = chip("ЧТО ВНУТРИ", false);
        this.wheel = chip7;
        chip7.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ControlsEditBar$$ExternalSyntheticLambda16
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                TouchControls.this.chooseSelectedContents();
            }
        });
        linearLayout.addView(chip7);
        TextView chip8 = chip("КЛАВИША", false);
        this.keyChip = chip8;
        chip8.setTextColor(ACCENT);
        chip8.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ControlsEditBar$$ExternalSyntheticLambda17
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                TouchControls.this.chooseSelectedKey();
            }
        });
        linearLayout.addView(chip8);
        TextView chip9 = chip("НАЗВАНИЕ", false);
        this.nameChip = chip9;
        chip9.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ControlsEditBar$$ExternalSyntheticLambda1
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                TouchControls.this.renameSelected();
            }
        });
        linearLayout.addView(chip9);
        linearLayout.addView(divider());
        TextView chip10 = chip("ПРИЛИПАНИЕ", false);
        this.snapChip = chip10;
        chip10.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ControlsEditBar$$ExternalSyntheticLambda2
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ControlsEditBar.this.m98lambda$new$11$rustalkeranomalyControlsEditBar(touchControls, view);
            }
        });
        linearLayout.addView(this.snapChip);
        TextView chip11 = chip("ПАНЕЛЬ ▼", false);
        this.place = chip11;
        chip11.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ControlsEditBar$$ExternalSyntheticLambda3
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ControlsEditBar.this.m99lambda$new$12$rustalkeranomalyControlsEditBar(view);
            }
        });
        linearLayout.addView(this.place);
        linearLayout.addView(divider());
        TextView chip12 = chip("↶", false);
        this.undo = chip12;
        chip12.setTextSize(17.0f);
        chip12.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ControlsEditBar$$ExternalSyntheticLambda4
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                TouchControls.this.undoEdit();
            }
        });
        linearLayout.addView(chip12);
        TextView chip13 = chip("СБРОС", false);
        chip13.setTextColor(DIM);
        chip13.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ControlsEditBar$$ExternalSyntheticLambda5
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                TouchControls.this.resetLayout();
            }
        });
        linearLayout.addView(chip13);
        if (touchControls.canOpenPanel()) {
            TextView chip14 = chip("НАСТРОЙКИ", false);
            chip14.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ControlsEditBar$$ExternalSyntheticLambda6
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    TouchControls.this.openPanel();
                }
            });
            linearLayout.addView(chip14);
        }
        TextView chip15 = chip("ОТМЕНА", false);
        chip15.setTextColor(DIM);
        chip15.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ControlsEditBar$$ExternalSyntheticLambda7
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                TouchControls.this.endEdit(false);
            }
        });
        linearLayout.addView(chip15);
        TextView chip16 = chip("ГОТОВО", true);
        chip16.setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.ControlsEditBar$$ExternalSyntheticLambda8
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                TouchControls.this.endEdit(true);
            }
        });
        linearLayout.addView(chip16);
        HorizontalScrollView horizontalScrollView = new HorizontalScrollView(context);
        this.scroll = horizontalScrollView;
        horizontalScrollView.setHorizontalScrollBarEnabled(false);
        this.scroll.setClipToPadding(false);
        this.scroll.setPadding(dp(10.0f), dp(10.0f), dp(10.0f), dp(14.0f));
        this.scroll.addView(linearLayout);
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-2, -2, 49);
        int round = Math.round(getResources().getDisplayMetrics().heightPixels * 0.17f);
        this.topMargin = round;
        layoutParams.topMargin = round;
        addView(this.scroll, layoutParams);
        TextView textView2 = new TextView(context);
        this.hint = textView2;
        textView2.setTypeface(Typeface.MONOSPACE);
        textView2.setTextSize(10.5f);
        textView2.setLetterSpacing(0.08f);
        textView2.setTextColor(-3554642);
        textView2.setPadding(dp(14.0f), dp(8.0f), dp(14.0f), dp(8.0f));
        GradientDrawable gradientDrawable2 = new GradientDrawable();
        gradientDrawable2.setCornerRadius(dp(8.0f));
        gradientDrawable2.setColor(-770830836);
        gradientDrawable2.setStroke(dp(1.0f), 619505626);
        textView2.setBackground(gradientDrawable2);
        FrameLayout.LayoutParams layoutParams2 = new FrameLayout.LayoutParams(-2, -2, 81);
        layoutParams2.bottomMargin = dp(10.0f);
        addView(textView2, layoutParams2);
        update();
    }

    /* renamed from: lambda$new$0$ru-stalker-anomaly-ControlsEditBar, reason: not valid java name */
    /* synthetic */ boolean m97lambda$new$0$rustalkeranomalyControlsEditBar(View view, MotionEvent motionEvent) {
        if (motionEvent.getActionMasked() == 0) {
            view.getParent().requestDisallowInterceptTouchEvent(true);
            this.grabX = motionEvent.getRawX() - this.scroll.getTranslationX();
            this.grabY = motionEvent.getRawY() - this.scroll.getTranslationY();
        } else if (motionEvent.getActionMasked() == 2) {
            this.scroll.setTranslationX(motionEvent.getRawX() - this.grabX);
            this.scroll.setTranslationY(motionEvent.getRawY() - this.grabY);
        }
        return true;
    }

    /* renamed from: lambda$new$11$ru-stalker-anomaly-ControlsEditBar, reason: not valid java name */
    /* synthetic */ void m98lambda$new$11$rustalkeranomalyControlsEditBar(TouchControls touchControls, View view) {
        touchControls.toggleSnap();
        update();
    }

    /* renamed from: lambda$new$12$ru-stalker-anomaly-ControlsEditBar, reason: not valid java name */
    /* synthetic */ void m99lambda$new$12$rustalkeranomalyControlsEditBar(View view) {
        toggleBarPlace();
    }

    private void toggleBarPlace() {
        this.bottomPlaced = !this.bottomPlaced;
        FrameLayout.LayoutParams layoutParams = (FrameLayout.LayoutParams) this.scroll.getLayoutParams();
        layoutParams.gravity = (this.bottomPlaced ? 80 : 48) | 1;
        layoutParams.topMargin = this.bottomPlaced ? 0 : this.topMargin;
        layoutParams.bottomMargin = this.bottomPlaced ? dp(44.0f) : 0;
        this.scroll.setTranslationX(0.0f);
        this.scroll.setTranslationY(0.0f);
        this.scroll.setLayoutParams(layoutParams);
        this.place.setText(this.bottomPlaced ? "ПАНЕЛЬ ▲" : "ПАНЕЛЬ ▼");
    }

    void update() {
        String str;
        String str2;
        boolean z = this.tc.selectedInfo() != null;
        TextView textView = this.size;
        String str3 = "—";
        if (z) {
            str = this.tc.selectedSizePct() + "%";
        } else {
            str = "—";
        }
        textView.setText(str);
        enable(this.sizeMinus, z);
        enable(this.sizePlus, z);
        boolean canTuneSelected = this.tc.canTuneSelected();
        boolean canFadeSelected = this.tc.canFadeSelected();
        TextView textView2 = this.opacity;
        if (canFadeSelected) {
            str3 = this.tc.selectedOpacity() + "%";
        }
        textView2.setText("◐ " + str3);
        enable(this.opacity, canFadeSelected);
        this.label.setText(this.tc.selectedLabel() ? "ПОДПИСЬ ✓" : "ПОДПИСЬ");
        enable(this.label, canTuneSelected);
        enable(this.copy, this.tc.canCopySelected());
        this.hide.setText(this.tc.selectedIsCopy() ? "УДАЛИТЬ" : "СКРЫТЬ");
        enable(this.hide, this.tc.canHideSelected());
        this.wheel.setVisibility(this.tc.selectedHasContents() ? 0 : 8);
        boolean selectedIsModKey = this.tc.selectedIsModKey();
        this.keyChip.setVisibility(selectedIsModKey ? 0 : 8);
        this.nameChip.setVisibility(selectedIsModKey ? 0 : 8);
        if (selectedIsModKey) {
            this.keyChip.setText("КЛАВИША: " + this.tc.selectedKeyName() + " ▾");
        }
        enable(this.undo, this.tc.canUndo());
        this.snapChip.setText(this.tc.snapEnabled() ? "ПРИЛИПАНИЕ ✓" : "ПРИЛИПАНИЕ");
        TextView textView3 = this.hint;
        if (selectedIsModKey) {
            str2 = "КНОПКА НАЖИМАЕТ КЛАВИШУ " + this.tc.selectedKeyName().toUpperCase(Locale.ROOT) + " · В ИГРЕ (НАСТРОЙКИ УПРАВЛЕНИЯ ИЛИ MCM) НАЗНАЧЬТЕ НА НЕЁ ДЕЙСТВИЕ МОДА";
        } else if (z) {
            str2 = "ТАЩИТЕ · ДВА ПАЛЬЦА — РАЗМЕР".concat(this.tc.snapEnabled() ? " · ПРИЛИПАЕТ К КРАЯМ И СОСЕДЯМ" : "");
        } else {
            str2 = "КОСНИТЕСЬ КНОПКИ ИЛИ ДЖОЙСТИКА, ЧТОБЫ ВЫБРАТЬ · СТРОКУ ДВИГАЙТЕ ЗА ✥ ИЛИ ПЕРЕНЕСИТЕ ВНИЗ";
        }
        textView3.setText(str2);
    }

    private static void enable(View view, boolean z) {
        view.setEnabled(z);
        view.setAlpha(z ? 1.0f : 0.38f);
    }

    private TextView chip(String str, boolean z) {
        TextView textView = new TextView(getContext());
        textView.setText(str);
        textView.setTypeface(Typeface.create("sans-serif-condensed", 1));
        textView.setTextSize(12.0f);
        textView.setLetterSpacing(0.06f);
        textView.setTextColor(z ? INK : TEXT);
        textView.setGravity(17);
        textView.setSingleLine(true);
        textView.setPadding(dp(z ? 14.0f : 8.0f), 0, dp(z ? 14.0f : 8.0f), 0);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setCornerRadius(dp(6.0f));
        gradientDrawable.setColor(z ? ACCENT : 0);
        textView.setBackground(gradientDrawable);
        textView.setClickable(true);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, dp(36.0f));
        layoutParams.setMargins(dp(2.0f), 0, dp(2.0f), 0);
        textView.setLayoutParams(layoutParams);
        return textView;
    }

    private TextView square(String str) {
        TextView chip = chip(str, false);
        chip.setTextSize(19.0f);
        chip.setPadding(0, 0, 0, dp(2.0f));
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setCornerRadius(dp(6.0f));
        gradientDrawable.setStroke(dp(1.0f), 955049946);
        chip.setBackground(gradientDrawable);
        chip.setLayoutParams(new LinearLayout.LayoutParams(dp(36.0f), dp(36.0f)));
        return chip;
    }

    private View divider() {
        View view = new View(getContext());
        view.setBackgroundColor(703391706);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(dp(1.0f), dp(24.0f));
        layoutParams.setMargins(dp(3.0f), 0, dp(3.0f), 0);
        view.setLayoutParams(layoutParams);
        return view;
    }

    private int dp(float f) {
        return Math.round(TypedValue.applyDimension(1, f, getResources().getDisplayMetrics()));
    }
}
