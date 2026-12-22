.class public final Lcom/chartboost/sdk/Model/a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chartboost/sdk/Model/a$a;,
        Lcom/chartboost/sdk/Model/a$b;,
        Lcom/chartboost/sdk/Model/a$c;,
        Lcom/chartboost/sdk/Model/a$d;
    }
.end annotation


# instance fields
.field public a:Ljava/util/Date;

.field public b:Lcom/chartboost/sdk/Model/a$b;

.field public c:Lcom/chartboost/sdk/Model/a$c;

.field public d:Ljava/lang/String;

.field public e:Lcom/chartboost/sdk/Model/a$d;

.field public f:Z

.field public g:Z

.field public h:Lcom/chartboost/sdk/impl/bp;

.field public i:Z

.field public j:Z

.field public k:Z

.field public l:Z

.field public m:Z

.field public n:Lcom/chartboost/sdk/impl/az;

.field public o:Z

.field public p:Z

.field public q:Z

.field private r:Lcom/chartboost/sdk/Libraries/e$a;

.field private s:Z

.field private t:Ljava/lang/Boolean;

.field private u:Lcom/chartboost/sdk/f;

.field private v:Lcom/chartboost/sdk/Model/a$a;

.field private w:Ljava/lang/Runnable;


# direct methods
.method public constructor <init>(Lcom/chartboost/sdk/Model/a$c;ZLjava/lang/String;Z)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chartboost/sdk/Model/a;->t:Ljava/lang/Boolean;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/chartboost/sdk/Model/a;->j:Z

    iput-boolean v0, p0, Lcom/chartboost/sdk/Model/a;->k:Z

    iput-boolean v0, p0, Lcom/chartboost/sdk/Model/a;->l:Z

    iput-boolean v0, p0, Lcom/chartboost/sdk/Model/a;->m:Z

    iput-boolean v0, p0, Lcom/chartboost/sdk/Model/a;->p:Z

    iput-boolean v0, p0, Lcom/chartboost/sdk/Model/a;->q:Z

    sget-object v1, Lcom/chartboost/sdk/Model/a$b;->a:Lcom/chartboost/sdk/Model/a$b;

    iput-object v1, p0, Lcom/chartboost/sdk/Model/a;->b:Lcom/chartboost/sdk/Model/a$b;

    iput-boolean p2, p0, Lcom/chartboost/sdk/Model/a;->f:Z

    iput-boolean v0, p0, Lcom/chartboost/sdk/Model/a;->g:Z

    iput-boolean v0, p0, Lcom/chartboost/sdk/Model/a;->o:Z

    const/4 p2, 0x1

    iput-boolean p2, p0, Lcom/chartboost/sdk/Model/a;->p:Z

    iput-object p1, p0, Lcom/chartboost/sdk/Model/a;->c:Lcom/chartboost/sdk/Model/a$c;

    iput-boolean p4, p0, Lcom/chartboost/sdk/Model/a;->i:Z

    sget-object p1, Lcom/chartboost/sdk/Libraries/e$a;->a:Lcom/chartboost/sdk/Libraries/e$a;

    iput-object p1, p0, Lcom/chartboost/sdk/Model/a;->r:Lcom/chartboost/sdk/Libraries/e$a;

    sget-object p1, Lcom/chartboost/sdk/Model/a$d;->d:Lcom/chartboost/sdk/Model/a$d;

    iput-object p1, p0, Lcom/chartboost/sdk/Model/a;->e:Lcom/chartboost/sdk/Model/a$d;

    iput-object p3, p0, Lcom/chartboost/sdk/Model/a;->d:Ljava/lang/String;

    iput-boolean p2, p0, Lcom/chartboost/sdk/Model/a;->s:Z

    if-nez p3, :cond_0

    const-string p1, "Default"

    iput-object p1, p0, Lcom/chartboost/sdk/Model/a;->d:Ljava/lang/String;

    :cond_0
    return-void
.end method


# virtual methods
.method public A()Lcom/chartboost/sdk/Libraries/e$a;
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/Model/a;->r:Lcom/chartboost/sdk/Libraries/e$a;

    if-nez v0, :cond_0

    sget-object v0, Lcom/chartboost/sdk/Libraries/e$a;->a:Lcom/chartboost/sdk/Libraries/e$a;

    :cond_0
    return-object v0
.end method

.method public B()Lcom/chartboost/sdk/f;
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/Model/a;->u:Lcom/chartboost/sdk/f;

    return-object v0
.end method

.method public C()Z
    .locals 1

    iget-boolean v0, p0, Lcom/chartboost/sdk/Model/a;->p:Z

    return v0
.end method

.method public a(Lcom/chartboost/sdk/Libraries/e$a;Lcom/chartboost/sdk/Model/a$a;)V
    .locals 2

    if-nez p1, :cond_0

    invoke-static {}, Lcom/chartboost/sdk/Libraries/e$a;->a()Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object p1

    :cond_0
    iput-object p1, p0, Lcom/chartboost/sdk/Model/a;->r:Lcom/chartboost/sdk/Libraries/e$a;

    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    iput-object v0, p0, Lcom/chartboost/sdk/Model/a;->a:Ljava/util/Date;

    sget-object v0, Lcom/chartboost/sdk/Model/a$b;->a:Lcom/chartboost/sdk/Model/a$b;

    iput-object v0, p0, Lcom/chartboost/sdk/Model/a;->b:Lcom/chartboost/sdk/Model/a$b;

    iput-object p2, p0, Lcom/chartboost/sdk/Model/a;->v:Lcom/chartboost/sdk/Model/a$a;

    const-string p2, "type"

    invoke-virtual {p1, p2}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object p2

    const-string v0, "native"

    invoke-virtual {p2, v0}, Lcom/chartboost/sdk/Libraries/e$a;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_5

    sget-object p2, Lcom/chartboost/sdk/Model/a$1;->a:[I

    iget-object v0, p0, Lcom/chartboost/sdk/Model/a;->c:Lcom/chartboost/sdk/Model/a$c;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Model/a$c;->ordinal()I

    move-result v0

    aget p2, p2, v0

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eq p2, v0, :cond_3

    const/4 v0, 0x2

    if-eq p2, v0, :cond_2

    const/4 v0, 0x3

    if-eq p2, v0, :cond_1

    goto :goto_2

    :cond_1
    new-instance p2, Lcom/chartboost/sdk/impl/aw;

    invoke-direct {p2, p0}, Lcom/chartboost/sdk/impl/aw;-><init>(Lcom/chartboost/sdk/Model/a;)V

    goto :goto_0

    :cond_2
    sget-object p2, Lcom/chartboost/sdk/Model/a$d;->c:Lcom/chartboost/sdk/Model/a$d;

    iput-object p2, p0, Lcom/chartboost/sdk/Model/a;->e:Lcom/chartboost/sdk/Model/a$d;

    new-instance p2, Lcom/chartboost/sdk/impl/ai;

    invoke-direct {p2, p0}, Lcom/chartboost/sdk/impl/ai;-><init>(Lcom/chartboost/sdk/Model/a;)V

    :goto_0
    iput-object p2, p0, Lcom/chartboost/sdk/Model/a;->u:Lcom/chartboost/sdk/f;

    iput-boolean v1, p0, Lcom/chartboost/sdk/Model/a;->s:Z

    goto :goto_2

    :cond_3
    const-string p2, "media-type"

    invoke-virtual {p1, p2}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object p2

    const-string v0, "video"

    invoke-virtual {p2, v0}, Lcom/chartboost/sdk/Libraries/e$a;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_4

    sget-object p2, Lcom/chartboost/sdk/Model/a$d;->b:Lcom/chartboost/sdk/Model/a$d;

    iput-object p2, p0, Lcom/chartboost/sdk/Model/a;->e:Lcom/chartboost/sdk/Model/a$d;

    new-instance p2, Lcom/chartboost/sdk/impl/ai;

    invoke-direct {p2, p0}, Lcom/chartboost/sdk/impl/ai;-><init>(Lcom/chartboost/sdk/Model/a;)V

    goto :goto_0

    :cond_4
    sget-object p2, Lcom/chartboost/sdk/Model/a$d;->a:Lcom/chartboost/sdk/Model/a$d;

    iput-object p2, p0, Lcom/chartboost/sdk/Model/a;->e:Lcom/chartboost/sdk/Model/a$d;

    new-instance p2, Lcom/chartboost/sdk/impl/ah;

    invoke-direct {p2, p0}, Lcom/chartboost/sdk/impl/ah;-><init>(Lcom/chartboost/sdk/Model/a;)V

    goto :goto_1

    :cond_5
    new-instance p2, Lcom/chartboost/sdk/impl/br;

    invoke-direct {p2, p0}, Lcom/chartboost/sdk/impl/br;-><init>(Lcom/chartboost/sdk/Model/a;)V

    :goto_1
    iput-object p2, p0, Lcom/chartboost/sdk/Model/a;->u:Lcom/chartboost/sdk/f;

    :goto_2
    iget-object p2, p0, Lcom/chartboost/sdk/Model/a;->u:Lcom/chartboost/sdk/f;

    invoke-virtual {p2, p1}, Lcom/chartboost/sdk/f;->a(Lcom/chartboost/sdk/Libraries/e$a;)Z

    return-void
.end method

.method public a(Lcom/chartboost/sdk/Model/CBError$CBImpressionError;)V
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/Model/a;->v:Lcom/chartboost/sdk/Model/a$a;

    if-eqz v0, :cond_0

    invoke-interface {v0, p0, p1}, Lcom/chartboost/sdk/Model/a$a;->a(Lcom/chartboost/sdk/Model/a;Lcom/chartboost/sdk/Model/CBError$CBImpressionError;)V

    :cond_0
    return-void
.end method

.method public a(Ljava/lang/Runnable;)V
    .locals 0

    iput-object p1, p0, Lcom/chartboost/sdk/Model/a;->w:Ljava/lang/Runnable;

    return-void
.end method

.method public a()Z
    .locals 1

    iget-boolean v0, p0, Lcom/chartboost/sdk/Model/a;->s:Z

    return v0
.end method

.method public a(Ljava/lang/String;Lcom/chartboost/sdk/Libraries/e$a;)Z
    .locals 4

    iget-object v0, p0, Lcom/chartboost/sdk/Model/a;->b:Lcom/chartboost/sdk/Model/a$b;

    sget-object v1, Lcom/chartboost/sdk/Model/a$b;->c:Lcom/chartboost/sdk/Model/a$b;

    const/4 v2, 0x0

    if-ne v0, v1, :cond_5

    iget-boolean v0, p0, Lcom/chartboost/sdk/Model/a;->k:Z

    if-eqz v0, :cond_0

    goto :goto_3

    :cond_0
    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lcom/chartboost/sdk/Model/a;->r:Lcom/chartboost/sdk/Libraries/e$a;

    const-string v0, "link"

    invoke-virtual {p1, v0}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :goto_0
    iget-object v0, p0, Lcom/chartboost/sdk/Model/a;->r:Lcom/chartboost/sdk/Libraries/e$a;

    const-string v1, "deep-link"

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v3, 0x1

    if-nez v1, :cond_3

    :try_start_0
    invoke-static {v0}, Lcom/chartboost/sdk/impl/bb;->a(Ljava/lang/String;)Z

    move-result v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    if-eqz v1, :cond_2

    :try_start_1
    new-instance p1, Ljava/lang/Boolean;

    invoke-direct {p1, v3}, Ljava/lang/Boolean;-><init>(Z)V

    iput-object p1, p0, Lcom/chartboost/sdk/Model/a;->t:Ljava/lang/Boolean;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    nop

    :goto_1
    move-object p1, v0

    goto :goto_2

    :cond_2
    :try_start_2
    new-instance v0, Ljava/lang/Boolean;

    invoke-direct {v0, v2}, Ljava/lang/Boolean;-><init>(Z)V

    iput-object v0, p0, Lcom/chartboost/sdk/Model/a;->t:Ljava/lang/Boolean;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_2

    :catch_1
    nop

    :cond_3
    :goto_2
    iget-boolean v0, p0, Lcom/chartboost/sdk/Model/a;->o:Z

    if-eqz v0, :cond_4

    goto :goto_3

    :cond_4
    iput-boolean v3, p0, Lcom/chartboost/sdk/Model/a;->o:Z

    iput-boolean v2, p0, Lcom/chartboost/sdk/Model/a;->p:Z

    iget-object v0, p0, Lcom/chartboost/sdk/Model/a;->v:Lcom/chartboost/sdk/Model/a$a;

    invoke-interface {v0, p0, p1, p2}, Lcom/chartboost/sdk/Model/a$a;->a(Lcom/chartboost/sdk/Model/a;Ljava/lang/String;Lcom/chartboost/sdk/Libraries/e$a;)V

    const/4 v2, 0x1

    :cond_5
    :goto_3
    return v2
.end method

.method public b()Z
    .locals 2

    invoke-static {}, Lcom/chartboost/sdk/b;->a()Lcom/chartboost/sdk/Chartboost$CBFramework;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/chartboost/sdk/Model/a;->s:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    return v1
.end method

.method public c()V
    .locals 2

    iget-object v0, p0, Lcom/chartboost/sdk/Model/a;->v:Lcom/chartboost/sdk/Model/a$a;

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/chartboost/sdk/Model/a;->p:Z

    invoke-interface {v0, p0}, Lcom/chartboost/sdk/Model/a$a;->b(Lcom/chartboost/sdk/Model/a;)V

    :cond_0
    return-void
.end method

.method public d()V
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/Model/a;->v:Lcom/chartboost/sdk/Model/a$a;

    if-eqz v0, :cond_0

    invoke-interface {v0, p0}, Lcom/chartboost/sdk/Model/a$a;->a(Lcom/chartboost/sdk/Model/a;)V

    :cond_0
    return-void
.end method

.method public e()Z
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/Model/a;->t:Ljava/lang/Boolean;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public f()Z
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/Model/a;->t:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public g()V
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/Model/a;->v:Lcom/chartboost/sdk/Model/a$a;

    if-eqz v0, :cond_0

    invoke-interface {v0, p0}, Lcom/chartboost/sdk/Model/a$a;->c(Lcom/chartboost/sdk/Model/a;)V

    :cond_0
    return-void
.end method

.method public h()V
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/Model/a;->v:Lcom/chartboost/sdk/Model/a$a;

    if-eqz v0, :cond_0

    invoke-interface {v0, p0}, Lcom/chartboost/sdk/Model/a$a;->d(Lcom/chartboost/sdk/Model/a;)V

    :cond_0
    return-void
.end method

.method public i()Z
    .locals 2

    iget-object v0, p0, Lcom/chartboost/sdk/Model/a;->u:Lcom/chartboost/sdk/f;

    const-string v1, "CBImpression"

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/chartboost/sdk/f;->b()Z

    iget-object v0, p0, Lcom/chartboost/sdk/Model/a;->u:Lcom/chartboost/sdk/f;

    invoke-virtual {v0}, Lcom/chartboost/sdk/f;->e()Lcom/chartboost/sdk/f$a;

    move-result-object v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    return v0

    :cond_0
    const-string v0, "reinitializing -- no view protocol exists!!"

    invoke-static {v1, v0}, Lcom/chartboost/sdk/Libraries/CBLogging;->b(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_1
    const-string v0, "reinitializing -- view not yet created"

    invoke-static {v1, v0}, Lcom/chartboost/sdk/Libraries/CBLogging;->e(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    return v0
.end method

.method public j()V
    .locals 2

    invoke-virtual {p0}, Lcom/chartboost/sdk/Model/a;->k()V

    iget-boolean v0, p0, Lcom/chartboost/sdk/Model/a;->g:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/Model/a;->u:Lcom/chartboost/sdk/f;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/chartboost/sdk/f;->d()V

    :cond_1
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chartboost/sdk/Model/a;->u:Lcom/chartboost/sdk/f;

    const-string v0, "CBImpression"

    const-string v1, "Destroying the view and view data"

    invoke-static {v0, v1}, Lcom/chartboost/sdk/Libraries/CBLogging;->b(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public k()V
    .locals 3

    iget-object v0, p0, Lcom/chartboost/sdk/Model/a;->h:Lcom/chartboost/sdk/impl/bp;

    const-string v1, "CBImpression"

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bp;->d()V

    :try_start_0
    iget-object v0, p0, Lcom/chartboost/sdk/Model/a;->u:Lcom/chartboost/sdk/f;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/chartboost/sdk/f;->e()Lcom/chartboost/sdk/f$a;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chartboost/sdk/Model/a;->u:Lcom/chartboost/sdk/f;

    invoke-virtual {v0}, Lcom/chartboost/sdk/f;->e()Lcom/chartboost/sdk/f$a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/f$a;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chartboost/sdk/Model/a;->h:Lcom/chartboost/sdk/impl/bp;

    iget-object v2, p0, Lcom/chartboost/sdk/Model/a;->u:Lcom/chartboost/sdk/f;

    invoke-virtual {v2}, Lcom/chartboost/sdk/f;->e()Lcom/chartboost/sdk/f$a;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/chartboost/sdk/impl/bp;->removeView(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const-string v2, "Exception raised while cleaning up views"

    invoke-static {v1, v2, v0}, Lcom/chartboost/sdk/Libraries/CBLogging;->b(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_0
    :goto_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chartboost/sdk/Model/a;->h:Lcom/chartboost/sdk/impl/bp;

    :cond_1
    iget-object v0, p0, Lcom/chartboost/sdk/Model/a;->u:Lcom/chartboost/sdk/f;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/chartboost/sdk/f;->f()V

    :cond_2
    const-string v0, "Destroying the view"

    invoke-static {v1, v0}, Lcom/chartboost/sdk/Libraries/CBLogging;->b(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public l()Lcom/chartboost/sdk/Model/CBError$CBImpressionError;
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/Model/a;->u:Lcom/chartboost/sdk/f;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/chartboost/sdk/f;->c()Lcom/chartboost/sdk/Model/CBError$CBImpressionError;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public m()Lcom/chartboost/sdk/f$a;
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/Model/a;->u:Lcom/chartboost/sdk/f;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/chartboost/sdk/f;->e()Lcom/chartboost/sdk/f$a;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public n()V
    .locals 2

    iget-object v0, p0, Lcom/chartboost/sdk/Model/a;->u:Lcom/chartboost/sdk/f;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/chartboost/sdk/f;->e()Lcom/chartboost/sdk/f$a;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chartboost/sdk/Model/a;->u:Lcom/chartboost/sdk/f;

    invoke-virtual {v0}, Lcom/chartboost/sdk/f;->e()Lcom/chartboost/sdk/f$a;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/f$a;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method public o()V
    .locals 2

    iget-object v0, p0, Lcom/chartboost/sdk/Model/a;->u:Lcom/chartboost/sdk/f;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/chartboost/sdk/f;->e()Lcom/chartboost/sdk/f$a;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chartboost/sdk/Model/a;->u:Lcom/chartboost/sdk/f;

    invoke-virtual {v0}, Lcom/chartboost/sdk/f;->e()Lcom/chartboost/sdk/f$a;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/f$a;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method public p()V
    .locals 2

    iget-object v0, p0, Lcom/chartboost/sdk/Model/a;->u:Lcom/chartboost/sdk/f;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/chartboost/sdk/f;->e()Lcom/chartboost/sdk/f$a;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/chartboost/sdk/Model/a;->u:Lcom/chartboost/sdk/f;

    invoke-virtual {v0}, Lcom/chartboost/sdk/f;->e()Lcom/chartboost/sdk/f$a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/f$a;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_0

    instance-of v1, v0, Landroid/view/View;

    if-eqz v1, :cond_0

    check-cast v0, Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/chartboost/sdk/Model/a;->o()V

    :cond_1
    return-void
.end method

.method public q()V
    .locals 2

    iget-object v0, p0, Lcom/chartboost/sdk/Model/a;->u:Lcom/chartboost/sdk/f;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/chartboost/sdk/f;->e()Lcom/chartboost/sdk/f$a;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/chartboost/sdk/Model/a;->u:Lcom/chartboost/sdk/f;

    invoke-virtual {v0}, Lcom/chartboost/sdk/f;->e()Lcom/chartboost/sdk/f$a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/f$a;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_0

    instance-of v1, v0, Landroid/view/View;

    if-eqz v1, :cond_0

    check-cast v0, Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/chartboost/sdk/Model/a;->n()V

    :cond_1
    return-void
.end method

.method public r()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/chartboost/sdk/Model/a;->k:Z

    return-void
.end method

.method public s()V
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/Model/a;->w:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chartboost/sdk/Model/a;->w:Ljava/lang/Runnable;

    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/chartboost/sdk/Model/a;->k:Z

    iput-boolean v0, p0, Lcom/chartboost/sdk/Model/a;->j:Z

    return-void
.end method

.method public t()Ljava/lang/String;
    .locals 2

    iget-object v0, p0, Lcom/chartboost/sdk/Model/a;->r:Lcom/chartboost/sdk/Libraries/e$a;

    const-string v1, "ad_id"

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public u()Lcom/chartboost/sdk/d;
    .locals 2

    sget-object v0, Lcom/chartboost/sdk/Model/a$1;->a:[I

    iget-object v1, p0, Lcom/chartboost/sdk/Model/a;->c:Lcom/chartboost/sdk/Model/a$c;

    invoke-virtual {v1}, Lcom/chartboost/sdk/Model/a$c;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    invoke-static {}, Lcom/chartboost/sdk/impl/ae;->f()Lcom/chartboost/sdk/impl/ae;

    move-result-object v0

    return-object v0

    :cond_0
    invoke-static {}, Lcom/chartboost/sdk/impl/av;->f()Lcom/chartboost/sdk/impl/av;

    move-result-object v0

    return-object v0

    :cond_1
    invoke-static {}, Lcom/chartboost/sdk/impl/af;->h()Lcom/chartboost/sdk/impl/af;

    move-result-object v0

    return-object v0
.end method

.method public v()V
    .locals 1

    invoke-virtual {p0}, Lcom/chartboost/sdk/Model/a;->u()Lcom/chartboost/sdk/d;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/chartboost/sdk/d;->j(Lcom/chartboost/sdk/Model/a;)V

    return-void
.end method

.method public w()Z
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/Model/a;->u:Lcom/chartboost/sdk/f;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/chartboost/sdk/f;->j()Z

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public x()V
    .locals 1

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/chartboost/sdk/Model/a;->o:Z

    iget-object v0, p0, Lcom/chartboost/sdk/Model/a;->u:Lcom/chartboost/sdk/f;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/chartboost/sdk/f;->k()V

    :cond_0
    return-void
.end method

.method public y()V
    .locals 1

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/chartboost/sdk/Model/a;->o:Z

    return-void
.end method

.method public z()V
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/Model/a;->u:Lcom/chartboost/sdk/f;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/chartboost/sdk/f;->l()V

    :cond_0
    return-void
.end method
