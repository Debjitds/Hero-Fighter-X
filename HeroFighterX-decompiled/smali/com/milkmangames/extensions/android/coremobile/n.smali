.class final Lcom/milkmangames/extensions/android/coremobile/n;
.super Landroid/content/BroadcastReceiver;


# instance fields
.field final synthetic a:Lcom/milkmangames/extensions/android/coremobile/c;


# direct methods
.method constructor <init>(Lcom/milkmangames/extensions/android/coremobile/c;)V
    .locals 0

    iput-object p1, p0, Lcom/milkmangames/extensions/android/coremobile/n;->a:Lcom/milkmangames/extensions/android/coremobile/c;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public final onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2

    iget-object p1, p0, Lcom/milkmangames/extensions/android/coremobile/n;->a:Lcom/milkmangames/extensions/android/coremobile/c;

    invoke-static {p1}, Lcom/milkmangames/extensions/android/coremobile/c;->a(Lcom/milkmangames/extensions/android/coremobile/c;)Z

    move-result p1

    iget-object p2, p0, Lcom/milkmangames/extensions/android/coremobile/n;->a:Lcom/milkmangames/extensions/android/coremobile/c;

    invoke-static {p2}, Lcom/milkmangames/extensions/android/coremobile/c;->b(Lcom/milkmangames/extensions/android/coremobile/c;)Z

    move-result p2

    if-ne p1, p2, :cond_0

    return-void

    :cond_0
    iget-object p2, p0, Lcom/milkmangames/extensions/android/coremobile/n;->a:Lcom/milkmangames/extensions/android/coremobile/c;

    if-eqz p1, :cond_1

    const-string v0, "true"

    goto :goto_0

    :cond_1
    const-string v0, "false"

    :goto_0
    const-string v1, "NETWORK_REACHABILITY_CHANGED"

    invoke-static {p2, v1, v0}, Lcom/milkmangames/extensions/android/coremobile/c;->a(Lcom/milkmangames/extensions/android/coremobile/c;Ljava/lang/String;Ljava/lang/String;)V

    iget-object p2, p0, Lcom/milkmangames/extensions/android/coremobile/n;->a:Lcom/milkmangames/extensions/android/coremobile/c;

    invoke-static {p2, p1}, Lcom/milkmangames/extensions/android/coremobile/c;->a(Lcom/milkmangames/extensions/android/coremobile/c;Z)Z

    return-void
.end method
