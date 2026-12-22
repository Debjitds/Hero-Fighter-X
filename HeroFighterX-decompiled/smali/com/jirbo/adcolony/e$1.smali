.class Lcom/jirbo/adcolony/e$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/media/MediaPlayer$OnVideoSizeChangedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jirbo/adcolony/e;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/jirbo/adcolony/e;


# direct methods
.method constructor <init>(Lcom/jirbo/adcolony/e;)V
    .locals 0

    iput-object p1, p0, Lcom/jirbo/adcolony/e$1;->a:Lcom/jirbo/adcolony/e;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onVideoSizeChanged(Landroid/media/MediaPlayer;II)V
    .locals 0

    iget-object p2, p0, Lcom/jirbo/adcolony/e$1;->a:Lcom/jirbo/adcolony/e;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->getVideoWidth()I

    move-result p3

    iput p3, p2, Lcom/jirbo/adcolony/e;->s:I

    iget-object p2, p0, Lcom/jirbo/adcolony/e$1;->a:Lcom/jirbo/adcolony/e;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->getVideoHeight()I

    move-result p1

    iput p1, p2, Lcom/jirbo/adcolony/e;->t:I

    iget-object p1, p0, Lcom/jirbo/adcolony/e$1;->a:Lcom/jirbo/adcolony/e;

    iget p1, p1, Lcom/jirbo/adcolony/e;->s:I

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/jirbo/adcolony/e$1;->a:Lcom/jirbo/adcolony/e;

    iget p1, p1, Lcom/jirbo/adcolony/e;->t:I

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/jirbo/adcolony/e$1;->a:Lcom/jirbo/adcolony/e;

    invoke-virtual {p1}, Lcom/jirbo/adcolony/e;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object p1

    iget-object p2, p0, Lcom/jirbo/adcolony/e$1;->a:Lcom/jirbo/adcolony/e;

    iget p2, p2, Lcom/jirbo/adcolony/e;->s:I

    iget-object p3, p0, Lcom/jirbo/adcolony/e$1;->a:Lcom/jirbo/adcolony/e;

    iget p3, p3, Lcom/jirbo/adcolony/e;->t:I

    invoke-interface {p1, p2, p3}, Landroid/view/SurfaceHolder;->setFixedSize(II)V

    :cond_0
    return-void
.end method
