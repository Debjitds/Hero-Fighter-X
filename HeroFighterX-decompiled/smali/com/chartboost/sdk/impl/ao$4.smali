.class Lcom/chartboost/sdk/impl/ao$4;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chartboost/sdk/impl/ao;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/chartboost/sdk/impl/ao;

.field private b:I


# direct methods
.method constructor <init>(Lcom/chartboost/sdk/impl/ao;)V
    .locals 0

    iput-object p1, p0, Lcom/chartboost/sdk/impl/ao$4;->a:Lcom/chartboost/sdk/impl/ao;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    iput p1, p0, Lcom/chartboost/sdk/impl/ao$4;->b:I

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ao$4;->a:Lcom/chartboost/sdk/impl/ao;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/ao;->f(Lcom/chartboost/sdk/impl/ao;)Lcom/chartboost/sdk/impl/bg;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bg;->b()Lcom/chartboost/sdk/impl/bg$a;

    move-result-object v0

    invoke-interface {v0}, Lcom/chartboost/sdk/impl/bg$a;->e()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ao$4;->a:Lcom/chartboost/sdk/impl/ao;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/ao;->f(Lcom/chartboost/sdk/impl/ao;)Lcom/chartboost/sdk/impl/bg;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bg;->b()Lcom/chartboost/sdk/impl/bg$a;

    move-result-object v0

    invoke-interface {v0}, Lcom/chartboost/sdk/impl/bg$a;->d()I

    move-result v0

    if-lez v0, :cond_0

    iget-object v2, p0, Lcom/chartboost/sdk/impl/ao$4;->a:Lcom/chartboost/sdk/impl/ao;

    invoke-static {v2}, Lcom/chartboost/sdk/impl/ao;->a(Lcom/chartboost/sdk/impl/ao;)Lcom/chartboost/sdk/impl/ai;

    move-result-object v2

    iput v0, v2, Lcom/chartboost/sdk/impl/ai;->t:I

    iget-object v2, p0, Lcom/chartboost/sdk/impl/ao$4;->a:Lcom/chartboost/sdk/impl/ao;

    invoke-static {v2}, Lcom/chartboost/sdk/impl/ao;->a(Lcom/chartboost/sdk/impl/ao;)Lcom/chartboost/sdk/impl/ai;

    move-result-object v2

    iget v2, v2, Lcom/chartboost/sdk/impl/ai;->t:I

    int-to-float v2, v2

    iget-object v3, p0, Lcom/chartboost/sdk/impl/ao$4;->a:Lcom/chartboost/sdk/impl/ao;

    invoke-static {v3}, Lcom/chartboost/sdk/impl/ao;->f(Lcom/chartboost/sdk/impl/ao;)Lcom/chartboost/sdk/impl/bg;

    move-result-object v3

    invoke-virtual {v3}, Lcom/chartboost/sdk/impl/bg;->b()Lcom/chartboost/sdk/impl/bg$a;

    move-result-object v3

    invoke-interface {v3}, Lcom/chartboost/sdk/impl/bg$a;->e()Z

    move-result v3

    if-eqz v3, :cond_0

    const/high16 v3, 0x447a0000    # 1000.0f

    div-float/2addr v2, v3

    const/4 v3, 0x0

    cmpl-float v2, v2, v3

    if-lez v2, :cond_0

    iget-object v2, p0, Lcom/chartboost/sdk/impl/ao$4;->a:Lcom/chartboost/sdk/impl/ao;

    invoke-static {v2}, Lcom/chartboost/sdk/impl/ao;->a(Lcom/chartboost/sdk/impl/ao;)Lcom/chartboost/sdk/impl/ai;

    move-result-object v2

    invoke-virtual {v2}, Lcom/chartboost/sdk/impl/ai;->s()Z

    move-result v2

    if-nez v2, :cond_0

    iget-object v2, p0, Lcom/chartboost/sdk/impl/ao$4;->a:Lcom/chartboost/sdk/impl/ao;

    invoke-static {v2}, Lcom/chartboost/sdk/impl/ao;->a(Lcom/chartboost/sdk/impl/ao;)Lcom/chartboost/sdk/impl/ai;

    move-result-object v2

    invoke-virtual {v2}, Lcom/chartboost/sdk/impl/ai;->q()V

    iget-object v2, p0, Lcom/chartboost/sdk/impl/ao$4;->a:Lcom/chartboost/sdk/impl/ao;

    invoke-static {v2}, Lcom/chartboost/sdk/impl/ao;->a(Lcom/chartboost/sdk/impl/ao;)Lcom/chartboost/sdk/impl/ai;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/chartboost/sdk/impl/ai;->a(Z)V

    :cond_0
    int-to-float v2, v0

    iget-object v3, p0, Lcom/chartboost/sdk/impl/ao$4;->a:Lcom/chartboost/sdk/impl/ao;

    invoke-static {v3}, Lcom/chartboost/sdk/impl/ao;->f(Lcom/chartboost/sdk/impl/ao;)Lcom/chartboost/sdk/impl/bg;

    move-result-object v3

    invoke-virtual {v3}, Lcom/chartboost/sdk/impl/bg;->b()Lcom/chartboost/sdk/impl/bg$a;

    move-result-object v3

    invoke-interface {v3}, Lcom/chartboost/sdk/impl/bg$a;->c()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v2, v3

    iget-object v3, p0, Lcom/chartboost/sdk/impl/ao$4;->a:Lcom/chartboost/sdk/impl/ao;

    invoke-static {v3}, Lcom/chartboost/sdk/impl/ao;->a(Lcom/chartboost/sdk/impl/ao;)Lcom/chartboost/sdk/impl/ai;

    move-result-object v3

    iget-boolean v3, v3, Lcom/chartboost/sdk/impl/ai;->J:Z

    if-eqz v3, :cond_1

    iget-object v3, p0, Lcom/chartboost/sdk/impl/ao$4;->a:Lcom/chartboost/sdk/impl/ao;

    invoke-static {v3}, Lcom/chartboost/sdk/impl/ao;->c(Lcom/chartboost/sdk/impl/ao;)Lcom/chartboost/sdk/impl/ak;

    move-result-object v3

    invoke-virtual {v3, v2}, Lcom/chartboost/sdk/impl/ak;->a(F)V

    :cond_1
    div-int/lit16 v0, v0, 0x3e8

    iget v2, p0, Lcom/chartboost/sdk/impl/ao$4;->b:I

    if-eq v2, v0, :cond_2

    iput v0, p0, Lcom/chartboost/sdk/impl/ao$4;->b:I

    div-int/lit8 v2, v0, 0x3c

    iget-object v3, p0, Lcom/chartboost/sdk/impl/ao$4;->a:Lcom/chartboost/sdk/impl/ao;

    invoke-static {v3}, Lcom/chartboost/sdk/impl/ao;->g(Lcom/chartboost/sdk/impl/ao;)Landroid/widget/TextView;

    move-result-object v3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    rem-int/lit8 v0, v0, 0x3c

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v2, v4, v5

    aput-object v0, v4, v1

    const-string v0, "%02d:%02d"

    invoke-static {v0, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_2
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ao$4;->a:Lcom/chartboost/sdk/impl/ao;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/ao;->a(Lcom/chartboost/sdk/impl/ao;)Lcom/chartboost/sdk/impl/ai;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/ai;->p()Lcom/chartboost/sdk/impl/ai$a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/ai$a;->g()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/ai$a;->b(Z)Lcom/chartboost/sdk/impl/bk;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bk;->getVisibility()I

    move-result v2

    const/16 v3, 0x8

    if-ne v2, v3, :cond_3

    iget-object v2, p0, Lcom/chartboost/sdk/impl/ao$4;->a:Lcom/chartboost/sdk/impl/ao;

    invoke-static {v2}, Lcom/chartboost/sdk/impl/ao;->a(Lcom/chartboost/sdk/impl/ao;)Lcom/chartboost/sdk/impl/ai;

    move-result-object v2

    invoke-virtual {v2, v1, v0}, Lcom/chartboost/sdk/impl/ai;->a(ZLandroid/view/View;)V

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/bk;->setEnabled(Z)V

    :cond_3
    invoke-static {}, Lcom/chartboost/sdk/impl/ao;->j()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/chartboost/sdk/impl/ao$4;->a:Lcom/chartboost/sdk/impl/ao;

    invoke-static {v1}, Lcom/chartboost/sdk/impl/ao;->h(Lcom/chartboost/sdk/impl/ao;)Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    invoke-static {}, Lcom/chartboost/sdk/impl/ao;->j()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/chartboost/sdk/impl/ao$4;->a:Lcom/chartboost/sdk/impl/ao;

    invoke-static {v1}, Lcom/chartboost/sdk/impl/ao;->h(Lcom/chartboost/sdk/impl/ao;)Ljava/lang/Runnable;

    move-result-object v1

    const-wide/16 v2, 0x10

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
