.class public Lcom/chartboost/sdk/impl/g;
.super Ljava/lang/Thread;


# instance fields
.field private final a:Ljava/util/concurrent/BlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/BlockingQueue<",
            "Lcom/chartboost/sdk/impl/l<",
            "*>;>;"
        }
    .end annotation
.end field

.field private final b:Lcom/chartboost/sdk/impl/f;

.field private final c:Lcom/chartboost/sdk/impl/b;

.field private final d:Lcom/chartboost/sdk/impl/o;

.field private volatile e:Z


# direct methods
.method public constructor <init>(Ljava/util/concurrent/BlockingQueue;Lcom/chartboost/sdk/impl/f;Lcom/chartboost/sdk/impl/b;Lcom/chartboost/sdk/impl/o;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/BlockingQueue<",
            "Lcom/chartboost/sdk/impl/l<",
            "*>;>;",
            "Lcom/chartboost/sdk/impl/f;",
            "Lcom/chartboost/sdk/impl/b;",
            "Lcom/chartboost/sdk/impl/o;",
            ")V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/chartboost/sdk/impl/g;->e:Z

    iput-object p1, p0, Lcom/chartboost/sdk/impl/g;->a:Ljava/util/concurrent/BlockingQueue;

    iput-object p2, p0, Lcom/chartboost/sdk/impl/g;->b:Lcom/chartboost/sdk/impl/f;

    iput-object p3, p0, Lcom/chartboost/sdk/impl/g;->c:Lcom/chartboost/sdk/impl/b;

    iput-object p4, p0, Lcom/chartboost/sdk/impl/g;->d:Lcom/chartboost/sdk/impl/o;

    return-void
.end method

.method private a(Lcom/chartboost/sdk/impl/l;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chartboost/sdk/impl/l<",
            "*>;)V"
        }
    .end annotation

    invoke-virtual {p1}, Lcom/chartboost/sdk/impl/l;->c()I

    move-result p1

    invoke-static {p1}, Landroid/net/TrafficStats;->setThreadStatsTag(I)V

    return-void
.end method

.method private a(Lcom/chartboost/sdk/impl/l;Lcom/chartboost/sdk/impl/s;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chartboost/sdk/impl/l<",
            "*>;",
            "Lcom/chartboost/sdk/impl/s;",
            ")V"
        }
    .end annotation

    invoke-virtual {p1, p2}, Lcom/chartboost/sdk/impl/l;->a(Lcom/chartboost/sdk/impl/s;)Lcom/chartboost/sdk/impl/s;

    move-result-object p2

    iget-object v0, p0, Lcom/chartboost/sdk/impl/g;->d:Lcom/chartboost/sdk/impl/o;

    invoke-interface {v0, p1, p2}, Lcom/chartboost/sdk/impl/o;->a(Lcom/chartboost/sdk/impl/l;Lcom/chartboost/sdk/impl/s;)V

    return-void
.end method


# virtual methods
.method public a()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/chartboost/sdk/impl/g;->e:Z

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/g;->interrupt()V

    return-void
.end method

.method public run()V
    .locals 5

    const/16 v0, 0xa

    invoke-static {v0}, Landroid/os/Process;->setThreadPriority(I)V

    :cond_0
    :goto_0
    :try_start_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/g;->a:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {v0}, Ljava/util/concurrent/BlockingQueue;->take()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chartboost/sdk/impl/l;
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_2

    :try_start_1
    const-string v1, "network-queue-take"

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/l;->a(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/l;->h()Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "network-discard-cancelled"

    :goto_1
    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/l;->b(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    invoke-direct {p0, v0}, Lcom/chartboost/sdk/impl/g;->a(Lcom/chartboost/sdk/impl/l;)V

    iget-object v1, p0, Lcom/chartboost/sdk/impl/g;->b:Lcom/chartboost/sdk/impl/f;

    invoke-interface {v1, v0}, Lcom/chartboost/sdk/impl/f;->a(Lcom/chartboost/sdk/impl/l;)Lcom/chartboost/sdk/impl/i;

    move-result-object v1

    const-string v2, "network-http-complete"

    invoke-virtual {v0, v2}, Lcom/chartboost/sdk/impl/l;->a(Ljava/lang/String;)V

    iget-boolean v2, v1, Lcom/chartboost/sdk/impl/i;->d:Z

    if-eqz v2, :cond_2

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/l;->w()Z

    move-result v2

    if-eqz v2, :cond_2

    const-string v1, "not-modified"

    goto :goto_1

    :cond_2
    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/l;->a(Lcom/chartboost/sdk/impl/i;)Lcom/chartboost/sdk/impl/n;

    move-result-object v1

    const-string v2, "network-parse-complete"

    invoke-virtual {v0, v2}, Lcom/chartboost/sdk/impl/l;->a(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/l;->r()Z

    move-result v2

    if-eqz v2, :cond_3

    iget-object v2, v1, Lcom/chartboost/sdk/impl/n;->b:Lcom/chartboost/sdk/impl/b$a;

    if-eqz v2, :cond_3

    iget-object v2, p0, Lcom/chartboost/sdk/impl/g;->c:Lcom/chartboost/sdk/impl/b;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/l;->e()Ljava/lang/String;

    move-result-object v3

    iget-object v4, v1, Lcom/chartboost/sdk/impl/n;->b:Lcom/chartboost/sdk/impl/b$a;

    invoke-interface {v2, v3, v4}, Lcom/chartboost/sdk/impl/b;->a(Ljava/lang/String;Lcom/chartboost/sdk/impl/b$a;)V

    const-string v2, "network-cache-written"

    invoke-virtual {v0, v2}, Lcom/chartboost/sdk/impl/l;->a(Ljava/lang/String;)V

    :cond_3
    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/l;->v()V

    iget-object v2, p0, Lcom/chartboost/sdk/impl/g;->d:Lcom/chartboost/sdk/impl/o;

    invoke-interface {v2, v0, v1}, Lcom/chartboost/sdk/impl/o;->a(Lcom/chartboost/sdk/impl/l;Lcom/chartboost/sdk/impl/n;)V
    :try_end_1
    .catch Lcom/chartboost/sdk/impl/s; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    invoke-virtual {v1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v2, v3, v4

    const-string v2, "Unhandled exception %s"

    invoke-static {v1, v2, v3}, Lcom/chartboost/sdk/impl/t;->a(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v2, p0, Lcom/chartboost/sdk/impl/g;->d:Lcom/chartboost/sdk/impl/o;

    new-instance v3, Lcom/chartboost/sdk/impl/s;

    invoke-direct {v3, v1}, Lcom/chartboost/sdk/impl/s;-><init>(Ljava/lang/Throwable;)V

    invoke-interface {v2, v0, v3}, Lcom/chartboost/sdk/impl/o;->a(Lcom/chartboost/sdk/impl/l;Lcom/chartboost/sdk/impl/s;)V

    goto :goto_0

    :catch_1
    move-exception v1

    invoke-direct {p0, v0, v1}, Lcom/chartboost/sdk/impl/g;->a(Lcom/chartboost/sdk/impl/l;Lcom/chartboost/sdk/impl/s;)V

    goto :goto_0

    :catch_2
    nop

    iget-boolean v0, p0, Lcom/chartboost/sdk/impl/g;->e:Z

    if-eqz v0, :cond_0

    return-void
.end method
