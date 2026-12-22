.class Lcom/chartboost/sdk/impl/bx;
.super Lcom/chartboost/sdk/impl/bw;


# instance fields
.field private a:Lcom/chartboost/sdk/impl/dd;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/chartboost/sdk/impl/dd<",
            "Lcom/chartboost/sdk/impl/cb;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lcom/chartboost/sdk/impl/bw;-><init>()V

    new-instance v0, Lcom/chartboost/sdk/impl/dd;

    invoke-direct {v0}, Lcom/chartboost/sdk/impl/dd;-><init>()V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/bx;->a:Lcom/chartboost/sdk/impl/dd;

    return-void
.end method


# virtual methods
.method a(Ljava/lang/Class;Lcom/chartboost/sdk/impl/cb;)V
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/bx;->a:Lcom/chartboost/sdk/impl/dd;

    invoke-virtual {v0, p1, p2}, Lcom/chartboost/sdk/impl/dd;->a(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public a(Ljava/lang/Object;Ljava/lang/StringBuilder;)V
    .locals 3

    invoke-static {p1}, Lcom/chartboost/sdk/impl/bt;->a(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_0

    const-string p1, " null "

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void

    :cond_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0}, Lcom/chartboost/sdk/impl/dd;->a(Ljava/lang/Class;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Class;

    iget-object v2, p0, Lcom/chartboost/sdk/impl/bx;->a:Lcom/chartboost/sdk/impl/dd;

    invoke-virtual {v2, v1}, Lcom/chartboost/sdk/impl/dd;->a(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chartboost/sdk/impl/cb;

    if-eqz v1, :cond_1

    :cond_2
    if-nez v1, :cond_3

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->isArray()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/chartboost/sdk/impl/bx;->a:Lcom/chartboost/sdk/impl/dd;

    const-class v1, [Ljava/lang/Object;

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/dd;->a(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lcom/chartboost/sdk/impl/cb;

    :cond_3
    if-eqz v1, :cond_4

    invoke-interface {v1, p1, p2}, Lcom/chartboost/sdk/impl/cb;->a(Ljava/lang/Object;Ljava/lang/StringBuilder;)V

    return-void

    :cond_4
    new-instance p2, Ljava/lang/RuntimeException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "json can\'t serialize type : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p2
.end method
