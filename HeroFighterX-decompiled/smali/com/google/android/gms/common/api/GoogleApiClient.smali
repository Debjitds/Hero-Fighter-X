.class public final Lcom/google/android/gms/common/api/GoogleApiClient;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/android/gms/common/api/GoogleApiClient$Builder;,
        Lcom/google/android/gms/common/api/GoogleApiClient$ApiOptions;,
        Lcom/google/android/gms/common/api/GoogleApiClient$OnConnectionFailedListener;,
        Lcom/google/android/gms/common/api/GoogleApiClient$ConnectionCallbacks;,
        Lcom/google/android/gms/common/api/GoogleApiClient$b;,
        Lcom/google/android/gms/common/api/GoogleApiClient$a;
    }
.end annotation


# instance fields
.field private final mV:Ljava/lang/Object;

.field private final nc:Lcom/google/android/gms/common/api/GoogleApiClient$a;

.field private final ne:Lcom/google/android/gms/internal/dx;

.field final nf:Ljava/util/Queue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Queue<",
            "Lcom/google/android/gms/common/api/GoogleApiClient$b<",
            "*>;>;"
        }
    .end annotation
.end field

.field private ng:Lcom/google/android/gms/common/ConnectionResult;

.field private nh:I

.field private ni:I

.field private nj:I

.field private final nk:Landroid/os/Bundle;

.field private final nl:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/google/android/gms/common/api/Api$b<",
            "*>;",
            "Lcom/google/android/gms/common/api/Api$a;",
            ">;"
        }
    .end annotation
.end field

.field private nm:Z

.field final nn:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/google/android/gms/common/api/GoogleApiClient$b;",
            ">;"
        }
    .end annotation
.end field

.field final no:Lcom/google/android/gms/common/api/GoogleApiClient$ConnectionCallbacks;

.field private final np:Lcom/google/android/gms/internal/dx$b;


# direct methods
.method private constructor <init>(Landroid/content/Context;Lcom/google/android/gms/internal/dt;Ljava/util/Map;Ljava/util/Set;Ljava/util/Set;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/google/android/gms/internal/dt;",
            "Ljava/util/Map<",
            "Lcom/google/android/gms/common/api/Api;",
            "Lcom/google/android/gms/common/api/GoogleApiClient$ApiOptions;",
            ">;",
            "Ljava/util/Set<",
            "Lcom/google/android/gms/common/api/GoogleApiClient$ConnectionCallbacks;",
            ">;",
            "Ljava/util/Set<",
            "Lcom/google/android/gms/common/api/GoogleApiClient$OnConnectionFailedListener;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/google/android/gms/common/api/GoogleApiClient;->mV:Ljava/lang/Object;

    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/google/android/gms/common/api/GoogleApiClient;->nf:Ljava/util/Queue;

    const/4 v0, 0x4

    iput v0, p0, Lcom/google/android/gms/common/api/GoogleApiClient;->ni:I

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    iput-object v0, p0, Lcom/google/android/gms/common/api/GoogleApiClient;->nk:Landroid/os/Bundle;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/google/android/gms/common/api/GoogleApiClient;->nl:Ljava/util/Map;

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/google/android/gms/common/api/GoogleApiClient;->nn:Ljava/util/Set;

    new-instance v0, Lcom/google/android/gms/common/api/GoogleApiClient$1;

    invoke-direct {v0, p0}, Lcom/google/android/gms/common/api/GoogleApiClient$1;-><init>(Lcom/google/android/gms/common/api/GoogleApiClient;)V

    iput-object v0, p0, Lcom/google/android/gms/common/api/GoogleApiClient;->nc:Lcom/google/android/gms/common/api/GoogleApiClient$a;

    new-instance v0, Lcom/google/android/gms/common/api/GoogleApiClient$2;

    invoke-direct {v0, p0}, Lcom/google/android/gms/common/api/GoogleApiClient$2;-><init>(Lcom/google/android/gms/common/api/GoogleApiClient;)V

    iput-object v0, p0, Lcom/google/android/gms/common/api/GoogleApiClient;->no:Lcom/google/android/gms/common/api/GoogleApiClient$ConnectionCallbacks;

    new-instance v0, Lcom/google/android/gms/common/api/GoogleApiClient$3;

    invoke-direct {v0, p0}, Lcom/google/android/gms/common/api/GoogleApiClient$3;-><init>(Lcom/google/android/gms/common/api/GoogleApiClient;)V

    iput-object v0, p0, Lcom/google/android/gms/common/api/GoogleApiClient;->np:Lcom/google/android/gms/internal/dx$b;

    new-instance v1, Lcom/google/android/gms/internal/dx;

    invoke-direct {v1, p1, v0}, Lcom/google/android/gms/internal/dx;-><init>(Landroid/content/Context;Lcom/google/android/gms/internal/dx$b;)V

    iput-object v1, p0, Lcom/google/android/gms/common/api/GoogleApiClient;->ne:Lcom/google/android/gms/internal/dx;

    invoke-interface {p4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p4

    :goto_0
    invoke-interface {p4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/common/api/GoogleApiClient$ConnectionCallbacks;

    iget-object v1, p0, Lcom/google/android/gms/common/api/GoogleApiClient;->ne:Lcom/google/android/gms/internal/dx;

    invoke-virtual {v1, v0}, Lcom/google/android/gms/internal/dx;->registerConnectionCallbacks(Lcom/google/android/gms/common/api/GoogleApiClient$ConnectionCallbacks;)V

    goto :goto_0

    :cond_0
    invoke-interface {p5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p4

    :goto_1
    invoke-interface {p4}, Ljava/util/Iterator;->hasNext()Z

    move-result p5

    if-eqz p5, :cond_1

    invoke-interface {p4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p5

    check-cast p5, Lcom/google/android/gms/common/api/GoogleApiClient$OnConnectionFailedListener;

    iget-object v0, p0, Lcom/google/android/gms/common/api/GoogleApiClient;->ne:Lcom/google/android/gms/internal/dx;

    invoke-virtual {v0, p5}, Lcom/google/android/gms/internal/dx;->registerConnectionFailedListener(Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;)V

    goto :goto_1

    :cond_1
    invoke-interface {p3}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p4

    invoke-interface {p4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p4

    :goto_2
    invoke-interface {p4}, Ljava/util/Iterator;->hasNext()Z

    move-result p5

    if-eqz p5, :cond_2

    invoke-interface {p4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p5

    check-cast p5, Lcom/google/android/gms/common/api/Api;

    invoke-virtual {p5}, Lcom/google/android/gms/common/api/Api;->bj()Lcom/google/android/gms/common/api/Api$b;

    move-result-object v0

    invoke-interface {p3, p5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p5

    move-object v3, p5

    check-cast v3, Lcom/google/android/gms/common/api/GoogleApiClient$ApiOptions;

    iget-object p5, p0, Lcom/google/android/gms/common/api/GoogleApiClient;->nl:Ljava/util/Map;

    iget-object v4, p0, Lcom/google/android/gms/common/api/GoogleApiClient;->no:Lcom/google/android/gms/common/api/GoogleApiClient$ConnectionCallbacks;

    new-instance v5, Lcom/google/android/gms/common/api/GoogleApiClient$4;

    invoke-direct {v5, p0, v0}, Lcom/google/android/gms/common/api/GoogleApiClient$4;-><init>(Lcom/google/android/gms/common/api/GoogleApiClient;Lcom/google/android/gms/common/api/Api$b;)V

    move-object v1, p1

    move-object v2, p2

    invoke-interface/range {v0 .. v5}, Lcom/google/android/gms/common/api/Api$b;->b(Landroid/content/Context;Lcom/google/android/gms/internal/dt;Lcom/google/android/gms/common/api/GoogleApiClient$ApiOptions;Lcom/google/android/gms/common/api/GoogleApiClient$ConnectionCallbacks;Lcom/google/android/gms/common/api/GoogleApiClient$OnConnectionFailedListener;)Lcom/google/android/gms/common/api/Api$a;

    move-result-object p1

    invoke-interface {p5, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object p1, v1

    goto :goto_2

    :cond_2
    return-void
.end method

.method synthetic constructor <init>(Landroid/content/Context;Lcom/google/android/gms/internal/dt;Ljava/util/Map;Ljava/util/Set;Ljava/util/Set;Lcom/google/android/gms/common/api/GoogleApiClient$1;)V
    .locals 0

    invoke-direct/range {p0 .. p5}, Lcom/google/android/gms/common/api/GoogleApiClient;-><init>(Landroid/content/Context;Lcom/google/android/gms/internal/dt;Ljava/util/Map;Ljava/util/Set;Ljava/util/Set;)V

    return-void
.end method

.method private A(I)V
    .locals 9

    iget-object v0, p0, Lcom/google/android/gms/common/api/GoogleApiClient;->mV:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget v1, p0, Lcom/google/android/gms/common/api/GoogleApiClient;->ni:I

    const/4 v2, 0x3

    if-eq v1, v2, :cond_6

    invoke-virtual {p0}, Lcom/google/android/gms/common/api/GoogleApiClient;->isConnected()Z

    move-result v1

    iput v2, p0, Lcom/google/android/gms/common/api/GoogleApiClient;->ni:I

    const/4 v2, -0x1

    if-ne p1, v2, :cond_0

    iget-object v3, p0, Lcom/google/android/gms/common/api/GoogleApiClient;->nf:Ljava/util/Queue;

    invoke-interface {v3}, Ljava/util/Queue;->clear()V

    :cond_0
    iget-object v3, p0, Lcom/google/android/gms/common/api/GoogleApiClient;->nn:Ljava/util/Set;

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/google/android/gms/common/api/GoogleApiClient$b;

    instance-of v5, v4, Lcom/google/android/gms/common/api/Releasable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v5, :cond_1

    :try_start_1
    move-object v5, v4

    check-cast v5, Lcom/google/android/gms/common/api/Releasable;

    invoke-interface {v5}, Lcom/google/android/gms/common/api/Releasable;->release()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v5

    :try_start_2
    const-string v6, "GoogleApiClient"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Unable to release "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v6, v4, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_0

    :cond_2
    iget-object v3, p0, Lcom/google/android/gms/common/api/GoogleApiClient;->nn:Ljava/util/Set;

    invoke-interface {v3}, Ljava/util/Set;->clear()V

    const/4 v3, 0x0

    iput-boolean v3, p0, Lcom/google/android/gms/common/api/GoogleApiClient;->nm:Z

    iget-object v4, p0, Lcom/google/android/gms/common/api/GoogleApiClient;->nl:Ljava/util/Map;

    invoke-interface {v4}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_3
    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/google/android/gms/common/api/Api$a;

    invoke-interface {v5}, Lcom/google/android/gms/common/api/Api$a;->isConnected()Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-interface {v5}, Lcom/google/android/gms/common/api/Api$a;->disconnect()V

    goto :goto_1

    :cond_4
    const/4 v4, 0x1

    iput-boolean v4, p0, Lcom/google/android/gms/common/api/GoogleApiClient;->nm:Z

    const/4 v4, 0x4

    iput v4, p0, Lcom/google/android/gms/common/api/GoogleApiClient;->ni:I

    if-eqz v1, :cond_6

    if-eq p1, v2, :cond_5

    iget-object v1, p0, Lcom/google/android/gms/common/api/GoogleApiClient;->ne:Lcom/google/android/gms/internal/dx;

    invoke-virtual {v1, p1}, Lcom/google/android/gms/internal/dx;->J(I)V

    :cond_5
    iput-boolean v3, p0, Lcom/google/android/gms/common/api/GoogleApiClient;->nm:Z

    :cond_6
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method static synthetic a(Lcom/google/android/gms/common/api/GoogleApiClient;Lcom/google/android/gms/common/ConnectionResult;)Lcom/google/android/gms/common/ConnectionResult;
    .locals 0

    iput-object p1, p0, Lcom/google/android/gms/common/api/GoogleApiClient;->ng:Lcom/google/android/gms/common/ConnectionResult;

    return-object p1
.end method

.method private a(Lcom/google/android/gms/common/api/GoogleApiClient$b;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<A::",
            "Lcom/google/android/gms/common/api/Api$a;",
            ">(",
            "Lcom/google/android/gms/common/api/GoogleApiClient$b<",
            "TA;>;)V"
        }
    .end annotation

    iget-object v0, p0, Lcom/google/android/gms/common/api/GoogleApiClient;->mV:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    invoke-virtual {p0}, Lcom/google/android/gms/common/api/GoogleApiClient;->isConnected()Z

    move-result v1

    const-string v2, "GoogleApiClient is not connected yet."

    invoke-static {v1, v2}, Lcom/google/android/gms/internal/eg;->a(ZLjava/lang/Object;)V

    invoke-interface {p1}, Lcom/google/android/gms/common/api/GoogleApiClient$b;->bj()Lcom/google/android/gms/common/api/Api$b;

    move-result-object v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    const-string v2, "This task can not be executed or enqueued (it\'s probably a Batch or malformed)"

    invoke-static {v1, v2}, Lcom/google/android/gms/internal/eg;->a(ZLjava/lang/Object;)V

    instance-of v1, p1, Lcom/google/android/gms/common/api/Releasable;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/google/android/gms/common/api/GoogleApiClient;->nn:Ljava/util/Set;

    invoke-interface {v1, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lcom/google/android/gms/common/api/GoogleApiClient;->nc:Lcom/google/android/gms/common/api/GoogleApiClient$a;

    invoke-interface {p1, v1}, Lcom/google/android/gms/common/api/GoogleApiClient$b;->a(Lcom/google/android/gms/common/api/GoogleApiClient$a;)V

    :cond_1
    invoke-interface {p1}, Lcom/google/android/gms/common/api/GoogleApiClient$b;->bj()Lcom/google/android/gms/common/api/Api$b;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/google/android/gms/common/api/GoogleApiClient;->a(Lcom/google/android/gms/common/api/Api$b;)Lcom/google/android/gms/common/api/Api$a;

    move-result-object v1

    invoke-interface {p1, v1}, Lcom/google/android/gms/common/api/GoogleApiClient$b;->b(Lcom/google/android/gms/common/api/Api$a;)V

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method static synthetic a(Lcom/google/android/gms/common/api/GoogleApiClient;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/google/android/gms/common/api/GoogleApiClient;->A(I)V

    return-void
.end method

.method static synthetic b(Lcom/google/android/gms/common/api/GoogleApiClient;I)I
    .locals 0

    iput p1, p0, Lcom/google/android/gms/common/api/GoogleApiClient;->nh:I

    return p1
.end method

.method private bn()V
    .locals 3

    iget-object v0, p0, Lcom/google/android/gms/common/api/GoogleApiClient;->mV:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget v1, p0, Lcom/google/android/gms/common/api/GoogleApiClient;->nj:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lcom/google/android/gms/common/api/GoogleApiClient;->nj:I

    if-nez v1, :cond_2

    iget-object v1, p0, Lcom/google/android/gms/common/api/GoogleApiClient;->ng:Lcom/google/android/gms/common/ConnectionResult;

    if-eqz v1, :cond_0

    const/4 v1, 0x3

    invoke-direct {p0, v1}, Lcom/google/android/gms/common/api/GoogleApiClient;->A(I)V

    iget-object v1, p0, Lcom/google/android/gms/common/api/GoogleApiClient;->ne:Lcom/google/android/gms/internal/dx;

    iget-object v2, p0, Lcom/google/android/gms/common/api/GoogleApiClient;->ng:Lcom/google/android/gms/common/ConnectionResult;

    invoke-virtual {v1, v2}, Lcom/google/android/gms/internal/dx;->a(Lcom/google/android/gms/common/ConnectionResult;)V

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/google/android/gms/common/api/GoogleApiClient;->nm:Z

    goto :goto_1

    :cond_0
    const/4 v1, 0x2

    iput v1, p0, Lcom/google/android/gms/common/api/GoogleApiClient;->ni:I

    invoke-direct {p0}, Lcom/google/android/gms/common/api/GoogleApiClient;->bo()V

    iget-object v1, p0, Lcom/google/android/gms/common/api/GoogleApiClient;->nk:Landroid/os/Bundle;

    invoke-virtual {v1}, Landroid/os/Bundle;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x0

    goto :goto_0

    :cond_1
    iget-object v1, p0, Lcom/google/android/gms/common/api/GoogleApiClient;->nk:Landroid/os/Bundle;

    :goto_0
    iget-object v2, p0, Lcom/google/android/gms/common/api/GoogleApiClient;->ne:Lcom/google/android/gms/internal/dx;

    invoke-virtual {v2, v1}, Lcom/google/android/gms/internal/dx;->b(Landroid/os/Bundle;)V

    :cond_2
    :goto_1
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private bo()V
    .locals 2

    invoke-virtual {p0}, Lcom/google/android/gms/common/api/GoogleApiClient;->isConnected()Z

    move-result v0

    const-string v1, "GoogleApiClient is not connected yet."

    invoke-static {v0, v1}, Lcom/google/android/gms/internal/eg;->a(ZLjava/lang/Object;)V

    iget-object v0, p0, Lcom/google/android/gms/common/api/GoogleApiClient;->mV:Ljava/lang/Object;

    monitor-enter v0

    :goto_0
    :try_start_0
    iget-object v1, p0, Lcom/google/android/gms/common/api/GoogleApiClient;->nf:Ljava/util/Queue;

    invoke-interface {v1}, Ljava/util/Queue;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/google/android/gms/common/api/GoogleApiClient;->nf:Ljava/util/Queue;

    invoke-interface {v1}, Ljava/util/Queue;->remove()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/gms/common/api/GoogleApiClient$b;

    invoke-direct {p0, v1}, Lcom/google/android/gms/common/api/GoogleApiClient;->a(Lcom/google/android/gms/common/api/GoogleApiClient$b;)V

    goto :goto_0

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

.method static synthetic c(Lcom/google/android/gms/common/api/GoogleApiClient;)Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lcom/google/android/gms/common/api/GoogleApiClient;->mV:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic d(Lcom/google/android/gms/common/api/GoogleApiClient;)I
    .locals 0

    iget p0, p0, Lcom/google/android/gms/common/api/GoogleApiClient;->ni:I

    return p0
.end method

.method static synthetic e(Lcom/google/android/gms/common/api/GoogleApiClient;)Landroid/os/Bundle;
    .locals 0

    iget-object p0, p0, Lcom/google/android/gms/common/api/GoogleApiClient;->nk:Landroid/os/Bundle;

    return-object p0
.end method

.method static synthetic f(Lcom/google/android/gms/common/api/GoogleApiClient;)V
    .locals 0

    invoke-direct {p0}, Lcom/google/android/gms/common/api/GoogleApiClient;->bn()V

    return-void
.end method

.method static synthetic g(Lcom/google/android/gms/common/api/GoogleApiClient;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/google/android/gms/common/api/GoogleApiClient;->nm:Z

    return p0
.end method

.method static synthetic h(Lcom/google/android/gms/common/api/GoogleApiClient;)Lcom/google/android/gms/common/ConnectionResult;
    .locals 0

    iget-object p0, p0, Lcom/google/android/gms/common/api/GoogleApiClient;->ng:Lcom/google/android/gms/common/ConnectionResult;

    return-object p0
.end method

.method static synthetic i(Lcom/google/android/gms/common/api/GoogleApiClient;)I
    .locals 0

    iget p0, p0, Lcom/google/android/gms/common/api/GoogleApiClient;->nh:I

    return p0
.end method


# virtual methods
.method public a(Lcom/google/android/gms/common/api/Api$b;)Lcom/google/android/gms/common/api/Api$a;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<C::",
            "Lcom/google/android/gms/common/api/Api$a;",
            ">(",
            "Lcom/google/android/gms/common/api/Api$b<",
            "TC;>;)TC;"
        }
    .end annotation

    iget-object v0, p0, Lcom/google/android/gms/common/api/GoogleApiClient;->nl:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/google/android/gms/common/api/Api$a;

    const-string v0, "Appropriate Api was not requested."

    invoke-static {p1, v0}, Lcom/google/android/gms/internal/eg;->b(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public a(Lcom/google/android/gms/common/api/a$a;)Lcom/google/android/gms/common/api/a$a;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<A::",
            "Lcom/google/android/gms/common/api/Api$a;",
            "T:",
            "Lcom/google/android/gms/common/api/a$a<",
            "+",
            "Lcom/google/android/gms/common/api/Result;",
            "TA;>;>(TT;)TT;"
        }
    .end annotation

    iget-object v0, p0, Lcom/google/android/gms/common/api/GoogleApiClient;->mV:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    invoke-virtual {p0}, Lcom/google/android/gms/common/api/GoogleApiClient;->isConnected()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p0, p1}, Lcom/google/android/gms/common/api/GoogleApiClient;->b(Lcom/google/android/gms/common/api/a$a;)Lcom/google/android/gms/common/api/a$a;

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/google/android/gms/common/api/GoogleApiClient;->nf:Ljava/util/Queue;

    invoke-interface {v1, p1}, Ljava/util/Queue;->add(Ljava/lang/Object;)Z

    :goto_0
    monitor-exit v0

    return-object p1

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public b(Lcom/google/android/gms/common/api/a$a;)Lcom/google/android/gms/common/api/a$a;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<A::",
            "Lcom/google/android/gms/common/api/Api$a;",
            "T:",
            "Lcom/google/android/gms/common/api/a$a<",
            "+",
            "Lcom/google/android/gms/common/api/Result;",
            "TA;>;>(TT;)TT;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/google/android/gms/common/api/GoogleApiClient;->isConnected()Z

    move-result v0

    const-string v1, "GoogleApiClient is not connected yet."

    invoke-static {v0, v1}, Lcom/google/android/gms/internal/eg;->a(ZLjava/lang/Object;)V

    invoke-direct {p0}, Lcom/google/android/gms/common/api/GoogleApiClient;->bo()V

    invoke-direct {p0, p1}, Lcom/google/android/gms/common/api/GoogleApiClient;->a(Lcom/google/android/gms/common/api/GoogleApiClient$b;)V

    return-object p1
.end method

.method public connect()V
    .locals 3

    iget-object v0, p0, Lcom/google/android/gms/common/api/GoogleApiClient;->mV:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    invoke-virtual {p0}, Lcom/google/android/gms/common/api/GoogleApiClient;->isConnected()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {p0}, Lcom/google/android/gms/common/api/GoogleApiClient;->isConnecting()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    :cond_0
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/google/android/gms/common/api/GoogleApiClient;->nm:Z

    const/4 v2, 0x0

    iput-object v2, p0, Lcom/google/android/gms/common/api/GoogleApiClient;->ng:Lcom/google/android/gms/common/ConnectionResult;

    iput v1, p0, Lcom/google/android/gms/common/api/GoogleApiClient;->ni:I

    iget-object v1, p0, Lcom/google/android/gms/common/api/GoogleApiClient;->nk:Landroid/os/Bundle;

    invoke-virtual {v1}, Landroid/os/Bundle;->clear()V

    iget-object v1, p0, Lcom/google/android/gms/common/api/GoogleApiClient;->nl:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v1

    iput v1, p0, Lcom/google/android/gms/common/api/GoogleApiClient;->nj:I

    iget-object v1, p0, Lcom/google/android/gms/common/api/GoogleApiClient;->nl:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/gms/common/api/Api$a;

    invoke-interface {v2}, Lcom/google/android/gms/common/api/Api$a;->connect()V

    goto :goto_0

    :cond_1
    :goto_1
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public disconnect()V
    .locals 1

    const/4 v0, -0x1

    invoke-direct {p0, v0}, Lcom/google/android/gms/common/api/GoogleApiClient;->A(I)V

    return-void
.end method

.method public isConnected()Z
    .locals 3

    iget-object v0, p0, Lcom/google/android/gms/common/api/GoogleApiClient;->mV:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget v1, p0, Lcom/google/android/gms/common/api/GoogleApiClient;->ni:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    monitor-exit v0

    return v1

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public isConnecting()Z
    .locals 3

    iget-object v0, p0, Lcom/google/android/gms/common/api/GoogleApiClient;->mV:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget v1, p0, Lcom/google/android/gms/common/api/GoogleApiClient;->ni:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    monitor-exit v0

    return v2

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public isConnectionCallbacksRegistered(Lcom/google/android/gms/common/api/GoogleApiClient$ConnectionCallbacks;)Z
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/common/api/GoogleApiClient;->ne:Lcom/google/android/gms/internal/dx;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/dx;->isConnectionCallbacksRegistered(Lcom/google/android/gms/common/api/GoogleApiClient$ConnectionCallbacks;)Z

    move-result p1

    return p1
.end method

.method public isConnectionFailedListenerRegistered(Lcom/google/android/gms/common/api/GoogleApiClient$OnConnectionFailedListener;)Z
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/common/api/GoogleApiClient;->ne:Lcom/google/android/gms/internal/dx;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/dx;->isConnectionFailedListenerRegistered(Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;)Z

    move-result p1

    return p1
.end method

.method public reconnect()V
    .locals 0

    invoke-virtual {p0}, Lcom/google/android/gms/common/api/GoogleApiClient;->disconnect()V

    invoke-virtual {p0}, Lcom/google/android/gms/common/api/GoogleApiClient;->connect()V

    return-void
.end method

.method public registerConnectionCallbacks(Lcom/google/android/gms/common/api/GoogleApiClient$ConnectionCallbacks;)V
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/common/api/GoogleApiClient;->ne:Lcom/google/android/gms/internal/dx;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/dx;->registerConnectionCallbacks(Lcom/google/android/gms/common/api/GoogleApiClient$ConnectionCallbacks;)V

    return-void
.end method

.method public registerConnectionFailedListener(Lcom/google/android/gms/common/api/GoogleApiClient$OnConnectionFailedListener;)V
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/common/api/GoogleApiClient;->ne:Lcom/google/android/gms/internal/dx;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/dx;->registerConnectionFailedListener(Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;)V

    return-void
.end method

.method public unregisterConnectionCallbacks(Lcom/google/android/gms/common/api/GoogleApiClient$ConnectionCallbacks;)V
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/common/api/GoogleApiClient;->ne:Lcom/google/android/gms/internal/dx;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/dx;->unregisterConnectionCallbacks(Lcom/google/android/gms/common/api/GoogleApiClient$ConnectionCallbacks;)V

    return-void
.end method

.method public unregisterConnectionFailedListener(Lcom/google/android/gms/common/api/GoogleApiClient$OnConnectionFailedListener;)V
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/common/api/GoogleApiClient;->ne:Lcom/google/android/gms/internal/dx;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/dx;->unregisterConnectionFailedListener(Lcom/google/android/gms/common/GooglePlayServicesClient$OnConnectionFailedListener;)V

    return-void
.end method
