.class public Lcom/chartboost/sdk/impl/an;
.super Landroid/widget/LinearLayout;


# instance fields
.field private a:Landroid/graphics/Paint;

.field private b:F

.field private c:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/chartboost/sdk/impl/an;->b:F

    const/4 v0, 0x0

    iput v0, p0, Lcom/chartboost/sdk/impl/an;->c:I

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    const/high16 v1, 0x40a00000    # 5.0f

    mul-float p1, p1, v1

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-virtual {p0, p1, p1, p1, p1}, Lcom/chartboost/sdk/impl/an;->setPadding(IIII)V

    invoke-virtual {p0, v0}, Lcom/chartboost/sdk/impl/an;->setBaselineAligned(Z)V

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/chartboost/sdk/impl/an;->a:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    return-void
.end method


# virtual methods
.method public a(I)V
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/an;->a:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/an;->invalidate()V

    return-void
.end method

.method public b(I)V
    .locals 0

    iput p1, p0, Lcom/chartboost/sdk/impl/an;->c:I

    return-void
.end method

.method public onDraw(Landroid/graphics/Canvas;)V
    .locals 14

    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->onDraw(Landroid/graphics/Canvas;)V

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/an;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    iget v1, p0, Lcom/chartboost/sdk/impl/an;->c:I

    and-int/lit8 v1, v1, 0x1

    if-lez v1, :cond_0

    invoke-virtual {p1}, Landroid/graphics/Canvas;->getWidth()I

    move-result v1

    int-to-float v5, v1

    iget v1, p0, Lcom/chartboost/sdk/impl/an;->b:F

    mul-float v6, v1, v0

    iget-object v7, p0, Lcom/chartboost/sdk/impl/an;->a:Landroid/graphics/Paint;

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    move-object v8, v2

    goto :goto_0

    :cond_0
    move-object v8, p1

    :goto_0
    iget p1, p0, Lcom/chartboost/sdk/impl/an;->c:I

    and-int/lit8 p1, p1, 0x2

    if-lez p1, :cond_1

    invoke-virtual {v8}, Landroid/graphics/Canvas;->getWidth()I

    move-result p1

    int-to-float p1, p1

    iget v1, p0, Lcom/chartboost/sdk/impl/an;->b:F

    mul-float v1, v1, v0

    sub-float v9, p1, v1

    invoke-virtual {v8}, Landroid/graphics/Canvas;->getWidth()I

    move-result p1

    int-to-float v11, p1

    invoke-virtual {v8}, Landroid/graphics/Canvas;->getHeight()I

    move-result p1

    int-to-float v12, p1

    iget-object v13, p0, Lcom/chartboost/sdk/impl/an;->a:Landroid/graphics/Paint;

    const/4 v10, 0x0

    invoke-virtual/range {v8 .. v13}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    :cond_1
    iget p1, p0, Lcom/chartboost/sdk/impl/an;->c:I

    and-int/lit8 p1, p1, 0x4

    if-lez p1, :cond_2

    invoke-virtual {v8}, Landroid/graphics/Canvas;->getHeight()I

    move-result p1

    int-to-float p1, p1

    iget v1, p0, Lcom/chartboost/sdk/impl/an;->b:F

    mul-float v1, v1, v0

    sub-float v10, p1, v1

    invoke-virtual {v8}, Landroid/graphics/Canvas;->getWidth()I

    move-result p1

    int-to-float v11, p1

    invoke-virtual {v8}, Landroid/graphics/Canvas;->getHeight()I

    move-result p1

    int-to-float v12, p1

    iget-object v13, p0, Lcom/chartboost/sdk/impl/an;->a:Landroid/graphics/Paint;

    const/4 v9, 0x0

    invoke-virtual/range {v8 .. v13}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    :cond_2
    iget p1, p0, Lcom/chartboost/sdk/impl/an;->c:I

    and-int/lit8 p1, p1, 0x8

    if-lez p1, :cond_3

    iget p1, p0, Lcom/chartboost/sdk/impl/an;->b:F

    mul-float v11, p1, v0

    invoke-virtual {v8}, Landroid/graphics/Canvas;->getHeight()I

    move-result p1

    int-to-float v12, p1

    iget-object v13, p0, Lcom/chartboost/sdk/impl/an;->a:Landroid/graphics/Paint;

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-virtual/range {v8 .. v13}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    :cond_3
    return-void
.end method
