.class Lcom/chartboost/sdk/impl/ba$e$a;
.super Lcom/chartboost/sdk/impl/l;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chartboost/sdk/impl/ba$e;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/chartboost/sdk/impl/l<",
        "Lcom/chartboost/sdk/impl/ba$d;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic a:Lcom/chartboost/sdk/impl/ba$e;

.field private b:Lcom/chartboost/sdk/impl/az;


# direct methods
.method public constructor <init>(Lcom/chartboost/sdk/impl/ba$e;ILjava/lang/String;Lcom/chartboost/sdk/impl/az;)V
    .locals 0

    iput-object p1, p0, Lcom/chartboost/sdk/impl/ba$e$a;->a:Lcom/chartboost/sdk/impl/ba$e;

    const/4 p1, 0x0

    invoke-direct {p0, p2, p3, p1}, Lcom/chartboost/sdk/impl/l;-><init>(ILjava/lang/String;Lcom/chartboost/sdk/impl/n$a;)V

    iput-object p4, p0, Lcom/chartboost/sdk/impl/ba$e$a;->b:Lcom/chartboost/sdk/impl/az;

    return-void
.end method


# virtual methods
.method protected a(Lcom/chartboost/sdk/impl/i;)Lcom/chartboost/sdk/impl/n;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chartboost/sdk/impl/i;",
            ")",
            "Lcom/chartboost/sdk/impl/n<",
            "Lcom/chartboost/sdk/impl/ba$d;",
            ">;"
        }
    .end annotation

    const-string v0, "Json response failed validation: "

    iget v1, p1, Lcom/chartboost/sdk/impl/i;->a:I

    const/16 v2, 0x12c

    const-string v3, "CBRequestManager"

    const/4 v4, 0x0

    const-string v5, "Request "

    if-le v1, v2, :cond_0

    const/16 v2, 0xc8

    if-ge v1, v2, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/chartboost/sdk/impl/ba$e$a;->b:Lcom/chartboost/sdk/impl/az;

    invoke-virtual {v2}, Lcom/chartboost/sdk/impl/az;->g()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " failed. Response code: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lcom/chartboost/sdk/Libraries/CBLogging;->d(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/chartboost/sdk/Model/CBError;

    sget-object v2, Lcom/chartboost/sdk/Model/CBError$a;->e:Lcom/chartboost/sdk/Model/CBError$a;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "Request failed. Response code: "

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " is not valid "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v2, v1}, Lcom/chartboost/sdk/Model/CBError;-><init>(Lcom/chartboost/sdk/Model/CBError$a;Ljava/lang/String;)V

    :goto_0
    move-object v2, v4

    goto/16 :goto_3

    :cond_0
    :try_start_0
    iget-object v2, p1, Lcom/chartboost/sdk/impl/i;->b:[B

    if-eqz v2, :cond_1

    new-instance v6, Ljava/lang/String;

    invoke-direct {v6, v2}, Ljava/lang/String;-><init>([B)V

    goto :goto_1

    :cond_1
    move-object v6, v4

    :goto_1
    if-eqz v6, :cond_4

    new-instance v2, Lorg/json/JSONTokener;

    invoke-direct {v2, v6}, Lorg/json/JSONTokener;-><init>(Ljava/lang/String;)V

    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7, v2}, Lorg/json/JSONObject;-><init>(Lorg/json/JSONTokener;)V

    invoke-static {v7}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/Object;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    :try_start_1
    iget-object v7, p0, Lcom/chartboost/sdk/impl/ba$e$a;->b:Lcom/chartboost/sdk/impl/az;

    invoke-virtual {v7}, Lcom/chartboost/sdk/impl/az;->l()Lcom/chartboost/sdk/Libraries/g$a;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, p0, Lcom/chartboost/sdk/impl/ba$e$a;->b:Lcom/chartboost/sdk/impl/az;

    invoke-virtual {v5}, Lcom/chartboost/sdk/impl/az;->g()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " succeeded. Response code: "

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", body: "

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Lcom/chartboost/sdk/Libraries/CBLogging;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "status"

    invoke-virtual {v2, v1}, Lcom/chartboost/sdk/Libraries/e$a;->f(Ljava/lang/String;)I

    move-result v1

    const/16 v5, 0x194

    if-ne v1, v5, :cond_2

    new-instance v0, Lcom/chartboost/sdk/Model/CBError;

    sget-object v1, Lcom/chartboost/sdk/Model/CBError$a;->g:Lcom/chartboost/sdk/Model/CBError$a;

    const-string v3, "404 error from server"

    invoke-direct {v0, v1, v3}, Lcom/chartboost/sdk/Model/CBError;-><init>(Lcom/chartboost/sdk/Model/CBError$a;Ljava/lang/String;)V

    goto :goto_3

    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v7, :cond_3

    invoke-virtual {v7, v2, v1}, Lcom/chartboost/sdk/Libraries/g$a;->a(Ljava/lang/Object;Ljava/lang/StringBuilder;)Z

    move-result v5

    if-nez v5, :cond_3

    new-instance v5, Lcom/chartboost/sdk/Model/CBError;

    sget-object v6, Lcom/chartboost/sdk/Model/CBError$a;->d:Lcom/chartboost/sdk/Model/CBError$a;

    const-string v7, "Json response failed validation"

    invoke-direct {v5, v6, v7}, Lcom/chartboost/sdk/Model/CBError;-><init>(Lcom/chartboost/sdk/Model/CBError$a;Ljava/lang/String;)V

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lcom/chartboost/sdk/Libraries/CBLogging;->b(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    move-object v0, v5

    goto :goto_3

    :cond_3
    move-object v0, v4

    goto :goto_3

    :catch_0
    move-exception v0

    goto :goto_2

    :cond_4
    :try_start_2
    new-instance v0, Lcom/chartboost/sdk/Model/CBError;

    sget-object v1, Lcom/chartboost/sdk/Model/CBError$a;->c:Lcom/chartboost/sdk/Model/CBError$a;

    const-string v2, "Response is not a valid json object"

    invoke-direct {v0, v1, v2}, Lcom/chartboost/sdk/Model/CBError;-><init>(Lcom/chartboost/sdk/Model/CBError$a;Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    goto/16 :goto_0

    :catch_1
    move-exception v0

    move-object v2, v4

    :goto_2
    new-instance v1, Lcom/chartboost/sdk/Model/CBError;

    sget-object v3, Lcom/chartboost/sdk/Model/CBError$a;->a:Lcom/chartboost/sdk/Model/CBError$a;

    invoke-virtual {v0}, Ljava/lang/Exception;->getLocalizedMessage()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v3, v0}, Lcom/chartboost/sdk/Model/CBError;-><init>(Lcom/chartboost/sdk/Model/CBError$a;Ljava/lang/String;)V

    move-object v0, v1

    :goto_3
    if-eqz v2, :cond_5

    if-nez v0, :cond_5

    new-instance v0, Lcom/chartboost/sdk/impl/ba$d;

    invoke-static {v2}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/Object;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Lcom/chartboost/sdk/impl/ba$d;-><init>(Lcom/chartboost/sdk/Libraries/e$a;Lcom/chartboost/sdk/impl/i;)V

    invoke-static {v0, v4}, Lcom/chartboost/sdk/impl/n;->a(Ljava/lang/Object;Lcom/chartboost/sdk/impl/b$a;)Lcom/chartboost/sdk/impl/n;

    move-result-object p1

    goto :goto_4

    :cond_5
    new-instance p1, Lcom/chartboost/sdk/impl/ba$c;

    invoke-direct {p1, v0}, Lcom/chartboost/sdk/impl/ba$c;-><init>(Lcom/chartboost/sdk/Model/CBError;)V

    invoke-static {p1}, Lcom/chartboost/sdk/impl/n;->a(Lcom/chartboost/sdk/impl/s;)Lcom/chartboost/sdk/impl/n;

    move-result-object p1

    :goto_4
    return-object p1
.end method

.method protected a(Lcom/chartboost/sdk/impl/ba$d;)V
    .locals 4

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ba$e$a;->a:Lcom/chartboost/sdk/impl/ba$e;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/ba$e;->a(Lcom/chartboost/sdk/impl/ba$e;)Lcom/chartboost/sdk/impl/az;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/az;->r()Lcom/chartboost/sdk/impl/az$c;

    move-result-object v0

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ba$e$a;->a:Lcom/chartboost/sdk/impl/ba$e;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/ba$e;->a(Lcom/chartboost/sdk/impl/ba$e;)Lcom/chartboost/sdk/impl/az;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/az;->r()Lcom/chartboost/sdk/impl/az$c;

    move-result-object v0

    invoke-static {p1}, Lcom/chartboost/sdk/impl/ba$d;->a(Lcom/chartboost/sdk/impl/ba$d;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v1

    iget-object v2, p0, Lcom/chartboost/sdk/impl/ba$e$a;->a:Lcom/chartboost/sdk/impl/ba$e;

    invoke-static {v2}, Lcom/chartboost/sdk/impl/ba$e;->a(Lcom/chartboost/sdk/impl/ba$e;)Lcom/chartboost/sdk/impl/az;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Lcom/chartboost/sdk/impl/az$c;->a(Lcom/chartboost/sdk/Libraries/e$a;Lcom/chartboost/sdk/impl/az;)V

    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ba$e$a;->a:Lcom/chartboost/sdk/impl/ba$e;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/ba$e;->a(Lcom/chartboost/sdk/impl/ba$e;)Lcom/chartboost/sdk/impl/az;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/az;->h()Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ba$e$a;->a:Lcom/chartboost/sdk/impl/ba$e;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/ba$e;->a:Lcom/chartboost/sdk/impl/ba;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/ba;->b(Lcom/chartboost/sdk/impl/ba;)Lcom/chartboost/sdk/Libraries/h;

    move-result-object v0

    invoke-static {}, Lcom/chartboost/sdk/impl/ba;->k()Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v1

    iget-object v2, p0, Lcom/chartboost/sdk/impl/ba$e$a;->a:Lcom/chartboost/sdk/impl/ba$e;

    invoke-static {v2}, Lcom/chartboost/sdk/impl/ba$e;->a(Lcom/chartboost/sdk/impl/ba$e;)Lcom/chartboost/sdk/impl/az;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/File;

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/Libraries/h;->c(Ljava/io/File;)V

    invoke-static {}, Lcom/chartboost/sdk/impl/ba;->k()Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v0

    iget-object v1, p0, Lcom/chartboost/sdk/impl/ba$e$a;->a:Lcom/chartboost/sdk/impl/ba$e;

    invoke-static {v1}, Lcom/chartboost/sdk/impl/ba$e;->a(Lcom/chartboost/sdk/impl/ba$e;)Lcom/chartboost/sdk/impl/az;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ba$e$a;->a:Lcom/chartboost/sdk/impl/ba$e;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/ba$e;->a:Lcom/chartboost/sdk/impl/ba;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/ba;->c(Lcom/chartboost/sdk/impl/ba;)Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v0

    iget-object v1, p0, Lcom/chartboost/sdk/impl/ba$e$a;->a:Lcom/chartboost/sdk/impl/ba$e;

    invoke-static {v1}, Lcom/chartboost/sdk/impl/ba$e;->a(Lcom/chartboost/sdk/impl/ba$e;)Lcom/chartboost/sdk/impl/az;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chartboost/sdk/impl/az;->g()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chartboost/sdk/impl/ba$b;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/ba$b;->b()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/ba$b;->c()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-static {v0}, Lcom/chartboost/sdk/impl/ba$b;->a(Lcom/chartboost/sdk/impl/ba$b;)Lcom/chartboost/sdk/impl/az;

    move-result-object v2

    iget-object v3, p0, Lcom/chartboost/sdk/impl/ba$e$a;->a:Lcom/chartboost/sdk/impl/ba$e;

    invoke-static {v3}, Lcom/chartboost/sdk/impl/ba$e;->a(Lcom/chartboost/sdk/impl/ba$e;)Lcom/chartboost/sdk/impl/az;

    move-result-object v3

    if-ne v2, v3, :cond_1

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/ba$b;->d()V

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/ba$b;->b(Lcom/chartboost/sdk/impl/az;)V

    :cond_1
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ba$e$a;->a:Lcom/chartboost/sdk/impl/ba$e;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/ba$e;->a(Lcom/chartboost/sdk/impl/ba$e;)Lcom/chartboost/sdk/impl/az;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lcom/chartboost/sdk/impl/az;->d(Z)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ba$e$a;->a:Lcom/chartboost/sdk/impl/ba$e;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/ba$e;->a:Lcom/chartboost/sdk/impl/ba;

    iget-object v2, p0, Lcom/chartboost/sdk/impl/ba$e$a;->a:Lcom/chartboost/sdk/impl/ba$e;

    invoke-static {v2}, Lcom/chartboost/sdk/impl/ba$e;->a(Lcom/chartboost/sdk/impl/ba$e;)Lcom/chartboost/sdk/impl/az;

    move-result-object v2

    invoke-static {p1}, Lcom/chartboost/sdk/impl/ba$d;->b(Lcom/chartboost/sdk/impl/ba$d;)Lcom/chartboost/sdk/impl/i;

    move-result-object p1

    const/4 v3, 0x1

    invoke-static {v0, v2, p1, v1, v3}, Lcom/chartboost/sdk/impl/ba;->a(Lcom/chartboost/sdk/impl/ba;Lcom/chartboost/sdk/impl/az;Lcom/chartboost/sdk/impl/i;Lcom/chartboost/sdk/Model/CBError;Z)V

    return-void

    :cond_2
    invoke-static {}, Lcom/chartboost/sdk/Tracking/a;->a()Lcom/chartboost/sdk/Tracking/a;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chartboost/sdk/Tracking/a;->l()Lcom/chartboost/sdk/Libraries/h;

    move-result-object p1

    invoke-static {}, Lcom/chartboost/sdk/impl/ba;->l()Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v0

    iget-object v1, p0, Lcom/chartboost/sdk/impl/ba$e$a;->a:Lcom/chartboost/sdk/impl/ba$e;

    invoke-static {v1}, Lcom/chartboost/sdk/impl/ba$e;->a(Lcom/chartboost/sdk/impl/ba$e;)Lcom/chartboost/sdk/impl/az;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/File;

    invoke-virtual {p1, v0}, Lcom/chartboost/sdk/Libraries/h;->c(Ljava/io/File;)V

    invoke-static {}, Lcom/chartboost/sdk/Tracking/a;->a()Lcom/chartboost/sdk/Tracking/a;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chartboost/sdk/Tracking/a;->p()V

    const-string p1, "CBRequestManager"

    const-string v0, "### Removing track events sent to server..."

    invoke-static {p1, v0}, Lcom/chartboost/sdk/Libraries/CBLogging;->a(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {}, Lcom/chartboost/sdk/impl/ba;->l()Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object p1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ba$e$a;->a:Lcom/chartboost/sdk/impl/ba$e;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/ba$e;->a(Lcom/chartboost/sdk/impl/ba$e;)Lcom/chartboost/sdk/impl/az;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public b(Lcom/chartboost/sdk/impl/s;)V
    .locals 5

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ba$e$a;->a:Lcom/chartboost/sdk/impl/ba$e;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/ba$e;->a(Lcom/chartboost/sdk/impl/ba$e;)Lcom/chartboost/sdk/impl/az;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/chartboost/sdk/b;->l()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ba$e$a;->a:Lcom/chartboost/sdk/impl/ba$e;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/ba$e;->a(Lcom/chartboost/sdk/impl/ba$e;)Lcom/chartboost/sdk/impl/az;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/az;->h()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Lcom/chartboost/sdk/impl/ba;->k()Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v0

    iget-object v1, p0, Lcom/chartboost/sdk/impl/ba$e$a;->a:Lcom/chartboost/sdk/impl/ba$e;

    invoke-static {v1}, Lcom/chartboost/sdk/impl/ba$e;->a(Lcom/chartboost/sdk/impl/ba$e;)Lcom/chartboost/sdk/impl/az;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ba$e$a;->a:Lcom/chartboost/sdk/impl/ba$e;

    iget-object v0, v0, Lcom/chartboost/sdk/impl/ba$e;->a:Lcom/chartboost/sdk/impl/ba;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/ba;->b(Lcom/chartboost/sdk/impl/ba;)Lcom/chartboost/sdk/Libraries/h;

    move-result-object v0

    invoke-static {}, Lcom/chartboost/sdk/impl/ba;->k()Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v1

    iget-object v2, p0, Lcom/chartboost/sdk/impl/ba$e$a;->a:Lcom/chartboost/sdk/impl/ba$e;

    invoke-static {v2}, Lcom/chartboost/sdk/impl/ba$e;->a(Lcom/chartboost/sdk/impl/ba$e;)Lcom/chartboost/sdk/impl/az;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/File;

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/Libraries/h;->c(Ljava/io/File;)V

    invoke-static {}, Lcom/chartboost/sdk/impl/ba;->k()Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v0

    :goto_0
    iget-object v1, p0, Lcom/chartboost/sdk/impl/ba$e$a;->a:Lcom/chartboost/sdk/impl/ba$e;

    invoke-static {v1}, Lcom/chartboost/sdk/impl/ba$e;->a(Lcom/chartboost/sdk/impl/ba$e;)Lcom/chartboost/sdk/impl/az;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_0
    invoke-static {}, Lcom/chartboost/sdk/impl/ba;->l()Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {}, Lcom/chartboost/sdk/impl/ba;->l()Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v0

    iget-object v1, p0, Lcom/chartboost/sdk/impl/ba$e$a;->a:Lcom/chartboost/sdk/impl/ba$e;

    invoke-static {v1}, Lcom/chartboost/sdk/impl/ba$e;->a(Lcom/chartboost/sdk/impl/ba$e;)Lcom/chartboost/sdk/impl/az;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/chartboost/sdk/Tracking/a;->a()Lcom/chartboost/sdk/Tracking/a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/Tracking/a;->l()Lcom/chartboost/sdk/Libraries/h;

    move-result-object v0

    invoke-static {}, Lcom/chartboost/sdk/impl/ba;->l()Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v1

    iget-object v2, p0, Lcom/chartboost/sdk/impl/ba$e$a;->a:Lcom/chartboost/sdk/impl/ba$e;

    invoke-static {v2}, Lcom/chartboost/sdk/impl/ba$e;->a(Lcom/chartboost/sdk/impl/ba$e;)Lcom/chartboost/sdk/impl/az;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/File;

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/Libraries/h;->c(Ljava/io/File;)V

    invoke-static {}, Lcom/chartboost/sdk/impl/ba;->l()Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v0

    goto :goto_0

    :cond_1
    :goto_1
    if-nez p1, :cond_2

    goto/16 :goto_4

    :cond_2
    instance-of v0, p1, Lcom/chartboost/sdk/impl/ba$c;

    if-eqz v0, :cond_3

    move-object v0, p1

    check-cast v0, Lcom/chartboost/sdk/impl/ba$c;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/ba$c;->a(Lcom/chartboost/sdk/impl/ba$c;)Lcom/chartboost/sdk/Model/CBError;

    move-result-object v0

    goto :goto_2

    :cond_3
    new-instance v0, Lcom/chartboost/sdk/Model/CBError;

    sget-object v1, Lcom/chartboost/sdk/Model/CBError$a;->e:Lcom/chartboost/sdk/Model/CBError$a;

    invoke-virtual {p1}, Lcom/chartboost/sdk/impl/s;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/chartboost/sdk/Model/CBError;-><init>(Lcom/chartboost/sdk/Model/CBError$a;Ljava/lang/String;)V

    :goto_2
    sget-object v1, Lcom/chartboost/sdk/Libraries/e$a;->a:Lcom/chartboost/sdk/Libraries/e$a;

    if-eqz p1, :cond_4

    :try_start_0
    iget-object v2, p1, Lcom/chartboost/sdk/impl/s;->a:Lcom/chartboost/sdk/impl/i;

    if-eqz v2, :cond_4

    iget-object v2, p1, Lcom/chartboost/sdk/impl/s;->a:Lcom/chartboost/sdk/impl/i;

    iget-object v2, v2, Lcom/chartboost/sdk/impl/i;->b:[B

    if-eqz v2, :cond_4

    iget-object v2, p1, Lcom/chartboost/sdk/impl/s;->a:Lcom/chartboost/sdk/impl/i;

    iget-object v2, v2, Lcom/chartboost/sdk/impl/i;->b:[B

    array-length v2, v2

    if-lez v2, :cond_4

    new-instance v2, Ljava/lang/String;

    iget-object v3, p1, Lcom/chartboost/sdk/impl/s;->a:Lcom/chartboost/sdk/impl/i;

    iget-object v3, v3, Lcom/chartboost/sdk/impl/i;->b:[B

    invoke-direct {v2, v3}, Ljava/lang/String;-><init>([B)V

    invoke-static {v2}, Lcom/chartboost/sdk/Libraries/e$a;->j(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    :catch_0
    move-exception v2

    const-string v3, "CBRequestManager"

    const-string v4, "unable to read error json"

    invoke-static {v3, v4, v2}, Lcom/chartboost/sdk/Libraries/CBLogging;->d(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_4
    :goto_3
    iget-object v2, p1, Lcom/chartboost/sdk/impl/s;->a:Lcom/chartboost/sdk/impl/i;

    if-eqz v2, :cond_5

    iget-object v2, p1, Lcom/chartboost/sdk/impl/s;->a:Lcom/chartboost/sdk/impl/i;

    iget v2, v2, Lcom/chartboost/sdk/impl/i;->a:I

    const/16 v3, 0xc8

    if-ne v2, v3, :cond_5

    new-instance v0, Lcom/chartboost/sdk/impl/ba$d;

    iget-object p1, p1, Lcom/chartboost/sdk/impl/s;->a:Lcom/chartboost/sdk/impl/i;

    invoke-direct {v0, v1, p1}, Lcom/chartboost/sdk/impl/ba$d;-><init>(Lcom/chartboost/sdk/Libraries/e$a;Lcom/chartboost/sdk/impl/i;)V

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/impl/ba$e$a;->a(Lcom/chartboost/sdk/impl/ba$d;)V

    goto :goto_4

    :cond_5
    iget-object v2, p0, Lcom/chartboost/sdk/impl/ba$e$a;->a:Lcom/chartboost/sdk/impl/ba$e;

    invoke-static {v2}, Lcom/chartboost/sdk/impl/ba$e;->a(Lcom/chartboost/sdk/impl/ba$e;)Lcom/chartboost/sdk/impl/az;

    move-result-object v2

    invoke-virtual {v2}, Lcom/chartboost/sdk/impl/az;->r()Lcom/chartboost/sdk/impl/az$c;

    move-result-object v2

    if-eqz v2, :cond_6

    iget-object v2, p0, Lcom/chartboost/sdk/impl/ba$e$a;->a:Lcom/chartboost/sdk/impl/ba$e;

    invoke-static {v2}, Lcom/chartboost/sdk/impl/ba$e;->a(Lcom/chartboost/sdk/impl/ba$e;)Lcom/chartboost/sdk/impl/az;

    move-result-object v2

    invoke-virtual {v2}, Lcom/chartboost/sdk/impl/az;->r()Lcom/chartboost/sdk/impl/az$c;

    move-result-object v2

    iget-object v3, p0, Lcom/chartboost/sdk/impl/ba$e$a;->a:Lcom/chartboost/sdk/impl/ba$e;

    invoke-static {v3}, Lcom/chartboost/sdk/impl/ba$e;->a(Lcom/chartboost/sdk/impl/ba$e;)Lcom/chartboost/sdk/impl/az;

    move-result-object v3

    invoke-interface {v2, v1, v3, v0}, Lcom/chartboost/sdk/impl/az$c;->a(Lcom/chartboost/sdk/Libraries/e$a;Lcom/chartboost/sdk/impl/az;Lcom/chartboost/sdk/Model/CBError;)V

    :cond_6
    iget-object v1, p0, Lcom/chartboost/sdk/impl/ba$e$a;->a:Lcom/chartboost/sdk/impl/ba$e;

    invoke-static {v1}, Lcom/chartboost/sdk/impl/ba$e;->a(Lcom/chartboost/sdk/impl/ba$e;)Lcom/chartboost/sdk/impl/az;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chartboost/sdk/impl/az;->h()Z

    move-result v1

    if-nez v1, :cond_7

    iget-object v1, p0, Lcom/chartboost/sdk/impl/ba$e$a;->a:Lcom/chartboost/sdk/impl/ba$e;

    invoke-static {v1}, Lcom/chartboost/sdk/impl/ba$e;->a(Lcom/chartboost/sdk/impl/ba$e;)Lcom/chartboost/sdk/impl/az;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/chartboost/sdk/impl/az;->d(Z)V

    iget-object v1, p0, Lcom/chartboost/sdk/impl/ba$e$a;->a:Lcom/chartboost/sdk/impl/ba$e;

    iget-object v1, v1, Lcom/chartboost/sdk/impl/ba$e;->a:Lcom/chartboost/sdk/impl/ba;

    iget-object v3, p0, Lcom/chartboost/sdk/impl/ba$e$a;->a:Lcom/chartboost/sdk/impl/ba$e;

    invoke-static {v3}, Lcom/chartboost/sdk/impl/ba$e;->a(Lcom/chartboost/sdk/impl/ba$e;)Lcom/chartboost/sdk/impl/az;

    move-result-object v3

    iget-object p1, p1, Lcom/chartboost/sdk/impl/s;->a:Lcom/chartboost/sdk/impl/i;

    invoke-static {v1, v3, p1, v0, v2}, Lcom/chartboost/sdk/impl/ba;->a(Lcom/chartboost/sdk/impl/ba;Lcom/chartboost/sdk/impl/az;Lcom/chartboost/sdk/impl/i;Lcom/chartboost/sdk/Model/CBError;Z)V

    goto :goto_4

    :cond_7
    invoke-static {}, Lcom/chartboost/sdk/impl/ba;->l()Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object p1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ba$e$a;->a:Lcom/chartboost/sdk/impl/ba$e;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/ba$e;->a(Lcom/chartboost/sdk/impl/ba$e;)Lcom/chartboost/sdk/impl/az;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_4
    return-void
.end method

.method protected synthetic b(Ljava/lang/Object;)V
    .locals 0

    check-cast p1, Lcom/chartboost/sdk/impl/ba$d;

    invoke-virtual {p0, p1}, Lcom/chartboost/sdk/impl/ba$e$a;->a(Lcom/chartboost/sdk/impl/ba$d;)V

    return-void
.end method

.method public i()Ljava/util/Map;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/chartboost/sdk/impl/a;
        }
    .end annotation

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iget-object v1, p0, Lcom/chartboost/sdk/impl/ba$e$a;->b:Lcom/chartboost/sdk/impl/az;

    invoke-virtual {v1}, Lcom/chartboost/sdk/impl/az;->j()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_0

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    :cond_0
    const/4 v2, 0x0

    :goto_1
    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public p()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ba$e$a;->b:Lcom/chartboost/sdk/impl/az;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/az;->b()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    const-string v0, "application/json; charset=utf-8"

    :cond_0
    return-object v0
.end method

.method public q()[B
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ba$e$a;->b:Lcom/chartboost/sdk/impl/az;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/az;->i()Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v0

    if-nez v0, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ba$e$a;->b:Lcom/chartboost/sdk/impl/az;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/az;->i()Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/e$a;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_0
    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    return-object v0
.end method

.method public s()Lcom/chartboost/sdk/impl/l$a;
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ba$e$a;->b:Lcom/chartboost/sdk/impl/az;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/az;->n()Lcom/chartboost/sdk/impl/l$a;

    move-result-object v0

    return-object v0
.end method
