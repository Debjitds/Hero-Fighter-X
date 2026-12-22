.class Lcom/jirbo/adcolony/e$6;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/SurfaceHolder$Callback;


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

    iput-object p1, p0, Lcom/jirbo/adcolony/e$6;->a:Lcom/jirbo/adcolony/e;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public surfaceChanged(Landroid/view/SurfaceHolder;III)V
    .locals 2

    iget-object p1, p0, Lcom/jirbo/adcolony/e$6;->a:Lcom/jirbo/adcolony/e;

    iput p3, p1, Lcom/jirbo/adcolony/e;->u:I

    iget-object p1, p0, Lcom/jirbo/adcolony/e$6;->a:Lcom/jirbo/adcolony/e;

    iput p4, p1, Lcom/jirbo/adcolony/e;->v:I

    iget-object p1, p0, Lcom/jirbo/adcolony/e$6;->a:Lcom/jirbo/adcolony/e;

    iget p1, p1, Lcom/jirbo/adcolony/e;->p:I

    const/4 p2, 0x3

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-ne p1, p2, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iget-object p2, p0, Lcom/jirbo/adcolony/e$6;->a:Lcom/jirbo/adcolony/e;

    iget p2, p2, Lcom/jirbo/adcolony/e;->s:I

    if-ne p2, p3, :cond_1

    iget-object p2, p0, Lcom/jirbo/adcolony/e$6;->a:Lcom/jirbo/adcolony/e;

    iget p2, p2, Lcom/jirbo/adcolony/e;->t:I

    if-ne p2, p4, :cond_1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :goto_1
    iget-object p2, p0, Lcom/jirbo/adcolony/e$6;->a:Lcom/jirbo/adcolony/e;

    iget-object p2, p2, Lcom/jirbo/adcolony/e;->r:Landroid/media/MediaPlayer;

    if-eqz p2, :cond_3

    if-eqz p1, :cond_3

    if-eqz v0, :cond_3

    iget-object p1, p0, Lcom/jirbo/adcolony/e$6;->a:Lcom/jirbo/adcolony/e;

    iget p1, p1, Lcom/jirbo/adcolony/e;->B:I

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/jirbo/adcolony/e$6;->a:Lcom/jirbo/adcolony/e;

    iget p2, p1, Lcom/jirbo/adcolony/e;->B:I

    invoke-virtual {p1, p2}, Lcom/jirbo/adcolony/e;->seekTo(I)V

    :cond_2
    iget-object p1, p0, Lcom/jirbo/adcolony/e$6;->a:Lcom/jirbo/adcolony/e;

    invoke-virtual {p1}, Lcom/jirbo/adcolony/e;->start()V

    iget-object p1, p0, Lcom/jirbo/adcolony/e$6;->a:Lcom/jirbo/adcolony/e;

    iget-object p1, p1, Lcom/jirbo/adcolony/e;->w:Landroid/widget/MediaController;

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/jirbo/adcolony/e$6;->a:Lcom/jirbo/adcolony/e;

    iget-object p1, p1, Lcom/jirbo/adcolony/e;->w:Landroid/widget/MediaController;

    invoke-virtual {p1}, Landroid/widget/MediaController;->show()V

    :cond_3
    return-void
.end method

.method public surfaceCreated(Landroid/view/SurfaceHolder;)V
    .locals 1

    iget-object v0, p0, Lcom/jirbo/adcolony/e$6;->a:Lcom/jirbo/adcolony/e;

    iput-object p1, v0, Lcom/jirbo/adcolony/e;->q:Landroid/view/SurfaceHolder;

    iget-object p1, p0, Lcom/jirbo/adcolony/e$6;->a:Lcom/jirbo/adcolony/e;

    iget-object p1, p1, Lcom/jirbo/adcolony/e;->r:Landroid/media/MediaPlayer;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/jirbo/adcolony/e$6;->a:Lcom/jirbo/adcolony/e;

    iget p1, p1, Lcom/jirbo/adcolony/e;->o:I

    const/4 v0, 0x6

    if-ne p1, v0, :cond_0

    iget-object p1, p0, Lcom/jirbo/adcolony/e$6;->a:Lcom/jirbo/adcolony/e;

    iget p1, p1, Lcom/jirbo/adcolony/e;->p:I

    const/4 v0, 0x7

    if-ne p1, v0, :cond_0

    iget-object p1, p0, Lcom/jirbo/adcolony/e$6;->a:Lcom/jirbo/adcolony/e;

    iget-object p1, p1, Lcom/jirbo/adcolony/e;->r:Landroid/media/MediaPlayer;

    iget-object v0, p0, Lcom/jirbo/adcolony/e$6;->a:Lcom/jirbo/adcolony/e;

    iget-object v0, v0, Lcom/jirbo/adcolony/e;->q:Landroid/view/SurfaceHolder;

    invoke-virtual {p1, v0}, Landroid/media/MediaPlayer;->setDisplay(Landroid/view/SurfaceHolder;)V

    iget-object p1, p0, Lcom/jirbo/adcolony/e$6;->a:Lcom/jirbo/adcolony/e;

    invoke-virtual {p1}, Lcom/jirbo/adcolony/e;->d()V

    return-void

    :cond_0
    iget-object p1, p0, Lcom/jirbo/adcolony/e$6;->a:Lcom/jirbo/adcolony/e;

    invoke-static {p1}, Lcom/jirbo/adcolony/e;->a(Lcom/jirbo/adcolony/e;)V

    return-void
.end method

.method public surfaceDestroyed(Landroid/view/SurfaceHolder;)V
    .locals 1

    iget-object p1, p0, Lcom/jirbo/adcolony/e$6;->a:Lcom/jirbo/adcolony/e;

    const/4 v0, 0x0

    iput-object v0, p1, Lcom/jirbo/adcolony/e;->q:Landroid/view/SurfaceHolder;

    iget-object p1, p0, Lcom/jirbo/adcolony/e$6;->a:Lcom/jirbo/adcolony/e;

    iget-object p1, p1, Lcom/jirbo/adcolony/e;->w:Landroid/widget/MediaController;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/jirbo/adcolony/e$6;->a:Lcom/jirbo/adcolony/e;

    iget-object p1, p1, Lcom/jirbo/adcolony/e;->w:Landroid/widget/MediaController;

    invoke-virtual {p1}, Landroid/widget/MediaController;->hide()V

    :cond_0
    iget-object p1, p0, Lcom/jirbo/adcolony/e$6;->a:Lcom/jirbo/adcolony/e;

    iget p1, p1, Lcom/jirbo/adcolony/e;->o:I

    const/4 v0, 0x6

    if-eq p1, v0, :cond_1

    iget-object p1, p0, Lcom/jirbo/adcolony/e$6;->a:Lcom/jirbo/adcolony/e;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/jirbo/adcolony/e;->a(Lcom/jirbo/adcolony/e;Z)V

    :cond_1
    return-void
.end method
