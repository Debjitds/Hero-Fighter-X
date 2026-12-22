.class Lcom/jirbo/adcolony/AdColonyBrowser$b;
.super Landroid/view/View;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jirbo/adcolony/AdColonyBrowser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "b"
.end annotation


# instance fields
.field a:Landroid/graphics/Rect;

.field final synthetic b:Lcom/jirbo/adcolony/AdColonyBrowser;


# direct methods
.method public constructor <init>(Lcom/jirbo/adcolony/AdColonyBrowser;Landroid/app/Activity;)V
    .locals 0

    iput-object p1, p0, Lcom/jirbo/adcolony/AdColonyBrowser$b;->b:Lcom/jirbo/adcolony/AdColonyBrowser;

    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Lcom/jirbo/adcolony/AdColonyBrowser$b;->a:Landroid/graphics/Rect;

    return-void
.end method


# virtual methods
.method public onDraw(Landroid/graphics/Canvas;)V
    .locals 4

    sget-boolean v0, Lcom/jirbo/adcolony/AdColonyBrowser;->y:Z

    if-nez v0, :cond_0

    const/16 v0, 0xff

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1, v1, v1}, Landroid/graphics/Canvas;->drawARGB(IIII)V

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyBrowser$b;->a:Landroid/graphics/Rect;

    invoke-virtual {p0, v0}, Lcom/jirbo/adcolony/AdColonyBrowser$b;->getDrawingRect(Landroid/graphics/Rect;)V

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyBrowser$b;->b:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object v0, v0, Lcom/jirbo/adcolony/AdColonyBrowser;->i:Lcom/jirbo/adcolony/ADCImage;

    iget-object v1, p0, Lcom/jirbo/adcolony/AdColonyBrowser$b;->a:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v1

    iget-object v2, p0, Lcom/jirbo/adcolony/AdColonyBrowser$b;->b:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object v2, v2, Lcom/jirbo/adcolony/AdColonyBrowser;->i:Lcom/jirbo/adcolony/ADCImage;

    iget v2, v2, Lcom/jirbo/adcolony/ADCImage;->f:I

    sub-int/2addr v1, v2

    div-int/lit8 v1, v1, 0x2

    iget-object v2, p0, Lcom/jirbo/adcolony/AdColonyBrowser$b;->a:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v2

    iget-object v3, p0, Lcom/jirbo/adcolony/AdColonyBrowser$b;->b:Lcom/jirbo/adcolony/AdColonyBrowser;

    iget-object v3, v3, Lcom/jirbo/adcolony/AdColonyBrowser;->i:Lcom/jirbo/adcolony/ADCImage;

    iget v3, v3, Lcom/jirbo/adcolony/ADCImage;->g:I

    sub-int/2addr v2, v3

    div-int/lit8 v2, v2, 0x2

    invoke-virtual {v0, p1, v1, v2}, Lcom/jirbo/adcolony/ADCImage;->a(Landroid/graphics/Canvas;II)V

    invoke-virtual {p0}, Lcom/jirbo/adcolony/AdColonyBrowser$b;->invalidate()V

    :cond_0
    return-void
.end method
