.class Lcom/chartboost/sdk/impl/bf$3;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/media/MediaPlayer$OnCompletionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chartboost/sdk/impl/bf;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/chartboost/sdk/impl/bf;


# direct methods
.method constructor <init>(Lcom/chartboost/sdk/impl/bf;)V
    .locals 0

    iput-object p1, p0, Lcom/chartboost/sdk/impl/bf$3;->a:Lcom/chartboost/sdk/impl/bf;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCompletion(Landroid/media/MediaPlayer;)V
    .locals 1

    iget-object p1, p0, Lcom/chartboost/sdk/impl/bf$3;->a:Lcom/chartboost/sdk/impl/bf;

    const/4 v0, 0x5

    invoke-static {p1, v0}, Lcom/chartboost/sdk/impl/bf;->d(Lcom/chartboost/sdk/impl/bf;I)I

    iget-object p1, p0, Lcom/chartboost/sdk/impl/bf$3;->a:Lcom/chartboost/sdk/impl/bf;

    invoke-static {p1}, Lcom/chartboost/sdk/impl/bf;->g(Lcom/chartboost/sdk/impl/bf;)I

    move-result p1

    if-eq p1, v0, :cond_0

    iget-object p1, p0, Lcom/chartboost/sdk/impl/bf$3;->a:Lcom/chartboost/sdk/impl/bf;

    invoke-static {p1, v0}, Lcom/chartboost/sdk/impl/bf;->c(Lcom/chartboost/sdk/impl/bf;I)I

    iget-object p1, p0, Lcom/chartboost/sdk/impl/bf$3;->a:Lcom/chartboost/sdk/impl/bf;

    invoke-static {p1}, Lcom/chartboost/sdk/impl/bf;->h(Lcom/chartboost/sdk/impl/bf;)Landroid/media/MediaPlayer$OnCompletionListener;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/chartboost/sdk/impl/bf$3;->a:Lcom/chartboost/sdk/impl/bf;

    invoke-static {p1}, Lcom/chartboost/sdk/impl/bf;->h(Lcom/chartboost/sdk/impl/bf;)Landroid/media/MediaPlayer$OnCompletionListener;

    move-result-object p1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/bf$3;->a:Lcom/chartboost/sdk/impl/bf;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/bf;->d(Lcom/chartboost/sdk/impl/bf;)Landroid/media/MediaPlayer;

    move-result-object v0

    invoke-interface {p1, v0}, Landroid/media/MediaPlayer$OnCompletionListener;->onCompletion(Landroid/media/MediaPlayer;)V

    :cond_0
    return-void
.end method
