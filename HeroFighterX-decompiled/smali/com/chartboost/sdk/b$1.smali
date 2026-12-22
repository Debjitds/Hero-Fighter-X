.class final Lcom/chartboost/sdk/b$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/chartboost/sdk/impl/az$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chartboost/sdk/b;->a(Lcom/chartboost/sdk/b$a;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/chartboost/sdk/b$a;


# direct methods
.method constructor <init>(Lcom/chartboost/sdk/b$a;)V
    .locals 0

    iput-object p1, p0, Lcom/chartboost/sdk/b$1;->a:Lcom/chartboost/sdk/b$a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/chartboost/sdk/Libraries/e$a;Lcom/chartboost/sdk/impl/az;)V
    .locals 0

    if-eqz p1, :cond_0

    const-string p2, "response"

    invoke-virtual {p1, p2}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object p1

    invoke-static {p1}, Lcom/chartboost/sdk/b;->a(Lcom/chartboost/sdk/Libraries/e$a;)V

    :cond_0
    iget-object p1, p0, Lcom/chartboost/sdk/b$1;->a:Lcom/chartboost/sdk/b$a;

    if-eqz p1, :cond_1

    invoke-interface {p1}, Lcom/chartboost/sdk/b$a;->a()V

    :cond_1
    return-void
.end method

.method public a(Lcom/chartboost/sdk/Libraries/e$a;Lcom/chartboost/sdk/impl/az;Lcom/chartboost/sdk/Model/CBError;)V
    .locals 0

    iget-object p1, p0, Lcom/chartboost/sdk/b$1;->a:Lcom/chartboost/sdk/b$a;

    if-eqz p1, :cond_0

    invoke-interface {p1}, Lcom/chartboost/sdk/b$a;->a()V

    :cond_0
    return-void
.end method
