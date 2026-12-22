.class Lcom/chartboost/sdk/impl/bl$2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnCancelListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chartboost/sdk/impl/bl;-><init>(Landroid/content/Context;Landroid/os/Bundle;Lcom/chartboost/sdk/impl/bl$b;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/chartboost/sdk/impl/bl;


# direct methods
.method constructor <init>(Lcom/chartboost/sdk/impl/bl;)V
    .locals 0

    iput-object p1, p0, Lcom/chartboost/sdk/impl/bl$2;->a:Lcom/chartboost/sdk/impl/bl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancel(Landroid/content/DialogInterface;)V
    .locals 1

    iget-object p1, p0, Lcom/chartboost/sdk/impl/bl$2;->a:Lcom/chartboost/sdk/impl/bl;

    invoke-static {p1}, Lcom/chartboost/sdk/impl/bl;->a(Lcom/chartboost/sdk/impl/bl;)Lcom/chartboost/sdk/impl/bl$b;

    move-result-object p1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/bl$2;->a:Lcom/chartboost/sdk/impl/bl;

    invoke-virtual {p1, v0}, Lcom/chartboost/sdk/impl/bl$b;->a(Lcom/chartboost/sdk/impl/bl;)V

    return-void
.end method
