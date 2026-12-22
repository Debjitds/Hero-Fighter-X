.class public final Lcom/milkmangames/extensions/android/iab/i;
.super Lc/m/x/a/iab/x;

# interfaces
.implements Lc/m/x/a/iab/y;


# static fields
.field public static a:Ljava/lang/String; = "BILLING_CONNECTION_FAILED"

.field public static b:Ljava/lang/String; = "BILLING_CONNECTION_READY"

.field public static c:Ljava/lang/String; = "LOAD_INVENTORY_FAILED"

.field public static d:Ljava/lang/String; = "INVENTORY_LOADED"

.field public static e:Ljava/lang/String; = "PURCHASE_SUCCEEDED"

.field public static f:Ljava/lang/String; = "PURCHASE_FAILED"

.field public static g:Ljava/lang/String; = "CONSUME_SUCCEEDED"

.field public static h:Ljava/lang/String; = "CONSUME_FAILED"

.field public static i:I = 0x1d4d5

.field public static j:Ljava/lang/String; = "[MmgBilling2]"


# instance fields
.field k:Lc/m/x/a/iab/d;

.field l:Ljava/util/Map;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;Lc/m/x/a/iab/z;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lc/m/x/a/iab/x;-><init>(Landroid/app/Activity;Lc/m/x/a/iab/z;)V

    invoke-interface {p2, p0}, Lc/m/x/a/iab/z;->a(Lc/m/x/a/iab/y;)V

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/milkmangames/extensions/android/iab/i;->l:Ljava/util/Map;

    return-void
.end method

.method static synthetic a(Lcom/milkmangames/extensions/android/iab/i;Lc/m/x/a/iab/r;)V
    .locals 2

    invoke-virtual {p1}, Lc/m/x/a/iab/r;->d()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/milkmangames/extensions/android/iab/i;->l:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    iget-object p0, p0, Lcom/milkmangames/extensions/android/iab/i;->l:Ljava/util/Map;

    invoke-interface {p0, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private a(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
    .locals 2

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v1, "itemId"

    invoke-virtual {v0, v1, p4}, Lorg/json/JSONObject;->putOpt(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    sget-object p4, Lcom/milkmangames/extensions/android/iab/i;->j:Ljava/lang/String;

    const-string v1, "item id unavailable in error result."

    invoke-static {p4, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/milkmangames/extensions/android/iab/i;->a(Ljava/lang/String;Ljava/lang/String;ILorg/json/JSONObject;)V

    return-void
.end method


# virtual methods
.method public final a(IILandroid/content/Intent;)V
    .locals 1

    iget-object v0, p0, Lcom/milkmangames/extensions/android/iab/i;->k:Lc/m/x/a/iab/d;

    invoke-virtual {v0, p1, p2, p3}, Lc/m/x/a/iab/d;->a(IILandroid/content/Intent;)Z

    return-void
.end method

.method final a(ILjava/lang/String;Lc/m/x/a/iab/p;)V
    .locals 2

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v1, "requestId"

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->putOpt(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    sget-object p1, Lcom/milkmangames/extensions/android/iab/i;->j:Ljava/lang/String;

    const-string v1, "r id unavailable in error result."

    invoke-static {p1, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    invoke-virtual {p3}, Lc/m/x/a/iab/p;->b()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3}, Lc/m/x/a/iab/p;->a()I

    move-result p3

    invoke-virtual {p0, p2, p1, p3, v0}, Lcom/milkmangames/extensions/android/iab/i;->a(Ljava/lang/String;Ljava/lang/String;ILorg/json/JSONObject;)V

    return-void
.end method

.method public final a(Ljava/lang/String;)V
    .locals 2

    new-instance v0, Lc/m/x/a/iab/d;

    iget-object v1, p0, Lcom/milkmangames/extensions/android/iab/i;->m:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Lc/m/x/a/iab/d;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/milkmangames/extensions/android/iab/i;->k:Lc/m/x/a/iab/d;

    new-instance p1, Lcom/milkmangames/extensions/android/iab/j;

    invoke-direct {p1, p0}, Lcom/milkmangames/extensions/android/iab/j;-><init>(Lcom/milkmangames/extensions/android/iab/i;)V

    invoke-virtual {v0, p1}, Lc/m/x/a/iab/d;->a(Lc/m/x/a/iab/n;)V

    return-void
.end method

.method public final a(Ljava/lang/String;I)V
    .locals 2

    iget-object v0, p0, Lcom/milkmangames/extensions/android/iab/i;->l:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/milkmangames/extensions/android/iab/i;->l:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lc/m/x/a/iab/r;

    new-instance v1, Lcom/milkmangames/extensions/android/iab/m;

    invoke-direct {v1, p0, p2, p1}, Lcom/milkmangames/extensions/android/iab/m;-><init>(Lcom/milkmangames/extensions/android/iab/i;ILjava/lang/String;)V

    iget-object p1, p0, Lcom/milkmangames/extensions/android/iab/i;->k:Lc/m/x/a/iab/d;

    invoke-virtual {p1, v0, v1}, Lc/m/x/a/iab/d;->a(Lc/m/x/a/iab/r;Lc/m/x/a/iab/k;)V

    return-void

    :cond_0
    sget-object p2, Lcom/milkmangames/extensions/android/iab/i;->h:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "The item \'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\' was not previously loaded."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0xfc8

    invoke-direct {p0, p2, v0, v1, p1}, Lcom/milkmangames/extensions/android/iab/i;->a(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    return-void
.end method

.method final a(Ljava/lang/String;Lc/m/x/a/iab/p;)V
    .locals 3

    invoke-virtual {p2}, Lc/m/x/a/iab/p;->b()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2}, Lc/m/x/a/iab/p;->a()I

    move-result p2

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v2, "errorId"

    invoke-virtual {v1, v2, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string p2, "message"

    invoke-virtual {v1, p2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p2
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p2

    invoke-virtual {p2}, Lorg/json/JSONException;->printStackTrace()V

    const-string p2, "{\'errorId\':-1000,\'message\':\'parse failed\'}"

    :goto_0
    invoke-virtual {p0, p1, p2}, Lc/m/x/a/iab/x;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method final a(Ljava/lang/String;Lc/m/x/a/iab/p;Ljava/lang/String;)V
    .locals 1

    invoke-virtual {p2}, Lc/m/x/a/iab/p;->b()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2}, Lc/m/x/a/iab/p;->a()I

    move-result p2

    invoke-direct {p0, p1, v0, p2, p3}, Lcom/milkmangames/extensions/android/iab/i;->a(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    return-void
.end method

.method public final a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 8

    const-string v0, "A purchase is already in progress"

    new-instance v6, Lcom/milkmangames/extensions/android/iab/l;

    invoke-direct {v6, p0, p4, p1}, Lcom/milkmangames/extensions/android/iab/l;-><init>(Lcom/milkmangames/extensions/android/iab/i;ILjava/lang/String;)V

    const/16 p4, 0x24ee

    :try_start_0
    iget-object v1, p0, Lcom/milkmangames/extensions/android/iab/i;->k:Lc/m/x/a/iab/d;

    iget-object v2, p0, Lcom/milkmangames/extensions/android/iab/i;->m:Landroid/app/Activity;

    sget v5, Lcom/milkmangames/extensions/android/iab/i;->i:I
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v3, p1

    move-object v4, p2

    move-object v7, p3

    :try_start_1
    invoke-virtual/range {v1 .. v7}, Lc/m/x/a/iab/d;->a(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;ILc/m/x/a/iab/m;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    return-void

    :catch_0
    move-object v3, p1

    :catch_1
    sget-object p1, Lcom/milkmangames/extensions/android/iab/i;->f:Ljava/lang/String;

    invoke-direct {p0, p1, v0, p4, v3}, Lcom/milkmangames/extensions/android/iab/i;->a(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    return-void
.end method

.method public final a(ZLjava/util/List;I)V
    .locals 3

    new-instance v0, Lcom/milkmangames/extensions/android/iab/k;

    invoke-direct {v0, p0, p3}, Lcom/milkmangames/extensions/android/iab/k;-><init>(Lcom/milkmangames/extensions/android/iab/i;I)V

    sget-object p3, Lcom/milkmangames/extensions/android/iab/i;->j:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Query inventory internal on \'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "\' items, extra:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p3, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p3, p0, Lcom/milkmangames/extensions/android/iab/i;->k:Lc/m/x/a/iab/d;

    invoke-virtual {p3, p1, p2, v0}, Lc/m/x/a/iab/d;->a(ZLjava/util/List;Lc/m/x/a/iab/o;)V

    return-void
.end method

.method public final a()Z
    .locals 1

    iget-object v0, p0, Lcom/milkmangames/extensions/android/iab/i;->k:Lc/m/x/a/iab/d;

    invoke-virtual {v0}, Lc/m/x/a/iab/d;->b()Z

    move-result v0

    return v0
.end method

.method public final b()V
    .locals 1

    iget-object v0, p0, Lcom/milkmangames/extensions/android/iab/i;->k:Lc/m/x/a/iab/d;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lc/m/x/a/iab/d;->a()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/milkmangames/extensions/android/iab/i;->k:Lc/m/x/a/iab/d;

    :cond_0
    return-void
.end method

.method public final c()V
    .locals 2

    iget-object v0, p0, Lcom/milkmangames/extensions/android/iab/i;->k:Lc/m/x/a/iab/d;

    sget-object v1, Lcom/milkmangames/extensions/android/iab/i;->j:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lc/m/x/a/iab/d;->a(Ljava/lang/String;)V

    return-void
.end method
