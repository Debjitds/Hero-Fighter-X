.class public Lcom/chartboost/sdk/impl/bg;
.super Landroid/widget/FrameLayout;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chartboost/sdk/impl/bg$a;
    }
.end annotation


# instance fields
.field private a:Landroid/view/View;

.field private b:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    invoke-direct {p0}, Lcom/chartboost/sdk/impl/bg;->d()V

    return-void
.end method

.method public static a(Landroid/app/Activity;)Z
    .locals 1

    invoke-static {}, Lcom/chartboost/sdk/impl/bg;->c()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/chartboost/sdk/Chartboost;->getImpressionsUseActivities()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/View;->isHardwareAccelerated()Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public static c()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method private d()V
    .locals 3

    invoke-static {}, Lcom/chartboost/sdk/impl/bg;->c()Z

    move-result v0

    iput-boolean v0, p0, Lcom/chartboost/sdk/impl/bg;->b:Z

    invoke-static {}, Lcom/chartboost/sdk/Chartboost;->getImpressionsUseActivities()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/bg;->getContext()Landroid/content/Context;

    move-result-object v0

    instance-of v0, v0, Landroid/app/Activity;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/bg;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/bg;->a(Landroid/app/Activity;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/chartboost/sdk/impl/bg;->b:Z

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Choosing "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/chartboost/sdk/impl/bg;->b:Z

    if-eqz v1, :cond_1

    const-string v1, "texture"

    goto :goto_0

    :cond_1
    const-string v1, "surface"

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " solution for video playback"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "VideoInit"

    invoke-static {v1, v0}, Lcom/chartboost/sdk/Libraries/CBLogging;->e(Ljava/lang/Object;Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/chartboost/sdk/impl/bg;->b:Z

    if-eqz v0, :cond_2

    new-instance v0, Lcom/chartboost/sdk/impl/bf;

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/bg;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/chartboost/sdk/impl/bf;-><init>(Landroid/content/Context;)V

    goto :goto_1

    :cond_2
    new-instance v0, Lcom/chartboost/sdk/impl/be;

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/bg;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/chartboost/sdk/impl/be;-><init>(Landroid/content/Context;)V

    :goto_1
    iput-object v0, p0, Lcom/chartboost/sdk/impl/bg;->a:Landroid/view/View;

    iget-object v0, p0, Lcom/chartboost/sdk/impl/bg;->a:Landroid/view/View;

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, v1}, Lcom/chartboost/sdk/impl/bg;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-boolean v0, p0, Lcom/chartboost/sdk/impl/bg;->b:Z

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/chartboost/sdk/impl/bg;->a:Landroid/view/View;

    check-cast v0, Landroid/view/SurfaceView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/view/SurfaceView;->setZOrderMediaOverlay(Z)V

    :cond_3
    return-void
.end method


# virtual methods
.method public a()Z
    .locals 1

    iget-boolean v0, p0, Lcom/chartboost/sdk/impl/bg;->b:Z

    return v0
.end method

.method public b()Lcom/chartboost/sdk/impl/bg$a;
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/bg;->a:Landroid/view/View;

    check-cast v0, Lcom/chartboost/sdk/impl/bg$a;

    return-object v0
.end method

.method public onSizeChanged(IIII)V
    .locals 0

    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/FrameLayout;->onSizeChanged(IIII)V

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/bg;->b()Lcom/chartboost/sdk/impl/bg$a;

    move-result-object p3

    invoke-interface {p3, p1, p2}, Lcom/chartboost/sdk/impl/bg$a;->a(II)V

    return-void
.end method
