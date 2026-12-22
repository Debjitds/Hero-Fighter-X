.class Lcom/jirbo/adcolony/e$2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/media/MediaPlayer$OnPreparedListener;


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

    iput-object p1, p0, Lcom/jirbo/adcolony/e$2;->a:Lcom/jirbo/adcolony/e;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPrepared(Landroid/media/MediaPlayer;)V
    .locals 4

    iget-object v0, p0, Lcom/jirbo/adcolony/e$2;->a:Lcom/jirbo/adcolony/e;

    const/4 v1, 0x2

    iput v1, v0, Lcom/jirbo/adcolony/e;->o:I

    iget-object v0, p0, Lcom/jirbo/adcolony/e$2;->a:Lcom/jirbo/adcolony/e;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/jirbo/adcolony/e;->E:Z

    iput-boolean v1, v0, Lcom/jirbo/adcolony/e;->D:Z

    iput-boolean v1, v0, Lcom/jirbo/adcolony/e;->C:Z

    iget-object v0, p0, Lcom/jirbo/adcolony/e$2;->a:Lcom/jirbo/adcolony/e;

    iget-object v0, v0, Lcom/jirbo/adcolony/e;->y:Landroid/media/MediaPlayer$OnPreparedListener;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/jirbo/adcolony/e$2;->a:Lcom/jirbo/adcolony/e;

    iget-object v0, v0, Lcom/jirbo/adcolony/e;->y:Landroid/media/MediaPlayer$OnPreparedListener;

    iget-object v2, p0, Lcom/jirbo/adcolony/e$2;->a:Lcom/jirbo/adcolony/e;

    iget-object v2, v2, Lcom/jirbo/adcolony/e;->r:Landroid/media/MediaPlayer;

    invoke-interface {v0, v2}, Landroid/media/MediaPlayer$OnPreparedListener;->onPrepared(Landroid/media/MediaPlayer;)V

    :cond_0
    iget-object v0, p0, Lcom/jirbo/adcolony/e$2;->a:Lcom/jirbo/adcolony/e;

    iget-object v0, v0, Lcom/jirbo/adcolony/e;->w:Landroid/widget/MediaController;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/jirbo/adcolony/e$2;->a:Lcom/jirbo/adcolony/e;

    iget-object v0, v0, Lcom/jirbo/adcolony/e;->w:Landroid/widget/MediaController;

    invoke-virtual {v0, v1}, Landroid/widget/MediaController;->setEnabled(Z)V

    :cond_1
    iget-object v0, p0, Lcom/jirbo/adcolony/e$2;->a:Lcom/jirbo/adcolony/e;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->getVideoWidth()I

    move-result v1

    iput v1, v0, Lcom/jirbo/adcolony/e;->s:I

    iget-object v0, p0, Lcom/jirbo/adcolony/e$2;->a:Lcom/jirbo/adcolony/e;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->getVideoHeight()I

    move-result p1

    iput p1, v0, Lcom/jirbo/adcolony/e;->t:I

    iget-object p1, p0, Lcom/jirbo/adcolony/e$2;->a:Lcom/jirbo/adcolony/e;

    iget p1, p1, Lcom/jirbo/adcolony/e;->B:I

    if-eqz p1, :cond_2

    iget-object v0, p0, Lcom/jirbo/adcolony/e$2;->a:Lcom/jirbo/adcolony/e;

    invoke-virtual {v0, p1}, Lcom/jirbo/adcolony/e;->seekTo(I)V

    :cond_2
    iget-object v0, p0, Lcom/jirbo/adcolony/e$2;->a:Lcom/jirbo/adcolony/e;

    iget v0, v0, Lcom/jirbo/adcolony/e;->s:I

    const/4 v1, 0x3

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/jirbo/adcolony/e$2;->a:Lcom/jirbo/adcolony/e;

    iget v0, v0, Lcom/jirbo/adcolony/e;->t:I

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/jirbo/adcolony/e$2;->a:Lcom/jirbo/adcolony/e;

    invoke-virtual {v0}, Lcom/jirbo/adcolony/e;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v0

    iget-object v2, p0, Lcom/jirbo/adcolony/e$2;->a:Lcom/jirbo/adcolony/e;

    iget v2, v2, Lcom/jirbo/adcolony/e;->s:I

    iget-object v3, p0, Lcom/jirbo/adcolony/e$2;->a:Lcom/jirbo/adcolony/e;

    iget v3, v3, Lcom/jirbo/adcolony/e;->t:I

    invoke-interface {v0, v2, v3}, Landroid/view/SurfaceHolder;->setFixedSize(II)V

    iget-object v0, p0, Lcom/jirbo/adcolony/e$2;->a:Lcom/jirbo/adcolony/e;

    iget v0, v0, Lcom/jirbo/adcolony/e;->u:I

    iget-object v2, p0, Lcom/jirbo/adcolony/e$2;->a:Lcom/jirbo/adcolony/e;

    iget v2, v2, Lcom/jirbo/adcolony/e;->s:I

    if-ne v0, v2, :cond_6

    iget-object v0, p0, Lcom/jirbo/adcolony/e$2;->a:Lcom/jirbo/adcolony/e;

    iget v0, v0, Lcom/jirbo/adcolony/e;->v:I

    iget-object v2, p0, Lcom/jirbo/adcolony/e$2;->a:Lcom/jirbo/adcolony/e;

    iget v2, v2, Lcom/jirbo/adcolony/e;->t:I

    if-ne v0, v2, :cond_6

    iget-object v0, p0, Lcom/jirbo/adcolony/e$2;->a:Lcom/jirbo/adcolony/e;

    iget v0, v0, Lcom/jirbo/adcolony/e;->p:I

    if-ne v0, v1, :cond_3

    iget-object p1, p0, Lcom/jirbo/adcolony/e$2;->a:Lcom/jirbo/adcolony/e;

    invoke-virtual {p1}, Lcom/jirbo/adcolony/e;->start()V

    iget-object p1, p0, Lcom/jirbo/adcolony/e$2;->a:Lcom/jirbo/adcolony/e;

    iget-object p1, p1, Lcom/jirbo/adcolony/e;->w:Landroid/widget/MediaController;

    if-eqz p1, :cond_6

    iget-object p1, p0, Lcom/jirbo/adcolony/e$2;->a:Lcom/jirbo/adcolony/e;

    iget-object p1, p1, Lcom/jirbo/adcolony/e;->w:Landroid/widget/MediaController;

    invoke-virtual {p1}, Landroid/widget/MediaController;->show()V

    return-void

    :cond_3
    iget-object v0, p0, Lcom/jirbo/adcolony/e$2;->a:Lcom/jirbo/adcolony/e;

    invoke-virtual {v0}, Lcom/jirbo/adcolony/e;->isPlaying()Z

    move-result v0

    if-nez v0, :cond_6

    if-nez p1, :cond_4

    iget-object p1, p0, Lcom/jirbo/adcolony/e$2;->a:Lcom/jirbo/adcolony/e;

    invoke-virtual {p1}, Lcom/jirbo/adcolony/e;->getCurrentPosition()I

    move-result p1

    if-lez p1, :cond_6

    :cond_4
    iget-object p1, p0, Lcom/jirbo/adcolony/e$2;->a:Lcom/jirbo/adcolony/e;

    iget-object p1, p1, Lcom/jirbo/adcolony/e;->w:Landroid/widget/MediaController;

    if-eqz p1, :cond_6

    iget-object p1, p0, Lcom/jirbo/adcolony/e$2;->a:Lcom/jirbo/adcolony/e;

    iget-object p1, p1, Lcom/jirbo/adcolony/e;->w:Landroid/widget/MediaController;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/MediaController;->show(I)V

    return-void

    :cond_5
    iget-object p1, p0, Lcom/jirbo/adcolony/e$2;->a:Lcom/jirbo/adcolony/e;

    iget p1, p1, Lcom/jirbo/adcolony/e;->p:I

    if-ne p1, v1, :cond_6

    iget-object p1, p0, Lcom/jirbo/adcolony/e$2;->a:Lcom/jirbo/adcolony/e;

    invoke-virtual {p1}, Lcom/jirbo/adcolony/e;->start()V

    :cond_6
    return-void
.end method
