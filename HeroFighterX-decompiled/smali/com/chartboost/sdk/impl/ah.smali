.class public Lcom/chartboost/sdk/impl/ah;
.super Lcom/chartboost/sdk/f;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chartboost/sdk/impl/ah$a;
    }
.end annotation


# instance fields
.field protected k:Lcom/chartboost/sdk/Libraries/j;

.field protected l:Lcom/chartboost/sdk/Libraries/j;

.field protected m:Lcom/chartboost/sdk/Libraries/e$a;

.field protected n:Ljava/lang/String;

.field protected o:F

.field private p:Lcom/chartboost/sdk/Libraries/j;

.field private q:Lcom/chartboost/sdk/Libraries/j;

.field private r:Lcom/chartboost/sdk/Libraries/j;

.field private s:Lcom/chartboost/sdk/Libraries/j;


# direct methods
.method public constructor <init>(Lcom/chartboost/sdk/Model/a;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/chartboost/sdk/f;-><init>(Lcom/chartboost/sdk/Model/a;)V

    const/high16 p1, 0x3f800000    # 1.0f

    iput p1, p0, Lcom/chartboost/sdk/impl/ah;->o:F

    new-instance p1, Lcom/chartboost/sdk/Libraries/j;

    invoke-direct {p1, p0}, Lcom/chartboost/sdk/Libraries/j;-><init>(Lcom/chartboost/sdk/f;)V

    iput-object p1, p0, Lcom/chartboost/sdk/impl/ah;->p:Lcom/chartboost/sdk/Libraries/j;

    new-instance p1, Lcom/chartboost/sdk/Libraries/j;

    invoke-direct {p1, p0}, Lcom/chartboost/sdk/Libraries/j;-><init>(Lcom/chartboost/sdk/f;)V

    iput-object p1, p0, Lcom/chartboost/sdk/impl/ah;->q:Lcom/chartboost/sdk/Libraries/j;

    new-instance p1, Lcom/chartboost/sdk/Libraries/j;

    invoke-direct {p1, p0}, Lcom/chartboost/sdk/Libraries/j;-><init>(Lcom/chartboost/sdk/f;)V

    iput-object p1, p0, Lcom/chartboost/sdk/impl/ah;->k:Lcom/chartboost/sdk/Libraries/j;

    new-instance p1, Lcom/chartboost/sdk/Libraries/j;

    invoke-direct {p1, p0}, Lcom/chartboost/sdk/Libraries/j;-><init>(Lcom/chartboost/sdk/f;)V

    iput-object p1, p0, Lcom/chartboost/sdk/impl/ah;->l:Lcom/chartboost/sdk/Libraries/j;

    new-instance p1, Lcom/chartboost/sdk/Libraries/j;

    invoke-direct {p1, p0}, Lcom/chartboost/sdk/Libraries/j;-><init>(Lcom/chartboost/sdk/f;)V

    iput-object p1, p0, Lcom/chartboost/sdk/impl/ah;->r:Lcom/chartboost/sdk/Libraries/j;

    new-instance p1, Lcom/chartboost/sdk/Libraries/j;

    invoke-direct {p1, p0}, Lcom/chartboost/sdk/Libraries/j;-><init>(Lcom/chartboost/sdk/f;)V

    iput-object p1, p0, Lcom/chartboost/sdk/impl/ah;->s:Lcom/chartboost/sdk/Libraries/j;

    return-void
.end method

.method static synthetic a(Lcom/chartboost/sdk/impl/ah;)Lcom/chartboost/sdk/Libraries/j;
    .locals 0

    iget-object p0, p0, Lcom/chartboost/sdk/impl/ah;->p:Lcom/chartboost/sdk/Libraries/j;

    return-object p0
.end method

.method static synthetic b(Lcom/chartboost/sdk/impl/ah;)Lcom/chartboost/sdk/Libraries/j;
    .locals 0

    iget-object p0, p0, Lcom/chartboost/sdk/impl/ah;->q:Lcom/chartboost/sdk/Libraries/j;

    return-object p0
.end method

.method static synthetic c(Lcom/chartboost/sdk/impl/ah;)Lcom/chartboost/sdk/Libraries/j;
    .locals 0

    iget-object p0, p0, Lcom/chartboost/sdk/impl/ah;->r:Lcom/chartboost/sdk/Libraries/j;

    return-object p0
.end method

.method static synthetic d(Lcom/chartboost/sdk/impl/ah;)Lcom/chartboost/sdk/Libraries/j;
    .locals 0

    iget-object p0, p0, Lcom/chartboost/sdk/impl/ah;->s:Lcom/chartboost/sdk/Libraries/j;

    return-object p0
.end method

.method static synthetic e(Lcom/chartboost/sdk/impl/ah;)V
    .locals 0

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ah;->h()V

    return-void
.end method


# virtual methods
.method public a(Landroid/view/ViewGroup$LayoutParams;Lcom/chartboost/sdk/Libraries/j;F)V
    .locals 2

    invoke-virtual {p2}, Lcom/chartboost/sdk/Libraries/j;->b()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p2}, Lcom/chartboost/sdk/Libraries/j;->g()F

    move-result v1

    div-float/2addr v0, v1

    mul-float v0, v0, p3

    float-to-int v0, v0

    iput v0, p1, Landroid/view/ViewGroup$LayoutParams;->width:I

    invoke-virtual {p2}, Lcom/chartboost/sdk/Libraries/j;->c()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p2}, Lcom/chartboost/sdk/Libraries/j;->g()F

    move-result p2

    div-float/2addr v0, p2

    mul-float v0, v0, p3

    float-to-int p2, v0

    iput p2, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    return-void
.end method

.method public a(Lcom/chartboost/sdk/Libraries/e$a;)Z
    .locals 5

    invoke-super {p0, p1}, Lcom/chartboost/sdk/f;->a(Lcom/chartboost/sdk/Libraries/e$a;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    const-string v0, "ad_id"

    invoke-virtual {p1, v0}, Lcom/chartboost/sdk/Libraries/e$a;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ah;->n:Ljava/lang/String;

    const-string v0, "ux"

    invoke-virtual {p1, v0}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object p1

    iput-object p1, p0, Lcom/chartboost/sdk/impl/ah;->m:Lcom/chartboost/sdk/Libraries/e$a;

    iget-object p1, p0, Lcom/chartboost/sdk/impl/ah;->e:Lcom/chartboost/sdk/Libraries/e$a;

    const-string v0, "frame-portrait"

    invoke-virtual {p1, v0}, Lcom/chartboost/sdk/Libraries/e$a;->b(Ljava/lang/String;)Z

    move-result p1

    const-string v2, "close-portrait"

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/chartboost/sdk/impl/ah;->e:Lcom/chartboost/sdk/Libraries/e$a;

    invoke-virtual {p1, v2}, Lcom/chartboost/sdk/Libraries/e$a;->b(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    :cond_1
    iput-boolean v1, p0, Lcom/chartboost/sdk/impl/ah;->i:Z

    :cond_2
    iget-object p1, p0, Lcom/chartboost/sdk/impl/ah;->e:Lcom/chartboost/sdk/Libraries/e$a;

    const-string v3, "frame-landscape"

    invoke-virtual {p1, v3}, Lcom/chartboost/sdk/Libraries/e$a;->b(Ljava/lang/String;)Z

    move-result p1

    const-string v4, "close-landscape"

    if-nez p1, :cond_3

    iget-object p1, p0, Lcom/chartboost/sdk/impl/ah;->e:Lcom/chartboost/sdk/Libraries/e$a;

    invoke-virtual {p1, v4}, Lcom/chartboost/sdk/Libraries/e$a;->b(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_4

    :cond_3
    iput-boolean v1, p0, Lcom/chartboost/sdk/impl/ah;->j:Z

    :cond_4
    iget-object p1, p0, Lcom/chartboost/sdk/impl/ah;->q:Lcom/chartboost/sdk/Libraries/j;

    invoke-virtual {p1, v3}, Lcom/chartboost/sdk/Libraries/j;->a(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/chartboost/sdk/impl/ah;->p:Lcom/chartboost/sdk/Libraries/j;

    invoke-virtual {p1, v0}, Lcom/chartboost/sdk/Libraries/j;->a(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/chartboost/sdk/impl/ah;->l:Lcom/chartboost/sdk/Libraries/j;

    invoke-virtual {p1, v4}, Lcom/chartboost/sdk/Libraries/j;->a(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/chartboost/sdk/impl/ah;->k:Lcom/chartboost/sdk/Libraries/j;

    invoke-virtual {p1, v2}, Lcom/chartboost/sdk/Libraries/j;->a(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/chartboost/sdk/impl/ah;->e:Lcom/chartboost/sdk/Libraries/e$a;

    const-string v0, "ad-portrait"

    invoke-virtual {p1, v0}, Lcom/chartboost/sdk/Libraries/e$a;->b(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_5

    iput-boolean v1, p0, Lcom/chartboost/sdk/impl/ah;->i:Z

    :cond_5
    iget-object p1, p0, Lcom/chartboost/sdk/impl/ah;->e:Lcom/chartboost/sdk/Libraries/e$a;

    const-string v2, "ad-landscape"

    invoke-virtual {p1, v2}, Lcom/chartboost/sdk/Libraries/e$a;->b(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_6

    iput-boolean v1, p0, Lcom/chartboost/sdk/impl/ah;->j:Z

    :cond_6
    iget-object p1, p0, Lcom/chartboost/sdk/impl/ah;->s:Lcom/chartboost/sdk/Libraries/j;

    invoke-virtual {p1, v2}, Lcom/chartboost/sdk/Libraries/j;->a(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/chartboost/sdk/impl/ah;->r:Lcom/chartboost/sdk/Libraries/j;

    invoke-virtual {p1, v0}, Lcom/chartboost/sdk/Libraries/j;->a(Ljava/lang/String;)V

    const/4 p1, 0x1

    return p1
.end method

.method protected b(Ljava/lang/String;)Landroid/graphics/Point;
    .locals 3

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ah;->e:Lcom/chartboost/sdk/Libraries/e$a;

    invoke-virtual {v0, p1}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object p1

    const-string v0, "offset"

    invoke-virtual {p1, v0}, Lcom/chartboost/sdk/Libraries/e$a;->a(Ljava/lang/String;)Lcom/chartboost/sdk/Libraries/e$a;

    move-result-object p1

    invoke-virtual {p1}, Lcom/chartboost/sdk/Libraries/e$a;->c()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Landroid/graphics/Point;

    const-string v1, "x"

    invoke-virtual {p1, v1}, Lcom/chartboost/sdk/Libraries/e$a;->f(Ljava/lang/String;)I

    move-result v1

    const-string v2, "y"

    invoke-virtual {p1, v2}, Lcom/chartboost/sdk/Libraries/e$a;->f(Ljava/lang/String;)I

    move-result p1

    invoke-direct {v0, v1, p1}, Landroid/graphics/Point;-><init>(II)V

    return-object v0

    :cond_0
    new-instance p1, Landroid/graphics/Point;

    const/4 v0, 0x0

    invoke-direct {p1, v0, v0}, Landroid/graphics/Point;-><init>(II)V

    return-object p1
.end method

.method protected b(Landroid/content/Context;)Lcom/chartboost/sdk/f$a;
    .locals 1

    new-instance v0, Lcom/chartboost/sdk/impl/ah$a;

    invoke-direct {v0, p0, p1}, Lcom/chartboost/sdk/impl/ah$a;-><init>(Lcom/chartboost/sdk/impl/ah;Landroid/content/Context;)V

    return-object v0
.end method

.method public d()V
    .locals 1

    invoke-super {p0}, Lcom/chartboost/sdk/f;->d()V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ah;->q:Lcom/chartboost/sdk/Libraries/j;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/j;->d()V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ah;->p:Lcom/chartboost/sdk/Libraries/j;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/j;->d()V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ah;->l:Lcom/chartboost/sdk/Libraries/j;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/j;->d()V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ah;->k:Lcom/chartboost/sdk/Libraries/j;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/j;->d()V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ah;->s:Lcom/chartboost/sdk/Libraries/j;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/j;->d()V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ah;->r:Lcom/chartboost/sdk/Libraries/j;

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/j;->d()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ah;->q:Lcom/chartboost/sdk/Libraries/j;

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ah;->p:Lcom/chartboost/sdk/Libraries/j;

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ah;->l:Lcom/chartboost/sdk/Libraries/j;

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ah;->k:Lcom/chartboost/sdk/Libraries/j;

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ah;->s:Lcom/chartboost/sdk/Libraries/j;

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ah;->r:Lcom/chartboost/sdk/Libraries/j;

    return-void
.end method
