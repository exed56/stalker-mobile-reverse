package ru.stalker.hub;

import android.graphics.Canvas;
import android.graphics.Paint;
import android.text.SpannableStringBuilder;
import android.text.TextPaint;
import android.text.style.BulletSpan;
import android.text.style.ClickableSpan;
import android.text.style.ForegroundColorSpan;
import android.text.style.LeadingMarginSpan;
import android.text.style.LineBackgroundSpan;
import android.text.style.RelativeSizeSpan;
import android.text.style.StrikethroughSpan;
import android.text.style.StyleSpan;
import android.text.style.UnderlineSpan;
import android.view.View;
import java.util.ArrayList;
import java.util.Locale;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/* loaded from: classes.dex */
final class Markup {
    private static final String[][] COLORS = {new String[]{"красный", "#E5533D"}, new String[]{"янтарный", "#F2C14E"}, new String[]{"жёлтый", "#F2C14E"}, new String[]{"зелёный", "#9CCB6A"}, new String[]{"синий", "#5AA9E6"}, new String[]{"белый", "#FFFFFF"}, new String[]{"серый", "#9C988C"}};

    interface Link {
        void open(String str);
    }

    private Markup() {
    }

    static Integer color(String str) {
        if (str.matches("#[0-9a-fA-F]{6}")) {
            return Integer.valueOf((int) (Long.parseLong(str.substring(1), 16) | 4278190080L));
        }
        String lowerCase = str.toLowerCase(Locale.ROOT);
        for (String[] strArr : COLORS) {
            if (strArr[0].equals(lowerCase)) {
                return Integer.valueOf((int) (Long.parseLong(strArr[1].substring(1), 16) | 4278190080L));
            }
        }
        return null;
    }

    static CharSequence render(String str, int i, float f, Link link) {
        SpannableStringBuilder spannableStringBuilder = new SpannableStringBuilder();
        String[] split = str.replace("\r\n", "\n").split("\n", -1);
        for (int i2 = 0; i2 < split.length; i2++) {
            String replaceAll = split[i2].replaceAll("\\s+$", "");
            int length = spannableStringBuilder.length();
            if (replaceAll.matches("\\s*-{3,}\\s*")) {
                spannableStringBuilder.append((CharSequence) " ");
                spannableStringBuilder.setSpan(new Rule(1442840575, Math.max(1, Math.round(f))), length, spannableStringBuilder.length(), 33);
            } else if (replaceAll.matches("\\s*##\\s+.*")) {
                inline(spannableStringBuilder, replaceAll.replaceFirst("\\s*##\\s+", ""), i, link);
                spannableStringBuilder.setSpan(new RelativeSizeSpan(1.14f), length, spannableStringBuilder.length(), 33);
                spannableStringBuilder.setSpan(new StyleSpan(1), length, spannableStringBuilder.length(), 33);
                spannableStringBuilder.setSpan(new ForegroundColorSpan(-792634), length, spannableStringBuilder.length(), 33);
            } else if (replaceAll.matches("\\s*#\\s+.*")) {
                inline(spannableStringBuilder, replaceAll.replaceFirst("\\s*#\\s+", ""), i, link);
                spannableStringBuilder.setSpan(new RelativeSizeSpan(1.34f), length, spannableStringBuilder.length(), 33);
                spannableStringBuilder.setSpan(new StyleSpan(1), length, spannableStringBuilder.length(), 33);
                spannableStringBuilder.setSpan(new ForegroundColorSpan(-792634), length, spannableStringBuilder.length(), 33);
            } else if (replaceAll.matches("\\s*[-•]\\s+.*")) {
                inline(spannableStringBuilder, replaceAll.replaceFirst("\\s*[-•]\\s+", ""), i, link);
                if (spannableStringBuilder.length() == length) {
                    spannableStringBuilder.append((CharSequence) " ");
                }
                spannableStringBuilder.setSpan(new BulletSpan(Math.round(8.0f * f), i), length, spannableStringBuilder.length(), 33);
                spannableStringBuilder.setSpan(new LeadingMarginSpan.Standard(Math.round(4.0f * f)), length, spannableStringBuilder.length(), 33);
            } else {
                inline(spannableStringBuilder, replaceAll, i, link);
            }
            if (i2 < split.length - 1) {
                spannableStringBuilder.append((CharSequence) "\n");
            }
        }
        return spannableStringBuilder;
    }

    private static void inline(SpannableStringBuilder spannableStringBuilder, String str, final int i, final Link link) {
        int i2;
        ArrayList arrayList;
        String str2 = str;
        ArrayList arrayList2 = new ArrayList();
        int i3 = 0;
        boolean z = false;
        int i4 = 0;
        boolean z2 = false;
        int i5 = 0;
        boolean z3 = false;
        int i6 = 0;
        boolean z4 = false;
        int i7 = 0;
        while (i3 < str2.length()) {
            char charAt = str2.charAt(i3);
            int i8 = i3 + 1;
            String substring = i8 < str2.length() ? str2.substring(i3, i3 + 2) : "";
            if (charAt == '\\' && i8 < str2.length()) {
                spannableStringBuilder.append(str2.charAt(i8));
            } else if (substring.equals("**")) {
                if (z) {
                    span(spannableStringBuilder, new StyleSpan(1), i4);
                } else {
                    i4 = spannableStringBuilder.length();
                }
                z = !z;
            } else if (substring.equals("__")) {
                if (z3) {
                    span(spannableStringBuilder, new UnderlineSpan(), i6);
                } else {
                    i6 = spannableStringBuilder.length();
                }
                z3 = !z3;
            } else if (substring.equals("~~")) {
                if (z4) {
                    span(spannableStringBuilder, new StrikethroughSpan(), i7);
                } else {
                    i7 = spannableStringBuilder.length();
                }
                z4 = !z4;
            } else if (charAt == '*') {
                if (z2) {
                    span(spannableStringBuilder, new StyleSpan(2), i5);
                } else {
                    i5 = spannableStringBuilder.length();
                }
                z2 = !z2;
                i3 = i8;
            } else {
                if (charAt == '{') {
                    int indexOf = str2.indexOf(125, i3);
                    String substring2 = indexOf > i3 ? str2.substring(i8, indexOf) : "";
                    i2 = i8;
                    if (substring2.equals("/")) {
                        if (!arrayList2.isEmpty()) {
                            int[] iArr = (int[]) arrayList2.remove(arrayList2.size() - 1);
                            span(spannableStringBuilder, new ForegroundColorSpan(iArr[0]), iArr[1]);
                        }
                    } else {
                        Integer color = substring2.isEmpty() ? null : color(substring2);
                        if (color != null) {
                            arrayList2.add(new int[]{color.intValue(), spannableStringBuilder.length()});
                        }
                    }
                    i3 = indexOf + 1;
                } else {
                    i2 = i8;
                }
                if (charAt == '[') {
                    Matcher matcher = Pattern.compile("^\\[([^\\]\\n]+)\\]\\(([^)\\s]+)\\)").matcher(str2.substring(i3));
                    if (matcher.find()) {
                        int length = spannableStringBuilder.length();
                        spannableStringBuilder.append((CharSequence) matcher.group(1));
                        final String group = matcher.group(2);
                        arrayList = arrayList2;
                        spannableStringBuilder.setSpan(new ClickableSpan() { // from class: ru.stalker.hub.Markup.1
                            @Override // android.text.style.ClickableSpan
                            public void onClick(View view) {
                                Link.this.open(group);
                            }

                            @Override // android.text.style.ClickableSpan, android.text.style.CharacterStyle
                            public void updateDrawState(TextPaint textPaint) {
                                textPaint.setColor(i);
                                textPaint.setUnderlineText(true);
                            }
                        }, length, spannableStringBuilder.length(), 33);
                        i3 += matcher.end();
                        str2 = str;
                        arrayList2 = arrayList;
                    }
                }
                arrayList = arrayList2;
                spannableStringBuilder.append(charAt);
                str2 = str;
                i3 = i2;
                arrayList2 = arrayList;
            }
            i3 += 2;
        }
        ArrayList<int[]> arrayList3 = arrayList2;
        if (z) {
            span(spannableStringBuilder, new StyleSpan(1), i4);
        }
        if (z2) {
            span(spannableStringBuilder, new StyleSpan(2), i5);
        }
        if (z3) {
            span(spannableStringBuilder, new UnderlineSpan(), i6);
        }
        if (z4) {
            span(spannableStringBuilder, new StrikethroughSpan(), i7);
        }
        for (int[] iArr2 : arrayList3) {
            span(spannableStringBuilder, new ForegroundColorSpan(iArr2[0]), iArr2[1]);
        }
    }

    private static void span(SpannableStringBuilder spannableStringBuilder, Object obj, int i) {
        if (i < spannableStringBuilder.length()) {
            spannableStringBuilder.setSpan(obj, i, spannableStringBuilder.length(), 33);
        }
    }

    private static final class Rule implements LineBackgroundSpan {
        private final int color;
        private final int h;

        Rule(int i, int i2) {
            this.color = i;
            this.h = i2;
        }

        @Override // android.text.style.LineBackgroundSpan
        public void drawBackground(Canvas canvas, Paint paint, int i, int i2, int i3, int i4, int i5, CharSequence charSequence, int i6, int i7, int i8) {
            int color = paint.getColor();
            paint.setColor(this.color);
            float f = i;
            float f2 = (i3 + i5) / 2;
            canvas.drawRect(f, f2 - (this.h / 2.0f), i2, f2 + ((r11 + 1) / 2.0f), paint);
            paint.setColor(color);
        }
    }
}
