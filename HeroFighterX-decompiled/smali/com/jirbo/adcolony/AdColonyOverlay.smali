.class public Lcom/jirbo/adcolony/AdColonyOverlay;
.super Lcom/jirbo/adcolony/ADCVideo;


# instance fields
.field U:Landroid/graphics/Rect;

.field V:I


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lcom/jirbo/adcolony/ADCVideo;-><init>()V

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/jirbo/adcolony/AdColonyOverlay;->U:Landroid/graphics/Rect;

    const/4 v0, 0x0

    iput v0, p0, Lcom/jirbo/adcolony/AdColonyOverlay;->V:I

    return-void
.end method


# virtual methods
.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 5

    invoke-super {p0, p1}, Lcom/jirbo/adcolony/ADCVideo;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    invoke-virtual {p0}, Lcom/jirbo/adcolony/AdColonyOverlay;->getWindowManager()Landroid/view/WindowManager;

    move-result-object p1

    invoke-interface {p1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Display;->getWidth()I

    move-result v0

    iput v0, p0, Lcom/jirbo/adcolony/AdColonyOverlay;->t:I

    invoke-virtual {p1}, Landroid/view/Display;->getHeight()I

    move-result p1

    iput p1, p0, Lcom/jirbo/adcolony/AdColonyOverlay;->u:I

    const/4 p1, 0x1

    sput-boolean p1, Lcom/jirbo/adcolony/a;->B:Z

    new-instance p1, Landroid/view/View;

    invoke-direct {p1, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/high16 v0, -0x1000000

    invoke-virtual {p1, v0}, Landroid/view/View;->setBackgroundColor(I)V

    sget-boolean v0, Lcom/jirbo/adcolony/AdColonyOverlay;->d:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyOverlay;->F:Lcom/jirbo/adcolony/ae;

    iget-boolean v0, v0, Lcom/jirbo/adcolony/ae;->Q:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyOverlay;->O:Landroid/widget/FrameLayout;

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    iget v2, p0, Lcom/jirbo/adcolony/AdColonyOverlay;->t:I

    iget v3, p0, Lcom/jirbo/adcolony/AdColonyOverlay;->u:I

    iget-object v4, p0, Lcom/jirbo/adcolony/AdColonyOverlay;->F:Lcom/jirbo/adcolony/ae;

    iget v4, v4, Lcom/jirbo/adcolony/ae;->m:I

    sub-int/2addr v3, v4

    const/16 v4, 0x11

    invoke-direct {v1, v2, v3, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyOverlay;->N:Landroid/widget/FrameLayout;

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    iget v2, p0, Lcom/jirbo/adcolony/AdColonyOverlay;->t:I

    iget v3, p0, Lcom/jirbo/adcolony/AdColonyOverlay;->u:I

    invoke-direct {v1, v2, v3, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, p1, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    new-instance v1, Lcom/jirbo/adcolony/AdColonyOverlay$1;

    invoke-direct {v1, p0, p1}, Lcom/jirbo/adcolony/AdColonyOverlay$1;-><init>(Lcom/jirbo/adcolony/AdColonyOverlay;Landroid/view/View;)V

    const-wide/16 v2, 0x5dc

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    iget-object p1, p0, Lcom/jirbo/adcolony/AdColonyOverlay;->F:Lcom/jirbo/adcolony/ae;

    invoke-virtual {p1}, Lcom/jirbo/adcolony/ae;->a()V

    return-void
.end method
