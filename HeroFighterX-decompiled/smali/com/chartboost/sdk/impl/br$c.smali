.class Lcom/chartboost/sdk/impl/br$c;
.super Landroid/webkit/WebViewClient;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chartboost/sdk/impl/br;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "c"
.end annotation


# instance fields
.field final synthetic a:Lcom/chartboost/sdk/impl/br;


# direct methods
.method private constructor <init>(Lcom/chartboost/sdk/impl/br;)V
    .locals 0

    iput-object p1, p0, Lcom/chartboost/sdk/impl/br$c;->a:Lcom/chartboost/sdk/impl/br;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/chartboost/sdk/impl/br;Lcom/chartboost/sdk/impl/br$1;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/chartboost/sdk/impl/br$c;-><init>(Lcom/chartboost/sdk/impl/br;)V

    return-void
.end method


# virtual methods
.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 0

    invoke-super {p0, p1, p2}, Landroid/webkit/WebViewClient;->onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/chartboost/sdk/impl/br$c;->a:Lcom/chartboost/sdk/impl/br;

    invoke-static {p1}, Lcom/chartboost/sdk/impl/br;->b(Lcom/chartboost/sdk/impl/br;)V

    return-void
.end method

.method public onReceivedError(Landroid/webkit/WebView;ILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    iget-object p1, p0, Lcom/chartboost/sdk/impl/br$c;->a:Lcom/chartboost/sdk/impl/br;

    sget-object p2, Lcom/chartboost/sdk/Model/CBError$CBImpressionError;->INTERNAL:Lcom/chartboost/sdk/Model/CBError$CBImpressionError;

    invoke-static {p1, p2}, Lcom/chartboost/sdk/impl/br;->a(Lcom/chartboost/sdk/impl/br;Lcom/chartboost/sdk/Model/CBError$CBImpressionError;)V

    return-void
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z
    .locals 7

    const-string p1, "UTF-8"

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "loading url: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CBWebViewProtocol"

    invoke-static {v1, v0}, Lcom/chartboost/sdk/Libraries/CBLogging;->e(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    :try_start_0
    new-instance v2, Ljava/net/URI;

    invoke-direct {v2, p2}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/net/URI;->getScheme()Ljava/lang/String;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    const-string v3, "chartboost"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const-string v2, "/"

    invoke-virtual {p2, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p2

    array-length v2, p2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v4, 0x3

    if-ge v2, v4, :cond_0

    iget-object p1, p0, Lcom/chartboost/sdk/impl/br$c;->a:Lcom/chartboost/sdk/impl/br;

    invoke-static {p1}, Lcom/chartboost/sdk/impl/br;->d(Lcom/chartboost/sdk/impl/br;)V

    return v0

    :cond_0
    const/4 v5, 0x2

    aget-object v5, p2, v5

    const-string v6, "close"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    iget-object p1, p0, Lcom/chartboost/sdk/impl/br$c;->a:Lcom/chartboost/sdk/impl/br;

    invoke-static {p1}, Lcom/chartboost/sdk/impl/br;->e(Lcom/chartboost/sdk/impl/br;)V

    goto :goto_2

    :cond_1
    const-string v6, "link"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v5, 0x4

    if-ge v2, v5, :cond_2

    iget-object p1, p0, Lcom/chartboost/sdk/impl/br$c;->a:Lcom/chartboost/sdk/impl/br;

    invoke-static {p1}, Lcom/chartboost/sdk/impl/br;->f(Lcom/chartboost/sdk/impl/br;)V

    return v0

    :cond_2
    const/4 v0, 0x0

    :try_start_1
    aget-object v4, p2, v4

    invoke-static {v4, p1}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :try_start_2
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-le v2, v5, :cond_3

    new-instance v2, Lorg/json/JSONTokener;

    aget-object p2, p2, v5

    invoke-static {p2, p1}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v2, p1}, Lorg/json/JSONTokener;-><init>(Ljava/lang/String;)V

    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1, v2}, Lorg/json/JSONObject;-><init>(Lorg/json/JSONTokener;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    move-object v0, p1

    goto :goto_1

    :catch_0
    move-exception p1

    goto :goto_0

    :catch_1
    move-exception p1

    move-object v4, v0

    :goto_0
    const-string p2, "Error decoding URL or JSON"

    invoke-static {v1, p2, p1}, Lcom/chartboost/sdk/Libraries/CBLogging;->b(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_3
    :goto_1
    iget-object p1, p0, Lcom/chartboost/sdk/impl/br$c;->a:Lcom/chartboost/sdk/impl/br;

    invoke-static {v0}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/Object;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object p2

    invoke-virtual {p1, v4, p2}, Lcom/chartboost/sdk/impl/br;->a(Ljava/lang/String;Lcom/chartboost/sdk/Libraries/e$a;)Z

    :cond_4
    :goto_2
    const/4 v0, 0x1

    goto :goto_3

    :catch_2
    iget-object p1, p0, Lcom/chartboost/sdk/impl/br$c;->a:Lcom/chartboost/sdk/impl/br;

    invoke-static {p1}, Lcom/chartboost/sdk/impl/br;->c(Lcom/chartboost/sdk/impl/br;)V

    :goto_3
    return v0
.end method
