.class public final Lcom/chartboost/sdk/impl/bp;
.super Landroid/widget/RelativeLayout;


# instance fields
.field private a:Lcom/chartboost/sdk/f$a;

.field private b:Lcom/chartboost/sdk/impl/bi;

.field private c:Lcom/chartboost/sdk/impl/bi;

.field private d:Lcom/chartboost/sdk/impl/bo;

.field private e:Lcom/chartboost/sdk/Model/a;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/chartboost/sdk/Model/a;)V
    .locals 2

    invoke-direct {p0, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/chartboost/sdk/impl/bp;->e:Lcom/chartboost/sdk/Model/a;

    new-instance p2, Lcom/chartboost/sdk/impl/bi;

    invoke-direct {p2, p1}, Lcom/chartboost/sdk/impl/bi;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/chartboost/sdk/impl/bp;->b:Lcom/chartboost/sdk/impl/bi;

    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p2, v0}, Lcom/chartboost/sdk/impl/bp;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance p2, Lcom/chartboost/sdk/impl/bi;

    invoke-direct {p2, p1}, Lcom/chartboost/sdk/impl/bi;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/chartboost/sdk/impl/bp;->c:Lcom/chartboost/sdk/impl/bi;

    new-instance p1, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {p1, v1, v1}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p2, p1}, Lcom/chartboost/sdk/impl/bp;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object p1, p0, Lcom/chartboost/sdk/impl/bp;->c:Lcom/chartboost/sdk/impl/bi;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Lcom/chartboost/sdk/impl/bi;->setVisibility(I)V

    return-void
.end method


# virtual methods
.method public a()V
    .locals 3

    iget-object v0, p0, Lcom/chartboost/sdk/impl/bp;->a:Lcom/chartboost/sdk/f$a;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/chartboost/sdk/impl/bp;->e:Lcom/chartboost/sdk/Model/a;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Model/a;->m()Lcom/chartboost/sdk/f$a;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/bp;->a:Lcom/chartboost/sdk/f$a;

    if-eqz v0, :cond_0

    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, v1}, Lcom/chartboost/sdk/impl/bp;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/bp;->a:Lcom/chartboost/sdk/f$a;

    invoke-virtual {v0}, Lcom/chartboost/sdk/f$a;->a()V

    :cond_0
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/bp;->c()V

    return-void
.end method

.method public b()V
    .locals 6

    iget-object v0, p0, Lcom/chartboost/sdk/impl/bp;->e:Lcom/chartboost/sdk/Model/a;

    iget-boolean v0, v0, Lcom/chartboost/sdk/Model/a;->j:Z

    iget-object v1, p0, Lcom/chartboost/sdk/impl/bp;->e:Lcom/chartboost/sdk/Model/a;

    const/4 v2, 0x1

    iput-boolean v2, v1, Lcom/chartboost/sdk/Model/a;->j:Z

    iget-object v1, p0, Lcom/chartboost/sdk/impl/bp;->d:Lcom/chartboost/sdk/impl/bo;

    const/4 v3, 0x0

    if-nez v1, :cond_0

    new-instance v1, Lcom/chartboost/sdk/impl/bo;

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/bp;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v1, v4}, Lcom/chartboost/sdk/impl/bo;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/chartboost/sdk/impl/bp;->d:Lcom/chartboost/sdk/impl/bo;

    const/16 v4, 0x8

    invoke-virtual {v1, v4}, Lcom/chartboost/sdk/impl/bo;->setVisibility(I)V

    iget-object v1, p0, Lcom/chartboost/sdk/impl/bp;->d:Lcom/chartboost/sdk/impl/bo;

    new-instance v4, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v4, v5, v5}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v1, v4}, Lcom/chartboost/sdk/impl/bp;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/chartboost/sdk/impl/bp;->c:Lcom/chartboost/sdk/impl/bi;

    invoke-virtual {v1}, Lcom/chartboost/sdk/impl/bi;->bringToFront()V

    iget-object v1, p0, Lcom/chartboost/sdk/impl/bp;->c:Lcom/chartboost/sdk/impl/bi;

    invoke-virtual {v1, v3}, Lcom/chartboost/sdk/impl/bi;->setVisibility(I)V

    iget-object v1, p0, Lcom/chartboost/sdk/impl/bp;->c:Lcom/chartboost/sdk/impl/bi;

    invoke-virtual {v1}, Lcom/chartboost/sdk/impl/bi;->a()V

    iget-object v1, p0, Lcom/chartboost/sdk/impl/bp;->b:Lcom/chartboost/sdk/impl/bi;

    invoke-static {v3, v1}, Lcom/chartboost/sdk/impl/bh;->a(ZLandroid/view/View;)V

    iget-object v1, p0, Lcom/chartboost/sdk/impl/bp;->d:Lcom/chartboost/sdk/impl/bo;

    invoke-virtual {v1}, Lcom/chartboost/sdk/impl/bo;->bringToFront()V

    iget-object v1, p0, Lcom/chartboost/sdk/impl/bp;->d:Lcom/chartboost/sdk/impl/bo;

    invoke-virtual {v1}, Lcom/chartboost/sdk/impl/bo;->a()V

    :goto_0
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/bp;->g()Z

    move-result v1

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/chartboost/sdk/impl/bp;->d:Lcom/chartboost/sdk/impl/bo;

    invoke-virtual {v1, v3}, Lcom/chartboost/sdk/impl/bo;->setVisibility(I)V

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/bp;->e()Lcom/chartboost/sdk/impl/bi;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bi;->a()V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/bp;->d:Lcom/chartboost/sdk/impl/bo;

    invoke-static {v2, v0}, Lcom/chartboost/sdk/impl/bh;->a(ZLandroid/view/View;)V

    :cond_1
    return-void
.end method

.method public c()V
    .locals 2

    iget-object v0, p0, Lcom/chartboost/sdk/impl/bp;->d:Lcom/chartboost/sdk/impl/bo;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bo;->clearAnimation()V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/bp;->d:Lcom/chartboost/sdk/impl/bo;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/bo;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method public d()V
    .locals 0

    return-void
.end method

.method public e()Lcom/chartboost/sdk/impl/bi;
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/bp;->b:Lcom/chartboost/sdk/impl/bi;

    return-object v0
.end method

.method public f()Landroid/view/View;
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/bp;->a:Lcom/chartboost/sdk/f$a;

    return-object v0
.end method

.method public g()Z
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/bp;->d:Lcom/chartboost/sdk/impl/bo;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bo;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public h()Lcom/chartboost/sdk/Model/a;
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/bp;->e:Lcom/chartboost/sdk/Model/a;

    return-object v0
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 0

    const/4 p1, 0x1

    return p1
.end method
