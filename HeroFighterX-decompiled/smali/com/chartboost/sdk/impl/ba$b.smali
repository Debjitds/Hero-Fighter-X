.class Lcom/chartboost/sdk/impl/ba$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chartboost/sdk/impl/ba;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "b"
.end annotation


# instance fields
.field final synthetic a:Lcom/chartboost/sdk/impl/ba;

.field private b:Ljava/lang/String;

.field private c:I

.field private d:Ljava/lang/String;

.field private e:Lcom/chartboost/sdk/impl/ba$a;

.field private f:Z

.field private g:Lorg/json/JSONArray;

.field private h:Lcom/chartboost/sdk/impl/az;


# direct methods
.method public constructor <init>(Lcom/chartboost/sdk/impl/ba;)V
    .locals 2

    iput-object p1, p0, Lcom/chartboost/sdk/impl/ba$b;->a:Lcom/chartboost/sdk/impl/ba;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/chartboost/sdk/impl/ba$b;->b:Ljava/lang/String;

    const/16 v0, 0x32

    iput v0, p0, Lcom/chartboost/sdk/impl/ba$b;->c:I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/chartboost/sdk/impl/ba$b;->f:Z

    iput-object p1, p0, Lcom/chartboost/sdk/impl/ba$b;->g:Lorg/json/JSONArray;

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/chartboost/sdk/impl/ba$b;->d:Ljava/lang/String;

    sget-object p1, Lcom/chartboost/sdk/impl/ba$a;->a:Lcom/chartboost/sdk/impl/ba$a;

    iput-object p1, p0, Lcom/chartboost/sdk/impl/ba$b;->e:Lcom/chartboost/sdk/impl/ba$a;

    new-instance p1, Lorg/json/JSONArray;

    invoke-direct {p1}, Lorg/json/JSONArray;-><init>()V

    iput-object p1, p0, Lcom/chartboost/sdk/impl/ba$b;->g:Lorg/json/JSONArray;

    return-void
.end method

.method static synthetic a(Lcom/chartboost/sdk/impl/ba$b;)Lcom/chartboost/sdk/impl/az;
    .locals 0

    iget-object p0, p0, Lcom/chartboost/sdk/impl/ba$b;->h:Lcom/chartboost/sdk/impl/az;

    return-object p0
.end method


# virtual methods
.method public a(Lcom/chartboost/sdk/impl/az;)Lcom/chartboost/sdk/impl/az;
    .locals 3

    monitor-enter p0

    :try_start_0
    invoke-virtual {p1}, Lcom/chartboost/sdk/impl/az;->i()Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/e$a;->c()Z

    move-result v1

    if-eqz v1, :cond_5

    iget-object v1, p0, Lcom/chartboost/sdk/impl/ba$b;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/e$a;->b()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_1

    :cond_0
    iget-object v1, p0, Lcom/chartboost/sdk/impl/ba$b;->e:Lcom/chartboost/sdk/impl/ba$a;

    sget-object v2, Lcom/chartboost/sdk/impl/ba$a;->a:Lcom/chartboost/sdk/impl/ba$a;

    if-ne v1, v2, :cond_5

    iget-object v1, p0, Lcom/chartboost/sdk/impl/ba$b;->a:Lcom/chartboost/sdk/impl/ba;

    invoke-static {v1}, Lcom/chartboost/sdk/impl/ba;->d(Lcom/chartboost/sdk/impl/ba;)Lcom/chartboost/sdk/impl/ay;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chartboost/sdk/impl/ay;->c()Z

    move-result v1

    if-nez v1, :cond_4

    iget-object v1, p0, Lcom/chartboost/sdk/impl/ba$b;->h:Lcom/chartboost/sdk/impl/az;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Lcom/chartboost/sdk/impl/az;->q()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    iget-object v1, p0, Lcom/chartboost/sdk/impl/ba$b;->g:Lorg/json/JSONArray;

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v1

    iget v2, p0, Lcom/chartboost/sdk/impl/ba$b;->c:I

    if-ne v1, v2, :cond_2

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/chartboost/sdk/impl/ba$b;->d:Ljava/lang/String;

    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    iput-object v1, p0, Lcom/chartboost/sdk/impl/ba$b;->g:Lorg/json/JSONArray;

    :cond_2
    iget-object v1, p0, Lcom/chartboost/sdk/impl/ba$b;->g:Lorg/json/JSONArray;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/e$a;->e()Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v1, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ba$b;->h:Lcom/chartboost/sdk/impl/az;

    if-eqz v0, :cond_3

    invoke-static {}, Lcom/chartboost/sdk/impl/ba;->k()Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v0

    iget-object v1, p0, Lcom/chartboost/sdk/impl/ba$b;->h:Lcom/chartboost/sdk/impl/az;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ba$b;->b:Ljava/lang/String;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/ba$b;->g:Lorg/json/JSONArray;

    invoke-virtual {p1, v0, v1}, Lcom/chartboost/sdk/impl/az;->a(Ljava/lang/String;Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/chartboost/sdk/impl/ba$b;->h:Lcom/chartboost/sdk/impl/az;

    goto :goto_1

    :cond_4
    :goto_0
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/chartboost/sdk/impl/ba$b;->d:Ljava/lang/String;

    iget-object v1, p0, Lcom/chartboost/sdk/impl/ba$b;->b:Ljava/lang/String;

    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/e$a;->e()Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v2, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v0

    invoke-virtual {p1, v1, v0}, Lcom/chartboost/sdk/impl/az;->a(Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_5
    :goto_1
    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public a()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ba$b;->d:Ljava/lang/String;

    return-object v0
.end method

.method public a(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/chartboost/sdk/impl/ba$b;->b:Ljava/lang/String;

    return-void
.end method

.method public a(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/chartboost/sdk/impl/ba$b;->f:Z

    return-void
.end method

.method public b()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ba$b;->b:Ljava/lang/String;

    return-object v0
.end method

.method public b(Lcom/chartboost/sdk/impl/az;)V
    .locals 0

    iput-object p1, p0, Lcom/chartboost/sdk/impl/ba$b;->h:Lcom/chartboost/sdk/impl/az;

    return-void
.end method

.method public c()Z
    .locals 1

    iget-boolean v0, p0, Lcom/chartboost/sdk/impl/ba$b;->f:Z

    return v0
.end method

.method public d()V
    .locals 1

    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ba$b;->g:Lorg/json/JSONArray;

    return-void
.end method
