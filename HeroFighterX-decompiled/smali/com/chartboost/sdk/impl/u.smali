.class public Lcom/chartboost/sdk/impl/u;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/chartboost/sdk/impl/f;


# static fields
.field protected static final a:Z

.field private static d:I

.field private static e:I


# instance fields
.field protected final b:Lcom/chartboost/sdk/impl/z;

.field protected final c:Lcom/chartboost/sdk/impl/v;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    sget-boolean v0, Lcom/chartboost/sdk/impl/t;->b:Z

    sput-boolean v0, Lcom/chartboost/sdk/impl/u;->a:Z

    const/16 v0, 0xbb8

    sput v0, Lcom/chartboost/sdk/impl/u;->d:I

    const/16 v0, 0x1000

    sput v0, Lcom/chartboost/sdk/impl/u;->e:I

    return-void
.end method

.method public constructor <init>(Lcom/chartboost/sdk/impl/z;)V
    .locals 2

    new-instance v0, Lcom/chartboost/sdk/impl/v;

    sget v1, Lcom/chartboost/sdk/impl/u;->e:I

    invoke-direct {v0, v1}, Lcom/chartboost/sdk/impl/v;-><init>(I)V

    invoke-direct {p0, p1, v0}, Lcom/chartboost/sdk/impl/u;-><init>(Lcom/chartboost/sdk/impl/z;Lcom/chartboost/sdk/impl/v;)V

    return-void
.end method

.method public constructor <init>(Lcom/chartboost/sdk/impl/z;Lcom/chartboost/sdk/impl/v;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chartboost/sdk/impl/u;->b:Lcom/chartboost/sdk/impl/z;

    iput-object p2, p0, Lcom/chartboost/sdk/impl/u;->c:Lcom/chartboost/sdk/impl/v;

    return-void
.end method

.method private static a([Lorg/apache/http/Header;)Ljava/util/Map;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Lorg/apache/http/Header;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const/4 v1, 0x0

    :goto_0
    array-length v2, p0

    if-lt v1, v2, :cond_0

    return-object v0

    :cond_0
    aget-object v2, p0, v1

    invoke-interface {v2}, Lorg/apache/http/Header;->getName()Ljava/lang/String;

    move-result-object v2

    aget-object v3, p0, v1

    invoke-interface {v3}, Lorg/apache/http/Header;->getValue()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method private a(JLcom/chartboost/sdk/impl/l;[BLorg/apache/http/StatusLine;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Lcom/chartboost/sdk/impl/l<",
            "*>;[B",
            "Lorg/apache/http/StatusLine;",
            ")V"
        }
    .end annotation

    sget-boolean v0, Lcom/chartboost/sdk/impl/u;->a:Z

    if-nez v0, :cond_1

    sget v0, Lcom/chartboost/sdk/impl/u;->d:I

    int-to-long v0, v0

    cmp-long v2, p1, v0

    if-lez v2, :cond_0

    goto :goto_0

    :cond_0
    return-void

    :cond_1
    :goto_0
    if-eqz p4, :cond_2

    array-length p4, p4

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p4

    goto :goto_1

    :cond_2
    const-string p4, "null"

    :goto_1
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-interface {p5}, Lorg/apache/http/StatusLine;->getStatusCode()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p3}, Lcom/chartboost/sdk/impl/l;->u()Lcom/chartboost/sdk/impl/p;

    move-result-object p5

    invoke-interface {p5}, Lcom/chartboost/sdk/impl/p;->b()I

    move-result p5

    invoke-static {p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p5

    const/4 v0, 0x5

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p3, v0, v1

    const/4 p3, 0x1

    aput-object p1, v0, p3

    const/4 p1, 0x2

    aput-object p4, v0, p1

    const/4 p1, 0x3

    aput-object p2, v0, p1

    const/4 p1, 0x4

    aput-object p5, v0, p1

    const-string p1, "HTTP response for request=<%s> [lifetime=%d], [size=%s], [rc=%d], [retryCount=%s]"

    invoke-static {p1, v0}, Lcom/chartboost/sdk/impl/t;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method private static a(Ljava/lang/String;Lcom/chartboost/sdk/impl/l;Lcom/chartboost/sdk/impl/s;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/chartboost/sdk/impl/l<",
            "*>;",
            "Lcom/chartboost/sdk/impl/s;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/chartboost/sdk/impl/s;
        }
    .end annotation

    invoke-virtual {p1}, Lcom/chartboost/sdk/impl/l;->u()Lcom/chartboost/sdk/impl/p;

    move-result-object v0

    invoke-virtual {p1}, Lcom/chartboost/sdk/impl/l;->t()I

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x2

    :try_start_0
    invoke-interface {v0, p2}, Lcom/chartboost/sdk/impl/p;->a(Lcom/chartboost/sdk/impl/s;)V
    :try_end_0
    .catch Lcom/chartboost/sdk/impl/s; {:try_start_0 .. :try_end_0} :catch_0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    new-array v0, v4, [Ljava/lang/Object;

    aput-object p0, v0, v3

    aput-object p2, v0, v2

    const-string p0, "%s-retry [timeout=%s]"

    invoke-static {p0, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/chartboost/sdk/impl/l;->a(Ljava/lang/String;)V

    return-void

    :catch_0
    move-exception p2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-array v1, v4, [Ljava/lang/Object;

    aput-object p0, v1, v3

    aput-object v0, v1, v2

    const-string p0, "%s-timeout-giveup [timeout=%s]"

    invoke-static {p0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/chartboost/sdk/impl/l;->a(Ljava/lang/String;)V

    throw p2
.end method

.method private a(Ljava/util/Map;Lcom/chartboost/sdk/impl/b$a;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lcom/chartboost/sdk/impl/b$a;",
            ")V"
        }
    .end annotation

    if-nez p2, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p2, Lcom/chartboost/sdk/impl/b$a;->b:Ljava/lang/String;

    if-eqz v0, :cond_1

    const-string v0, "If-None-Match"

    iget-object v1, p2, Lcom/chartboost/sdk/impl/b$a;->b:Ljava/lang/String;

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    iget-wide v0, p2, Lcom/chartboost/sdk/impl/b$a;->c:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_2

    new-instance v0, Ljava/util/Date;

    iget-wide v1, p2, Lcom/chartboost/sdk/impl/b$a;->c:J

    invoke-direct {v0, v1, v2}, Ljava/util/Date;-><init>(J)V

    invoke-static {v0}, Lorg/apache/http/impl/cookie/DateUtils;->formatDate(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p2

    const-string v0, "If-Modified-Since"

    invoke-interface {p1, v0, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    :goto_0
    return-void
.end method

.method private a(Lorg/apache/http/HttpEntity;)[B
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/chartboost/sdk/impl/q;
        }
    .end annotation

    const-string v0, "Error occured when calling consumingContent"

    new-instance v1, Lcom/chartboost/sdk/impl/ac;

    iget-object v2, p0, Lcom/chartboost/sdk/impl/u;->c:Lcom/chartboost/sdk/impl/v;

    invoke-interface {p1}, Lorg/apache/http/HttpEntity;->getContentLength()J

    move-result-wide v3

    long-to-int v4, v3

    invoke-direct {v1, v2, v4}, Lcom/chartboost/sdk/impl/ac;-><init>(Lcom/chartboost/sdk/impl/v;I)V

    const/4 v2, 0x0

    :try_start_0
    invoke-interface {p1}, Lorg/apache/http/HttpEntity;->getContent()Ljava/io/InputStream;

    move-result-object v3

    if-eqz v3, :cond_1

    iget-object v4, p0, Lcom/chartboost/sdk/impl/u;->c:Lcom/chartboost/sdk/impl/v;

    const/16 v5, 0x400

    invoke-virtual {v4, v5}, Lcom/chartboost/sdk/impl/v;->a(I)[B

    move-result-object v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :goto_0
    :try_start_1
    invoke-virtual {v3, v4}, Ljava/io/InputStream;->read([B)I

    move-result v5

    const/4 v6, -0x1

    if-ne v5, v6, :cond_0

    invoke-virtual {v1}, Lcom/chartboost/sdk/impl/ac;->toByteArray()[B

    move-result-object v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-interface {p1}, Lorg/apache/http/HttpEntity;->consumeContent()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_1

    :catch_0
    new-array p1, v2, [Ljava/lang/Object;

    invoke-static {v0, p1}, Lcom/chartboost/sdk/impl/t;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_1
    iget-object p1, p0, Lcom/chartboost/sdk/impl/u;->c:Lcom/chartboost/sdk/impl/v;

    invoke-virtual {p1, v4}, Lcom/chartboost/sdk/impl/v;->a([B)V

    invoke-virtual {v1}, Lcom/chartboost/sdk/impl/ac;->close()V

    return-object v3

    :cond_0
    :try_start_3
    invoke-virtual {v1, v4, v2, v5}, Lcom/chartboost/sdk/impl/ac;->write([BII)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v3

    goto :goto_2

    :cond_1
    :try_start_4
    new-instance v3, Lcom/chartboost/sdk/impl/q;

    invoke-direct {v3}, Lcom/chartboost/sdk/impl/q;-><init>()V

    throw v3
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    move-exception v3

    const/4 v4, 0x0

    :goto_2
    :try_start_5
    invoke-interface {p1}, Lorg/apache/http/HttpEntity;->consumeContent()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_1

    goto :goto_3

    :catch_1
    new-array p1, v2, [Ljava/lang/Object;

    invoke-static {v0, p1}, Lcom/chartboost/sdk/impl/t;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_3
    iget-object p1, p0, Lcom/chartboost/sdk/impl/u;->c:Lcom/chartboost/sdk/impl/v;

    invoke-virtual {p1, v4}, Lcom/chartboost/sdk/impl/v;->a([B)V

    invoke-virtual {v1}, Lcom/chartboost/sdk/impl/ac;->close()V

    throw v3
.end method


# virtual methods
.method public a(Lcom/chartboost/sdk/impl/l;)Lcom/chartboost/sdk/impl/i;
    .locals 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chartboost/sdk/impl/l<",
            "*>;)",
            "Lcom/chartboost/sdk/impl/i;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/chartboost/sdk/impl/s;
        }
    .end annotation

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    :goto_0
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v6, 0x0

    :try_start_0
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    invoke-virtual {p1}, Lcom/chartboost/sdk/impl/l;->f()Lcom/chartboost/sdk/impl/b$a;

    move-result-object v7

    invoke-direct {p0, v0, v7}, Lcom/chartboost/sdk/impl/u;->a(Ljava/util/Map;Lcom/chartboost/sdk/impl/b$a;)V

    iget-object v7, p0, Lcom/chartboost/sdk/impl/u;->b:Lcom/chartboost/sdk/impl/z;

    invoke-interface {v7, p1, v0}, Lcom/chartboost/sdk/impl/z;->a(Lcom/chartboost/sdk/impl/l;Ljava/util/Map;)Lorg/apache/http/HttpResponse;

    move-result-object v7
    :try_end_0
    .catch Ljava/net/SocketTimeoutException; {:try_start_0 .. :try_end_0} :catch_9
    .catch Lorg/apache/http/conn/ConnectTimeoutException; {:try_start_0 .. :try_end_0} :catch_7
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_0} :catch_6
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_5

    :try_start_1
    invoke-interface {v7}, Lorg/apache/http/HttpResponse;->getStatusLine()Lorg/apache/http/StatusLine;

    move-result-object v13

    invoke-interface {v13}, Lorg/apache/http/StatusLine;->getStatusCode()I

    move-result v0

    invoke-interface {v7}, Lorg/apache/http/HttpResponse;->getAllHeaders()[Lorg/apache/http/Header;

    move-result-object v8

    invoke-static {v8}, Lcom/chartboost/sdk/impl/u;->a([Lorg/apache/http/Header;)Ljava/util/Map;

    move-result-object v3
    :try_end_1
    .catch Ljava/net/SocketTimeoutException; {:try_start_1 .. :try_end_1} :catch_9
    .catch Lorg/apache/http/conn/ConnectTimeoutException; {:try_start_1 .. :try_end_1} :catch_7
    .catch Ljava/net/MalformedURLException; {:try_start_1 .. :try_end_1} :catch_6
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_4

    const/16 v8, 0x130

    if-ne v0, v8, :cond_1

    :try_start_2
    invoke-virtual {p1}, Lcom/chartboost/sdk/impl/l;->f()Lcom/chartboost/sdk/impl/b$a;

    move-result-object v0

    if-nez v0, :cond_0

    move-object v0, v6

    goto :goto_1

    :cond_0
    invoke-virtual {p1}, Lcom/chartboost/sdk/impl/l;->f()Lcom/chartboost/sdk/impl/b$a;

    move-result-object v0

    iget-object v0, v0, Lcom/chartboost/sdk/impl/b$a;->a:[B

    :goto_1
    new-instance v9, Lcom/chartboost/sdk/impl/i;

    invoke-direct {v9, v8, v0, v3, v4}, Lcom/chartboost/sdk/impl/i;-><init>(I[BLjava/util/Map;Z)V

    goto :goto_3

    :cond_1
    invoke-interface {v7}, Lorg/apache/http/HttpResponse;->getEntity()Lorg/apache/http/HttpEntity;

    move-result-object v8

    if-eqz v8, :cond_2

    invoke-interface {v7}, Lorg/apache/http/HttpResponse;->getEntity()Lorg/apache/http/HttpEntity;

    move-result-object v8

    invoke-direct {p0, v8}, Lcom/chartboost/sdk/impl/u;->a(Lorg/apache/http/HttpEntity;)[B

    move-result-object v6
    :try_end_2
    .catch Ljava/net/SocketTimeoutException; {:try_start_2 .. :try_end_2} :catch_9
    .catch Lorg/apache/http/conn/ConnectTimeoutException; {:try_start_2 .. :try_end_2} :catch_7
    .catch Ljava/net/MalformedURLException; {:try_start_2 .. :try_end_2} :catch_6
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_3

    goto :goto_2

    :cond_2
    new-array v6, v5, [B

    :goto_2
    move-object v12, v6

    :try_start_3
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v8
    :try_end_3
    .catch Ljava/net/SocketTimeoutException; {:try_start_3 .. :try_end_3} :catch_9
    .catch Lorg/apache/http/conn/ConnectTimeoutException; {:try_start_3 .. :try_end_3} :catch_7
    .catch Ljava/net/MalformedURLException; {:try_start_3 .. :try_end_3} :catch_6
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_2

    sub-long/2addr v8, v1

    move-object v11, p1

    move-wide v9, v8

    move-object v8, p0

    :try_start_4
    invoke-direct/range {v8 .. v13}, Lcom/chartboost/sdk/impl/u;->a(JLcom/chartboost/sdk/impl/l;[BLorg/apache/http/StatusLine;)V

    const/16 p1, 0xc8

    if-lt v0, p1, :cond_3

    const/16 p1, 0x12b

    if-gt v0, p1, :cond_3

    new-instance v9, Lcom/chartboost/sdk/impl/i;

    invoke-direct {v9, v0, v12, v3, v5}, Lcom/chartboost/sdk/impl/i;-><init>(I[BLjava/util/Map;Z)V

    :goto_3
    return-object v9

    :cond_3
    new-instance p1, Ljava/io/IOException;

    invoke-direct {p1}, Ljava/io/IOException;-><init>()V

    throw p1
    :try_end_4
    .catch Ljava/net/SocketTimeoutException; {:try_start_4 .. :try_end_4} :catch_a
    .catch Lorg/apache/http/conn/ConnectTimeoutException; {:try_start_4 .. :try_end_4} :catch_8
    .catch Ljava/net/MalformedURLException; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    move-exception v0

    goto :goto_4

    :catch_1
    move-exception v0

    goto/16 :goto_a

    :catch_2
    move-exception v0

    move-object v11, p1

    :goto_4
    move-object p1, v0

    goto :goto_7

    :catch_3
    move-exception v0

    move-object v11, p1

    :goto_5
    move-object p1, v0

    goto :goto_6

    :catch_4
    move-exception v0

    move-object v11, p1

    goto :goto_5

    :goto_6
    move-object v12, v6

    :goto_7
    move-object v6, v7

    goto :goto_8

    :catch_5
    move-exception v0

    move-object v11, p1

    move-object p1, v0

    move-object v12, v6

    :goto_8
    if-eqz v6, :cond_7

    invoke-interface {v6}, Lorg/apache/http/HttpResponse;->getStatusLine()Lorg/apache/http/StatusLine;

    move-result-object p1

    invoke-interface {p1}, Lorg/apache/http/StatusLine;->getStatusCode()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v11}, Lcom/chartboost/sdk/impl/l;->d()Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x2

    new-array v7, v7, [Ljava/lang/Object;

    aput-object v0, v7, v5

    aput-object v6, v7, v4

    const-string v0, "Unexpected response code %d for %s"

    invoke-static {v0, v7}, Lcom/chartboost/sdk/impl/t;->c(Ljava/lang/String;[Ljava/lang/Object;)V

    new-instance v0, Lcom/chartboost/sdk/impl/i;

    invoke-direct {v0, p1, v12, v3, v5}, Lcom/chartboost/sdk/impl/i;-><init>(I[BLjava/util/Map;Z)V

    if-eqz v12, :cond_6

    const/16 v3, 0x191

    if-eq p1, v3, :cond_5

    const/16 v3, 0x193

    if-ne p1, v3, :cond_4

    goto :goto_9

    :cond_4
    new-instance p1, Lcom/chartboost/sdk/impl/q;

    invoke-direct {p1, v0}, Lcom/chartboost/sdk/impl/q;-><init>(Lcom/chartboost/sdk/impl/i;)V

    throw p1

    :cond_5
    :goto_9
    new-instance p1, Lcom/chartboost/sdk/impl/a;

    invoke-direct {p1, v0}, Lcom/chartboost/sdk/impl/a;-><init>(Lcom/chartboost/sdk/impl/i;)V

    const-string v0, "auth"

    goto :goto_b

    :cond_6
    new-instance p1, Lcom/chartboost/sdk/impl/h;

    invoke-direct {p1, v0}, Lcom/chartboost/sdk/impl/h;-><init>(Lcom/chartboost/sdk/impl/i;)V

    throw p1

    :cond_7
    new-instance v0, Lcom/chartboost/sdk/impl/j;

    invoke-direct {v0, p1}, Lcom/chartboost/sdk/impl/j;-><init>(Ljava/lang/Throwable;)V

    throw v0

    :catch_6
    move-exception v0

    move-object v11, p1

    :goto_a
    new-instance p1, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Bad URL "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11}, Lcom/chartboost/sdk/impl/l;->d()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1

    :catch_7
    move-object v11, p1

    :catch_8
    new-instance p1, Lcom/chartboost/sdk/impl/r;

    invoke-direct {p1}, Lcom/chartboost/sdk/impl/r;-><init>()V

    const-string v0, "connection"

    goto :goto_b

    :catch_9
    move-object v11, p1

    :catch_a
    new-instance p1, Lcom/chartboost/sdk/impl/r;

    invoke-direct {p1}, Lcom/chartboost/sdk/impl/r;-><init>()V

    const-string v0, "socket"

    :goto_b
    invoke-static {v0, v11, p1}, Lcom/chartboost/sdk/impl/u;->a(Ljava/lang/String;Lcom/chartboost/sdk/impl/l;Lcom/chartboost/sdk/impl/s;)V

    move-object p1, v11

    goto/16 :goto_0
.end method
