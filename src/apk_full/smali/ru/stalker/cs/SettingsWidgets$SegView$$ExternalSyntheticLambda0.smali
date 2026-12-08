.class public final synthetic Lru/stalker/cs/SettingsWidgets$SegView$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field public final synthetic f$0:Lru/stalker/cs/SettingsWidgets$SegView;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cs/SettingsWidgets$SegView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cs/SettingsWidgets$SegView$$ExternalSyntheticLambda0;->f$0:Lru/stalker/cs/SettingsWidgets$SegView;

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lru/stalker/cs/SettingsWidgets$SegView$$ExternalSyntheticLambda0;->f$0:Lru/stalker/cs/SettingsWidgets$SegView;

    invoke-virtual {v0, p1}, Lru/stalker/cs/SettingsWidgets$SegView;->lambda$setSelected$0$ru-stalker-cs-SettingsWidgets$SegView(Landroid/animation/ValueAnimator;)V

    return-void
.end method
