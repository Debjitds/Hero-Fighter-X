.class Lcom/chartboost/sdk/impl/af$1$1;
.super Lcom/chartboost/sdk/impl/bl$b;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chartboost/sdk/impl/af$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/chartboost/sdk/impl/af$1;


# direct methods
.method constructor <init>(Lcom/chartboost/sdk/impl/af$1;)V
    .locals 0

    iput-object p1, p0, Lcom/chartboost/sdk/impl/af$1$1;->a:Lcom/chartboost/sdk/impl/af$1;

    invoke-direct {p0}, Lcom/chartboost/sdk/impl/bl$b;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/chartboost/sdk/impl/bl;)V
    .locals 2

    iget-object p1, p0, Lcom/chartboost/sdk/impl/af$1$1;->a:Lcom/chartboost/sdk/impl/af$1;

    iget-object p1, p1, Lcom/chartboost/sdk/impl/af$1;->c:Lcom/chartboost/sdk/impl/af;

    iget-object v0, p0, Lcom/chartboost/sdk/impl/af$1$1;->a:Lcom/chartboost/sdk/impl/af$1;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/af$1;->b:Lcom/chartboost/sdk/Model/a;

    sget-object v1, Lcom/chartboost/sdk/Model/CBError$CBImpressionError;->USER_CANCELLATION:Lcom/chartboost/sdk/Model/CBError$CBImpressionError;

    invoke-static {p1, v0, v1}, Lcom/chartboost/sdk/impl/af;->a(Lcom/chartboost/sdk/impl/af;Lcom/chartboost/sdk/Model/a;Lcom/chartboost/sdk/Model/CBError$CBImpressionError;)V

    return-void
.end method

.method public a(Lcom/chartboost/sdk/impl/bl;I)V
    .locals 1

    const/4 p1, 0x1

    if-ne p2, p1, :cond_0

    iget-object p1, p0, Lcom/chartboost/sdk/impl/af$1$1;->a:Lcom/chartboost/sdk/impl/af$1;

    iget-object p1, p1, Lcom/chartboost/sdk/impl/af$1;->c:Lcom/chartboost/sdk/impl/af;

    iget-object p2, p0, Lcom/chartboost/sdk/impl/af$1$1;->a:Lcom/chartboost/sdk/impl/af$1;

    iget-object p2, p2, Lcom/chartboost/sdk/impl/af$1;->b:Lcom/chartboost/sdk/Model/a;

    invoke-static {p1, p2}, Lcom/chartboost/sdk/impl/af;->a(Lcom/chartboost/sdk/impl/af;Lcom/chartboost/sdk/Model/a;)V

    return-void

    :cond_0
    iget-object p1, p0, Lcom/chartboost/sdk/impl/af$1$1;->a:Lcom/chartboost/sdk/impl/af$1;

    iget-object p1, p1, Lcom/chartboost/sdk/impl/af$1;->c:Lcom/chartboost/sdk/impl/af;

    iget-object p2, p0, Lcom/chartboost/sdk/impl/af$1$1;->a:Lcom/chartboost/sdk/impl/af$1;

    iget-object p2, p2, Lcom/chartboost/sdk/impl/af$1;->b:Lcom/chartboost/sdk/Model/a;

    sget-object v0, Lcom/chartboost/sdk/Model/CBError$CBImpressionError;->USER_CANCELLATION:Lcom/chartboost/sdk/Model/CBError$CBImpressionError;

    invoke-static {p1, p2, v0}, Lcom/chartboost/sdk/impl/af;->b(Lcom/chartboost/sdk/impl/af;Lcom/chartboost/sdk/Model/a;Lcom/chartboost/sdk/Model/CBError$CBImpressionError;)V

    return-void
.end method
