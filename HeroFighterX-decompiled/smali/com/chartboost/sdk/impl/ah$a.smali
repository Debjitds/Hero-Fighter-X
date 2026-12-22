.class public Lcom/chartboost/sdk/impl/ah$a;
.super Lcom/chartboost/sdk/f$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chartboost/sdk/impl/ah;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation


# instance fields
.field protected b:Lcom/chartboost/sdk/impl/bj;

.field protected c:Lcom/chartboost/sdk/impl/bk;

.field protected d:Lcom/chartboost/sdk/impl/bk;

.field protected e:Landroid/widget/ImageView;

.field final synthetic f:Lcom/chartboost/sdk/impl/ah;

.field private g:Z


# direct methods
.method protected constructor <init>(Lcom/chartboost/sdk/impl/ah;Landroid/content/Context;)V
    .locals 3

    iput-object p1, p0, Lcom/chartboost/sdk/impl/ah$a;->f:Lcom/chartboost/sdk/impl/ah;

    invoke-direct {p0, p1, p2}, Lcom/chartboost/sdk/f$a;-><init>(Lcom/chartboost/sdk/f;Landroid/content/Context;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/chartboost/sdk/impl/ah$a;->g:Z

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/impl/ah$a;->setBackgroundColor(I)V

    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/impl/ah$a;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Lcom/chartboost/sdk/impl/bj;

    invoke-direct {v0, p2}, Lcom/chartboost/sdk/impl/bj;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ah$a;->b:Lcom/chartboost/sdk/impl/bj;

    new-instance v2, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v2, v1, v1}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, v2}, Lcom/chartboost/sdk/impl/ah$a;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Lcom/chartboost/sdk/impl/ah$a$1;

    invoke-direct {v0, p0, p2, p1}, Lcom/chartboost/sdk/impl/ah$a$1;-><init>(Lcom/chartboost/sdk/impl/ah$a;Landroid/content/Context;Lcom/chartboost/sdk/impl/ah;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ah$a;->d:Lcom/chartboost/sdk/impl/bk;

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/impl/ah$a;->a(Landroid/view/View;)V

    new-instance p1, Landroid/widget/ImageView;

    invoke-direct {p1, p2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/chartboost/sdk/impl/ah$a;->e:Landroid/widget/ImageView;

    const/high16 p2, -0x1000000

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setBackgroundColor(I)V

    iget-object p1, p0, Lcom/chartboost/sdk/impl/ah$a;->e:Landroid/widget/ImageView;

    invoke-virtual {p0, p1}, Lcom/chartboost/sdk/impl/ah$a;->addView(Landroid/view/View;)V

    iget-object p1, p0, Lcom/chartboost/sdk/impl/ah$a;->d:Lcom/chartboost/sdk/impl/bk;

    invoke-virtual {p0, p1}, Lcom/chartboost/sdk/impl/ah$a;->addView(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method protected a(FF)V
    .locals 0

    iget-object p1, p0, Lcom/chartboost/sdk/impl/ah$a;->f:Lcom/chartboost/sdk/impl/ah;

    const/4 p2, 0x0

    invoke-virtual {p1, p2, p2}, Lcom/chartboost/sdk/impl/ah;->a(Ljava/lang/String;Lcom/chartboost/sdk/Libraries/e$a;)Z

    return-void
.end method

.method protected a(II)V
    .locals 12

    iget-boolean v0, p0, Lcom/chartboost/sdk/impl/ah$a;->g:Z

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ah$a;->d()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/chartboost/sdk/impl/ah$a;->g:Z

    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/ah$a;->f:Lcom/chartboost/sdk/impl/ah;

    invoke-virtual {v0}, Lcom/chartboost/sdk/impl/ah;->a()Lcom/chartboost/sdk/Libraries/f;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chartboost/sdk/Libraries/f;->b()Z

    move-result v0

    iget-object v1, p0, Lcom/chartboost/sdk/impl/ah$a;->f:Lcom/chartboost/sdk/impl/ah;

    if-eqz v0, :cond_1

    invoke-static {v1}, Lcom/chartboost/sdk/impl/ah;->a(Lcom/chartboost/sdk/impl/ah;)Lcom/chartboost/sdk/Libraries/j;

    move-result-object v1

    goto :goto_0

    :cond_1
    invoke-static {v1}, Lcom/chartboost/sdk/impl/ah;->b(Lcom/chartboost/sdk/impl/ah;)Lcom/chartboost/sdk/Libraries/j;

    move-result-object v1

    :goto_0
    iget-object v2, p0, Lcom/chartboost/sdk/impl/ah$a;->f:Lcom/chartboost/sdk/impl/ah;

    if-eqz v0, :cond_2

    iget-object v2, v2, Lcom/chartboost/sdk/impl/ah;->k:Lcom/chartboost/sdk/Libraries/j;

    goto :goto_1

    :cond_2
    iget-object v2, v2, Lcom/chartboost/sdk/impl/ah;->l:Lcom/chartboost/sdk/Libraries/j;

    :goto_1
    new-instance v3, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v3, v4, v4}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    new-instance v5, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v5, v4, v4}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    iget-object v6, p0, Lcom/chartboost/sdk/impl/ah$a;->f:Lcom/chartboost/sdk/impl/ah;

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-virtual {v6, v3, v1, v7}, Lcom/chartboost/sdk/impl/ah;->a(Landroid/view/ViewGroup$LayoutParams;Lcom/chartboost/sdk/Libraries/j;F)V

    int-to-float v6, p1

    iget v8, v3, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    int-to-float v8, v8

    div-float/2addr v6, v8

    int-to-float v8, p2

    iget v9, v3, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    int-to-float v9, v9

    div-float/2addr v8, v9

    invoke-static {v6, v8}, Ljava/lang/Math;->min(FF)F

    move-result v6

    iget-object v8, p0, Lcom/chartboost/sdk/impl/ah$a;->f:Lcom/chartboost/sdk/impl/ah;

    invoke-static {v6, v7}, Ljava/lang/Math;->min(FF)F

    move-result v6

    iput v6, v8, Lcom/chartboost/sdk/impl/ah;->o:F

    iget v6, v3, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    int-to-float v6, v6

    iget-object v8, p0, Lcom/chartboost/sdk/impl/ah$a;->f:Lcom/chartboost/sdk/impl/ah;

    iget v8, v8, Lcom/chartboost/sdk/impl/ah;->o:F

    mul-float v6, v6, v8

    float-to-int v6, v6

    iput v6, v3, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    iget v6, v3, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    int-to-float v6, v6

    iget-object v8, p0, Lcom/chartboost/sdk/impl/ah$a;->f:Lcom/chartboost/sdk/impl/ah;

    iget v8, v8, Lcom/chartboost/sdk/impl/ah;->o:F

    mul-float v6, v6, v8

    float-to-int v6, v6

    iput v6, v3, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    iget-object v6, p0, Lcom/chartboost/sdk/impl/ah$a;->f:Lcom/chartboost/sdk/impl/ah;

    if-eqz v0, :cond_3

    const-string v8, "frame-portrait"

    goto :goto_2

    :cond_3
    const-string v8, "frame-landscape"

    :goto_2
    invoke-virtual {v6, v8}, Lcom/chartboost/sdk/impl/ah;->b(Ljava/lang/String;)Landroid/graphics/Point;

    move-result-object v6

    iget v8, v3, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    sub-int v8, p1, v8

    int-to-float v8, v8

    const/high16 v9, 0x40000000    # 2.0f

    div-float/2addr v8, v9

    iget v10, v6, Landroid/graphics/Point;->x:I

    int-to-float v10, v10

    invoke-virtual {v1}, Lcom/chartboost/sdk/Libraries/j;->g()F

    move-result v11

    div-float/2addr v10, v11

    iget-object v11, p0, Lcom/chartboost/sdk/impl/ah$a;->f:Lcom/chartboost/sdk/impl/ah;

    iget v11, v11, Lcom/chartboost/sdk/impl/ah;->o:F

    mul-float v10, v10, v11

    add-float/2addr v8, v10

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    iput v8, v3, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    iget v8, v3, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    sub-int v8, p2, v8

    int-to-float v8, v8

    div-float/2addr v8, v9

    iget v6, v6, Landroid/graphics/Point;->y:I

    int-to-float v6, v6

    invoke-virtual {v1}, Lcom/chartboost/sdk/Libraries/j;->g()F

    move-result v10

    div-float/2addr v6, v10

    iget-object v10, p0, Lcom/chartboost/sdk/impl/ah$a;->f:Lcom/chartboost/sdk/impl/ah;

    iget v10, v10, Lcom/chartboost/sdk/impl/ah;->o:F

    mul-float v6, v6, v10

    add-float/2addr v6, v8

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    iput v6, v3, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    iget-object v6, p0, Lcom/chartboost/sdk/impl/ah$a;->f:Lcom/chartboost/sdk/impl/ah;

    invoke-virtual {v6, v5, v2, v7}, Lcom/chartboost/sdk/impl/ah;->a(Landroid/view/ViewGroup$LayoutParams;Lcom/chartboost/sdk/Libraries/j;F)V

    iget-object v6, p0, Lcom/chartboost/sdk/impl/ah$a;->f:Lcom/chartboost/sdk/impl/ah;

    if-eqz v0, :cond_4

    const-string v7, "close-portrait"

    goto :goto_3

    :cond_4
    const-string v7, "close-landscape"

    :goto_3
    invoke-virtual {v6, v7}, Lcom/chartboost/sdk/impl/ah;->b(Ljava/lang/String;)Landroid/graphics/Point;

    move-result-object v6

    iget v7, v6, Landroid/graphics/Point;->x:I

    if-nez v7, :cond_5

    iget v7, v6, Landroid/graphics/Point;->y:I

    if-nez v7, :cond_5

    iget v6, v3, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    iget v7, v3, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    iget v8, v5, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    neg-int v8, v8

    int-to-float v8, v8

    div-float/2addr v8, v9

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    iget v10, v3, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    iget v11, v5, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    neg-int v11, v11

    int-to-float v11, v11

    div-float/2addr v11, v9

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v11

    add-int/2addr v6, v7

    add-int/2addr v6, v8

    add-int/2addr v10, v11

    goto :goto_4

    :cond_5
    iget v7, v3, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    int-to-float v7, v7

    iget v8, v3, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    int-to-float v8, v8

    div-float/2addr v8, v9

    add-float/2addr v7, v8

    iget v8, v6, Landroid/graphics/Point;->x:I

    int-to-float v8, v8

    add-float/2addr v7, v8

    iget v8, v5, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    int-to-float v8, v8

    div-float/2addr v8, v9

    sub-float/2addr v7, v8

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    iget v8, v3, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    int-to-float v8, v8

    iget v10, v3, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    int-to-float v10, v10

    div-float/2addr v10, v9

    iget v6, v6, Landroid/graphics/Point;->y:I

    int-to-float v6, v6

    add-float/2addr v8, v10

    add-float/2addr v6, v8

    iget v8, v5, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    int-to-float v8, v8

    div-float/2addr v8, v9

    sub-float/2addr v6, v8

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v10

    move v6, v7

    :goto_4
    const/4 v7, 0x0

    invoke-static {v7, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    iget v8, v5, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    sub-int v8, p1, v8

    invoke-static {v6, v8}, Ljava/lang/Math;->min(II)I

    move-result v6

    iput v6, v5, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    invoke-static {v7, v10}, Ljava/lang/Math;->max(II)I

    move-result v6

    iget v7, v5, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    sub-int v7, p2, v7

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    iput v6, v5, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    iget-object v6, p0, Lcom/chartboost/sdk/impl/ah$a;->b:Lcom/chartboost/sdk/impl/bj;

    invoke-virtual {v6, v3}, Lcom/chartboost/sdk/impl/bj;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v3, p0, Lcom/chartboost/sdk/impl/ah$a;->c:Lcom/chartboost/sdk/impl/bk;

    invoke-virtual {v3, v5}, Lcom/chartboost/sdk/impl/bk;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v3, p0, Lcom/chartboost/sdk/impl/ah$a;->b:Lcom/chartboost/sdk/impl/bj;

    sget-object v5, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v3, v5}, Lcom/chartboost/sdk/impl/bj;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    iget-object v3, p0, Lcom/chartboost/sdk/impl/ah$a;->b:Lcom/chartboost/sdk/impl/bj;

    invoke-virtual {v3, v1}, Lcom/chartboost/sdk/impl/bj;->a(Lcom/chartboost/sdk/Libraries/j;)V

    iget-object v1, p0, Lcom/chartboost/sdk/impl/ah$a;->c:Lcom/chartboost/sdk/impl/bk;

    invoke-virtual {v1, v2}, Lcom/chartboost/sdk/impl/bk;->a(Lcom/chartboost/sdk/Libraries/j;)V

    iget-object v1, p0, Lcom/chartboost/sdk/impl/ah$a;->f:Lcom/chartboost/sdk/impl/ah;

    if-eqz v0, :cond_6

    invoke-static {v1}, Lcom/chartboost/sdk/impl/ah;->c(Lcom/chartboost/sdk/impl/ah;)Lcom/chartboost/sdk/Libraries/j;

    move-result-object v1

    goto :goto_5

    :cond_6
    invoke-static {v1}, Lcom/chartboost/sdk/impl/ah;->d(Lcom/chartboost/sdk/impl/ah;)Lcom/chartboost/sdk/Libraries/j;

    move-result-object v1

    :goto_5
    new-instance v2, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v2, v4, v4}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    iget-object v3, p0, Lcom/chartboost/sdk/impl/ah$a;->f:Lcom/chartboost/sdk/impl/ah;

    iget v4, v3, Lcom/chartboost/sdk/impl/ah;->o:F

    invoke-virtual {v3, v2, v1, v4}, Lcom/chartboost/sdk/impl/ah;->a(Landroid/view/ViewGroup$LayoutParams;Lcom/chartboost/sdk/Libraries/j;F)V

    iget-object v3, p0, Lcom/chartboost/sdk/impl/ah$a;->f:Lcom/chartboost/sdk/impl/ah;

    if-eqz v0, :cond_7

    const-string v0, "ad-portrait"

    goto :goto_6

    :cond_7
    const-string v0, "ad-landscape"

    :goto_6
    invoke-virtual {v3, v0}, Lcom/chartboost/sdk/impl/ah;->b(Ljava/lang/String;)Landroid/graphics/Point;

    move-result-object v0

    iget v3, v2, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    sub-int/2addr p1, v3

    int-to-float p1, p1

    div-float/2addr p1, v9

    iget v3, v0, Landroid/graphics/Point;->x:I

    int-to-float v3, v3

    invoke-virtual {v1}, Lcom/chartboost/sdk/Libraries/j;->g()F

    move-result v4

    div-float/2addr v3, v4

    iget-object v4, p0, Lcom/chartboost/sdk/impl/ah$a;->f:Lcom/chartboost/sdk/impl/ah;

    iget v4, v4, Lcom/chartboost/sdk/impl/ah;->o:F

    mul-float v3, v3, v4

    add-float/2addr p1, v3

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    iput p1, v2, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    iget p1, v2, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    sub-int/2addr p2, p1

    int-to-float p1, p2

    div-float/2addr p1, v9

    iget p2, v0, Landroid/graphics/Point;->y:I

    int-to-float p2, p2

    invoke-virtual {v1}, Lcom/chartboost/sdk/Libraries/j;->g()F

    move-result v0

    div-float/2addr p2, v0

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ah$a;->f:Lcom/chartboost/sdk/impl/ah;

    iget v0, v0, Lcom/chartboost/sdk/impl/ah;->o:F

    mul-float p2, p2, v0

    add-float/2addr p2, p1

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p1

    iput p1, v2, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    iget-object p1, p0, Lcom/chartboost/sdk/impl/ah$a;->e:Landroid/widget/ImageView;

    invoke-virtual {p1, v2}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object p1, p0, Lcom/chartboost/sdk/impl/ah$a;->d:Lcom/chartboost/sdk/impl/bk;

    invoke-virtual {p1, v2}, Lcom/chartboost/sdk/impl/bk;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object p1, p0, Lcom/chartboost/sdk/impl/ah$a;->d:Lcom/chartboost/sdk/impl/bk;

    sget-object p2, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p1, p2}, Lcom/chartboost/sdk/impl/bk;->a(Landroid/widget/ImageView$ScaleType;)V

    iget-object p1, p0, Lcom/chartboost/sdk/impl/ah$a;->d:Lcom/chartboost/sdk/impl/bk;

    invoke-virtual {p1, v1}, Lcom/chartboost/sdk/impl/bk;->a(Lcom/chartboost/sdk/Libraries/j;)V

    return-void
.end method

.method public b()V
    .locals 1

    invoke-super {p0}, Lcom/chartboost/sdk/f$a;->b()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ah$a;->b:Lcom/chartboost/sdk/impl/bj;

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ah$a;->c:Lcom/chartboost/sdk/impl/bk;

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ah$a;->d:Lcom/chartboost/sdk/impl/bk;

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ah$a;->e:Landroid/widget/ImageView;

    return-void
.end method

.method protected d()V
    .locals 2

    new-instance v0, Lcom/chartboost/sdk/impl/ah$a$2;

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/ah$a;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/chartboost/sdk/impl/ah$a$2;-><init>(Lcom/chartboost/sdk/impl/ah$a;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chartboost/sdk/impl/ah$a;->c:Lcom/chartboost/sdk/impl/bk;

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/impl/ah$a;->addView(Landroid/view/View;)V

    return-void
.end method

.method protected e()V
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/ah$a;->f:Lcom/chartboost/sdk/impl/ah;

    invoke-static {v0}, Lcom/chartboost/sdk/impl/ah;->e(Lcom/chartboost/sdk/impl/ah;)V

    return-void
.end method
