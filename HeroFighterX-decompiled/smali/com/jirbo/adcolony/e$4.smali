.class Lcom/jirbo/adcolony/e$4;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/media/MediaPlayer$OnErrorListener;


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

    iput-object p1, p0, Lcom/jirbo/adcolony/e$4;->a:Lcom/jirbo/adcolony/e;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Landroid/media/MediaPlayer;II)Z
    .locals 2

    iget-object p1, p0, Lcom/jirbo/adcolony/e$4;->a:Lcom/jirbo/adcolony/e;

    iget-object p1, p1, Lcom/jirbo/adcolony/e;->a:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Error: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p1, p0, Lcom/jirbo/adcolony/e$4;->a:Lcom/jirbo/adcolony/e;

    const/4 v0, -0x1

    iput v0, p1, Lcom/jirbo/adcolony/e;->o:I

    iget-object p1, p0, Lcom/jirbo/adcolony/e$4;->a:Lcom/jirbo/adcolony/e;

    iput v0, p1, Lcom/jirbo/adcolony/e;->p:I

    iget-object p1, p0, Lcom/jirbo/adcolony/e$4;->a:Lcom/jirbo/adcolony/e;

    iget-object p1, p1, Lcom/jirbo/adcolony/e;->w:Landroid/widget/MediaController;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/jirbo/adcolony/e$4;->a:Lcom/jirbo/adcolony/e;

    iget-object p1, p1, Lcom/jirbo/adcolony/e;->w:Landroid/widget/MediaController;

    invoke-virtual {p1}, Landroid/widget/MediaController;->hide()V

    :cond_0
    iget-object p1, p0, Lcom/jirbo/adcolony/e$4;->a:Lcom/jirbo/adcolony/e;

    iget-object p1, p1, Lcom/jirbo/adcolony/e;->A:Landroid/media/MediaPlayer$OnErrorListener;

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/jirbo/adcolony/e$4;->a:Lcom/jirbo/adcolony/e;

    iget-object p1, p1, Lcom/jirbo/adcolony/e;->A:Landroid/media/MediaPlayer$OnErrorListener;

    iget-object v0, p0, Lcom/jirbo/adcolony/e$4;->a:Lcom/jirbo/adcolony/e;

    iget-object v0, v0, Lcom/jirbo/adcolony/e;->r:Landroid/media/MediaPlayer;

    invoke-interface {p1, v0, p2, p3}, Landroid/media/MediaPlayer$OnErrorListener;->onError(Landroid/media/MediaPlayer;II)Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_1

    :cond_1
    iget-object p1, p0, Lcom/jirbo/adcolony/e$4;->a:Lcom/jirbo/adcolony/e;

    invoke-virtual {p1}, Lcom/jirbo/adcolony/e;->getWindowToken()Landroid/os/IBinder;

    move-result-object p1

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/jirbo/adcolony/e$4;->a:Lcom/jirbo/adcolony/e;

    invoke-virtual {p1}, Lcom/jirbo/adcolony/e;->b()Landroid/app/Activity;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    const/16 p1, 0xc8

    if-ne p2, p1, :cond_2

    const-string p1, "Invalid progressive playback"

    goto :goto_0

    :cond_2
    const-string p1, "Unknown error"

    :goto_0
    new-instance p2, Landroid/app/AlertDialog$Builder;

    iget-object p3, p0, Lcom/jirbo/adcolony/e$4;->a:Lcom/jirbo/adcolony/e;

    invoke-virtual {p3}, Lcom/jirbo/adcolony/e;->b()Landroid/app/Activity;

    move-result-object p3

    invoke-direct {p2, p3}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string p3, "ERROR"

    invoke-virtual {p2, p3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance p2, Lcom/jirbo/adcolony/e$4$1;

    invoke-direct {p2, p0}, Lcom/jirbo/adcolony/e$4$1;-><init>(Lcom/jirbo/adcolony/e$4;)V

    const-string p3, "OKAY"

    invoke-virtual {p1, p3, p2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    :cond_3
    :goto_1
    const/4 p1, 0x1

    return p1
.end method
