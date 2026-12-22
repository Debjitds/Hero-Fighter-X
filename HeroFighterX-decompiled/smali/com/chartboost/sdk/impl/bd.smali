.class public Lcom/chartboost/sdk/impl/bd;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chartboost/sdk/impl/bd$a;,
        Lcom/chartboost/sdk/impl/bd$b;,
        Lcom/chartboost/sdk/impl/bd$c;
    }
.end annotation


# static fields
.field public static a:Lcom/chartboost/sdk/impl/bd; = null

.field private static final b:Ljava/lang/String; = "bd"

.field private static c:Lcom/chartboost/sdk/Libraries/h;

.field private static d:Lcom/chartboost/sdk/impl/m;

.field private static e:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/Integer;",
            "Lcom/chartboost/sdk/impl/bd$b;",
            ">;"
        }
    .end annotation
.end field

.field private static f:Lcom/chartboost/sdk/impl/bd$a;

.field private static g:Lcom/chartboost/sdk/impl/bd$a;

.field private static h:Ljava/util/concurrent/atomic/AtomicInteger;

.field private static i:Ljava/util/concurrent/atomic/AtomicInteger;

.field private static j:Z

.field private static k:Z

.field private static l:Ljava/util/Observer;

.field private static m:Lcom/chartboost/sdk/impl/az$c;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    sput-object v0, Lcom/chartboost/sdk/impl/bd;->h:Ljava/util/concurrent/atomic/AtomicInteger;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    sput-object v0, Lcom/chartboost/sdk/impl/bd;->i:Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v0, 0x1

    sput-boolean v0, Lcom/chartboost/sdk/impl/bd;->j:Z

    const/4 v0, 0x0

    sput-boolean v0, Lcom/chartboost/sdk/impl/bd;->k:Z

    new-instance v0, Lcom/chartboost/sdk/impl/bd$1;

    invoke-direct {v0}, Lcom/chartboost/sdk/impl/bd$1;-><init>()V

    sput-object v0, Lcom/chartboost/sdk/impl/bd;->l:Ljava/util/Observer;

    new-instance v0, Lcom/chartboost/sdk/impl/bd$2;

    invoke-direct {v0}, Lcom/chartboost/sdk/impl/bd$2;-><init>()V

    sput-object v0, Lcom/chartboost/sdk/impl/bd;->m:Lcom/chartboost/sdk/impl/az$c;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/chartboost/sdk/impl/bd$a;)Lcom/chartboost/sdk/impl/bd$a;
    .locals 0

    sput-object p0, Lcom/chartboost/sdk/impl/bd;->f:Lcom/chartboost/sdk/impl/bd$a;

    return-object p0
.end method

.method public static a()Lcom/chartboost/sdk/impl/bd;
    .locals 2

    const-class v0, Lcom/chartboost/sdk/impl/bd;

    monitor-enter v0

    :try_start_0
    sget-object v0, Lcom/chartboost/sdk/impl/bd;->a:Lcom/chartboost/sdk/impl/bd;

    if-nez v0, :cond_0

    new-instance v0, Lcom/chartboost/sdk/impl/bd;

    invoke-direct {v0}, Lcom/chartboost/sdk/impl/bd;-><init>()V

    sput-object v0, Lcom/chartboost/sdk/impl/bd;->a:Lcom/chartboost/sdk/impl/bd;

    invoke-static {}, Lcom/chartboost/sdk/impl/bd;->k()V

    :cond_0
    sget-object v0, Lcom/chartboost/sdk/impl/bd;->a:Lcom/chartboost/sdk/impl/bd;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-class v1, Lcom/chartboost/sdk/impl/bd;

    monitor-exit v1

    return-object v0

    :catchall_0
    move-exception v0

    const-class v1, Lcom/chartboost/sdk/impl/bd;

    monitor-exit v1

    throw v0
.end method

.method public static a(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/chartboost/sdk/impl/bd;->c:Lcom/chartboost/sdk/Libraries/h;

    invoke-virtual {v0, p0}, Lcom/chartboost/sdk/Libraries/h;->c(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/chartboost/sdk/impl/bd;->c:Lcom/chartboost/sdk/Libraries/h;

    invoke-virtual {v0, p0}, Lcom/chartboost/sdk/Libraries/h;->d(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static a(Lcom/chartboost/sdk/Libraries/e$a;)V
    .locals 8

    const-class v0, Lcom/chartboost/sdk/impl/bd;

    monitor-enter v0

    :try_start_0
    invoke-static {}, Lcom/chartboost/sdk/Tracking/a;->e()V

    invoke-static {}, Lcom/chartboost/sdk/b;->x()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_2

    :cond_0
    if-eqz p0, :cond_6

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    invoke-static {}, Lcom/chartboost/sdk/impl/bd;->c()[Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    invoke-virtual {p0}, Lcom/chartboost/sdk/Libraries/e$a;->o()I

    move-result v5

    if-ge v4, v5, :cond_4

    invoke-virtual {p0, v4}, Lcom/chartboost/sdk/Libraries/e$a;->c(I)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v5

    const-string v6, "id"

    invoke-virtual {v5, v6}, Lcom/chartboost/sdk/Libraries/e$a;->b(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_3

    const-string v6, "video"

    invoke-virtual {v5, v6}, Lcom/chartboost/sdk/Libraries/e$a;->b(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_1

    goto :goto_1

    :cond_1
    const-string v6, "id"

    invoke-virtual {v5, v6}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "video"

    invoke-virtual {v5, v7}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    sget-object v7, Lcom/chartboost/sdk/impl/bd;->c:Lcom/chartboost/sdk/Libraries/h;

    invoke-virtual {v7, v6}, Lcom/chartboost/sdk/Libraries/h;->c(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_2

    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_2

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_2

    invoke-virtual {v1, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    if-nez v7, :cond_2

    invoke-virtual {v1, v6, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v7, Lcom/chartboost/sdk/impl/bd;->i:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v7}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    :cond_2
    invoke-virtual {v0, v6, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3
    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_4
    sget-boolean p0, Lcom/chartboost/sdk/impl/bd;->j:Z

    if-eqz p0, :cond_5

    sput-boolean v3, Lcom/chartboost/sdk/impl/bd;->j:Z

    :cond_5
    sget-object p0, Lcom/chartboost/sdk/impl/bd;->b:Ljava/lang/String;

    const-string v3, "Synchronizing videos with the list got from the server"

    invoke-static {p0, v3}, Lcom/chartboost/sdk/Libraries/CBLogging;->a(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0, v2}, Lcom/chartboost/sdk/impl/bd;->a(Ljava/util/HashMap;[Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/util/HashMap;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_6

    invoke-static {v1}, Lcom/chartboost/sdk/impl/bd;->a(Ljava/util/HashMap;)V

    sget-object p0, Lcom/chartboost/sdk/impl/bd$a;->b:Lcom/chartboost/sdk/impl/bd$a;

    sput-object p0, Lcom/chartboost/sdk/impl/bd;->g:Lcom/chartboost/sdk/impl/bd$a;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_6
    :goto_2
    const-class p0, Lcom/chartboost/sdk/impl/bd;

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p0

    const-class v0, Lcom/chartboost/sdk/impl/bd;

    monitor-exit v0

    throw p0
.end method

.method private static a(Ljava/util/HashMap;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-class v0, Lcom/chartboost/sdk/impl/bd;

    monitor-enter v0

    :try_start_0
    invoke-virtual {p0}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    new-instance v2, Lcom/chartboost/sdk/impl/bd$c;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Lcom/chartboost/sdk/impl/bd$c;-><init>(Lcom/chartboost/sdk/impl/bd$1;)V

    new-instance v3, Lcom/chartboost/sdk/impl/bd$b;

    invoke-virtual {p0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    const/4 v5, 0x0

    invoke-direct {v3, v5, v4, v2, v1}, Lcom/chartboost/sdk/impl/bd$b;-><init>(ILjava/lang/String;Lcom/chartboost/sdk/impl/bd$c;Ljava/lang/String;)V

    new-instance v4, Lcom/chartboost/sdk/impl/d;

    const/16 v6, 0x7530

    const/4 v7, 0x0

    invoke-direct {v4, v6, v5, v7}, Lcom/chartboost/sdk/impl/d;-><init>(IIF)V

    invoke-virtual {v3, v4}, Lcom/chartboost/sdk/impl/bd$b;->a(Lcom/chartboost/sdk/impl/p;)Lcom/chartboost/sdk/impl/l;

    invoke-static {v2, v3}, Lcom/chartboost/sdk/impl/bd$c;->a(Lcom/chartboost/sdk/impl/bd$c;Lcom/chartboost/sdk/impl/bd$b;)Lcom/chartboost/sdk/impl/bd$b;

    sget-object v2, Lcom/chartboost/sdk/impl/bd;->l:Ljava/util/Observer;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v3, v2}, Lcom/chartboost/sdk/impl/bd$b;->a(Ljava/lang/Object;)Lcom/chartboost/sdk/impl/l;

    invoke-virtual {p0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v2, v1}, Lcom/chartboost/sdk/Tracking/a;->a(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v2, Lcom/chartboost/sdk/impl/bd;->d:Lcom/chartboost/sdk/impl/m;

    invoke-virtual {v2, v3}, Lcom/chartboost/sdk/impl/m;->a(Lcom/chartboost/sdk/impl/l;)Lcom/chartboost/sdk/impl/l;

    sget-object v2, Lcom/chartboost/sdk/impl/bd;->b:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Downloading video:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/chartboost/sdk/Libraries/CBLogging;->a(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_0
    const-class p0, Lcom/chartboost/sdk/impl/bd;

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p0

    const-class v0, Lcom/chartboost/sdk/impl/bd;

    monitor-exit v0

    throw p0
.end method

.method private static a(Ljava/util/HashMap;[Ljava/lang/String;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;[",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    const-class v0, Lcom/chartboost/sdk/impl/bd;

    monitor-enter v0

    if-eqz p0, :cond_1

    if-eqz p1, :cond_1

    :try_start_0
    array-length v0, p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p1, v1

    :try_start_1
    invoke-virtual {p0, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    sget-object v3, Lcom/chartboost/sdk/impl/bd;->c:Lcom/chartboost/sdk/Libraries/h;

    invoke-virtual {v3, v2}, Lcom/chartboost/sdk/Libraries/h;->d(Ljava/lang/String;)Ljava/io/File;

    move-result-object v3

    if-eqz v3, :cond_0

    const-string v4, ".nomedia"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    sget-object v2, Lcom/chartboost/sdk/impl/bd;->b:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Deleting video: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Lcom/chartboost/sdk/Libraries/CBLogging;->e(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v2, Lcom/chartboost/sdk/impl/bd;->c:Lcom/chartboost/sdk/Libraries/h;

    invoke-virtual {v2, v3}, Lcom/chartboost/sdk/Libraries/h;->c(Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :catchall_0
    move-exception p0

    const-class p1, Lcom/chartboost/sdk/impl/bd;

    monitor-exit p1

    throw p0

    :cond_1
    const-class p0, Lcom/chartboost/sdk/impl/bd;

    monitor-exit p0

    return-void
.end method

.method static synthetic b(Lcom/chartboost/sdk/impl/bd$a;)Lcom/chartboost/sdk/impl/bd$a;
    .locals 0

    sput-object p0, Lcom/chartboost/sdk/impl/bd;->g:Lcom/chartboost/sdk/impl/bd$a;

    return-object p0
.end method

.method public static b(Lcom/chartboost/sdk/Libraries/e$a;)Ljava/lang/String;
    .locals 2

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    const-string v1, "assets"

    invoke-virtual {p0, v1}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object p0

    invoke-virtual {p0}, Lcom/chartboost/sdk/Libraries/e$a;->b()Z

    move-result v1

    if-eqz v1, :cond_1

    return-object v0

    :cond_1
    invoke-static {}, Lcom/chartboost/sdk/Libraries/CBUtility;->c()Lcom/chartboost/sdk/Libraries/f;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chartboost/sdk/Libraries/f;->b()Z

    move-result v1

    if-eqz v1, :cond_2

    const-string v1, "video-portrait"

    goto :goto_0

    :cond_2
    const-string v1, "video-landscape"

    :goto_0
    invoke-virtual {p0, v1}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object p0

    invoke-virtual {p0}, Lcom/chartboost/sdk/Libraries/e$a;->b()Z

    move-result v1

    if-eqz v1, :cond_3

    return-object v0

    :cond_3
    const-string v1, "id"

    invoke-virtual {p0, v1}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_4

    return-object v0

    :cond_4
    invoke-static {p0}, Lcom/chartboost/sdk/impl/bd;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static b()V
    .locals 7

    const-class v0, Lcom/chartboost/sdk/impl/bd;

    monitor-enter v0

    :try_start_0
    sget-boolean v0, Lcom/chartboost/sdk/impl/bd;->k:Z

    if-nez v0, :cond_0

    invoke-static {}, Lcom/chartboost/sdk/impl/bd;->k()V

    :cond_0
    invoke-static {}, Lcom/chartboost/sdk/b;->x()Z

    move-result v0

    if-nez v0, :cond_1

    goto/16 :goto_1

    :cond_1
    sget-object v0, Lcom/chartboost/sdk/impl/bd;->b:Ljava/lang/String;

    const-string v1, "Prefetching the Video list"

    invoke-static {v0, v1}, Lcom/chartboost/sdk/Libraries/CBLogging;->a(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v1, Lcom/chartboost/sdk/impl/bd$a;->b:Lcom/chartboost/sdk/impl/bd$a;

    sget-object v2, Lcom/chartboost/sdk/impl/bd;->f:Lcom/chartboost/sdk/impl/bd$a;

    if-eq v1, v2, :cond_4

    sget-object v1, Lcom/chartboost/sdk/impl/bd$a;->b:Lcom/chartboost/sdk/impl/bd$a;

    sget-object v2, Lcom/chartboost/sdk/impl/bd;->g:Lcom/chartboost/sdk/impl/bd$a;

    if-eq v1, v2, :cond_4

    sget-object v1, Lcom/chartboost/sdk/impl/bd;->e:Ljava/util/concurrent/ConcurrentHashMap;

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentHashMap;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    sget-object v1, Lcom/chartboost/sdk/impl/bd;->e:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    sget-object v1, Lcom/chartboost/sdk/impl/bd;->d:Lcom/chartboost/sdk/impl/m;

    sget-object v2, Lcom/chartboost/sdk/impl/bd;->l:Ljava/util/Observer;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/chartboost/sdk/impl/m;->a(Ljava/lang/Object;)V

    sget-object v1, Lcom/chartboost/sdk/impl/bd$a;->a:Lcom/chartboost/sdk/impl/bd$a;

    sput-object v1, Lcom/chartboost/sdk/impl/bd;->g:Lcom/chartboost/sdk/impl/bd$a;

    const-string v1, "prefetchVideo: Clearing all volley request for new start"

    invoke-static {v0, v1}, Lcom/chartboost/sdk/Libraries/CBLogging;->a(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_2
    sget-object v0, Lcom/chartboost/sdk/impl/bd$a;->b:Lcom/chartboost/sdk/impl/bd$a;

    sput-object v0, Lcom/chartboost/sdk/impl/bd;->f:Lcom/chartboost/sdk/impl/bd$a;

    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    invoke-static {}, Lcom/chartboost/sdk/impl/bd;->c()[Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_3

    invoke-static {}, Lcom/chartboost/sdk/impl/bd;->c()[Ljava/lang/String;

    move-result-object v1

    array-length v3, v1

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_3

    aget-object v5, v1, v4

    invoke-virtual {v0, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_3
    invoke-static {}, Lcom/chartboost/sdk/Tracking/a;->d()V

    sget-object v1, Lcom/chartboost/sdk/impl/bd;->i:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    sget-object v1, Lcom/chartboost/sdk/impl/bd;->h:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    new-instance v1, Lcom/chartboost/sdk/impl/az;

    const-string v3, "/api/video-prefetch"

    invoke-direct {v1, v3}, Lcom/chartboost/sdk/impl/az;-><init>(Ljava/lang/String;)V

    const-string v3, "local-videos"

    invoke-virtual {v1, v3, v0}, Lcom/chartboost/sdk/impl/az;->a(Ljava/lang/String;Ljava/lang/Object;)V

    const/4 v0, 0x2

    new-array v3, v0, [Lcom/chartboost/sdk/Libraries/g$k;

    const-string v4, "status"

    sget-object v5, Lcom/chartboost/sdk/Libraries/a;->a:Lcom/chartboost/sdk/Libraries/g$a;

    invoke-static {v4, v5}, Lcom/chartboost/sdk/Libraries/g;->a(Ljava/lang/String;Lcom/chartboost/sdk/Libraries/g$a;)Lcom/chartboost/sdk/Libraries/g$k;

    move-result-object v4

    aput-object v4, v3, v2

    const-string v4, "videos"

    new-array v0, v0, [Lcom/chartboost/sdk/Libraries/g$k;

    const-string v5, "video"

    invoke-static {}, Lcom/chartboost/sdk/Libraries/g;->a()Lcom/chartboost/sdk/Libraries/g$a;

    move-result-object v6

    invoke-static {v6}, Lcom/chartboost/sdk/Libraries/g;->a(Lcom/chartboost/sdk/Libraries/g$a;)Lcom/chartboost/sdk/Libraries/g$a;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/chartboost/sdk/Libraries/g;->a(Ljava/lang/String;Lcom/chartboost/sdk/Libraries/g$a;)Lcom/chartboost/sdk/Libraries/g$k;

    move-result-object v5

    aput-object v5, v0, v2

    const-string v2, "id"

    invoke-static {}, Lcom/chartboost/sdk/Libraries/g;->a()Lcom/chartboost/sdk/Libraries/g$a;

    move-result-object v5

    invoke-static {v2, v5}, Lcom/chartboost/sdk/Libraries/g;->a(Ljava/lang/String;Lcom/chartboost/sdk/Libraries/g$a;)Lcom/chartboost/sdk/Libraries/g$k;

    move-result-object v2

    const/4 v5, 0x1

    aput-object v2, v0, v5

    invoke-static {v0}, Lcom/chartboost/sdk/Libraries/g;->a([Lcom/chartboost/sdk/Libraries/g$k;)Lcom/chartboost/sdk/Libraries/g$a;

    move-result-object v0

    invoke-static {v0}, Lcom/chartboost/sdk/Libraries/g;->b(Lcom/chartboost/sdk/Libraries/g$a;)Lcom/chartboost/sdk/Libraries/g$a;

    move-result-object v0

    invoke-static {v4, v0}, Lcom/chartboost/sdk/Libraries/g;->a(Ljava/lang/String;Lcom/chartboost/sdk/Libraries/g$a;)Lcom/chartboost/sdk/Libraries/g$k;

    move-result-object v0

    aput-object v0, v3, v5

    invoke-static {v3}, Lcom/chartboost/sdk/Libraries/g;->a([Lcom/chartboost/sdk/Libraries/g$k;)Lcom/chartboost/sdk/Libraries/g$a;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/chartboost/sdk/impl/az;->a(Lcom/chartboost/sdk/Libraries/g$a;)V

    invoke-virtual {v1, v5}, Lcom/chartboost/sdk/impl/az;->b(Z)V

    sget-object v0, Lcom/chartboost/sdk/impl/bd;->m:Lcom/chartboost/sdk/impl/az$c;

    invoke-virtual {v1, v0}, Lcom/chartboost/sdk/impl/az;->a(Lcom/chartboost/sdk/impl/az$c;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_4
    :goto_1
    const-class v0, Lcom/chartboost/sdk/impl/bd;

    monitor-exit v0

    return-void

    :catchall_0
    move-exception v0

    const-class v1, Lcom/chartboost/sdk/impl/bd;

    monitor-exit v1

    throw v0
.end method

.method public static b(Ljava/lang/String;)V
    .locals 1

    sget-object v0, Lcom/chartboost/sdk/impl/bd;->c:Lcom/chartboost/sdk/Libraries/h;

    invoke-virtual {v0, p0}, Lcom/chartboost/sdk/Libraries/h;->c(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/chartboost/sdk/impl/bd;->c:Lcom/chartboost/sdk/Libraries/h;

    invoke-virtual {v0, p0}, Lcom/chartboost/sdk/Libraries/h;->b(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public static c(Lcom/chartboost/sdk/Libraries/e$a;)Z
    .locals 0

    invoke-static {p0}, Lcom/chartboost/sdk/impl/bd;->b(Lcom/chartboost/sdk/Libraries/e$a;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public static c()[Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/chartboost/sdk/impl/bd;->c:Lcom/chartboost/sdk/Libraries/h;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/h;->a()[Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static d()V
    .locals 2

    const-class v0, Lcom/chartboost/sdk/impl/bd;

    monitor-enter v0

    :try_start_0
    sget-object v0, Lcom/chartboost/sdk/impl/bd;->d:Lcom/chartboost/sdk/impl/m;

    sget-object v1, Lcom/chartboost/sdk/impl/bd;->l:Ljava/util/Observer;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/m;->a(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-class v0, Lcom/chartboost/sdk/impl/bd;

    monitor-exit v0

    return-void

    :catchall_0
    move-exception v0

    const-class v1, Lcom/chartboost/sdk/impl/bd;

    monitor-exit v1

    throw v0
.end method

.method static synthetic e()V
    .locals 0

    invoke-static {}, Lcom/chartboost/sdk/impl/bd;->l()V

    return-void
.end method

.method static synthetic f()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/chartboost/sdk/impl/bd;->b:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic g()Lcom/chartboost/sdk/Libraries/h;
    .locals 1

    sget-object v0, Lcom/chartboost/sdk/impl/bd;->c:Lcom/chartboost/sdk/Libraries/h;

    return-object v0
.end method

.method static synthetic h()Ljava/util/concurrent/atomic/AtomicInteger;
    .locals 1

    sget-object v0, Lcom/chartboost/sdk/impl/bd;->h:Ljava/util/concurrent/atomic/AtomicInteger;

    return-object v0
.end method

.method static synthetic i()Ljava/util/concurrent/atomic/AtomicInteger;
    .locals 1

    sget-object v0, Lcom/chartboost/sdk/impl/bd;->i:Ljava/util/concurrent/atomic/AtomicInteger;

    return-object v0
.end method

.method static synthetic j()Ljava/util/concurrent/ConcurrentHashMap;
    .locals 1

    sget-object v0, Lcom/chartboost/sdk/impl/bd;->e:Ljava/util/concurrent/ConcurrentHashMap;

    return-object v0
.end method

.method private static k()V
    .locals 3

    const-class v0, Lcom/chartboost/sdk/impl/bd;

    monitor-enter v0

    :try_start_0
    sget-boolean v0, Lcom/chartboost/sdk/impl/bd;->k:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    sput-boolean v0, Lcom/chartboost/sdk/impl/bd;->k:Z

    new-instance v1, Lcom/chartboost/sdk/Libraries/h;

    const-string v2, "CBVideoDirectory"

    invoke-direct {v1, v2, v0}, Lcom/chartboost/sdk/Libraries/h;-><init>(Ljava/lang/String;Z)V

    sput-object v1, Lcom/chartboost/sdk/impl/bd;->c:Lcom/chartboost/sdk/Libraries/h;

    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/chartboost/sdk/impl/bd;->e:Ljava/util/concurrent/ConcurrentHashMap;

    sget-object v0, Lcom/chartboost/sdk/impl/bd$a;->a:Lcom/chartboost/sdk/impl/bd$a;

    sput-object v0, Lcom/chartboost/sdk/impl/bd;->f:Lcom/chartboost/sdk/impl/bd$a;

    sget-object v0, Lcom/chartboost/sdk/impl/bd$a;->a:Lcom/chartboost/sdk/impl/bd$a;

    sput-object v0, Lcom/chartboost/sdk/impl/bd;->g:Lcom/chartboost/sdk/impl/bd$a;

    invoke-static {}, Lcom/chartboost/sdk/b;->y()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/chartboost/sdk/impl/ba;->a(Landroid/content/Context;)Lcom/chartboost/sdk/impl/ba;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/ba;->a()Lcom/chartboost/sdk/impl/m;

    move-result-object v0

    sput-object v0, Lcom/chartboost/sdk/impl/bd;->d:Lcom/chartboost/sdk/impl/m;

    invoke-static {}, Lcom/chartboost/sdk/impl/ay;->a()Lcom/chartboost/sdk/impl/ay;

    move-result-object v0

    sget-object v1, Lcom/chartboost/sdk/impl/bd;->l:Ljava/util/Observer;

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/ay;->addObserver(Ljava/util/Observer;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    const-class v0, Lcom/chartboost/sdk/impl/bd;

    monitor-exit v0

    return-void

    :catchall_0
    move-exception v0

    const-class v1, Lcom/chartboost/sdk/impl/bd;

    monitor-exit v1

    throw v0
.end method

.method private static l()V
    .locals 4

    const-class v0, Lcom/chartboost/sdk/impl/bd;

    monitor-enter v0

    :try_start_0
    sget-object v0, Lcom/chartboost/sdk/impl/bd;->b:Ljava/lang/String;

    const-string v1, "Process Request called"

    invoke-static {v0, v1}, Lcom/chartboost/sdk/Libraries/CBLogging;->a(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/chartboost/sdk/impl/bd;->f:Lcom/chartboost/sdk/impl/bd$a;

    sget-object v1, Lcom/chartboost/sdk/impl/bd$a;->b:Lcom/chartboost/sdk/impl/bd$a;

    if-eq v0, v1, :cond_3

    sget-object v0, Lcom/chartboost/sdk/impl/bd;->g:Lcom/chartboost/sdk/impl/bd$a;

    sget-object v1, Lcom/chartboost/sdk/impl/bd$a;->b:Lcom/chartboost/sdk/impl/bd$a;

    if-ne v0, v1, :cond_0

    goto :goto_1

    :cond_0
    sget-object v0, Lcom/chartboost/sdk/impl/bd;->g:Lcom/chartboost/sdk/impl/bd$a;

    sget-object v1, Lcom/chartboost/sdk/impl/bd$a;->a:Lcom/chartboost/sdk/impl/bd$a;

    if-ne v0, v1, :cond_1

    sget-object v0, Lcom/chartboost/sdk/impl/bd;->e:Ljava/util/concurrent/ConcurrentHashMap;

    if-nez v0, :cond_2

    :cond_1
    sget-object v0, Lcom/chartboost/sdk/impl/bd;->e:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->size()I

    move-result v0

    if-lez v0, :cond_3

    :cond_2
    sget-object v0, Lcom/chartboost/sdk/impl/bd;->e:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    sget-object v2, Lcom/chartboost/sdk/impl/bd$a;->b:Lcom/chartboost/sdk/impl/bd$a;

    sput-object v2, Lcom/chartboost/sdk/impl/bd;->g:Lcom/chartboost/sdk/impl/bd$a;

    sget-object v2, Lcom/chartboost/sdk/impl/bd;->d:Lcom/chartboost/sdk/impl/m;

    sget-object v3, Lcom/chartboost/sdk/impl/bd;->e:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v3, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chartboost/sdk/impl/l;

    invoke-virtual {v2, v3}, Lcom/chartboost/sdk/impl/m;->a(Lcom/chartboost/sdk/impl/l;)Lcom/chartboost/sdk/impl/l;

    sget-object v2, Lcom/chartboost/sdk/impl/bd;->e:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v2, v1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_3
    :goto_1
    const-class v0, Lcom/chartboost/sdk/impl/bd;

    monitor-exit v0

    return-void

    :catchall_0
    move-exception v0

    const-class v1, Lcom/chartboost/sdk/impl/bd;

    monitor-exit v1

    throw v0
.end method
