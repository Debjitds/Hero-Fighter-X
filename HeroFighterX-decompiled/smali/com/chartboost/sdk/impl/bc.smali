.class public final Lcom/chartboost/sdk/impl/bc;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chartboost/sdk/impl/bc$a;,
        Lcom/chartboost/sdk/impl/bc$b;,
        Lcom/chartboost/sdk/impl/bc$c;
    }
.end annotation


# static fields
.field private static volatile c:Lcom/chartboost/sdk/impl/bc;


# instance fields
.field private a:Lcom/chartboost/sdk/Libraries/h;

.field private b:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/chartboost/sdk/Libraries/j$a;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/chartboost/sdk/Libraries/h;

    const-string v1, "CBImagesDirectory"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/chartboost/sdk/Libraries/h;-><init>(Ljava/lang/String;Z)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/bc;->a:Lcom/chartboost/sdk/Libraries/h;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/bc;->b:Ljava/util/Map;

    return-void
.end method

.method static synthetic a(Lcom/chartboost/sdk/impl/bc;)Lcom/chartboost/sdk/Libraries/h;
    .locals 0

    iget-object p0, p0, Lcom/chartboost/sdk/impl/bc;->a:Lcom/chartboost/sdk/Libraries/h;

    return-object p0
.end method

.method private a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/j$a;
    .locals 5

    invoke-direct {p0, p1}, Lcom/chartboost/sdk/impl/bc;->b(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/bc;->b:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chartboost/sdk/impl/bc;->b:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/chartboost/sdk/Libraries/j$a;

    return-object p1

    :cond_0
    new-instance v0, Lcom/chartboost/sdk/Libraries/j$a;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/bc;->a:Lcom/chartboost/sdk/Libraries/h;

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const-string v3, ".png"

    const/4 v4, 0x1

    aput-object v3, v2, v4

    const-string v3, "%s%s"

    invoke-static {v3, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/chartboost/sdk/Libraries/h;->d(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    iget-object v2, p0, Lcom/chartboost/sdk/impl/bc;->a:Lcom/chartboost/sdk/Libraries/h;

    invoke-direct {v0, p1, v1, v2}, Lcom/chartboost/sdk/Libraries/j$a;-><init>(Ljava/lang/String;Ljava/io/File;Lcom/chartboost/sdk/Libraries/h;)V

    iget-object v1, p0, Lcom/chartboost/sdk/impl/bc;->b:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0

    :cond_1
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bc;->b:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/chartboost/sdk/impl/bc;->b:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    const/4 p1, 0x0

    return-object p1
.end method

.method static synthetic a(Landroid/widget/ImageView;)Lcom/chartboost/sdk/impl/bc$a;
    .locals 0

    invoke-static {p0}, Lcom/chartboost/sdk/impl/bc;->b(Landroid/widget/ImageView;)Lcom/chartboost/sdk/impl/bc$a;

    move-result-object p0

    return-object p0
.end method

.method public static a()Lcom/chartboost/sdk/impl/bc;
    .locals 2

    sget-object v0, Lcom/chartboost/sdk/impl/bc;->c:Lcom/chartboost/sdk/impl/bc;

    if-nez v0, :cond_1

    const-class v0, Lcom/chartboost/sdk/impl/bc;

    monitor-enter v0

    :try_start_0
    sget-object v0, Lcom/chartboost/sdk/impl/bc;->c:Lcom/chartboost/sdk/impl/bc;

    if-nez v0, :cond_0

    new-instance v0, Lcom/chartboost/sdk/impl/bc;

    invoke-direct {v0}, Lcom/chartboost/sdk/impl/bc;-><init>()V

    sput-object v0, Lcom/chartboost/sdk/impl/bc;->c:Lcom/chartboost/sdk/impl/bc;

    :cond_0
    const-class v0, Lcom/chartboost/sdk/impl/bc;

    monitor-exit v0

    goto :goto_1

    :goto_0
    const-class v1, Lcom/chartboost/sdk/impl/bc;

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    :catchall_0
    move-exception v0

    goto :goto_0

    :cond_1
    :goto_1
    sget-object v0, Lcom/chartboost/sdk/impl/bc;->c:Lcom/chartboost/sdk/impl/bc;

    return-object v0
.end method

.method static synthetic a(Lcom/chartboost/sdk/impl/bc;Ljava/lang/String;)Z
    .locals 0

    invoke-direct {p0, p1}, Lcom/chartboost/sdk/impl/bc;->b(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic b(Lcom/chartboost/sdk/impl/bc;Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/j$a;
    .locals 0

    invoke-direct {p0, p1}, Lcom/chartboost/sdk/impl/bc;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/j$a;

    move-result-object p0

    return-object p0
.end method

.method private static b(Landroid/widget/ImageView;)Lcom/chartboost/sdk/impl/bc$a;
    .locals 1

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    instance-of v0, p0, Lcom/chartboost/sdk/impl/bc$c;

    if-eqz v0, :cond_0

    check-cast p0, Lcom/chartboost/sdk/impl/bc$c;

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/bc$c;->a()Lcom/chartboost/sdk/impl/bc$a;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method static synthetic b(Lcom/chartboost/sdk/impl/bc;)Ljava/util/Map;
    .locals 0

    iget-object p0, p0, Lcom/chartboost/sdk/impl/bc;->b:Ljava/util/Map;

    return-object p0
.end method

.method private b(Ljava/lang/String;)Z
    .locals 3

    iget-object v0, p0, Lcom/chartboost/sdk/impl/bc;->a:Lcom/chartboost/sdk/Libraries/h;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const-string p1, ".png"

    const/4 v2, 0x1

    aput-object p1, v1, v2

    const-string p1, "%s%s"

    invoke-static {p1, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/chartboost/sdk/Libraries/h;->c(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method


# virtual methods
.method public a(Ljava/lang/String;Ljava/lang/String;Lcom/chartboost/sdk/impl/bc$b;Landroid/widget/ImageView;Landroid/os/Bundle;)V
    .locals 8

    invoke-direct {p0, p2}, Lcom/chartboost/sdk/impl/bc;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/j$a;

    move-result-object v0

    if-eqz v0, :cond_2

    if-eqz p4, :cond_0

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/j$a;->a()Landroid/graphics/Bitmap;

    move-result-object p1

    invoke-virtual {p4, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    :cond_0
    if-eqz p3, :cond_1

    invoke-interface {p3, v0, p5}, Lcom/chartboost/sdk/impl/bc$b;->a(Lcom/chartboost/sdk/Libraries/j$a;Landroid/os/Bundle;)V

    :cond_1
    return-void

    :cond_2
    if-nez p1, :cond_3

    if-eqz p3, :cond_3

    const/4 v0, 0x0

    invoke-interface {p3, v0, p5}, Lcom/chartboost/sdk/impl/bc$b;->a(Lcom/chartboost/sdk/Libraries/j$a;Landroid/os/Bundle;)V

    :cond_3
    new-instance v1, Lcom/chartboost/sdk/impl/bc$a;

    move-object v2, p0

    move-object v7, p1

    move-object v5, p2

    move-object v4, p3

    move-object v3, p4

    move-object v6, p5

    invoke-direct/range {v1 .. v7}, Lcom/chartboost/sdk/impl/bc$a;-><init>(Lcom/chartboost/sdk/impl/bc;Landroid/widget/ImageView;Lcom/chartboost/sdk/impl/bc$b;Ljava/lang/String;Landroid/os/Bundle;Ljava/lang/String;)V

    invoke-static {}, Lcom/chartboost/sdk/impl/ax;->a()Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    invoke-interface {p1, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public b()V
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/bc;->a:Lcom/chartboost/sdk/Libraries/h;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/h;->b()V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/bc;->b:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    return-void
.end method
