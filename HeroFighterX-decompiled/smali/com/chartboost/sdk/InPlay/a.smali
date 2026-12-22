.class public final Lcom/chartboost/sdk/InPlay/a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chartboost/sdk/InPlay/a$a;,
        Lcom/chartboost/sdk/InPlay/a$b;
    }
.end annotation


# static fields
.field private static final a:Ljava/lang/String; = "a"

.field private static b:Ljava/util/ArrayList; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/chartboost/sdk/InPlay/CBInPlay;",
            ">;"
        }
    .end annotation
.end field

.field private static c:I = 0x4

.field private static d:Lcom/chartboost/sdk/InPlay/a; = null

.field private static e:Ljava/util/LinkedHashMap; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile f:Z = false


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/chartboost/sdk/InPlay/a;->b:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/LinkedHashMap;

    sget v1, Lcom/chartboost/sdk/InPlay/a;->c:I

    invoke-direct {v0, v1}, Ljava/util/LinkedHashMap;-><init>(I)V

    sput-object v0, Lcom/chartboost/sdk/InPlay/a;->e:Ljava/util/LinkedHashMap;

    return-void
.end method

.method public static a()Lcom/chartboost/sdk/InPlay/a;
    .locals 2

    sget-object v0, Lcom/chartboost/sdk/InPlay/a;->d:Lcom/chartboost/sdk/InPlay/a;

    if-nez v0, :cond_1

    const-class v0, Lcom/chartboost/sdk/InPlay/a;

    monitor-enter v0

    :try_start_0
    sget-object v0, Lcom/chartboost/sdk/InPlay/a;->d:Lcom/chartboost/sdk/InPlay/a;

    if-nez v0, :cond_0

    new-instance v0, Lcom/chartboost/sdk/InPlay/a;

    invoke-direct {v0}, Lcom/chartboost/sdk/InPlay/a;-><init>()V

    sput-object v0, Lcom/chartboost/sdk/InPlay/a;->d:Lcom/chartboost/sdk/InPlay/a;

    :cond_0
    const-class v0, Lcom/chartboost/sdk/InPlay/a;

    monitor-exit v0

    goto :goto_1

    :goto_0
    const-class v1, Lcom/chartboost/sdk/InPlay/a;

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    :catchall_0
    move-exception v0

    goto :goto_0

    :cond_1
    :goto_1
    sget-object v0, Lcom/chartboost/sdk/InPlay/a;->d:Lcom/chartboost/sdk/InPlay/a;

    return-object v0
.end method

.method private a(Lcom/chartboost/sdk/InPlay/CBInPlay;Ljava/lang/String;Z)V
    .locals 1

    monitor-enter p0

    :try_start_0
    sget-object v0, Lcom/chartboost/sdk/InPlay/a;->e:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p2}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/graphics/Bitmap;

    invoke-virtual {p1, p2}, Lcom/chartboost/sdk/InPlay/CBInPlay;->a(Landroid/graphics/Bitmap;)V

    sget-object p2, Lcom/chartboost/sdk/InPlay/a;->b:Ljava/util/ArrayList;

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-static {}, Lcom/chartboost/sdk/b;->g()Lcom/chartboost/sdk/a;

    move-result-object p2

    if-eqz p2, :cond_0

    if-eqz p3, :cond_0

    invoke-virtual {p1}, Lcom/chartboost/sdk/InPlay/CBInPlay;->getLocation()Ljava/lang/String;

    move-result-object p3

    invoke-interface {p2, p3}, Lcom/chartboost/sdk/a;->didCacheInPlay(Ljava/lang/String;)V

    :cond_0
    invoke-static {}, Lcom/chartboost/sdk/InPlay/a;->e()Z

    move-result p2

    if-nez p2, :cond_1

    sget-boolean p2, Lcom/chartboost/sdk/InPlay/a;->f:Z

    if-nez p2, :cond_1

    invoke-virtual {p1}, Lcom/chartboost/sdk/InPlay/CBInPlay;->getLocation()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    invoke-direct {p0, p1, p2}, Lcom/chartboost/sdk/InPlay/a;->a(Ljava/lang/String;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method static synthetic a(Lcom/chartboost/sdk/InPlay/a;Lcom/chartboost/sdk/InPlay/CBInPlay;Ljava/lang/String;Z)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/chartboost/sdk/InPlay/a;->a(Lcom/chartboost/sdk/InPlay/CBInPlay;Ljava/lang/String;Z)V

    return-void
.end method

.method private a(Ljava/lang/String;Z)V
    .locals 4

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    sput-boolean v0, Lcom/chartboost/sdk/InPlay/a;->f:Z

    new-instance v2, Lcom/chartboost/sdk/impl/az;

    const-string v3, "/inplay/get"

    invoke-direct {v2, v3}, Lcom/chartboost/sdk/impl/az;-><init>(Ljava/lang/String;)V

    const-string v3, "raw"

    invoke-virtual {v2, v3, v1}, Lcom/chartboost/sdk/impl/az;->a(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v3, "cache"

    invoke-virtual {v2, v3, v1}, Lcom/chartboost/sdk/impl/az;->a(Ljava/lang/String;Ljava/lang/Object;)V

    sget-object v1, Lcom/chartboost/sdk/impl/l$a;->c:Lcom/chartboost/sdk/impl/l$a;

    invoke-virtual {v2, v1}, Lcom/chartboost/sdk/impl/az;->a(Lcom/chartboost/sdk/impl/l$a;)V

    invoke-virtual {v2, v0}, Lcom/chartboost/sdk/impl/az;->b(Z)V

    const-string v0, "location"

    invoke-virtual {v2, v0, p1}, Lcom/chartboost/sdk/impl/az;->a(Ljava/lang/String;Ljava/lang/Object;)V

    sget-object v0, Lcom/chartboost/sdk/Model/b;->d:Lcom/chartboost/sdk/Libraries/g$a;

    invoke-virtual {v2, v0}, Lcom/chartboost/sdk/impl/az;->a(Lcom/chartboost/sdk/Libraries/g$a;)V

    new-instance v0, Lcom/chartboost/sdk/InPlay/a$1;

    invoke-direct {v0, p0, p1, p2}, Lcom/chartboost/sdk/InPlay/a$1;-><init>(Lcom/chartboost/sdk/InPlay/a;Ljava/lang/String;Z)V

    invoke-virtual {v2, v0}, Lcom/chartboost/sdk/impl/az;->a(Lcom/chartboost/sdk/impl/az$c;)V

    return-void
.end method

.method static synthetic a(Z)Z
    .locals 0

    sput-boolean p0, Lcom/chartboost/sdk/InPlay/a;->f:Z

    return p0
.end method

.method public static b()V
    .locals 1

    sget-object v0, Lcom/chartboost/sdk/InPlay/a;->e:Ljava/util/LinkedHashMap;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    :cond_0
    sget-object v0, Lcom/chartboost/sdk/InPlay/a;->b:Ljava/util/ArrayList;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    :cond_1
    return-void
.end method

.method static synthetic c()Ljava/util/LinkedHashMap;
    .locals 1

    sget-object v0, Lcom/chartboost/sdk/InPlay/a;->e:Ljava/util/LinkedHashMap;

    return-object v0
.end method

.method static synthetic d()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/chartboost/sdk/InPlay/a;->a:Ljava/lang/String;

    return-object v0
.end method

.method private static e()Z
    .locals 2

    sget-object v0, Lcom/chartboost/sdk/InPlay/a;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    sget v1, Lcom/chartboost/sdk/InPlay/a;->c:I

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method


# virtual methods
.method protected a(Lcom/chartboost/sdk/InPlay/CBInPlay;)V
    .locals 4

    invoke-virtual {p1}, Lcom/chartboost/sdk/InPlay/CBInPlay;->a()Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v0

    new-instance v1, Lcom/chartboost/sdk/impl/az;

    const-string v2, "/inplay/show"

    invoke-direct {v1, v2}, Lcom/chartboost/sdk/impl/az;-><init>(Ljava/lang/String;)V

    const-string v2, "inplay-dictionary"

    invoke-virtual {v1, v2, v0}, Lcom/chartboost/sdk/impl/az;->a(Ljava/lang/String;Ljava/lang/Object;)V

    const-string v2, "location"

    invoke-virtual {p1}, Lcom/chartboost/sdk/InPlay/CBInPlay;->getLocation()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/chartboost/sdk/impl/az;->a(Ljava/lang/String;Ljava/lang/Object;)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/chartboost/sdk/impl/az;->a(Z)V

    invoke-virtual {v1}, Lcom/chartboost/sdk/impl/az;->s()V

    invoke-virtual {p1}, Lcom/chartboost/sdk/InPlay/CBInPlay;->a()Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chartboost/sdk/Libraries/e$a;->c()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "ad_id"

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const-string v1, "in-play"

    invoke-virtual {p1}, Lcom/chartboost/sdk/InPlay/CBInPlay;->getLocation()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1, v0}, Lcom/chartboost/sdk/Tracking/a;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .locals 1

    monitor-enter p0

    :try_start_0
    invoke-static {}, Lcom/chartboost/sdk/InPlay/a;->e()Z

    move-result v0

    if-nez v0, :cond_1

    sget-boolean v0, Lcom/chartboost/sdk/InPlay/a;->f:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lcom/chartboost/sdk/InPlay/a;->a(Ljava/lang/String;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    :goto_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method protected b(Lcom/chartboost/sdk/InPlay/CBInPlay;)V
    .locals 11

    invoke-virtual {p1}, Lcom/chartboost/sdk/InPlay/CBInPlay;->a()Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    const-string v2, "link"

    invoke-virtual {v0, v2}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "deep-link"

    invoke-virtual {v0, v3}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_0

    :try_start_0
    invoke-static {v3}, Lcom/chartboost/sdk/impl/bb;->a(Ljava/lang/String;)Z

    move-result v4
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v4, :cond_0

    move-object v8, v3

    goto :goto_0

    :catch_0
    sget-object v3, Lcom/chartboost/sdk/InPlay/a;->a:Ljava/lang/String;

    const-string v4, "Cannot open a url"

    invoke-static {v3, v4}, Lcom/chartboost/sdk/Libraries/CBLogging;->b(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_0
    move-object v8, v2

    goto :goto_0

    :cond_1
    move-object v8, v1

    :goto_0
    new-instance v10, Lcom/chartboost/sdk/InPlay/a$2;

    invoke-direct {v10, p0, p1, v0}, Lcom/chartboost/sdk/InPlay/a$2;-><init>(Lcom/chartboost/sdk/InPlay/a;Lcom/chartboost/sdk/InPlay/CBInPlay;Lcom/chartboost/sdk/Libraries/e$a;)V

    invoke-static {}, Lcom/chartboost/sdk/c;->a()Lcom/chartboost/sdk/c;

    move-result-object p1

    invoke-static {v8}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p1, v1, v8, v10}, Lcom/chartboost/sdk/c;->b(Lcom/chartboost/sdk/Model/a;Ljava/lang/String;Lcom/chartboost/sdk/c$b;)V

    goto :goto_1

    :cond_2
    iget-object v5, p1, Lcom/chartboost/sdk/c;->b:Lcom/chartboost/sdk/impl/bb$a;

    const/4 v7, 0x0

    sget-object v9, Lcom/chartboost/sdk/Model/CBError$CBClickError;->URI_INVALID:Lcom/chartboost/sdk/Model/CBError$CBClickError;

    const/4 v6, 0x0

    invoke-interface/range {v5 .. v10}, Lcom/chartboost/sdk/impl/bb$a;->a(Lcom/chartboost/sdk/Model/a;ZLjava/lang/String;Lcom/chartboost/sdk/Model/CBError$CBClickError;Lcom/chartboost/sdk/c$b;)V

    :goto_1
    return-void
.end method

.method public b(Ljava/lang/String;)Z
    .locals 2

    monitor-enter p0

    :try_start_0
    sget-object v0, Lcom/chartboost/sdk/InPlay/a;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_0

    const-string v0, "in-play"

    const/4 v1, 0x1

    invoke-static {v0, p1, v1}, Lcom/chartboost/sdk/Tracking/a;->b(Ljava/lang/String;Ljava/lang/String;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    monitor-exit p0

    return v1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public c(Ljava/lang/String;)Lcom/chartboost/sdk/InPlay/CBInPlay;
    .locals 3

    monitor-enter p0

    :try_start_0
    sget-object v0, Lcom/chartboost/sdk/InPlay/a;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_0

    sget-object v0, Lcom/chartboost/sdk/InPlay/a;->b:Ljava/util/ArrayList;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chartboost/sdk/InPlay/CBInPlay;

    sget-object v2, Lcom/chartboost/sdk/InPlay/a;->b:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {}, Lcom/chartboost/sdk/InPlay/a;->e()Z

    move-result v1

    if-nez v1, :cond_1

    sget-boolean v1, Lcom/chartboost/sdk/InPlay/a;->f:Z

    if-nez v1, :cond_1

    const/4 v1, 0x1

    invoke-direct {p0, p1, v1}, Lcom/chartboost/sdk/InPlay/a;->a(Ljava/lang/String;Z)V

    :cond_1
    if-nez v0, :cond_2

    sget-object p1, Lcom/chartboost/sdk/InPlay/a;->a:Ljava/lang/String;

    const-string v1, "InPlay Object not available returning null :("

    invoke-static {p1, v1}, Lcom/chartboost/sdk/Libraries/CBLogging;->a(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_2
    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
