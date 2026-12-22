.class public Lcom/chartboost/sdk/impl/ba;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Observer;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chartboost/sdk/impl/ba$a;,
        Lcom/chartboost/sdk/impl/ba$b;,
        Lcom/chartboost/sdk/impl/ba$c;,
        Lcom/chartboost/sdk/impl/ba$d;,
        Lcom/chartboost/sdk/impl/ba$e;,
        Lcom/chartboost/sdk/impl/ba$e$a;
    }
.end annotation


# static fields
.field private static b:Lcom/chartboost/sdk/impl/ba;

.field private static e:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Lcom/chartboost/sdk/impl/az;",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation
.end field

.field private static f:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Lcom/chartboost/sdk/impl/az;",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation
.end field

.field private static h:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private a:Lcom/chartboost/sdk/impl/ay;

.field private c:Lcom/chartboost/sdk/impl/m;

.field private d:Lcom/chartboost/sdk/Libraries/h;

.field private g:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Lcom/chartboost/sdk/impl/ba$b;",
            ">;"
        }
    .end annotation
.end field

.field private i:Landroid/os/CountDownTimer;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/chartboost/sdk/impl/ba;->h:Ljava/util/List;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ba;->a:Lcom/chartboost/sdk/impl/ay;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/chartboost/sdk/impl/ad;->a(Landroid/content/Context;)Lcom/chartboost/sdk/impl/m;

    move-result-object p1

    iput-object p1, p0, Lcom/chartboost/sdk/impl/ba;->c:Lcom/chartboost/sdk/impl/m;

    invoke-static {}, Lcom/chartboost/sdk/impl/ay;->a()Lcom/chartboost/sdk/impl/ay;

    move-result-object p1

    iput-object p1, p0, Lcom/chartboost/sdk/impl/ba;->a:Lcom/chartboost/sdk/impl/ay;

    new-instance p1, Lcom/chartboost/sdk/Libraries/h;

    const-string v0, "CBRequestManager"

    const/4 v1, 0x0

    invoke-direct {p1, v0, v1}, Lcom/chartboost/sdk/Libraries/h;-><init>(Ljava/lang/String;Z)V

    iput-object p1, p0, Lcom/chartboost/sdk/impl/ba;->d:Lcom/chartboost/sdk/Libraries/h;

    new-instance p1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {p1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object p1, Lcom/chartboost/sdk/impl/ba;->e:Ljava/util/concurrent/ConcurrentHashMap;

    new-instance p1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {p1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object p1, Lcom/chartboost/sdk/impl/ba;->f:Ljava/util/concurrent/ConcurrentHashMap;

    new-instance p1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {p1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object p1, p0, Lcom/chartboost/sdk/impl/ba;->g:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {p0}, Lcom/chartboost/sdk/impl/ba;->m()V

    iget-object p1, p0, Lcom/chartboost/sdk/impl/ba;->a:Lcom/chartboost/sdk/impl/ay;

    invoke-virtual {p1, p0}, Lcom/chartboost/sdk/impl/ay;->addObserver(Ljava/util/Observer;)V

    return-void
.end method

.method private a(Ljava/lang/String;)Lcom/chartboost/sdk/impl/az;
    .locals 1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ba;->d:Lcom/chartboost/sdk/Libraries/h;

    invoke-virtual {v0, p1}, Lcom/chartboost/sdk/Libraries/h;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-static {p1}, Lcom/chartboost/sdk/impl/az;->a(Lcom/chartboost/sdk/Libraries/e$a;)Lcom/chartboost/sdk/impl/az;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public static a(Landroid/content/Context;)Lcom/chartboost/sdk/impl/ba;
    .locals 1

    sget-object v0, Lcom/chartboost/sdk/impl/ba;->b:Lcom/chartboost/sdk/impl/ba;

    if-nez v0, :cond_1

    const-class v0, Lcom/chartboost/sdk/impl/ba;

    monitor-enter v0

    :try_start_0
    sget-object v0, Lcom/chartboost/sdk/impl/ba;->b:Lcom/chartboost/sdk/impl/ba;

    if-nez v0, :cond_0

    new-instance v0, Lcom/chartboost/sdk/impl/ba;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/impl/ba;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/chartboost/sdk/impl/ba;->b:Lcom/chartboost/sdk/impl/ba;

    :cond_0
    const-class p0, Lcom/chartboost/sdk/impl/ba;

    monitor-exit p0

    goto :goto_1

    :goto_0
    const-class v0, Lcom/chartboost/sdk/impl/ba;

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :catchall_0
    move-exception p0

    goto :goto_0

    :cond_1
    :goto_1
    sget-object p0, Lcom/chartboost/sdk/impl/ba;->b:Lcom/chartboost/sdk/impl/ba;

    return-object p0
.end method

.method static synthetic a(Lcom/chartboost/sdk/impl/ba;)Lcom/chartboost/sdk/impl/m;
    .locals 0

    iget-object p0, p0, Lcom/chartboost/sdk/impl/ba;->c:Lcom/chartboost/sdk/impl/m;

    return-object p0
.end method

.method private a(Lcom/chartboost/sdk/impl/az;)V
    .locals 3

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Lcom/chartboost/sdk/impl/az;->k()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ba;->g:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p1}, Lcom/chartboost/sdk/impl/az;->g()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chartboost/sdk/impl/ba$b;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/ba$b;->b()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/ba$b;->c()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v0, p1}, Lcom/chartboost/sdk/impl/ba$b;->a(Lcom/chartboost/sdk/impl/az;)Lcom/chartboost/sdk/impl/az;

    move-result-object p1

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/ba$b;->a()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/chartboost/sdk/impl/ba;->d:Lcom/chartboost/sdk/Libraries/h;

    invoke-virtual {p1}, Lcom/chartboost/sdk/impl/az;->t()Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Lcom/chartboost/sdk/Libraries/h;->a(Ljava/lang/String;Lcom/chartboost/sdk/Libraries/e$a;)Ljava/io/File;

    move-result-object v1

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ba;->d:Lcom/chartboost/sdk/Libraries/h;

    invoke-virtual {p1}, Lcom/chartboost/sdk/impl/az;->t()Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/chartboost/sdk/Libraries/h;->a(Ljava/io/File;Lcom/chartboost/sdk/Libraries/e$a;)Ljava/io/File;

    move-result-object v1

    :cond_1
    :goto_0
    invoke-virtual {p1}, Lcom/chartboost/sdk/impl/az;->k()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p1}, Lcom/chartboost/sdk/impl/az;->m()Z

    move-result v0

    if-eqz v0, :cond_3

    :cond_2
    if-eqz v1, :cond_3

    sget-object v0, Lcom/chartboost/sdk/impl/ba;->e:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p1, v1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3
    return-void
.end method

.method private a(Lcom/chartboost/sdk/impl/az;Lcom/chartboost/sdk/impl/i;Lcom/chartboost/sdk/Model/CBError;Z)V
    .locals 7

    if-nez p1, :cond_0

    return-void

    :cond_0
    const-string v0, "endpoint"

    invoke-virtual {p1}, Lcom/chartboost/sdk/impl/az;->g()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/chartboost/sdk/Libraries/e;->a(Ljava/lang/String;Ljava/lang/Object;)Lcom/chartboost/sdk/Libraries/e$b;

    move-result-object v0

    const-string v1, "None"

    if-nez p2, :cond_1

    move-object p2, v1

    goto :goto_0

    :cond_1
    iget p2, p2, Lcom/chartboost/sdk/impl/i;->a:I

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    :goto_0
    const-string v2, "statuscode"

    invoke-static {v2, p2}, Lcom/chartboost/sdk/Libraries/e;->a(Ljava/lang/String;Ljava/lang/Object;)Lcom/chartboost/sdk/Libraries/e$b;

    move-result-object p2

    if-nez p3, :cond_2

    move-object v2, v1

    goto :goto_1

    :cond_2
    invoke-virtual {p3}, Lcom/chartboost/sdk/Model/CBError;->a()Lcom/chartboost/sdk/Model/CBError$a;

    move-result-object v2

    :goto_1
    const-string v3, "error"

    invoke-static {v3, v2}, Lcom/chartboost/sdk/Libraries/e;->a(Ljava/lang/String;Ljava/lang/Object;)Lcom/chartboost/sdk/Libraries/e$b;

    move-result-object v2

    if-nez p3, :cond_3

    goto :goto_2

    :cond_3
    invoke-virtual {p3}, Lcom/chartboost/sdk/Model/CBError;->b()Ljava/lang/String;

    move-result-object v1

    :goto_2
    const/4 p3, 0x5

    new-array p3, p3, [Lcom/chartboost/sdk/Libraries/e$b;

    const/4 v3, 0x0

    aput-object v0, p3, v3

    const/4 v0, 0x1

    aput-object p2, p3, v0

    const/4 p2, 0x2

    aput-object v2, p3, p2

    const-string p2, "errorDescription"

    invoke-static {p2, v1}, Lcom/chartboost/sdk/Libraries/e;->a(Ljava/lang/String;Ljava/lang/Object;)Lcom/chartboost/sdk/Libraries/e$b;

    move-result-object p2

    const/4 v0, 0x3

    aput-object p2, p3, v0

    invoke-virtual {p1}, Lcom/chartboost/sdk/impl/az;->o()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const-string p2, "retryCount"

    invoke-static {p2, p1}, Lcom/chartboost/sdk/Libraries/e;->a(Ljava/lang/String;Ljava/lang/Object;)Lcom/chartboost/sdk/Libraries/e$b;

    move-result-object p1

    const/4 p2, 0x4

    aput-object p1, p3, p2

    invoke-static {p3}, Lcom/chartboost/sdk/Libraries/e;->a([Lcom/chartboost/sdk/Libraries/e$b;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object p1

    if-eqz p4, :cond_4

    const-string p2, "success"

    goto :goto_3

    :cond_4
    const-string p2, "failure"

    :goto_3
    move-object v2, p2

    const/4 v5, 0x0

    invoke-virtual {p1}, Lcom/chartboost/sdk/Libraries/e$a;->e()Lorg/json/JSONObject;

    move-result-object v6

    const-string v0, "request_manager"

    const-string v1, "request"

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static/range {v0 .. v6}, Lcom/chartboost/sdk/Tracking/a;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void
.end method

.method static synthetic a(Lcom/chartboost/sdk/impl/ba;Lcom/chartboost/sdk/impl/az;Lcom/chartboost/sdk/impl/i;Lcom/chartboost/sdk/Model/CBError;Z)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/chartboost/sdk/impl/ba;->a(Lcom/chartboost/sdk/impl/az;Lcom/chartboost/sdk/impl/i;Lcom/chartboost/sdk/Model/CBError;Z)V

    return-void
.end method

.method static synthetic b(Lcom/chartboost/sdk/impl/ba;)Lcom/chartboost/sdk/Libraries/h;
    .locals 0

    iget-object p0, p0, Lcom/chartboost/sdk/impl/ba;->d:Lcom/chartboost/sdk/Libraries/h;

    return-object p0
.end method

.method public static b()V
    .locals 3

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const-class v1, Lcom/chartboost/sdk/Libraries/c;

    monitor-enter v1

    :try_start_0
    sget-object v1, Lcom/chartboost/sdk/impl/ba;->h:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    sget-object v1, Lcom/chartboost/sdk/impl/ba;->h:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    const-class v1, Lcom/chartboost/sdk/Libraries/c;

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Runnable;

    invoke-static {}, Lcom/chartboost/sdk/impl/ax;->a()Ljava/util/concurrent/ExecutorService;

    move-result-object v2

    invoke-interface {v2, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    goto :goto_0

    :cond_0
    return-void

    :goto_1
    :try_start_1
    const-class v1, Lcom/chartboost/sdk/Libraries/c;

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    :catchall_0
    move-exception v0

    goto :goto_1
.end method

.method static synthetic c(Lcom/chartboost/sdk/impl/ba;)Ljava/util/concurrent/ConcurrentHashMap;
    .locals 0

    iget-object p0, p0, Lcom/chartboost/sdk/impl/ba;->g:Ljava/util/concurrent/ConcurrentHashMap;

    return-object p0
.end method

.method static synthetic d(Lcom/chartboost/sdk/impl/ba;)Lcom/chartboost/sdk/impl/ay;
    .locals 0

    iget-object p0, p0, Lcom/chartboost/sdk/impl/ba;->a:Lcom/chartboost/sdk/impl/ay;

    return-object p0
.end method

.method public static d()V
    .locals 7

    const-class v0, Lcom/chartboost/sdk/impl/ba;

    monitor-enter v0

    :try_start_0
    invoke-static {}, Lcom/chartboost/sdk/Libraries/h;->c()Lcom/chartboost/sdk/Libraries/h;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/h;->a()[Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_3

    array-length v2, v1

    if-lez v2, :cond_3

    array-length v2, v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v3, 0x0

    :goto_1
    if-ge v3, v2, :cond_3

    aget-object v4, v1, v3

    :try_start_1
    invoke-virtual {v0, v4}, Lcom/chartboost/sdk/Libraries/h;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v5

    invoke-virtual {v5}, Lcom/chartboost/sdk/Libraries/e$a;->c()Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-virtual {v0, v4}, Lcom/chartboost/sdk/Libraries/h;->b(Ljava/lang/String;)V

    invoke-static {v5}, Lcom/chartboost/sdk/impl/az;->a(Lcom/chartboost/sdk/Libraries/e$a;)Lcom/chartboost/sdk/impl/az;

    move-result-object v4

    if-eqz v4, :cond_1

    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Lcom/chartboost/sdk/impl/az;->a(Z)V

    invoke-virtual {v4}, Lcom/chartboost/sdk/impl/az;->s()V

    goto :goto_2

    :cond_1
    const-string v4, "CBRequestManager"

    const-string v5, "Error processing video completeion event"

    invoke-static {v4, v5}, Lcom/chartboost/sdk/Libraries/CBLogging;->b(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_2
    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :catch_0
    move-exception v0

    :try_start_2
    const-string v1, "CBRequestManager"

    const-string v2, "Error executing saved requests"

    invoke-static {v1, v2, v0}, Lcom/chartboost/sdk/Libraries/CBLogging;->b(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :cond_3
    const-class v0, Lcom/chartboost/sdk/impl/ba;

    monitor-exit v0

    return-void

    :catchall_0
    move-exception v0

    const-class v1, Lcom/chartboost/sdk/impl/ba;

    monitor-exit v1

    throw v0
.end method

.method public static h()Z
    .locals 2

    const-class v0, Lcom/chartboost/sdk/impl/ba;

    monitor-enter v0

    :try_start_0
    sget-object v0, Lcom/chartboost/sdk/impl/ba;->f:Ljava/util/concurrent/ConcurrentHashMap;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->isEmpty()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const-class v1, Lcom/chartboost/sdk/impl/ba;

    monitor-exit v1

    return v0

    :catchall_0
    move-exception v0

    const-class v1, Lcom/chartboost/sdk/impl/ba;

    monitor-exit v1

    throw v0
.end method

.method static synthetic k()Ljava/util/concurrent/ConcurrentHashMap;
    .locals 1

    sget-object v0, Lcom/chartboost/sdk/impl/ba;->e:Ljava/util/concurrent/ConcurrentHashMap;

    return-object v0
.end method

.method static synthetic l()Ljava/util/concurrent/ConcurrentHashMap;
    .locals 1

    sget-object v0, Lcom/chartboost/sdk/impl/ba;->f:Ljava/util/concurrent/ConcurrentHashMap;

    return-object v0
.end method

.method private m()V
    .locals 4

    new-instance v0, Lcom/chartboost/sdk/impl/ba$b;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/impl/ba$b;-><init>(Lcom/chartboost/sdk/impl/ba;)V

    const-string v1, "track_info"

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/ba$b;->a(Ljava/lang/String;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/ba$b;->a(Z)V

    iget-object v1, p0, Lcom/chartboost/sdk/impl/ba;->g:Ljava/util/concurrent/ConcurrentHashMap;

    const-string v2, "/post-install-event/"

    const-string v3, "tracking"

    invoke-virtual {v2, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public a()Lcom/chartboost/sdk/impl/m;
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ba;->c:Lcom/chartboost/sdk/impl/m;

    return-object v0
.end method

.method protected a(Lcom/chartboost/sdk/impl/az;Lcom/chartboost/sdk/impl/az$c;)V
    .locals 6

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ba;->a:Lcom/chartboost/sdk/impl/ay;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/ay;->c()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_4

    new-instance v0, Lcom/chartboost/sdk/Model/CBError;

    sget-object v2, Lcom/chartboost/sdk/Model/CBError$a;->b:Lcom/chartboost/sdk/Model/CBError$a;

    const-string v3, "Internet Unavailable"

    invoke-direct {v0, v2, v3}, Lcom/chartboost/sdk/Model/CBError;-><init>(Lcom/chartboost/sdk/Model/CBError$a;Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Lcom/chartboost/sdk/impl/az;->d(Z)V

    invoke-virtual {p1}, Lcom/chartboost/sdk/impl/az;->h()Z

    move-result v2

    if-nez v2, :cond_3

    invoke-virtual {p1}, Lcom/chartboost/sdk/impl/az;->p()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {p1, v1}, Lcom/chartboost/sdk/impl/az;->c(Z)V

    invoke-direct {p0, p1}, Lcom/chartboost/sdk/impl/ba;->a(Lcom/chartboost/sdk/impl/az;)V

    :cond_1
    const/4 v2, 0x0

    invoke-direct {p0, p1, v2, v0, v1}, Lcom/chartboost/sdk/impl/ba;->a(Lcom/chartboost/sdk/impl/az;Lcom/chartboost/sdk/impl/i;Lcom/chartboost/sdk/Model/CBError;Z)V

    if-eqz p2, :cond_2

    invoke-virtual {p1}, Lcom/chartboost/sdk/impl/az;->g()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lcom/chartboost/sdk/Model/CBError;->b()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/Object;

    aput-object v3, v5, v1

    const/4 v1, 0x1

    aput-object v4, v5, v1

    const-string v1, "request %s failed with error : %s"

    invoke-static {v1, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "Network failure"

    invoke-static {v3, v1}, Lcom/chartboost/sdk/Libraries/CBLogging;->b(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_2
    invoke-interface {p2, v2, p1, v0}, Lcom/chartboost/sdk/impl/az$c;->a(Lcom/chartboost/sdk/Libraries/e$a;Lcom/chartboost/sdk/impl/az;Lcom/chartboost/sdk/Model/CBError;)V

    :cond_3
    :goto_0
    return-void

    :cond_4
    invoke-virtual {p1}, Lcom/chartboost/sdk/impl/az;->h()Z

    move-result p2

    if-nez p2, :cond_5

    invoke-virtual {p1}, Lcom/chartboost/sdk/impl/az;->p()Z

    move-result p2

    if-eqz p2, :cond_5

    invoke-virtual {p1, v1}, Lcom/chartboost/sdk/impl/az;->c(Z)V

    invoke-direct {p0, p1}, Lcom/chartboost/sdk/impl/ba;->a(Lcom/chartboost/sdk/impl/az;)V

    :cond_5
    new-instance p2, Lcom/chartboost/sdk/impl/ba$e;

    invoke-direct {p2, p0, p1}, Lcom/chartboost/sdk/impl/ba$e;-><init>(Lcom/chartboost/sdk/impl/ba;Lcom/chartboost/sdk/impl/az;)V

    invoke-virtual {p0, p2}, Lcom/chartboost/sdk/impl/ba;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public a(Ljava/lang/Runnable;)V
    .locals 2

    const-class v0, Lcom/chartboost/sdk/Libraries/c;

    monitor-enter v0

    :try_start_0
    invoke-static {}, Lcom/chartboost/sdk/Libraries/c;->c()Lcom/chartboost/sdk/Libraries/c$a;

    move-result-object v0

    sget-object v1, Lcom/chartboost/sdk/Libraries/c$a;->a:Lcom/chartboost/sdk/Libraries/c$a;

    if-eq v0, v1, :cond_1

    sget-object v1, Lcom/chartboost/sdk/Libraries/c$a;->b:Lcom/chartboost/sdk/Libraries/c$a;

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    goto :goto_1

    :cond_1
    :goto_0
    sget-object v0, Lcom/chartboost/sdk/impl/ba;->h:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v0, 0x0

    :goto_1
    const-class v1, Lcom/chartboost/sdk/Libraries/c;

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_2

    invoke-static {}, Lcom/chartboost/sdk/impl/ax;->a()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_2
    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    const-class v0, Lcom/chartboost/sdk/Libraries/c;

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public c()V
    .locals 8

    monitor-enter p0

    :try_start_0
    sget-object v0, Lcom/chartboost/sdk/impl/ba;->e:Ljava/util/concurrent/ConcurrentHashMap;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Lcom/chartboost/sdk/impl/ba;->e:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chartboost/sdk/impl/az;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/chartboost/sdk/impl/az;->q()Z

    move-result v2

    if-nez v2, :cond_0

    invoke-virtual {v1}, Lcom/chartboost/sdk/impl/az;->o()I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v1, v2}, Lcom/chartboost/sdk/impl/az;->a(I)V

    invoke-virtual {v1}, Lcom/chartboost/sdk/impl/az;->r()Lcom/chartboost/sdk/impl/az$c;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/chartboost/sdk/impl/az;->a(Lcom/chartboost/sdk/impl/az$c;)V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ba;->d:Lcom/chartboost/sdk/Libraries/h;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/h;->a()[Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3

    array-length v1, v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_1
    if-ge v3, v1, :cond_3

    aget-object v4, v0, v3

    :try_start_1
    invoke-direct {p0, v4}, Lcom/chartboost/sdk/impl/ba;->a(Ljava/lang/String;)Lcom/chartboost/sdk/impl/az;

    move-result-object v5

    if-eqz v5, :cond_2

    sget-object v6, Lcom/chartboost/sdk/impl/ba;->e:Ljava/util/concurrent/ConcurrentHashMap;

    iget-object v7, p0, Lcom/chartboost/sdk/impl/ba;->d:Lcom/chartboost/sdk/Libraries/h;

    invoke-virtual {v7, v4}, Lcom/chartboost/sdk/Libraries/h;->d(Ljava/lang/String;)Ljava/io/File;

    move-result-object v4

    invoke-virtual {v6, v5, v4}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v5, v2}, Lcom/chartboost/sdk/impl/az;->c(Z)V

    invoke-virtual {v5}, Lcom/chartboost/sdk/impl/az;->o()I

    move-result v4

    add-int/lit8 v4, v4, 0x1

    invoke-virtual {v5, v4}, Lcom/chartboost/sdk/impl/az;->a(I)V

    invoke-virtual {v5}, Lcom/chartboost/sdk/impl/az;->r()Lcom/chartboost/sdk/impl/az$c;

    move-result-object v4

    invoke-virtual {v5, v4}, Lcom/chartboost/sdk/impl/az;->a(Lcom/chartboost/sdk/impl/az$c;)V

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_3
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ba;->e()V

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ba;->f()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public e()V
    .locals 10

    invoke-static {}, Lcom/chartboost/sdk/Tracking/a;->a()Lcom/chartboost/sdk/Tracking/a;

    move-result-object v0

    invoke-static {}, Lcom/chartboost/sdk/b;->m()Z

    move-result v1

    if-nez v1, :cond_1

    sget-object v1, Lcom/chartboost/sdk/impl/ba;->f:Ljava/util/concurrent/ConcurrentHashMap;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentHashMap;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    sget-object v1, Lcom/chartboost/sdk/impl/ba;->f:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    :cond_0
    invoke-virtual {v0}, Lcom/chartboost/sdk/Tracking/a;->l()Lcom/chartboost/sdk/Libraries/h;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/h;->b()V

    return-void

    :cond_1
    monitor-enter p0

    :try_start_0
    sget-object v1, Lcom/chartboost/sdk/impl/ba;->f:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentHashMap;->isEmpty()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_4

    :try_start_1
    invoke-virtual {v0}, Lcom/chartboost/sdk/Tracking/a;->l()Lcom/chartboost/sdk/Libraries/h;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Lcom/chartboost/sdk/Libraries/h;->a()[Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_2
    const/4 v2, 0x0

    :goto_0
    if-eqz v2, :cond_6

    array-length v3, v2
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v4, 0x0

    :goto_1
    if-ge v4, v3, :cond_6

    aget-object v5, v2, v4

    :try_start_2
    invoke-virtual {v0, v5}, Lcom/chartboost/sdk/Tracking/a;->b(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_3

    invoke-virtual {v1, v5}, Lcom/chartboost/sdk/Libraries/h;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v6

    invoke-virtual {v6}, Lcom/chartboost/sdk/Libraries/e$a;->c()Z

    move-result v7

    if-eqz v7, :cond_3

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "CBRequestManager"

    const-string v9, "### Flushing out "

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, "track events from cache to server..."

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v8, v7}, Lcom/chartboost/sdk/Libraries/CBLogging;->a(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Lcom/chartboost/sdk/Tracking/a;->a(Lcom/chartboost/sdk/Libraries/e$a;)Lcom/chartboost/sdk/impl/az;

    move-result-object v6

    sget-object v7, Lcom/chartboost/sdk/impl/ba;->f:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, v5}, Lcom/chartboost/sdk/Libraries/h;->d(Ljava/lang/String;)Ljava/io/File;

    move-result-object v5

    invoke-virtual {v7, v6, v5}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v6}, Lcom/chartboost/sdk/impl/az;->s()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :cond_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :catch_0
    move-exception v0

    :try_start_3
    const-string v1, "CBRequestManager"

    const-string v2, "Error executing saved requests"

    invoke-static {v1, v2, v0}, Lcom/chartboost/sdk/Libraries/CBLogging;->b(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_3

    :cond_4
    sget-object v0, Lcom/chartboost/sdk/impl/ba;->f:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_5
    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chartboost/sdk/impl/az;

    if-eqz v1, :cond_5

    invoke-virtual {v1}, Lcom/chartboost/sdk/impl/az;->q()Z

    move-result v2

    if-nez v2, :cond_5

    invoke-virtual {v1}, Lcom/chartboost/sdk/impl/az;->o()I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v1, v2}, Lcom/chartboost/sdk/impl/az;->a(I)V

    invoke-virtual {v1}, Lcom/chartboost/sdk/impl/az;->r()Lcom/chartboost/sdk/impl/az$c;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/chartboost/sdk/impl/az;->a(Lcom/chartboost/sdk/impl/az$c;)V

    goto :goto_2

    :cond_6
    :goto_3
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw v0
.end method

.method public f()V
    .locals 7

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ba;->i:Landroid/os/CountDownTimer;

    if-nez v0, :cond_0

    new-instance v1, Lcom/chartboost/sdk/impl/ba$1;

    const-wide/32 v3, 0x3a980

    const-wide/16 v5, 0x3e8

    move-object v2, p0

    invoke-direct/range {v1 .. v6}, Lcom/chartboost/sdk/impl/ba$1;-><init>(Lcom/chartboost/sdk/impl/ba;JJ)V

    invoke-virtual {v1}, Lcom/chartboost/sdk/impl/ba$1;->start()Landroid/os/CountDownTimer;

    move-result-object v0

    iput-object v0, v2, Lcom/chartboost/sdk/impl/ba;->i:Landroid/os/CountDownTimer;

    return-void

    :cond_0
    move-object v2, p0

    return-void
.end method

.method public g()V
    .locals 2

    const-string v0, "CBRequestManager"

    const-string v1, "Timer stopped:"

    invoke-static {v0, v1}, Lcom/chartboost/sdk/Libraries/CBLogging;->a(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ba;->i:Landroid/os/CountDownTimer;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/os/CountDownTimer;->cancel()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ba;->i:Landroid/os/CountDownTimer;

    :cond_0
    return-void
.end method

.method public i()Ljava/util/concurrent/ConcurrentHashMap;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Lcom/chartboost/sdk/impl/az;",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/chartboost/sdk/impl/ba;->e:Ljava/util/concurrent/ConcurrentHashMap;

    return-object v0
.end method

.method public j()Lcom/chartboost/sdk/Libraries/h;
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ba;->d:Lcom/chartboost/sdk/Libraries/h;

    return-object v0
.end method

.method public update(Ljava/util/Observable;Ljava/lang/Object;)V
    .locals 0

    iget-object p1, p0, Lcom/chartboost/sdk/impl/ba;->i:Landroid/os/CountDownTimer;

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ba;->g()V

    :cond_0
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ba;->c()V

    return-void
.end method
