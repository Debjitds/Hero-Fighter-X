.class final Lcom/milkmangames/extensions/android/coremobile/g;
.super Ljava/lang/Object;

# interfaces
.implements Lc/m/x/a/cm/q;


# instance fields
.field final synthetic a:Lcom/milkmangames/extensions/android/coremobile/c;


# direct methods
.method constructor <init>(Lcom/milkmangames/extensions/android/coremobile/c;)V
    .locals 0

    iput-object p1, p0, Lcom/milkmangames/extensions/android/coremobile/g;->a:Lcom/milkmangames/extensions/android/coremobile/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 2

    sget-object v0, Lcom/milkmangames/extensions/android/coremobile/c;->a:Ljava/lang/String;

    const-string v1, "Stop."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    invoke-static {v0}, Lcom/milkmangames/extensions/android/coremobile/c;->a(Z)Z

    iget-object v0, p0, Lcom/milkmangames/extensions/android/coremobile/g;->a:Lcom/milkmangames/extensions/android/coremobile/c;

    invoke-static {v0}, Lcom/milkmangames/extensions/android/coremobile/c;->c(Lcom/milkmangames/extensions/android/coremobile/c;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "Stop action: unregister sensors."

    invoke-static {v0}, Lcom/milkmangames/extensions/android/coremobile/c;->b(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/milkmangames/extensions/android/coremobile/g;->a:Lcom/milkmangames/extensions/android/coremobile/c;

    invoke-static {v0}, Lcom/milkmangames/extensions/android/coremobile/c;->d(Lcom/milkmangames/extensions/android/coremobile/c;)V

    return-void

    :cond_0
    const-string v0, "Stop action: sensors disabled."

    invoke-static {v0}, Lcom/milkmangames/extensions/android/coremobile/c;->b(Ljava/lang/String;)V

    return-void
.end method

.method public final b()V
    .locals 2

    sget-object v0, Lcom/milkmangames/extensions/android/coremobile/c;->a:Ljava/lang/String;

    const-string v1, "Start."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x1

    invoke-static {v0}, Lcom/milkmangames/extensions/android/coremobile/c;->a(Z)Z

    iget-object v0, p0, Lcom/milkmangames/extensions/android/coremobile/g;->a:Lcom/milkmangames/extensions/android/coremobile/c;

    invoke-static {v0}, Lcom/milkmangames/extensions/android/coremobile/c;->c(Lcom/milkmangames/extensions/android/coremobile/c;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "Start action: register sensors."

    invoke-static {v0}, Lcom/milkmangames/extensions/android/coremobile/c;->b(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/milkmangames/extensions/android/coremobile/g;->a:Lcom/milkmangames/extensions/android/coremobile/c;

    invoke-static {v0}, Lcom/milkmangames/extensions/android/coremobile/c;->e(Lcom/milkmangames/extensions/android/coremobile/c;)V

    return-void

    :cond_0
    const-string v0, "Start action: sensors disabled."

    invoke-static {v0}, Lcom/milkmangames/extensions/android/coremobile/c;->b(Ljava/lang/String;)V

    return-void
.end method

.method public final c()V
    .locals 2

    sget-object v0, Lcom/milkmangames/extensions/android/coremobile/c;->a:Ljava/lang/String;

    const-string v1, "Resume."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public final d()V
    .locals 2

    sget-object v0, Lcom/milkmangames/extensions/android/coremobile/c;->a:Ljava/lang/String;

    const-string v1, "Restart."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x1

    invoke-static {v0}, Lcom/milkmangames/extensions/android/coremobile/c;->a(Z)Z

    iget-object v0, p0, Lcom/milkmangames/extensions/android/coremobile/g;->a:Lcom/milkmangames/extensions/android/coremobile/c;

    invoke-static {v0}, Lcom/milkmangames/extensions/android/coremobile/c;->c(Lcom/milkmangames/extensions/android/coremobile/c;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "Restart action: register sensors."

    invoke-static {v0}, Lcom/milkmangames/extensions/android/coremobile/c;->b(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/milkmangames/extensions/android/coremobile/g;->a:Lcom/milkmangames/extensions/android/coremobile/c;

    invoke-static {v0}, Lcom/milkmangames/extensions/android/coremobile/c;->e(Lcom/milkmangames/extensions/android/coremobile/c;)V

    goto :goto_0

    :cond_0
    const-string v0, "Restart action: sensors disabled."

    invoke-static {v0}, Lcom/milkmangames/extensions/android/coremobile/c;->b(Ljava/lang/String;)V

    :goto_0
    iget-object v0, p0, Lcom/milkmangames/extensions/android/coremobile/g;->a:Lcom/milkmangames/extensions/android/coremobile/c;

    invoke-virtual {v0}, Lcom/milkmangames/extensions/android/coremobile/c;->a()V

    return-void
.end method

.method public final e()V
    .locals 2

    sget-object v0, Lcom/milkmangames/extensions/android/coremobile/c;->a:Ljava/lang/String;

    const-string v1, "Pause."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/milkmangames/extensions/android/coremobile/g;->a:Lcom/milkmangames/extensions/android/coremobile/c;

    invoke-static {v0}, Lcom/milkmangames/extensions/android/coremobile/c;->c(Lcom/milkmangames/extensions/android/coremobile/c;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "Pause action: unregister sensors."

    invoke-static {v0}, Lcom/milkmangames/extensions/android/coremobile/c;->b(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/milkmangames/extensions/android/coremobile/g;->a:Lcom/milkmangames/extensions/android/coremobile/c;

    invoke-static {v0}, Lcom/milkmangames/extensions/android/coremobile/c;->d(Lcom/milkmangames/extensions/android/coremobile/c;)V

    return-void

    :cond_0
    const-string v0, "Pause action: sensors disabled."

    invoke-static {v0}, Lcom/milkmangames/extensions/android/coremobile/c;->b(Ljava/lang/String;)V

    return-void
.end method

.method public final f()V
    .locals 2

    sget-object v0, Lcom/milkmangames/extensions/android/coremobile/c;->a:Ljava/lang/String;

    const-string v1, "Destroy."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
