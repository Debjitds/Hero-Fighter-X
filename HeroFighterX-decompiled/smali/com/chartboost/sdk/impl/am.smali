.class public abstract Lcom/chartboost/sdk/impl/am;
.super Landroid/widget/RelativeLayout;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chartboost/sdk/impl/am$a;
    }
.end annotation


# static fields
.field private static final b:Ljava/lang/String; = "am"


# instance fields
.field protected a:Lcom/chartboost/sdk/impl/ai;

.field private c:Lcom/chartboost/sdk/impl/an;

.field private d:Lcom/chartboost/sdk/impl/am$a;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/chartboost/sdk/impl/ai;)V
    .locals 0

    invoke-direct {p0, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/chartboost/sdk/impl/am;->a:Lcom/chartboost/sdk/impl/ai;

    sget-object p2, Lcom/chartboost/sdk/impl/am$a;->b:Lcom/chartboost/sdk/impl/am$a;

    iput-object p2, p0, Lcom/chartboost/sdk/impl/am;->d:Lcom/chartboost/sdk/impl/am$a;

    invoke-direct {p0, p1}, Lcom/chartboost/sdk/impl/am;->a(Landroid/content/Context;)V

    return-void
.end method

.method private a(Landroid/content/Context;)V
    .locals 2

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/am;->getContext()Landroid/content/Context;

    move-result-object p1

    const/16 v0, 0x11

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/impl/am;->setGravity(I)V

    new-instance v0, Lcom/chartboost/sdk/impl/an;

    invoke-direct {v0, p1}, Lcom/chartboost/sdk/impl/an;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/am;->c:Lcom/chartboost/sdk/impl/an;

    const/4 p1, -0x1

    invoke-virtual {v0, p1}, Lcom/chartboost/sdk/impl/an;->a(I)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/am;->c:Lcom/chartboost/sdk/impl/an;

    const v1, -0x33000001    # -1.3421772E8f

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/an;->setBackgroundColor(I)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/am;->c:Lcom/chartboost/sdk/impl/an;

    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v1, p1, p1}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, v1}, Lcom/chartboost/sdk/impl/am;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/am;->a()Landroid/view/View;

    move-result-object v0

    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v1, p1, p1}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, v1}, Lcom/chartboost/sdk/impl/am;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private a(ZJ)V
    .locals 6

    iget-object v0, p0, Lcom/chartboost/sdk/impl/am;->a:Lcom/chartboost/sdk/impl/ai;

    iput-boolean p1, v0, Lcom/chartboost/sdk/impl/ai;->z:Z

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/am;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    if-nez p1, :cond_2

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/am;->getVisibility()I

    move-result v0

    const/16 v1, 0x8

    if-ne v0, v1, :cond_2

    :cond_1
    return-void

    :cond_2
    new-instance v0, Lcom/chartboost/sdk/impl/am$1;

    invoke-direct {v0, p0, p1}, Lcom/chartboost/sdk/impl/am$1;-><init>(Lcom/chartboost/sdk/impl/am;Z)V

    if-eqz p1, :cond_3

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lcom/chartboost/sdk/impl/am;->setVisibility(I)V

    :cond_3
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/am;->b()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/am;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/chartboost/sdk/Libraries/CBUtility;->a(FLandroid/content/Context;)F

    move-result v1

    sget-object v2, Lcom/chartboost/sdk/impl/am$2;->a:[I

    iget-object v3, p0, Lcom/chartboost/sdk/impl/am;->d:Lcom/chartboost/sdk/impl/am$a;

    invoke-virtual {v3}, Lcom/chartboost/sdk/impl/am$a;->ordinal()I

    move-result v3

    aget v2, v2, v3

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eq v2, v3, :cond_d

    const/4 v5, 0x2

    if-eq v2, v5, :cond_a

    const/4 v5, 0x3

    if-eq v2, v5, :cond_7

    const/4 v5, 0x4

    if-eq v2, v5, :cond_4

    const/4 v1, 0x0

    goto :goto_7

    :cond_4
    if-eqz p1, :cond_5

    move v2, v1

    goto :goto_0

    :cond_5
    const/4 v2, 0x0

    :goto_0
    if-eqz p1, :cond_6

    const/4 v1, 0x0

    :cond_6
    new-instance v5, Landroid/view/animation/TranslateAnimation;

    invoke-direct {v5, v2, v1, v4, v4}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    goto :goto_4

    :cond_7
    if-eqz p1, :cond_8

    neg-float v2, v1

    goto :goto_1

    :cond_8
    const/4 v2, 0x0

    :goto_1
    if-eqz p1, :cond_9

    const/4 v1, 0x0

    goto :goto_2

    :cond_9
    neg-float v1, v1

    :goto_2
    new-instance v5, Landroid/view/animation/TranslateAnimation;

    invoke-direct {v5, v2, v1, v4, v4}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    goto :goto_4

    :cond_a
    if-eqz p1, :cond_b

    move v2, v1

    goto :goto_3

    :cond_b
    const/4 v2, 0x0

    :goto_3
    if-eqz p1, :cond_c

    const/4 v1, 0x0

    :cond_c
    new-instance v5, Landroid/view/animation/TranslateAnimation;

    invoke-direct {v5, v4, v4, v2, v1}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    :goto_4
    move-object v1, v5

    goto :goto_7

    :cond_d
    if-eqz p1, :cond_e

    neg-float v2, v1

    goto :goto_5

    :cond_e
    const/4 v2, 0x0

    :goto_5
    if-eqz p1, :cond_f

    const/4 v1, 0x0

    goto :goto_6

    :cond_f
    neg-float v1, v1

    :goto_6
    new-instance v5, Landroid/view/animation/TranslateAnimation;

    invoke-direct {v5, v4, v4, v2, v1}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    goto :goto_4

    :goto_7
    invoke-virtual {v1, p2, p3}, Landroid/view/animation/Animation;->setDuration(J)V

    xor-int/2addr p1, v3

    invoke-virtual {v1, p1}, Landroid/view/animation/Animation;->setFillAfter(Z)V

    invoke-virtual {p0, v1}, Lcom/chartboost/sdk/impl/am;->startAnimation(Landroid/view/animation/Animation;)V

    iget-object p1, p0, Lcom/chartboost/sdk/impl/am;->a:Lcom/chartboost/sdk/impl/ai;

    iget-object p1, p1, Lcom/chartboost/sdk/impl/ai;->h:Ljava/util/Map;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p1, Lcom/chartboost/sdk/f;->a:Landroid/os/Handler;

    invoke-virtual {p1, v0, p2, p3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method


# virtual methods
.method protected abstract a()Landroid/view/View;
.end method

.method public a(Lcom/chartboost/sdk/impl/am$a;)V
    .locals 5

    if-nez p1, :cond_0

    sget-object p1, Lcom/chartboost/sdk/impl/am;->b:Ljava/lang/String;

    const-string v0, "Side object cannot be null"

    invoke-static {p1, v0}, Lcom/chartboost/sdk/Libraries/CBLogging;->b(Ljava/lang/Object;Ljava/lang/String;)V

    return-void

    :cond_0
    iput-object p1, p0, Lcom/chartboost/sdk/impl/am;->d:Lcom/chartboost/sdk/impl/am$a;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/chartboost/sdk/impl/am;->setClickable(Z)V

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/am;->b()I

    move-result p1

    sget-object v0, Lcom/chartboost/sdk/impl/am$2;->a:[I

    iget-object v1, p0, Lcom/chartboost/sdk/impl/am;->d:Lcom/chartboost/sdk/impl/am$a;

    invoke-virtual {v1}, Lcom/chartboost/sdk/impl/am$a;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    const/4 v2, -0x1

    if-eq v0, v1, :cond_4

    const/4 v1, 0x4

    const/4 v3, 0x2

    if-eq v0, v3, :cond_3

    const/4 v4, 0x3

    if-eq v0, v4, :cond_2

    if-eq v0, v1, :cond_1

    const/4 p1, 0x0

    goto :goto_3

    :cond_1
    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/am;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/chartboost/sdk/Libraries/CBUtility;->a(ILandroid/content/Context;)I

    move-result p1

    invoke-direct {v0, p1, v2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 p1, 0xb

    invoke-virtual {v0, p1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    iget-object p1, p0, Lcom/chartboost/sdk/impl/am;->c:Lcom/chartboost/sdk/impl/an;

    invoke-virtual {p1, v3}, Lcom/chartboost/sdk/impl/an;->b(I)V

    goto :goto_2

    :cond_2
    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/am;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/chartboost/sdk/Libraries/CBUtility;->a(ILandroid/content/Context;)I

    move-result p1

    invoke-direct {v0, p1, v2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 p1, 0x9

    invoke-virtual {v0, p1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    iget-object p1, p0, Lcom/chartboost/sdk/impl/am;->c:Lcom/chartboost/sdk/impl/an;

    const/16 v1, 0x8

    goto :goto_1

    :cond_3
    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/am;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {p1, v3}, Lcom/chartboost/sdk/Libraries/CBUtility;->a(ILandroid/content/Context;)I

    move-result p1

    invoke-direct {v0, v2, p1}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 p1, 0xc

    goto :goto_0

    :cond_4
    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/am;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {p1, v3}, Lcom/chartboost/sdk/Libraries/CBUtility;->a(ILandroid/content/Context;)I

    move-result p1

    invoke-direct {v0, v2, p1}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 p1, 0xa

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    iget-object p1, p0, Lcom/chartboost/sdk/impl/am;->c:Lcom/chartboost/sdk/impl/an;

    :goto_1
    invoke-virtual {p1, v1}, Lcom/chartboost/sdk/impl/an;->b(I)V

    :goto_2
    move-object p1, v0

    :goto_3
    invoke-virtual {p0, p1}, Lcom/chartboost/sdk/impl/am;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public a(Z)V
    .locals 2

    const-wide/16 v0, 0xfa

    invoke-direct {p0, p1, v0, v1}, Lcom/chartboost/sdk/impl/am;->a(ZJ)V

    return-void
.end method

.method protected abstract b()I
.end method
