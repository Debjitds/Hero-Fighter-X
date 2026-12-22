.class public Lcom/chartboost/sdk/impl/ae;
.super Lcom/chartboost/sdk/d;


# static fields
.field private static final b:Ljava/lang/String; = "ae"

.field private static c:Lcom/chartboost/sdk/impl/ae;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method protected constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/chartboost/sdk/d;-><init>()V

    return-void
.end method

.method public static f()Lcom/chartboost/sdk/impl/ae;
    .locals 1

    sget-object v0, Lcom/chartboost/sdk/impl/ae;->c:Lcom/chartboost/sdk/impl/ae;

    if-nez v0, :cond_0

    new-instance v0, Lcom/chartboost/sdk/impl/ae;

    invoke-direct {v0}, Lcom/chartboost/sdk/impl/ae;-><init>()V

    sput-object v0, Lcom/chartboost/sdk/impl/ae;->c:Lcom/chartboost/sdk/impl/ae;

    :cond_0
    sget-object v0, Lcom/chartboost/sdk/impl/ae;->c:Lcom/chartboost/sdk/impl/ae;

    return-object v0
.end method


# virtual methods
.method protected a(Ljava/lang/String;Z)Lcom/chartboost/sdk/Model/a;
    .locals 3

    new-instance v0, Lcom/chartboost/sdk/Model/a;

    sget-object v1, Lcom/chartboost/sdk/Model/a$c;->a:Lcom/chartboost/sdk/Model/a$c;

    const/4 v2, 0x0

    invoke-direct {v0, v1, p2, p1, v2}, Lcom/chartboost/sdk/Model/a;-><init>(Lcom/chartboost/sdk/Model/a$c;ZLjava/lang/String;Z)V

    return-object v0
.end method

.method protected a(Lcom/chartboost/sdk/Model/a;Lcom/chartboost/sdk/Libraries/e$a;)V
    .locals 2

    invoke-virtual {p0, p1, p2}, Lcom/chartboost/sdk/impl/ae;->b(Lcom/chartboost/sdk/Model/a;Lcom/chartboost/sdk/Libraries/e$a;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p2}, Lcom/chartboost/sdk/impl/bd;->c(Lcom/chartboost/sdk/Libraries/e$a;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/chartboost/sdk/impl/ae;->b:Ljava/lang/String;

    const-string v1, "Video is unavailable for the cached impression"

    invoke-static {v0, v1}, Lcom/chartboost/sdk/Libraries/CBLogging;->b(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/chartboost/sdk/Model/CBError$CBImpressionError;->VIDEO_UNAVAILABLE:Lcom/chartboost/sdk/Model/CBError$CBImpressionError;

    invoke-virtual {p0, p1, v0}, Lcom/chartboost/sdk/impl/ae;->a(Lcom/chartboost/sdk/Model/a;Lcom/chartboost/sdk/Model/CBError$CBImpressionError;)V

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    :goto_0
    const-string v1, "videos"

    invoke-virtual {p2, v1}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v1

    invoke-static {v1}, Lcom/chartboost/sdk/impl/bd;->a(Lcom/chartboost/sdk/Libraries/e$a;)V

    if-nez v0, :cond_1

    return-void

    :cond_1
    invoke-super {p0, p1, p2}, Lcom/chartboost/sdk/d;->a(Lcom/chartboost/sdk/Model/a;Lcom/chartboost/sdk/Libraries/e$a;)V

    return-void
.end method

.method protected b(Lcom/chartboost/sdk/Model/a;Lcom/chartboost/sdk/Libraries/e$a;)Z
    .locals 0

    const-string p1, "media-type"

    invoke-virtual {p2, p1}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object p1

    const-string p2, "video"

    invoke-virtual {p1, p2}, Lcom/chartboost/sdk/Libraries/e$a;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method protected c()Lcom/chartboost/sdk/d$a;
    .locals 1

    new-instance v0, Lcom/chartboost/sdk/impl/ae$1;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/impl/ae$1;-><init>(Lcom/chartboost/sdk/impl/ae;)V

    return-object v0
.end method

.method public c(Ljava/lang/String;)Z
    .locals 4

    invoke-virtual {p0, p1}, Lcom/chartboost/sdk/impl/ae;->d(Ljava/lang/String;)Lcom/chartboost/sdk/Model/a;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/chartboost/sdk/Model/a;->A()Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v2

    if-eqz v2, :cond_2

    invoke-virtual {v0}, Lcom/chartboost/sdk/Model/a;->A()Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v2

    invoke-virtual {p0, v0, v2}, Lcom/chartboost/sdk/impl/ae;->b(Lcom/chartboost/sdk/Model/a;Lcom/chartboost/sdk/Libraries/e$a;)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {v0}, Lcom/chartboost/sdk/Model/a;->A()Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v2

    invoke-static {v2}, Lcom/chartboost/sdk/impl/bd;->c(Lcom/chartboost/sdk/Libraries/e$a;)Z

    move-result v2

    if-nez v2, :cond_0

    sget-object v2, Lcom/chartboost/sdk/impl/ae;->b:Ljava/lang/String;

    const-string v3, "hasCached check status: Video not available in the cache for impression"

    invoke-static {v2, v3}, Lcom/chartboost/sdk/Libraries/CBLogging;->b(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/impl/ae;->o(Lcom/chartboost/sdk/Model/a;)V

    invoke-virtual {p0, p1}, Lcom/chartboost/sdk/impl/ae;->e(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/chartboost/sdk/impl/ae;->b(Ljava/lang/String;)V

    return v1

    :cond_0
    const/4 p1, 0x1

    return p1

    :cond_1
    invoke-super {p0, p1}, Lcom/chartboost/sdk/d;->c(Ljava/lang/String;)Z

    move-result p1

    return p1

    :cond_2
    return v1
.end method

.method protected e(Lcom/chartboost/sdk/Model/a;)Lcom/chartboost/sdk/impl/az;
    .locals 2

    new-instance p1, Lcom/chartboost/sdk/impl/az;

    const-string v0, "/interstitial/get"

    invoke-direct {p1, v0}, Lcom/chartboost/sdk/impl/az;-><init>(Ljava/lang/String;)V

    sget-object v0, Lcom/chartboost/sdk/impl/l$a;->c:Lcom/chartboost/sdk/impl/l$a;

    invoke-virtual {p1, v0}, Lcom/chartboost/sdk/impl/az;->a(Lcom/chartboost/sdk/impl/l$a;)V

    sget-object v0, Lcom/chartboost/sdk/Model/b;->b:Lcom/chartboost/sdk/Libraries/g$a;

    invoke-virtual {p1, v0}, Lcom/chartboost/sdk/impl/az;->a(Lcom/chartboost/sdk/Libraries/g$a;)V

    const-string v0, "local-videos"

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ae;->g()Lorg/json/JSONArray;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/chartboost/sdk/impl/az;->a(Ljava/lang/String;Ljava/lang/Object;)V

    return-object p1
.end method

.method public e()Ljava/lang/String;
    .locals 1

    const-string v0, "interstitial"

    return-object v0
.end method

.method public g()Lorg/json/JSONArray;
    .locals 5

    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    invoke-static {}, Lcom/chartboost/sdk/impl/bd;->c()[Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_0

    aget-object v4, v1, v3

    invoke-virtual {v0, v4}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method protected g(Lcom/chartboost/sdk/Model/a;)V
    .locals 2

    invoke-virtual {p1}, Lcom/chartboost/sdk/Model/a;->A()Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/chartboost/sdk/impl/ae;->b(Lcom/chartboost/sdk/Model/a;Lcom/chartboost/sdk/Libraries/e$a;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/chartboost/sdk/Model/a;->A()Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v0

    invoke-static {v0}, Lcom/chartboost/sdk/impl/bd;->c(Lcom/chartboost/sdk/Libraries/e$a;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/chartboost/sdk/impl/ae;->b:Ljava/lang/String;

    const-string v1, "doShow() status: Video not available in the cache for the impression"

    invoke-static {v0, v1}, Lcom/chartboost/sdk/Libraries/CBLogging;->b(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/chartboost/sdk/Model/CBError$CBImpressionError;->VIDEO_UNAVAILABLE:Lcom/chartboost/sdk/Model/CBError$CBImpressionError;

    invoke-virtual {p0, p1, v0}, Lcom/chartboost/sdk/impl/ae;->a(Lcom/chartboost/sdk/Model/a;Lcom/chartboost/sdk/Model/CBError$CBImpressionError;)V

    iget-object v0, p1, Lcom/chartboost/sdk/Model/a;->d:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/impl/ae;->e(Ljava/lang/String;)V

    iget-object p1, p1, Lcom/chartboost/sdk/Model/a;->d:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/chartboost/sdk/impl/ae;->b(Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-super {p0, p1}, Lcom/chartboost/sdk/d;->g(Lcom/chartboost/sdk/Model/a;)V

    return-void
.end method

.method protected i(Lcom/chartboost/sdk/Model/a;)V
    .locals 2

    iget-object v0, p1, Lcom/chartboost/sdk/Model/a;->e:Lcom/chartboost/sdk/Model/a$d;

    sget-object v1, Lcom/chartboost/sdk/Model/a$d;->b:Lcom/chartboost/sdk/Model/a$d;

    if-ne v0, v1, :cond_0

    return-void

    :cond_0
    invoke-super {p0, p1}, Lcom/chartboost/sdk/d;->i(Lcom/chartboost/sdk/Model/a;)V

    return-void
.end method

.method protected l(Lcom/chartboost/sdk/Model/a;)Lcom/chartboost/sdk/impl/az;
    .locals 1

    new-instance p1, Lcom/chartboost/sdk/impl/az;

    const-string v0, "/interstitial/show"

    invoke-direct {p1, v0}, Lcom/chartboost/sdk/impl/az;-><init>(Ljava/lang/String;)V

    return-object p1
.end method
