.class public abstract Lcom/chartboost/sdk/f$a;
.super Landroid/widget/RelativeLayout;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chartboost/sdk/f;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401
    name = "a"
.end annotation


# instance fields
.field final synthetic a:Lcom/chartboost/sdk/f;

.field private b:Z

.field private c:I

.field private d:I

.field private e:I

.field private f:I

.field private g:Lcom/chartboost/sdk/Libraries/f;


# direct methods
.method public constructor <init>(Lcom/chartboost/sdk/f;Landroid/content/Context;)V
    .locals 1

    iput-object p1, p0, Lcom/chartboost/sdk/f$a;->a:Lcom/chartboost/sdk/f;

    invoke-direct {p0, p2}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    const/4 p2, 0x0

    iput-boolean p2, p0, Lcom/chartboost/sdk/f$a;->b:Z

    const/4 v0, -0x1

    iput v0, p0, Lcom/chartboost/sdk/f$a;->c:I

    iput v0, p0, Lcom/chartboost/sdk/f$a;->d:I

    iput v0, p0, Lcom/chartboost/sdk/f$a;->e:I

    iput v0, p0, Lcom/chartboost/sdk/f$a;->f:I

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chartboost/sdk/f$a;->g:Lcom/chartboost/sdk/Libraries/f;

    invoke-static {p1, p0}, Lcom/chartboost/sdk/f;->a(Lcom/chartboost/sdk/f;Lcom/chartboost/sdk/f$a;)Lcom/chartboost/sdk/f$a;

    invoke-static {p1, p2}, Lcom/chartboost/sdk/f;->a(Lcom/chartboost/sdk/f;Z)Z

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/chartboost/sdk/f$a;->setFocusableInTouchMode(Z)V

    invoke-virtual {p0}, Lcom/chartboost/sdk/f$a;->requestFocus()Z

    return-void
.end method

.method static synthetic a(Lcom/chartboost/sdk/f$a;)Lcom/chartboost/sdk/Libraries/f;
    .locals 0

    iget-object p0, p0, Lcom/chartboost/sdk/f$a;->g:Lcom/chartboost/sdk/Libraries/f;

    return-object p0
.end method

.method private b(II)Z
    .locals 4

    iget-boolean v0, p0, Lcom/chartboost/sdk/f$a;->b:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    invoke-static {}, Lcom/chartboost/sdk/Libraries/CBUtility;->c()Lcom/chartboost/sdk/Libraries/f;

    move-result-object v0

    iget v2, p0, Lcom/chartboost/sdk/f$a;->c:I

    const/4 v3, 0x1

    if-ne v2, p1, :cond_1

    iget v2, p0, Lcom/chartboost/sdk/f$a;->d:I

    if-ne v2, p2, :cond_1

    iget-object v2, p0, Lcom/chartboost/sdk/f$a;->g:Lcom/chartboost/sdk/Libraries/f;

    if-ne v2, v0, :cond_1

    return v3

    :cond_1
    iput-boolean v3, p0, Lcom/chartboost/sdk/f$a;->b:Z

    :try_start_0
    iget-object v2, p0, Lcom/chartboost/sdk/f$a;->a:Lcom/chartboost/sdk/f;

    iget-boolean v2, v2, Lcom/chartboost/sdk/f;->i:Z

    if-eqz v2, :cond_2

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/f;->b()Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/chartboost/sdk/f$a;->a:Lcom/chartboost/sdk/f;

    :goto_0
    iput-object v0, v2, Lcom/chartboost/sdk/f;->g:Lcom/chartboost/sdk/Libraries/f;

    goto :goto_1

    :cond_2
    iget-object v2, p0, Lcom/chartboost/sdk/f$a;->a:Lcom/chartboost/sdk/f;

    iget-boolean v2, v2, Lcom/chartboost/sdk/f;->j:Z

    if-eqz v2, :cond_3

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/f;->c()Z

    move-result v2

    if-eqz v2, :cond_3

    iget-object v2, p0, Lcom/chartboost/sdk/f$a;->a:Lcom/chartboost/sdk/f;

    goto :goto_0

    :cond_3
    :goto_1
    invoke-virtual {p0, p1, p2}, Lcom/chartboost/sdk/f$a;->a(II)V

    new-instance v2, Lcom/chartboost/sdk/f$a$1;

    invoke-direct {v2, p0}, Lcom/chartboost/sdk/f$a$1;-><init>(Lcom/chartboost/sdk/f$a;)V

    invoke-virtual {p0, v2}, Lcom/chartboost/sdk/f$a;->post(Ljava/lang/Runnable;)Z

    iput p1, p0, Lcom/chartboost/sdk/f$a;->c:I

    iput p2, p0, Lcom/chartboost/sdk/f$a;->d:I

    iput-object v0, p0, Lcom/chartboost/sdk/f$a;->g:Lcom/chartboost/sdk/Libraries/f;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception p1

    const-string p2, "CBViewProtocol"

    const-string v0, "Exception raised while layouting Subviews"

    invoke-static {p2, v0, p1}, Lcom/chartboost/sdk/Libraries/CBLogging;->b(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 v3, 0x0

    :goto_2
    iput-boolean v1, p0, Lcom/chartboost/sdk/f$a;->b:Z

    return v3
.end method


# virtual methods
.method public final a()V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/f$a;->a(Z)V

    return-void
.end method

.method protected abstract a(II)V
.end method

.method public final a(Landroid/view/View;)V
    .locals 2

    invoke-virtual {p0}, Lcom/chartboost/sdk/f$a;->getId()I

    move-result v0

    const/16 v1, 0xc8

    if-ne v1, v0, :cond_0

    const/16 v1, 0xc9

    :cond_0
    :goto_0
    invoke-virtual {p0, v1}, Lcom/chartboost/sdk/f$a;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    invoke-virtual {p1, v1}, Landroid/view/View;->setId(I)V

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setSaveEnabled(Z)V

    return-void
.end method

.method public final a(Z)V
    .locals 0

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/chartboost/sdk/f$a;->g:Lcom/chartboost/sdk/Libraries/f;

    :cond_0
    invoke-virtual {p0}, Lcom/chartboost/sdk/f$a;->getContext()Landroid/content/Context;

    move-result-object p1

    check-cast p1, Landroid/app/Activity;

    invoke-virtual {p0, p1}, Lcom/chartboost/sdk/f$a;->a(Landroid/app/Activity;)Z

    return-void
.end method

.method public a(Landroid/app/Activity;)Z
    .locals 3

    iget v0, p0, Lcom/chartboost/sdk/f$a;->e:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    iget v0, p0, Lcom/chartboost/sdk/f$a;->f:I

    if-ne v0, v1, :cond_6

    :cond_0
    :try_start_0
    invoke-virtual {p0}, Lcom/chartboost/sdk/f$a;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lcom/chartboost/sdk/f$a;->getHeight()I

    move-result v1

    if-eqz v0, :cond_1

    if-nez v1, :cond_3

    :cond_1
    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const v1, 0x1020002

    invoke-virtual {v0, v1}, Landroid/view/Window;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_2

    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    :cond_2
    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v1

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move v2, v1

    move v1, v0

    move v0, v2

    goto :goto_0

    :catch_0
    const/4 v0, 0x0

    const/4 v1, 0x0

    :cond_3
    :goto_0
    if-eqz v0, :cond_4

    if-nez v1, :cond_5

    :cond_4
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    invoke-virtual {p1}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object p1

    invoke-interface {p1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    iget p1, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v1, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    move v0, p1

    :cond_5
    iput v0, p0, Lcom/chartboost/sdk/f$a;->e:I

    iput v1, p0, Lcom/chartboost/sdk/f$a;->f:I

    :cond_6
    iget p1, p0, Lcom/chartboost/sdk/f$a;->e:I

    iget v0, p0, Lcom/chartboost/sdk/f$a;->f:I

    invoke-direct {p0, p1, v0}, Lcom/chartboost/sdk/f$a;->b(II)Z

    move-result p1

    return p1
.end method

.method public b()V
    .locals 0

    return-void
.end method

.method protected c()Z
    .locals 1

    invoke-virtual {p0}, Lcom/chartboost/sdk/f$a;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/chartboost/sdk/f;->a(Landroid/content/Context;)Z

    move-result v0

    return v0
.end method

.method public onDetachedFromWindow()V
    .locals 4

    invoke-super {p0}, Landroid/widget/RelativeLayout;->onDetachedFromWindow()V

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lcom/chartboost/sdk/f$a;->a:Lcom/chartboost/sdk/f;

    iget-object v1, v1, Lcom/chartboost/sdk/f;->h:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    sget-object v1, Lcom/chartboost/sdk/f;->a:Landroid/os/Handler;

    iget-object v2, p0, Lcom/chartboost/sdk/f$a;->a:Lcom/chartboost/sdk/f;

    iget-object v2, v2, Lcom/chartboost/sdk/f;->h:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/f$a;->a:Lcom/chartboost/sdk/f;

    iget-object v0, v0, Lcom/chartboost/sdk/f;->h:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/RelativeLayout;->onSizeChanged(IIII)V

    iput p1, p0, Lcom/chartboost/sdk/f$a;->e:I

    iput p2, p0, Lcom/chartboost/sdk/f$a;->f:I

    iget p1, p0, Lcom/chartboost/sdk/f$a;->c:I

    const/4 p2, -0x1

    if-eq p1, p2, :cond_0

    iget p1, p0, Lcom/chartboost/sdk/f$a;->d:I

    if-eq p1, p2, :cond_0

    invoke-virtual {p0}, Lcom/chartboost/sdk/f$a;->a()V

    :cond_0
    return-void
.end method
