.class final Lru/stalker/hub/Markup;
.super Ljava/lang/Object;
.source "Markup.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/hub/Markup$Rule;,
        Lru/stalker/hub/Markup$Link;
    }
.end annotation


# static fields
.field private static final COLORS:[[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 9

    .line 33
    const-string v0, "\u043a\u0440\u0430\u0441\u043d\u044b\u0439"

    const-string v1, "#E5533D"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v2

    const-string v0, "\u044f\u043d\u0442\u0430\u0440\u043d\u044b\u0439"

    const-string v1, "#F2C14E"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v3

    const-string v0, "\u0436\u0451\u043b\u0442\u044b\u0439"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v4

    const-string v0, "\u0437\u0435\u043b\u0451\u043d\u044b\u0439"

    const-string v1, "#9CCB6A"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v5

    const-string v0, "\u0441\u0438\u043d\u0438\u0439"

    const-string v1, "#5AA9E6"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v6

    const-string v0, "\u0431\u0435\u043b\u044b\u0439"

    const-string v1, "#FFFFFF"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v7

    const-string v0, "\u0441\u0435\u0440\u044b\u0439"

    const-string v1, "#9C988C"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v8

    filled-new-array/range {v2 .. v8}, [[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/hub/Markup;->COLORS:[[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static color(Ljava/lang/String;)Ljava/lang/Integer;
    .locals 10

    .line 41
    const-string v0, "#[0-9a-fA-F]{6}"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    const/16 v1, 0x10

    const-wide v2, 0xff000000L

    const/4 v4, 0x1

    if-eqz v0, :cond_0

    invoke-virtual {p0, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v0

    or-long/2addr v0, v2

    long-to-int p0, v0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 42
    :cond_0
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 43
    sget-object v0, Lru/stalker/hub/Markup;->COLORS:[[Ljava/lang/String;

    array-length v5, v0

    const/4 v6, 0x0

    move v7, v6

    :goto_0
    if-ge v7, v5, :cond_2

    aget-object v8, v0, v7

    aget-object v9, v8, v6

    invoke-virtual {v9, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_1

    aget-object p0, v8, v4

    invoke-virtual {p0, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v0

    or-long/2addr v0, v2

    long-to-int p0, v0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :cond_1
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method private static inline(Landroid/text/SpannableStringBuilder;Ljava/lang/String;ILru/stalker/hub/Markup$Link;)V
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 83
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    .line 84
    :goto_0
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v13

    if-ge v4, v13, :cond_11

    .line 85
    invoke-virtual {v1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v13

    const/16 v16, 0x0

    add-int/lit8 v3, v4, 0x1

    .line 86
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v14

    const-string v17, ""

    if-ge v3, v14, :cond_0

    add-int/lit8 v14, v4, 0x2

    invoke-virtual {v1, v4, v14}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v14

    goto :goto_1

    :cond_0
    move-object/from16 v14, v17

    :goto_1
    const/16 v15, 0x5c

    if-ne v13, v15, :cond_1

    .line 87
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v15

    if-ge v3, v15, :cond_1

    .line 88
    invoke-virtual {v1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-virtual {v0, v3}, Landroid/text/SpannableStringBuilder;->append(C)Landroid/text/SpannableStringBuilder;

    :goto_2
    add-int/lit8 v4, v4, 0x2

    goto :goto_0

    .line 92
    :cond_1
    const-string v15, "**"

    invoke-virtual {v14, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_3

    if-eqz v5, :cond_2

    .line 93
    new-instance v3, Landroid/text/style/StyleSpan;

    const/4 v13, 0x1

    invoke-direct {v3, v13}, Landroid/text/style/StyleSpan;-><init>(I)V

    invoke-static {v0, v3, v6}, Lru/stalker/hub/Markup;->span(Landroid/text/SpannableStringBuilder;Ljava/lang/Object;I)V

    goto :goto_3

    :cond_2
    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v6

    :goto_3
    xor-int/lit8 v5, v5, 0x1

    goto :goto_2

    .line 98
    :cond_3
    const-string v15, "__"

    invoke-virtual {v14, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_5

    if-eqz v9, :cond_4

    .line 99
    new-instance v3, Landroid/text/style/UnderlineSpan;

    invoke-direct {v3}, Landroid/text/style/UnderlineSpan;-><init>()V

    invoke-static {v0, v3, v10}, Lru/stalker/hub/Markup;->span(Landroid/text/SpannableStringBuilder;Ljava/lang/Object;I)V

    goto :goto_4

    :cond_4
    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v10

    :goto_4
    xor-int/lit8 v9, v9, 0x1

    goto :goto_2

    .line 104
    :cond_5
    const-string v15, "~~"

    invoke-virtual {v14, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_7

    if-eqz v11, :cond_6

    .line 105
    new-instance v3, Landroid/text/style/StrikethroughSpan;

    invoke-direct {v3}, Landroid/text/style/StrikethroughSpan;-><init>()V

    invoke-static {v0, v3, v12}, Lru/stalker/hub/Markup;->span(Landroid/text/SpannableStringBuilder;Ljava/lang/Object;I)V

    goto :goto_5

    :cond_6
    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v12

    :goto_5
    xor-int/lit8 v11, v11, 0x1

    goto :goto_2

    :cond_7
    const/16 v14, 0x2a

    if-ne v13, v14, :cond_9

    if-eqz v7, :cond_8

    .line 111
    new-instance v4, Landroid/text/style/StyleSpan;

    const/4 v13, 0x2

    invoke-direct {v4, v13}, Landroid/text/style/StyleSpan;-><init>(I)V

    invoke-static {v0, v4, v8}, Lru/stalker/hub/Markup;->span(Landroid/text/SpannableStringBuilder;Ljava/lang/Object;I)V

    goto :goto_6

    :cond_8
    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v8

    :goto_6
    xor-int/lit8 v7, v7, 0x1

    move v4, v3

    goto/16 :goto_0

    :cond_9
    const/16 v14, 0x7b

    if-ne v13, v14, :cond_e

    const/16 v14, 0x7d

    .line 117
    invoke-virtual {v1, v14, v4}, Ljava/lang/String;->indexOf(II)I

    move-result v14

    if-le v14, v4, :cond_a

    .line 118
    invoke-virtual {v1, v3, v14}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v17

    :cond_a
    move-object/from16 v15, v17

    move/from16 v17, v3

    .line 119
    const-string v3, "/"

    invoke-virtual {v15, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_c

    .line 120
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_b

    .line 121
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    const/16 v18, 0x1

    add-int/lit8 v3, v3, -0x1

    invoke-interface {v2, v3}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [I

    .line 122
    new-instance v4, Landroid/text/style/ForegroundColorSpan;

    aget v13, v3, v16

    invoke-direct {v4, v13}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    aget v3, v3, v18

    invoke-static {v0, v4, v3}, Lru/stalker/hub/Markup;->span(Landroid/text/SpannableStringBuilder;Ljava/lang/Object;I)V

    :cond_b
    :goto_7
    add-int/lit8 v4, v14, 0x1

    goto/16 :goto_0

    .line 127
    :cond_c
    invoke-virtual {v15}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_d

    const/4 v3, 0x0

    goto :goto_8

    :cond_d
    invoke-static {v15}, Lru/stalker/hub/Markup;->color(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v3

    :goto_8
    if-eqz v3, :cond_f

    .line 129
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v4

    filled-new-array {v3, v4}, [I

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_7

    :cond_e
    move/from16 v17, v3

    :cond_f
    const/16 v3, 0x5b

    if-ne v13, v3, :cond_10

    .line 135
    const-string v3, "^\\[([^\\]\\n]+)\\]\\(([^)\\s]+)\\)"

    invoke-static {v3}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v3

    invoke-virtual {v1, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v3, v14}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v3

    .line 136
    invoke-virtual {v3}, Ljava/util/regex/Matcher;->find()Z

    move-result v14

    if-eqz v14, :cond_10

    .line 137
    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v13

    const/4 v14, 0x1

    .line 138
    invoke-virtual {v3, v14}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v0, v14}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    const/4 v14, 0x2

    .line 139
    invoke-virtual {v3, v14}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v14

    .line 140
    new-instance v15, Lru/stalker/hub/Markup$1;

    move/from16 v1, p2

    move-object/from16 v19, v2

    move-object/from16 v2, p3

    invoke-direct {v15, v2, v14, v1}, Lru/stalker/hub/Markup$1;-><init>(Lru/stalker/hub/Markup$Link;Ljava/lang/String;I)V

    .line 146
    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v14

    const/16 v1, 0x21

    .line 140
    invoke-virtual {v0, v15, v13, v14, v1}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 147
    invoke-virtual {v3}, Ljava/util/regex/Matcher;->end()I

    move-result v1

    add-int/2addr v4, v1

    move-object/from16 v1, p1

    goto :goto_9

    :cond_10
    move-object/from16 v19, v2

    move-object/from16 v2, p3

    .line 151
    invoke-virtual {v0, v13}, Landroid/text/SpannableStringBuilder;->append(C)Landroid/text/SpannableStringBuilder;

    move-object/from16 v1, p1

    move/from16 v4, v17

    :goto_9
    move-object/from16 v2, v19

    goto/16 :goto_0

    :cond_11
    move-object/from16 v19, v2

    const/16 v16, 0x0

    if-eqz v5, :cond_12

    .line 155
    new-instance v1, Landroid/text/style/StyleSpan;

    const/4 v13, 0x1

    invoke-direct {v1, v13}, Landroid/text/style/StyleSpan;-><init>(I)V

    invoke-static {v0, v1, v6}, Lru/stalker/hub/Markup;->span(Landroid/text/SpannableStringBuilder;Ljava/lang/Object;I)V

    :cond_12
    if-eqz v7, :cond_13

    .line 156
    new-instance v1, Landroid/text/style/StyleSpan;

    const/4 v13, 0x2

    invoke-direct {v1, v13}, Landroid/text/style/StyleSpan;-><init>(I)V

    invoke-static {v0, v1, v8}, Lru/stalker/hub/Markup;->span(Landroid/text/SpannableStringBuilder;Ljava/lang/Object;I)V

    :cond_13
    if-eqz v9, :cond_14

    .line 157
    new-instance v1, Landroid/text/style/UnderlineSpan;

    invoke-direct {v1}, Landroid/text/style/UnderlineSpan;-><init>()V

    invoke-static {v0, v1, v10}, Lru/stalker/hub/Markup;->span(Landroid/text/SpannableStringBuilder;Ljava/lang/Object;I)V

    :cond_14
    if-eqz v11, :cond_15

    .line 158
    new-instance v1, Landroid/text/style/StrikethroughSpan;

    invoke-direct {v1}, Landroid/text/style/StrikethroughSpan;-><init>()V

    invoke-static {v0, v1, v12}, Lru/stalker/hub/Markup;->span(Landroid/text/SpannableStringBuilder;Ljava/lang/Object;I)V

    .line 159
    :cond_15
    invoke-interface/range {v19 .. v19}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_16

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [I

    new-instance v3, Landroid/text/style/ForegroundColorSpan;

    aget v4, v2, v16

    invoke-direct {v3, v4}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    const/16 v18, 0x1

    aget v2, v2, v18

    invoke-static {v0, v3, v2}, Lru/stalker/hub/Markup;->span(Landroid/text/SpannableStringBuilder;Ljava/lang/Object;I)V

    goto :goto_a

    :cond_16
    return-void
.end method

.method static render(Ljava/lang/String;IFLru/stalker/hub/Markup$Link;)Ljava/lang/CharSequence;
    .locals 11

    .line 48
    new-instance v0, Landroid/text/SpannableStringBuilder;

    invoke-direct {v0}, Landroid/text/SpannableStringBuilder;-><init>()V

    .line 49
    const-string v1, "\r\n"

    const-string v2, "\n"

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const/4 v1, -0x1

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    .line 50
    :goto_0
    array-length v3, p0

    if-ge v1, v3, :cond_6

    .line 51
    aget-object v3, p0, v1

    const-string v4, "\\s+$"

    const-string v5, ""

    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 52
    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v4

    .line 53
    const-string v6, "\\s*-{3,}\\s*"

    invoke-virtual {v3, v6}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v6

    const-string v7, " "

    const/4 v8, 0x1

    const/16 v9, 0x21

    if-eqz v6, :cond_0

    .line 54
    invoke-virtual {v0, v7}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 55
    new-instance v3, Lru/stalker/hub/Markup$Rule;

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-static {v8, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    const v6, 0x55ffffff    # 3.518437E13f

    invoke-direct {v3, v6, v5}, Lru/stalker/hub/Markup$Rule;-><init>(II)V

    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v5

    invoke-virtual {v0, v3, v4, v5, v9}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    goto/16 :goto_1

    .line 56
    :cond_0
    const-string v6, "\\s*##\\s+.*"

    invoke-virtual {v3, v6}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v6

    const v10, -0xc183a

    if-eqz v6, :cond_1

    .line 57
    const-string v6, "\\s*##\\s+"

    invoke-virtual {v3, v6, v5}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3, p1, p3}, Lru/stalker/hub/Markup;->inline(Landroid/text/SpannableStringBuilder;Ljava/lang/String;ILru/stalker/hub/Markup$Link;)V

    .line 58
    new-instance v3, Landroid/text/style/RelativeSizeSpan;

    const v5, 0x3f91eb85    # 1.14f

    invoke-direct {v3, v5}, Landroid/text/style/RelativeSizeSpan;-><init>(F)V

    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v5

    invoke-virtual {v0, v3, v4, v5, v9}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 59
    new-instance v3, Landroid/text/style/StyleSpan;

    invoke-direct {v3, v8}, Landroid/text/style/StyleSpan;-><init>(I)V

    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v5

    invoke-virtual {v0, v3, v4, v5, v9}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 60
    new-instance v3, Landroid/text/style/ForegroundColorSpan;

    invoke-direct {v3, v10}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v5

    invoke-virtual {v0, v3, v4, v5, v9}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    goto/16 :goto_1

    .line 61
    :cond_1
    const-string v6, "\\s*#\\s+.*"

    invoke-virtual {v3, v6}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 62
    const-string v6, "\\s*#\\s+"

    invoke-virtual {v3, v6, v5}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3, p1, p3}, Lru/stalker/hub/Markup;->inline(Landroid/text/SpannableStringBuilder;Ljava/lang/String;ILru/stalker/hub/Markup$Link;)V

    .line 63
    new-instance v3, Landroid/text/style/RelativeSizeSpan;

    const v5, 0x3fab851f    # 1.34f

    invoke-direct {v3, v5}, Landroid/text/style/RelativeSizeSpan;-><init>(F)V

    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v5

    invoke-virtual {v0, v3, v4, v5, v9}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 64
    new-instance v3, Landroid/text/style/StyleSpan;

    invoke-direct {v3, v8}, Landroid/text/style/StyleSpan;-><init>(I)V

    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v5

    invoke-virtual {v0, v3, v4, v5, v9}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 65
    new-instance v3, Landroid/text/style/ForegroundColorSpan;

    invoke-direct {v3, v10}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v5

    invoke-virtual {v0, v3, v4, v5, v9}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    goto :goto_1

    .line 66
    :cond_2
    const-string v6, "\\s*[-\u2022]\\s+.*"

    invoke-virtual {v3, v6}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_4

    .line 67
    const-string v6, "\\s*[-\u2022]\\s+"

    invoke-virtual {v3, v6, v5}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3, p1, p3}, Lru/stalker/hub/Markup;->inline(Landroid/text/SpannableStringBuilder;Ljava/lang/String;ILru/stalker/hub/Markup$Link;)V

    .line 68
    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v3

    if-ne v3, v4, :cond_3

    invoke-virtual {v0, v7}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 69
    :cond_3
    new-instance v3, Landroid/text/style/BulletSpan;

    const/high16 v5, 0x41000000    # 8.0f

    mul-float/2addr v5, p2

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-direct {v3, v5, p1}, Landroid/text/style/BulletSpan;-><init>(II)V

    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v5

    invoke-virtual {v0, v3, v4, v5, v9}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 70
    new-instance v3, Landroid/text/style/LeadingMarginSpan$Standard;

    const/high16 v5, 0x40800000    # 4.0f

    mul-float/2addr v5, p2

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-direct {v3, v5}, Landroid/text/style/LeadingMarginSpan$Standard;-><init>(I)V

    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v5

    invoke-virtual {v0, v3, v4, v5, v9}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    goto :goto_1

    .line 72
    :cond_4
    invoke-static {v0, v3, p1, p3}, Lru/stalker/hub/Markup;->inline(Landroid/text/SpannableStringBuilder;Ljava/lang/String;ILru/stalker/hub/Markup$Link;)V

    .line 74
    :goto_1
    array-length v3, p0

    sub-int/2addr v3, v8

    if-ge v1, v3, :cond_5

    invoke-virtual {v0, v2}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    :cond_5
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    :cond_6
    return-object v0
.end method

.method private static span(Landroid/text/SpannableStringBuilder;Ljava/lang/Object;I)V
    .locals 2

    .line 163
    invoke-virtual {p0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v0

    if-ge p2, v0, :cond_0

    invoke-virtual {p0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v0

    const/16 v1, 0x21

    invoke-virtual {p0, p1, p2, v0, v1}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    :cond_0
    return-void
.end method
