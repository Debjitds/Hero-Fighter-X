.class final Lcom/milkmangames/extensions/android/iab/l;
.super Ljava/lang/Object;

# interfaces
.implements Lc/m/x/a/iab/m;


# instance fields
.field final synthetic a:I

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Lcom/milkmangames/extensions/android/iab/i;


# direct methods
.method constructor <init>(Lcom/milkmangames/extensions/android/iab/i;ILjava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/milkmangames/extensions/android/iab/l;->c:Lcom/milkmangames/extensions/android/iab/i;

    iput p2, p0, Lcom/milkmangames/extensions/android/iab/l;->a:I

    iput-object p3, p0, Lcom/milkmangames/extensions/android/iab/l;->b:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Lc/m/x/a/iab/p;Lc/m/x/a/iab/r;)V
    .locals 2

    invoke-virtual {p1}, Lc/m/x/a/iab/p;->d()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object p2, Lcom/milkmangames/extensions/android/iab/i;->f:Ljava/lang/String;

    iget-object v0, p0, Lcom/milkmangames/extensions/android/iab/l;->c:Lcom/milkmangames/extensions/android/iab/i;

    iget-object v1, p0, Lcom/milkmangames/extensions/android/iab/l;->b:Ljava/lang/String;

    invoke-virtual {v0, p2, p1, v1}, Lcom/milkmangames/extensions/android/iab/i;->a(Ljava/lang/String;Lc/m/x/a/iab/p;Ljava/lang/String;)V

    return-void

    :cond_0
    sget-object p1, Lcom/milkmangames/extensions/android/iab/i;->j:Ljava/lang/String;

    const-string v0, "Purchase->Update"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p1, p0, Lcom/milkmangames/extensions/android/iab/l;->c:Lcom/milkmangames/extensions/android/iab/i;

    invoke-static {p1, p2}, Lcom/milkmangames/extensions/android/iab/i;->a(Lcom/milkmangames/extensions/android/iab/i;Lc/m/x/a/iab/r;)V

    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    invoke-static {p2}, Lcom/milkmangames/extensions/android/iab/n;->a(Lc/m/x/a/iab/r;)Lorg/json/JSONObject;

    move-result-object p2

    iget v0, p0, Lcom/milkmangames/extensions/android/iab/l;->a:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "requestId"

    invoke-static {p1, v1, v0}, Lcom/milkmangames/extensions/android/iab/n;->a(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v0, "purchase"

    invoke-static {p1, v0, p2}, Lcom/milkmangames/extensions/android/iab/n;->a(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-object p2, p0, Lcom/milkmangames/extensions/android/iab/l;->c:Lcom/milkmangames/extensions/android/iab/i;

    sget-object v0, Lcom/milkmangames/extensions/android/iab/i;->e:Ljava/lang/String;

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, v0, p1}, Lcom/milkmangames/extensions/android/iab/i;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
