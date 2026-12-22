.class Lcom/chartboost/sdk/impl/be$3;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/media/MediaPlayer$OnCompletionListener;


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

    iput-object p1, p0, Lcom/chartboost/sdk/impl/be$3;->a:Lcom/chartboost/sdk/impl/be;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCompletion(Landroid/media/MediaPlayer;)V
    .locals 1

    iget-object p1, p0, Lcom/chartboost/sdk/impl/be$3;->a:Lcom/chartboost/sdk/impl/be;

    const/4 v0, 0x5

    invoke-static {p1, v0}, Lcom/chartboost/sdk/impl/be;->d(Lcom/chartboost/sdk/impl/be;I)I

    iget-object p1, p0, Lcom/chartboost/sdk/impl/be$3;->a:Lcom/chartboost/sdk/impl/be;

    invoke-static {p1}, Lcom/chartboost/sdk/impl/be;->i(Lcom/chartboost/sdk/impl/be;)I

    move-result p1

    if-eq p1, v0, :cond_0

    iget-object p1, p0, Lcom/chartboost/sdk/impl/be$3;->a:Lcom/chartboost/sdk/impl/be;

    invoke-static {p1, v0}, Lcom/chartboost/sdk/impl/be;->c(Lcom/chartboost/sdk/impl/be;I)I

    iget-object p1, p0, Lcom/chartboost/sdk/impl/be$3;->a:Lcom/chartboost/sdk/impl/be;

    invoke-static {p1}, Lcom/chartboost/sdk/impl/be;->j(Lcom/chartboost/sdk/impl/be;)Landroid/media/MediaPlayer$OnCompletionListener;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/chartboost/sdk/impl/be$3;->a:Lcom/chartboost/sdk/impl/be;

    invoke-static {p1}, Lcom/chartboost/sdk/impl/be;->j(Lcom/chartboost/sdk/impl/be;)Landroid/media/MediaPlayer$OnCompletionListener;

    move-result-object p1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/be$3;->a:Lcom/chartboost/sdk/impl/be;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/be;->d(Lcom/chartboost/sdk/impl/be;)Landroid/media/MediaPlayer;

    move-result-object v0

    invoke-interface {p1, v0}, Landroid/media/MediaPlayer$OnCompletionListener;->onCompletion(Landroid/media/MediaPlayer;)V

    :cond_0
    return-void
.end method
