.class Lcom/jirbo/adcolony/w;
.super Lcom/jirbo/adcolony/h;


# static fields
.field static H:Z

.field static I:Lcom/jirbo/adcolony/w;


# instance fields
.field J:Z

.field K:Z

.field L:Lcom/jirbo/adcolony/ADCVideo;


# direct methods
.method public constructor <init>(Lcom/jirbo/adcolony/ADCVideo;Lcom/jirbo/adcolony/AdColonyV4VCAd;)V
    .locals 0

    invoke-direct {p0}, Lcom/jirbo/adcolony/h;-><init>()V

    iput-object p1, p0, Lcom/jirbo/adcolony/w;->L:Lcom/jirbo/adcolony/ADCVideo;

    iput-object p2, p0, Lcom/jirbo/adcolony/w;->G:Lcom/jirbo/adcolony/AdColonyV4VCAd;

    iget-object p1, p1, Lcom/jirbo/adcolony/ADCVideo;->E:Lcom/jirbo/adcolony/e;

    invoke-virtual {p1}, Lcom/jirbo/adcolony/e;->pause()V

    sput-object p0, Lcom/jirbo/adcolony/w;->I:Lcom/jirbo/adcolony/w;

    invoke-virtual {p0}, Lcom/jirbo/adcolony/w;->a()Z

    return-void
.end method


# virtual methods
.method c()V
    .locals 9

    iget-object v0, p0, Lcom/jirbo/adcolony/w;->L:Lcom/jirbo/adcolony/ADCVideo;

    iget v0, v0, Lcom/jirbo/adcolony/ADCVideo;->t:I

    iget-object v1, p0, Lcom/jirbo/adcolony/w;->L:Lcom/jirbo/adcolony/ADCVideo;

    iget v1, v1, Lcom/jirbo/adcolony/ADCVideo;->u:I

    iget-object v2, p0, Lcom/jirbo/adcolony/w;->a:Lcom/jirbo/adcolony/ADCImage;

    iget v2, v2, Lcom/jirbo/adcolony/ADCImage;->f:I

    sub-int/2addr v0, v2

    div-int/lit8 v0, v0, 0x2

    iput v0, p0, Lcom/jirbo/adcolony/w;->x:I

    iget-object v0, p0, Lcom/jirbo/adcolony/w;->a:Lcom/jirbo/adcolony/ADCImage;

    iget v0, v0, Lcom/jirbo/adcolony/ADCImage;->g:I

    sub-int/2addr v1, v0

    div-int/lit8 v1, v1, 0x2

    iput v1, p0, Lcom/jirbo/adcolony/w;->y:I

    iget v0, p0, Lcom/jirbo/adcolony/w;->x:I

    iget-object v1, p0, Lcom/jirbo/adcolony/w;->a:Lcom/jirbo/adcolony/ADCImage;

    iget v1, v1, Lcom/jirbo/adcolony/ADCImage;->f:I

    div-int/lit8 v1, v1, 0x2

    add-int/2addr v0, v1

    iput v0, p0, Lcom/jirbo/adcolony/w;->z:I

    iget v0, p0, Lcom/jirbo/adcolony/w;->y:I

    iget-object v1, p0, Lcom/jirbo/adcolony/w;->a:Lcom/jirbo/adcolony/ADCImage;

    iget v1, v1, Lcom/jirbo/adcolony/ADCImage;->g:I

    div-int/lit8 v1, v1, 0x2

    add-int/2addr v0, v1

    iput v0, p0, Lcom/jirbo/adcolony/w;->A:I

    iget v0, p0, Lcom/jirbo/adcolony/w;->y:I

    iget-object v1, p0, Lcom/jirbo/adcolony/w;->a:Lcom/jirbo/adcolony/ADCImage;

    iget v1, v1, Lcom/jirbo/adcolony/ADCImage;->g:I

    int-to-double v1, v1

    iget-object v3, p0, Lcom/jirbo/adcolony/w;->c:Lcom/jirbo/adcolony/ADCImage;

    iget v3, v3, Lcom/jirbo/adcolony/ADCImage;->g:I

    int-to-double v3, v3

    sget-wide v5, Lcom/jirbo/adcolony/w;->p:D

    const-wide/high16 v7, 0x4030000000000000L    # 16.0

    mul-double v5, v5, v7

    add-double/2addr v3, v5

    sub-double/2addr v1, v3

    double-to-int v1, v1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/jirbo/adcolony/w;->D:I

    iget v0, p0, Lcom/jirbo/adcolony/w;->x:I

    sget-wide v1, Lcom/jirbo/adcolony/w;->p:D

    mul-double v1, v1, v7

    double-to-int v1, v1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/jirbo/adcolony/w;->B:I

    iget v0, p0, Lcom/jirbo/adcolony/w;->x:I

    iget-object v1, p0, Lcom/jirbo/adcolony/w;->a:Lcom/jirbo/adcolony/ADCImage;

    iget v1, v1, Lcom/jirbo/adcolony/ADCImage;->f:I

    int-to-double v1, v1

    iget-object v3, p0, Lcom/jirbo/adcolony/w;->c:Lcom/jirbo/adcolony/ADCImage;

    iget v3, v3, Lcom/jirbo/adcolony/ADCImage;->f:I

    int-to-double v3, v3

    sget-wide v5, Lcom/jirbo/adcolony/w;->p:D

    mul-double v5, v5, v7

    add-double/2addr v3, v5

    sub-double/2addr v1, v3

    double-to-int v1, v1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/jirbo/adcolony/w;->C:I

    return-void
.end method

.method public onDraw(Landroid/graphics/Canvas;)V
    .locals 8

    iget-object v0, p0, Lcom/jirbo/adcolony/w;->L:Lcom/jirbo/adcolony/ADCVideo;

    iget-object v0, v0, Lcom/jirbo/adcolony/ADCVideo;->E:Lcom/jirbo/adcolony/e;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    sput-boolean v0, Lcom/jirbo/adcolony/w;->H:Z

    invoke-virtual {p0}, Lcom/jirbo/adcolony/w;->c()V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/jirbo/adcolony/w;->w:J

    sub-long/2addr v0, v2

    long-to-int v1, v0

    mul-int/lit16 v1, v1, 0xff

    div-int/lit16 v1, v1, 0x3e8

    const/16 v0, 0x80

    if-le v1, v0, :cond_1

    const/16 v1, 0x80

    :cond_1
    const/4 v0, 0x0

    invoke-virtual {p1, v1, v0, v0, v0}, Landroid/graphics/Canvas;->drawARGB(IIII)V

    iget-object v0, p0, Lcom/jirbo/adcolony/w;->a:Lcom/jirbo/adcolony/ADCImage;

    iget v1, p0, Lcom/jirbo/adcolony/w;->x:I

    iget v2, p0, Lcom/jirbo/adcolony/w;->y:I

    invoke-virtual {v0, p1, v1, v2}, Lcom/jirbo/adcolony/ADCImage;->a(Landroid/graphics/Canvas;II)V

    invoke-virtual {p0}, Lcom/jirbo/adcolony/w;->b()I

    move-result v0

    mul-int/lit8 v0, v0, 0x3

    div-int/lit8 v0, v0, 0x2

    iget v1, p0, Lcom/jirbo/adcolony/w;->z:I

    iget v2, p0, Lcom/jirbo/adcolony/w;->A:I

    int-to-double v2, v2

    int-to-double v4, v0

    const-wide/high16 v6, 0x4006000000000000L    # 2.75

    mul-double v6, v6, v4

    sub-double/2addr v2, v6

    double-to-int v2, v2

    const-string v3, "Completion is required to receive"

    invoke-virtual {p0, v3, v1, v2, p1}, Lcom/jirbo/adcolony/w;->a(Ljava/lang/String;IILandroid/graphics/Canvas;)V

    iget v1, p0, Lcom/jirbo/adcolony/w;->z:I

    iget v2, p0, Lcom/jirbo/adcolony/w;->A:I

    mul-int/lit8 v0, v0, 0x2

    sub-int/2addr v2, v0

    const-string v0, "your reward."

    invoke-virtual {p0, v0, v1, v2, p1}, Lcom/jirbo/adcolony/w;->a(Ljava/lang/String;IILandroid/graphics/Canvas;)V

    iget v0, p0, Lcom/jirbo/adcolony/w;->z:I

    iget v1, p0, Lcom/jirbo/adcolony/w;->A:I

    int-to-double v1, v1

    const-wide/high16 v6, 0x3ff4000000000000L    # 1.25

    mul-double v4, v4, v6

    sub-double/2addr v1, v4

    double-to-int v1, v1

    const-string v2, "Are you sure you want to skip?"

    invoke-virtual {p0, v2, v0, v1, p1}, Lcom/jirbo/adcolony/w;->a(Ljava/lang/String;IILandroid/graphics/Canvas;)V

    iget-object v0, p0, Lcom/jirbo/adcolony/w;->b:Lcom/jirbo/adcolony/ADCImage;

    iget v1, p0, Lcom/jirbo/adcolony/w;->z:I

    iget-object v2, p0, Lcom/jirbo/adcolony/w;->b:Lcom/jirbo/adcolony/ADCImage;

    iget v2, v2, Lcom/jirbo/adcolony/ADCImage;->f:I

    div-int/lit8 v2, v2, 0x2

    sub-int/2addr v1, v2

    iget v2, p0, Lcom/jirbo/adcolony/w;->A:I

    iget-object v3, p0, Lcom/jirbo/adcolony/w;->b:Lcom/jirbo/adcolony/ADCImage;

    iget v3, v3, Lcom/jirbo/adcolony/ADCImage;->g:I

    div-int/lit8 v3, v3, 0x2

    sub-int/2addr v2, v3

    invoke-virtual {v0, p1, v1, v2}, Lcom/jirbo/adcolony/ADCImage;->a(Landroid/graphics/Canvas;II)V

    iget-boolean v0, p0, Lcom/jirbo/adcolony/w;->J:Z

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/jirbo/adcolony/w;->c:Lcom/jirbo/adcolony/ADCImage;

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/jirbo/adcolony/w;->d:Lcom/jirbo/adcolony/ADCImage;

    :goto_0
    iget v1, p0, Lcom/jirbo/adcolony/w;->B:I

    iget v2, p0, Lcom/jirbo/adcolony/w;->D:I

    invoke-virtual {v0, p1, v1, v2}, Lcom/jirbo/adcolony/ADCImage;->a(Landroid/graphics/Canvas;II)V

    iget-boolean v0, p0, Lcom/jirbo/adcolony/w;->K:Z

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/jirbo/adcolony/w;->e:Lcom/jirbo/adcolony/ADCImage;

    goto :goto_1

    :cond_3
    iget-object v0, p0, Lcom/jirbo/adcolony/w;->f:Lcom/jirbo/adcolony/ADCImage;

    :goto_1
    iget v1, p0, Lcom/jirbo/adcolony/w;->C:I

    iget v2, p0, Lcom/jirbo/adcolony/w;->D:I

    invoke-virtual {v0, p1, v1, v2}, Lcom/jirbo/adcolony/ADCImage;->a(Landroid/graphics/Canvas;II)V

    iget v0, p0, Lcom/jirbo/adcolony/w;->B:I

    iget v1, p0, Lcom/jirbo/adcolony/w;->D:I

    const-string v2, "Yes"

    invoke-virtual {p0, v2, v0, v1, p1}, Lcom/jirbo/adcolony/w;->c(Ljava/lang/String;IILandroid/graphics/Canvas;)V

    iget v0, p0, Lcom/jirbo/adcolony/w;->C:I

    iget v1, p0, Lcom/jirbo/adcolony/w;->D:I

    const-string v2, "No"

    invoke-virtual {p0, v2, v0, v1, p1}, Lcom/jirbo/adcolony/w;->c(Ljava/lang/String;IILandroid/graphics/Canvas;)V

    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 2

    iget-object v0, p0, Lcom/jirbo/adcolony/w;->L:Lcom/jirbo/adcolony/ADCVideo;

    iget-object v0, v0, Lcom/jirbo/adcolony/ADCVideo;->E:Lcom/jirbo/adcolony/e;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x4

    if-ne p1, v0, :cond_1

    invoke-super {p0, p1, p2}, Lcom/jirbo/adcolony/h;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1

    :cond_1
    return v1
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .locals 0

    const/4 p2, 0x4

    if-ne p1, p2, :cond_0

    const/4 p1, 0x0

    sput-object p1, Lcom/jirbo/adcolony/w;->I:Lcom/jirbo/adcolony/w;

    iget-object p1, p0, Lcom/jirbo/adcolony/w;->L:Lcom/jirbo/adcolony/ADCVideo;

    iget-object p1, p1, Lcom/jirbo/adcolony/ADCVideo;->E:Lcom/jirbo/adcolony/e;

    invoke-virtual {p1}, Lcom/jirbo/adcolony/e;->start()V

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 7

    sget-boolean v0, Lcom/jirbo/adcolony/ADCVideo;->d:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    sput-object v1, Lcom/jirbo/adcolony/w;->I:Lcom/jirbo/adcolony/w;

    iget-object v0, p0, Lcom/jirbo/adcolony/w;->L:Lcom/jirbo/adcolony/ADCVideo;

    iget-object v0, v0, Lcom/jirbo/adcolony/ADCVideo;->F:Lcom/jirbo/adcolony/ae;

    invoke-virtual {v0, p1}, Lcom/jirbo/adcolony/ae;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    float-to-int v0, v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    float-to-int v2, v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v3

    const/4 v4, 0x1

    if-ne v3, v4, :cond_3

    iget v3, p0, Lcom/jirbo/adcolony/w;->B:I

    iget v5, p0, Lcom/jirbo/adcolony/w;->D:I

    invoke-virtual {p0, v0, v2, v3, v5}, Lcom/jirbo/adcolony/w;->a(IIII)Z

    move-result v3

    const/4 v5, 0x0

    if-eqz v3, :cond_1

    iget-boolean v3, p0, Lcom/jirbo/adcolony/w;->J:Z

    if-eqz v3, :cond_1

    sput-object v1, Lcom/jirbo/adcolony/w;->I:Lcom/jirbo/adcolony/w;

    sput-boolean v5, Lcom/jirbo/adcolony/w;->H:Z

    sput-boolean v5, Lcom/jirbo/adcolony/a;->u:Z

    sput-boolean v4, Lcom/jirbo/adcolony/a;->aa:Z

    sget-object v1, Lcom/jirbo/adcolony/a;->M:Lcom/jirbo/adcolony/a$a;

    iget-object v3, p0, Lcom/jirbo/adcolony/w;->G:Lcom/jirbo/adcolony/AdColonyV4VCAd;

    invoke-virtual {v1, v3}, Lcom/jirbo/adcolony/a$a;->b(Lcom/jirbo/adcolony/AdColonyAd;)V

    sput-boolean v4, Lcom/jirbo/adcolony/AdColonyBrowser;->A:Z

    iget-object v1, p0, Lcom/jirbo/adcolony/w;->L:Lcom/jirbo/adcolony/ADCVideo;

    invoke-virtual {v1}, Lcom/jirbo/adcolony/ADCVideo;->finish()V

    goto :goto_0

    :cond_1
    iget v3, p0, Lcom/jirbo/adcolony/w;->C:I

    iget v6, p0, Lcom/jirbo/adcolony/w;->D:I

    invoke-virtual {p0, v0, v2, v3, v6}, Lcom/jirbo/adcolony/w;->a(IIII)Z

    move-result v3

    if-eqz v3, :cond_2

    iget-boolean v3, p0, Lcom/jirbo/adcolony/w;->K:Z

    if-eqz v3, :cond_2

    sput-object v1, Lcom/jirbo/adcolony/w;->I:Lcom/jirbo/adcolony/w;

    sput-boolean v5, Lcom/jirbo/adcolony/w;->H:Z

    iget-object v1, p0, Lcom/jirbo/adcolony/w;->L:Lcom/jirbo/adcolony/ADCVideo;

    iget-object v1, v1, Lcom/jirbo/adcolony/ADCVideo;->E:Lcom/jirbo/adcolony/e;

    invoke-virtual {v1}, Lcom/jirbo/adcolony/e;->start()V

    :cond_2
    :goto_0
    iput-boolean v5, p0, Lcom/jirbo/adcolony/w;->J:Z

    iput-boolean v5, p0, Lcom/jirbo/adcolony/w;->K:Z

    invoke-virtual {p0}, Lcom/jirbo/adcolony/w;->invalidate()V

    :cond_3
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    if-nez p1, :cond_5

    iget p1, p0, Lcom/jirbo/adcolony/w;->B:I

    iget v1, p0, Lcom/jirbo/adcolony/w;->D:I

    invoke-virtual {p0, v0, v2, p1, v1}, Lcom/jirbo/adcolony/w;->a(IIII)Z

    move-result p1

    if-eqz p1, :cond_4

    iput-boolean v4, p0, Lcom/jirbo/adcolony/w;->J:Z

    :goto_1
    invoke-virtual {p0}, Lcom/jirbo/adcolony/w;->invalidate()V

    goto :goto_2

    :cond_4
    iget p1, p0, Lcom/jirbo/adcolony/w;->C:I

    iget v1, p0, Lcom/jirbo/adcolony/w;->D:I

    invoke-virtual {p0, v0, v2, p1, v1}, Lcom/jirbo/adcolony/w;->a(IIII)Z

    move-result p1

    if-eqz p1, :cond_5

    iput-boolean v4, p0, Lcom/jirbo/adcolony/w;->K:Z

    goto :goto_1

    :cond_5
    :goto_2
    return v4
.end method
