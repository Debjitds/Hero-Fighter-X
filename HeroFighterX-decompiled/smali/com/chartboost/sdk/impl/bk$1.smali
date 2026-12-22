.class Lcom/chartboost/sdk/impl/bk$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chartboost/sdk/impl/bk;->b()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/chartboost/sdk/impl/bk;


# direct methods
.method constructor <init>(Lcom/chartboost/sdk/impl/bk;)V
    .locals 0

    iput-object p1, p0, Lcom/chartboost/sdk/impl/bk$1;->a:Lcom/chartboost/sdk/impl/bk;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 3

    invoke-static {p1, p2}, Lcom/chartboost/sdk/impl/bk;->a(Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-eqz v0, :cond_3

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eq v0, v2, :cond_2

    const/4 p2, 0x2

    if-eq v0, p2, :cond_1

    const/4 p1, 0x3

    if-eq v0, p1, :cond_0

    const/4 p1, 0x4

    if-eq v0, p1, :cond_0

    goto :goto_1

    :cond_0
    :goto_0
    iget-object p1, p0, Lcom/chartboost/sdk/impl/bk$1;->a:Lcom/chartboost/sdk/impl/bk;

    invoke-static {p1}, Lcom/chartboost/sdk/impl/bk;->a(Lcom/chartboost/sdk/impl/bk;)Lcom/chartboost/sdk/impl/bk$a;

    move-result-object p1

    invoke-virtual {p1, v1}, Lcom/chartboost/sdk/impl/bk$a;->a(Z)V

    goto :goto_1

    :cond_1
    iget-object p2, p0, Lcom/chartboost/sdk/impl/bk$1;->a:Lcom/chartboost/sdk/impl/bk;

    invoke-static {p2}, Lcom/chartboost/sdk/impl/bk;->a(Lcom/chartboost/sdk/impl/bk;)Lcom/chartboost/sdk/impl/bk$a;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/chartboost/sdk/impl/bk$a;->a(Z)V

    goto :goto_1

    :cond_2
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bk$1;->a:Lcom/chartboost/sdk/impl/bk;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bk;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/chartboost/sdk/impl/bk$1;->a:Lcom/chartboost/sdk/impl/bk;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bk;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/chartboost/sdk/impl/bk$1;->a:Lcom/chartboost/sdk/impl/bk;

    invoke-virtual {p1, p2}, Lcom/chartboost/sdk/impl/bk;->a(Landroid/view/MotionEvent;)V

    goto :goto_0

    :goto_1
    return v2

    :cond_3
    iget-object p2, p0, Lcom/chartboost/sdk/impl/bk$1;->a:Lcom/chartboost/sdk/impl/bk;

    invoke-static {p2}, Lcom/chartboost/sdk/impl/bk;->a(Lcom/chartboost/sdk/impl/bk;)Lcom/chartboost/sdk/impl/bk$a;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/chartboost/sdk/impl/bk$a;->a(Z)V

    return p1
.end method
