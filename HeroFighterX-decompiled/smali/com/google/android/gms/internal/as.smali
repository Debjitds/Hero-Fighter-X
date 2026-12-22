.class public final Lcom/google/android/gms/internal/as;
.super Ljava/lang/Object;


# instance fields
.field private final ed:Lcom/google/android/gms/internal/bb;

.field private fA:Lcom/google/android/gms/internal/ax;

.field private final fw:Lcom/google/android/gms/internal/bz;

.field private final fx:Ljava/lang/Object;

.field private final fy:Lcom/google/android/gms/internal/au;

.field private fz:Z

.field private final mContext:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/google/android/gms/internal/bz;Lcom/google/android/gms/internal/bb;Lcom/google/android/gms/internal/au;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/google/android/gms/internal/as;->fx:Ljava/lang/Object;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/google/android/gms/internal/as;->fz:Z

    iput-object p1, p0, Lcom/google/android/gms/internal/as;->mContext:Landroid/content/Context;

    iput-object p2, p0, Lcom/google/android/gms/internal/as;->fw:Lcom/google/android/gms/internal/bz;

    iput-object p3, p0, Lcom/google/android/gms/internal/as;->ed:Lcom/google/android/gms/internal/bb;

    iput-object p4, p0, Lcom/google/android/gms/internal/as;->fy:Lcom/google/android/gms/internal/au;

    return-void
.end method


# virtual methods
.method public a(JJ)Lcom/google/android/gms/internal/ay;
    .locals 12

    const-string v0, "Starting mediation."

    invoke-static {v0}, Lcom/google/android/gms/internal/ct;->r(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/google/android/gms/internal/as;->fy:Lcom/google/android/gms/internal/au;

    iget-object v0, v0, Lcom/google/android/gms/internal/au;->fI:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v7, v1

    check-cast v7, Lcom/google/android/gms/internal/at;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Trying mediation network: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v7, Lcom/google/android/gms/internal/at;->fD:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/google/android/gms/internal/ct;->t(Ljava/lang/String;)V

    iget-object v1, v7, Lcom/google/android/gms/internal/at;->fE:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Ljava/lang/String;

    iget-object v11, p0, Lcom/google/android/gms/internal/as;->fx:Ljava/lang/Object;

    monitor-enter v11

    :try_start_0
    iget-boolean v2, p0, Lcom/google/android/gms/internal/as;->fz:Z

    if-eqz v2, :cond_1

    new-instance p1, Lcom/google/android/gms/internal/ay;

    const/4 p2, -0x1

    invoke-direct {p1, p2}, Lcom/google/android/gms/internal/ay;-><init>(I)V

    monitor-exit v11

    return-object p1

    :cond_1
    new-instance v2, Lcom/google/android/gms/internal/ax;

    iget-object v3, p0, Lcom/google/android/gms/internal/as;->mContext:Landroid/content/Context;

    iget-object v5, p0, Lcom/google/android/gms/internal/as;->ed:Lcom/google/android/gms/internal/bb;

    iget-object v6, p0, Lcom/google/android/gms/internal/as;->fy:Lcom/google/android/gms/internal/au;

    iget-object v8, p0, Lcom/google/android/gms/internal/as;->fw:Lcom/google/android/gms/internal/bz;

    iget-object v8, v8, Lcom/google/android/gms/internal/bz;->hr:Lcom/google/android/gms/internal/v;

    iget-object v9, p0, Lcom/google/android/gms/internal/as;->fw:Lcom/google/android/gms/internal/bz;

    iget-object v9, v9, Lcom/google/android/gms/internal/bz;->em:Lcom/google/android/gms/internal/x;

    iget-object v10, p0, Lcom/google/android/gms/internal/as;->fw:Lcom/google/android/gms/internal/bz;

    iget-object v10, v10, Lcom/google/android/gms/internal/bz;->ej:Lcom/google/android/gms/internal/cu;

    invoke-direct/range {v2 .. v10}, Lcom/google/android/gms/internal/ax;-><init>(Landroid/content/Context;Ljava/lang/String;Lcom/google/android/gms/internal/bb;Lcom/google/android/gms/internal/au;Lcom/google/android/gms/internal/at;Lcom/google/android/gms/internal/v;Lcom/google/android/gms/internal/x;Lcom/google/android/gms/internal/cu;)V

    iput-object v2, p0, Lcom/google/android/gms/internal/as;->fA:Lcom/google/android/gms/internal/ax;

    monitor-exit v11
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-wide v3, p3

    invoke-virtual {v2, p1, p2, v3, v4}, Lcom/google/android/gms/internal/ax;->b(JJ)Lcom/google/android/gms/internal/ay;

    move-result-object v2

    iget v5, v2, Lcom/google/android/gms/internal/ay;->ga:I

    if-nez v5, :cond_2

    const-string p1, "Adapter succeeded."

    invoke-static {p1}, Lcom/google/android/gms/internal/ct;->r(Ljava/lang/String;)V

    return-object v2

    :cond_2
    iget-object v5, v2, Lcom/google/android/gms/internal/ay;->gc:Lcom/google/android/gms/internal/bc;

    if-eqz v5, :cond_0

    sget-object v5, Lcom/google/android/gms/internal/cs;->iI:Landroid/os/Handler;

    new-instance v6, Lcom/google/android/gms/internal/as$1;

    invoke-direct {v6, p0, v2}, Lcom/google/android/gms/internal/as$1;-><init>(Lcom/google/android/gms/internal/as;Lcom/google/android/gms/internal/ay;)V

    invoke-virtual {v5, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_1

    :catchall_0
    move-exception v0

    move-object p1, v0

    :try_start_1
    monitor-exit v11
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1

    :cond_3
    move-wide v3, p3

    goto :goto_0

    :cond_4
    new-instance p1, Lcom/google/android/gms/internal/ay;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Lcom/google/android/gms/internal/ay;-><init>(I)V

    return-object p1
.end method

.method public cancel()V
    .locals 2

    iget-object v0, p0, Lcom/google/android/gms/internal/as;->fx:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x1

    :try_start_0
    iput-boolean v1, p0, Lcom/google/android/gms/internal/as;->fz:Z

    iget-object v1, p0, Lcom/google/android/gms/internal/as;->fA:Lcom/google/android/gms/internal/ax;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/google/android/gms/internal/ax;->cancel()V

    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method
