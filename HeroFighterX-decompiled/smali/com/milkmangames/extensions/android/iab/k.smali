.class final Lcom/milkmangames/extensions/android/iab/k;
.super Ljava/lang/Object;

# interfaces
.implements Lc/m/x/a/iab/o;


# instance fields
.field final synthetic a:I

.field final synthetic b:Lcom/milkmangames/extensions/android/iab/i;


# direct methods
.method constructor <init>(Lcom/milkmangames/extensions/android/iab/i;I)V
    .locals 0

    iput-object p1, p0, Lcom/milkmangames/extensions/android/iab/k;->b:Lcom/milkmangames/extensions/android/iab/i;

    iput p2, p0, Lcom/milkmangames/extensions/android/iab/k;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Lc/m/x/a/iab/p;Lc/m/x/a/iab/q;)V
    .locals 8

    invoke-virtual {p1}, Lc/m/x/a/iab/p;->d()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object p2, Lcom/milkmangames/extensions/android/iab/i;->j:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "query fail id="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/milkmangames/extensions/android/iab/k;->a:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p2, p0, Lcom/milkmangames/extensions/android/iab/k;->b:Lcom/milkmangames/extensions/android/iab/i;

    iget v0, p0, Lcom/milkmangames/extensions/android/iab/k;->a:I

    sget-object v1, Lcom/milkmangames/extensions/android/iab/i;->c:Ljava/lang/String;

    invoke-virtual {p2, v0, v1, p1}, Lcom/milkmangames/extensions/android/iab/i;->a(ILjava/lang/String;Lc/m/x/a/iab/p;)V

    return-void

    :cond_0
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {p2}, Lc/m/x/a/iab/q;->a()Ljava/util/Map;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lc/m/x/a/iab/t;

    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    const-string v5, "itemType"

    invoke-virtual {v3}, Lc/m/x/a/iab/t;->f()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v5, v6}, Lcom/milkmangames/extensions/android/iab/n;->a(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)V

    const-string v5, "type"

    invoke-virtual {v3}, Lc/m/x/a/iab/t;->b()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v5, v6}, Lcom/milkmangames/extensions/android/iab/n;->a(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)V

    const-string v5, "price"

    invoke-virtual {v3}, Lc/m/x/a/iab/t;->c()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v5, v6}, Lcom/milkmangames/extensions/android/iab/n;->a(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)V

    const-string v5, "title"

    invoke-virtual {v3}, Lc/m/x/a/iab/t;->d()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v5, v6}, Lcom/milkmangames/extensions/android/iab/n;->a(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)V

    const-string v5, "description"

    invoke-virtual {v3}, Lc/m/x/a/iab/t;->e()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v5, v6}, Lcom/milkmangames/extensions/android/iab/n;->a(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v3}, Lc/m/x/a/iab/t;->g()J

    move-result-wide v5

    :try_start_0
    const-string v7, "priceAmountMicros"

    invoke-virtual {v4, v7, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    sget-object v5, Lcom/milkmangames/extensions/android/iab/i;->j:Ljava/lang/String;

    const-string v6, "no key priceAmountMicros"

    invoke-static {v5, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1
    const-string v5, "priceCurrencyCode"

    invoke-virtual {v3}, Lc/m/x/a/iab/t;->h()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v5, v6}, Lcom/milkmangames/extensions/android/iab/n;->a(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v3}, Lc/m/x/a/iab/t;->a()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3, v4}, Lcom/milkmangames/extensions/android/iab/n;->a(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_0

    :cond_1
    invoke-virtual {p2}, Lc/m/x/a/iab/q;->b()Ljava/util/Map;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_2
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lc/m/x/a/iab/r;

    invoke-static {v2}, Lcom/milkmangames/extensions/android/iab/n;->a(Lc/m/x/a/iab/r;)Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {v2}, Lc/m/x/a/iab/r;->d()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4, v3}, Lcom/milkmangames/extensions/android/iab/n;->a(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-object v3, p0, Lcom/milkmangames/extensions/android/iab/k;->b:Lcom/milkmangames/extensions/android/iab/i;

    invoke-static {v3, v2}, Lcom/milkmangames/extensions/android/iab/i;->a(Lcom/milkmangames/extensions/android/iab/i;Lc/m/x/a/iab/r;)V

    goto :goto_2

    :cond_2
    const-string p2, "skus"

    invoke-static {p1, p2, v0}, Lcom/milkmangames/extensions/android/iab/n;->a(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string p2, "purchases"

    invoke-static {p1, p2, v1}, Lcom/milkmangames/extensions/android/iab/n;->a(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget p2, p0, Lcom/milkmangames/extensions/android/iab/k;->a:I

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const-string v0, "requestId"

    invoke-static {p1, v0, p2}, Lcom/milkmangames/extensions/android/iab/n;->a(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-object p2, p0, Lcom/milkmangames/extensions/android/iab/k;->b:Lcom/milkmangames/extensions/android/iab/i;

    sget-object v0, Lcom/milkmangames/extensions/android/iab/i;->d:Ljava/lang/String;

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, v0, p1}, Lcom/milkmangames/extensions/android/iab/i;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
