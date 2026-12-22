.class Lcom/chartboost/sdk/Libraries/j$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chartboost/sdk/Libraries/j;->a(Lcom/chartboost/sdk/Libraries/e$a;Ljava/lang/String;Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/chartboost/sdk/Libraries/e$a;

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Landroid/os/Bundle;

.field final synthetic d:Lcom/chartboost/sdk/Libraries/j;


# direct methods
.method constructor <init>(Lcom/chartboost/sdk/Libraries/j;Lcom/chartboost/sdk/Libraries/e$a;Ljava/lang/String;Landroid/os/Bundle;)V
    .locals 0

    iput-object p1, p0, Lcom/chartboost/sdk/Libraries/j$2;->d:Lcom/chartboost/sdk/Libraries/j;

    iput-object p2, p0, Lcom/chartboost/sdk/Libraries/j$2;->a:Lcom/chartboost/sdk/Libraries/e$a;

    iput-object p3, p0, Lcom/chartboost/sdk/Libraries/j$2;->b:Ljava/lang/String;

    iput-object p4, p0, Lcom/chartboost/sdk/Libraries/j$2;->c:Landroid/os/Bundle;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    iget-object v0, p0, Lcom/chartboost/sdk/Libraries/j$2;->a:Lcom/chartboost/sdk/Libraries/e$a;

    const-string v1, "checksum"

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chartboost/sdk/Libraries/j$2;->a:Lcom/chartboost/sdk/Libraries/e$a;

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/chartboost/sdk/Libraries/j$2;->a:Lcom/chartboost/sdk/Libraries/e$a;

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, ""

    :goto_0
    move-object v3, v0

    invoke-static {}, Lcom/chartboost/sdk/impl/bc;->a()Lcom/chartboost/sdk/impl/bc;

    move-result-object v1

    iget-object v2, p0, Lcom/chartboost/sdk/Libraries/j$2;->b:Ljava/lang/String;

    iget-object v0, p0, Lcom/chartboost/sdk/Libraries/j$2;->d:Lcom/chartboost/sdk/Libraries/j;

    invoke-static {v0}, Lcom/chartboost/sdk/Libraries/j;->b(Lcom/chartboost/sdk/Libraries/j;)Lcom/chartboost/sdk/impl/bc$b;

    move-result-object v4

    iget-object v0, p0, Lcom/chartboost/sdk/Libraries/j$2;->c:Landroid/os/Bundle;

    if-nez v0, :cond_1

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    :cond_1
    move-object v6, v0

    const/4 v5, 0x0

    invoke-virtual/range {v1 .. v6}, Lcom/chartboost/sdk/impl/bc;->a(Ljava/lang/String;Ljava/lang/String;Lcom/chartboost/sdk/impl/bc$b;Landroid/widget/ImageView;Landroid/os/Bundle;)V

    return-void
.end method
