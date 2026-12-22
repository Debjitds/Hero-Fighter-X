.class public Lcom/immersion/hapticmediasdk/controllers/ImmersionHttpClient;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "ImmersionHttpClient"

.field public static b044604460446ц04460446:I = 0x0

.field public static b0446ц0446ц04460446:I = 0x1

.field public static bц04460446ц04460446:I = 0x2

.field public static bццц044604460446:I = 0x3


# instance fields
.field private b:Lorg/apache/http/impl/client/DefaultHttpClient;


# direct methods
.method private constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/ImmersionHttpClient;->bцц0446ц04460446()I

    move-result v0

    sget v1, Lcom/immersion/hapticmediasdk/controllers/ImmersionHttpClient;->b0446ц0446ц04460446:I

    add-int/2addr v0, v1

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/ImmersionHttpClient;->bцц0446ц04460446()I

    move-result v1

    mul-int v0, v0, v1

    sget v1, Lcom/immersion/hapticmediasdk/controllers/ImmersionHttpClient;->bц04460446ц04460446:I

    rem-int/2addr v0, v1

    sget v1, Lcom/immersion/hapticmediasdk/controllers/ImmersionHttpClient;->b044604460446ц04460446:I

    if-eq v0, v1, :cond_0

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/ImmersionHttpClient;->bцц0446ц04460446()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/controllers/ImmersionHttpClient;->b044604460446ц04460446:I

    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/ImmersionHttpClient;->b:Lorg/apache/http/impl/client/DefaultHttpClient;

    return-void
.end method

.method private a(Lorg/apache/http/client/methods/HttpUriRequest;Ljava/util/Map;I)Lorg/apache/http/HttpResponse;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    invoke-interface {p1}, Lorg/apache/http/client/methods/HttpUriRequest;->getURI()Ljava/net/URI;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, ""

    :goto_0
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_1

    const-string v1, "Host"

    invoke-interface {p1, v1, v0}, Lorg/apache/http/client/methods/HttpUriRequest;->setHeader(Ljava/lang/String;Ljava/lang/String;)V

    sget v0, Lcom/immersion/hapticmediasdk/controllers/ImmersionHttpClient;->bццц044604460446:I

    sget v1, Lcom/immersion/hapticmediasdk/controllers/ImmersionHttpClient;->b0446ц0446ц04460446:I

    add-int/2addr v1, v0

    mul-int v1, v1, v0

    sget v0, Lcom/immersion/hapticmediasdk/controllers/ImmersionHttpClient;->bц04460446ц04460446:I

    rem-int/2addr v1, v0

    sget v0, Lcom/immersion/hapticmediasdk/controllers/ImmersionHttpClient;->b044604460446ц04460446:I

    if-eq v1, v0, :cond_1

    const/16 v0, 0x2b

    sput v0, Lcom/immersion/hapticmediasdk/controllers/ImmersionHttpClient;->bццц044604460446:I

    const/16 v0, 0x62

    sput v0, Lcom/immersion/hapticmediasdk/controllers/ImmersionHttpClient;->b044604460446ц04460446:I

    :cond_1
    if-eqz p2, :cond_2

    invoke-interface {p2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_1
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-interface {p1, v1, v0}, Lorg/apache/http/client/methods/HttpUriRequest;->setHeader(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_2
    invoke-interface {p1}, Lorg/apache/http/client/methods/HttpUriRequest;->getAllHeaders()[Lorg/apache/http/Header;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "request URI ["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p1}, Lorg/apache/http/client/methods/HttpUriRequest;->getURI()Ljava/net/URI;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "ImmersionHttpClient"

    invoke-static {v2, v0}, Lcom/immersion/hapticmediasdk/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    array-length v0, p2

    const/4 v3, 0x0

    :goto_2
    if-ge v3, v0, :cond_3

    aget-object v4, p2, v3

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "request header ["

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Lcom/immersion/hapticmediasdk/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_3
    iget-object p2, p0, Lcom/immersion/hapticmediasdk/controllers/ImmersionHttpClient;->b:Lorg/apache/http/impl/client/DefaultHttpClient;

    invoke-virtual {p2}, Lorg/apache/http/impl/client/DefaultHttpClient;->getParams()Lorg/apache/http/params/HttpParams;

    move-result-object p2

    invoke-static {p2, p3}, Lorg/apache/http/params/HttpConnectionParams;->setSoTimeout(Lorg/apache/http/params/HttpParams;I)V

    iget-object p2, p0, Lcom/immersion/hapticmediasdk/controllers/ImmersionHttpClient;->b:Lorg/apache/http/impl/client/DefaultHttpClient;

    invoke-virtual {p2, p1}, Lorg/apache/http/impl/client/DefaultHttpClient;->execute(Lorg/apache/http/client/methods/HttpUriRequest;)Lorg/apache/http/HttpResponse;

    move-result-object p1

    if-eqz p1, :cond_4

    return-object p1

    :cond_4
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "Null response returned."

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private a()V
    .locals 6

    iget-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/ImmersionHttpClient;->b:Lorg/apache/http/impl/client/DefaultHttpClient;

    if-nez v0, :cond_1

    sget v0, Lcom/immersion/hapticmediasdk/controllers/ImmersionHttpClient;->bццц044604460446:I

    sget v1, Lcom/immersion/hapticmediasdk/controllers/ImmersionHttpClient;->b0446ц0446ц04460446:I

    add-int/2addr v1, v0

    mul-int v0, v0, v1

    sget v1, Lcom/immersion/hapticmediasdk/controllers/ImmersionHttpClient;->bц04460446ц04460446:I

    rem-int/2addr v0, v1

    if-eqz v0, :cond_0

    const/16 v0, 0x42

    sput v0, Lcom/immersion/hapticmediasdk/controllers/ImmersionHttpClient;->bццц044604460446:I

    const/16 v0, 0x27

    sput v0, Lcom/immersion/hapticmediasdk/controllers/ImmersionHttpClient;->b044604460446ц04460446:I

    :cond_0
    new-instance v0, Lorg/apache/http/params/BasicHttpParams;

    invoke-direct {v0}, Lorg/apache/http/params/BasicHttpParams;-><init>()V

    const/4 v1, 0x5

    invoke-static {v0, v1}, Lorg/apache/http/conn/params/ConnManagerParams;->setMaxTotalConnections(Lorg/apache/http/params/HttpParams;I)V

    const/16 v1, 0x1388

    invoke-static {v0, v1}, Lorg/apache/http/params/HttpConnectionParams;->setConnectionTimeout(Lorg/apache/http/params/HttpParams;I)V

    new-instance v1, Lorg/apache/http/conn/scheme/SchemeRegistry;

    invoke-direct {v1}, Lorg/apache/http/conn/scheme/SchemeRegistry;-><init>()V

    new-instance v2, Lorg/apache/http/conn/scheme/Scheme;

    invoke-static {}, Lorg/apache/http/conn/scheme/PlainSocketFactory;->getSocketFactory()Lorg/apache/http/conn/scheme/PlainSocketFactory;

    move-result-object v3

    const/16 v4, 0x50

    const-string v5, "http"

    invoke-direct {v2, v5, v3, v4}, Lorg/apache/http/conn/scheme/Scheme;-><init>(Ljava/lang/String;Lorg/apache/http/conn/scheme/SocketFactory;I)V

    invoke-virtual {v1, v2}, Lorg/apache/http/conn/scheme/SchemeRegistry;->register(Lorg/apache/http/conn/scheme/Scheme;)Lorg/apache/http/conn/scheme/Scheme;

    new-instance v2, Lorg/apache/http/conn/scheme/Scheme;

    invoke-static {}, Lorg/apache/http/conn/ssl/SSLSocketFactory;->getSocketFactory()Lorg/apache/http/conn/ssl/SSLSocketFactory;

    move-result-object v3

    const/16 v4, 0x1bb

    const-string v5, "https"

    invoke-direct {v2, v5, v3, v4}, Lorg/apache/http/conn/scheme/Scheme;-><init>(Ljava/lang/String;Lorg/apache/http/conn/scheme/SocketFactory;I)V

    invoke-virtual {v1, v2}, Lorg/apache/http/conn/scheme/SchemeRegistry;->register(Lorg/apache/http/conn/scheme/Scheme;)Lorg/apache/http/conn/scheme/Scheme;

    new-instance v2, Lorg/apache/http/impl/client/DefaultHttpClient;

    new-instance v3, Lorg/apache/http/impl/conn/tsccm/ThreadSafeClientConnManager;

    invoke-direct {v3, v0, v1}, Lorg/apache/http/impl/conn/tsccm/ThreadSafeClientConnManager;-><init>(Lorg/apache/http/params/HttpParams;Lorg/apache/http/conn/scheme/SchemeRegistry;)V

    invoke-direct {v2, v3, v0}, Lorg/apache/http/impl/client/DefaultHttpClient;-><init>(Lorg/apache/http/conn/ClientConnectionManager;Lorg/apache/http/params/HttpParams;)V

    iput-object v2, p0, Lcom/immersion/hapticmediasdk/controllers/ImmersionHttpClient;->b:Lorg/apache/http/impl/client/DefaultHttpClient;

    :cond_1
    return-void
.end method

.method public static b0446цц044604460446()I
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public static bцц0446ц04460446()I
    .locals 1

    const/16 v0, 0x1a

    return v0
.end method

.method public static getHttpClient()Lcom/immersion/hapticmediasdk/controllers/ImmersionHttpClient;
    .locals 3

    new-instance v0, Lcom/immersion/hapticmediasdk/controllers/ImmersionHttpClient;

    invoke-direct {v0}, Lcom/immersion/hapticmediasdk/controllers/ImmersionHttpClient;-><init>()V

    invoke-direct {v0}, Lcom/immersion/hapticmediasdk/controllers/ImmersionHttpClient;->a()V

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/ImmersionHttpClient;->bцц0446ц04460446()I

    move-result v1

    sget v2, Lcom/immersion/hapticmediasdk/controllers/ImmersionHttpClient;->b0446ц0446ц04460446:I

    add-int/2addr v2, v1

    mul-int v1, v1, v2

    sget v2, Lcom/immersion/hapticmediasdk/controllers/ImmersionHttpClient;->bц04460446ц04460446:I

    rem-int/2addr v1, v2

    if-eqz v1, :cond_0

    const/16 v1, 0x1f

    sput v1, Lcom/immersion/hapticmediasdk/controllers/ImmersionHttpClient;->b0446ц0446ц04460446:I

    :cond_0
    return-object v0
.end method


# virtual methods
.method public executeDelete(Ljava/lang/String;Ljava/util/Map;I)Lorg/apache/http/HttpResponse;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    new-instance v0, Lorg/apache/http/client/methods/HttpDelete;

    invoke-direct {v0, p1}, Lorg/apache/http/client/methods/HttpDelete;-><init>(Ljava/lang/String;)V

    sget p1, Lcom/immersion/hapticmediasdk/controllers/ImmersionHttpClient;->bццц044604460446:I

    sget v1, Lcom/immersion/hapticmediasdk/controllers/ImmersionHttpClient;->b0446ц0446ц04460446:I

    add-int/2addr v1, p1

    mul-int v1, v1, p1

    sget p1, Lcom/immersion/hapticmediasdk/controllers/ImmersionHttpClient;->bц04460446ц04460446:I

    rem-int/2addr v1, p1

    sget p1, Lcom/immersion/hapticmediasdk/controllers/ImmersionHttpClient;->b044604460446ц04460446:I

    if-eq v1, p1, :cond_0

    const/16 p1, 0x52

    sput p1, Lcom/immersion/hapticmediasdk/controllers/ImmersionHttpClient;->bццц044604460446:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/ImmersionHttpClient;->bцц0446ц04460446()I

    move-result p1

    sput p1, Lcom/immersion/hapticmediasdk/controllers/ImmersionHttpClient;->b044604460446ц04460446:I

    :cond_0
    invoke-direct {p0, v0, p2, p3}, Lcom/immersion/hapticmediasdk/controllers/ImmersionHttpClient;->a(Lorg/apache/http/client/methods/HttpUriRequest;Ljava/util/Map;I)Lorg/apache/http/HttpResponse;

    move-result-object p1

    return-object p1
.end method

.method public executeGet(Ljava/lang/String;Ljava/util/Map;I)Lorg/apache/http/HttpResponse;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    sget v0, Lcom/immersion/hapticmediasdk/controllers/ImmersionHttpClient;->bццц044604460446:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/ImmersionHttpClient;->b0446цц044604460446()I

    move-result v1

    add-int/2addr v1, v0

    mul-int v0, v0, v1

    sget v1, Lcom/immersion/hapticmediasdk/controllers/ImmersionHttpClient;->bц04460446ц04460446:I

    rem-int/2addr v0, v1

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/ImmersionHttpClient;->bцц0446ц04460446()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/controllers/ImmersionHttpClient;->bццц044604460446:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/ImmersionHttpClient;->bцц0446ц04460446()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/controllers/ImmersionHttpClient;->b044604460446ц04460446:I

    :cond_0
    new-instance v0, Lorg/apache/http/client/methods/HttpGet;

    invoke-direct {v0, p1}, Lorg/apache/http/client/methods/HttpGet;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v0, p2, p3}, Lcom/immersion/hapticmediasdk/controllers/ImmersionHttpClient;->a(Lorg/apache/http/client/methods/HttpUriRequest;Ljava/util/Map;I)Lorg/apache/http/HttpResponse;

    move-result-object p1

    return-object p1
.end method

.method public executePost(Ljava/lang/String;Ljava/util/Map;I)Lorg/apache/http/HttpResponse;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    new-instance v0, Lorg/apache/http/client/methods/HttpPost;

    invoke-direct {v0, p1}, Lorg/apache/http/client/methods/HttpPost;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v0, p2, p3}, Lcom/immersion/hapticmediasdk/controllers/ImmersionHttpClient;->a(Lorg/apache/http/client/methods/HttpUriRequest;Ljava/util/Map;I)Lorg/apache/http/HttpResponse;

    move-result-object p1

    return-object p1
.end method

.method public executePostWithBody(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;I)Lorg/apache/http/HttpResponse;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    new-instance v0, Lorg/apache/http/client/methods/HttpPost;

    invoke-direct {v0, p1}, Lorg/apache/http/client/methods/HttpPost;-><init>(Ljava/lang/String;)V

    new-instance p1, Lorg/apache/http/entity/StringEntity;

    const-string v1, "UTF-8"

    invoke-direct {p1, p2, v1}, Lorg/apache/http/entity/StringEntity;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sget p2, Lcom/immersion/hapticmediasdk/controllers/ImmersionHttpClient;->bццц044604460446:I

    sget v1, Lcom/immersion/hapticmediasdk/controllers/ImmersionHttpClient;->b0446ц0446ц04460446:I

    add-int/2addr v1, p2

    mul-int p2, p2, v1

    sget v1, Lcom/immersion/hapticmediasdk/controllers/ImmersionHttpClient;->bц04460446ц04460446:I

    rem-int/2addr p2, v1

    if-eqz p2, :cond_0

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/ImmersionHttpClient;->bцц0446ц04460446()I

    move-result p2

    sput p2, Lcom/immersion/hapticmediasdk/controllers/ImmersionHttpClient;->bццц044604460446:I

    const/16 p2, 0x51

    sput p2, Lcom/immersion/hapticmediasdk/controllers/ImmersionHttpClient;->b044604460446ц04460446:I

    :cond_0
    invoke-virtual {v0, p1}, Lorg/apache/http/client/methods/HttpPost;->setEntity(Lorg/apache/http/HttpEntity;)V

    invoke-direct {p0, v0, p3, p4}, Lcom/immersion/hapticmediasdk/controllers/ImmersionHttpClient;->a(Lorg/apache/http/client/methods/HttpUriRequest;Ljava/util/Map;I)Lorg/apache/http/HttpResponse;

    move-result-object p1

    return-object p1
.end method

.method public getParams()Lorg/apache/http/params/HttpParams;
    .locals 2

    sget v0, Lcom/immersion/hapticmediasdk/controllers/ImmersionHttpClient;->bццц044604460446:I

    sget v1, Lcom/immersion/hapticmediasdk/controllers/ImmersionHttpClient;->b0446ц0446ц04460446:I

    add-int/2addr v1, v0

    mul-int v0, v0, v1

    sget v1, Lcom/immersion/hapticmediasdk/controllers/ImmersionHttpClient;->bц04460446ц04460446:I

    rem-int/2addr v0, v1

    if-eqz v0, :cond_0

    const/16 v0, 0x12

    sput v0, Lcom/immersion/hapticmediasdk/controllers/ImmersionHttpClient;->bццц044604460446:I

    invoke-static {}, Lcom/immersion/hapticmediasdk/controllers/ImmersionHttpClient;->bцц0446ц04460446()I

    move-result v0

    sput v0, Lcom/immersion/hapticmediasdk/controllers/ImmersionHttpClient;->b044604460446ц04460446:I

    :cond_0
    iget-object v0, p0, Lcom/immersion/hapticmediasdk/controllers/ImmersionHttpClient;->b:Lorg/apache/http/impl/client/DefaultHttpClient;

    invoke-virtual {v0}, Lorg/apache/http/impl/client/DefaultHttpClient;->getParams()Lorg/apache/http/params/HttpParams;

    move-result-object v0

    return-object v0
.end method
