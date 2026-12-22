.class Lcom/chartboost/sdk/impl/be$2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/media/MediaPlayer$OnPreparedListener;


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

    iput-object p1, p0, Lcom/chartboost/sdk/impl/be$2;->a:Lcom/chartboost/sdk/impl/be;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPrepared(Landroid/media/MediaPlayer;)V
    .locals 3

    iget-object v0, p0, Lcom/chartboost/sdk/impl/be$2;->a:Lcom/chartboost/sdk/impl/be;

    const/4 v1, 0x2

    invoke-static {v0, v1}, Lcom/chartboost/sdk/impl/be;->c(Lcom/chartboost/sdk/impl/be;I)I

    iget-object v0, p0, Lcom/chartboost/sdk/impl/be$2;->a:Lcom/chartboost/sdk/impl/be;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->getVideoWidth()I

    move-result v1

    invoke-static {v0, v1}, Lcom/chartboost/sdk/impl/be;->a(Lcom/chartboost/sdk/impl/be;I)I

    iget-object v0, p0, Lcom/chartboost/sdk/impl/be$2;->a:Lcom/chartboost/sdk/impl/be;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->getVideoHeight()I

    move-result p1

    invoke-static {v0, p1}, Lcom/chartboost/sdk/impl/be;->b(Lcom/chartboost/sdk/impl/be;I)I

    iget-object p1, p0, Lcom/chartboost/sdk/impl/be$2;->a:Lcom/chartboost/sdk/impl/be;

    invoke-static {p1}, Lcom/chartboost/sdk/impl/be;->c(Lcom/chartboost/sdk/impl/be;)Landroid/media/MediaPlayer$OnPreparedListener;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/chartboost/sdk/impl/be$2;->a:Lcom/chartboost/sdk/impl/be;

    invoke-static {p1}, Lcom/chartboost/sdk/impl/be;->c(Lcom/chartboost/sdk/impl/be;)Landroid/media/MediaPlayer$OnPreparedListener;

    move-result-object p1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/be$2;->a:Lcom/chartboost/sdk/impl/be;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/be;->d(Lcom/chartboost/sdk/impl/be;)Landroid/media/MediaPlayer;

    move-result-object v0

    invoke-interface {p1, v0}, Landroid/media/MediaPlayer$OnPreparedListener;->onPrepared(Landroid/media/MediaPlayer;)V

    :cond_0
    iget-object p1, p0, Lcom/chartboost/sdk/impl/be$2;->a:Lcom/chartboost/sdk/impl/be;

    invoke-static {p1}, Lcom/chartboost/sdk/impl/be;->e(Lcom/chartboost/sdk/impl/be;)I

    move-result p1

    if-eqz p1, :cond_1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/be$2;->a:Lcom/chartboost/sdk/impl/be;

    invoke-virtual {v0, p1}, Lcom/chartboost/sdk/impl/be;->a(I)V

    :cond_1
    iget-object p1, p0, Lcom/chartboost/sdk/impl/be$2;->a:Lcom/chartboost/sdk/impl/be;

    invoke-static {p1}, Lcom/chartboost/sdk/impl/be;->a(Lcom/chartboost/sdk/impl/be;)I

    move-result p1

    const/4 v0, 0x3

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/chartboost/sdk/impl/be$2;->a:Lcom/chartboost/sdk/impl/be;

    invoke-static {p1}, Lcom/chartboost/sdk/impl/be;->b(Lcom/chartboost/sdk/impl/be;)I

    move-result p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/chartboost/sdk/impl/be$2;->a:Lcom/chartboost/sdk/impl/be;

    invoke-virtual {p1}, Lcom/chartboost/sdk/impl/be;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object p1

    iget-object v1, p0, Lcom/chartboost/sdk/impl/be$2;->a:Lcom/chartboost/sdk/impl/be;

    invoke-static {v1}, Lcom/chartboost/sdk/impl/be;->a(Lcom/chartboost/sdk/impl/be;)I

    move-result v1

    iget-object v2, p0, Lcom/chartboost/sdk/impl/be$2;->a:Lcom/chartboost/sdk/impl/be;

    invoke-static {v2}, Lcom/chartboost/sdk/impl/be;->b(Lcom/chartboost/sdk/impl/be;)I

    move-result v2

    invoke-interface {p1, v1, v2}, Landroid/view/SurfaceHolder;->setFixedSize(II)V

    iget-object p1, p0, Lcom/chartboost/sdk/impl/be$2;->a:Lcom/chartboost/sdk/impl/be;

    invoke-static {p1}, Lcom/chartboost/sdk/impl/be;->f(Lcom/chartboost/sdk/impl/be;)I

    move-result p1

    iget-object v1, p0, Lcom/chartboost/sdk/impl/be$2;->a:Lcom/chartboost/sdk/impl/be;

    invoke-static {v1}, Lcom/chartboost/sdk/impl/be;->a(Lcom/chartboost/sdk/impl/be;)I

    move-result v1

    if-ne p1, v1, :cond_3

    iget-object p1, p0, Lcom/chartboost/sdk/impl/be$2;->a:Lcom/chartboost/sdk/impl/be;

    invoke-static {p1}, Lcom/chartboost/sdk/impl/be;->g(Lcom/chartboost/sdk/impl/be;)I

    move-result p1

    iget-object v1, p0, Lcom/chartboost/sdk/impl/be$2;->a:Lcom/chartboost/sdk/impl/be;

    invoke-static {v1}, Lcom/chartboost/sdk/impl/be;->b(Lcom/chartboost/sdk/impl/be;)I

    move-result v1

    if-ne p1, v1, :cond_3

    iget-object p1, p0, Lcom/chartboost/sdk/impl/be$2;->a:Lcom/chartboost/sdk/impl/be;

    invoke-static {p1}, Lcom/chartboost/sdk/impl/be;->h(Lcom/chartboost/sdk/impl/be;)I

    move-result p1

    if-ne p1, v0, :cond_3

    :goto_0
    iget-object p1, p0, Lcom/chartboost/sdk/impl/be$2;->a:Lcom/chartboost/sdk/impl/be;

    invoke-virtual {p1}, Lcom/chartboost/sdk/impl/be;->a()V

    return-void

    :cond_2
    iget-object p1, p0, Lcom/chartboost/sdk/impl/be$2;->a:Lcom/chartboost/sdk/impl/be;

    invoke-static {p1}, Lcom/chartboost/sdk/impl/be;->h(Lcom/chartboost/sdk/impl/be;)I

    move-result p1

    if-ne p1, v0, :cond_3

    goto :goto_0

    :cond_3
    return-void
.end method
