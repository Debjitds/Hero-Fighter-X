.class public Lcom/chartboost/sdk/impl/c;
.super Ljava/lang/Thread;


# static fields
.field private static final a:Z


# instance fields
.field private final b:Ljava/util/concurrent/BlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/BlockingQueue<",
            "Lcom/chartboost/sdk/impl/l<",
            "*>;>;"
        }
    .end annotation
.end field

.field private final c:Ljava/util/concurrent/BlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/BlockingQueue<",
            "Lcom/chartboost/sdk/impl/l<",
            "*>;>;"
        }
    .end annotation
.end field

.field private final d:Lcom/chartboost/sdk/impl/b;

.field private final e:Lcom/chartboost/sdk/impl/o;

.field private volatile f:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    sget-boolean v0, Lcom/chartboost/sdk/impl/t;->b:Z

    sput-boolean v0, Lcom/chartboost/sdk/impl/c;->a:Z

    return-void
.end method

.method public constructor <init>(Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/BlockingQueue;Lcom/chartboost/sdk/impl/b;Lcom/chartboost/sdk/impl/o;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/BlockingQueue<",
            "Lcom/chartboost/sdk/impl/l<",
            "*>;>;",
            "Ljava/util/concurrent/BlockingQueue<",
            "Lcom/chartboost/sdk/impl/l<",
            "*>;>;",
            "Lcom/chartboost/sdk/impl/b;",
            "Lcom/chartboost/sdk/impl/o;",
            ")V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/chartboost/sdk/impl/c;->f:Z

    iput-object p1, p0, Lcom/chartboost/sdk/impl/c;->b:Ljava/util/concurrent/BlockingQueue;

    iput-object p2, p0, Lcom/chartboost/sdk/impl/c;->c:Ljava/util/concurrent/BlockingQueue;

    iput-object p3, p0, Lcom/chartboost/sdk/impl/c;->d:Lcom/chartboost/sdk/impl/b;

    iput-object p4, p0, Lcom/chartboost/sdk/impl/c;->e:Lcom/chartboost/sdk/impl/o;

    return-void
.end method

.method static synthetic a(Lcom/chartboost/sdk/impl/c;)Ljava/util/concurrent/BlockingQueue;
    .locals 0

    iget-object p0, p0, Lcom/chartboost/sdk/impl/c;->c:Ljava/util/concurrent/BlockingQueue;

    return-object p0
.end method


# virtual methods
.method public a()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/chartboost/sdk/impl/c;->f:Z

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/c;->interrupt()V

    return-void
.end method

.method public run()V
    .locals 5

    sget-boolean v0, Lcom/chartboost/sdk/impl/c;->a:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "start new dispatcher"

    invoke-static {v1, v0}, Lcom/chartboost/sdk/impl/t;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_0
    const/16 v0, 0xa

    invoke-static {v0}, Landroid/os/Process;->setThreadPriority(I)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/c;->d:Lcom/chartboost/sdk/impl/b;

    invoke-interface {v0}, Lcom/chartboost/sdk/impl/b;->a()V

    :cond_1
    :goto_0
    :try_start_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/c;->b:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {v0}, Ljava/util/concurrent/BlockingQueue;->take()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chartboost/sdk/impl/l;

    const-string v1, "cache-queue-take"

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/l;->a(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/l;->h()Z

    move-result v1

    if-eqz v1, :cond_2

    const-string v1, "cache-discard-canceled"

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/l;->b(Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    iget-object v1, p0, Lcom/chartboost/sdk/impl/c;->d:Lcom/chartboost/sdk/impl/b;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/l;->e()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Lcom/chartboost/sdk/impl/b;->a(Ljava/lang/String;)Lcom/chartboost/sdk/impl/b$a;

    move-result-object v1

    if-nez v1, :cond_3

    const-string v1, "cache-miss"

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/l;->a(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/chartboost/sdk/impl/c;->c:Ljava/util/concurrent/BlockingQueue;

    :goto_1
    invoke-interface {v1, v0}, Ljava/util/concurrent/BlockingQueue;->put(Ljava/lang/Object;)V

    goto :goto_0

    :cond_3
    invoke-virtual {v1}, Lcom/chartboost/sdk/impl/b$a;->a()Z

    move-result v2

    if-eqz v2, :cond_4

    const-string v2, "cache-hit-expired"

    invoke-virtual {v0, v2}, Lcom/chartboost/sdk/impl/l;->a(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/l;->a(Lcom/chartboost/sdk/impl/b$a;)Lcom/chartboost/sdk/impl/l;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/c;->c:Ljava/util/concurrent/BlockingQueue;

    goto :goto_1

    :cond_4
    const-string v2, "cache-hit"

    invoke-virtual {v0, v2}, Lcom/chartboost/sdk/impl/l;->a(Ljava/lang/String;)V

    new-instance v2, Lcom/chartboost/sdk/impl/i;

    iget-object v3, v1, Lcom/chartboost/sdk/impl/b$a;->a:[B

    iget-object v4, v1, Lcom/chartboost/sdk/impl/b$a;->f:Ljava/util/Map;

    invoke-direct {v2, v3, v4}, Lcom/chartboost/sdk/impl/i;-><init>([BLjava/util/Map;)V

    invoke-virtual {v0, v2}, Lcom/chartboost/sdk/impl/l;->a(Lcom/chartboost/sdk/impl/i;)Lcom/chartboost/sdk/impl/n;

    move-result-object v2

    const-string v3, "cache-hit-parsed"

    invoke-virtual {v0, v3}, Lcom/chartboost/sdk/impl/l;->a(Ljava/lang/String;)V

    invoke-virtual {v1}, Lcom/chartboost/sdk/impl/b$a;->b()Z

    move-result v3

    if-nez v3, :cond_5

    iget-object v1, p0, Lcom/chartboost/sdk/impl/c;->e:Lcom/chartboost/sdk/impl/o;

    invoke-interface {v1, v0, v2}, Lcom/chartboost/sdk/impl/o;->a(Lcom/chartboost/sdk/impl/l;Lcom/chartboost/sdk/impl/n;)V

    goto :goto_0

    :cond_5
    const-string v3, "cache-hit-refresh-needed"

    invoke-virtual {v0, v3}, Lcom/chartboost/sdk/impl/l;->a(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/l;->a(Lcom/chartboost/sdk/impl/b$a;)Lcom/chartboost/sdk/impl/l;

    const/4 v1, 0x1

    iput-boolean v1, v2, Lcom/chartboost/sdk/impl/n;->d:Z

    iget-object v1, p0, Lcom/chartboost/sdk/impl/c;->e:Lcom/chartboost/sdk/impl/o;

    new-instance v3, Lcom/chartboost/sdk/impl/c$1;

    invoke-direct {v3, p0, v0}, Lcom/chartboost/sdk/impl/c$1;-><init>(Lcom/chartboost/sdk/impl/c;Lcom/chartboost/sdk/impl/l;)V

    invoke-interface {v1, v0, v2, v3}, Lcom/chartboost/sdk/impl/o;->a(Lcom/chartboost/sdk/impl/l;Lcom/chartboost/sdk/impl/n;Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    nop

    iget-boolean v0, p0, Lcom/chartboost/sdk/impl/c;->f:Z

    if-eqz v0, :cond_1

    return-void
.end method
