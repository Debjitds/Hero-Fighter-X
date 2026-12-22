.class Lcom/jirbo/adcolony/ad;
.super Lcom/jirbo/adcolony/h;


# instance fields
.field H:Z


# direct methods
.method public constructor <init>(Ljava/lang/String;Lcom/jirbo/adcolony/AdColonyV4VCAd;)V
    .locals 2

    invoke-direct {p0}, Lcom/jirbo/adcolony/h;-><init>()V

    iput-object p1, p0, Lcom/jirbo/adcolony/ad;->F:Ljava/lang/String;

    iput-object p2, p0, Lcom/jirbo/adcolony/ad;->G:Lcom/jirbo/adcolony/AdColonyV4VCAd;

    invoke-virtual {p0}, Lcom/jirbo/adcolony/ad;->a()Z

    move-result p1

    if-nez p1, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/jirbo/adcolony/AdColony;->activity()Landroid/app/Activity;

    move-result-object p1

    new-instance p2, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v0, 0x11

    const/4 v1, -0x1

    invoke-direct {p2, v1, v1, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {p1, p0, p2}, Landroid/app/Activity;->addContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method


# virtual methods
.method c()V
    .locals 10

    invoke-static {}, Lcom/jirbo/adcolony/a;->b()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Display;->getWidth()I

    move-result v1

    invoke-virtual {v0}, Landroid/view/Display;->getHeight()I

    move-result v0

    iget-boolean v2, p0, Lcom/jirbo/adcolony/ad;->n:Z

    if-eqz v2, :cond_0

    const-wide/high16 v2, 0x4028000000000000L    # 12.0

    goto :goto_0

    :cond_0
    const-wide/high16 v2, 0x4030000000000000L    # 16.0

    :goto_0
    iget-object v4, p0, Lcom/jirbo/adcolony/ad;->a:Lcom/jirbo/adcolony/ADCImage;

    iget v4, v4, Lcom/jirbo/adcolony/ADCImage;->f:I

    sub-int/2addr v1, v4

    div-int/lit8 v1, v1, 0x2

    iput v1, p0, Lcom/jirbo/adcolony/ad;->x:I

    iget-object v1, p0, Lcom/jirbo/adcolony/ad;->a:Lcom/jirbo/adcolony/ADCImage;

    iget v1, v1, Lcom/jirbo/adcolony/ADCImage;->g:I

    sub-int/2addr v0, v1

    div-int/lit8 v0, v0, 0x2

    add-int/lit8 v0, v0, -0x50

    iput v0, p0, Lcom/jirbo/adcolony/ad;->y:I

    iget v0, p0, Lcom/jirbo/adcolony/ad;->x:I

    iget-object v1, p0, Lcom/jirbo/adcolony/ad;->a:Lcom/jirbo/adcolony/ADCImage;

    iget v1, v1, Lcom/jirbo/adcolony/ADCImage;->f:I

    div-int/lit8 v1, v1, 0x2

    add-int/2addr v0, v1

    iput v0, p0, Lcom/jirbo/adcolony/ad;->z:I

    iget v0, p0, Lcom/jirbo/adcolony/ad;->y:I

    iget-object v1, p0, Lcom/jirbo/adcolony/ad;->a:Lcom/jirbo/adcolony/ADCImage;

    iget v1, v1, Lcom/jirbo/adcolony/ADCImage;->g:I

    div-int/lit8 v1, v1, 0x2

    add-int/2addr v0, v1

    iput v0, p0, Lcom/jirbo/adcolony/ad;->A:I

    iget v0, p0, Lcom/jirbo/adcolony/ad;->y:I

    iget-object v1, p0, Lcom/jirbo/adcolony/ad;->a:Lcom/jirbo/adcolony/ADCImage;

    iget v1, v1, Lcom/jirbo/adcolony/ADCImage;->g:I

    int-to-double v4, v1

    iget-object v1, p0, Lcom/jirbo/adcolony/ad;->h:Lcom/jirbo/adcolony/ADCImage;

    iget v1, v1, Lcom/jirbo/adcolony/ADCImage;->g:I

    int-to-double v6, v1

    sget-wide v8, Lcom/jirbo/adcolony/ad;->p:D

    mul-double v8, v8, v2

    add-double/2addr v8, v6

    sub-double/2addr v4, v8

    double-to-int v1, v4

    add-int/2addr v0, v1

    iput v0, p0, Lcom/jirbo/adcolony/ad;->D:I

    iget v0, p0, Lcom/jirbo/adcolony/ad;->z:I

    iget-object v1, p0, Lcom/jirbo/adcolony/ad;->h:Lcom/jirbo/adcolony/ADCImage;

    iget v1, v1, Lcom/jirbo/adcolony/ADCImage;->f:I

    div-int/lit8 v1, v1, 0x2

    sub-int/2addr v0, v1

    iput v0, p0, Lcom/jirbo/adcolony/ad;->B:I

    return-void
.end method

.method public onDraw(Landroid/graphics/Canvas;)V
    .locals 24

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual {v0}, Lcom/jirbo/adcolony/ad;->c()V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-wide v4, v0, Lcom/jirbo/adcolony/ad;->w:J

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

    iget-object v4, v0, Lcom/jirbo/adcolony/ad;->a:Lcom/jirbo/adcolony/ADCImage;

    iget v5, v0, Lcom/jirbo/adcolony/ad;->x:I

    iget v6, v0, Lcom/jirbo/adcolony/ad;->y:I

    invoke-virtual {v4, v1, v5, v6}, Lcom/jirbo/adcolony/ADCImage;->a(Landroid/graphics/Canvas;II)V

    invoke-virtual {v0}, Lcom/jirbo/adcolony/ad;->b()I

    move-result v4

    mul-int/lit8 v4, v4, 0x3

    div-int/lit8 v4, v4, 0x2

    iget-object v5, v0, Lcom/jirbo/adcolony/ad;->G:Lcom/jirbo/adcolony/AdColonyV4VCAd;

    invoke-virtual {v5}, Lcom/jirbo/adcolony/AdColonyV4VCAd;->getRemainingViewsUntilReward()I

    move-result v5

    iget-object v6, v0, Lcom/jirbo/adcolony/ad;->G:Lcom/jirbo/adcolony/AdColonyV4VCAd;

    invoke-virtual {v6}, Lcom/jirbo/adcolony/AdColonyV4VCAd;->getViewsPerReward()I

    move-result v6

    const-wide v13, 0x4000666666666666L    # 2.05

    const-wide v15, 0x4006666666666666L    # 2.8

    const-wide/high16 v17, 0x3ff8000000000000L    # 1.5

    const-string v7, "."

    if-eq v5, v6, :cond_4

    if-nez v5, :cond_1

    goto/16 :goto_1

    :cond_1
    iget-object v6, v0, Lcom/jirbo/adcolony/ad;->F:Ljava/lang/String;

    const-string v8, "to earn "

    invoke-virtual {v0, v6, v8}, Lcom/jirbo/adcolony/ad;->a(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v6, 0x1

    if-ne v5, v6, :cond_2

    const-string v6, "video"

    goto :goto_0

    :cond_2
    const-string v6, "videos"

    :goto_0
    sget-boolean v19, Lcom/jirbo/adcolony/ad;->s:Z

    const-wide/high16 v20, 0x4004000000000000L    # 2.5

    const-string v9, " more "

    const-string v10, "Thank you. Watch "

    if-eqz v19, :cond_3

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    iget v6, v0, Lcom/jirbo/adcolony/ad;->z:I

    iget v9, v0, Lcom/jirbo/adcolony/ad;->A:I

    int-to-double v9, v9

    int-to-double v11, v4

    mul-double v13, v11, v20

    sub-double/2addr v9, v13

    double-to-int v4, v9

    invoke-virtual {v0, v5, v6, v4, v1}, Lcom/jirbo/adcolony/ad;->a(Ljava/lang/String;IILandroid/graphics/Canvas;)V

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    goto :goto_2

    :cond_3
    const-wide v22, 0x3ff4cccccccccccdL    # 1.3

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    iget v6, v0, Lcom/jirbo/adcolony/ad;->z:I

    iget v9, v0, Lcom/jirbo/adcolony/ad;->A:I

    int-to-double v9, v9

    int-to-double v11, v4

    mul-double v15, v15, v11

    sub-double/2addr v9, v15

    double-to-int v4, v9

    invoke-virtual {v0, v5, v6, v4, v1}, Lcom/jirbo/adcolony/ad;->a(Ljava/lang/String;IILandroid/graphics/Canvas;)V

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v5, Lcom/jirbo/adcolony/ad;->q:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iget v5, v0, Lcom/jirbo/adcolony/ad;->z:I

    iget v6, v0, Lcom/jirbo/adcolony/ad;->A:I

    int-to-double v8, v6

    mul-double v13, v13, v11

    sub-double/2addr v8, v13

    double-to-int v6, v8

    invoke-virtual {v0, v4, v5, v6, v1}, Lcom/jirbo/adcolony/ad;->a(Ljava/lang/String;IILandroid/graphics/Canvas;)V

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    goto :goto_3

    :cond_4
    :goto_1
    const-wide/high16 v20, 0x4004000000000000L    # 2.5

    const-wide v22, 0x3ff4cccccccccccdL    # 1.3

    iget-object v5, v0, Lcom/jirbo/adcolony/ad;->F:Ljava/lang/String;

    const-string v6, "video. You earned"

    invoke-virtual {v0, v5, v6}, Lcom/jirbo/adcolony/ad;->a(Ljava/lang/String;Ljava/lang/String;)V

    sget-boolean v5, Lcom/jirbo/adcolony/ad;->s:Z

    const-string v6, "video. You earned "

    const-string v8, "Thanks for watching the sponsored"

    if-eqz v5, :cond_5

    iget v5, v0, Lcom/jirbo/adcolony/ad;->z:I

    iget v9, v0, Lcom/jirbo/adcolony/ad;->A:I

    int-to-double v9, v9

    int-to-double v11, v4

    mul-double v13, v11, v20

    sub-double/2addr v9, v13

    double-to-int v4, v9

    invoke-virtual {v0, v8, v5, v4, v1}, Lcom/jirbo/adcolony/ad;->a(Ljava/lang/String;IILandroid/graphics/Canvas;)V

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    :goto_2
    sget-object v5, Lcom/jirbo/adcolony/ad;->q:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iget v5, v0, Lcom/jirbo/adcolony/ad;->z:I

    iget v6, v0, Lcom/jirbo/adcolony/ad;->A:I

    int-to-double v6, v6

    mul-double v11, v11, v17

    goto :goto_4

    :cond_5
    iget v5, v0, Lcom/jirbo/adcolony/ad;->z:I

    iget v9, v0, Lcom/jirbo/adcolony/ad;->A:I

    int-to-double v9, v9

    int-to-double v11, v4

    mul-double v15, v15, v11

    sub-double/2addr v9, v15

    double-to-int v4, v9

    invoke-virtual {v0, v8, v5, v4, v1}, Lcom/jirbo/adcolony/ad;->a(Ljava/lang/String;IILandroid/graphics/Canvas;)V

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v5, Lcom/jirbo/adcolony/ad;->q:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iget v5, v0, Lcom/jirbo/adcolony/ad;->z:I

    iget v6, v0, Lcom/jirbo/adcolony/ad;->A:I

    int-to-double v8, v6

    mul-double v13, v13, v11

    sub-double/2addr v8, v13

    double-to-int v6, v8

    invoke-virtual {v0, v4, v5, v6, v1}, Lcom/jirbo/adcolony/ad;->a(Ljava/lang/String;IILandroid/graphics/Canvas;)V

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    :goto_3
    sget-object v5, Lcom/jirbo/adcolony/ad;->r:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iget v5, v0, Lcom/jirbo/adcolony/ad;->z:I

    iget v6, v0, Lcom/jirbo/adcolony/ad;->A:I

    int-to-double v6, v6

    mul-double v11, v11, v22

    :goto_4
    sub-double/2addr v6, v11

    double-to-int v6, v6

    invoke-virtual {v0, v4, v5, v6, v1}, Lcom/jirbo/adcolony/ad;->a(Ljava/lang/String;IILandroid/graphics/Canvas;)V

    iget-object v4, v0, Lcom/jirbo/adcolony/ad;->b:Lcom/jirbo/adcolony/ADCImage;

    iget v5, v0, Lcom/jirbo/adcolony/ad;->z:I

    iget-object v6, v0, Lcom/jirbo/adcolony/ad;->b:Lcom/jirbo/adcolony/ADCImage;

    iget v6, v6, Lcom/jirbo/adcolony/ADCImage;->f:I

    div-int/lit8 v6, v6, 0x2

    sub-int/2addr v5, v6

    iget v6, v0, Lcom/jirbo/adcolony/ad;->A:I

    iget-object v7, v0, Lcom/jirbo/adcolony/ad;->b:Lcom/jirbo/adcolony/ADCImage;

    iget v7, v7, Lcom/jirbo/adcolony/ADCImage;->g:I

    div-int/lit8 v7, v7, 0x2

    sub-int/2addr v6, v7

    invoke-virtual {v4, v1, v5, v6}, Lcom/jirbo/adcolony/ADCImage;->a(Landroid/graphics/Canvas;II)V

    iget-boolean v4, v0, Lcom/jirbo/adcolony/ad;->H:Z

    if-nez v4, :cond_6

    iget-object v4, v0, Lcom/jirbo/adcolony/ad;->h:Lcom/jirbo/adcolony/ADCImage;

    goto :goto_5

    :cond_6
    iget-object v4, v0, Lcom/jirbo/adcolony/ad;->g:Lcom/jirbo/adcolony/ADCImage;

    :goto_5
    iget v5, v0, Lcom/jirbo/adcolony/ad;->B:I

    iget v6, v0, Lcom/jirbo/adcolony/ad;->D:I

    invoke-virtual {v4, v1, v5, v6}, Lcom/jirbo/adcolony/ADCImage;->a(Landroid/graphics/Canvas;II)V

    iget v4, v0, Lcom/jirbo/adcolony/ad;->B:I

    iget v5, v0, Lcom/jirbo/adcolony/ad;->D:I

    const-string v6, "Ok"

    invoke-virtual {v0, v6, v4, v5, v1}, Lcom/jirbo/adcolony/ad;->c(Ljava/lang/String;IILandroid/graphics/Canvas;)V

    if-eq v3, v2, :cond_7

    invoke-virtual {v0}, Lcom/jirbo/adcolony/ad;->invalidate()V

    :cond_7
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 6

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    float-to-int v0, v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    float-to-int v1, v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_2

    iget v2, p0, Lcom/jirbo/adcolony/ad;->B:I

    iget v4, p0, Lcom/jirbo/adcolony/ad;->D:I

    invoke-virtual {p0, v0, v1, v2, v4}, Lcom/jirbo/adcolony/ad;->a(IIII)Z

    move-result v2

    const/4 v4, 0x0

    if-eqz v2, :cond_1

    iget-boolean v2, p0, Lcom/jirbo/adcolony/ad;->H:Z

    if-eqz v2, :cond_1

    const/4 v2, 0x0

    sput-object v2, Lcom/jirbo/adcolony/a;->I:Lcom/jirbo/adcolony/h;

    invoke-virtual {p0}, Lcom/jirbo/adcolony/ad;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup;

    invoke-virtual {v2, p0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    const/4 v2, 0x0

    :goto_0
    sget-object v5, Lcom/jirbo/adcolony/a;->ad:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v2, v5, :cond_0

    sget-object v5, Lcom/jirbo/adcolony/a;->ad:Ljava/util/ArrayList;

    invoke-virtual {v5, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->recycle()V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    sget-object v2, Lcom/jirbo/adcolony/a;->ad:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    sput-boolean v3, Lcom/jirbo/adcolony/a;->v:Z

    :cond_1
    iput-boolean v4, p0, Lcom/jirbo/adcolony/ad;->H:Z

    invoke-virtual {p0}, Lcom/jirbo/adcolony/ad;->invalidate()V

    :cond_2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    if-nez p1, :cond_3

    iget p1, p0, Lcom/jirbo/adcolony/ad;->B:I

    iget v2, p0, Lcom/jirbo/adcolony/ad;->D:I

    invoke-virtual {p0, v0, v1, p1, v2}, Lcom/jirbo/adcolony/ad;->a(IIII)Z

    move-result p1

    if-eqz p1, :cond_3

    iput-boolean v3, p0, Lcom/jirbo/adcolony/ad;->H:Z

    invoke-virtual {p0}, Lcom/jirbo/adcolony/ad;->invalidate()V

    :cond_3
    return v3
.end method
