.class Lcom/chartboost/sdk/impl/ai$a$3;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chartboost/sdk/impl/ai$a;->c(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/chartboost/sdk/impl/ai$a;


# direct methods
.method constructor <init>(Lcom/chartboost/sdk/impl/ai$a;)V
    .locals 0

    iput-object p1, p0, Lcom/chartboost/sdk/impl/ai$a$3;->a:Lcom/chartboost/sdk/impl/ai$a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ai$a$3;->a:Lcom/chartboost/sdk/impl/ai$a;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/ai$a;->g:Lcom/chartboost/sdk/impl/ai;

    iget-boolean v0, v0, Lcom/chartboost/sdk/impl/ai;->v:Z

    if-eqz v0, :cond_0

    const-string v0, "hidden"

    goto :goto_0

    :cond_0
    const-string v0, "shown"

    :goto_0
    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const-string v0, "controls %s automatically from timer"

    invoke-static {v0, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "InterstitialVideoViewProtocol"

    invoke-static {v2, v0}, Lcom/chartboost/sdk/Libraries/CBLogging;->c(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ai$a$3;->a:Lcom/chartboost/sdk/impl/ai$a;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/ai$a;->b(Lcom/chartboost/sdk/impl/ai$a;)Lcom/chartboost/sdk/impl/ao;

    move-result-object v0

    iget-object v2, p0, Lcom/chartboost/sdk/impl/ai$a$3;->a:Lcom/chartboost/sdk/impl/ai$a;

    iget-object v2, v2, Lcom/chartboost/sdk/impl/ai$a;->g:Lcom/chartboost/sdk/impl/ai;

    iget-boolean v2, v2, Lcom/chartboost/sdk/impl/ai;->v:Z

    xor-int/2addr v2, v1

    invoke-virtual {v0, v2, v1}, Lcom/chartboost/sdk/impl/ao;->a(ZZ)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ai$a$3;->a:Lcom/chartboost/sdk/impl/ai$a;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/ai$a;->g:Lcom/chartboost/sdk/impl/ai;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/ai;->h:Ljava/util/Map;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/ai$a$3;->a:Lcom/chartboost/sdk/impl/ai$a;

    invoke-static {v1}, Lcom/chartboost/sdk/impl/ai$a;->b(Lcom/chartboost/sdk/impl/ai$a;)Lcom/chartboost/sdk/impl/ao;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
