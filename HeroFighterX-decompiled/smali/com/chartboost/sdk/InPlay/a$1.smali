.class Lcom/chartboost/sdk/InPlay/a$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/chartboost/sdk/impl/az$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chartboost/sdk/InPlay/a;->a(Ljava/lang/String;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Z

.field final synthetic c:Lcom/chartboost/sdk/InPlay/a;


# direct methods
.method constructor <init>(Lcom/chartboost/sdk/InPlay/a;Ljava/lang/String;Z)V
    .locals 0

    iput-object p1, p0, Lcom/chartboost/sdk/InPlay/a$1;->c:Lcom/chartboost/sdk/InPlay/a;

    iput-object p2, p0, Lcom/chartboost/sdk/InPlay/a$1;->a:Ljava/lang/String;

    iput-boolean p3, p0, Lcom/chartboost/sdk/InPlay/a$1;->b:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/chartboost/sdk/Libraries/e$a;Lcom/chartboost/sdk/impl/az;)V
    .locals 9

    const/4 p2, 0x0

    invoke-static {p2}, Lcom/chartboost/sdk/InPlay/a;->a(Z)Z

    invoke-virtual {p1}, Lcom/chartboost/sdk/Libraries/e$a;->c()Z

    move-result p2

    if-eqz p2, :cond_2

    new-instance p2, Lcom/chartboost/sdk/InPlay/CBInPlay;

    invoke-direct {p2}, Lcom/chartboost/sdk/InPlay/CBInPlay;-><init>()V

    invoke-virtual {p2, p1}, Lcom/chartboost/sdk/InPlay/CBInPlay;->a(Lcom/chartboost/sdk/Libraries/e$a;)V

    const-string v0, "name"

    invoke-virtual {p1, v0}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/chartboost/sdk/InPlay/CBInPlay;->b(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/chartboost/sdk/InPlay/a$1;->a:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/chartboost/sdk/InPlay/a$1;->a:Ljava/lang/String;

    invoke-virtual {p2, v0}, Lcom/chartboost/sdk/InPlay/CBInPlay;->a(Ljava/lang/String;)V

    :cond_0
    const-string v0, "icons"

    invoke-virtual {p1, v0}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chartboost/sdk/Libraries/e$a;->c()Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "lg"

    invoke-virtual {p1, v0}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    invoke-virtual {p1, v0}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {}, Lcom/chartboost/sdk/InPlay/a;->c()Ljava/util/LinkedHashMap;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_1

    new-instance v4, Lcom/chartboost/sdk/InPlay/a$b;

    iget-object p1, p0, Lcom/chartboost/sdk/InPlay/a$1;->c:Lcom/chartboost/sdk/InPlay/a;

    const/4 v0, 0x0

    invoke-direct {v4, p1, v0}, Lcom/chartboost/sdk/InPlay/a$b;-><init>(Lcom/chartboost/sdk/InPlay/a;Lcom/chartboost/sdk/InPlay/a$1;)V

    new-instance v8, Lcom/chartboost/sdk/InPlay/a$a;

    iget-object p1, p0, Lcom/chartboost/sdk/InPlay/a$1;->c:Lcom/chartboost/sdk/InPlay/a;

    invoke-direct {v8, p1, v0}, Lcom/chartboost/sdk/InPlay/a$a;-><init>(Lcom/chartboost/sdk/InPlay/a;Lcom/chartboost/sdk/InPlay/a$1;)V

    iput-object p2, v4, Lcom/chartboost/sdk/InPlay/a$b;->c:Lcom/chartboost/sdk/InPlay/CBInPlay;

    iput-object v3, v4, Lcom/chartboost/sdk/InPlay/a$b;->b:Ljava/lang/String;

    iget-boolean p1, p0, Lcom/chartboost/sdk/InPlay/a$1;->b:Z

    iput-boolean p1, v4, Lcom/chartboost/sdk/InPlay/a$b;->a:Z

    new-instance v2, Lcom/chartboost/sdk/impl/ab;

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v5, 0x0

    invoke-direct/range {v2 .. v8}, Lcom/chartboost/sdk/impl/ab;-><init>(Ljava/lang/String;Lcom/chartboost/sdk/impl/n$b;IILandroid/graphics/Bitmap$Config;Lcom/chartboost/sdk/impl/n$a;)V

    invoke-static {}, Lcom/chartboost/sdk/b;->y()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/chartboost/sdk/impl/ba;->a(Landroid/content/Context;)Lcom/chartboost/sdk/impl/ba;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chartboost/sdk/impl/ba;->a()Lcom/chartboost/sdk/impl/m;

    move-result-object p1

    invoke-virtual {p1, v2}, Lcom/chartboost/sdk/impl/m;->a(Lcom/chartboost/sdk/impl/l;)Lcom/chartboost/sdk/impl/l;

    return-void

    :cond_1
    iget-object p1, p0, Lcom/chartboost/sdk/InPlay/a$1;->c:Lcom/chartboost/sdk/InPlay/a;

    const/4 v0, 0x1

    invoke-static {p1, p2, v3, v0}, Lcom/chartboost/sdk/InPlay/a;->a(Lcom/chartboost/sdk/InPlay/a;Lcom/chartboost/sdk/InPlay/CBInPlay;Ljava/lang/String;Z)V

    :cond_2
    return-void
.end method

.method public a(Lcom/chartboost/sdk/Libraries/e$a;Lcom/chartboost/sdk/impl/az;Lcom/chartboost/sdk/Model/CBError;)V
    .locals 1

    invoke-static {}, Lcom/chartboost/sdk/InPlay/a;->d()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "InPlay cache call failed"

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/chartboost/sdk/Libraries/CBLogging;->b(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p1, 0x0

    invoke-static {p1}, Lcom/chartboost/sdk/InPlay/a;->a(Z)Z

    invoke-static {}, Lcom/chartboost/sdk/b;->g()Lcom/chartboost/sdk/a;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-static {}, Lcom/chartboost/sdk/b;->g()Lcom/chartboost/sdk/a;

    move-result-object p1

    iget-object p2, p0, Lcom/chartboost/sdk/InPlay/a$1;->a:Ljava/lang/String;

    if-eqz p3, :cond_0

    invoke-virtual {p3}, Lcom/chartboost/sdk/Model/CBError;->c()Lcom/chartboost/sdk/Model/CBError$CBImpressionError;

    move-result-object p3

    goto :goto_0

    :cond_0
    const/4 p3, 0x0

    :goto_0
    invoke-interface {p1, p2, p3}, Lcom/chartboost/sdk/a;->didFailToLoadInPlay(Ljava/lang/String;Lcom/chartboost/sdk/Model/CBError$CBImpressionError;)V

    :cond_1
    return-void
.end method
