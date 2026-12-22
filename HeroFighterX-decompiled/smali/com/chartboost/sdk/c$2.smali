.class Lcom/chartboost/sdk/c$2;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/chartboost/sdk/Model/a$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chartboost/sdk/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/chartboost/sdk/c;


# direct methods
.method constructor <init>(Lcom/chartboost/sdk/c;)V
    .locals 0

    iput-object p1, p0, Lcom/chartboost/sdk/c$2;->a:Lcom/chartboost/sdk/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/chartboost/sdk/Model/a;)V
    .locals 3

    iget-object v0, p0, Lcom/chartboost/sdk/c$2;->a:Lcom/chartboost/sdk/c;

    monitor-enter v0

    :try_start_0
    iget-boolean v1, p1, Lcom/chartboost/sdk/Model/a;->f:Z

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, p1, Lcom/chartboost/sdk/Model/a;->b:Lcom/chartboost/sdk/Model/a$b;

    sget-object v2, Lcom/chartboost/sdk/Model/a$b;->a:Lcom/chartboost/sdk/Model/a$b;

    if-ne v0, v2, :cond_1

    sget-object v0, Lcom/chartboost/sdk/Model/a$b;->b:Lcom/chartboost/sdk/Model/a$b;

    iput-object v0, p1, Lcom/chartboost/sdk/Model/a;->b:Lcom/chartboost/sdk/Model/a$b;

    invoke-virtual {p1}, Lcom/chartboost/sdk/Model/a;->u()Lcom/chartboost/sdk/d;

    move-result-object v0

    if-eqz v1, :cond_0

    invoke-virtual {v0, p1}, Lcom/chartboost/sdk/d;->a(Lcom/chartboost/sdk/Model/a;)V

    goto :goto_0

    :cond_0
    invoke-virtual {v0, p1}, Lcom/chartboost/sdk/d;->q(Lcom/chartboost/sdk/Model/a;)V

    :cond_1
    :goto_0
    if-eqz v1, :cond_2

    iget-object v0, p1, Lcom/chartboost/sdk/Model/a;->b:Lcom/chartboost/sdk/Model/a$b;

    sget-object v1, Lcom/chartboost/sdk/Model/a$b;->c:Lcom/chartboost/sdk/Model/a$b;

    if-ne v0, v1, :cond_3

    :cond_2
    invoke-virtual {p1}, Lcom/chartboost/sdk/Model/a;->u()Lcom/chartboost/sdk/d;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/chartboost/sdk/d;->g(Lcom/chartboost/sdk/Model/a;)V

    :cond_3
    invoke-virtual {p1}, Lcom/chartboost/sdk/Model/a;->u()Lcom/chartboost/sdk/d;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/chartboost/sdk/d;->o(Lcom/chartboost/sdk/Model/a;)V

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public a(Lcom/chartboost/sdk/Model/a;Lcom/chartboost/sdk/Model/CBError$CBImpressionError;)V
    .locals 1

    invoke-virtual {p1}, Lcom/chartboost/sdk/Model/a;->u()Lcom/chartboost/sdk/d;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/chartboost/sdk/d;->a(Lcom/chartboost/sdk/Model/a;Lcom/chartboost/sdk/Model/CBError$CBImpressionError;)V

    return-void
.end method

.method public a(Lcom/chartboost/sdk/Model/a;Ljava/lang/String;Lcom/chartboost/sdk/Libraries/e$a;)V
    .locals 6

    invoke-virtual {p1}, Lcom/chartboost/sdk/Model/a;->u()Lcom/chartboost/sdk/d;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/d;->b()Lcom/chartboost/sdk/d$a;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/chartboost/sdk/d$a;->a(Lcom/chartboost/sdk/Model/a;)V

    invoke-virtual {p1}, Lcom/chartboost/sdk/Model/a;->a()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p1, Lcom/chartboost/sdk/Model/a;->b:Lcom/chartboost/sdk/Model/a$b;

    sget-object v1, Lcom/chartboost/sdk/Model/a$b;->c:Lcom/chartboost/sdk/Model/a$b;

    if-ne v0, v1, :cond_0

    invoke-static {}, Lcom/chartboost/sdk/Chartboost;->h()Lcom/chartboost/sdk/e;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lcom/chartboost/sdk/e;->b(Lcom/chartboost/sdk/Model/a;)V

    :cond_0
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p1}, Lcom/chartboost/sdk/Model/a;->A()Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v0

    iget-object v1, p0, Lcom/chartboost/sdk/c$2;->a:Lcom/chartboost/sdk/c;

    invoke-virtual {v1}, Lcom/chartboost/sdk/c;->d()Lcom/chartboost/sdk/impl/az;

    move-result-object v1

    const-string v2, "ad_id"

    invoke-virtual {v1, v2, v0}, Lcom/chartboost/sdk/impl/az;->a(Ljava/lang/String;Lcom/chartboost/sdk/Libraries/e$a;)V

    const-string v2, "to"

    invoke-virtual {v1, v2, v0}, Lcom/chartboost/sdk/impl/az;->a(Ljava/lang/String;Lcom/chartboost/sdk/Libraries/e$a;)V

    const-string v2, "cgn"

    invoke-virtual {v1, v2, v0}, Lcom/chartboost/sdk/impl/az;->a(Ljava/lang/String;Lcom/chartboost/sdk/Libraries/e$a;)V

    const-string v3, "creative"

    invoke-virtual {v1, v3, v0}, Lcom/chartboost/sdk/impl/az;->a(Ljava/lang/String;Lcom/chartboost/sdk/Libraries/e$a;)V

    invoke-virtual {v1, v2, p3}, Lcom/chartboost/sdk/impl/az;->a(Ljava/lang/String;Lcom/chartboost/sdk/Libraries/e$a;)V

    invoke-virtual {v1, v3, p3}, Lcom/chartboost/sdk/impl/az;->a(Ljava/lang/String;Lcom/chartboost/sdk/Libraries/e$a;)V

    const-string v0, "type"

    invoke-virtual {v1, v0, p3}, Lcom/chartboost/sdk/impl/az;->a(Ljava/lang/String;Lcom/chartboost/sdk/Libraries/e$a;)V

    const-string v0, "more_type"

    invoke-virtual {v1, v0, p3}, Lcom/chartboost/sdk/impl/az;->a(Ljava/lang/String;Lcom/chartboost/sdk/Libraries/e$a;)V

    const-string p3, "location"

    iget-object v0, p1, Lcom/chartboost/sdk/Model/a;->d:Ljava/lang/String;

    invoke-virtual {v1, p3, v0}, Lcom/chartboost/sdk/impl/az;->a(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {p1}, Lcom/chartboost/sdk/Model/a;->e()Z

    move-result p3

    if-eqz p3, :cond_1

    invoke-virtual {p1}, Lcom/chartboost/sdk/Model/a;->f()Z

    move-result p3

    invoke-static {p3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p3

    const-string v0, "retarget_reinstall"

    invoke-virtual {v1, v0, p3}, Lcom/chartboost/sdk/impl/az;->a(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_1
    iput-object v1, p1, Lcom/chartboost/sdk/Model/a;->n:Lcom/chartboost/sdk/impl/az;

    iget-object p3, p0, Lcom/chartboost/sdk/c$2;->a:Lcom/chartboost/sdk/c;

    const/4 v0, 0x0

    invoke-virtual {p3, p1, p2, v0}, Lcom/chartboost/sdk/c;->b(Lcom/chartboost/sdk/Model/a;Ljava/lang/String;Lcom/chartboost/sdk/c$b;)V

    move-object v1, p1

    goto :goto_0

    :cond_2
    iget-object p3, p0, Lcom/chartboost/sdk/c$2;->a:Lcom/chartboost/sdk/c;

    iget-object v0, p3, Lcom/chartboost/sdk/c;->b:Lcom/chartboost/sdk/impl/bb$a;

    sget-object v4, Lcom/chartboost/sdk/Model/CBError$CBClickError;->URI_INVALID:Lcom/chartboost/sdk/Model/CBError$CBClickError;

    const/4 v5, 0x0

    const/4 v2, 0x0

    move-object v1, p1

    move-object v3, p2

    invoke-interface/range {v0 .. v5}, Lcom/chartboost/sdk/impl/bb$a;->a(Lcom/chartboost/sdk/Model/a;ZLjava/lang/String;Lcom/chartboost/sdk/Model/CBError$CBClickError;Lcom/chartboost/sdk/c$b;)V

    :goto_0
    invoke-virtual {v1}, Lcom/chartboost/sdk/Model/a;->u()Lcom/chartboost/sdk/d;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chartboost/sdk/d;->e()Ljava/lang/String;

    move-result-object p1

    iget-object p2, v1, Lcom/chartboost/sdk/Model/a;->d:Ljava/lang/String;

    invoke-virtual {v1}, Lcom/chartboost/sdk/Model/a;->t()Ljava/lang/String;

    move-result-object p3

    invoke-static {p1, p2, p3}, Lcom/chartboost/sdk/Tracking/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public b(Lcom/chartboost/sdk/Model/a;)V
    .locals 2

    iget-object v0, p1, Lcom/chartboost/sdk/Model/a;->b:Lcom/chartboost/sdk/Model/a$b;

    sget-object v1, Lcom/chartboost/sdk/Model/a$b;->c:Lcom/chartboost/sdk/Model/a$b;

    if-ne v0, v1, :cond_0

    invoke-static {}, Lcom/chartboost/sdk/Chartboost;->h()Lcom/chartboost/sdk/e;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lcom/chartboost/sdk/e;->b(Lcom/chartboost/sdk/Model/a;)V

    :cond_0
    invoke-virtual {p1}, Lcom/chartboost/sdk/Model/a;->u()Lcom/chartboost/sdk/d;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/d;->e()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p1, Lcom/chartboost/sdk/Model/a;->d:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/chartboost/sdk/Model/a;->t()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, v1, p1}, Lcom/chartboost/sdk/Tracking/a;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public c(Lcom/chartboost/sdk/Model/a;)V
    .locals 4

    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/chartboost/sdk/Model/a;->l:Z

    iget-object v0, p1, Lcom/chartboost/sdk/Model/a;->c:Lcom/chartboost/sdk/Model/a$c;

    sget-object v1, Lcom/chartboost/sdk/Model/a$c;->c:Lcom/chartboost/sdk/Model/a$c;

    if-ne v0, v1, :cond_0

    invoke-static {}, Lcom/chartboost/sdk/b;->g()Lcom/chartboost/sdk/a;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/chartboost/sdk/b;->g()Lcom/chartboost/sdk/a;

    move-result-object v0

    iget-object v1, p1, Lcom/chartboost/sdk/Model/a;->d:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/chartboost/sdk/Model/a;->A()Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v2

    const-string v3, "reward"

    invoke-virtual {v2, v3}, Lcom/chartboost/sdk/Libraries/e$a;->f(Ljava/lang/String;)I

    move-result v2

    invoke-interface {v0, v1, v2}, Lcom/chartboost/sdk/a;->didCompleteRewardedVideo(Ljava/lang/String;I)V

    :cond_0
    invoke-static {p1}, Lcom/chartboost/sdk/c;->a(Lcom/chartboost/sdk/Model/a;)V

    return-void
.end method

.method public d(Lcom/chartboost/sdk/Model/a;)V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/chartboost/sdk/Model/a;->m:Z

    return-void
.end method
