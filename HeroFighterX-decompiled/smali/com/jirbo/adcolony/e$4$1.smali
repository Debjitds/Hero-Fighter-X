.class Lcom/jirbo/adcolony/e$4$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jirbo/adcolony/e$4;->onError(Landroid/media/MediaPlayer;II)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/jirbo/adcolony/e$4;


# direct methods
.method constructor <init>(Lcom/jirbo/adcolony/e$4;)V
    .locals 0

    iput-object p1, p0, Lcom/jirbo/adcolony/e$4$1;->a:Lcom/jirbo/adcolony/e$4;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    iget-object p1, p0, Lcom/jirbo/adcolony/e$4$1;->a:Lcom/jirbo/adcolony/e$4;

    iget-object p1, p1, Lcom/jirbo/adcolony/e$4;->a:Lcom/jirbo/adcolony/e;

    iget-object p1, p1, Lcom/jirbo/adcolony/e;->x:Landroid/media/MediaPlayer$OnCompletionListener;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/jirbo/adcolony/e$4$1;->a:Lcom/jirbo/adcolony/e$4;

    iget-object p1, p1, Lcom/jirbo/adcolony/e$4;->a:Lcom/jirbo/adcolony/e;

    iget-object p1, p1, Lcom/jirbo/adcolony/e;->x:Landroid/media/MediaPlayer$OnCompletionListener;

    iget-object p2, p0, Lcom/jirbo/adcolony/e$4$1;->a:Lcom/jirbo/adcolony/e$4;

    iget-object p2, p2, Lcom/jirbo/adcolony/e$4;->a:Lcom/jirbo/adcolony/e;

    iget-object p2, p2, Lcom/jirbo/adcolony/e;->r:Landroid/media/MediaPlayer;

    invoke-interface {p1, p2}, Landroid/media/MediaPlayer$OnCompletionListener;->onCompletion(Landroid/media/MediaPlayer;)V

    :cond_0
    return-void
.end method
