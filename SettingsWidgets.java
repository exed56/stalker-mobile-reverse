package ru.stalker.anomaly;

import android.animation.ValueAnimator;
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.util.TypedValue;
import android.view.MotionEvent;
import android.view.View;
import android.view.animation.DecelerateInterpolator;
import ru.stalker.anomaly.SettingsWidgets;

/* loaded from: classes.dex */
final class SettingsWidgets {
    static final int ACCENT = Theme.PRIMARY;
    static final int ACCENT_HI = 0xFFC9DDA6;
    static final int ACCENT_LO = 0xFF6F8A4F;
    static final Typeface COND = Typeface.create("sans-serif-medium", 0);
    static final Typeface COND_REG = Typeface.create("sans-serif", 0);
    static final int CREAM = Theme.ON_SURFACE;
    static final int DIM = Theme.ON_SURFACE_VAR;
    static final int IC_FX = 2;
    static final int IC_IMAGE = 3;
    static final int IC_LIGHT = 1;
    static final int IC_OTHER = 5;
    static final int IC_QUALITY = 0;
    static final int IC_TOUCH = 4;
    static final int INK = Theme.ON_PRIMARY;
    static final int TEXT = Theme.ON_SURFACE;
    static final int TILE_BOT = Theme.SURFACE;
    static final int TILE_TOP = Theme.SURFACE;
    static final int TRACK = Theme.BG;
    static final int TRACK_EDGE = Theme.OUTLINE;

    interface OnPick {
        void picked(int i);
    }

    interface OnSlide {
        void changed(float f, boolean z);
    }

    interface OnToggle {
        void toggled(boolean z);
    }

    private SettingsWidgets() {
    }

    static float dp(Context context, float f) {
        return TypedValue.applyDimension(1, f, context.getResources().getDisplayMetrics());
    }

    static float sp(Context context, float f) {
        return TypedValue.applyDimension(2, f, context.getResources().getDisplayMetrics());
    }

    static int loadColor(float f) {
        float max = Math.max(0.0f, Math.min(1.0f, f));
        return max < 0.5f ? mix(Theme.ON_SURFACE_VAR, ACCENT, max * 2.0f) : mix(ACCENT, 0xFFE09F3F, (max - 0.5f) * 2.0f);
    }

    static int mix(int i, int i2, float f) {
        int i3 = (i >> 16) & 255;
        int i4 = (i >> 8) & 255;
        return Math.round((i & 255) + (((i2 & 255) - (i & 255)) * f)) | (Math.round(i3 + ((((i2 >> 16) & 255) - i3) * f)) << 16) | (0xFF000000) | (Math.round(i4 + ((((i2 >> 8) & 255) - i4) * f)) << 8);
    }

    static int alpha(int i, float f) {
        return (i & 16777215) | (Math.round(((i >>> 24) & 255) * f) << 24);
    }

    static final class TileBg extends Drawable {
        boolean accent;
        private final Paint edge;
        private final Paint fill = new Paint(1);
        private final Paint hi;
        private final float r;
        private final RectF rect;
        private final float w;

        @Override // android.graphics.drawable.Drawable
        public int getOpacity() {
            return -3;
        }

        @Override // android.graphics.drawable.Drawable
        public void setColorFilter(ColorFilter colorFilter) {
        }

        TileBg(Context context) {
            Paint paint = new Paint(1);
            this.edge = paint;
            Paint paint2 = new Paint(1);
            this.hi = paint2;
            this.rect = new RectF();
            this.r = SettingsWidgets.dp(context, 14.0f);
            float dp = SettingsWidgets.dp(context, 1.0f);
            this.w = dp;
            paint.setStyle(Paint.Style.STROKE);
            paint.setStrokeWidth(dp);
            paint2.setStyle(Paint.Style.STROKE);
            paint2.setStrokeWidth(dp);
        }

        @Override // android.graphics.drawable.Drawable
        public void draw(Canvas canvas) {
            this.rect.set(getBounds());
            RectF rectF = this.rect;
            float f = this.w;
            rectF.inset(f / 2.0f, f / 2.0f);
            RectF rectF2 = this.rect;
            float f2 = this.r;
            ru.stalker.hub.HubSkin.drawBase(canvas, rectF2, f2, 0xF02A3429, 0xF00F0C0A);
            ru.stalker.hub.HubSkin.drawGrain(canvas, rectF2, f2, 255);
            ru.stalker.hub.HubSkin.drawSheen(canvas, rectF2, f2);
            this.edge.setColor(this.accent ? SettingsWidgets.alpha(SettingsWidgets.ACCENT, 0.75f) : Theme.OUTLINE);
            RectF rectF3 = this.rect;
            float f3 = this.r;
            canvas.drawRoundRect(rectF3, f3, f3, this.edge);
            this.hi.setColor(this.accent ? 0x55AFCB86 : 0x22E9ECE7);
            
        }

        @Override // android.graphics.drawable.Drawable
        public void setAlpha(int i) {
            this.fill.setAlpha(i);
        }
    }

    static final class SegView extends View {
        private ValueAnimator anim;
        private int down;
        private final Paint edge;
        private final RectF k;
        private final Paint knob;
        private OnPick listener;
        private String[] names;
        private float pos;
        private final RectF rect;
        private int sel;
        private final Paint sep;
        private final Paint track;
        private final Paint txt;

        SegView(Context context) {
            super(context);
            this.names = new String[0];
            this.sel = -1;
            this.pos = -1.0f;
            Paint paint = new Paint(1);
            this.track = paint;
            Paint paint2 = new Paint(1);
            this.edge = paint2;
            this.knob = new Paint(1);
            Paint paint3 = new Paint(1);
            this.sep = paint3;
            Paint paint4 = new Paint(1);
            this.txt = paint4;
            this.rect = new RectF();
            this.k = new RectF();
            this.down = -1;
            paint.setColor(SettingsWidgets.TRACK);
            paint2.setStyle(Paint.Style.STROKE);
            paint2.setStrokeWidth(SettingsWidgets.dp(context, 1.0f));
            paint2.setColor(SettingsWidgets.TRACK_EDGE);
            paint3.setColor(0xFF232927);
            paint3.setStrokeWidth(SettingsWidgets.dp(context, 1.0f));
            paint4.setTypeface(SettingsWidgets.COND);
            paint4.setTextAlign(Paint.Align.CENTER);
            setClickable(true);
        }

        void setNames(String[] strArr) {
            this.names = strArr;
            invalidate();
        }

        void setListener(OnPick onPick) {
            this.listener = onPick;
        }

        void setSelected(int i, boolean z) {
            int i2 = this.sel;
            if (i != i2 || this.pos < 0.0f) {
                this.sel = i;
                ValueAnimator valueAnimator = this.anim;
                if (valueAnimator != null) {
                    valueAnimator.cancel();
                }
                if (z && i2 >= 0 && i >= 0) {
                    float f = this.pos;
                    if (f >= 0.0f) {
                        ValueAnimator ofFloat = ValueAnimator.ofFloat(f, i);
                        this.anim = ofFloat;
                        ofFloat.setDuration(170L);
                        this.anim.setInterpolator(new DecelerateInterpolator());
                        this.anim.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: ru.stalker.anomaly.SettingsWidgets$SegView$$ExternalSyntheticLambda0
                            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                            public final void onAnimationUpdate(ValueAnimator valueAnimator2) {
                                SettingsWidgets.SegView.this.m904lambda$setSelected$0$rustalkeranomalySettingsWidgets$SegView(valueAnimator2);
                            }
                        });
                        this.anim.start();
                        return;
                    }
                }
                this.pos = i;
                invalidate();
            }
        }

        /* renamed from: lambda$setSelected$0$ru-stalker-anomaly-SettingsWidgets$SegView, reason: not valid java name */
        /* synthetic */ void m904lambda$setSelected$0$rustalkeranomalySettingsWidgets$SegView(ValueAnimator valueAnimator) {
            this.pos = ((Float) valueAnimator.getAnimatedValue()).floatValue();
            invalidate();
        }

        @Override // android.view.View
        protected void onMeasure(int i, int i2) {
            setMeasuredDimension(View.MeasureSpec.getSize(i), Math.round(SettingsWidgets.dp(getContext(), 36.0f)));
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            int max = Math.max(1, this.names.length);
            float dp = SettingsWidgets.dp(getContext(), 6.0f);
            float dp2 = SettingsWidgets.dp(getContext(), 2.5f);
            this.rect.set(0.0f, 0.0f, getWidth(), getHeight());
            this.rect.inset(this.edge.getStrokeWidth() / 2.0f, this.edge.getStrokeWidth() / 2.0f);
            canvas.drawRoundRect(this.rect, dp, dp, this.track);
            float width = this.rect.width() / max;
            for (int i = 1; i < max; i++) {
                float f = this.rect.left + (i * width);
                if (this.pos >= 0.0f) {
                    float f2 = 0.6f * width;
                    if (Math.abs(f - (this.rect.left + (this.pos * width))) >= f2) {
                        if (Math.abs(f - (this.rect.left + ((this.pos + 1.0f) * width))) < f2) {
                        }
                    }
                }
                canvas.drawLine(f, this.rect.top + (this.rect.height() * 0.28f), f, this.rect.bottom - (this.rect.height() * 0.28f), this.sep);
            }
            if (this.pos >= 0.0f) {
                this.k.set(this.rect.left + (this.pos * width) + dp2, this.rect.top + dp2, (this.rect.left + ((this.pos + 1.0f) * width)) - dp2, this.rect.bottom - dp2);
                this.knob.setShader(new LinearGradient(0.0f, this.k.top, 0.0f, this.k.bottom, SettingsWidgets.ACCENT_HI, SettingsWidgets.ACCENT_LO, Shader.TileMode.CLAMP));
                float f3 = dp - (dp2 / 2.0f);
                canvas.drawRoundRect(this.k, f3, f3, this.knob);
            }
            canvas.drawRoundRect(this.rect, dp, dp, this.edge);
            float sp = SettingsWidgets.sp(getContext(), this.names.length > 4 ? 13.0f : 14.0f);
            this.txt.setTextSize(sp);
            int i2 = 0;
            while (i2 < this.names.length) {
                float f4 = i2;
                float f5 = this.rect.left + ((0.5f + f4) * width);
                float f6 = this.pos;
                this.txt.setColor(SettingsWidgets.mix(i2 == this.down ? SettingsWidgets.CREAM : Theme.ON_SURFACE_VAR, SettingsWidgets.INK, f6 < 0.0f ? 0.0f : Math.max(0.0f, 1.0f - Math.abs(f6 - f4))));
                String str = this.names[i2];
                float dp3 = width - SettingsWidgets.dp(getContext(), 6.0f);
                float measureText = this.txt.measureText(str);
                if (measureText > dp3) {
                    this.txt.setTextSize((dp3 * sp) / measureText);
                }
                canvas.drawText(Lang.t(str), f5, this.rect.centerY() - ((this.txt.descent() + this.txt.ascent()) / 2.0f), this.txt);
                this.txt.setTextSize(sp);
                i2++;
            }
        }

        @Override // android.view.View
        public boolean onTouchEvent(MotionEvent motionEvent) {
            int max = (int) Math.max(0.0f, Math.min(this.names.length - 1, motionEvent.getX() / (getWidth() / (float) Math.max(1, this.names.length))));
            int actionMasked = motionEvent.getActionMasked();
            if (actionMasked == 0) {
                this.down = max;
                invalidate();
                return true;
            }
            if (actionMasked != 1) {
                if (actionMasked == 2) {
                    if (max != this.down) {
                        this.down = max;
                        invalidate();
                    }
                    return true;
                }
                if (actionMasked == 3) {
                    this.down = -1;
                    invalidate();
                    return true;
                }
                return super.onTouchEvent(motionEvent);
            }
            this.down = -1;
            if (motionEvent.getY() >= (-getHeight()) && motionEvent.getY() <= getHeight() * 2) {
                performClick();
                if (max != this.sel) {
                    performHapticFeedback(4);
                    setSelected(max, true);
                    OnPick onPick = this.listener;
                    if (onPick != null) {
                        onPick.picked(max);
                    }
                }
            }
            invalidate();
            return true;
        }

        @Override // android.view.View
        public boolean performClick() {
            return super.performClick();
        }
    }

    static final class SwitchView extends View {
        private ValueAnimator anim;
        private final Paint edge;
        private final Paint glow;
        private final Paint knob;
        private OnToggle listener;
        private boolean on;
        private final RectF rect;
        private final Paint ring;
        private float t;
        private final Paint track;

        SwitchView(Context context) {
            super(context);
            this.track = new Paint(1);
            Paint paint = new Paint(1);
            this.edge = paint;
            this.knob = new Paint(1);
            this.glow = new Paint(1);
            Paint paint2 = new Paint(1);
            this.ring = paint2;
            this.rect = new RectF();
            paint.setStyle(Paint.Style.STROKE);
            paint.setStrokeWidth(SettingsWidgets.dp(context, 1.0f));
            paint2.setStyle(Paint.Style.STROKE);
            paint2.setStrokeWidth(SettingsWidgets.dp(context, 1.0f));
            paint2.setColor(0x66000000);
            setClickable(true);
            setOnClickListener(new View.OnClickListener() { // from class: ru.stalker.anomaly.SettingsWidgets$SwitchView$$ExternalSyntheticLambda1
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    SettingsWidgets.SwitchView.this.m905lambda$new$0$rustalkeranomalySettingsWidgets$SwitchView(view);
                }
            });
        }

        /* renamed from: lambda$new$0$ru-stalker-anomaly-SettingsWidgets$SwitchView, reason: not valid java name */
        /* synthetic */ void m905lambda$new$0$rustalkeranomalySettingsWidgets$SwitchView(View view) {
            performHapticFeedback(4);
            setOn(!this.on, true);
            OnToggle onToggle = this.listener;
            if (onToggle != null) {
                onToggle.toggled(this.on);
            }
        }

        void setListener(OnToggle onToggle) {
            this.listener = onToggle;
        }

        boolean isOn() {
            return this.on;
        }

        void setOn(boolean z, boolean z2) {
            this.on = z;
            ValueAnimator valueAnimator = this.anim;
            if (valueAnimator != null) {
                valueAnimator.cancel();
            }
            if (!z2) {
                this.t = z ? 1.0f : 0.0f;
                invalidate();
                return;
            }
            ValueAnimator ofFloat = ValueAnimator.ofFloat(this.t, z ? 1.0f : 0.0f);
            this.anim = ofFloat;
            ofFloat.setDuration(160L);
            this.anim.setInterpolator(new DecelerateInterpolator());
            this.anim.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: ru.stalker.anomaly.SettingsWidgets$SwitchView$$ExternalSyntheticLambda0
                @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                public final void onAnimationUpdate(ValueAnimator valueAnimator2) {
                    SettingsWidgets.SwitchView.this.m906lambda$setOn$1$rustalkeranomalySettingsWidgets$SwitchView(valueAnimator2);
                }
            });
            this.anim.start();
        }

        /* renamed from: lambda$setOn$1$ru-stalker-anomaly-SettingsWidgets$SwitchView, reason: not valid java name */
        /* synthetic */ void m906lambda$setOn$1$rustalkeranomalySettingsWidgets$SwitchView(ValueAnimator valueAnimator) {
            this.t = ((Float) valueAnimator.getAnimatedValue()).floatValue();
            invalidate();
        }

        @Override // android.view.View
        protected void onMeasure(int i, int i2) {
            setMeasuredDimension(Math.round(SettingsWidgets.dp(getContext(), 54.0f)), Math.round(SettingsWidgets.dp(getContext(), 30.0f)));
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float height = getHeight();
            float width = getWidth();
            float dp = SettingsWidgets.dp(getContext(), 2.0f);
            this.rect.set(dp, dp, width - dp, height - dp);
            float height2 = this.rect.height() / 2.0f;
            this.track.setShader(new LinearGradient(0.0f, this.rect.top, 0.0f, this.rect.bottom, SettingsWidgets.mix(0xFF0C0E0D, SettingsWidgets.ACCENT_LO, this.t), SettingsWidgets.mix(0xFF1A201D, SettingsWidgets.ACCENT, this.t), Shader.TileMode.CLAMP));
            canvas.drawRoundRect(this.rect, height2, height2, this.track);
            this.edge.setColor(SettingsWidgets.mix(SettingsWidgets.TRACK_EDGE, SettingsWidgets.ACCENT_HI, this.t));
            canvas.drawRoundRect(this.rect, height2, height2, this.edge);
            float dp2 = height2 - SettingsWidgets.dp(getContext(), 3.0f);
            float width2 = this.rect.left + height2 + ((this.rect.width() - (height2 * 2.0f)) * this.t);
            float centerY = this.rect.centerY();
            float f = this.t;
            if (f > 0.0f) {
                this.glow.setColor(SettingsWidgets.alpha(SettingsWidgets.ACCENT_HI, f * 0.35f));
                canvas.drawCircle(width2, centerY, SettingsWidgets.dp(getContext(), 3.0f) + dp2, this.glow);
            }
            this.knob.setShader(new LinearGradient(0.0f, centerY - dp2, 0.0f, centerY + dp2, SettingsWidgets.mix(Theme.ON_SURFACE_VAR, Theme.ON_SURFACE, this.t), SettingsWidgets.mix(0xFF6C766D, SettingsWidgets.CREAM, this.t), Shader.TileMode.CLAMP));
            canvas.drawCircle(width2, centerY, dp2, this.knob);
            canvas.drawCircle(width2, centerY, dp2, this.ring);
        }
    }

    static final class SliderView extends View {
        private boolean dragging;
        private final Paint fill;
        private final Paint glow;
        private final Paint knob;
        private int lastStep;
        private OnSlide listener;
        private final RectF rect;
        private final Paint ring;
        private int steps;
        private float t;
        private final Paint tick;
        private final Paint track;

        SliderView(Context context) {
            super(context);
            Paint paint = new Paint(1);
            this.track = paint;
            this.fill = new Paint(1);
            this.knob = new Paint(1);
            this.glow = new Paint(1);
            Paint paint2 = new Paint(1);
            this.tick = paint2;
            Paint paint3 = new Paint(1);
            this.ring = paint3;
            this.rect = new RectF();
            this.lastStep = -1;
            paint.setColor(SettingsWidgets.TRACK);
            paint2.setColor(0xFF3A4440);
            paint3.setStyle(Paint.Style.STROKE);
            paint3.setStrokeWidth(SettingsWidgets.dp(context, 1.2f));
            paint3.setColor(Theme.OUTLINE);
            setClickable(true);
        }

        void setListener(OnSlide onSlide) {
            this.listener = onSlide;
        }

        void setSteps(int i) {
            this.steps = i;
            invalidate();
        }

        float value() {
            return this.t;
        }

        int step() {
            if (this.steps > 1) {
                return Math.round(this.t * (this.steps - 1));
            }
            return 0;
        }

        void setValue(float f) {
            if (this.dragging) {
                return;
            }
            this.t = Math.max(0.0f, Math.min(1.0f, f));
            invalidate();
        }

        @Override // android.view.View
        protected void onMeasure(int i, int i2) {
            setMeasuredDimension(View.MeasureSpec.getSize(i), Math.round(SettingsWidgets.dp(getContext(), 34.0f)));
        }

        private float pad() {
            return SettingsWidgets.dp(getContext(), 12.0f);
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float pad = pad();
            float height = getHeight() / 2.0f;
            float width = getWidth() - pad;
            float dp = SettingsWidgets.dp(getContext(), 5.0f) / 2.0f;
            float f = height - dp;
            float f2 = height + dp;
            this.rect.set(pad, f, width, f2);
            canvas.drawRoundRect(this.rect, dp, dp, this.track);
            if (this.steps > 1) {
                int i = 0;
                while (true) {
                    if (i >= this.steps) {
                        break;
                    }
                    canvas.drawCircle((((width - pad) * i) / (this.steps - 1)) + pad, height, SettingsWidgets.dp(getContext(), 1.6f), this.tick);
                    i++;
                }
            }
            float f3 = pad + ((width - pad) * this.t);
            this.rect.set(pad, f, f3, f2);
            this.fill.setShader(new LinearGradient(pad, 0.0f, Math.max(1.0f + pad, f3), 0.0f, SettingsWidgets.ACCENT_LO, SettingsWidgets.ACCENT_HI, Shader.TileMode.CLAMP));
            canvas.drawRoundRect(this.rect, dp, dp, this.fill);
            float dp2 = SettingsWidgets.dp(getContext(), this.dragging ? 10.5f : 9.0f);
            this.glow.setColor(SettingsWidgets.alpha(SettingsWidgets.ACCENT_HI, this.dragging ? 0.3f : 0.16f));
            canvas.drawCircle(f3, height, SettingsWidgets.dp(getContext(), this.dragging ? 7.0f : 4.0f) + dp2, this.glow);
            this.knob.setShader(new LinearGradient(0.0f, height - dp2, 0.0f, height + dp2, Theme.ON_SURFACE, SettingsWidgets.ACCENT, Shader.TileMode.CLAMP));
            canvas.drawCircle(f3, height, dp2, this.knob);
            canvas.drawCircle(f3, height, dp2, this.ring);
        }

        @Override // android.view.View
        public boolean onTouchEvent(MotionEvent motionEvent) {
            float pad = pad();
            float max = Math.max(0.0f, Math.min(1.0f, (motionEvent.getX() - pad) / Math.max(1.0f, getWidth() - (pad * 2.0f))));
            if (this.steps > 1) {
                max = Math.round(max * (this.steps - 1)) / (float) (this.steps - 1);
            }
            int actionMasked = motionEvent.getActionMasked();
            if (actionMasked == MotionEvent.ACTION_UP || actionMasked == MotionEvent.ACTION_CANCEL) {
                this.t = max;
                this.dragging = false;
                if (actionMasked == MotionEvent.ACTION_UP) {
                    performClick();
                }
                if (this.listener != null) {
                    this.listener.changed(this.t, true);
                }
                invalidate();
                return true;
            }
            if (actionMasked == MotionEvent.ACTION_DOWN) {
                getParent().requestDisallowInterceptTouchEvent(true);
                this.dragging = true;
                this.lastStep = this.steps > 1 ? step() : -1;
            } else if (actionMasked != MotionEvent.ACTION_MOVE) {
                return super.onTouchEvent(motionEvent);
            }
            this.t = max;
            if (this.steps > 1 && step() != this.lastStep) {
                this.lastStep = step();
                performHapticFeedback(4);
            }
            if (this.listener != null) {
                this.listener.changed(this.t, false);
            }
            invalidate();
            return true;
        }

        @Override // android.view.View
        public boolean performClick() {
            return super.performClick();
        }
    }

    static final class CostView extends View {
        private int cost;
        private float level;
        private final Paint p;

        CostView(Context context) {
            super(context);
            this.p = new Paint(1);
        }

        void set(int i, float f) {
            this.cost = i;
            this.level = f;
            invalidate();
        }

        @Override // android.view.View
        protected void onMeasure(int i, int i2) {
            setMeasuredDimension(Math.round(SettingsWidgets.dp(getContext(), 16.0f)), Math.round(SettingsWidgets.dp(getContext(), 12.0f)));
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            if (this.cost <= 0) {
                return;
            }
            float dp = SettingsWidgets.dp(getContext(), 3.2f);
            float dp2 = SettingsWidgets.dp(getContext(), 1.6f);
            float height = getHeight();
            float f = this.level;
            int max = f <= 0.001f ? 0 : Math.max(1, Math.round(this.cost * f));
            int loadColor = SettingsWidgets.loadColor((this.cost - 1) / 2.0f);
            int i = 0;
            while (i < 3) {
                float f2 = i;
                float f3 = ((0.275f * f2) + 0.45f) * height;
                float f4 = f2 * (dp + dp2);
                this.p.setColor(i >= this.cost ? 0x1FE9ECE7 : i < max ? loadColor : SettingsWidgets.alpha(loadColor, 0.28f));
                RectF rectF = new RectF(f4, height - f3, f4 + dp, height);
                float f5 = dp / 3.0f;
                canvas.drawRoundRect(rectF, f5, f5, this.p);
                i++;
            }
        }
    }

    static final class LoadMeter extends View {
        private ValueAnimator anim;
        private final Paint cap;
        private final Paint cell;
        private String name;
        private float shown;
        private final Paint txt;
        private float v;

        LoadMeter(Context context) {
            super(context);
            this.name = "";
            this.cell = new Paint(1);
            Paint paint = new Paint(1);
            this.txt = paint;
            Paint paint2 = new Paint(1);
            this.cap = paint2;
            paint.setTypeface(SettingsWidgets.COND);
            paint2.setTypeface(SettingsWidgets.COND);
            paint2.setLetterSpacing(0.16f);
        }

        void set(float f, String str, boolean z) {
            this.v = f;
            this.name = str;
            ValueAnimator valueAnimator = this.anim;
            if (valueAnimator != null) {
                valueAnimator.cancel();
            }
            if (!z) {
                this.shown = this.v;
                invalidate();
                return;
            }
            ValueAnimator ofFloat = ValueAnimator.ofFloat(this.shown, this.v);
            this.anim = ofFloat;
            ofFloat.setDuration(260L);
            this.anim.setInterpolator(new DecelerateInterpolator());
            this.anim.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: ru.stalker.anomaly.SettingsWidgets$LoadMeter$$ExternalSyntheticLambda0
                @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                public final void onAnimationUpdate(ValueAnimator valueAnimator2) {
                    SettingsWidgets.LoadMeter.this.m902lambda$set$0$rustalkeranomalySettingsWidgets$LoadMeter(valueAnimator2);
                }
            });
            this.anim.start();
        }

        /* renamed from: lambda$set$0$ru-stalker-anomaly-SettingsWidgets$LoadMeter, reason: not valid java name */
        /* synthetic */ void m902lambda$set$0$rustalkeranomalySettingsWidgets$LoadMeter(ValueAnimator valueAnimator) {
            this.shown = ((Float) valueAnimator.getAnimatedValue()).floatValue();
            invalidate();
        }

        @Override // android.view.View
        protected void onMeasure(int i, int i2) {
            setMeasuredDimension(Math.round(SettingsWidgets.dp(getContext(), 236.0f)), Math.round(SettingsWidgets.dp(getContext(), 38.0f)));
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            Context context = getContext();
            this.cap.setTextSize(SettingsWidgets.sp(context, 10.0f));
            this.cap.setColor(SettingsWidgets.DIM);
            canvas.drawText(Lang.t("НАГРУЗКА НА ТЕЛЕФОН"), 0.0f, -this.cap.ascent(), this.cap);
            float dp = SettingsWidgets.dp(context, 17.0f);
            float dp2 = SettingsWidgets.dp(context, 13.0f);
            float dp3 = SettingsWidgets.dp(context, 2.5f);
            float dp4 = SettingsWidgets.dp(context, 92.0f);
            float f = 11;
            float f2 = 12;
            float width = ((getWidth() - dp4) - (dp3 * f)) / f2;
            int round = Math.round(this.shown * f2);
            int i = 0;
            for (int i2 = 12; i < i2; i2 = 12) {
                float f3 = i;
                float f4 = (width + dp3) * f3;
                int loadColor = SettingsWidgets.loadColor(f3 / f);
                Paint paint = this.cell;
                if (i >= round) {
                    loadColor = SettingsWidgets.alpha(loadColor, 0.16f);
                }
                paint.setColor(loadColor);
                canvas.drawRoundRect(new RectF(f4, dp, f4 + width, dp + dp2), SettingsWidgets.dp(context, 2.0f), SettingsWidgets.dp(context, 2.0f), this.cell);
                i++;
            }
            this.txt.setTextSize(SettingsWidgets.sp(context, 14.0f));
            this.txt.setColor(SettingsWidgets.loadColor(this.shown));
            canvas.drawText(Lang.t(this.name), (getWidth() - dp4) + SettingsWidgets.dp(context, 8.0f), (dp + (dp2 / 2.0f)) - ((this.txt.descent() + this.txt.ascent()) / 2.0f), this.txt);
        }
    }

    static final class TabView extends View {
        private ValueAnimator anim;
        private final Paint bar;
        private final Paint bg;
        private final Paint ic;
        private final int icon;
        private final String label;
        private final Path path;
        private boolean horizontal;
        private boolean sel;
        private float t;
        private final Paint txt;

        TabView(Context context, int i, String str, boolean z) {
            this(context, i, str);
            this.horizontal = z;
        }

        TabView(Context context, int i, String str) {
            super(context);
            Paint paint = new Paint(1);
            this.ic = paint;
            Paint paint2 = new Paint(1);
            this.txt = paint2;
            this.bar = new Paint(1);
            this.bg = new Paint(1);
            this.path = new Path();
            this.icon = i;
            this.label = str;
            paint.setStyle(Paint.Style.STROKE);
            paint.setStrokeWidth(SettingsWidgets.dp(context, 1.7f));
            paint.setStrokeCap(Paint.Cap.ROUND);
            paint.setStrokeJoin(Paint.Join.ROUND);
            paint2.setTypeface(SettingsWidgets.COND);
            paint2.setLetterSpacing(0.01f);
            setClickable(true);
        }

        void setSel(boolean z) {
            if (z == this.sel) {
                return;
            }
            this.sel = z;
            ValueAnimator valueAnimator = this.anim;
            if (valueAnimator != null) {
                valueAnimator.cancel();
            }
            ValueAnimator ofFloat = ValueAnimator.ofFloat(this.t, z ? 1.0f : 0.0f);
            this.anim = ofFloat;
            ofFloat.setDuration(180L);
            this.anim.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: ru.stalker.anomaly.SettingsWidgets$TabView$$ExternalSyntheticLambda0
                @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                public final void onAnimationUpdate(ValueAnimator valueAnimator2) {
                    SettingsWidgets.TabView.this.m907lambda$setSel$0$rustalkeranomalySettingsWidgets$TabView(valueAnimator2);
                }
            });
            this.anim.start();
        }

        /* renamed from: lambda$setSel$0$ru-stalker-anomaly-SettingsWidgets$TabView, reason: not valid java name */
        /* synthetic */ void m907lambda$setSel$0$rustalkeranomalySettingsWidgets$TabView(ValueAnimator valueAnimator) {
            this.t = ((Float) valueAnimator.getAnimatedValue()).floatValue();
            invalidate();
        }

        @Override // android.view.View
        protected void onMeasure(int i, int i2) {
            if (this.horizontal) {
                this.txt.setTextSize(SettingsWidgets.sp(getContext(), 14.0f));
                int round = Math.round(SettingsWidgets.dp(getContext(), 52.0f) + this.txt.measureText(Lang.t(this.label)));
                setMeasuredDimension(round, Math.round(SettingsWidgets.dp(getContext(), 36.0f)));
                return;
            }
            setMeasuredDimension(View.MeasureSpec.getSize(i), Math.round(SettingsWidgets.dp(getContext(), 42.0f)));
        }

        private void drawChip(Canvas canvas) {
            Context context = getContext();
            float width = getWidth();
            float height = getHeight();
            float rad = SettingsWidgets.dp(context, 12.0f);
            if (this.t > 0.0f) {
                this.bg.setShader(null);
                this.bg.setColor(SettingsWidgets.alpha(Theme.PRIMARY_CONTAINER, this.t));
                canvas.drawRoundRect(0.0f, 0.0f, width, height, rad, rad, this.bg);
            }
            float icon = SettingsWidgets.dp(context, 18.0f);
            float left = SettingsWidgets.dp(context, 12.0f);
            this.ic.setColor(SettingsWidgets.mix(Theme.ON_SURFACE_VAR, SettingsWidgets.ACCENT, this.t));
            drawIcon(canvas, this.icon, left, (height - icon) / 2.0f, icon);
            this.txt.setTextSize(SettingsWidgets.sp(context, 14.0f));
            this.txt.setColor(SettingsWidgets.mix(Theme.ON_SURFACE_VAR, Theme.ON_SURFACE, this.t));
            canvas.drawText(Lang.t(this.label), left + icon + SettingsWidgets.dp(context, 8.0f), (height / 2.0f) - ((this.txt.descent() + this.txt.ascent()) / 2.0f), this.txt);
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            if (this.horizontal) {
                drawChip(canvas);
                return;
            }
            float f;
            int i;
            Canvas canvas2;
            Context context = getContext();
            float width = getWidth();
            float height = getHeight();
            if (this.t > 0.0f) {
                this.bg.setShader(null);
                this.bg.setColor(SettingsWidgets.alpha(SettingsWidgets.ACCENT, this.t * 0.16f));
                float dp = SettingsWidgets.dp(context, 3.0f);
                float dp2 = height - SettingsWidgets.dp(context, 3.0f);
                Paint paint = this.bg;
                i = SettingsWidgets.ACCENT_HI;
                f = height;
                canvas2 = canvas;
                float pr = (dp2 - dp) / 2.0f;
                canvas2.drawRoundRect(0.0f, dp, width, dp2, pr, pr, paint);
                this.bar.setColor(0);
                canvas2.drawRoundRect(new RectF(0.0f, SettingsWidgets.dp(context, 7.0f), SettingsWidgets.dp(context, 3.0f), f - SettingsWidgets.dp(context, 7.0f)), SettingsWidgets.dp(context, 1.5f), SettingsWidgets.dp(context, 1.5f), this.bar);
            } else {
                f = height;
                i = SettingsWidgets.ACCENT_HI;
                canvas2 = canvas;
            }
            this.ic.setColor(SettingsWidgets.mix(Theme.ON_SURFACE_VAR, i, this.t));
            float dp3 = SettingsWidgets.dp(context, 20.0f);
            float dp4 = SettingsWidgets.dp(context, 16.0f);
            drawIcon(canvas2, this.icon, dp4, (f - dp3) / 2.0f, dp3);
            this.txt.setTextSize(SettingsWidgets.sp(context, 15.0f));
            this.txt.setColor(SettingsWidgets.mix(Theme.ON_SURFACE_VAR, i, this.t));
            canvas2.drawText(Lang.t(this.label), dp4 + dp3 + SettingsWidgets.dp(context, 11.0f), (f / 2.0f) - ((this.txt.descent() + this.txt.ascent()) / 2.0f), this.txt);
        }

        private void drawIcon(Canvas canvas, int i, float f, float f2, float f3) {
            float f4 = f3 / 2.0f;
            float f5 = f + f4;
            float f6 = f2 + f4;
            this.path.reset();
            float f7 = 0.33f;
            float f8 = 0.44f;
            if (i == 0) {
                float f9 = 0.14f * f3;
                float f10 = 0.86f * f3;
                float f11 = 0.1f * f3;
                canvas.drawRoundRect(new RectF(f + (0.04f * f3), f2 + f9, f + (0.96f * f3), f2 + f10), f11, f11, this.ic);
                float f12 = f2 + (0.74f * f3);
                this.path.moveTo(f + f9, f12);
                this.path.lineTo(f + (0.4f * f3), f2 + (f3 * 0.44f));
                this.path.lineTo(f + (0.58f * f3), f2 + (0.62f * f3));
                this.path.lineTo(f + (0.7f * f3), f2 + (0.5f * f3));
                this.path.lineTo(f + f10, f12);
                canvas.drawPath(this.path, this.ic);
                canvas.drawCircle(f + (0.72f * f3), f2 + (f3 * 0.33f), 0.06f * f3, this.ic);
                return;
            }
            double d = 4.0d;
            if (i == 1) {
                canvas.drawCircle(f5, f6, 0.2f * f3, this.ic);
                int i2 = 0;
                while (i2 < 8) {
                    double d2 = (i2 * 3.141592653589793d) / 4.0d;
                    float f13 = f3 * f7;
                    float f14 = 0.46f * f3;
                    canvas.drawLine((((float) Math.cos(d2)) * f13) + f5, (((float) Math.sin(d2)) * f13) + f6, (((float) Math.cos(d2)) * f14) + f5, f6 + (((float) Math.sin(d2)) * f14), this.ic);
                    i2++;
                    f7 = f7;
                }
                return;
            }
            if (i == 2) {
                star(f5 - (0.08f * f3), f6 + (0.06f * f3), 0.36f * f3);
                star(f + (0.8f * f3), f2 + (0.22f * f3), 0.16f * f3);
                canvas.drawPath(this.path, this.ic);
                return;
            }
            if (i == 3) {
                float f15 = f3 * 0.4f;
                canvas.drawCircle(f5, f6, f15, this.ic);
                this.path.addArc(new RectF(f5 - f15, f6 - f15, f5 + f15, f6 + f15), -90.0f, 180.0f);
                this.path.close();
                Paint paint = new Paint(this.ic);
                paint.setStyle(Paint.Style.FILL);
                canvas.drawPath(this.path, paint);
                return;
            }
            if (i == 4) {
                canvas.drawCircle(f5, f6, 0.42f * f3, this.ic);
                canvas.drawCircle(f5 + (0.08f * f3), f6 - (0.06f * f3), 0.17f * f3, this.ic);
                return;
            }
            canvas.drawCircle(f5, f6, 0.15f * f3, this.ic);
            int i3 = 0;
            while (i3 < 8) {
                double d3 = (i3 * 3.141592653589793d) / d;
                float f16 = 0.28f * f3;
                float f17 = f3 * f8;
                canvas.drawLine((((float) Math.cos(d3)) * f16) + f5, (((float) Math.sin(d3)) * f16) + f6, (((float) Math.cos(d3)) * f17) + f5, f6 + (((float) Math.sin(d3)) * f17), this.ic);
                i3++;
                f8 = f8;
                d = d;
            }
            canvas.drawCircle(f5, f6, 0.3f * f3, this.ic);
        }

        private void star(float f, float f2, float f3) {
            float f4 = f2 - f3;
            this.path.moveTo(f, f4);
            float f5 = 0.28f * f3 * 0.3f;
            float f6 = f + f5;
            float f7 = f2 - f5;
            this.path.quadTo(f6, f7, f + f3, f2);
            float f8 = f2 + f5;
            this.path.quadTo(f6, f8, f, f2 + f3);
            float f9 = f - f5;
            this.path.quadTo(f9, f8, f - f3, f2);
            this.path.quadTo(f9, f7, f, f4);
            this.path.close();
        }
    }

    static final class PresetCard extends View {
        private ValueAnimator anim;
        private final Paint bg;
        private final Paint cell;
        private final Paint edge;
        private final float load;
        private final String name;
        private final String note;
        private final RectF rect;
        private boolean sel;
        private final Paint small;
        private float t;
        private final Paint txt;

        PresetCard(Context context, String str, String str2, float f) {
            super(context);
            this.bg = new Paint(1);
            Paint paint = new Paint(1);
            this.edge = paint;
            Paint paint2 = new Paint(1);
            this.txt = paint2;
            Paint paint3 = new Paint(1);
            this.small = paint3;
            this.cell = new Paint(1);
            this.rect = new RectF();
            this.name = str;
            this.note = str2;
            this.load = f;
            paint.setStyle(Paint.Style.STROKE);
            paint.setStrokeWidth(SettingsWidgets.dp(context, 1.0f));
            paint2.setTypeface(SettingsWidgets.COND);
            paint3.setTypeface(SettingsWidgets.COND_REG);
            setClickable(true);
        }

        void setSel(boolean z, boolean z2) {
            this.sel = z;
            ValueAnimator valueAnimator = this.anim;
            if (valueAnimator != null) {
                valueAnimator.cancel();
            }
            if (!z2) {
                this.t = z ? 1.0f : 0.0f;
                invalidate();
                return;
            }
            ValueAnimator ofFloat = ValueAnimator.ofFloat(this.t, z ? 1.0f : 0.0f);
            this.anim = ofFloat;
            ofFloat.setDuration(200L);
            this.anim.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: ru.stalker.anomaly.SettingsWidgets$PresetCard$$ExternalSyntheticLambda0
                @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                public final void onAnimationUpdate(ValueAnimator valueAnimator2) {
                    SettingsWidgets.PresetCard.this.m903lambda$setSel$0$rustalkeranomalySettingsWidgets$PresetCard(valueAnimator2);
                }
            });
            this.anim.start();
        }

        /* renamed from: lambda$setSel$0$ru-stalker-anomaly-SettingsWidgets$PresetCard, reason: not valid java name */
        /* synthetic */ void m903lambda$setSel$0$rustalkeranomalySettingsWidgets$PresetCard(ValueAnimator valueAnimator) {
            this.t = ((Float) valueAnimator.getAnimatedValue()).floatValue();
            invalidate();
        }

        @Override // android.view.View
        protected void onMeasure(int i, int i2) {
            setMeasuredDimension(View.MeasureSpec.getSize(i), Math.round(SettingsWidgets.dp(getContext(), 64.0f)));
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            int i;
            Context context = getContext();
            float dp = SettingsWidgets.dp(context, 7.0f);
            float strokeWidth = this.edge.getStrokeWidth() / 2.0f;
            this.rect.set(strokeWidth, strokeWidth, getWidth() - strokeWidth, getHeight() - strokeWidth);
            this.bg.setShader(new LinearGradient(0.0f, this.rect.top, 0.0f, this.rect.bottom, SettingsWidgets.mix(SettingsWidgets.alpha(SettingsWidgets.TILE_TOP, 0.94f), SettingsWidgets.ACCENT_HI, this.t), SettingsWidgets.mix(SettingsWidgets.alpha(SettingsWidgets.TILE_BOT, 0.94f), SettingsWidgets.ACCENT_LO, this.t), Shader.TileMode.CLAMP));
            canvas.drawRoundRect(this.rect, dp, dp, this.bg);
            ru.stalker.hub.HubSkin.drawGrain(canvas, this.rect, dp, 220);
            ru.stalker.hub.HubSkin.drawSheen(canvas, this.rect, dp);
            this.edge.setColor(SettingsWidgets.mix(Theme.OUTLINE, Theme.PRIMARY, this.t));
            canvas.drawRoundRect(this.rect, dp, dp, this.edge);
            float dp2 = SettingsWidgets.dp(context, 10.0f);
            this.txt.setTextSize(SettingsWidgets.sp(context, 16.0f));
            this.txt.setColor(SettingsWidgets.mix(SettingsWidgets.CREAM, SettingsWidgets.INK, this.t));
            float width = this.rect.width() - (dp2 * 2.0f);
            String str = this.name;
            if (this.txt.measureText(str) > width) {
                this.txt.setTextSize((SettingsWidgets.sp(context, 16.0f) * width) / this.txt.measureText(str));
            }
            canvas.drawText(Lang.t(str), dp2, SettingsWidgets.dp(context, 8.0f) - this.txt.ascent(), this.txt);
            this.small.setTextSize(SettingsWidgets.sp(context, 10.5f));
            this.small.setColor(SettingsWidgets.mix(SettingsWidgets.DIM, 0xCC141816, this.t));
            String str2 = this.note;
            while (true) {
                i = 0;
                if (str2.length() <= 3 || this.small.measureText(str2) <= width) {
                    break;
                }
                str2 = str2.substring(0, str2.length() - 2).trim() + "…";
            }
            canvas.drawText(Lang.t(str2), dp2, SettingsWidgets.dp(context, 28.0f) - this.small.ascent(), this.small);
            float f = this.load;
            int max = Math.max(1, Math.round(f * SettingsWidgets.IC_OTHER));
            float dp3 = SettingsWidgets.dp(context, 9.0f);
            float dp4 = SettingsWidgets.dp(context, 2.5f);
            float dp5 = SettingsWidgets.dp(context, 4.0f);
            float height = getHeight() - SettingsWidgets.dp(context, 11.0f);
            for (int i2 = SettingsWidgets.IC_OTHER; i < i2; i2 = SettingsWidgets.IC_OTHER) {
                float f2 = i;
                int loadColor = SettingsWidgets.loadColor(f2 / 4);
                Paint paint = this.cell;
                float f3 = this.t;
                if (i >= max) {
                    loadColor = f3 > 0.5f ? 0x33141816 : 0x22E9ECE7;
                } else if (f3 > 0.5f) {
                    loadColor = SettingsWidgets.mix(loadColor, SettingsWidgets.INK, 0.35f);
                }
                paint.setColor(loadColor);
                float f4 = (f2 * (dp3 + dp4)) + dp2;
                RectF rectF = new RectF(f4, height, f4 + dp3, height + dp5);
                float f5 = dp5 / 2.0f;
                canvas.drawRoundRect(rectF, f5, f5, this.cell);
                i++;
            }
        }
    }
}
