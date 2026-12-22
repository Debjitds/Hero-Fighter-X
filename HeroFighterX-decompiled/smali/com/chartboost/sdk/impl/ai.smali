.class public Lcom/chartboost/sdk/impl/ai;
.super Lcom/chartboost/sdk/impl/ah;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chartboost/sdk/impl/ai$a;,
        Lcom/chartboost/sdk/impl/ai$b;
    }
.end annotation


# instance fields
.field protected A:I

.field protected B:Lcom/chartboost/sdk/Libraries/j;

.field protected C:Lcom/chartboost/sdk/Libraries/j;

.field protected D:Lcom/chartboost/sdk/Libraries/j;

.field protected E:Lcom/chartboost/sdk/Libraries/j;

.field protected F:Lcom/chartboost/sdk/Libraries/j;

.field protected G:Lcom/chartboost/sdk/Libraries/j;

.field protected H:Lcom/chartboost/sdk/Libraries/j;

.field protected I:Lcom/chartboost/sdk/Libraries/j;

.field protected J:Z

.field protected K:Z

.field protected L:Z

.field private M:Z

.field private N:Z

.field private O:Z

.field private P:Z

.field private Q:Z

.field protected p:Lcom/chartboost/sdk/impl/ai$b;

.field protected q:I

.field protected r:Ljava/lang/String;

.field protected s:Ljava/lang/String;

.field protected t:I

.field protected u:I

.field protected v:Z

.field protected w:Z

.field protected x:Z

.field protected y:Z

.field protected z:Z


# direct methods
.method public constructor <init>(Lcom/chartboost/sdk/Model/a;)V
    .locals 1

    invoke-direct {p0, p1}, Lcom/chartboost/sdk/impl/ah;-><init>(Lcom/chartboost/sdk/Model/a;)V

    sget-object p1, Lcom/chartboost/sdk/impl/ai$b;->a:Lcom/chartboost/sdk/impl/ai$b;

    iput-object p1, p0, Lcom/chartboost/sdk/impl/ai;->p:Lcom/chartboost/sdk/impl/ai$b;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/chartboost/sdk/impl/ai;->M:Z

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/chartboost/sdk/impl/ai;->N:Z

    iput-boolean p1, p0, Lcom/chartboost/sdk/impl/ai;->O:Z

    iput p1, p0, Lcom/chartboost/sdk/impl/ai;->t:I

    iput p1, p0, Lcom/chartboost/sdk/impl/ai;->u:I

    iput-boolean p1, p0, Lcom/chartboost/sdk/impl/ai;->P:Z

    iput-boolean p1, p0, Lcom/chartboost/sdk/impl/ai;->Q:Z

    iput-boolean p1, p0, Lcom/chartboost/sdk/impl/ai;->z:Z

    iput p1, p0, Lcom/chartboost/sdk/impl/ai;->A:I

    iput-boolean p1, p0, Lcom/chartboost/sdk/impl/ai;->J:Z

    iput-boolean p1, p0, Lcom/chartboost/sdk/impl/ai;->K:Z

    iput-boolean p1, p0, Lcom/chartboost/sdk/impl/ai;->L:Z

    sget-object v0, Lcom/chartboost/sdk/impl/ai$b;->a:Lcom/chartboost/sdk/impl/ai$b;

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ai;->p:Lcom/chartboost/sdk/impl/ai$b;

    new-instance v0, Lcom/chartboost/sdk/Libraries/j;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/Libraries/j;-><init>(Lcom/chartboost/sdk/f;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ai;->B:Lcom/chartboost/sdk/Libraries/j;

    new-instance v0, Lcom/chartboost/sdk/Libraries/j;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/Libraries/j;-><init>(Lcom/chartboost/sdk/f;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ai;->C:Lcom/chartboost/sdk/Libraries/j;

    new-instance v0, Lcom/chartboost/sdk/Libraries/j;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/Libraries/j;-><init>(Lcom/chartboost/sdk/f;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ai;->D:Lcom/chartboost/sdk/Libraries/j;

    new-instance v0, Lcom/chartboost/sdk/Libraries/j;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/Libraries/j;-><init>(Lcom/chartboost/sdk/f;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ai;->E:Lcom/chartboost/sdk/Libraries/j;

    new-instance v0, Lcom/chartboost/sdk/Libraries/j;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/Libraries/j;-><init>(Lcom/chartboost/sdk/f;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ai;->F:Lcom/chartboost/sdk/Libraries/j;

    new-instance v0, Lcom/chartboost/sdk/Libraries/j;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/Libraries/j;-><init>(Lcom/chartboost/sdk/f;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ai;->G:Lcom/chartboost/sdk/Libraries/j;

    new-instance v0, Lcom/chartboost/sdk/Libraries/j;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/Libraries/j;-><init>(Lcom/chartboost/sdk/f;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ai;->H:Lcom/chartboost/sdk/Libraries/j;

    new-instance v0, Lcom/chartboost/sdk/Libraries/j;

    invoke-direct {v0, p0}, Lcom/chartboost/sdk/Libraries/j;-><init>(Lcom/chartboost/sdk/f;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ai;->I:Lcom/chartboost/sdk/Libraries/j;

    iput p1, p0, Lcom/chartboost/sdk/impl/ai;->q:I

    return-void
.end method

.method static synthetic a(Lcom/chartboost/sdk/impl/ai;)Lcom/chartboost/sdk/Model/a;
    .locals 0

    iget-object p0, p0, Lcom/chartboost/sdk/impl/ai;->f:Lcom/chartboost/sdk/Model/a;

    return-object p0
.end method

.method static synthetic a(Lcom/chartboost/sdk/impl/ai;Landroid/view/View;Ljava/lang/Runnable;J)V
    .locals 0

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/chartboost/sdk/impl/ai;->a(Landroid/view/View;Ljava/lang/Runnable;J)V

    return-void
.end method

.method static synthetic a(Lcom/chartboost/sdk/impl/ai;Lcom/chartboost/sdk/Model/CBError$CBImpressionError;)V
    .locals 0

    invoke-virtual {p0, p1}, Lcom/chartboost/sdk/impl/ai;->a(Lcom/chartboost/sdk/Model/CBError$CBImpressionError;)V

    return-void
.end method

.method static synthetic b(Lcom/chartboost/sdk/impl/ai;)Lcom/chartboost/sdk/Model/a;
    .locals 0

    iget-object p0, p0, Lcom/chartboost/sdk/impl/ai;->f:Lcom/chartboost/sdk/Model/a;

    return-object p0
.end method

.method static synthetic b(Lcom/chartboost/sdk/impl/ai;Lcom/chartboost/sdk/Model/CBError$CBImpressionError;)V
    .locals 0

    invoke-virtual {p0, p1}, Lcom/chartboost/sdk/impl/ai;->a(Lcom/chartboost/sdk/Model/CBError$CBImpressionError;)V

    return-void
.end method

.method static synthetic c(Lcom/chartboost/sdk/impl/ai;)Lcom/chartboost/sdk/Model/a;
    .locals 0

    iget-object p0, p0, Lcom/chartboost/sdk/impl/ai;->f:Lcom/chartboost/sdk/Model/a;

    return-object p0
.end method

.method static synthetic d(Lcom/chartboost/sdk/impl/ai;)Lcom/chartboost/sdk/Model/a;
    .locals 0

    iget-object p0, p0, Lcom/chartboost/sdk/impl/ai;->f:Lcom/chartboost/sdk/Model/a;

    return-object p0
.end method

.method static synthetic e(Lcom/chartboost/sdk/impl/ai;)Lcom/chartboost/sdk/Model/a;
    .locals 0

    iget-object p0, p0, Lcom/chartboost/sdk/impl/ai;->f:Lcom/chartboost/sdk/Model/a;

    return-object p0
.end method

.method static synthetic f(Lcom/chartboost/sdk/impl/ai;)Lcom/chartboost/sdk/Model/a;
    .locals 0

    iget-object p0, p0, Lcom/chartboost/sdk/impl/ai;->f:Lcom/chartboost/sdk/Model/a;

    return-object p0
.end method

.method static synthetic g(Lcom/chartboost/sdk/impl/ai;)Lcom/chartboost/sdk/Model/a;
    .locals 0

    iget-object p0, p0, Lcom/chartboost/sdk/impl/ai;->f:Lcom/chartboost/sdk/Model/a;

    return-object p0
.end method

.method static synthetic h(Lcom/chartboost/sdk/impl/ai;)Lcom/chartboost/sdk/Libraries/e$a;
    .locals 0

    iget-object p0, p0, Lcom/chartboost/sdk/impl/ai;->e:Lcom/chartboost/sdk/Libraries/e$a;

    return-object p0
.end method

.method static synthetic i(Lcom/chartboost/sdk/impl/ai;)Lcom/chartboost/sdk/Libraries/e$a;
    .locals 0

    iget-object p0, p0, Lcom/chartboost/sdk/impl/ai;->e:Lcom/chartboost/sdk/Libraries/e$a;

    return-object p0
.end method

.method static synthetic j(Lcom/chartboost/sdk/impl/ai;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/chartboost/sdk/impl/ai;->Q:Z

    return p0
.end method

.method static synthetic k(Lcom/chartboost/sdk/impl/ai;)V
    .locals 0

    invoke-direct {p0}, Lcom/chartboost/sdk/impl/ai;->w()V

    return-void
.end method

.method static synthetic l(Lcom/chartboost/sdk/impl/ai;)Lcom/chartboost/sdk/Model/a;
    .locals 0

    iget-object p0, p0, Lcom/chartboost/sdk/impl/ai;->f:Lcom/chartboost/sdk/Model/a;

    return-object p0
.end method

.method static synthetic m(Lcom/chartboost/sdk/impl/ai;)Lcom/chartboost/sdk/Model/a;
    .locals 0

    iget-object p0, p0, Lcom/chartboost/sdk/impl/ai;->f:Lcom/chartboost/sdk/Model/a;

    return-object p0
.end method

.method static synthetic n(Lcom/chartboost/sdk/impl/ai;)Lcom/chartboost/sdk/Model/a;
    .locals 0

    iget-object p0, p0, Lcom/chartboost/sdk/impl/ai;->f:Lcom/chartboost/sdk/Model/a;

    return-object p0
.end method

.method static synthetic o(Lcom/chartboost/sdk/impl/ai;)Lcom/chartboost/sdk/Model/a;
    .locals 0

    iget-object p0, p0, Lcom/chartboost/sdk/impl/ai;->f:Lcom/chartboost/sdk/Model/a;

    return-object p0
.end method

.method static synthetic p(Lcom/chartboost/sdk/impl/ai;)Lcom/chartboost/sdk/Model/a;
    .locals 0

    iget-object p0, p0, Lcom/chartboost/sdk/impl/ai;->f:Lcom/chartboost/sdk/Model/a;

    return-object p0
.end method

.method static synthetic q(Lcom/chartboost/sdk/impl/ai;)Lcom/chartboost/sdk/Model/a;
    .locals 0

    iget-object p0, p0, Lcom/chartboost/sdk/impl/ai;->f:Lcom/chartboost/sdk/Model/a;

    return-object p0
.end method

.method static synthetic r(Lcom/chartboost/sdk/impl/ai;)Lcom/chartboost/sdk/Model/a;
    .locals 0

    iget-object p0, p0, Lcom/chartboost/sdk/impl/ai;->f:Lcom/chartboost/sdk/Model/a;

    return-object p0
.end method

.method static synthetic s(Lcom/chartboost/sdk/impl/ai;)Lcom/chartboost/sdk/Libraries/e$a;
    .locals 0

    iget-object p0, p0, Lcom/chartboost/sdk/impl/ai;->e:Lcom/chartboost/sdk/Libraries/e$a;

    return-object p0
.end method

.method static synthetic t(Lcom/chartboost/sdk/impl/ai;)Lcom/chartboost/sdk/Model/a;
    .locals 0

    iget-object p0, p0, Lcom/chartboost/sdk/impl/ai;->f:Lcom/chartboost/sdk/Model/a;

    return-object p0
.end method

.method static synthetic u(Lcom/chartboost/sdk/impl/ai;)V
    .locals 0

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ai;->h()V

    return-void
.end method

.method static synthetic v(Lcom/chartboost/sdk/impl/ai;)Lcom/chartboost/sdk/Model/a;
    .locals 0

    iget-object p0, p0, Lcom/chartboost/sdk/impl/ai;->f:Lcom/chartboost/sdk/Model/a;

    return-object p0
.end method

.method private w()V
    .locals 2

    invoke-static {}, Lcom/chartboost/sdk/Libraries/h;->c()Lcom/chartboost/sdk/Libraries/h;

    move-result-object v0

    iget-object v1, p0, Lcom/chartboost/sdk/impl/ai;->f:Lcom/chartboost/sdk/Model/a;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/Libraries/h;->b(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic w(Lcom/chartboost/sdk/impl/ai;)V
    .locals 0

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ai;->h()V

    return-void
.end method

.method private x()V
    .locals 5

    iget v0, p0, Lcom/chartboost/sdk/impl/ai;->t:I

    int-to-float v0, v0

    iget v1, p0, Lcom/chartboost/sdk/impl/ai;->u:I

    int-to-float v1, v1

    new-instance v2, Lcom/chartboost/sdk/impl/az;

    const-string v3, "/api/video-complete"

    invoke-direct {v2, v3}, Lcom/chartboost/sdk/impl/az;-><init>(Ljava/lang/String;)V

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lcom/chartboost/sdk/impl/az;->b(Lcom/chartboost/sdk/impl/az$c;)V

    iget-object v3, p0, Lcom/chartboost/sdk/impl/ai;->f:Lcom/chartboost/sdk/Model/a;

    iget-object v3, v3, Lcom/chartboost/sdk/Model/a;->d:Ljava/lang/String;

    const-string v4, "location"

    invoke-virtual {v2, v4, v3}, Lcom/chartboost/sdk/impl/az;->a(Ljava/lang/String;Ljava/lang/Object;)V

    iget-object v3, p0, Lcom/chartboost/sdk/impl/ai;->f:Lcom/chartboost/sdk/Model/a;

    invoke-virtual {v3}, Lcom/chartboost/sdk/Model/a;->A()Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v3

    const-string v4, "reward"

    invoke-virtual {v3, v4}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v4, v3}, Lcom/chartboost/sdk/impl/az;->a(Ljava/lang/String;Ljava/lang/Object;)V

    iget-object v3, p0, Lcom/chartboost/sdk/impl/ai;->f:Lcom/chartboost/sdk/Model/a;

    invoke-virtual {v3}, Lcom/chartboost/sdk/Model/a;->A()Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v3

    const-string v4, "currency-name"

    invoke-virtual {v3, v4}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v4, v3}, Lcom/chartboost/sdk/impl/az;->a(Ljava/lang/String;Ljava/lang/Object;)V

    iget-object v3, p0, Lcom/chartboost/sdk/impl/ai;->f:Lcom/chartboost/sdk/Model/a;

    invoke-virtual {v3}, Lcom/chartboost/sdk/Model/a;->t()Ljava/lang/String;

    move-result-object v3

    const-string v4, "ad_id"

    invoke-virtual {v2, v4, v3}, Lcom/chartboost/sdk/impl/az;->a(Ljava/lang/String;Ljava/lang/Object;)V

    const/high16 v3, 0x447a0000    # 1000.0f

    div-float/2addr v1, v3

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v4, "total_time"

    invoke-virtual {v2, v4, v1}, Lcom/chartboost/sdk/impl/az;->a(Ljava/lang/String;Ljava/lang/Object;)V

    div-float/2addr v0, v3

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    const-string v1, "playback_time"

    invoke-virtual {v2, v1, v0}, Lcom/chartboost/sdk/impl/az;->a(Ljava/lang/String;Ljava/lang/Object;)V

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const-string v1, "force_close"

    invoke-virtual {v2, v1, v0}, Lcom/chartboost/sdk/impl/az;->a(Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {}, Lcom/chartboost/sdk/Libraries/h;->c()Lcom/chartboost/sdk/Libraries/h;

    move-result-object v0

    iget-object v1, p0, Lcom/chartboost/sdk/impl/ai;->f:Lcom/chartboost/sdk/Model/a;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2}, Lcom/chartboost/sdk/impl/az;->t()Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/chartboost/sdk/Libraries/h;->a(Ljava/lang/String;Lcom/chartboost/sdk/Libraries/e$a;)Ljava/io/File;

    return-void
.end method


# virtual methods
.method public a(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/chartboost/sdk/impl/ai;->P:Z

    return-void
.end method

.method public a(Lcom/chartboost/sdk/Libraries/e$a;)Z
    .locals 4

    invoke-super {p0, p1}, Lcom/chartboost/sdk/impl/ah;->a(Lcom/chartboost/sdk/Libraries/e$a;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ai;->e:Lcom/chartboost/sdk/Libraries/e$a;

    const-string v2, "video-landscape"

    invoke-virtual {v0, v2}, Lcom/chartboost/sdk/Libraries/e$a;->b(Ljava/lang/String;)Z

    move-result v0

    const-string v2, "replay-landscape"

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ai;->e:Lcom/chartboost/sdk/Libraries/e$a;

    invoke-virtual {v0, v2}, Lcom/chartboost/sdk/Libraries/e$a;->b(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_1
    iput-boolean v1, p0, Lcom/chartboost/sdk/impl/ai;->j:Z

    :cond_2
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ai;->B:Lcom/chartboost/sdk/Libraries/j;

    invoke-virtual {v0, v2}, Lcom/chartboost/sdk/Libraries/j;->a(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ai;->C:Lcom/chartboost/sdk/Libraries/j;

    const-string v2, "replay-portrait"

    invoke-virtual {v0, v2}, Lcom/chartboost/sdk/Libraries/j;->a(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ai;->F:Lcom/chartboost/sdk/Libraries/j;

    const-string v2, "video-click-button"

    invoke-virtual {v0, v2}, Lcom/chartboost/sdk/Libraries/j;->a(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ai;->G:Lcom/chartboost/sdk/Libraries/j;

    const-string v2, "post-video-reward-icon"

    invoke-virtual {v0, v2}, Lcom/chartboost/sdk/Libraries/j;->a(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ai;->H:Lcom/chartboost/sdk/Libraries/j;

    const-string v3, "post-video-button"

    invoke-virtual {v0, v3}, Lcom/chartboost/sdk/Libraries/j;->a(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ai;->D:Lcom/chartboost/sdk/Libraries/j;

    const-string v3, "video-confirmation-button"

    invoke-virtual {v0, v3}, Lcom/chartboost/sdk/Libraries/j;->a(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ai;->E:Lcom/chartboost/sdk/Libraries/j;

    const-string v3, "video-confirmation-icon"

    invoke-virtual {v0, v3}, Lcom/chartboost/sdk/Libraries/j;->a(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ai;->I:Lcom/chartboost/sdk/Libraries/j;

    invoke-virtual {v0, v2}, Lcom/chartboost/sdk/Libraries/j;->a(Ljava/lang/String;)V

    const-string v0, "ux"

    invoke-virtual {p1, v0}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v0

    const-string v2, "video-controls-togglable"

    invoke-virtual {v0, v2}, Lcom/chartboost/sdk/Libraries/e$a;->i(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/chartboost/sdk/impl/ai;->v:Z

    const-string v0, "fullscreen"

    invoke-virtual {p1, v0}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v2

    invoke-virtual {v2}, Lcom/chartboost/sdk/Libraries/e$a;->b()Z

    move-result v2

    if-eqz v2, :cond_3

    const/4 v0, 0x0

    goto :goto_0

    :cond_3
    invoke-virtual {p1, v0}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/e$a;->m()Z

    move-result v0

    :goto_0
    iput-boolean v0, p0, Lcom/chartboost/sdk/impl/ai;->K:Z

    const-string v0, "preroll_popup_fullscreen"

    invoke-virtual {p1, v0}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v2

    invoke-virtual {v2}, Lcom/chartboost/sdk/Libraries/e$a;->b()Z

    move-result v2

    if-eqz v2, :cond_4

    goto :goto_1

    :cond_4
    invoke-virtual {p1, v0}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chartboost/sdk/Libraries/e$a;->m()Z

    move-result v1

    :goto_1
    iput-boolean v1, p0, Lcom/chartboost/sdk/impl/ai;->L:Z

    iget-object p1, p0, Lcom/chartboost/sdk/impl/ai;->f:Lcom/chartboost/sdk/Model/a;

    iget-object p1, p1, Lcom/chartboost/sdk/Model/a;->e:Lcom/chartboost/sdk/Model/a$d;

    sget-object v0, Lcom/chartboost/sdk/Model/a$d;->c:Lcom/chartboost/sdk/Model/a$d;

    const/4 v1, 0x1

    if-ne p1, v0, :cond_5

    iget-object p1, p0, Lcom/chartboost/sdk/impl/ai;->m:Lcom/chartboost/sdk/Libraries/e$a;

    const-string v0, "post-video-toaster"

    invoke-virtual {p1, v0}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object p1

    const-string v2, "title"

    invoke-virtual {p1, v2}, Lcom/chartboost/sdk/Libraries/e$a;->c(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_5

    iget-object p1, p0, Lcom/chartboost/sdk/impl/ai;->m:Lcom/chartboost/sdk/Libraries/e$a;

    invoke-virtual {p1, v0}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object p1

    const-string v0, "tagline"

    invoke-virtual {p1, v0}, Lcom/chartboost/sdk/Libraries/e$a;->c(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_5

    iput-boolean v1, p0, Lcom/chartboost/sdk/impl/ai;->x:Z

    :cond_5
    iget-object p1, p0, Lcom/chartboost/sdk/impl/ai;->f:Lcom/chartboost/sdk/Model/a;

    iget-object p1, p1, Lcom/chartboost/sdk/Model/a;->e:Lcom/chartboost/sdk/Model/a$d;

    sget-object v0, Lcom/chartboost/sdk/Model/a$d;->c:Lcom/chartboost/sdk/Model/a$d;

    if-ne p1, v0, :cond_6

    iget-object p1, p0, Lcom/chartboost/sdk/impl/ai;->m:Lcom/chartboost/sdk/Libraries/e$a;

    const-string v0, "confirmation"

    invoke-virtual {p1, v0}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object p1

    const-string v2, "text"

    invoke-virtual {p1, v2}, Lcom/chartboost/sdk/Libraries/e$a;->c(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_6

    iget-object p1, p0, Lcom/chartboost/sdk/impl/ai;->m:Lcom/chartboost/sdk/Libraries/e$a;

    invoke-virtual {p1, v0}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object p1

    const-string v0, "color"

    invoke-virtual {p1, v0}, Lcom/chartboost/sdk/Libraries/e$a;->c(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_6

    iput-boolean v1, p0, Lcom/chartboost/sdk/impl/ai;->w:Z

    :cond_6
    iget-object p1, p0, Lcom/chartboost/sdk/impl/ai;->f:Lcom/chartboost/sdk/Model/a;

    iget-object p1, p1, Lcom/chartboost/sdk/Model/a;->e:Lcom/chartboost/sdk/Model/a$d;

    sget-object v0, Lcom/chartboost/sdk/Model/a$d;->c:Lcom/chartboost/sdk/Model/a$d;

    if-ne p1, v0, :cond_7

    iget-object p1, p0, Lcom/chartboost/sdk/impl/ai;->m:Lcom/chartboost/sdk/Libraries/e$a;

    const-string v0, "post-video-reward-toaster"

    invoke-virtual {p1, v0}, Lcom/chartboost/sdk/Libraries/e$a;->c(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_7

    iput-boolean v1, p0, Lcom/chartboost/sdk/impl/ai;->y:Z

    :cond_7
    return v1
.end method

.method protected b(Landroid/content/Context;)Lcom/chartboost/sdk/f$a;
    .locals 2

    new-instance v0, Lcom/chartboost/sdk/impl/ai$a;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, v1}, Lcom/chartboost/sdk/impl/ai$a;-><init>(Lcom/chartboost/sdk/impl/ai;Landroid/content/Context;Lcom/chartboost/sdk/impl/ai$1;)V

    return-object v0
.end method

.method public d()V
    .locals 1

    invoke-super {p0}, Lcom/chartboost/sdk/impl/ah;->d()V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ai;->B:Lcom/chartboost/sdk/Libraries/j;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/j;->d()V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ai;->C:Lcom/chartboost/sdk/Libraries/j;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/j;->d()V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ai;->F:Lcom/chartboost/sdk/Libraries/j;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/j;->d()V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ai;->G:Lcom/chartboost/sdk/Libraries/j;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/j;->d()V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ai;->H:Lcom/chartboost/sdk/Libraries/j;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/j;->d()V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ai;->D:Lcom/chartboost/sdk/Libraries/j;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/j;->d()V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ai;->E:Lcom/chartboost/sdk/Libraries/j;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/j;->d()V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ai;->I:Lcom/chartboost/sdk/Libraries/j;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/j;->d()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ai;->B:Lcom/chartboost/sdk/Libraries/j;

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ai;->C:Lcom/chartboost/sdk/Libraries/j;

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ai;->F:Lcom/chartboost/sdk/Libraries/j;

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ai;->G:Lcom/chartboost/sdk/Libraries/j;

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ai;->H:Lcom/chartboost/sdk/Libraries/j;

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ai;->D:Lcom/chartboost/sdk/Libraries/j;

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ai;->E:Lcom/chartboost/sdk/Libraries/j;

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ai;->I:Lcom/chartboost/sdk/Libraries/j;

    return-void
.end method

.method public synthetic e()Lcom/chartboost/sdk/f$a;
    .locals 1

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ai;->p()Lcom/chartboost/sdk/impl/ai$a;

    move-result-object v0

    return-object v0
.end method

.method protected i()V
    .locals 1

    iget-boolean v0, p0, Lcom/chartboost/sdk/impl/ai;->w:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ai;->D:Lcom/chartboost/sdk/Libraries/j;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/j;->e()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ai;->E:Lcom/chartboost/sdk/Libraries/j;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/j;->e()Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/chartboost/sdk/impl/ai;->w:Z

    :cond_1
    iget-boolean v0, p0, Lcom/chartboost/sdk/impl/ai;->M:Z

    if-eqz v0, :cond_2

    invoke-super {p0}, Lcom/chartboost/sdk/impl/ah;->i()V

    return-void

    :cond_2
    sget-object v0, Lcom/chartboost/sdk/Model/CBError$CBImpressionError;->ERROR_DISPLAYING_VIEW:Lcom/chartboost/sdk/Model/CBError$CBImpressionError;

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/impl/ai;->a(Lcom/chartboost/sdk/Model/CBError$CBImpressionError;)V

    return-void
.end method

.method public j()Z
    .locals 3

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ai;->p()Lcom/chartboost/sdk/impl/ai$a;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/ai$a;->b(Z)Lcom/chartboost/sdk/impl/bk;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bk;->getVisibility()I

    move-result v0

    const/4 v2, 0x4

    if-eq v0, v2, :cond_1

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ai;->p()Lcom/chartboost/sdk/impl/ai$a;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/ai$a;->b(Z)Lcom/chartboost/sdk/impl/bk;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/bk;->getVisibility()I

    move-result v0

    const/16 v2, 0x8

    if-ne v0, v2, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ai;->p()Lcom/chartboost/sdk/impl/ai$a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/ai$a;->e()V

    :cond_1
    :goto_0
    return v1
.end method

.method public k()V
    .locals 2

    invoke-super {p0}, Lcom/chartboost/sdk/impl/ah;->k()V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ai;->p:Lcom/chartboost/sdk/impl/ai$b;

    sget-object v1, Lcom/chartboost/sdk/impl/ai$b;->b:Lcom/chartboost/sdk/impl/ai$b;

    if-ne v0, v1, :cond_0

    iget-boolean v0, p0, Lcom/chartboost/sdk/impl/ai;->N:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ai;->p()Lcom/chartboost/sdk/impl/ai$a;

    move-result-object v0

    invoke-static {v0}, Lcom/chartboost/sdk/impl/ai$a;->b(Lcom/chartboost/sdk/impl/ai$a;)Lcom/chartboost/sdk/impl/ao;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/ao;->b()Lcom/chartboost/sdk/impl/bg$a;

    move-result-object v0

    iget v1, p0, Lcom/chartboost/sdk/impl/ai;->t:I

    invoke-interface {v0, v1}, Lcom/chartboost/sdk/impl/bg$a;->a(I)V

    iget-boolean v0, p0, Lcom/chartboost/sdk/impl/ai;->O:Z

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ai;->p()Lcom/chartboost/sdk/impl/ai$a;

    move-result-object v0

    invoke-static {v0}, Lcom/chartboost/sdk/impl/ai$a;->b(Lcom/chartboost/sdk/impl/ai$a;)Lcom/chartboost/sdk/impl/ao;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/ao;->e()V

    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/chartboost/sdk/impl/ai;->O:Z

    iput-boolean v0, p0, Lcom/chartboost/sdk/impl/ai;->N:Z

    return-void
.end method

.method public l()V
    .locals 2

    invoke-super {p0}, Lcom/chartboost/sdk/impl/ah;->l()V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ai;->p:Lcom/chartboost/sdk/impl/ai$b;

    sget-object v1, Lcom/chartboost/sdk/impl/ai$b;->b:Lcom/chartboost/sdk/impl/ai$b;

    if-ne v0, v1, :cond_1

    iget-boolean v0, p0, Lcom/chartboost/sdk/impl/ai;->N:Z

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ai;->p()Lcom/chartboost/sdk/impl/ai$a;

    move-result-object v0

    invoke-static {v0}, Lcom/chartboost/sdk/impl/ai$a;->b(Lcom/chartboost/sdk/impl/ai$a;)Lcom/chartboost/sdk/impl/ao;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/ao;->i()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    iput-boolean v1, p0, Lcom/chartboost/sdk/impl/ai;->O:Z

    :cond_0
    iput-boolean v1, p0, Lcom/chartboost/sdk/impl/ai;->N:Z

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ai;->p()Lcom/chartboost/sdk/impl/ai$a;

    move-result-object v0

    invoke-static {v0}, Lcom/chartboost/sdk/impl/ai$a;->b(Lcom/chartboost/sdk/impl/ai$a;)Lcom/chartboost/sdk/impl/ao;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/ao;->g()V

    iget v0, p0, Lcom/chartboost/sdk/impl/ai;->q:I

    if-ge v0, v1, :cond_1

    iget-boolean v0, p0, Lcom/chartboost/sdk/impl/ai;->P:Z

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/chartboost/sdk/impl/ai;->x()V

    :cond_1
    return-void
.end method

.method public m()Z
    .locals 2

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ai;->f:Lcom/chartboost/sdk/Model/a;

    iget-object v0, v0, Lcom/chartboost/sdk/Model/a;->e:Lcom/chartboost/sdk/Model/a$d;

    sget-object v1, Lcom/chartboost/sdk/Model/a$d;->b:Lcom/chartboost/sdk/Model/a$d;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public n()V
    .locals 5

    new-instance v0, Lcom/chartboost/sdk/impl/bl$a;

    invoke-direct {v0}, Lcom/chartboost/sdk/impl/bl$a;-><init>()V

    iget-object v1, p0, Lcom/chartboost/sdk/impl/ai;->m:Lcom/chartboost/sdk/Libraries/e$a;

    const-string v2, "cancel-popup"

    invoke-virtual {v1, v2}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v1

    const-string v3, "title"

    invoke-virtual {v1, v3}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/chartboost/sdk/impl/bl$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/impl/bl$a;

    move-result-object v1

    iget-object v3, p0, Lcom/chartboost/sdk/impl/ai;->m:Lcom/chartboost/sdk/Libraries/e$a;

    invoke-virtual {v3, v2}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v3

    const-string v4, "text"

    invoke-virtual {v3, v4}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/chartboost/sdk/impl/bl$a;->b(Ljava/lang/String;)Lcom/chartboost/sdk/impl/bl$a;

    move-result-object v1

    iget-object v3, p0, Lcom/chartboost/sdk/impl/ai;->m:Lcom/chartboost/sdk/Libraries/e$a;

    invoke-virtual {v3, v2}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v3

    const-string v4, "confirm"

    invoke-virtual {v3, v4}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/chartboost/sdk/impl/bl$a;->d(Ljava/lang/String;)Lcom/chartboost/sdk/impl/bl$a;

    move-result-object v1

    iget-object v3, p0, Lcom/chartboost/sdk/impl/ai;->m:Lcom/chartboost/sdk/Libraries/e$a;

    invoke-virtual {v3, v2}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object v2

    const-string v3, "cancel"

    invoke-virtual {v2, v3}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/chartboost/sdk/impl/bl$a;->c(Ljava/lang/String;)Lcom/chartboost/sdk/impl/bl$a;

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ai;->p()Lcom/chartboost/sdk/impl/ai$a;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chartboost/sdk/impl/ai$a;->getContext()Landroid/content/Context;

    move-result-object v1

    new-instance v2, Lcom/chartboost/sdk/impl/ai$1;

    invoke-direct {v2, p0}, Lcom/chartboost/sdk/impl/ai$1;-><init>(Lcom/chartboost/sdk/impl/ai;)V

    invoke-virtual {v0, v1, v2}, Lcom/chartboost/sdk/impl/bl$a;->a(Landroid/content/Context;Lcom/chartboost/sdk/impl/bl$b;)Lcom/chartboost/sdk/impl/bl;

    return-void
.end method

.method public o()Z
    .locals 2

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ai;->p:Lcom/chartboost/sdk/impl/ai$b;

    sget-object v1, Lcom/chartboost/sdk/impl/ai$b;->b:Lcom/chartboost/sdk/impl/ai$b;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public p()Lcom/chartboost/sdk/impl/ai$a;
    .locals 1

    invoke-super {p0}, Lcom/chartboost/sdk/impl/ah;->e()Lcom/chartboost/sdk/f$a;

    move-result-object v0

    check-cast v0, Lcom/chartboost/sdk/impl/ai$a;

    return-object v0
.end method

.method protected q()V
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ai;->f:Lcom/chartboost/sdk/Model/a;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Model/a;->v()V

    return-void
.end method

.method protected r()Z
    .locals 5

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ai;->p:Lcom/chartboost/sdk/impl/ai$b;

    sget-object v1, Lcom/chartboost/sdk/impl/ai$b;->c:Lcom/chartboost/sdk/impl/ai$b;

    const/4 v2, 0x0

    if-ne v0, v1, :cond_0

    return v2

    :cond_0
    invoke-static {}, Lcom/chartboost/sdk/Libraries/CBUtility;->c()Lcom/chartboost/sdk/Libraries/f;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/f;->b()Z

    move-result v0

    iget-object v1, p0, Lcom/chartboost/sdk/impl/ai;->p:Lcom/chartboost/sdk/impl/ai$b;

    sget-object v3, Lcom/chartboost/sdk/impl/ai$b;->a:Lcom/chartboost/sdk/impl/ai$b;

    const/4 v4, 0x1

    if-ne v1, v3, :cond_3

    iget-boolean v1, p0, Lcom/chartboost/sdk/impl/ai;->L:Z

    if-nez v1, :cond_2

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    return v2

    :cond_2
    :goto_0
    return v4

    :cond_3
    iget-object v1, p0, Lcom/chartboost/sdk/impl/ai;->p:Lcom/chartboost/sdk/impl/ai$b;

    sget-object v3, Lcom/chartboost/sdk/impl/ai$b;->b:Lcom/chartboost/sdk/impl/ai$b;

    if-ne v1, v3, :cond_6

    iget-boolean v1, p0, Lcom/chartboost/sdk/impl/ai;->K:Z

    if-nez v1, :cond_5

    if-eqz v0, :cond_4

    goto :goto_1

    :cond_4
    return v2

    :cond_5
    :goto_1
    return v4

    :cond_6
    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ai;->p:Lcom/chartboost/sdk/impl/ai$b;

    sget-object v1, Lcom/chartboost/sdk/impl/ai$b;->c:Lcom/chartboost/sdk/impl/ai$b;

    if-eq v0, v1, :cond_7

    return v4

    :cond_7
    return v2
.end method

.method public s()Z
    .locals 1

    iget-boolean v0, p0, Lcom/chartboost/sdk/impl/ai;->P:Z

    return v0
.end method

.method public t()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/chartboost/sdk/impl/ai;->Q:Z

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ai;->s:Ljava/lang/String;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/bd;->b(Ljava/lang/String;)V

    sget-object v0, Lcom/chartboost/sdk/Model/CBError$CBImpressionError;->ERROR_PLAYING_VIDEO:Lcom/chartboost/sdk/Model/CBError$CBImpressionError;

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/impl/ai;->a(Lcom/chartboost/sdk/Model/CBError$CBImpressionError;)V

    return-void
.end method

.method public u()I
    .locals 1

    iget v0, p0, Lcom/chartboost/sdk/impl/ai;->u:I

    return v0
.end method

.method public v()I
    .locals 1

    iget v0, p0, Lcom/chartboost/sdk/impl/ai;->t:I

    return v0
.end method
