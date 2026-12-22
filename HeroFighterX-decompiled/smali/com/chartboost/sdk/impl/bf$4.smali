.class Lcom/chartboost/sdk/impl/bf$4;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/media/MediaPlayer$OnErrorListener;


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

    iput-object p1, p0, Lcom/chartboost/sdk/impl/bf$4;->a:Lcom/chartboost/sdk/impl/bf;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Landroid/media/MediaPlayer;II)Z
    .locals 2

    iget-object p1, p0, Lcom/chartboost/sdk/impl/bf$4;->a:Lcom/chartboost/sdk/impl/bf;

    invoke-static {p1}, Lcom/chartboost/sdk/impl/bf;->i(Lcom/chartboost/sdk/impl/bf;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Error: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/chartboost/sdk/Libraries/CBLogging;->a(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 p1, 0x64

    if-ne p2, p1, :cond_0

    iget-object p1, p0, Lcom/chartboost/sdk/impl/bf$4;->a:Lcom/chartboost/sdk/impl/bf;

    invoke-static {p1}, Lcom/chartboost/sdk/impl/bf;->j(Lcom/chartboost/sdk/impl/bf;)V

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/chartboost/sdk/impl/bf$4;->a:Lcom/chartboost/sdk/impl/bf;

    const/4 v0, -0x1

    invoke-static {p1, v0}, Lcom/chartboost/sdk/impl/bf;->c(Lcom/chartboost/sdk/impl/bf;I)I

    iget-object p1, p0, Lcom/chartboost/sdk/impl/bf$4;->a:Lcom/chartboost/sdk/impl/bf;

    invoke-static {p1, v0}, Lcom/chartboost/sdk/impl/bf;->d(Lcom/chartboost/sdk/impl/bf;I)I

    iget-object p1, p0, Lcom/chartboost/sdk/impl/bf$4;->a:Lcom/chartboost/sdk/impl/bf;

    invoke-static {p1}, Lcom/chartboost/sdk/impl/bf;->k(Lcom/chartboost/sdk/impl/bf;)Landroid/media/MediaPlayer$OnErrorListener;

    move-result-object p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/chartboost/sdk/impl/bf$4;->a:Lcom/chartboost/sdk/impl/bf;

    invoke-static {p1}, Lcom/chartboost/sdk/impl/bf;->k(Lcom/chartboost/sdk/impl/bf;)Landroid/media/MediaPlayer$OnErrorListener;

    move-result-object p1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/bf$4;->a:Lcom/chartboost/sdk/impl/bf;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/bf;->d(Lcom/chartboost/sdk/impl/bf;)Landroid/media/MediaPlayer;

    move-result-object v0

    invoke-interface {p1, v0, p2, p3}, Landroid/media/MediaPlayer$OnErrorListener;->onError(Landroid/media/MediaPlayer;II)Z

    :cond_1
    :goto_0
    const/4 p1, 0x1

    return p1
.end method
