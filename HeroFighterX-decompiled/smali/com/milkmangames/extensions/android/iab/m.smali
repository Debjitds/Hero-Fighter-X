.class final Lcom/milkmangames/extensions/android/iab/m;
.super Ljava/lang/Object;

# interfaces
.implements Lc/m/x/a/iab/k;


# instance fields
.field final synthetic a:I

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Lcom/milkmangames/extensions/android/iab/i;


# direct methods
.method constructor <init>(Lcom/milkmangames/extensions/android/iab/i;ILjava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/milkmangames/extensions/android/iab/m;->c:Lcom/milkmangames/extensions/android/iab/i;

    iput p2, p0, Lcom/milkmangames/extensions/android/iab/m;->a:I

    iput-object p3, p0, Lcom/milkmangames/extensions/android/iab/m;->b:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Lc/m/x/a/iab/r;Lc/m/x/a/iab/p;)V
    .locals 2

    invoke-virtual {p2}, Lc/m/x/a/iab/p;->d()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p1, p0, Lcom/milkmangames/extensions/android/iab/m;->c:Lcom/milkmangames/extensions/android/iab/i;

    sget-object v0, Lcom/milkmangames/extensions/android/iab/i;->h:Ljava/lang/String;

    iget-object v1, p0, Lcom/milkmangames/extensions/android/iab/m;->b:Ljava/lang/String;

    invoke-virtual {p1, v0, p2, v1}, Lcom/milkmangames/extensions/android/iab/i;->a(Ljava/lang/String;Lc/m/x/a/iab/p;Ljava/lang/String;)V

    return-void

    :cond_0
    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2}, Lorg/json/JSONObject;-><init>()V

    invoke-static {p1}, Lcom/milkmangames/extensions/android/iab/n;->a(Lc/m/x/a/iab/r;)Lorg/json/JSONObject;

    move-result-object p1

    iget v0, p0, Lcom/milkmangames/extensions/android/iab/m;->a:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "requestId"

    invoke-static {p2, v1, v0}, Lcom/milkmangames/extensions/android/iab/n;->a(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v0, "sku"

    iget-object v1, p0, Lcom/milkmangames/extensions/android/iab/m;->b:Ljava/lang/String;

    invoke-static {p2, v0, v1}, Lcom/milkmangames/extensions/android/iab/n;->a(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v0, "purchase"

    invoke-static {p2, v0, p1}, Lcom/milkmangames/extensions/android/iab/n;->a(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/milkmangames/extensions/android/iab/m;->c:Lcom/milkmangames/extensions/android/iab/i;

    sget-object v0, Lcom/milkmangames/extensions/android/iab/i;->g:Ljava/lang/String;

    invoke-virtual {p2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, v0, p2}, Lcom/milkmangames/extensions/android/iab/i;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
