.class Lcom/chartboost/sdk/d$3;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/chartboost/sdk/impl/az$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chartboost/sdk/d;->a(Lcom/chartboost/sdk/impl/az;Lcom/chartboost/sdk/Model/a;)V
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

    iput-object p1, p0, Lcom/chartboost/sdk/d$3;->b:Lcom/chartboost/sdk/d;

    iput-object p2, p0, Lcom/chartboost/sdk/d$3;->a:Lcom/chartboost/sdk/Model/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/chartboost/sdk/Libraries/e$a;Lcom/chartboost/sdk/impl/az;)V
    .locals 1

    iget-object p2, p0, Lcom/chartboost/sdk/d$3;->a:Lcom/chartboost/sdk/Model/a;

    const/4 v0, 0x0

    iput-boolean v0, p2, Lcom/chartboost/sdk/Model/a;->q:Z

    invoke-virtual {p1}, Lcom/chartboost/sdk/Libraries/e$a;->b()Z

    move-result p2

    if-nez p2, :cond_1

    const-string p2, "assets"

    invoke-virtual {p1, p2}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object p2

    invoke-virtual {p2}, Lcom/chartboost/sdk/Libraries/e$a;->b()Z

    move-result p2

    if-nez p2, :cond_0

    const-string p2, "interstitials"

    invoke-virtual {p1, p2}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object p2

    invoke-virtual {p2}, Lcom/chartboost/sdk/Libraries/e$a;->b()Z

    move-result p2

    if-nez p2, :cond_0

    goto :goto_0

    :cond_0
    iget-object p2, p0, Lcom/chartboost/sdk/d$3;->b:Lcom/chartboost/sdk/d;

    iget-object v0, p0, Lcom/chartboost/sdk/d$3;->a:Lcom/chartboost/sdk/Model/a;

    invoke-virtual {p2, v0, p1}, Lcom/chartboost/sdk/d;->a(Lcom/chartboost/sdk/Model/a;Lcom/chartboost/sdk/Libraries/e$a;)V

    return-void

    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/chartboost/sdk/d$3;->b:Lcom/chartboost/sdk/d;

    iget-object p2, p0, Lcom/chartboost/sdk/d$3;->a:Lcom/chartboost/sdk/Model/a;

    sget-object v0, Lcom/chartboost/sdk/Model/CBError$CBImpressionError;->NO_AD_FOUND:Lcom/chartboost/sdk/Model/CBError$CBImpressionError;

    invoke-virtual {p1, p2, v0}, Lcom/chartboost/sdk/d;->a(Lcom/chartboost/sdk/Model/a;Lcom/chartboost/sdk/Model/CBError$CBImpressionError;)V

    return-void
.end method

.method public a(Lcom/chartboost/sdk/Libraries/e$a;Lcom/chartboost/sdk/impl/az;Lcom/chartboost/sdk/Model/CBError;)V
    .locals 3

    iget-object p1, p0, Lcom/chartboost/sdk/d$3;->a:Lcom/chartboost/sdk/Model/a;

    const/4 v0, 0x0

    iput-boolean v0, p1, Lcom/chartboost/sdk/Model/a;->q:Z

    invoke-virtual {p2}, Lcom/chartboost/sdk/impl/az;->g()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3}, Lcom/chartboost/sdk/Model/CBError;->a()Lcom/chartboost/sdk/Model/CBError$a;

    move-result-object p2

    invoke-virtual {p2}, Lcom/chartboost/sdk/Model/CBError$a;->name()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3}, Lcom/chartboost/sdk/Model/CBError;->b()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {p3}, Lcom/chartboost/sdk/Model/CBError;->b()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const-string v1, ""

    :goto_0
    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/Object;

    aput-object p1, v2, v0

    const/4 p1, 0x1

    aput-object p2, v2, p1

    const/4 p1, 0x2

    aput-object v1, v2, p1

    const-string p1, "request %s failed with error %s: %s"

    invoke-static {p1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "network failure"

    invoke-static {p2, p1}, Lcom/chartboost/sdk/Libraries/CBLogging;->d(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/chartboost/sdk/d$3;->b:Lcom/chartboost/sdk/d;

    iget-object p2, p0, Lcom/chartboost/sdk/d$3;->a:Lcom/chartboost/sdk/Model/a;

    invoke-virtual {p3}, Lcom/chartboost/sdk/Model/CBError;->c()Lcom/chartboost/sdk/Model/CBError$CBImpressionError;

    move-result-object p3

    invoke-virtual {p1, p2, p3}, Lcom/chartboost/sdk/d;->a(Lcom/chartboost/sdk/Model/a;Lcom/chartboost/sdk/Model/CBError$CBImpressionError;)V

    return-void
.end method
