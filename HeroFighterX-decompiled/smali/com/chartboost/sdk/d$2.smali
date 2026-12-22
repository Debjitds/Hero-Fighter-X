.class Lcom/chartboost/sdk/d$2;
.super Lcom/chartboost/sdk/impl/az$d;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chartboost/sdk/d;->k(Lcom/chartboost/sdk/Model/a;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/chartboost/sdk/Model/a;

.field final synthetic b:Lcom/chartboost/sdk/d;


# direct methods
.method constructor <init>(Lcom/chartboost/sdk/d;Lcom/chartboost/sdk/Model/a;)V
    .locals 0

    iput-object p1, p0, Lcom/chartboost/sdk/d$2;->b:Lcom/chartboost/sdk/d;

    iput-object p2, p0, Lcom/chartboost/sdk/d$2;->a:Lcom/chartboost/sdk/Model/a;

    invoke-direct {p0}, Lcom/chartboost/sdk/impl/az$d;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/chartboost/sdk/Libraries/e$a;Lcom/chartboost/sdk/impl/az;)V
    .locals 0

    invoke-static {}, Lcom/chartboost/sdk/b;->j()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/chartboost/sdk/d$2;->b:Lcom/chartboost/sdk/d;

    iget-object p2, p0, Lcom/chartboost/sdk/d$2;->a:Lcom/chartboost/sdk/Model/a;

    iget-object p2, p2, Lcom/chartboost/sdk/Model/a;->d:Ljava/lang/String;

    invoke-virtual {p1, p2}, Lcom/chartboost/sdk/d;->c(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/chartboost/sdk/d$2;->b:Lcom/chartboost/sdk/d;

    iget-object p2, p0, Lcom/chartboost/sdk/d$2;->a:Lcom/chartboost/sdk/Model/a;

    iget-object p2, p2, Lcom/chartboost/sdk/Model/a;->d:Ljava/lang/String;

    invoke-virtual {p1, p2}, Lcom/chartboost/sdk/d;->b(Ljava/lang/String;)V

    :cond_0
    return-void
.end method
