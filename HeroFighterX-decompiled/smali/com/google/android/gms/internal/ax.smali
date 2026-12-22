.class public final Lcom/google/android/gms/internal/ax;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/internal/ay$a;


# instance fields
.field private final ed:Lcom/google/android/gms/internal/bb;

.field private final eq:Lcom/google/android/gms/internal/v;

.field private final fR:Ljava/lang/String;

.field private final fS:J

.field private final fT:Lcom/google/android/gms/internal/at;

.field private final fU:Lcom/google/android/gms/internal/x;

.field private final fV:Lcom/google/android/gms/internal/cu;

.field private fW:Lcom/google/android/gms/internal/bc;

.field private fX:I

.field private final fx:Ljava/lang/Object;

.field private final mContext:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Lcom/google/android/gms/internal/bb;Lcom/google/android/gms/internal/au;Lcom/google/android/gms/internal/at;Lcom/google/android/gms/internal/v;Lcom/google/android/gms/internal/x;Lcom/google/android/gms/internal/cu;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/google/android/gms/internal/ax;->fx:Ljava/lang/Object;

    const/4 v0, -0x2

    iput v0, p0, Lcom/google/android/gms/internal/ax;->fX:I

    iput-object p1, p0, Lcom/google/android/gms/internal/ax;->mContext:Landroid/content/Context;

    iput-object p2, p0, Lcom/google/android/gms/internal/ax;->fR:Ljava/lang/String;

    iput-object p3, p0, Lcom/google/android/gms/internal/ax;->ed:Lcom/google/android/gms/internal/bb;

    iget-wide p1, p4, Lcom/google/android/gms/internal/au;->fJ:J

    const-wide/16 v0, -0x1

    cmp-long p3, p1, v0

    if-eqz p3, :cond_0

    iget-wide p1, p4, Lcom/google/android/gms/internal/au;->fJ:J

    goto :goto_0

    :cond_0
    const-wide/16 p1, 0x2710

    :goto_0
    iput-wide p1, p0, Lcom/google/android/gms/internal/ax;->fS:J

    iput-object p5, p0, Lcom/google/android/gms/internal/ax;->fT:Lcom/google/android/gms/internal/at;

    iput-object p6, p0, Lcom/google/android/gms/internal/ax;->eq:Lcom/google/android/gms/internal/v;

    iput-object p7, p0, Lcom/google/android/gms/internal/ax;->fU:Lcom/google/android/gms/internal/x;

    iput-object p8, p0, Lcom/google/android/gms/internal/ax;->fV:Lcom/google/android/gms/internal/cu;

    return-void
.end method

.method private V()Lcom/google/android/gms/internal/bc;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Instantiating mediation adapter: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/google/android/gms/internal/ax;->fR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/gms/internal/ct;->t(Ljava/lang/String;)V

    :try_start_0
    iget-object v0, p0, Lcom/google/android/gms/internal/ax;->ed:Lcom/google/android/gms/internal/bb;

    iget-object v1, p0, Lcom/google/android/gms/internal/ax;->fR:Ljava/lang/String;

    invoke-interface {v0, v1}, Lcom/google/android/gms/internal/bb;->l(Ljava/lang/String;)Lcom/google/android/gms/internal/bc;

    move-result-object v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Could not instantiate mediation adapter: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/google/android/gms/internal/ax;->fR:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Lcom/google/android/gms/internal/ct;->a(Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 v0, 0x0

    return-object v0
.end method

.method static synthetic a(Lcom/google/android/gms/internal/ax;Lcom/google/android/gms/internal/bc;)Lcom/google/android/gms/internal/bc;
    .locals 0

    iput-object p1, p0, Lcom/google/android/gms/internal/ax;->fW:Lcom/google/android/gms/internal/bc;

    return-object p1
.end method

.method static synthetic a(Lcom/google/android/gms/internal/ax;)Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lcom/google/android/gms/internal/ax;->fx:Ljava/lang/Object;

    return-object p0
.end method

.method private a(JJJJ)V
    .locals 2

    :goto_0
    iget v0, p0, Lcom/google/android/gms/internal/ax;->fX:I

    const/4 v1, -0x2

    if-eq v0, v1, :cond_0

    return-void

    :cond_0
    invoke-direct/range {p0 .. p8}, Lcom/google/android/gms/internal/ax;->b(JJJJ)V

    goto :goto_0
.end method

.method private a(Lcom/google/android/gms/internal/aw;)V
    .locals 7

    :try_start_0
    iget-object v0, p0, Lcom/google/android/gms/internal/ax;->fV:Lcom/google/android/gms/internal/cu;

    iget v0, v0, Lcom/google/android/gms/internal/cu;->iL:I

    const v1, 0x3e8fa0

    if-ge v0, v1, :cond_1

    iget-object v0, p0, Lcom/google/android/gms/internal/ax;->fU:Lcom/google/android/gms/internal/x;

    iget-boolean v0, v0, Lcom/google/android/gms/internal/x;->eG:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/google/android/gms/internal/ax;->fW:Lcom/google/android/gms/internal/bc;

    iget-object v1, p0, Lcom/google/android/gms/internal/ax;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/google/android/gms/dynamic/c;->h(Ljava/lang/Object;)Lcom/google/android/gms/dynamic/b;

    move-result-object v1

    iget-object v2, p0, Lcom/google/android/gms/internal/ax;->eq:Lcom/google/android/gms/internal/v;

    iget-object v3, p0, Lcom/google/android/gms/internal/ax;->fT:Lcom/google/android/gms/internal/at;

    iget-object v3, v3, Lcom/google/android/gms/internal/at;->fH:Ljava/lang/String;

    invoke-interface {v0, v1, v2, v3, p1}, Lcom/google/android/gms/internal/bc;->a(Lcom/google/android/gms/dynamic/b;Lcom/google/android/gms/internal/v;Ljava/lang/String;Lcom/google/android/gms/internal/bd;)V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/google/android/gms/internal/ax;->fW:Lcom/google/android/gms/internal/bc;

    iget-object v1, p0, Lcom/google/android/gms/internal/ax;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/google/android/gms/dynamic/c;->h(Ljava/lang/Object;)Lcom/google/android/gms/dynamic/b;

    move-result-object v1

    iget-object v2, p0, Lcom/google/android/gms/internal/ax;->fU:Lcom/google/android/gms/internal/x;

    iget-object v3, p0, Lcom/google/android/gms/internal/ax;->eq:Lcom/google/android/gms/internal/v;

    iget-object v4, p0, Lcom/google/android/gms/internal/ax;->fT:Lcom/google/android/gms/internal/at;

    iget-object v4, v4, Lcom/google/android/gms/internal/at;->fH:Ljava/lang/String;

    move-object v5, p1

    invoke-interface/range {v0 .. v5}, Lcom/google/android/gms/internal/bc;->a(Lcom/google/android/gms/dynamic/b;Lcom/google/android/gms/internal/x;Lcom/google/android/gms/internal/v;Ljava/lang/String;Lcom/google/android/gms/internal/bd;)V

    return-void

    :cond_1
    move-object v5, p1

    iget-object p1, p0, Lcom/google/android/gms/internal/ax;->fU:Lcom/google/android/gms/internal/x;

    iget-boolean p1, p1, Lcom/google/android/gms/internal/x;->eG:Z

    if-eqz p1, :cond_2

    iget-object v0, p0, Lcom/google/android/gms/internal/ax;->fW:Lcom/google/android/gms/internal/bc;

    iget-object p1, p0, Lcom/google/android/gms/internal/ax;->mContext:Landroid/content/Context;

    invoke-static {p1}, Lcom/google/android/gms/dynamic/c;->h(Ljava/lang/Object;)Lcom/google/android/gms/dynamic/b;

    move-result-object v1

    iget-object v2, p0, Lcom/google/android/gms/internal/ax;->eq:Lcom/google/android/gms/internal/v;

    iget-object p1, p0, Lcom/google/android/gms/internal/ax;->fT:Lcom/google/android/gms/internal/at;

    iget-object v3, p1, Lcom/google/android/gms/internal/at;->fH:Ljava/lang/String;

    iget-object p1, p0, Lcom/google/android/gms/internal/ax;->fT:Lcom/google/android/gms/internal/at;

    iget-object v4, p1, Lcom/google/android/gms/internal/at;->adJson:Ljava/lang/String;

    invoke-interface/range {v0 .. v5}, Lcom/google/android/gms/internal/bc;->a(Lcom/google/android/gms/dynamic/b;Lcom/google/android/gms/internal/v;Ljava/lang/String;Ljava/lang/String;Lcom/google/android/gms/internal/bd;)V

    return-void

    :cond_2
    iget-object v0, p0, Lcom/google/android/gms/internal/ax;->fW:Lcom/google/android/gms/internal/bc;

    iget-object p1, p0, Lcom/google/android/gms/internal/ax;->mContext:Landroid/content/Context;

    invoke-static {p1}, Lcom/google/android/gms/dynamic/c;->h(Ljava/lang/Object;)Lcom/google/android/gms/dynamic/b;

    move-result-object v1

    iget-object v2, p0, Lcom/google/android/gms/internal/ax;->fU:Lcom/google/android/gms/internal/x;

    iget-object v3, p0, Lcom/google/android/gms/internal/ax;->eq:Lcom/google/android/gms/internal/v;

    iget-object p1, p0, Lcom/google/android/gms/internal/ax;->fT:Lcom/google/android/gms/internal/at;

    iget-object v4, p1, Lcom/google/android/gms/internal/at;->fH:Ljava/lang/String;

    iget-object p1, p0, Lcom/google/android/gms/internal/ax;->fT:Lcom/google/android/gms/internal/at;

    iget-object p1, p1, Lcom/google/android/gms/internal/at;->adJson:Ljava/lang/String;

    move-object v6, v5

    move-object v5, p1

    invoke-interface/range {v0 .. v6}, Lcom/google/android/gms/internal/bc;->a(Lcom/google/android/gms/dynamic/b;Lcom/google/android/gms/internal/x;Lcom/google/android/gms/internal/v;Ljava/lang/String;Ljava/lang/String;Lcom/google/android/gms/internal/bd;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    move-object p1, v0

    const-string v0, "Could not request ad from mediation adapter."

    invoke-static {v0, p1}, Lcom/google/android/gms/internal/ct;->b(Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 p1, 0x5

    invoke-virtual {p0, p1}, Lcom/google/android/gms/internal/ax;->f(I)V

    return-void
.end method

.method static synthetic a(Lcom/google/android/gms/internal/ax;Lcom/google/android/gms/internal/aw;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/ax;->a(Lcom/google/android/gms/internal/aw;)V

    return-void
.end method

.method static synthetic b(Lcom/google/android/gms/internal/ax;)I
    .locals 0

    iget p0, p0, Lcom/google/android/gms/internal/ax;->fX:I

    return p0
.end method

.method private b(JJJJ)V
    .locals 2

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sub-long p1, v0, p1

    sub-long/2addr p3, p1

    sub-long/2addr v0, p5

    sub-long/2addr p7, v0

    const-wide/16 p1, 0x0

    cmp-long p5, p3, p1

    if-lez p5, :cond_1

    cmp-long p5, p7, p1

    if-gtz p5, :cond_0

    goto :goto_0

    :cond_0
    :try_start_0
    iget-object p1, p0, Lcom/google/android/gms/internal/ax;->fx:Ljava/lang/Object;

    invoke-static {p3, p4, p7, p8}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p2

    invoke-virtual {p1, p2, p3}, Ljava/lang/Object;->wait(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    const/4 p1, -0x1

    iput p1, p0, Lcom/google/android/gms/internal/ax;->fX:I

    return-void

    :cond_1
    :goto_0
    const-string p1, "Timed out waiting for adapter."

    invoke-static {p1}, Lcom/google/android/gms/internal/ct;->t(Ljava/lang/String;)V

    const/4 p1, 0x3

    iput p1, p0, Lcom/google/android/gms/internal/ax;->fX:I

    return-void
.end method

.method static synthetic c(Lcom/google/android/gms/internal/ax;)Lcom/google/android/gms/internal/bc;
    .locals 0

    invoke-direct {p0}, Lcom/google/android/gms/internal/ax;->V()Lcom/google/android/gms/internal/bc;

    move-result-object p0

    return-object p0
.end method

.method static synthetic d(Lcom/google/android/gms/internal/ax;)Lcom/google/android/gms/internal/bc;
    .locals 0

    iget-object p0, p0, Lcom/google/android/gms/internal/ax;->fW:Lcom/google/android/gms/internal/bc;

    return-object p0
.end method


# virtual methods
.method public b(JJ)Lcom/google/android/gms/internal/ay;
    .locals 11

    iget-object v1, p0, Lcom/google/android/gms/internal/ax;->fx:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    new-instance v0, Lcom/google/android/gms/internal/aw;

    invoke-direct {v0}, Lcom/google/android/gms/internal/aw;-><init>()V

    sget-object v2, Lcom/google/android/gms/internal/cs;->iI:Landroid/os/Handler;

    new-instance v5, Lcom/google/android/gms/internal/ax$1;

    invoke-direct {v5, p0, v0}, Lcom/google/android/gms/internal/ax$1;-><init>(Lcom/google/android/gms/internal/ax;Lcom/google/android/gms/internal/aw;)V

    invoke-virtual {v2, v5}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    iget-wide v5, p0, Lcom/google/android/gms/internal/ax;->fS:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v2, p0

    move-wide v7, p1

    move-wide v9, p3

    :try_start_1
    invoke-direct/range {v2 .. v10}, Lcom/google/android/gms/internal/ax;->a(JJJJ)V

    new-instance v5, Lcom/google/android/gms/internal/ay;

    iget-object v6, v2, Lcom/google/android/gms/internal/ax;->fT:Lcom/google/android/gms/internal/at;

    iget-object v7, v2, Lcom/google/android/gms/internal/ax;->fW:Lcom/google/android/gms/internal/bc;

    iget-object v8, v2, Lcom/google/android/gms/internal/ax;->fR:Ljava/lang/String;

    iget v10, v2, Lcom/google/android/gms/internal/ax;->fX:I

    move-object v9, v0

    invoke-direct/range {v5 .. v10}, Lcom/google/android/gms/internal/ay;-><init>(Lcom/google/android/gms/internal/at;Lcom/google/android/gms/internal/bc;Ljava/lang/String;Lcom/google/android/gms/internal/aw;I)V

    monitor-exit v1

    return-object v5

    :catchall_0
    move-exception v0

    move-object v2, p0

    :goto_0
    move-object p1, v0

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    throw p1

    :catchall_1
    move-exception v0

    goto :goto_0
.end method

.method public cancel()V
    .locals 3

    iget-object v0, p0, Lcom/google/android/gms/internal/ax;->fx:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/google/android/gms/internal/ax;->fW:Lcom/google/android/gms/internal/bc;

    if-eqz v1, :cond_0

    invoke-interface {v1}, Lcom/google/android/gms/internal/bc;->destroy()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    goto :goto_1

    :catch_0
    move-exception v1

    :try_start_1
    const-string v2, "Could not destroy mediation adapter."

    invoke-static {v2, v1}, Lcom/google/android/gms/internal/ct;->b(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_0
    :goto_0
    const/4 v1, -0x1

    iput v1, p0, Lcom/google/android/gms/internal/ax;->fX:I

    iget-object v1, p0, Lcom/google/android/gms/internal/ax;->fx:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notify()V

    monitor-exit v0

    return-void

    :goto_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public f(I)V
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/ax;->fx:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iput p1, p0, Lcom/google/android/gms/internal/ax;->fX:I

    iget-object p1, p0, Lcom/google/android/gms/internal/ax;->fx:Ljava/lang/Object;

    invoke-virtual {p1}, Ljava/lang/Object;->notify()V

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method
