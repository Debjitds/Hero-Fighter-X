.class final Lc/m/x/a/iab/e;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/ServiceConnection;


# instance fields
.field final synthetic a:Lc/m/x/a/iab/n;

.field final synthetic b:Lc/m/x/a/iab/d;


# direct methods
.method constructor <init>(Lc/m/x/a/iab/d;Lc/m/x/a/iab/n;)V
    .locals 0

    iput-object p1, p0, Lc/m/x/a/iab/e;->b:Lc/m/x/a/iab/d;

    iput-object p2, p0, Lc/m/x/a/iab/e;->a:Lc/m/x/a/iab/n;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 4

    iget-object p1, p0, Lc/m/x/a/iab/e;->b:Lc/m/x/a/iab/d;

    const-string v0, "Billing service connected."

    invoke-virtual {p1, v0}, Lc/m/x/a/iab/d;->c(Ljava/lang/String;)V

    iget-object p1, p0, Lc/m/x/a/iab/e;->b:Lc/m/x/a/iab/d;

    invoke-static {p2}, Lcom/android/vending/billing/IInAppBillingService$Stub;->a(Landroid/os/IBinder;)Lcom/android/vending/billing/IInAppBillingService;

    move-result-object p2

    iput-object p2, p1, Lc/m/x/a/iab/d;->h:Lcom/android/vending/billing/IInAppBillingService;

    iget-object p1, p0, Lc/m/x/a/iab/e;->b:Lc/m/x/a/iab/d;

    iget-object p1, p1, Lc/m/x/a/iab/d;->g:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    :try_start_0
    iget-object p2, p0, Lc/m/x/a/iab/e;->b:Lc/m/x/a/iab/d;

    const-string v0, "Checking for in-app billing 3 support."

    invoke-virtual {p2, v0}, Lc/m/x/a/iab/d;->c(Ljava/lang/String;)V

    iget-object p2, p0, Lc/m/x/a/iab/e;->b:Lc/m/x/a/iab/d;

    iget-object p2, p2, Lc/m/x/a/iab/d;->h:Lcom/android/vending/billing/IInAppBillingService;

    const-string v0, "inapp"

    const/4 v1, 0x3

    invoke-interface {p2, v1, p1, v0}, Lcom/android/vending/billing/IInAppBillingService;->a(ILjava/lang/String;Ljava/lang/String;)I

    move-result p2

    const/4 v0, 0x0

    if-eqz p2, :cond_1

    iget-object p1, p0, Lc/m/x/a/iab/e;->a:Lc/m/x/a/iab/n;

    if-eqz p1, :cond_0

    new-instance v1, Lc/m/x/a/iab/p;

    const-string v2, "Error checking for billing v3 support."

    invoke-direct {v1, p2, v2}, Lc/m/x/a/iab/p;-><init>(ILjava/lang/String;)V

    invoke-interface {p1, v1}, Lc/m/x/a/iab/n;->a(Lc/m/x/a/iab/p;)V

    :cond_0
    iget-object p1, p0, Lc/m/x/a/iab/e;->b:Lc/m/x/a/iab/d;

    iput-boolean v0, p1, Lc/m/x/a/iab/d;->d:Z

    return-void

    :cond_1
    iget-object p2, p0, Lc/m/x/a/iab/e;->b:Lc/m/x/a/iab/d;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "In-app billing version 3 supported for "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Lc/m/x/a/iab/d;->c(Ljava/lang/String;)V

    iget-object p2, p0, Lc/m/x/a/iab/e;->b:Lc/m/x/a/iab/d;

    iget-object p2, p2, Lc/m/x/a/iab/d;->h:Lcom/android/vending/billing/IInAppBillingService;

    const-string v2, "subs"

    invoke-interface {p2, v1, p1, v2}, Lcom/android/vending/billing/IInAppBillingService;->a(ILjava/lang/String;Ljava/lang/String;)I

    move-result p1

    const/4 p2, 0x1

    if-nez p1, :cond_2

    iget-object p1, p0, Lc/m/x/a/iab/e;->b:Lc/m/x/a/iab/d;

    const-string v1, "Subscriptions AVAILABLE."

    invoke-virtual {p1, v1}, Lc/m/x/a/iab/d;->c(Ljava/lang/String;)V

    iget-object p1, p0, Lc/m/x/a/iab/e;->b:Lc/m/x/a/iab/d;

    iput-boolean p2, p1, Lc/m/x/a/iab/d;->d:Z

    goto :goto_0

    :cond_2
    iget-object v1, p0, Lc/m/x/a/iab/e;->b:Lc/m/x/a/iab/d;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Subscriptions NOT AVAILABLE. Response: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Lc/m/x/a/iab/d;->c(Ljava/lang/String;)V

    :goto_0
    iget-object p1, p0, Lc/m/x/a/iab/e;->b:Lc/m/x/a/iab/d;

    iput-boolean p2, p1, Lc/m/x/a/iab/d;->c:Z
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    iget-object p1, p0, Lc/m/x/a/iab/e;->a:Lc/m/x/a/iab/n;

    if-eqz p1, :cond_4

    new-instance p2, Lc/m/x/a/iab/p;

    const-string v1, "Setup successful."

    invoke-direct {p2, v0, v1}, Lc/m/x/a/iab/p;-><init>(ILjava/lang/String;)V

    invoke-interface {p1, p2}, Lc/m/x/a/iab/n;->a(Lc/m/x/a/iab/p;)V

    return-void

    :catch_0
    move-exception p1

    iget-object p2, p0, Lc/m/x/a/iab/e;->a:Lc/m/x/a/iab/n;

    if-eqz p2, :cond_3

    new-instance v0, Lc/m/x/a/iab/p;

    const/16 v1, -0x3e9

    const-string v2, "RemoteException while setting up in-app billing."

    invoke-direct {v0, v1, v2}, Lc/m/x/a/iab/p;-><init>(ILjava/lang/String;)V

    invoke-interface {p2, v0}, Lc/m/x/a/iab/n;->a(Lc/m/x/a/iab/p;)V

    :cond_3
    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    :cond_4
    return-void
.end method

.method public final onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 1

    iget-object p1, p0, Lc/m/x/a/iab/e;->b:Lc/m/x/a/iab/d;

    const-string v0, "Billing service disconnected."

    invoke-virtual {p1, v0}, Lc/m/x/a/iab/d;->c(Ljava/lang/String;)V

    iget-object p1, p0, Lc/m/x/a/iab/e;->b:Lc/m/x/a/iab/d;

    const/4 v0, 0x0

    iput-object v0, p1, Lc/m/x/a/iab/d;->h:Lcom/android/vending/billing/IInAppBillingService;

    return-void
.end method
