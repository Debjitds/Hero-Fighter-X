.class Lcom/chartboost/sdk/impl/da$b;
.super Lcom/chartboost/sdk/impl/da$a;

# interfaces
.implements Ljava/util/Set;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chartboost/sdk/impl/da;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/chartboost/sdk/impl/da$a<",
        "Ljava/util/Map$Entry<",
        "TK;TV;>;>;",
        "Ljava/util/Set<",
        "Ljava/util/Map$Entry<",
        "TK;TV;>;>;"
    }
.end annotation


# instance fields
.field final synthetic a:Lcom/chartboost/sdk/impl/da;


# direct methods
.method private constructor <init>(Lcom/chartboost/sdk/impl/da;)V
    .locals 0

    iput-object p1, p0, Lcom/chartboost/sdk/impl/da$b;->a:Lcom/chartboost/sdk/impl/da;

    invoke-direct {p0}, Lcom/chartboost/sdk/impl/da$a;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/chartboost/sdk/impl/da;Lcom/chartboost/sdk/impl/da$1;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/chartboost/sdk/impl/da$b;-><init>(Lcom/chartboost/sdk/impl/da;)V

    return-void
.end method


# virtual methods
.method a()Ljava/util/Collection;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Ljava/util/Map$Entry<",
            "TK;TV;>;>;"
        }
    .end annotation

    iget-object v0, p0, Lcom/chartboost/sdk/impl/da$b;->a:Lcom/chartboost/sdk/impl/da;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/da;->a(Lcom/chartboost/sdk/impl/da;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public clear()V
    .locals 2

    iget-object v0, p0, Lcom/chartboost/sdk/impl/da$b;->a:Lcom/chartboost/sdk/impl/da;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/da;->b(Lcom/chartboost/sdk/impl/da;)Ljava/util/concurrent/locks/Lock;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    :try_start_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/da$b;->a:Lcom/chartboost/sdk/impl/da;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/da;->a()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->clear()V

    iget-object v1, p0, Lcom/chartboost/sdk/impl/da$b;->a:Lcom/chartboost/sdk/impl/da;

    invoke-virtual {v1, v0}, Lcom/chartboost/sdk/impl/da;->b(Ljava/util/Map;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, p0, Lcom/chartboost/sdk/impl/da$b;->a:Lcom/chartboost/sdk/impl/da;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/da;->b(Lcom/chartboost/sdk/impl/da;)Ljava/util/concurrent/locks/Lock;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-void

    :catchall_0
    move-exception v0

    iget-object v1, p0, Lcom/chartboost/sdk/impl/da$b;->a:Lcom/chartboost/sdk/impl/da;

    invoke-static {v1}, Lcom/chartboost/sdk/impl/da;->b(Lcom/chartboost/sdk/impl/da;)Ljava/util/concurrent/locks/Lock;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    throw v0
.end method

.method public remove(Ljava/lang/Object;)Z
    .locals 2

    iget-object v0, p0, Lcom/chartboost/sdk/impl/da$b;->a:Lcom/chartboost/sdk/impl/da;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/da;->b(Lcom/chartboost/sdk/impl/da;)Ljava/util/concurrent/locks/Lock;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    :try_start_0
    invoke-virtual {p0, p1}, Lcom/chartboost/sdk/impl/da$b;->contains(Ljava/lang/Object;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v0, :cond_0

    iget-object p1, p0, Lcom/chartboost/sdk/impl/da$b;->a:Lcom/chartboost/sdk/impl/da;

    invoke-static {p1}, Lcom/chartboost/sdk/impl/da;->b(Lcom/chartboost/sdk/impl/da;)Ljava/util/concurrent/locks/Lock;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    const/4 p1, 0x0

    return p1

    :cond_0
    :try_start_1
    iget-object v0, p0, Lcom/chartboost/sdk/impl/da$b;->a:Lcom/chartboost/sdk/impl/da;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/da;->a()Ljava/util/Map;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    move-result p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    iget-object v1, p0, Lcom/chartboost/sdk/impl/da$b;->a:Lcom/chartboost/sdk/impl/da;

    invoke-virtual {v1, v0}, Lcom/chartboost/sdk/impl/da;->b(Ljava/util/Map;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/da$b;->a:Lcom/chartboost/sdk/impl/da;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/da;->b(Lcom/chartboost/sdk/impl/da;)Ljava/util/concurrent/locks/Lock;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return p1

    :catchall_0
    move-exception p1

    :try_start_4
    iget-object v1, p0, Lcom/chartboost/sdk/impl/da$b;->a:Lcom/chartboost/sdk/impl/da;

    invoke-virtual {v1, v0}, Lcom/chartboost/sdk/impl/da;->b(Ljava/util/Map;)V

    throw p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    move-exception p1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/da$b;->a:Lcom/chartboost/sdk/impl/da;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/da;->b(Lcom/chartboost/sdk/impl/da;)Ljava/util/concurrent/locks/Lock;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    throw p1
.end method

.method public removeAll(Ljava/util/Collection;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "*>;)Z"
        }
    .end annotation

    iget-object v0, p0, Lcom/chartboost/sdk/impl/da$b;->a:Lcom/chartboost/sdk/impl/da;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/da;->b(Lcom/chartboost/sdk/impl/da;)Ljava/util/concurrent/locks/Lock;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    :try_start_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/da$b;->a:Lcom/chartboost/sdk/impl/da;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/da;->a()Ljava/util/Map;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1, p1}, Ljava/util/Set;->removeAll(Ljava/util/Collection;)Z

    move-result p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    iget-object v1, p0, Lcom/chartboost/sdk/impl/da$b;->a:Lcom/chartboost/sdk/impl/da;

    invoke-virtual {v1, v0}, Lcom/chartboost/sdk/impl/da;->b(Ljava/util/Map;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/da$b;->a:Lcom/chartboost/sdk/impl/da;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/da;->b(Lcom/chartboost/sdk/impl/da;)Ljava/util/concurrent/locks/Lock;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return p1

    :catchall_0
    move-exception p1

    :try_start_3
    iget-object v1, p0, Lcom/chartboost/sdk/impl/da$b;->a:Lcom/chartboost/sdk/impl/da;

    invoke-virtual {v1, v0}, Lcom/chartboost/sdk/impl/da;->b(Ljava/util/Map;)V

    throw p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception p1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/da$b;->a:Lcom/chartboost/sdk/impl/da;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/da;->b(Lcom/chartboost/sdk/impl/da;)Ljava/util/concurrent/locks/Lock;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    throw p1
.end method

.method public retainAll(Ljava/util/Collection;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "*>;)Z"
        }
    .end annotation

    iget-object v0, p0, Lcom/chartboost/sdk/impl/da$b;->a:Lcom/chartboost/sdk/impl/da;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/da;->b(Lcom/chartboost/sdk/impl/da;)Ljava/util/concurrent/locks/Lock;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    :try_start_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/da$b;->a:Lcom/chartboost/sdk/impl/da;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/da;->a()Ljava/util/Map;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1, p1}, Ljava/util/Set;->retainAll(Ljava/util/Collection;)Z

    move-result p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    iget-object v1, p0, Lcom/chartboost/sdk/impl/da$b;->a:Lcom/chartboost/sdk/impl/da;

    invoke-virtual {v1, v0}, Lcom/chartboost/sdk/impl/da;->b(Ljava/util/Map;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/da$b;->a:Lcom/chartboost/sdk/impl/da;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/da;->b(Lcom/chartboost/sdk/impl/da;)Ljava/util/concurrent/locks/Lock;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return p1

    :catchall_0
    move-exception p1

    :try_start_3
    iget-object v1, p0, Lcom/chartboost/sdk/impl/da$b;->a:Lcom/chartboost/sdk/impl/da;

    invoke-virtual {v1, v0}, Lcom/chartboost/sdk/impl/da;->b(Ljava/util/Map;)V

    throw p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception p1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/da$b;->a:Lcom/chartboost/sdk/impl/da;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/da;->b(Lcom/chartboost/sdk/impl/da;)Ljava/util/concurrent/locks/Lock;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    throw p1
.end method
