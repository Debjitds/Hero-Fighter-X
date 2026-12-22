.class final Lc/m/x/a/iab/h;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Ljava/util/List;

.field final synthetic b:Lc/m/x/a/iab/k;

.field final synthetic c:Landroid/os/Handler;

.field final synthetic d:Lc/m/x/a/iab/l;

.field final synthetic e:Lc/m/x/a/iab/d;


# direct methods
.method constructor <init>(Lc/m/x/a/iab/d;Ljava/util/List;Lc/m/x/a/iab/k;Landroid/os/Handler;)V
    .locals 0

    iput-object p1, p0, Lc/m/x/a/iab/h;->e:Lc/m/x/a/iab/d;

    iput-object p2, p0, Lc/m/x/a/iab/h;->a:Ljava/util/List;

    iput-object p3, p0, Lc/m/x/a/iab/h;->b:Lc/m/x/a/iab/k;

    iput-object p4, p0, Lc/m/x/a/iab/h;->c:Landroid/os/Handler;

    const/4 p1, 0x0

    iput-object p1, p0, Lc/m/x/a/iab/h;->d:Lc/m/x/a/iab/l;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 9

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p0, Lc/m/x/a/iab/h;->a:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lc/m/x/a/iab/r;

    :try_start_0
    iget-object v3, p0, Lc/m/x/a/iab/h;->e:Lc/m/x/a/iab/d;

    const-string v4, "consume"

    invoke-virtual {v3, v4}, Lc/m/x/a/iab/d;->b(Ljava/lang/String;)V

    iget-object v4, v2, Lc/m/x/a/iab/r;->a:Ljava/lang/String;

    const-string v5, "inapp"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4
    :try_end_0
    .catch Lc/m/x/a/iab/c; {:try_start_0 .. :try_end_0} :catch_1

    if-eqz v4, :cond_2

    :try_start_1
    iget-object v4, v2, Lc/m/x/a/iab/r;->h:Ljava/lang/String;

    iget-object v5, v2, Lc/m/x/a/iab/r;->d:Ljava/lang/String;

    if-eqz v4, :cond_1

    const-string v6, ""

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "Consuming sku: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ", token: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Lc/m/x/a/iab/d;->c(Ljava/lang/String;)V

    iget-object v6, v3, Lc/m/x/a/iab/d;->h:Lcom/android/vending/billing/IInAppBillingService;

    iget-object v7, v3, Lc/m/x/a/iab/d;->g:Landroid/content/Context;

    invoke-virtual {v7}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x3

    invoke-interface {v6, v8, v7, v4}, Lcom/android/vending/billing/IInAppBillingService;->b(ILjava/lang/String;Ljava/lang/String;)I

    move-result v4

    if-nez v4, :cond_0

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v6, "Successfully consumed sku: "

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lc/m/x/a/iab/d;->c(Ljava/lang/String;)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Lc/m/x/a/iab/c; {:try_start_1 .. :try_end_1} :catch_1

    :try_start_2
    new-instance v3, Lc/m/x/a/iab/p;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Successful consume of sku "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v2, Lc/m/x/a/iab/r;->d:Ljava/lang/String;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x0

    invoke-direct {v3, v4, v2}, Lc/m/x/a/iab/p;-><init>(ILjava/lang/String;)V

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_2
    .catch Lc/m/x/a/iab/c; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_0

    :cond_0
    :try_start_3
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "Error consuming consuming sku "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ". "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v4}, Lc/m/x/a/iab/d;->a(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Lc/m/x/a/iab/d;->c(Ljava/lang/String;)V

    new-instance v3, Lc/m/x/a/iab/c;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "Error consuming sku "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v3, v4, v5}, Lc/m/x/a/iab/c;-><init>(ILjava/lang/String;)V

    throw v3

    :cond_1
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v6, "Can\'t consume "

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ". No token."

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lc/m/x/a/iab/d;->d(Ljava/lang/String;)V

    new-instance v3, Lc/m/x/a/iab/c;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v6, "PurchaseInfo is missing token for sku: "

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/16 v5, -0x3ef

    invoke-direct {v3, v5, v4}, Lc/m/x/a/iab/c;-><init>(ILjava/lang/String;)V

    throw v3
    :try_end_3
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_3} :catch_0
    .catch Lc/m/x/a/iab/c; {:try_start_3 .. :try_end_3} :catch_1

    :catch_0
    move-exception v3

    :try_start_4
    new-instance v4, Lc/m/x/a/iab/c;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Remote exception while consuming. PurchaseInfo: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/16 v5, -0x3e9

    invoke-direct {v4, v5, v2, v3}, Lc/m/x/a/iab/c;-><init>(ILjava/lang/String;Ljava/lang/Exception;)V

    throw v4

    :cond_2
    new-instance v3, Lc/m/x/a/iab/c;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Items of type \'"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v2, Lc/m/x/a/iab/r;->a:Ljava/lang/String;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\' can\'t be consumed."

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/16 v4, -0x3f2

    invoke-direct {v3, v4, v2}, Lc/m/x/a/iab/c;-><init>(ILjava/lang/String;)V

    throw v3
    :try_end_4
    .catch Lc/m/x/a/iab/c; {:try_start_4 .. :try_end_4} :catch_1

    :catch_1
    move-exception v2

    invoke-virtual {v2}, Lc/m/x/a/iab/c;->a()Lc/m/x/a/iab/p;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    :cond_3
    iget-object v1, p0, Lc/m/x/a/iab/h;->e:Lc/m/x/a/iab/d;

    invoke-virtual {v1}, Lc/m/x/a/iab/d;->c()V

    iget-object v1, p0, Lc/m/x/a/iab/h;->b:Lc/m/x/a/iab/k;

    if-eqz v1, :cond_4

    iget-object v1, p0, Lc/m/x/a/iab/h;->c:Landroid/os/Handler;

    new-instance v2, Lc/m/x/a/iab/i;

    invoke-direct {v2, p0, v0}, Lc/m/x/a/iab/i;-><init>(Lc/m/x/a/iab/h;Ljava/util/List;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_4
    iget-object v1, p0, Lc/m/x/a/iab/h;->d:Lc/m/x/a/iab/l;

    if-eqz v1, :cond_5

    iget-object v1, p0, Lc/m/x/a/iab/h;->c:Landroid/os/Handler;

    new-instance v2, Lc/m/x/a/iab/j;

    invoke-direct {v2, p0, v0}, Lc/m/x/a/iab/j;-><init>(Lc/m/x/a/iab/h;Ljava/util/List;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_5
    return-void
.end method
