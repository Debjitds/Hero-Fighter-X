.class Lcom/jirbo/adcolony/AdColonyBrowser$a;
.super Landroid/view/View;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jirbo/adcolony/AdColonyBrowser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "a"
.end annotation


# instance fields
.field a:Landroid/graphics/Rect;

.field b:Landroid/graphics/Paint;

.field final synthetic c:Lcom/jirbo/adcolony/AdColonyBrowser;


# direct methods
.method public constructor <init>(Lcom/jirbo/adcolony/AdColonyBrowser;Landroid/app/Activity;)V
    .locals 0

    iput-object p1, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->a:Landroid/graphics/Rect;

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->b:Landroid/graphics/Paint;

    return-void
.end method


# virtual methods
.method public a()V
    .locals 3

    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    iget-object v1, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object v1, v1, Lcom/jirbo/adcolony/AdColonyBrowser;->r:Landroid/widget/ProgressBar;

    invoke-virtual {v1}, Landroid/widget/ProgressBar;->getWidth()I

    move-result v1

    iget-object v2, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object v2, v2, Lcom/jirbo/adcolony/AdColonyBrowser;->r:Landroid/widget/ProgressBar;

    invoke-virtual {v2}, Landroid/widget/ProgressBar;->getHeight()I

    move-result v2

    invoke-direct {v0, v1, v2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    iget-object v1, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object v1, v1, Lcom/jirbo/adcolony/AdColonyBrowser;->l:Landroid/widget/RelativeLayout;

    invoke-virtual {v1}, Landroid/widget/RelativeLayout;->getHeight()I

    move-result v1

    iget-object v2, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object v2, v2, Lcom/jirbo/adcolony/AdColonyBrowser;->d:Lcom/jirbo/adcolony/ADCImage;

    iget v2, v2, Lcom/jirbo/adcolony/ADCImage;->g:I

    sub-int/2addr v1, v2

    div-int/lit8 v1, v1, 0x2

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    iget-object v1, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object v1, v1, Lcom/jirbo/adcolony/AdColonyBrowser;->l:Landroid/widget/RelativeLayout;

    invoke-virtual {v1}, Landroid/widget/RelativeLayout;->getWidth()I

    move-result v1

    div-int/lit8 v1, v1, 0xa

    iget-object v2, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object v2, v2, Lcom/jirbo/adcolony/AdColonyBrowser;->d:Lcom/jirbo/adcolony/ADCImage;

    invoke-virtual {v2}, Lcom/jirbo/adcolony/ADCImage;->c()I

    move-result v2

    add-int/2addr v1, v2

    iget-object v2, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object v2, v2, Lcom/jirbo/adcolony/AdColonyBrowser;->d:Lcom/jirbo/adcolony/ADCImage;

    iget v2, v2, Lcom/jirbo/adcolony/ADCImage;->f:I

    add-int/2addr v1, v2

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    sget-boolean v1, Lcom/jirbo/adcolony/AdColonyBrowser;->z:Z

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object v1, v1, Lcom/jirbo/adcolony/AdColonyBrowser;->d:Lcom/jirbo/adcolony/ADCImage;

    invoke-virtual {v1}, Lcom/jirbo/adcolony/ADCImage;->c()I

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object v1, v1, Lcom/jirbo/adcolony/AdColonyBrowser;->m:Landroid/widget/RelativeLayout;

    iget-object v2, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object v2, v2, Lcom/jirbo/adcolony/AdColonyBrowser;->r:Landroid/widget/ProgressBar;

    invoke-virtual {v1, v2}, Landroid/widget/RelativeLayout;->removeView(Landroid/view/View;)V

    iget-object v1, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object v1, v1, Lcom/jirbo/adcolony/AdColonyBrowser;->m:Landroid/widget/RelativeLayout;

    iget-object v2, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object v2, v2, Lcom/jirbo/adcolony/AdColonyBrowser;->r:Landroid/widget/ProgressBar;

    invoke-virtual {v1, v2, v0}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v0, 0x0

    sput-boolean v0, Lcom/jirbo/adcolony/AdColonyBrowser;->z:Z

    :cond_0
    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object v0, v0, Lcom/jirbo/adcolony/AdColonyBrowser;->r:Landroid/widget/ProgressBar;

    invoke-virtual {v0}, Landroid/widget/ProgressBar;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object v0, v0, Lcom/jirbo/adcolony/AdColonyBrowser;->r:Landroid/widget/ProgressBar;

    invoke-virtual {v0}, Landroid/widget/ProgressBar;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iget-object v1, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object v1, v1, Lcom/jirbo/adcolony/AdColonyBrowser;->d:Lcom/jirbo/adcolony/ADCImage;

    iget v1, v1, Lcom/jirbo/adcolony/ADCImage;->g:I

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object v0, v0, Lcom/jirbo/adcolony/AdColonyBrowser;->r:Landroid/widget/ProgressBar;

    invoke-virtual {v0}, Landroid/widget/ProgressBar;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iget-object v1, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object v1, v1, Lcom/jirbo/adcolony/AdColonyBrowser;->d:Lcom/jirbo/adcolony/ADCImage;

    iget v1, v1, Lcom/jirbo/adcolony/ADCImage;->f:I

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    return-void
.end method

.method public a(Lcom/jirbo/adcolony/ADCImage;II)Z
    .locals 2

    invoke-virtual {p1}, Lcom/jirbo/adcolony/ADCImage;->c()I

    move-result v0

    iget v1, p1, Lcom/jirbo/adcolony/ADCImage;->f:I

    add-int/2addr v0, v1

    add-int/lit8 v0, v0, 0x10

    if-ge p2, v0, :cond_0

    invoke-virtual {p1}, Lcom/jirbo/adcolony/ADCImage;->c()I

    move-result v0

    add-int/lit8 v0, v0, -0x10

    if-le p2, v0, :cond_0

    invoke-virtual {p1}, Lcom/jirbo/adcolony/ADCImage;->d()I

    move-result p2

    iget v0, p1, Lcom/jirbo/adcolony/ADCImage;->g:I

    add-int/2addr p2, v0

    add-int/lit8 p2, p2, 0x10

    if-ge p3, p2, :cond_0

    invoke-virtual {p1}, Lcom/jirbo/adcolony/ADCImage;->d()I

    move-result p1

    add-int/lit8 p1, p1, -0x10

    if-le p3, p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public b()V
    .locals 2

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/jirbo/adcolony/AdColonyBrowser;->n:Z

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iput-boolean v1, v0, Lcom/jirbo/adcolony/AdColonyBrowser;->o:Z

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iput-boolean v1, v0, Lcom/jirbo/adcolony/AdColonyBrowser;->p:Z

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iput-boolean v1, v0, Lcom/jirbo/adcolony/AdColonyBrowser;->q:Z

    invoke-virtual {p0}, Lcom/jirbo/adcolony/AdColonyBrowser$a;->invalidate()V

    return-void
.end method

.method public onDraw(Landroid/graphics/Canvas;)V
    .locals 4

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->a:Landroid/graphics/Rect;

    invoke-virtual {p0, v0}, Lcom/jirbo/adcolony/AdColonyBrowser$a;->getDrawingRect(Landroid/graphics/Rect;)V

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object v0, v0, Lcom/jirbo/adcolony/AdColonyBrowser;->l:Landroid/widget/RelativeLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getHeight()I

    move-result v0

    iget-object v1, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object v1, v1, Lcom/jirbo/adcolony/AdColonyBrowser;->c:Lcom/jirbo/adcolony/ADCImage;

    iget v1, v1, Lcom/jirbo/adcolony/ADCImage;->g:I

    sub-int/2addr v0, v1

    div-int/lit8 v0, v0, 0x2

    sget-boolean v1, Lcom/jirbo/adcolony/AdColonyBrowser;->v:Z

    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object v1, v1, Lcom/jirbo/adcolony/AdColonyBrowser;->c:Lcom/jirbo/adcolony/ADCImage;

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object v1, v1, Lcom/jirbo/adcolony/AdColonyBrowser;->j:Lcom/jirbo/adcolony/ADCImage;

    :goto_0
    iget-object v2, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object v2, v2, Lcom/jirbo/adcolony/AdColonyBrowser;->c:Lcom/jirbo/adcolony/ADCImage;

    iget v2, v2, Lcom/jirbo/adcolony/ADCImage;->f:I

    invoke-virtual {v1, p1, v2, v0}, Lcom/jirbo/adcolony/ADCImage;->a(Landroid/graphics/Canvas;II)V

    sget-boolean v1, Lcom/jirbo/adcolony/AdColonyBrowser;->w:Z

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object v1, v1, Lcom/jirbo/adcolony/AdColonyBrowser;->f:Lcom/jirbo/adcolony/ADCImage;

    goto :goto_1

    :cond_1
    iget-object v1, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object v1, v1, Lcom/jirbo/adcolony/AdColonyBrowser;->k:Lcom/jirbo/adcolony/ADCImage;

    :goto_1
    iget-object v2, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object v2, v2, Lcom/jirbo/adcolony/AdColonyBrowser;->c:Lcom/jirbo/adcolony/ADCImage;

    invoke-virtual {v2}, Lcom/jirbo/adcolony/ADCImage;->c()I

    move-result v2

    iget-object v3, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object v3, v3, Lcom/jirbo/adcolony/AdColonyBrowser;->l:Landroid/widget/RelativeLayout;

    invoke-virtual {v3}, Landroid/widget/RelativeLayout;->getWidth()I

    move-result v3

    div-int/lit8 v3, v3, 0xa

    add-int/2addr v2, v3

    iget-object v3, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object v3, v3, Lcom/jirbo/adcolony/AdColonyBrowser;->c:Lcom/jirbo/adcolony/ADCImage;

    iget v3, v3, Lcom/jirbo/adcolony/ADCImage;->f:I

    add-int/2addr v2, v3

    invoke-virtual {v1, p1, v2, v0}, Lcom/jirbo/adcolony/ADCImage;->a(Landroid/graphics/Canvas;II)V

    sget-boolean v1, Lcom/jirbo/adcolony/AdColonyBrowser;->x:Z

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object v1, v1, Lcom/jirbo/adcolony/AdColonyBrowser;->d:Lcom/jirbo/adcolony/ADCImage;

    goto :goto_2

    :cond_2
    iget-object v1, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object v1, v1, Lcom/jirbo/adcolony/AdColonyBrowser;->e:Lcom/jirbo/adcolony/ADCImage;

    :goto_2
    iget-object v2, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object v2, v2, Lcom/jirbo/adcolony/AdColonyBrowser;->f:Lcom/jirbo/adcolony/ADCImage;

    invoke-virtual {v2}, Lcom/jirbo/adcolony/ADCImage;->c()I

    move-result v2

    iget-object v3, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object v3, v3, Lcom/jirbo/adcolony/AdColonyBrowser;->f:Lcom/jirbo/adcolony/ADCImage;

    iget v3, v3, Lcom/jirbo/adcolony/ADCImage;->f:I

    add-int/2addr v2, v3

    iget-object v3, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object v3, v3, Lcom/jirbo/adcolony/AdColonyBrowser;->l:Landroid/widget/RelativeLayout;

    invoke-virtual {v3}, Landroid/widget/RelativeLayout;->getWidth()I

    move-result v3

    div-int/lit8 v3, v3, 0xa

    add-int/2addr v2, v3

    invoke-virtual {v1, p1, v2, v0}, Lcom/jirbo/adcolony/ADCImage;->a(Landroid/graphics/Canvas;II)V

    iget-object v1, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object v1, v1, Lcom/jirbo/adcolony/AdColonyBrowser;->g:Lcom/jirbo/adcolony/ADCImage;

    iget-object v2, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object v2, v2, Lcom/jirbo/adcolony/AdColonyBrowser;->l:Landroid/widget/RelativeLayout;

    invoke-virtual {v2}, Landroid/widget/RelativeLayout;->getWidth()I

    move-result v2

    iget-object v3, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object v3, v3, Lcom/jirbo/adcolony/AdColonyBrowser;->g:Lcom/jirbo/adcolony/ADCImage;

    iget v3, v3, Lcom/jirbo/adcolony/ADCImage;->f:I

    mul-int/lit8 v3, v3, 0x2

    sub-int/2addr v2, v3

    invoke-virtual {v1, p1, v2, v0}, Lcom/jirbo/adcolony/ADCImage;->a(Landroid/graphics/Canvas;II)V

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-boolean v0, v0, Lcom/jirbo/adcolony/AdColonyBrowser;->n:Z

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object v0, v0, Lcom/jirbo/adcolony/AdColonyBrowser;->h:Lcom/jirbo/adcolony/ADCImage;

    iget-object v1, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object v1, v1, Lcom/jirbo/adcolony/AdColonyBrowser;->c:Lcom/jirbo/adcolony/ADCImage;

    invoke-virtual {v1}, Lcom/jirbo/adcolony/ADCImage;->c()I

    move-result v1

    iget-object v2, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object v2, v2, Lcom/jirbo/adcolony/AdColonyBrowser;->h:Lcom/jirbo/adcolony/ADCImage;

    iget v2, v2, Lcom/jirbo/adcolony/ADCImage;->f:I

    div-int/lit8 v2, v2, 0x2

    sub-int/2addr v1, v2

    iget-object v2, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object v2, v2, Lcom/jirbo/adcolony/AdColonyBrowser;->c:Lcom/jirbo/adcolony/ADCImage;

    iget v2, v2, Lcom/jirbo/adcolony/ADCImage;->f:I

    div-int/lit8 v2, v2, 0x2

    add-int/2addr v1, v2

    iget-object v2, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object v2, v2, Lcom/jirbo/adcolony/AdColonyBrowser;->c:Lcom/jirbo/adcolony/ADCImage;

    invoke-virtual {v2}, Lcom/jirbo/adcolony/ADCImage;->d()I

    move-result v2

    iget-object v3, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object v3, v3, Lcom/jirbo/adcolony/AdColonyBrowser;->h:Lcom/jirbo/adcolony/ADCImage;

    iget v3, v3, Lcom/jirbo/adcolony/ADCImage;->g:I

    div-int/lit8 v3, v3, 0x2

    sub-int/2addr v2, v3

    iget-object v3, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object v3, v3, Lcom/jirbo/adcolony/AdColonyBrowser;->c:Lcom/jirbo/adcolony/ADCImage;

    iget v3, v3, Lcom/jirbo/adcolony/ADCImage;->g:I

    div-int/lit8 v3, v3, 0x2

    add-int/2addr v2, v3

    invoke-virtual {v0, v1, v2}, Lcom/jirbo/adcolony/ADCImage;->c(II)V

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object v0, v0, Lcom/jirbo/adcolony/AdColonyBrowser;->h:Lcom/jirbo/adcolony/ADCImage;

    invoke-virtual {v0, p1}, Lcom/jirbo/adcolony/ADCImage;->a(Landroid/graphics/Canvas;)V

    :cond_3
    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-boolean v0, v0, Lcom/jirbo/adcolony/AdColonyBrowser;->o:Z

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object v0, v0, Lcom/jirbo/adcolony/AdColonyBrowser;->h:Lcom/jirbo/adcolony/ADCImage;

    iget-object v1, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object v1, v1, Lcom/jirbo/adcolony/AdColonyBrowser;->f:Lcom/jirbo/adcolony/ADCImage;

    invoke-virtual {v1}, Lcom/jirbo/adcolony/ADCImage;->c()I

    move-result v1

    iget-object v2, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object v2, v2, Lcom/jirbo/adcolony/AdColonyBrowser;->h:Lcom/jirbo/adcolony/ADCImage;

    iget v2, v2, Lcom/jirbo/adcolony/ADCImage;->f:I

    div-int/lit8 v2, v2, 0x2

    sub-int/2addr v1, v2

    iget-object v2, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object v2, v2, Lcom/jirbo/adcolony/AdColonyBrowser;->f:Lcom/jirbo/adcolony/ADCImage;

    iget v2, v2, Lcom/jirbo/adcolony/ADCImage;->f:I

    div-int/lit8 v2, v2, 0x2

    add-int/2addr v1, v2

    iget-object v2, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object v2, v2, Lcom/jirbo/adcolony/AdColonyBrowser;->f:Lcom/jirbo/adcolony/ADCImage;

    invoke-virtual {v2}, Lcom/jirbo/adcolony/ADCImage;->d()I

    move-result v2

    iget-object v3, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object v3, v3, Lcom/jirbo/adcolony/AdColonyBrowser;->h:Lcom/jirbo/adcolony/ADCImage;

    iget v3, v3, Lcom/jirbo/adcolony/ADCImage;->g:I

    div-int/lit8 v3, v3, 0x2

    sub-int/2addr v2, v3

    iget-object v3, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object v3, v3, Lcom/jirbo/adcolony/AdColonyBrowser;->f:Lcom/jirbo/adcolony/ADCImage;

    iget v3, v3, Lcom/jirbo/adcolony/ADCImage;->g:I

    div-int/lit8 v3, v3, 0x2

    add-int/2addr v2, v3

    invoke-virtual {v0, v1, v2}, Lcom/jirbo/adcolony/ADCImage;->c(II)V

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object v0, v0, Lcom/jirbo/adcolony/AdColonyBrowser;->h:Lcom/jirbo/adcolony/ADCImage;

    invoke-virtual {v0, p1}, Lcom/jirbo/adcolony/ADCImage;->a(Landroid/graphics/Canvas;)V

    :cond_4
    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-boolean v0, v0, Lcom/jirbo/adcolony/AdColonyBrowser;->p:Z

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object v0, v0, Lcom/jirbo/adcolony/AdColonyBrowser;->h:Lcom/jirbo/adcolony/ADCImage;

    iget-object v1, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object v1, v1, Lcom/jirbo/adcolony/AdColonyBrowser;->e:Lcom/jirbo/adcolony/ADCImage;

    invoke-virtual {v1}, Lcom/jirbo/adcolony/ADCImage;->c()I

    move-result v1

    iget-object v2, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object v2, v2, Lcom/jirbo/adcolony/AdColonyBrowser;->h:Lcom/jirbo/adcolony/ADCImage;

    iget v2, v2, Lcom/jirbo/adcolony/ADCImage;->f:I

    div-int/lit8 v2, v2, 0x2

    sub-int/2addr v1, v2

    iget-object v2, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object v2, v2, Lcom/jirbo/adcolony/AdColonyBrowser;->e:Lcom/jirbo/adcolony/ADCImage;

    iget v2, v2, Lcom/jirbo/adcolony/ADCImage;->f:I

    div-int/lit8 v2, v2, 0x2

    add-int/2addr v1, v2

    iget-object v2, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object v2, v2, Lcom/jirbo/adcolony/AdColonyBrowser;->e:Lcom/jirbo/adcolony/ADCImage;

    invoke-virtual {v2}, Lcom/jirbo/adcolony/ADCImage;->d()I

    move-result v2

    iget-object v3, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object v3, v3, Lcom/jirbo/adcolony/AdColonyBrowser;->h:Lcom/jirbo/adcolony/ADCImage;

    iget v3, v3, Lcom/jirbo/adcolony/ADCImage;->g:I

    div-int/lit8 v3, v3, 0x2

    sub-int/2addr v2, v3

    iget-object v3, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object v3, v3, Lcom/jirbo/adcolony/AdColonyBrowser;->e:Lcom/jirbo/adcolony/ADCImage;

    iget v3, v3, Lcom/jirbo/adcolony/ADCImage;->g:I

    div-int/lit8 v3, v3, 0x2

    add-int/2addr v2, v3

    invoke-virtual {v0, v1, v2}, Lcom/jirbo/adcolony/ADCImage;->c(II)V

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object v0, v0, Lcom/jirbo/adcolony/AdColonyBrowser;->h:Lcom/jirbo/adcolony/ADCImage;

    invoke-virtual {v0, p1}, Lcom/jirbo/adcolony/ADCImage;->a(Landroid/graphics/Canvas;)V

    :cond_5
    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-boolean v0, v0, Lcom/jirbo/adcolony/AdColonyBrowser;->q:Z

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object v0, v0, Lcom/jirbo/adcolony/AdColonyBrowser;->h:Lcom/jirbo/adcolony/ADCImage;

    iget-object v1, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object v1, v1, Lcom/jirbo/adcolony/AdColonyBrowser;->g:Lcom/jirbo/adcolony/ADCImage;

    invoke-virtual {v1}, Lcom/jirbo/adcolony/ADCImage;->c()I

    move-result v1

    iget-object v2, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object v2, v2, Lcom/jirbo/adcolony/AdColonyBrowser;->h:Lcom/jirbo/adcolony/ADCImage;

    iget v2, v2, Lcom/jirbo/adcolony/ADCImage;->f:I

    div-int/lit8 v2, v2, 0x2

    sub-int/2addr v1, v2

    iget-object v2, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object v2, v2, Lcom/jirbo/adcolony/AdColonyBrowser;->g:Lcom/jirbo/adcolony/ADCImage;

    iget v2, v2, Lcom/jirbo/adcolony/ADCImage;->f:I

    div-int/lit8 v2, v2, 0x2

    add-int/2addr v1, v2

    iget-object v2, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object v2, v2, Lcom/jirbo/adcolony/AdColonyBrowser;->g:Lcom/jirbo/adcolony/ADCImage;

    invoke-virtual {v2}, Lcom/jirbo/adcolony/ADCImage;->d()I

    move-result v2

    iget-object v3, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object v3, v3, Lcom/jirbo/adcolony/AdColonyBrowser;->h:Lcom/jirbo/adcolony/ADCImage;

    iget v3, v3, Lcom/jirbo/adcolony/ADCImage;->g:I

    div-int/lit8 v3, v3, 0x2

    sub-int/2addr v2, v3

    iget-object v3, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object v3, v3, Lcom/jirbo/adcolony/AdColonyBrowser;->g:Lcom/jirbo/adcolony/ADCImage;

    iget v3, v3, Lcom/jirbo/adcolony/ADCImage;->g:I

    div-int/lit8 v3, v3, 0x2

    add-int/2addr v2, v3

    invoke-virtual {v0, v1, v2}, Lcom/jirbo/adcolony/ADCImage;->c(II)V

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object v0, v0, Lcom/jirbo/adcolony/AdColonyBrowser;->h:Lcom/jirbo/adcolony/ADCImage;

    invoke-virtual {v0, p1}, Lcom/jirbo/adcolony/ADCImage;->a(Landroid/graphics/Canvas;)V

    :cond_6
    invoke-virtual {p0}, Lcom/jirbo/adcolony/AdColonyBrowser$a;->a()V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 5

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    float-to-int v1, v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    float-to-int p1, p1

    const/4 v2, 0x1

    if-nez v0, :cond_3

    iget-object v3, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object v3, v3, Lcom/jirbo/adcolony/AdColonyBrowser;->c:Lcom/jirbo/adcolony/ADCImage;

    invoke-virtual {p0, v3, v1, p1}, Lcom/jirbo/adcolony/AdColonyBrowser$a;->a(Lcom/jirbo/adcolony/ADCImage;II)Z

    move-result v3

    if-eqz v3, :cond_0

    sget-boolean v3, Lcom/jirbo/adcolony/AdColonyBrowser;->v:Z

    if-eqz v3, :cond_0

    iget-object p1, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iput-boolean v2, p1, Lcom/jirbo/adcolony/AdColonyBrowser;->n:Z

    invoke-virtual {p0}, Lcom/jirbo/adcolony/AdColonyBrowser$a;->invalidate()V

    return v2

    :cond_0
    iget-object v3, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object v3, v3, Lcom/jirbo/adcolony/AdColonyBrowser;->f:Lcom/jirbo/adcolony/ADCImage;

    invoke-virtual {p0, v3, v1, p1}, Lcom/jirbo/adcolony/AdColonyBrowser$a;->a(Lcom/jirbo/adcolony/ADCImage;II)Z

    move-result v3

    if-eqz v3, :cond_1

    sget-boolean v3, Lcom/jirbo/adcolony/AdColonyBrowser;->w:Z

    if-eqz v3, :cond_1

    iget-object p1, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iput-boolean v2, p1, Lcom/jirbo/adcolony/AdColonyBrowser;->o:Z

    invoke-virtual {p0}, Lcom/jirbo/adcolony/AdColonyBrowser$a;->invalidate()V

    return v2

    :cond_1
    iget-object v3, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object v3, v3, Lcom/jirbo/adcolony/AdColonyBrowser;->e:Lcom/jirbo/adcolony/ADCImage;

    invoke-virtual {p0, v3, v1, p1}, Lcom/jirbo/adcolony/AdColonyBrowser$a;->a(Lcom/jirbo/adcolony/ADCImage;II)Z

    move-result v3

    if-eqz v3, :cond_2

    iget-object p1, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iput-boolean v2, p1, Lcom/jirbo/adcolony/AdColonyBrowser;->p:Z

    invoke-virtual {p0}, Lcom/jirbo/adcolony/AdColonyBrowser$a;->invalidate()V

    return v2

    :cond_2
    iget-object v3, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object v3, v3, Lcom/jirbo/adcolony/AdColonyBrowser;->g:Lcom/jirbo/adcolony/ADCImage;

    invoke-virtual {p0, v3, v1, p1}, Lcom/jirbo/adcolony/AdColonyBrowser$a;->a(Lcom/jirbo/adcolony/ADCImage;II)Z

    move-result v3

    if-eqz v3, :cond_3

    iget-object p1, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iput-boolean v2, p1, Lcom/jirbo/adcolony/AdColonyBrowser;->q:Z

    invoke-virtual {p0}, Lcom/jirbo/adcolony/AdColonyBrowser$a;->invalidate()V

    return v2

    :cond_3
    const/4 v3, 0x0

    if-ne v0, v2, :cond_9

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object v0, v0, Lcom/jirbo/adcolony/AdColonyBrowser;->c:Lcom/jirbo/adcolony/ADCImage;

    invoke-virtual {p0, v0, v1, p1}, Lcom/jirbo/adcolony/AdColonyBrowser$a;->a(Lcom/jirbo/adcolony/ADCImage;II)Z

    move-result v0

    if-eqz v0, :cond_4

    sget-boolean v0, Lcom/jirbo/adcolony/AdColonyBrowser;->v:Z

    if-eqz v0, :cond_4

    iget-object p1, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object p1, p1, Lcom/jirbo/adcolony/AdColonyBrowser;->b:Landroid/webkit/WebView;

    invoke-virtual {p1}, Landroid/webkit/WebView;->goBack()V

    invoke-virtual {p0}, Lcom/jirbo/adcolony/AdColonyBrowser$a;->b()V

    return v2

    :cond_4
    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object v0, v0, Lcom/jirbo/adcolony/AdColonyBrowser;->f:Lcom/jirbo/adcolony/ADCImage;

    invoke-virtual {p0, v0, v1, p1}, Lcom/jirbo/adcolony/AdColonyBrowser$a;->a(Lcom/jirbo/adcolony/ADCImage;II)Z

    move-result v0

    if-eqz v0, :cond_5

    sget-boolean v0, Lcom/jirbo/adcolony/AdColonyBrowser;->w:Z

    if-eqz v0, :cond_5

    iget-object p1, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object p1, p1, Lcom/jirbo/adcolony/AdColonyBrowser;->b:Landroid/webkit/WebView;

    invoke-virtual {p1}, Landroid/webkit/WebView;->goForward()V

    invoke-virtual {p0}, Lcom/jirbo/adcolony/AdColonyBrowser$a;->b()V

    return v2

    :cond_5
    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object v0, v0, Lcom/jirbo/adcolony/AdColonyBrowser;->e:Lcom/jirbo/adcolony/ADCImage;

    invoke-virtual {p0, v0, v1, p1}, Lcom/jirbo/adcolony/AdColonyBrowser$a;->a(Lcom/jirbo/adcolony/ADCImage;II)Z

    move-result v0

    if-eqz v0, :cond_6

    sget-boolean v0, Lcom/jirbo/adcolony/AdColonyBrowser;->x:Z

    if-eqz v0, :cond_6

    iget-object p1, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object p1, p1, Lcom/jirbo/adcolony/AdColonyBrowser;->b:Landroid/webkit/WebView;

    invoke-virtual {p1}, Landroid/webkit/WebView;->stopLoading()V

    invoke-virtual {p0}, Lcom/jirbo/adcolony/AdColonyBrowser$a;->b()V

    return v2

    :cond_6
    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object v0, v0, Lcom/jirbo/adcolony/AdColonyBrowser;->e:Lcom/jirbo/adcolony/ADCImage;

    invoke-virtual {p0, v0, v1, p1}, Lcom/jirbo/adcolony/AdColonyBrowser$a;->a(Lcom/jirbo/adcolony/ADCImage;II)Z

    move-result v0

    if-eqz v0, :cond_7

    sget-boolean v0, Lcom/jirbo/adcolony/AdColonyBrowser;->x:Z

    if-nez v0, :cond_7

    iget-object p1, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object p1, p1, Lcom/jirbo/adcolony/AdColonyBrowser;->b:Landroid/webkit/WebView;

    invoke-virtual {p1}, Landroid/webkit/WebView;->reload()V

    invoke-virtual {p0}, Lcom/jirbo/adcolony/AdColonyBrowser$a;->b()V

    return v2

    :cond_7
    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object v0, v0, Lcom/jirbo/adcolony/AdColonyBrowser;->g:Lcom/jirbo/adcolony/ADCImage;

    invoke-virtual {p0, v0, v1, p1}, Lcom/jirbo/adcolony/AdColonyBrowser$a;->a(Lcom/jirbo/adcolony/ADCImage;II)Z

    move-result p1

    if-eqz p1, :cond_8

    sput-boolean v2, Lcom/jirbo/adcolony/AdColonyBrowser;->C:Z

    iget-object p1, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object p1, p1, Lcom/jirbo/adcolony/AdColonyBrowser;->b:Landroid/webkit/WebView;

    const-string v0, "text/html"

    const-string v1, "utf-8"

    const-string v4, ""

    invoke-virtual {p1, v4, v0, v1}, Landroid/webkit/WebView;->loadData(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-boolean v3, Lcom/jirbo/adcolony/AdColonyBrowser;->w:Z

    sput-boolean v3, Lcom/jirbo/adcolony/AdColonyBrowser;->v:Z

    sput-boolean v3, Lcom/jirbo/adcolony/AdColonyBrowser;->x:Z

    invoke-virtual {p0}, Lcom/jirbo/adcolony/AdColonyBrowser$a;->b()V

    iget-object p1, p0, Lcom/jirbo/adcolony/AdColonyBrowser$a;->c:Lcom/jirbo/adcolony/AdColonyBrowser;

    invoke-virtual {p1}, Lcom/jirbo/adcolony/AdColonyBrowser;->finish()V

    return v2

    :cond_8
    invoke-virtual {p0}, Lcom/jirbo/adcolony/AdColonyBrowser$a;->b()V

    :cond_9
    return v3
.end method
