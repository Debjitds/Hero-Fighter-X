.class Lcom/chartboost/sdk/impl/be$6;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/SurfaceHolder$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chartboost/sdk/impl/be;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/chartboost/sdk/impl/be;


# direct methods
.method constructor <init>(Lcom/chartboost/sdk/impl/be;)V
    .locals 0

    iput-object p1, p0, Lcom/chartboost/sdk/impl/be$6;->a:Lcom/chartboost/sdk/impl/be;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public surfaceChanged(Landroid/view/SurfaceHolder;III)V
    .locals 2

    iget-object p1, p0, Lcom/chartboost/sdk/impl/be$6;->a:Lcom/chartboost/sdk/impl/be;

    invoke-static {p1, p3}, Lcom/chartboost/sdk/impl/be;->f(Lcom/chartboost/sdk/impl/be;I)I

    iget-object p1, p0, Lcom/chartboost/sdk/impl/be$6;->a:Lcom/chartboost/sdk/impl/be;

    invoke-static {p1, p4}, Lcom/chartboost/sdk/impl/be;->g(Lcom/chartboost/sdk/impl/be;I)I

    iget-object p1, p0, Lcom/chartboost/sdk/impl/be$6;->a:Lcom/chartboost/sdk/impl/be;

    invoke-static {p1}, Lcom/chartboost/sdk/impl/be;->h(Lcom/chartboost/sdk/impl/be;)I

    move-result p1

    const/4 p2, 0x3

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-ne p1, p2, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iget-object p2, p0, Lcom/chartboost/sdk/impl/be$6;->a:Lcom/chartboost/sdk/impl/be;

    invoke-static {p2}, Lcom/chartboost/sdk/impl/be;->a(Lcom/chartboost/sdk/impl/be;)I

    move-result p2

    if-ne p2, p3, :cond_1

    iget-object p2, p0, Lcom/chartboost/sdk/impl/be$6;->a:Lcom/chartboost/sdk/impl/be;

    invoke-static {p2}, Lcom/chartboost/sdk/impl/be;->b(Lcom/chartboost/sdk/impl/be;)I

    move-result p2

    if-ne p2, p4, :cond_1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :goto_1
    iget-object p2, p0, Lcom/chartboost/sdk/impl/be$6;->a:Lcom/chartboost/sdk/impl/be;

    invoke-static {p2}, Lcom/chartboost/sdk/impl/be;->d(Lcom/chartboost/sdk/impl/be;)Landroid/media/MediaPlayer;

    move-result-object p2

    if-eqz p2, :cond_3

    if-eqz p1, :cond_3

    if-eqz v0, :cond_3

    iget-object p1, p0, Lcom/chartboost/sdk/impl/be$6;->a:Lcom/chartboost/sdk/impl/be;

    invoke-static {p1}, Lcom/chartboost/sdk/impl/be;->e(Lcom/chartboost/sdk/impl/be;)I

    move-result p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/chartboost/sdk/impl/be$6;->a:Lcom/chartboost/sdk/impl/be;

    invoke-static {p1}, Lcom/chartboost/sdk/impl/be;->e(Lcom/chartboost/sdk/impl/be;)I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/chartboost/sdk/impl/be;->a(I)V

    :cond_2
    iget-object p1, p0, Lcom/chartboost/sdk/impl/be$6;->a:Lcom/chartboost/sdk/impl/be;

    invoke-virtual {p1}, Lcom/chartboost/sdk/impl/be;->a()V

    :cond_3
    return-void
.end method

.method public surfaceCreated(Landroid/view/SurfaceHolder;)V
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/be$6;->a:Lcom/chartboost/sdk/impl/be;

    invoke-static {v0, p1}, Lcom/chartboost/sdk/impl/be;->a(Lcom/chartboost/sdk/impl/be;Landroid/view/SurfaceHolder;)Landroid/view/SurfaceHolder;

    iget-object p1, p0, Lcom/chartboost/sdk/impl/be$6;->a:Lcom/chartboost/sdk/impl/be;

    invoke-static {p1}, Lcom/chartboost/sdk/impl/be;->m(Lcom/chartboost/sdk/impl/be;)V

    return-void
.end method

.method public surfaceDestroyed(Landroid/view/SurfaceHolder;)V
    .locals 1

    iget-object p1, p0, Lcom/chartboost/sdk/impl/be$6;->a:Lcom/chartboost/sdk/impl/be;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/chartboost/sdk/impl/be;->a(Lcom/chartboost/sdk/impl/be;Landroid/view/SurfaceHolder;)Landroid/view/SurfaceHolder;

    iget-object p1, p0, Lcom/chartboost/sdk/impl/be$6;->a:Lcom/chartboost/sdk/impl/be;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/chartboost/sdk/impl/be;->a(Lcom/chartboost/sdk/impl/be;Z)V

    return-void
.end method
