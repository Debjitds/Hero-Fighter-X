.class Lcom/chartboost/sdk/impl/ay$a;
.super Landroid/content/BroadcastReceiver;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chartboost/sdk/impl/ay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation


# instance fields
.field final synthetic a:Lcom/chartboost/sdk/impl/ay;


# direct methods
.method public constructor <init>(Lcom/chartboost/sdk/impl/ay;)V
    .locals 0

    iput-object p1, p0, Lcom/chartboost/sdk/impl/ay$a;->a:Lcom/chartboost/sdk/impl/ay;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 0

    invoke-static {}, Lcom/chartboost/sdk/impl/ay;->a()Lcom/chartboost/sdk/impl/ay;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/chartboost/sdk/impl/ay;->a(Landroid/content/Context;)V

    invoke-virtual {p2}, Lcom/chartboost/sdk/impl/ay;->notifyObservers()V

    return-void
.end method
