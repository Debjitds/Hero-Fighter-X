.class public Lcom/chartboost/sdk/impl/a;
.super Lcom/chartboost/sdk/impl/s;


# instance fields
.field private b:Landroid/content/Intent;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/chartboost/sdk/impl/s;-><init>()V

    return-void
.end method

.method public constructor <init>(Lcom/chartboost/sdk/impl/i;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/chartboost/sdk/impl/s;-><init>(Lcom/chartboost/sdk/impl/i;)V

    return-void
.end method


# virtual methods
.method public getMessage()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/a;->b:Landroid/content/Intent;

    if-eqz v0, :cond_0

    const-string v0, "User needs to (re)enter credentials."

    return-object v0

    :cond_0
    invoke-super {p0}, Lcom/chartboost/sdk/impl/s;->getMessage()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
