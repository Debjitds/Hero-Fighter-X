.class public Lcom/google/android/gms/internal/dy$a$a;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/internal/dy$a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation


# instance fields
.field final synthetic pJ:Lcom/google/android/gms/internal/dy$a;


# direct methods
.method public constructor <init>(Lcom/google/android/gms/internal/dy$a;)V
    .locals 0

    iput-object p1, p0, Lcom/google/android/gms/internal/dy$a$a;->pJ:Lcom/google/android/gms/internal/dy$a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 3

    iget-object v0, p0, Lcom/google/android/gms/internal/dy$a$a;->pJ:Lcom/google/android/gms/internal/dy$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/dy$a;->pI:Lcom/google/android/gms/internal/dy;

    invoke-static {v0}, Lcom/google/android/gms/internal/dy;->a(Lcom/google/android/gms/internal/dy;)Ljava/util/HashMap;

    move-result-object v0

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/google/android/gms/internal/dy$a$a;->pJ:Lcom/google/android/gms/internal/dy$a;

    invoke-static {v1, p2}, Lcom/google/android/gms/internal/dy$a;->a(Lcom/google/android/gms/internal/dy$a;Landroid/os/IBinder;)Landroid/os/IBinder;

    iget-object v1, p0, Lcom/google/android/gms/internal/dy$a$a;->pJ:Lcom/google/android/gms/internal/dy$a;

    invoke-static {v1, p1}, Lcom/google/android/gms/internal/dy$a;->a(Lcom/google/android/gms/internal/dy$a;Landroid/content/ComponentName;)Landroid/content/ComponentName;

    iget-object v1, p0, Lcom/google/android/gms/internal/dy$a$a;->pJ:Lcom/google/android/gms/internal/dy$a;

    invoke-static {v1}, Lcom/google/android/gms/internal/dy$a;->a(Lcom/google/android/gms/internal/dy$a;)Ljava/util/HashSet;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/gms/internal/dw$f;

    invoke-virtual {v2, p1, p2}, Lcom/google/android/gms/internal/dw$f;->onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/google/android/gms/internal/dy$a$a;->pJ:Lcom/google/android/gms/internal/dy$a;

    const/4 p2, 0x1

    invoke-static {p1, p2}, Lcom/google/android/gms/internal/dy$a;->a(Lcom/google/android/gms/internal/dy$a;I)I

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 3

    iget-object v0, p0, Lcom/google/android/gms/internal/dy$a$a;->pJ:Lcom/google/android/gms/internal/dy$a;

    iget-object v0, v0, Lcom/google/android/gms/internal/dy$a;->pI:Lcom/google/android/gms/internal/dy;

    invoke-static {v0}, Lcom/google/android/gms/internal/dy;->a(Lcom/google/android/gms/internal/dy;)Ljava/util/HashMap;

    move-result-object v0

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/google/android/gms/internal/dy$a$a;->pJ:Lcom/google/android/gms/internal/dy$a;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/google/android/gms/internal/dy$a;->a(Lcom/google/android/gms/internal/dy$a;Landroid/os/IBinder;)Landroid/os/IBinder;

    iget-object v1, p0, Lcom/google/android/gms/internal/dy$a$a;->pJ:Lcom/google/android/gms/internal/dy$a;

    invoke-static {v1, p1}, Lcom/google/android/gms/internal/dy$a;->a(Lcom/google/android/gms/internal/dy$a;Landroid/content/ComponentName;)Landroid/content/ComponentName;

    iget-object v1, p0, Lcom/google/android/gms/internal/dy$a$a;->pJ:Lcom/google/android/gms/internal/dy$a;

    invoke-static {v1}, Lcom/google/android/gms/internal/dy$a;->a(Lcom/google/android/gms/internal/dy$a;)Ljava/util/HashSet;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/gms/internal/dw$f;

    invoke-virtual {v2, p1}, Lcom/google/android/gms/internal/dw$f;->onServiceDisconnected(Landroid/content/ComponentName;)V

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/google/android/gms/internal/dy$a$a;->pJ:Lcom/google/android/gms/internal/dy$a;

    const/4 v1, 0x2

    invoke-static {p1, v1}, Lcom/google/android/gms/internal/dy$a;->a(Lcom/google/android/gms/internal/dy$a;I)I

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method
