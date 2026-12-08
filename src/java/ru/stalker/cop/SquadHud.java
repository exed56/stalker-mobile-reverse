package ru.stalker.cop;

import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.BitmapShader;
import android.graphics.Canvas;
import android.graphics.ColorMatrix;
import android.graphics.ColorMatrixColorFilter;
import android.graphics.LinearGradient;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.graphics.Shader;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.text.TextPaint;
import android.view.MotionEvent;
import android.view.View;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.Set;

/* loaded from: classes.dex */
final class SquadHud extends View {
    private static final int AMBER = -868018;
    private static final int BLUE = -9452558;
    private static final int GREEN = -8464041;
    static final String PREF = "squad_hud";
    static final String PREF_MIN = "squad_hud_min";
    static final String PREF_X = "squad_hud_x";
    static final String PREF_Y = "squad_hud_y";
    private static final int RED = -1748934;
    private static final int TEAL = -11347768;
    private final float barH;
    private final float cardH;
    private float cardW;
    private final RectF chatRect;
    private int chatUnread;
    private final RectF[] cmdRect;
    private boolean collapsed;
    private int colsFit;
    private final float d;
    private long downAt;
    private float downX;
    private float downY;
    private boolean dragging;
    private final Bitmap[] faces;
    private boolean fpsCounter;
    private final Runnable frame;
    private final float gap;
    private final Gate gate;
    private final Set<Integer> gone;
    private final Bitmap[] greyFaces;
    private final Handler h;
    private final TextPaint head;
    private final float headGap;
    private final float headH;
    private final RectF headRect;
    private boolean lastCollapsed;
    private int lastCount;
    private long lastFrame;
    private final Runnable longPress;
    private final Map<Integer, Merc> mercs;
    private int mode;
    private int modeSeq;
    private final TextPaint name;
    private Runnable onChat;
    private boolean open;
    private final float pad;
    private final Paint paint;
    private final Path path;
    private final Map<Integer, Bitmap> playerFaces;
    private final Runnable poll;
    private float posX;
    private float posY;
    private final SharedPreferences prefs;
    private long pressAt;
    private boolean pressChat;
    private int pressCmd;
    private boolean pressHead;
    private final RectF rf;
    private long sentAt;
    private int sentCmd;
    private final TextPaint small;
    private float startPX;
    private float startPY;
    private final TextPaint tag;
    private int targetBearing;
    private int targetDist;
    private static final int[] FACE_RES = {ru.stalker.soc.R.drawable.cop__merc_rookie, ru.stalker.soc.R.drawable.cop__merc_fighter, ru.stalker.soc.R.drawable.cop__merc_veteran, ru.stalker.soc.R.drawable.cop__merc_master};
    private static final String[] CMD = {"ЗА МНОЙ", "СТОЯТЬ", "КО МНЕ", "ТУДА"};

    interface Gate {
        boolean open();
    }

    private static final class Merc {
        int bearing;
        float bearingShown;
        long bornAt;
        boolean dead;
        long deadAt;
        int dist;
        int flags;
        float ghost;
        long ghostHold;
        long healAt;
        long hitAt;
        float hp;
        int id;
        String name;
        boolean player;
        int portrait;
        float shown;
        int type;
        String weapon;

        private Merc() {
            this.type = 1;
            this.dist = -1;
            this.name = "";
            this.weapon = "";
            this.portrait = -1;
            this.hp = 1.0f;
            this.shown = 1.0f;
            this.ghost = 1.0f;
            this.hitAt = -10000L;
            this.healAt = -10000L;
        }
    }

    SquadHud(Context context, Gate gate) {
        super(context);
        this.h = new Handler(Looper.getMainLooper());
        this.mercs = new LinkedHashMap();
        this.gone = new HashSet();
        this.paint = new Paint(3);
        TextPaint textPaint = new TextPaint(1);
        this.name = textPaint;
        TextPaint textPaint2 = new TextPaint(1);
        this.small = textPaint2;
        TextPaint textPaint3 = new TextPaint(1);
        this.head = textPaint3;
        TextPaint textPaint4 = new TextPaint(1);
        this.tag = textPaint4;
        this.rf = new RectF();
        this.path = new Path();
        this.faces = new Bitmap[4];
        this.greyFaces = new Bitmap[4];
        this.colsFit = 3;
        this.lastCount = -1;
        this.headRect = new RectF();
        this.chatRect = new RectF();
        this.cmdRect = new RectF[]{new RectF(), new RectF(), new RectF(), new RectF()};
        this.modeSeq = -1;
        this.targetDist = -1;
        this.pressCmd = -1;
        this.sentCmd = -1;
        this.sentAt = -10000L;
        this.poll = new Runnable() { // from class: ru.stalker.cop.SquadHud.1
            @Override // java.lang.Runnable
            public void run() {
                SquadHud.this.update();
                SquadHud.this.h.postDelayed(this, (!SquadHud.this.open || SquadHud.this.mercs.isEmpty()) ? 450L : 200L);
            }
        };
        this.frame = new Runnable() { // from class: ru.stalker.cop.SquadHud.2
            @Override // java.lang.Runnable
            public void run() {
                if (SquadHud.this.getVisibility() == 0) {
                    SquadHud.this.invalidate();
                }
            }
        };
        this.longPress = new Runnable() { // from class: ru.stalker.cop.SquadHud.3
            @Override // java.lang.Runnable
            public void run() {
                if (SquadHud.this.pressHead) {
                    SquadHud.this.dragging = true;
                    SquadHud.this.performHapticFeedback(0);
                    SquadHud.this.invalidate();
                }
            }
        };
        this.playerFaces = new HashMap();
        this.gate = gate;
        SharedPreferences sharedPreferences = context.getSharedPreferences("launcher_cop", 4);
        this.prefs = sharedPreferences;
        float plaqueScale = getResources().getDisplayMetrics().density * SocialApi.plaqueScale(getContext());
        this.d = plaqueScale;
        this.cardW = 156.0f * plaqueScale;
        this.cardH = 48.0f * plaqueScale;
        this.gap = 6.0f * plaqueScale;
        this.headH = 20.0f * plaqueScale;
        this.headGap = 5.0f * plaqueScale;
        this.pad = 3.0f * plaqueScale;
        this.barH = plaqueScale * 26.0f;
        this.collapsed = sharedPreferences.getBoolean(PREF_MIN, false);
        this.posX = sharedPreferences.getFloat(PREF_X, 0.5f);
        this.posY = sharedPreferences.getFloat(PREF_Y, 0.015f);
        textPaint.setTypeface(SettingsWidgets.COND);
        textPaint.setTextSize(getResources().getDisplayMetrics().scaledDensity * 12.5f);
        textPaint.setColor(-1252408);
        textPaint2.setTypeface(SettingsWidgets.COND_REG);
        textPaint2.setTextSize(getResources().getDisplayMetrics().scaledDensity * 9.5f);
        textPaint2.setColor(-6646140);
        textPaint3.setTypeface(SettingsWidgets.COND);
        textPaint3.setTextSize(getResources().getDisplayMetrics().scaledDensity * 10.5f);
        textPaint3.setLetterSpacing(0.22f);
        textPaint4.setTypeface(SettingsWidgets.COND);
        textPaint4.setTextSize(getResources().getDisplayMetrics().scaledDensity * 9.5f);
        textPaint4.setLetterSpacing(0.08f);
        setVisibility(8);
        loadFaces(context);
    }

    void start() {
        this.h.removeCallbacks(this.poll);
        this.h.postDelayed(this.poll, 1000L);
    }

    void stop() {
        this.h.removeCallbacks(this.poll);
        this.h.removeCallbacks(this.frame);
        this.h.removeCallbacks(this.longPress);
        animate().cancel();
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Removed duplicated region for block: B:106:0x0240  */
    /* JADX WARN: Removed duplicated region for block: B:116:0x02a4  */
    /* JADX WARN: Removed duplicated region for block: B:119:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:27:0x0065  */
    /* JADX WARN: Removed duplicated region for block: B:30:0x0075  */
    /* JADX WARN: Removed duplicated region for block: B:90:0x020d  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public void update() {
        /*
            Method dump skipped, instructions count: 680
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.cop.SquadHud.update():void");
    }

    /* renamed from: lambda$update$0$ru-stalker-cop-SquadHud, reason: not valid java name */
    /* synthetic */ void m3549lambda$update$0$rustalkercopSquadHud() {
        if (this.open) {
            return;
        }
        setVisibility(8);
    }

    private static int parse(String str, int i) {
        try {
            return Integer.parseInt(str.trim());
        } catch (Exception unused) {
            return i;
        }
    }

    private boolean hasMercs() {
        Iterator<Merc> it = this.mercs.values().iterator();
        while (it.hasNext()) {
            if (!it.next().player) {
                return true;
            }
        }
        return false;
    }

    private float barSpace() {
        if (hasMercs()) {
            return this.barH + this.headGap;
        }
        return 0.0f;
    }

    private int cols() {
        return Math.max(1, Math.min(this.colsFit, this.mercs.size()));
    }

    private void fit() {
        View view = (View) getParent();
        int width = (view == null || view.getWidth() <= 0) ? getResources().getDisplayMetrics().widthPixels : view.getWidth();
        float f = this.d;
        float f2 = width - (472.0f * f);
        float f3 = this.gap;
        if (f2 >= (396.0f * f) + (f3 * 2.0f)) {
            this.colsFit = 3;
            this.cardW = Math.min(f * 158.0f, (f2 - (f3 * 2.0f)) / 3.0f);
            return;
        }
        if (this.mercs.size() > 4) {
            float f4 = this.d * 336.0f;
            float f5 = this.gap;
            if (f2 >= f4 + (f5 * 2.0f)) {
                this.colsFit = 3;
                this.cardW = (f2 - (f5 * 2.0f)) / 3.0f;
                return;
            }
        }
        this.colsFit = 2;
        float f6 = this.d;
        this.cardW = Math.max(132.0f * f6, Math.min(f6 * 158.0f, (f2 - this.gap) / 2.0f));
    }

    private int rows() {
        return ((this.mercs.size() + cols()) - 1) / cols();
    }

    void setOnChat(Runnable runnable) {
        this.onChat = runnable;
    }

    void setChatUnread(int i) {
        if (i == this.chatUnread) {
            return;
        }
        this.chatUnread = i;
        requestLayout();
        invalidate();
    }

    private boolean chatShown() {
        if (this.onChat == null) {
            return false;
        }
        Iterator<Merc> it = this.mercs.values().iterator();
        while (it.hasNext()) {
            if (it.next().player) {
                return true;
            }
        }
        return false;
    }

    private float headWidth() {
        float measureText = (this.d * 26.0f) + this.head.measureText("ОТРЯД") + (this.d * 8.0f) + this.tag.measureText("6") + (this.d * 22.0f);
        if (chatShown()) {
            measureText += this.d * 24.0f;
        }
        if (this.collapsed) {
            float size = this.mercs.size() * 11;
            float f = this.d;
            measureText += (size * f) + (f * 6.0f);
        }
        return anyCombat() ? measureText + this.tag.measureText("БОЙ") + (this.d * 16.0f) : measureText;
    }

    @Override // android.view.View
    protected void onMeasure(int i, int i2) {
        float f;
        float f2;
        float f3;
        fit();
        if (this.collapsed || this.mercs.isEmpty()) {
            float headWidth = headWidth();
            f = this.pad;
            f2 = headWidth + (f * 2.0f);
            f3 = this.headH;
        } else {
            int cols = cols();
            int rows = rows();
            f2 = Math.max(Math.max((cols * this.cardW) + ((cols - 1) * this.gap), headWidth()), this.d * 300.0f) + (this.pad * 2.0f);
            f3 = this.headH + this.headGap + barSpace() + (rows * this.cardH) + ((rows - 1) * this.gap);
            f = this.pad;
        }
        setMeasuredDimension(Math.round(f2), Math.round(f3 + (f * 2.0f)));
    }

    @Override // android.view.View
    protected void onLayout(boolean z, int i, int i2, int i3, int i4) {
        super.onLayout(z, i, i2, i3, i4);
        place();
    }

    void setFpsCounter(boolean z) {
        this.fpsCounter = z;
        requestLayout();
    }

    private void place() {
        View view = (View) getParent();
        if (view == null || view.getWidth() == 0) {
            return;
        }
        float width = view.getWidth();
        float height = view.getHeight();
        float measuredWidth = getMeasuredWidth();
        float measuredHeight = getMeasuredHeight();
        float f = (this.posX * width) - (measuredWidth / 2.0f);
        float f2 = this.posY * height;
        if (this.fpsCounter) {
            float f3 = 0.045f * height;
            float f4 = 1.2f * f3;
            float f5 = (0.012f * height) + f3;
            float f6 = this.d;
            float f7 = f5 + (3.0f * f6);
            float f8 = width / 2.0f;
            float max = Math.max(f6 * 4.0f, Math.min((width - measuredWidth) - (f6 * 4.0f), f));
            if (max < f8 + f4 && max + measuredWidth > f8 - f4 && f2 < f7) {
                f2 = f7;
            }
        }
        float f9 = this.d;
        setTranslationX(Math.max(f9 * 4.0f, Math.min((width - measuredWidth) - (f9 * 4.0f), f)) - getLeft());
        float f10 = this.d;
        setTranslationY(Math.max(f10 * 2.0f, Math.min((height - measuredHeight) - (f10 * 2.0f), f2)) - getTop());
    }

    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        float x = motionEvent.getX();
        float y = motionEvent.getY();
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 0) {
            if (!this.chatRect.isEmpty() && this.chatRect.contains(x, y)) {
                this.pressChat = true;
                invalidate();
                return true;
            }
            if (!this.collapsed) {
                int i = 0;
                while (true) {
                    RectF[] rectFArr = this.cmdRect;
                    if (i >= rectFArr.length) {
                        break;
                    }
                    if (rectFArr[i].contains(x, y)) {
                        this.pressCmd = i;
                        this.pressAt = SystemClock.uptimeMillis();
                        invalidate();
                        return true;
                    }
                    i++;
                }
            }
            if (!this.headRect.contains(x, y)) {
                return false;
            }
            this.pressHead = true;
            this.dragging = false;
            this.downX = motionEvent.getRawX();
            this.downY = motionEvent.getRawY();
            this.startPX = this.posX;
            this.startPY = this.posY;
            this.downAt = SystemClock.uptimeMillis();
            this.h.postDelayed(this.longPress, 420L);
            invalidate();
            return true;
        }
        if (actionMasked != 1) {
            if (actionMasked == 2) {
                if (this.pressChat) {
                    return true;
                }
                int i2 = this.pressCmd;
                if (i2 >= 0) {
                    RectF rectF = this.cmdRect[i2];
                    if (!new RectF(rectF.left - (this.d * 10.0f), rectF.top - (this.d * 10.0f), rectF.right + (this.d * 10.0f), rectF.bottom + (this.d * 10.0f)).contains(x, y)) {
                        this.pressCmd = -1;
                        invalidate();
                    }
                    return true;
                }
                if (!this.pressHead) {
                    return false;
                }
                if (this.dragging) {
                    View view = (View) getParent();
                    if (view != null && view.getWidth() > 0) {
                        this.posX = Math.max(0.0f, Math.min(1.0f, this.startPX + ((motionEvent.getRawX() - this.downX) / view.getWidth())));
                        this.posY = Math.max(0.0f, Math.min(0.85f, this.startPY + ((motionEvent.getRawY() - this.downY) / view.getHeight())));
                        place();
                    }
                } else if (Math.hypot(motionEvent.getRawX() - this.downX, motionEvent.getRawY() - this.downY) > this.d * 14.0f) {
                    this.h.removeCallbacks(this.longPress);
                }
                return true;
            }
            if (actionMasked != 3) {
                return false;
            }
        }
        if (this.pressChat) {
            this.pressChat = false;
            if (motionEvent.getActionMasked() == 1 && this.onChat != null && this.chatRect.contains(x, y)) {
                this.onChat.run();
            }
            invalidate();
            return true;
        }
        int i3 = this.pressCmd;
        if (i3 >= 0) {
            this.pressCmd = -1;
            if (motionEvent.getActionMasked() == 1) {
                command(i3);
            }
            invalidate();
            return true;
        }
        if (!this.pressHead) {
            return false;
        }
        this.h.removeCallbacks(this.longPress);
        this.pressHead = false;
        if (this.dragging) {
            this.dragging = false;
            this.prefs.edit().putFloat(PREF_X, this.posX).putFloat(PREF_Y, this.posY).apply();
        } else if (motionEvent.getActionMasked() == 1 && SystemClock.uptimeMillis() - this.downAt < 400 && Math.hypot(motionEvent.getRawX() - this.downX, motionEvent.getRawY() - this.downY) < this.d * 14.0f) {
            this.collapsed = !this.collapsed;
            this.prefs.edit().putBoolean(PREF_MIN, this.collapsed).apply();
            this.lastCollapsed = this.collapsed;
            requestLayout();
        }
        invalidate();
        return true;
    }

    private boolean anyCombat() {
        for (Merc merc : this.mercs.values()) {
            if (!merc.dead && (merc.flags & 2) != 0) {
                return true;
            }
        }
        return false;
    }

    private static int hpColor(float f) {
        if (f > 0.6f) {
            return SettingsWidgets.mix(AMBER, GREEN, Math.min(1.0f, (f - 0.6f) / 0.25f));
        }
        return f > 0.3f ? SettingsWidgets.mix(RED, AMBER, (f - 0.3f) / 0.3f) : RED;
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        if (this.mercs.isEmpty()) {
            return;
        }
        long uptimeMillis = SystemClock.uptimeMillis();
        float min = this.lastFrame == 0 ? 0.016f : Math.min(0.1f, (uptimeMillis - r1) / 1000.0f);
        this.lastFrame = uptimeMillis;
        boolean z = false;
        for (Merc merc : this.mercs.values()) {
            merc.shown += (merc.hp - merc.shown) * Math.min(1.0f, 9.0f * min);
            if (Math.abs(merc.hp - merc.shown) < 0.002f) {
                merc.shown = merc.hp;
            } else {
                z = true;
            }
            if (uptimeMillis > merc.ghostHold && merc.ghost > merc.shown) {
                merc.ghost = Math.max(merc.shown, merc.ghost - (0.55f * min));
                z = true;
            } else if (merc.ghost < merc.shown) {
                merc.ghost = merc.shown;
            }
            if (merc.ghost > merc.shown) {
                z = true;
            }
            float f = merc.bearing - merc.bearingShown;
            while (f > 180.0f) {
                f -= 360.0f;
            }
            while (f < -180.0f) {
                f += 360.0f;
            }
            if (Math.abs(f) > 0.5f) {
                merc.bearingShown += f * Math.min(1.0f, 10.0f * min);
                z = true;
            }
            if (uptimeMillis - merc.hitAt < 700 || uptimeMillis - merc.healAt < 900 || uptimeMillis - merc.bornAt < 450 || merc.dead) {
                z = true;
            }
            if (!merc.dead && ((merc.flags & 2) != 0 || merc.hp < 0.3f)) {
                z = true;
            }
        }
        float width = getWidth();
        float f2 = this.pad;
        drawHead(canvas, width, f2, uptimeMillis);
        if (!this.collapsed) {
            float cols = (cols() * this.cardW) + ((r12 - 1) * this.gap);
            float max = Math.max(cols, this.d * 300.0f);
            if (hasMercs()) {
                drawBar(canvas, (width - max) / 2.0f, f2 + this.headH + this.headGap, max, uptimeMillis);
            } else {
                for (RectF rectF : this.cmdRect) {
                    rectF.setEmpty();
                }
            }
            float f3 = (width - cols) / 2.0f;
            float barSpace = f2 + this.headH + this.headGap + barSpace();
            int i = 0;
            for (Merc merc2 : this.mercs.values()) {
                float f4 = this.cardW;
                float f5 = this.gap;
                drawCard(canvas, merc2, ((i % r12) * (f4 + f5)) + f3, barSpace + ((i / r12) * (this.cardH + f5)), uptimeMillis);
                i++;
            }
        }
        if (this.mode == 2 || uptimeMillis - this.sentAt < 700 || this.pressCmd >= 0) {
            z = true;
        }
        this.h.removeCallbacks(this.frame);
        if (z || this.dragging || this.pressHead) {
            this.h.postDelayed(this.frame, 33L);
        } else {
            this.lastFrame = 0L;
        }
    }

    private void drawHead(Canvas canvas, float f, float f2, long j) {
        float f3;
        float f4;
        float f5;
        float f6;
        Canvas canvas2 = canvas;
        float headWidth = headWidth();
        float f7 = (f - headWidth) / 2.0f;
        float f8 = f7 + headWidth;
        float f9 = f2 + this.headH;
        RectF rectF = this.headRect;
        float f10 = this.d;
        rectF.set(f7 - (f10 * 6.0f), f2 - this.pad, (6.0f * f10) + f8, (f10 * 4.0f) + f9);
        float f11 = this.headH / 2.0f;
        this.rf.set(f7, f2, f8, f9);
        boolean anyCombat = anyCombat();
        float sin = (((float) Math.sin((j / 1000.0d) * 3.141592653589793d * 2.4d)) * 0.5f) + 0.5f;
        this.paint.setStyle(Paint.Style.FILL);
        this.paint.setColor(-1);
        float f12 = f9;
        this.paint.setShader(new LinearGradient(0.0f, f2, 0.0f, f9, this.dragging ? -265279726 : -535161070, -536081656, Shader.TileMode.CLAMP));
        canvas2.drawRoundRect(this.rf, f11, f11, this.paint);
        this.paint.setShader(null);
        this.paint.setStyle(Paint.Style.STROKE);
        this.paint.setStrokeWidth(this.dragging ? this.d * 1.6f : this.d);
        float f13 = 0.4f;
        this.paint.setColor(anyCombat ? SettingsWidgets.alpha(RED, (sin * 0.4f) + 0.55f) : SettingsWidgets.alpha(-2082512, (this.dragging || this.pressHead) ? 0.95f : 0.55f));
        canvas2.drawRoundRect(this.rf, f11, f11, this.paint);
        this.paint.setStyle(Paint.Style.FILL);
        float f14 = f7 + (this.d * 13.0f);
        float f15 = f2 + (this.headH / 2.0f);
        this.paint.setStyle(Paint.Style.STROKE);
        this.paint.setStrokeWidth(this.d * 1.5f);
        this.paint.setStrokeCap(Paint.Cap.ROUND);
        int i = -892840;
        this.paint.setColor(-892840);
        int i2 = 0;
        int i3 = 0;
        while (i3 < 3) {
            float f16 = this.d;
            float f17 = (f15 - (f16 * 4.0f)) + (i3 * 3.2f * f16);
            float f18 = f14;
            canvas2.drawLine(f14 - (f16 * 4.0f), f17, f18, f17 + (f16 * 2.6f), this.paint);
            f14 = f18;
            float f19 = this.d;
            canvas2 = canvas;
            canvas2.drawLine(f14, f17 + (2.6f * f19), (f19 * 4.0f) + f14, f17, this.paint);
            i3++;
            i = -892840;
            f13 = f13;
        }
        float f20 = f13;
        this.paint.setStyle(Paint.Style.FILL);
        float descent = f15 - ((this.head.descent() + this.head.ascent()) / 2.0f);
        float f21 = f7 + (this.d * 24.0f);
        this.head.setColor(i);
        canvas2.drawText("ОТРЯД", f21, descent, this.head);
        float measureText = f21 + this.head.measureText("ОТРЯД") + (this.d * 4.0f);
        Iterator<Merc> it = this.mercs.values().iterator();
        while (it.hasNext()) {
            if (!it.next().dead) {
                i2++;
            }
        }
        this.tag.setColor(-1252408);
        canvas2.drawText(String.valueOf(i2), measureText, descent, this.tag);
        float measureText2 = measureText + this.tag.measureText(String.valueOf(i2)) + (this.d * 8.0f);
        if (anyCombat) {
            f4 = 0.8f;
            f5 = 3.0f;
            this.paint.setColor(SettingsWidgets.alpha(RED, (sin * f20) + 0.6f));
            float f22 = this.d;
            float f23 = (f22 * 3.0f) + measureText2;
            float f24 = f22 * ((sin * 0.8f) + 2.4f);
            f3 = 3.2f;
            canvas2.drawCircle(f23, f15, f24, this.paint);
            this.tag.setColor(RED);
            canvas2.drawText("БОЙ", (this.d * 9.0f) + measureText2, descent, this.tag);
            measureText2 += this.tag.measureText("БОЙ") + (this.d * 16.0f);
        } else {
            f3 = 3.2f;
            f4 = 0.8f;
            f5 = 3.0f;
        }
        if (this.collapsed) {
            for (Merc merc : this.mercs.values()) {
                float f25 = (this.d * 4.0f) + measureText2;
                this.paint.setColor(merc.dead ? -10857910 : hpColor(merc.shown));
                canvas2.drawCircle(f25, f15, this.d * 3.6f, this.paint);
                if (j - merc.hitAt < 600) {
                    f6 = f12;
                    this.paint.setColor(SettingsWidgets.alpha(-1, (1.0f - ((j - merc.hitAt) / 600.0f)) * f4));
                    canvas2.drawCircle(f25, f15, this.d * 3.6f, this.paint);
                } else {
                    f6 = f12;
                }
                measureText2 += this.d * 11.0f;
                f12 = f6;
            }
        }
        float f26 = f12;
        if (chatShown()) {
            float f27 = this.d;
            float f28 = f8 - (33.0f * f27);
            this.chatRect.set(f28 - (f27 * 12.0f), f2 - this.pad, (12.0f * f27) + f28, (f27 * 4.0f) + f26);
            RectF rectF2 = this.rf;
            float f29 = this.d;
            rectF2.set(f28 - (f29 * 7.0f), f15 - (5.0f * f29), (f29 * 7.0f) + f28, (f29 * 3.5f) + f15);
            this.paint.setStyle(Paint.Style.STROKE);
            this.paint.setStrokeWidth(this.d * 1.4f);
            this.paint.setColor(this.pressChat ? -892840 : SettingsWidgets.alpha(-1252408, 0.85f));
            RectF rectF3 = this.rf;
            float f30 = this.d;
            canvas2.drawRoundRect(rectF3, f30 * f5, f30 * f5, this.paint);
            this.path.reset();
            Path path = this.path;
            float f31 = this.d;
            path.moveTo(f28 - (f31 * f5), (f31 * 3.5f) + f15);
            Path path2 = this.path;
            float f32 = this.d;
            path2.lineTo(f28 - (4.5f * f32), (f32 * 6.5f) + f15);
            this.path.lineTo(f28, (this.d * 3.5f) + f15);
            canvas2.drawPath(this.path, this.paint);
            this.paint.setStyle(Paint.Style.FILL);
            for (int i4 = -1; i4 <= 1; i4++) {
                float f33 = this.d;
                canvas2.drawCircle((i4 * f3 * f33) + f28, f15 - (f33 * f4), f33 * 0.9f, this.paint);
            }
            if (this.chatUnread > 0) {
                this.paint.setColor(-892840);
                float f34 = this.d;
                canvas2.drawCircle(f28 + (7.0f * f34), f15 - (5.0f * f34), f34 * f5, this.paint);
            }
        } else {
            this.chatRect.setEmpty();
        }
        float f35 = f8 - (this.d * 11.0f);
        this.path.reset();
        if (this.collapsed) {
            Path path3 = this.path;
            float f36 = this.d;
            path3.moveTo(f35 - (f36 * f5), f15 - (f36 * 1.5f));
            Path path4 = this.path;
            float f37 = this.d;
            path4.lineTo((f37 * f5) + f35, f15 - (f37 * 1.5f));
            this.path.lineTo(f35, f15 + (this.d * 2.5f));
        } else {
            Path path5 = this.path;
            float f38 = this.d;
            path5.moveTo(f35 - (f38 * f5), (f38 * 2.0f) + f15);
            Path path6 = this.path;
            float f39 = this.d;
            path6.lineTo((f39 * f5) + f35, (f39 * 2.0f) + f15);
            this.path.lineTo(f35, f15 - (this.d * 2.0f));
        }
        this.path.close();
        this.paint.setColor(SettingsWidgets.alpha(-1252408, 0.75f));
        canvas2.drawPath(this.path, this.paint);
    }

    /* JADX WARN: Removed duplicated region for block: B:115:0x06a3  */
    /* JADX WARN: Removed duplicated region for block: B:118:0x06bc  */
    /* JADX WARN: Removed duplicated region for block: B:121:0x06cc  */
    /* JADX WARN: Removed duplicated region for block: B:128:0x06fc  */
    /* JADX WARN: Removed duplicated region for block: B:135:0x0751  */
    /* JADX WARN: Removed duplicated region for block: B:138:0x07cd  */
    /* JADX WARN: Removed duplicated region for block: B:145:0x0824  */
    /* JADX WARN: Removed duplicated region for block: B:149:0x0828  */
    /* JADX WARN: Removed duplicated region for block: B:154:0x075e  */
    /* JADX WARN: Removed duplicated region for block: B:173:0x06bf  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private void drawCard(android.graphics.Canvas r49, ru.stalker.cop.SquadHud.Merc r50, float r51, float r52, long r53) {
        /*
            Method dump skipped, instructions count: 2138
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.cop.SquadHud.drawCard(android.graphics.Canvas, ru.stalker.cop.SquadHud$Merc, float, float, long):void");
    }

    private void command(int i) {
        GameActivity.mercCommand(i);
        this.mode = i;
        this.sentCmd = i;
        this.sentAt = SystemClock.uptimeMillis();
        performHapticFeedback(1);
        invalidate();
    }

    /* JADX WARN: Removed duplicated region for block: B:17:0x0085  */
    /* JADX WARN: Removed duplicated region for block: B:20:0x00ac  */
    /* JADX WARN: Removed duplicated region for block: B:26:0x0113  */
    /* JADX WARN: Removed duplicated region for block: B:29:0x0137  */
    /* JADX WARN: Removed duplicated region for block: B:39:0x0184  */
    /* JADX WARN: Removed duplicated region for block: B:42:0x01a7  */
    /* JADX WARN: Removed duplicated region for block: B:45:0x01ba  */
    /* JADX WARN: Removed duplicated region for block: B:50:0x01cc  */
    /* JADX WARN: Removed duplicated region for block: B:53:0x01d2 A[SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:54:0x01c9  */
    /* JADX WARN: Removed duplicated region for block: B:55:0x01aa  */
    /* JADX WARN: Removed duplicated region for block: B:56:0x0186  */
    /* JADX WARN: Removed duplicated region for block: B:57:0x0141  */
    /* JADX WARN: Removed duplicated region for block: B:62:0x00da  */
    /* JADX WARN: Removed duplicated region for block: B:67:0x0096  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private void drawBar(android.graphics.Canvas r31, float r32, float r33, float r34, long r35) {
        /*
            Method dump skipped, instructions count: 505
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.cop.SquadHud.drawBar(android.graphics.Canvas, float, float, float, long):void");
    }

    private void icon(Canvas canvas, int i, float f, float f2, float f3, int i2) {
        float f4 = f3 / 2.0f;
        this.paint.setColor(i2);
        this.paint.setStrokeWidth(this.d * 1.5f);
        this.paint.setStrokeCap(Paint.Cap.ROUND);
        this.paint.setStrokeJoin(Paint.Join.ROUND);
        this.path.reset();
        if (i != 0) {
            if (i == 1) {
                this.paint.setStyle(Paint.Style.STROKE);
                for (int i3 = 0; i3 < 8; i3++) {
                    double d = ((i3 * 3.141592653589793d) / 4.0d) + 0.39269908169872414d;
                    float cos = (((float) Math.cos(d)) * f4) + f;
                    float sin = (((float) Math.sin(d)) * f4) + f2;
                    if (i3 == 0) {
                        this.path.moveTo(cos, sin);
                    } else {
                        this.path.lineTo(cos, sin);
                    }
                }
                this.path.close();
                canvas.drawPath(this.path, this.paint);
                float f5 = f4 * 0.45f;
                canvas.drawLine(f - f5, f2, f + f5, f2, this.paint);
            } else if (i == 2) {
                this.paint.setStyle(Paint.Style.STROKE);
                for (int i4 = 0; i4 < 4; i4++) {
                    canvas.save();
                    canvas.rotate(i4 * 90, f, f2);
                    float f6 = f2 - (0.25f * f4);
                    canvas.drawLine(f, f2 - f4, f, f6, this.paint);
                    float f7 = f4 * 0.3f;
                    float f8 = f2 - (0.55f * f4);
                    canvas.drawLine(f - f7, f8, f, f6, this.paint);
                    canvas.drawLine(f + f7, f8, f, f6, this.paint);
                    canvas.restore();
                }
            } else {
                this.paint.setStyle(Paint.Style.STROKE);
                canvas.drawCircle(f, f2, 0.68f * f4, this.paint);
                float f9 = f4 * 0.35f;
                canvas.drawLine(f, f2 - f4, f, f2 - f9, this.paint);
                canvas.drawLine(f, f2 + f9, f, f2 + f4, this.paint);
                canvas.drawLine(f - f4, f2, f - f9, f2, this.paint);
                canvas.drawLine(f + f9, f2, f + f4, f2, this.paint);
                this.paint.setStyle(Paint.Style.FILL);
                canvas.drawCircle(f, f2, this.d * 1.4f, this.paint);
            }
        } else {
            this.paint.setStyle(Paint.Style.STROKE);
            float f10 = 0.8f * f4;
            float f11 = f - f10;
            float f12 = (0.1f * f4) + f2;
            this.path.moveTo(f11, f12);
            this.path.lineTo(f, f2 - (0.7f * f4));
            float f13 = f10 + f;
            this.path.lineTo(f13, f12);
            float f14 = f2 + (f4 * 0.9f);
            this.path.moveTo(f11, f14);
            this.path.lineTo(f, f12);
            this.path.lineTo(f13, f14);
            canvas.drawPath(this.path, this.paint);
        }
        this.paint.setStyle(Paint.Style.FILL);
        this.paint.setStrokeCap(Paint.Cap.BUTT);
    }

    private Bitmap playerFace(Merc merc) {
        Integer num = GameActivity.coopPortraits.get(merc.name);
        int intValue = num == null ? 1 : num.intValue();
        int i = (intValue * 2) + (merc.dead ? 1 : 0);
        Bitmap bitmap = this.playerFaces.get(Integer.valueOf(i));
        if (bitmap != null) {
            return bitmap;
        }
        try {
            Bitmap avatar = SocialArt.avatar(getContext(), intValue);
            if (avatar == null) {
                return null;
            }
            int round = Math.round(this.d * 34.0f);
            Bitmap createBitmap = Bitmap.createBitmap(round, round, Bitmap.Config.ARGB_8888);
            Paint paint = new Paint(3);
            BitmapShader bitmapShader = new BitmapShader(avatar, Shader.TileMode.CLAMP, Shader.TileMode.CLAMP);
            Matrix matrix = new Matrix();
            float f = round;
            float min = f / Math.min(avatar.getWidth(), avatar.getHeight());
            matrix.setScale(min, min);
            bitmapShader.setLocalMatrix(matrix);
            paint.setShader(bitmapShader);
            if (merc.dead) {
                ColorMatrix colorMatrix = new ColorMatrix();
                colorMatrix.setSaturation(0.0f);
                paint.setColorFilter(new ColorMatrixColorFilter(colorMatrix));
                paint.setAlpha(150);
            }
            float f2 = f / 2.0f;
            new Canvas(createBitmap).drawCircle(f2, f2, f2, paint);
            this.playerFaces.put(Integer.valueOf(i), createBitmap);
            return createBitmap;
        } catch (Throwable unused) {
            return null;
        }
    }

    private void loadFaces(Context context) {
        int round = Math.round(this.d * 34.0f);
        BitmapFactory.Options options = new BitmapFactory.Options();
        int i = 2;
        options.inSampleSize = 2;
        ColorMatrix colorMatrix = new ColorMatrix();
        colorMatrix.setSaturation(0.0f);
        int i2 = 3;
        Paint paint = new Paint(3);
        paint.setColorFilter(new ColorMatrixColorFilter(colorMatrix));
        paint.setAlpha(150);
        int i3 = 0;
        while (i3 < 4) {
            try {
                Bitmap decodeResource = BitmapFactory.decodeResource(context.getResources(), FACE_RES[i3], options);
                if (decodeResource != null) {
                    int round2 = Math.round(decodeResource.getWidth() * 0.44f);
                    int width = (decodeResource.getWidth() - round2) / i;
                    int round3 = Math.round(decodeResource.getHeight() * 0.06f);
                    Bitmap createBitmap = Bitmap.createBitmap(decodeResource, width, round3, round2, Math.min(round2, decodeResource.getHeight() - round3));
                    Bitmap createBitmap2 = Bitmap.createBitmap(round, round, Bitmap.Config.ARGB_8888);
                    Canvas canvas = new Canvas(createBitmap2);
                    Paint paint2 = new Paint(i2);
                    BitmapShader bitmapShader = new BitmapShader(createBitmap, Shader.TileMode.CLAMP, Shader.TileMode.CLAMP);
                    Matrix matrix = new Matrix();
                    float f = round;
                    matrix.setScale(f / createBitmap.getWidth(), f / createBitmap.getWidth());
                    bitmapShader.setLocalMatrix(matrix);
                    paint2.setShader(bitmapShader);
                    float f2 = f / 2.0f;
                    canvas.drawCircle(f2, f2, f2, paint2);
                    this.faces[i3] = createBitmap2;
                    Bitmap createBitmap3 = Bitmap.createBitmap(round, round, Bitmap.Config.ARGB_8888);
                    new Canvas(createBitmap3).drawBitmap(createBitmap2, 0.0f, 0.0f, paint);
                    this.greyFaces[i3] = createBitmap3;
                    if (createBitmap != decodeResource) {
                        createBitmap.recycle();
                    }
                    decodeResource.recycle();
                }
            } catch (Throwable unused) {
            }
            i3++;
            i = 2;
            i2 = 3;
        }
    }
}
