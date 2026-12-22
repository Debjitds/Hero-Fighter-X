.class Lcom/jirbo/adcolony/ac;
.super Lcom/jirbo/adcolony/h;


# instance fields
.field H:Z

.field I:Z


# direct methods
.method public constructor <init>(Ljava/lang/String;Lcom/jirbo/adcolony/AdColonyV4VCAd;)V
    .locals 2

    invoke-direct {p0}, Lcom/jirbo/adcolony/h;-><init>()V

    iput-object p1, p0, Lcom/jirbo/adcolony/ac;->F:Ljava/lang/String;

    iput-object p2, p0, Lcom/jirbo/adcolony/ac;->G:Lcom/jirbo/adcolony/AdColonyV4VCAd;

    invoke-virtual {p0}, Lcom/jirbo/adcolony/ac;->a()Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/jirbo/adcolony/AdColony;->activity()Landroid/app/Activity;

    move-result-object p1

    new-instance p2, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v0, 0x11

    const/4 v1, -0x1

    invoke-direct {p2, v1, v1, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {p1, p0, p2}, Landroid/app/Activity;->addContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-boolean p1, p0, Lcom/jirbo/adcolony/ac;->n:Z

    if-eqz p1, :cond_1

    iget p1, p0, Lcom/jirbo/adcolony/ac;->D:I

    add-int/lit8 p1, p1, 0x14

    iput p1, p0, Lcom/jirbo/adcolony/ac;->D:I

    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method public onDraw(Landroid/graphics/Canvas;)V
    .locals 19

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual {v0}, Lcom/jirbo/adcolony/ac;->c()V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-wide v4, v0, Lcom/jirbo/adcolony/ac;->w:J

    sub-long/2addr v2, v4

    long-to-int v3, v2

    mul-int/lit16 v3, v3, 0xff

    div-int/lit16 v3, v3, 0x3e8

    const/16 v2, 0x80

    if-le v3, v2, :cond_0

    const/16 v3, 0x80

    :cond_0
    const/4 v4, 0x0

    invoke-virtual {v1, v3, v4, v4, v4}, Landroid/graphics/Canvas;->drawARGB(IIII)V

    iget-object v4, v0, Lcom/jirbo/adcolony/ac;->a:Lcom/jirbo/adcolony/ADCImage;

    iget v5, v0, Lcom/jirbo/adcolony/ac;->x:I

    iget v6, v0, Lcom/jirbo/adcolony/ac;->y:I

    invoke-virtual {v4, v1, v5, v6}, Lcom/jirbo/adcolony/ADCImage;->a(Landroid/graphics/Canvas;II)V

    invoke-virtual {v0}, Lcom/jirbo/adcolony/ac;->b()I

    move-result v4

    mul-int/lit8 v4, v4, 0x3

    div-int/lit8 v4, v4, 0x2

    iget-object v5, v0, Lcom/jirbo/adcolony/ac;->G:Lcom/jirbo/adcolony/AdColonyV4VCAd;

    invoke-virtual {v5}, Lcom/jirbo/adcolony/AdColonyV4VCAd;->getRemainingViewsUntilReward()I

    move-result v5

    iget-object v6, v0, Lcom/jirbo/adcolony/ac;->G:Lcom/jirbo/adcolony/AdColonyV4VCAd;

    invoke-virtual {v6}, Lcom/jirbo/adcolony/AdColonyV4VCAd;->getViewsPerReward()I

    move-result v6

    const/4 v7, 0x1

    const-string v8, ""

    if-ne v6, v7, :cond_2

    iget-object v5, v0, Lcom/jirbo/adcolony/ac;->F:Ljava/lang/String;

    invoke-virtual {v0, v5, v8}, Lcom/jirbo/adcolony/ac;->a(Ljava/lang/String;Ljava/lang/String;)V

    sget-boolean v5, Lcom/jirbo/adcolony/ac;->s:Z

    const-string v6, "."

    const-string v7, "Watch a video to earn"

    if-nez v5, :cond_1

    iget v5, v0, Lcom/jirbo/adcolony/ac;->z:I

    iget v8, v0, Lcom/jirbo/adcolony/ac;->A:I

    int-to-double v8, v8

    int-to-double v10, v4

    iget-wide v12, v0, Lcom/jirbo/adcolony/ac;->i:D

    mul-double v12, v12, v10

    sub-double/2addr v8, v12

    double-to-int v4, v8

    invoke-virtual {v0, v7, v5, v4, v1}, Lcom/jirbo/adcolony/ac;->a(Ljava/lang/String;IILandroid/graphics/Canvas;)V

    sget-object v4, Lcom/jirbo/adcolony/ac;->q:Ljava/lang/String;

    iget v5, v0, Lcom/jirbo/adcolony/ac;->z:I

    iget v7, v0, Lcom/jirbo/adcolony/ac;->A:I

    int-to-double v7, v7

    iget-wide v12, v0, Lcom/jirbo/adcolony/ac;->j:D

    mul-double v12, v12, v10

    sub-double/2addr v7, v12

    double-to-int v7, v7

    invoke-virtual {v0, v4, v5, v7, v1}, Lcom/jirbo/adcolony/ac;->a(Ljava/lang/String;IILandroid/graphics/Canvas;)V

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v5, Lcom/jirbo/adcolony/ac;->r:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iget v5, v0, Lcom/jirbo/adcolony/ac;->z:I

    iget v6, v0, Lcom/jirbo/adcolony/ac;->A:I

    int-to-double v6, v6

    iget-wide v8, v0, Lcom/jirbo/adcolony/ac;->k:D

    goto :goto_0

    :cond_1
    iget v5, v0, Lcom/jirbo/adcolony/ac;->z:I

    iget v8, v0, Lcom/jirbo/adcolony/ac;->A:I

    int-to-double v8, v8

    int-to-double v10, v4

    iget-wide v12, v0, Lcom/jirbo/adcolony/ac;->l:D

    mul-double v12, v12, v10

    sub-double/2addr v8, v12

    double-to-int v4, v8

    invoke-virtual {v0, v7, v5, v4, v1}, Lcom/jirbo/adcolony/ac;->a(Ljava/lang/String;IILandroid/graphics/Canvas;)V

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v5, Lcom/jirbo/adcolony/ac;->q:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iget v5, v0, Lcom/jirbo/adcolony/ac;->z:I

    iget v6, v0, Lcom/jirbo/adcolony/ac;->A:I

    int-to-double v6, v6

    iget-wide v8, v0, Lcom/jirbo/adcolony/ac;->m:D

    :goto_0
    mul-double v10, v10, v8

    sub-double/2addr v6, v10

    double-to-int v6, v6

    invoke-virtual {v0, v4, v5, v6, v1}, Lcom/jirbo/adcolony/ac;->a(Ljava/lang/String;IILandroid/graphics/Canvas;)V

    move/from16 v16, v3

    goto/16 :goto_3

    :cond_2
    if-ne v5, v7, :cond_3

    const-string v6, "video"

    goto :goto_1

    :cond_3
    const-string v6, "videos"

    :goto_1
    iget-object v7, v0, Lcom/jirbo/adcolony/ac;->F:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, " more "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, " to earn )?"

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v0, v7, v9}, Lcom/jirbo/adcolony/ac;->a(Ljava/lang/String;Ljava/lang/String;)V

    sget-boolean v7, Lcom/jirbo/adcolony/ac;->s:Z

    const-string v9, ")?"

    const-string v11, " to earn "

    const-string v12, "Watch a sponsored video now (Only"

    if-nez v7, :cond_4

    iget v7, v0, Lcom/jirbo/adcolony/ac;->z:I

    iget v13, v0, Lcom/jirbo/adcolony/ac;->A:I

    int-to-double v13, v13

    move/from16 v16, v3

    int-to-double v2, v4

    move-wide/from16 v17, v2

    iget-wide v2, v0, Lcom/jirbo/adcolony/ac;->i:D

    mul-double v2, v2, v17

    sub-double/2addr v13, v2

    double-to-int v2, v13

    invoke-virtual {v0, v12, v7, v2, v1}, Lcom/jirbo/adcolony/ac;->a(Ljava/lang/String;IILandroid/graphics/Canvas;)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Lcom/jirbo/adcolony/ac;->q:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget v3, v0, Lcom/jirbo/adcolony/ac;->z:I

    iget v4, v0, Lcom/jirbo/adcolony/ac;->A:I

    int-to-double v4, v4

    iget-wide v6, v0, Lcom/jirbo/adcolony/ac;->j:D

    mul-double v6, v6, v17

    sub-double/2addr v4, v6

    double-to-int v4, v4

    invoke-virtual {v0, v2, v3, v4, v1}, Lcom/jirbo/adcolony/ac;->a(Ljava/lang/String;IILandroid/graphics/Canvas;)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcom/jirbo/adcolony/ac;->r:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget v3, v0, Lcom/jirbo/adcolony/ac;->z:I

    iget v4, v0, Lcom/jirbo/adcolony/ac;->A:I

    int-to-double v4, v4

    iget-wide v6, v0, Lcom/jirbo/adcolony/ac;->k:D

    goto :goto_2

    :cond_4
    move/from16 v16, v3

    iget v2, v0, Lcom/jirbo/adcolony/ac;->z:I

    iget v3, v0, Lcom/jirbo/adcolony/ac;->A:I

    int-to-double v13, v3

    int-to-double v3, v4

    move-wide/from16 v17, v3

    iget-wide v3, v0, Lcom/jirbo/adcolony/ac;->l:D

    mul-double v3, v3, v17

    sub-double/2addr v13, v3

    double-to-int v3, v13

    invoke-virtual {v0, v12, v2, v3, v1}, Lcom/jirbo/adcolony/ac;->a(Ljava/lang/String;IILandroid/graphics/Canvas;)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Lcom/jirbo/adcolony/ac;->q:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget v3, v0, Lcom/jirbo/adcolony/ac;->z:I

    iget v4, v0, Lcom/jirbo/adcolony/ac;->A:I

    int-to-double v4, v4

    iget-wide v6, v0, Lcom/jirbo/adcolony/ac;->m:D

    :goto_2
    mul-double v6, v6, v17

    sub-double/2addr v4, v6

    double-to-int v4, v4

    invoke-virtual {v0, v2, v3, v4, v1}, Lcom/jirbo/adcolony/ac;->a(Ljava/lang/String;IILandroid/graphics/Canvas;)V

    :goto_3
    iget-object v2, v0, Lcom/jirbo/adcolony/ac;->b:Lcom/jirbo/adcolony/ADCImage;

    iget v3, v0, Lcom/jirbo/adcolony/ac;->z:I

    iget-object v4, v0, Lcom/jirbo/adcolony/ac;->b:Lcom/jirbo/adcolony/ADCImage;

    iget v4, v4, Lcom/jirbo/adcolony/ADCImage;->f:I

    div-int/lit8 v4, v4, 0x2

    sub-int/2addr v3, v4

    iget v4, v0, Lcom/jirbo/adcolony/ac;->A:I

    iget-object v5, v0, Lcom/jirbo/adcolony/ac;->b:Lcom/jirbo/adcolony/ADCImage;

    iget v5, v5, Lcom/jirbo/adcolony/ADCImage;->g:I

    div-int/lit8 v5, v5, 0x2

    sub-int/2addr v4, v5

    invoke-virtual {v2, v1, v3, v4}, Lcom/jirbo/adcolony/ADCImage;->a(Landroid/graphics/Canvas;II)V

    iget-boolean v2, v0, Lcom/jirbo/adcolony/ac;->I:Z

    if-nez v2, :cond_5

    iget-object v2, v0, Lcom/jirbo/adcolony/ac;->c:Lcom/jirbo/adcolony/ADCImage;

    goto :goto_4

    :cond_5
    iget-object v2, v0, Lcom/jirbo/adcolony/ac;->d:Lcom/jirbo/adcolony/ADCImage;

    :goto_4
    iget v3, v0, Lcom/jirbo/adcolony/ac;->B:I

    iget v4, v0, Lcom/jirbo/adcolony/ac;->D:I

    invoke-virtual {v2, v1, v3, v4}, Lcom/jirbo/adcolony/ADCImage;->a(Landroid/graphics/Canvas;II)V

    iget-boolean v2, v0, Lcom/jirbo/adcolony/ac;->H:Z

    if-nez v2, :cond_6

    iget-object v2, v0, Lcom/jirbo/adcolony/ac;->e:Lcom/jirbo/adcolony/ADCImage;

    goto :goto_5

    :cond_6
    iget-object v2, v0, Lcom/jirbo/adcolony/ac;->f:Lcom/jirbo/adcolony/ADCImage;

    :goto_5
    iget v3, v0, Lcom/jirbo/adcolony/ac;->C:I

    iget v4, v0, Lcom/jirbo/adcolony/ac;->D:I

    invoke-virtual {v2, v1, v3, v4}, Lcom/jirbo/adcolony/ADCImage;->a(Landroid/graphics/Canvas;II)V

    iget v2, v0, Lcom/jirbo/adcolony/ac;->B:I

    iget v3, v0, Lcom/jirbo/adcolony/ac;->D:I

    const-string v4, "Yes"

    invoke-virtual {v0, v4, v2, v3, v1}, Lcom/jirbo/adcolony/ac;->c(Ljava/lang/String;IILandroid/graphics/Canvas;)V

    iget v2, v0, Lcom/jirbo/adcolony/ac;->C:I

    iget v3, v0, Lcom/jirbo/adcolony/ac;->D:I

    const-string v4, "No"

    invoke-virtual {v0, v4, v2, v3, v1}, Lcom/jirbo/adcolony/ac;->c(Ljava/lang/String;IILandroid/graphics/Canvas;)V

    move/from16 v2, v16

    const/16 v15, 0x80

    if-eq v2, v15, :cond_7

    invoke-virtual {v0}, Lcom/jirbo/adcolony/ac;->invalidate()V

    :cond_7
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 7

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    float-to-int v0, v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    float-to-int v1, v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_3

    iget v2, p0, Lcom/jirbo/adcolony/ac;->B:I

    iget v4, p0, Lcom/jirbo/adcolony/ac;->D:I

    invoke-virtual {p0, v0, v1, v2, v4}, Lcom/jirbo/adcolony/ac;->a(IIII)Z

    move-result v2

    const/4 v4, 0x0

    const/4 v5, 0x0

    if-eqz v2, :cond_0

    iget-boolean v2, p0, Lcom/jirbo/adcolony/ac;->I:Z

    if-eqz v2, :cond_0

    sput-object v4, Lcom/jirbo/adcolony/a;->I:Lcom/jirbo/adcolony/h;

    invoke-virtual {p0}, Lcom/jirbo/adcolony/ac;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup;

    invoke-virtual {v2, p0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    iget-object v2, p0, Lcom/jirbo/adcolony/ac;->G:Lcom/jirbo/adcolony/AdColonyV4VCAd;

    invoke-virtual {v2, v3}, Lcom/jirbo/adcolony/AdColonyV4VCAd;->c(Z)V

    goto :goto_1

    :cond_0
    iget v2, p0, Lcom/jirbo/adcolony/ac;->C:I

    iget v6, p0, Lcom/jirbo/adcolony/ac;->D:I

    invoke-virtual {p0, v0, v1, v2, v6}, Lcom/jirbo/adcolony/ac;->a(IIII)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-boolean v2, p0, Lcom/jirbo/adcolony/ac;->H:Z

    if-eqz v2, :cond_2

    sput-object v4, Lcom/jirbo/adcolony/a;->I:Lcom/jirbo/adcolony/h;

    invoke-virtual {p0}, Lcom/jirbo/adcolony/ac;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup;

    invoke-virtual {v2, p0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    iget-object v2, p0, Lcom/jirbo/adcolony/ac;->G:Lcom/jirbo/adcolony/AdColonyV4VCAd;

    invoke-virtual {v2, v5}, Lcom/jirbo/adcolony/AdColonyV4VCAd;->c(Z)V

    sput-boolean v3, Lcom/jirbo/adcolony/a;->v:Z

    const/4 v2, 0x0

    :goto_0
    sget-object v4, Lcom/jirbo/adcolony/a;->ad:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v2, v4, :cond_1

    sget-object v4, Lcom/jirbo/adcolony/a;->ad:Ljava/util/ArrayList;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->recycle()V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    sget-object v2, Lcom/jirbo/adcolony/a;->ad:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    :cond_2
    :goto_1
    iput-boolean v5, p0, Lcom/jirbo/adcolony/ac;->H:Z

    iput-boolean v5, p0, Lcom/jirbo/adcolony/ac;->I:Z

    invoke-virtual {p0}, Lcom/jirbo/adcolony/ac;->invalidate()V

    :cond_3
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    if-nez p1, :cond_5

    iget p1, p0, Lcom/jirbo/adcolony/ac;->B:I

    iget v2, p0, Lcom/jirbo/adcolony/ac;->D:I

    invoke-virtual {p0, v0, v1, p1, v2}, Lcom/jirbo/adcolony/ac;->a(IIII)Z

    move-result p1

    if-eqz p1, :cond_4

    iput-boolean v3, p0, Lcom/jirbo/adcolony/ac;->I:Z

    :goto_2
    invoke-virtual {p0}, Lcom/jirbo/adcolony/ac;->invalidate()V

    goto :goto_3

    :cond_4
    iget p1, p0, Lcom/jirbo/adcolony/ac;->C:I

    iget v2, p0, Lcom/jirbo/adcolony/ac;->D:I

    invoke-virtual {p0, v0, v1, p1, v2}, Lcom/jirbo/adcolony/ac;->a(IIII)Z

    move-result p1

    if-eqz p1, :cond_5

    iput-boolean v3, p0, Lcom/jirbo/adcolony/ac;->H:Z

    goto :goto_2

    :cond_5
    :goto_3
    return v3
.end method
