.class Lcom/chartboost/sdk/impl/bc$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chartboost/sdk/impl/bc;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation


# instance fields
.field final synthetic a:Lcom/chartboost/sdk/impl/bc;

.field private b:Ljava/lang/String;

.field private final c:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/widget/ImageView;",
            ">;"
        }
    .end annotation
.end field

.field private d:Lcom/chartboost/sdk/impl/bc$b;

.field private e:Ljava/lang/String;

.field private f:Landroid/os/Bundle;


# direct methods
.method public constructor <init>(Lcom/chartboost/sdk/impl/bc;Landroid/widget/ImageView;Lcom/chartboost/sdk/impl/bc$b;Ljava/lang/String;Landroid/os/Bundle;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/chartboost/sdk/impl/bc$a;->a:Lcom/chartboost/sdk/impl/bc;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/chartboost/sdk/impl/bc$a;->c:Ljava/lang/ref/WeakReference;

    new-instance p1, Lcom/chartboost/sdk/impl/bc$c;

    invoke-direct {p1, p0}, Lcom/chartboost/sdk/impl/bc$c;-><init>(Lcom/chartboost/sdk/impl/bc$a;)V

    if-eqz p2, :cond_0

    invoke-virtual {p2, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_0
    iput-object p4, p0, Lcom/chartboost/sdk/impl/bc$a;->e:Ljava/lang/String;

    iput-object p3, p0, Lcom/chartboost/sdk/impl/bc$a;->d:Lcom/chartboost/sdk/impl/bc$b;

    iput-object p5, p0, Lcom/chartboost/sdk/impl/bc$a;->f:Landroid/os/Bundle;

    iput-object p6, p0, Lcom/chartboost/sdk/impl/bc$a;->b:Ljava/lang/String;

    return-void
.end method

.method static synthetic a(Lcom/chartboost/sdk/impl/bc$a;)Ljava/lang/ref/WeakReference;
    .locals 0

    iget-object p0, p0, Lcom/chartboost/sdk/impl/bc$a;->c:Ljava/lang/ref/WeakReference;

    return-object p0
.end method

.method private b()Lcom/chartboost/sdk/Libraries/j$a;
    .locals 2

    iget-object v0, p0, Lcom/chartboost/sdk/impl/bc$a;->a:Lcom/chartboost/sdk/impl/bc;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/bc;->b(Lcom/chartboost/sdk/impl/bc;)Ljava/util/Map;

    move-result-object v0

    iget-object v1, p0, Lcom/chartboost/sdk/impl/bc$a;->e:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chartboost/sdk/Libraries/j$a;

    return-object v0
.end method

.method static synthetic b(Lcom/chartboost/sdk/impl/bc$a;)Lcom/chartboost/sdk/impl/bc$b;
    .locals 0

    iget-object p0, p0, Lcom/chartboost/sdk/impl/bc$a;->d:Lcom/chartboost/sdk/impl/bc$b;

    return-object p0
.end method

.method static synthetic c(Lcom/chartboost/sdk/impl/bc$a;)Landroid/os/Bundle;
    .locals 0

    iget-object p0, p0, Lcom/chartboost/sdk/impl/bc$a;->f:Landroid/os/Bundle;

    return-object p0
.end method


# virtual methods
.method public a()V
    .locals 3

    invoke-direct {p0}, Lcom/chartboost/sdk/impl/bc$a;->b()Lcom/chartboost/sdk/Libraries/j$a;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/chartboost/sdk/impl/bc$a;->c:Ljava/lang/ref/WeakReference;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/chartboost/sdk/impl/bc$a;->c:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    invoke-static {v1}, Lcom/chartboost/sdk/impl/bc;->a(Landroid/widget/ImageView;)Lcom/chartboost/sdk/impl/bc$a;

    move-result-object v1

    if-ne p0, v1, :cond_0

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/j$a;->b()V

    :cond_0
    invoke-static {}, Lcom/chartboost/sdk/Libraries/CBUtility;->e()Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/chartboost/sdk/impl/bc$a$1;

    invoke-direct {v2, p0, v0}, Lcom/chartboost/sdk/impl/bc$a$1;-><init>(Lcom/chartboost/sdk/impl/bc$a;Lcom/chartboost/sdk/Libraries/j$a;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public run()V
    .locals 11

    const-string v0, "Error: checksum did not match while downloading from "

    const-string v1, "Error "

    iget-object v2, p0, Lcom/chartboost/sdk/impl/bc$a;->a:Lcom/chartboost/sdk/impl/bc;

    iget-object v3, p0, Lcom/chartboost/sdk/impl/bc$a;->e:Ljava/lang/String;

    invoke-static {v2, v3}, Lcom/chartboost/sdk/impl/bc;->a(Lcom/chartboost/sdk/impl/bc;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/bc$a;->a()V

    return-void

    :cond_0
    invoke-static {}, Lcom/chartboost/sdk/impl/ax;->b()Lorg/apache/http/client/HttpClient;

    move-result-object v2

    new-instance v3, Lorg/apache/http/client/methods/HttpGet;

    iget-object v4, p0, Lcom/chartboost/sdk/impl/bc$a;->b:Ljava/lang/String;

    invoke-direct {v3, v4}, Lorg/apache/http/client/methods/HttpGet;-><init>(Ljava/lang/String;)V

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "downloading image to cache... "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, p0, Lcom/chartboost/sdk/impl/bc$a;->b:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "CBWebImageCache"

    invoke-static {v5, v4}, Lcom/chartboost/sdk/Libraries/CBLogging;->a(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v4, 0x0

    :try_start_0
    invoke-interface {v2, v3}, Lorg/apache/http/client/HttpClient;->execute(Lorg/apache/http/client/methods/HttpUriRequest;)Lorg/apache/http/HttpResponse;

    move-result-object v2
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    invoke-interface {v2}, Lorg/apache/http/HttpResponse;->getStatusLine()Lorg/apache/http/StatusLine;

    move-result-object v6

    invoke-interface {v6}, Lorg/apache/http/StatusLine;->getStatusCode()I

    move-result v6
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    const/16 v7, 0xc8

    const-string v8, "CBWebImageCache:ImageDownloader"

    if-eq v6, v7, :cond_1

    :try_start_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " while retrieving bitmap from "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/bc$a;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Lcom/chartboost/sdk/Libraries/CBLogging;->d(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v2}, Lcom/chartboost/sdk/Libraries/CBUtility;->a(Lorg/apache/http/HttpResponse;)V

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/bc$a;->a()V

    return-void

    :cond_1
    invoke-interface {v2}, Lorg/apache/http/HttpResponse;->getEntity()Lorg/apache/http/HttpEntity;

    move-result-object v1
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/IllegalStateException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-eqz v1, :cond_5

    :try_start_3
    invoke-interface {v1}, Lorg/apache/http/HttpEntity;->getContent()Ljava/io/InputStream;

    move-result-object v4

    invoke-static {v4}, Lcom/chartboost/sdk/impl/cd;->b(Ljava/io/InputStream;)[B

    move-result-object v6

    invoke-static {v6}, Lcom/chartboost/sdk/Libraries/b;->a([B)[B

    move-result-object v7

    invoke-static {v7}, Lcom/chartboost/sdk/Libraries/b;->b([B)Ljava/lang/String;

    move-result-object v7

    iget-object v9, p0, Lcom/chartboost/sdk/impl/bc$a;->e:Ljava/lang/String;

    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_2

    iput-object v7, p0, Lcom/chartboost/sdk/impl/bc$a;->e:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/bc$a;->b:Ljava/lang/String;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Lcom/chartboost/sdk/Libraries/CBLogging;->b(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_2
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bc$a;->a:Lcom/chartboost/sdk/impl/bc;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/bc;->a(Lcom/chartboost/sdk/impl/bc;)Lcom/chartboost/sdk/Libraries/h;

    move-result-object v0

    const-string v7, "%s%s"

    iget-object v8, p0, Lcom/chartboost/sdk/impl/bc$a;->e:Ljava/lang/String;

    const/4 v9, 0x2

    new-array v9, v9, [Ljava/lang/Object;

    const/4 v10, 0x0

    aput-object v8, v9, v10

    const-string v8, ".png"

    const/4 v10, 0x1

    aput-object v8, v9, v10

    invoke-static {v7, v9}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7, v6}, Lcom/chartboost/sdk/Libraries/h;->a(Ljava/lang/String;[B)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/bc$a;->a:Lcom/chartboost/sdk/impl/bc;

    iget-object v6, p0, Lcom/chartboost/sdk/impl/bc$a;->e:Ljava/lang/String;

    invoke-static {v0, v6}, Lcom/chartboost/sdk/impl/bc;->b(Lcom/chartboost/sdk/impl/bc;Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/j$a;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-eqz v4, :cond_3

    :try_start_4
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V

    goto :goto_5

    :cond_3
    invoke-static {v1}, Lcom/chartboost/sdk/Libraries/CBUtility;->a(Lorg/apache/http/HttpEntity;)V

    goto :goto_5

    :catchall_0
    move-exception v0

    if-eqz v4, :cond_4

    invoke-virtual {v4}, Ljava/io/InputStream;->close()V

    goto :goto_0

    :cond_4
    invoke-static {v1}, Lcom/chartboost/sdk/Libraries/CBUtility;->a(Lorg/apache/http/HttpEntity;)V

    :goto_0
    throw v0
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/lang/IllegalStateException; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    move-exception v0

    move-object v4, v2

    goto :goto_1

    :catch_0
    move-exception v0

    move-object v4, v2

    goto :goto_2

    :catch_1
    move-exception v0

    move-object v4, v2

    goto :goto_3

    :catchall_2
    move-exception v0

    :goto_1
    invoke-virtual {v3}, Lorg/apache/http/client/methods/HttpGet;->abort()V

    invoke-static {v4}, Lcom/chartboost/sdk/Libraries/CBUtility;->a(Lorg/apache/http/HttpResponse;)V

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Error while retrieving bitmap from "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    goto :goto_4

    :catch_2
    move-exception v0

    :goto_2
    invoke-virtual {v3}, Lorg/apache/http/client/methods/HttpGet;->abort()V

    invoke-static {v4}, Lcom/chartboost/sdk/Libraries/CBUtility;->a(Lorg/apache/http/HttpResponse;)V

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Incorrect URL: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    goto :goto_4

    :catch_3
    move-exception v0

    :goto_3
    invoke-virtual {v3}, Lorg/apache/http/client/methods/HttpGet;->abort()V

    invoke-static {v4}, Lcom/chartboost/sdk/Libraries/CBUtility;->a(Lorg/apache/http/HttpResponse;)V

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "I/O error while retrieving bitmap from "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    :goto_4
    iget-object v2, p0, Lcom/chartboost/sdk/impl/bc$a;->b:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v5, v1, v0}, Lcom/chartboost/sdk/Libraries/CBLogging;->d(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_5
    :goto_5
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/bc$a;->a()V

    return-void
.end method
