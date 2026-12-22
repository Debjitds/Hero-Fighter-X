.class Lcom/jirbo/adcolony/e;
.super Landroid/view/SurfaceView;

# interfaces
.implements Landroid/widget/MediaController$MediaPlayerControl;


# static fields
.field static final e:I = -0x1

.field static final f:I = 0x0

.field static final g:I = 0x1

.field static final h:I = 0x2

.field static final i:I = 0x3

.field static final j:I = 0x4

.field static final k:I = 0x5

.field static final l:I = 0x6

.field static final m:I = 0x7

.field static final n:I = 0x8


# instance fields
.field A:Landroid/media/MediaPlayer$OnErrorListener;

.field B:I

.field C:Z

.field D:Z

.field E:Z

.field F:Z

.field G:I

.field H:Landroid/media/MediaPlayer$OnVideoSizeChangedListener;

.field I:Landroid/media/MediaPlayer$OnPreparedListener;

.field J:Landroid/view/SurfaceHolder$Callback;

.field private K:Landroid/media/MediaPlayer$OnCompletionListener;

.field private L:Landroid/media/MediaPlayer$OnErrorListener;

.field private M:Landroid/media/MediaPlayer$OnBufferingUpdateListener;

.field a:Ljava/lang/String;

.field b:Landroid/net/Uri;

.field c:Ljava/io/FileDescriptor;

.field d:I

.field o:I

.field p:I

.field q:Landroid/view/SurfaceHolder;

.field r:Landroid/media/MediaPlayer;

.field s:I

.field t:I

.field u:I

.field v:I

.field w:Landroid/widget/MediaController;

.field x:Landroid/media/MediaPlayer$OnCompletionListener;

.field y:Landroid/media/MediaPlayer$OnPreparedListener;

.field z:I


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0, p1}, Landroid/view/SurfaceView;-><init>(Landroid/content/Context;)V

    const-string p1, "ADCCustomVideoView"

    iput-object p1, p0, Lcom/jirbo/adcolony/e;->a:Ljava/lang/String;

    const/4 p1, 0x0

    iput p1, p0, Lcom/jirbo/adcolony/e;->o:I

    iput p1, p0, Lcom/jirbo/adcolony/e;->p:I

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/jirbo/adcolony/e;->q:Landroid/view/SurfaceHolder;

    iput-object p1, p0, Lcom/jirbo/adcolony/e;->r:Landroid/media/MediaPlayer;

    new-instance p1, Lcom/jirbo/adcolony/e$1;

    invoke-direct {p1, p0}, Lcom/jirbo/adcolony/e$1;-><init>(Lcom/jirbo/adcolony/e;)V

    iput-object p1, p0, Lcom/jirbo/adcolony/e;->H:Landroid/media/MediaPlayer$OnVideoSizeChangedListener;

    new-instance p1, Lcom/jirbo/adcolony/e$2;

    invoke-direct {p1, p0}, Lcom/jirbo/adcolony/e$2;-><init>(Lcom/jirbo/adcolony/e;)V

    iput-object p1, p0, Lcom/jirbo/adcolony/e;->I:Landroid/media/MediaPlayer$OnPreparedListener;

    new-instance p1, Lcom/jirbo/adcolony/e$3;

    invoke-direct {p1, p0}, Lcom/jirbo/adcolony/e$3;-><init>(Lcom/jirbo/adcolony/e;)V

    iput-object p1, p0, Lcom/jirbo/adcolony/e;->K:Landroid/media/MediaPlayer$OnCompletionListener;

    new-instance p1, Lcom/jirbo/adcolony/e$4;

    invoke-direct {p1, p0}, Lcom/jirbo/adcolony/e$4;-><init>(Lcom/jirbo/adcolony/e;)V

    iput-object p1, p0, Lcom/jirbo/adcolony/e;->L:Landroid/media/MediaPlayer$OnErrorListener;

    new-instance p1, Lcom/jirbo/adcolony/e$5;

    invoke-direct {p1, p0}, Lcom/jirbo/adcolony/e$5;-><init>(Lcom/jirbo/adcolony/e;)V

    iput-object p1, p0, Lcom/jirbo/adcolony/e;->M:Landroid/media/MediaPlayer$OnBufferingUpdateListener;

    new-instance p1, Lcom/jirbo/adcolony/e$6;

    invoke-direct {p1, p0}, Lcom/jirbo/adcolony/e$6;-><init>(Lcom/jirbo/adcolony/e;)V

    iput-object p1, p0, Lcom/jirbo/adcolony/e;->J:Landroid/view/SurfaceHolder$Callback;

    invoke-direct {p0}, Lcom/jirbo/adcolony/e;->e()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/jirbo/adcolony/e;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    invoke-direct {p0}, Lcom/jirbo/adcolony/e;->e()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Landroid/view/SurfaceView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const-string p1, "ADCCustomVideoView"

    iput-object p1, p0, Lcom/jirbo/adcolony/e;->a:Ljava/lang/String;

    const/4 p1, 0x0

    iput p1, p0, Lcom/jirbo/adcolony/e;->o:I

    iput p1, p0, Lcom/jirbo/adcolony/e;->p:I

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/jirbo/adcolony/e;->q:Landroid/view/SurfaceHolder;

    iput-object p1, p0, Lcom/jirbo/adcolony/e;->r:Landroid/media/MediaPlayer;

    new-instance p1, Lcom/jirbo/adcolony/e$1;

    invoke-direct {p1, p0}, Lcom/jirbo/adcolony/e$1;-><init>(Lcom/jirbo/adcolony/e;)V

    iput-object p1, p0, Lcom/jirbo/adcolony/e;->H:Landroid/media/MediaPlayer$OnVideoSizeChangedListener;

    new-instance p1, Lcom/jirbo/adcolony/e$2;

    invoke-direct {p1, p0}, Lcom/jirbo/adcolony/e$2;-><init>(Lcom/jirbo/adcolony/e;)V

    iput-object p1, p0, Lcom/jirbo/adcolony/e;->I:Landroid/media/MediaPlayer$OnPreparedListener;

    new-instance p1, Lcom/jirbo/adcolony/e$3;

    invoke-direct {p1, p0}, Lcom/jirbo/adcolony/e$3;-><init>(Lcom/jirbo/adcolony/e;)V

    iput-object p1, p0, Lcom/jirbo/adcolony/e;->K:Landroid/media/MediaPlayer$OnCompletionListener;

    new-instance p1, Lcom/jirbo/adcolony/e$4;

    invoke-direct {p1, p0}, Lcom/jirbo/adcolony/e$4;-><init>(Lcom/jirbo/adcolony/e;)V

    iput-object p1, p0, Lcom/jirbo/adcolony/e;->L:Landroid/media/MediaPlayer$OnErrorListener;

    new-instance p1, Lcom/jirbo/adcolony/e$5;

    invoke-direct {p1, p0}, Lcom/jirbo/adcolony/e$5;-><init>(Lcom/jirbo/adcolony/e;)V

    iput-object p1, p0, Lcom/jirbo/adcolony/e;->M:Landroid/media/MediaPlayer$OnBufferingUpdateListener;

    new-instance p1, Lcom/jirbo/adcolony/e$6;

    invoke-direct {p1, p0}, Lcom/jirbo/adcolony/e$6;-><init>(Lcom/jirbo/adcolony/e;)V

    iput-object p1, p0, Lcom/jirbo/adcolony/e;->J:Landroid/view/SurfaceHolder$Callback;

    invoke-direct {p0}, Lcom/jirbo/adcolony/e;->e()V

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Z)V
    .locals 0

    invoke-direct {p0, p1}, Landroid/view/SurfaceView;-><init>(Landroid/content/Context;)V

    const-string p1, "ADCCustomVideoView"

    iput-object p1, p0, Lcom/jirbo/adcolony/e;->a:Ljava/lang/String;

    const/4 p1, 0x0

    iput p1, p0, Lcom/jirbo/adcolony/e;->o:I

    iput p1, p0, Lcom/jirbo/adcolony/e;->p:I

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/jirbo/adcolony/e;->q:Landroid/view/SurfaceHolder;

    iput-object p1, p0, Lcom/jirbo/adcolony/e;->r:Landroid/media/MediaPlayer;

    new-instance p1, Lcom/jirbo/adcolony/e$1;

    invoke-direct {p1, p0}, Lcom/jirbo/adcolony/e$1;-><init>(Lcom/jirbo/adcolony/e;)V

    iput-object p1, p0, Lcom/jirbo/adcolony/e;->H:Landroid/media/MediaPlayer$OnVideoSizeChangedListener;

    new-instance p1, Lcom/jirbo/adcolony/e$2;

    invoke-direct {p1, p0}, Lcom/jirbo/adcolony/e$2;-><init>(Lcom/jirbo/adcolony/e;)V

    iput-object p1, p0, Lcom/jirbo/adcolony/e;->I:Landroid/media/MediaPlayer$OnPreparedListener;

    new-instance p1, Lcom/jirbo/adcolony/e$3;

    invoke-direct {p1, p0}, Lcom/jirbo/adcolony/e$3;-><init>(Lcom/jirbo/adcolony/e;)V

    iput-object p1, p0, Lcom/jirbo/adcolony/e;->K:Landroid/media/MediaPlayer$OnCompletionListener;

    new-instance p1, Lcom/jirbo/adcolony/e$4;

    invoke-direct {p1, p0}, Lcom/jirbo/adcolony/e$4;-><init>(Lcom/jirbo/adcolony/e;)V

    iput-object p1, p0, Lcom/jirbo/adcolony/e;->L:Landroid/media/MediaPlayer$OnErrorListener;

    new-instance p1, Lcom/jirbo/adcolony/e$5;

    invoke-direct {p1, p0}, Lcom/jirbo/adcolony/e$5;-><init>(Lcom/jirbo/adcolony/e;)V

    iput-object p1, p0, Lcom/jirbo/adcolony/e;->M:Landroid/media/MediaPlayer$OnBufferingUpdateListener;

    new-instance p1, Lcom/jirbo/adcolony/e$6;

    invoke-direct {p1, p0}, Lcom/jirbo/adcolony/e$6;-><init>(Lcom/jirbo/adcolony/e;)V

    iput-object p1, p0, Lcom/jirbo/adcolony/e;->J:Landroid/view/SurfaceHolder$Callback;

    iput-boolean p2, p0, Lcom/jirbo/adcolony/e;->F:Z

    invoke-direct {p0}, Lcom/jirbo/adcolony/e;->e()V

    return-void
.end method

.method static synthetic a(Lcom/jirbo/adcolony/e;)V
    .locals 0

    invoke-direct {p0}, Lcom/jirbo/adcolony/e;->f()V

    return-void
.end method

.method static synthetic a(Lcom/jirbo/adcolony/e;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/jirbo/adcolony/e;->a(Z)V

    return-void
.end method

.method private a(Z)V
    .locals 1

    iget-object v0, p0, Lcom/jirbo/adcolony/e;->r:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->reset()V

    iget-object v0, p0, Lcom/jirbo/adcolony/e;->r:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/jirbo/adcolony/e;->r:Landroid/media/MediaPlayer;

    const/4 v0, 0x0

    iput v0, p0, Lcom/jirbo/adcolony/e;->o:I

    if-eqz p1, :cond_0

    iput v0, p0, Lcom/jirbo/adcolony/e;->p:I

    :cond_0
    return-void
.end method

.method private e()V
    .locals 3

    const/4 v0, 0x0

    iput v0, p0, Lcom/jirbo/adcolony/e;->s:I

    iput v0, p0, Lcom/jirbo/adcolony/e;->t:I

    invoke-virtual {p0}, Lcom/jirbo/adcolony/e;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v1

    iget-object v2, p0, Lcom/jirbo/adcolony/e;->J:Landroid/view/SurfaceHolder$Callback;

    invoke-interface {v1, v2}, Landroid/view/SurfaceHolder;->addCallback(Landroid/view/SurfaceHolder$Callback;)V

    invoke-virtual {p0}, Lcom/jirbo/adcolony/e;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v1

    const/4 v2, 0x3

    invoke-interface {v1, v2}, Landroid/view/SurfaceHolder;->setType(I)V

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lcom/jirbo/adcolony/e;->setFocusable(Z)V

    invoke-virtual {p0, v1}, Lcom/jirbo/adcolony/e;->setFocusableInTouchMode(Z)V

    iget-boolean v1, p0, Lcom/jirbo/adcolony/e;->F:Z

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Lcom/jirbo/adcolony/e;->requestFocus()Z

    :cond_0
    iput v0, p0, Lcom/jirbo/adcolony/e;->o:I

    iput v0, p0, Lcom/jirbo/adcolony/e;->p:I

    return-void
.end method

.method private f()V
    .locals 8

    const-string v0, "Unable to open content: "

    const-string v1, "Unable to open content"

    iget-object v2, p0, Lcom/jirbo/adcolony/e;->b:Landroid/net/Uri;

    if-nez v2, :cond_0

    iget-object v2, p0, Lcom/jirbo/adcolony/e;->c:Ljava/io/FileDescriptor;

    if-eqz v2, :cond_5

    :cond_0
    iget-object v2, p0, Lcom/jirbo/adcolony/e;->q:Landroid/view/SurfaceHolder;

    if-nez v2, :cond_1

    goto/16 :goto_3

    :cond_1
    new-instance v2, Landroid/content/Intent;

    const-string v3, "com.android.music.musicservicecommand"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v3, "command"

    const-string v4, "pause"

    invoke-virtual {v2, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/jirbo/adcolony/e;->b()Landroid/app/Activity;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/app/Activity;->sendBroadcast(Landroid/content/Intent;)V

    const/4 v2, 0x0

    invoke-direct {p0, v2}, Lcom/jirbo/adcolony/e;->a(Z)V

    const/4 v3, 0x1

    const/4 v4, -0x1

    :try_start_0
    new-instance v5, Landroid/media/MediaPlayer;

    invoke-direct {v5}, Landroid/media/MediaPlayer;-><init>()V

    iput-object v5, p0, Lcom/jirbo/adcolony/e;->r:Landroid/media/MediaPlayer;

    iget-object v6, p0, Lcom/jirbo/adcolony/e;->I:Landroid/media/MediaPlayer$OnPreparedListener;

    invoke-virtual {v5, v6}, Landroid/media/MediaPlayer;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    iget-object v5, p0, Lcom/jirbo/adcolony/e;->r:Landroid/media/MediaPlayer;

    iget-object v6, p0, Lcom/jirbo/adcolony/e;->H:Landroid/media/MediaPlayer$OnVideoSizeChangedListener;

    invoke-virtual {v5, v6}, Landroid/media/MediaPlayer;->setOnVideoSizeChangedListener(Landroid/media/MediaPlayer$OnVideoSizeChangedListener;)V

    iput v4, p0, Lcom/jirbo/adcolony/e;->d:I

    iget-object v5, p0, Lcom/jirbo/adcolony/e;->r:Landroid/media/MediaPlayer;

    iget-object v6, p0, Lcom/jirbo/adcolony/e;->K:Landroid/media/MediaPlayer$OnCompletionListener;

    invoke-virtual {v5, v6}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    iget-object v5, p0, Lcom/jirbo/adcolony/e;->r:Landroid/media/MediaPlayer;

    iget-object v6, p0, Lcom/jirbo/adcolony/e;->L:Landroid/media/MediaPlayer$OnErrorListener;

    invoke-virtual {v5, v6}, Landroid/media/MediaPlayer;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V

    iget-object v5, p0, Lcom/jirbo/adcolony/e;->r:Landroid/media/MediaPlayer;

    iget-object v6, p0, Lcom/jirbo/adcolony/e;->M:Landroid/media/MediaPlayer$OnBufferingUpdateListener;

    invoke-virtual {v5, v6}, Landroid/media/MediaPlayer;->setOnBufferingUpdateListener(Landroid/media/MediaPlayer$OnBufferingUpdateListener;)V

    iput v2, p0, Lcom/jirbo/adcolony/e;->z:I

    iget-object v5, p0, Lcom/jirbo/adcolony/e;->b:Landroid/net/Uri;

    if-eqz v5, :cond_2

    iget-object v5, p0, Lcom/jirbo/adcolony/e;->r:Landroid/media/MediaPlayer;

    invoke-virtual {p0}, Lcom/jirbo/adcolony/e;->b()Landroid/app/Activity;

    move-result-object v6

    iget-object v7, p0, Lcom/jirbo/adcolony/e;->b:Landroid/net/Uri;

    invoke-virtual {v5, v6, v7}, Landroid/media/MediaPlayer;->setDataSource(Landroid/content/Context;Landroid/net/Uri;)V

    goto :goto_0

    :cond_2
    iget-object v5, p0, Lcom/jirbo/adcolony/e;->r:Landroid/media/MediaPlayer;

    iget-object v6, p0, Lcom/jirbo/adcolony/e;->c:Ljava/io/FileDescriptor;

    invoke-virtual {v5, v6}, Landroid/media/MediaPlayer;->setDataSource(Ljava/io/FileDescriptor;)V

    :goto_0
    iget-object v5, p0, Lcom/jirbo/adcolony/e;->r:Landroid/media/MediaPlayer;

    iget-object v6, p0, Lcom/jirbo/adcolony/e;->q:Landroid/view/SurfaceHolder;

    invoke-virtual {v5, v6}, Landroid/media/MediaPlayer;->setDisplay(Landroid/view/SurfaceHolder;)V

    iget-object v5, p0, Lcom/jirbo/adcolony/e;->r:Landroid/media/MediaPlayer;

    const/4 v6, 0x3

    invoke-virtual {v5, v6}, Landroid/media/MediaPlayer;->setAudioStreamType(I)V

    iget-object v5, p0, Lcom/jirbo/adcolony/e;->r:Landroid/media/MediaPlayer;

    invoke-virtual {v5, v3}, Landroid/media/MediaPlayer;->setScreenOnWhilePlaying(Z)V

    iget-object v5, p0, Lcom/jirbo/adcolony/e;->r:Landroid/media/MediaPlayer;

    invoke-virtual {v5}, Landroid/media/MediaPlayer;->prepare()V

    iput v3, p0, Lcom/jirbo/adcolony/e;->o:I

    invoke-direct {p0}, Lcom/jirbo/adcolony/e;->g()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v5

    iget-object v6, p0, Lcom/jirbo/adcolony/e;->b:Landroid/net/Uri;

    if-eqz v6, :cond_3

    iget-object v1, p0, Lcom/jirbo/adcolony/e;->a:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/jirbo/adcolony/e;->b:Landroid/net/Uri;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_1

    :cond_3
    iget-object v0, p0, Lcom/jirbo/adcolony/e;->a:Ljava/lang/String;

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1
    iput v4, p0, Lcom/jirbo/adcolony/e;->o:I

    iput v4, p0, Lcom/jirbo/adcolony/e;->p:I

    iget-object v0, p0, Lcom/jirbo/adcolony/e;->L:Landroid/media/MediaPlayer$OnErrorListener;

    iget-object v1, p0, Lcom/jirbo/adcolony/e;->r:Landroid/media/MediaPlayer;

    invoke-interface {v0, v1, v3, v2}, Landroid/media/MediaPlayer$OnErrorListener;->onError(Landroid/media/MediaPlayer;II)Z

    invoke-virtual {v5}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    goto :goto_3

    :catch_1
    move-exception v5

    iget-object v6, p0, Lcom/jirbo/adcolony/e;->b:Landroid/net/Uri;

    if-eqz v6, :cond_4

    iget-object v1, p0, Lcom/jirbo/adcolony/e;->a:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/jirbo/adcolony/e;->b:Landroid/net/Uri;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_2

    :cond_4
    iget-object v0, p0, Lcom/jirbo/adcolony/e;->a:Ljava/lang/String;

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_2
    iput v4, p0, Lcom/jirbo/adcolony/e;->o:I

    iput v4, p0, Lcom/jirbo/adcolony/e;->p:I

    iget-object v0, p0, Lcom/jirbo/adcolony/e;->L:Landroid/media/MediaPlayer$OnErrorListener;

    iget-object v1, p0, Lcom/jirbo/adcolony/e;->r:Landroid/media/MediaPlayer;

    invoke-interface {v0, v1, v3, v2}, Landroid/media/MediaPlayer$OnErrorListener;->onError(Landroid/media/MediaPlayer;II)Z

    invoke-virtual {v5}, Ljava/io/IOException;->printStackTrace()V

    :cond_5
    :goto_3
    return-void
.end method

.method private g()V
    .locals 2

    iget-object v0, p0, Lcom/jirbo/adcolony/e;->r:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/jirbo/adcolony/e;->w:Landroid/widget/MediaController;

    if-eqz v0, :cond_1

    invoke-virtual {v0, p0}, Landroid/widget/MediaController;->setMediaPlayer(Landroid/widget/MediaController$MediaPlayerControl;)V

    invoke-virtual {p0}, Lcom/jirbo/adcolony/e;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/View;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/jirbo/adcolony/e;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    goto :goto_0

    :cond_0
    move-object v0, p0

    :goto_0
    iget-object v1, p0, Lcom/jirbo/adcolony/e;->w:Landroid/widget/MediaController;

    invoke-virtual {v1, v0}, Landroid/widget/MediaController;->setAnchorView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/jirbo/adcolony/e;->w:Landroid/widget/MediaController;

    invoke-direct {p0}, Lcom/jirbo/adcolony/e;->i()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/MediaController;->setEnabled(Z)V

    :cond_1
    return-void
.end method

.method private h()V
    .locals 1

    iget-object v0, p0, Lcom/jirbo/adcolony/e;->w:Landroid/widget/MediaController;

    invoke-virtual {v0}, Landroid/widget/MediaController;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/jirbo/adcolony/e;->w:Landroid/widget/MediaController;

    invoke-virtual {v0}, Landroid/widget/MediaController;->hide()V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/jirbo/adcolony/e;->w:Landroid/widget/MediaController;

    invoke-virtual {v0}, Landroid/widget/MediaController;->show()V

    return-void
.end method

.method private i()Z
    .locals 2

    iget-object v0, p0, Lcom/jirbo/adcolony/e;->r:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/jirbo/adcolony/e;->o:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x0

    return v0
.end method


# virtual methods
.method public a(II)I
    .locals 2

    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v0

    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    const/high16 v1, -0x80000000

    if-eq v0, v1, :cond_1

    const/high16 v1, 0x40000000    # 2.0f

    if-eq v0, v1, :cond_0

    return p1

    :cond_0
    return p2

    :cond_1
    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    return p1
.end method

.method public a()V
    .locals 1

    iget-object v0, p0, Lcom/jirbo/adcolony/e;->r:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->stop()V

    iget-object v0, p0, Lcom/jirbo/adcolony/e;->r:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/jirbo/adcolony/e;->r:Landroid/media/MediaPlayer;

    const/4 v0, 0x0

    iput v0, p0, Lcom/jirbo/adcolony/e;->o:I

    iput v0, p0, Lcom/jirbo/adcolony/e;->p:I

    :cond_0
    return-void
.end method

.method public a(Landroid/media/MediaPlayer$OnCompletionListener;)V
    .locals 0

    iput-object p1, p0, Lcom/jirbo/adcolony/e;->x:Landroid/media/MediaPlayer$OnCompletionListener;

    return-void
.end method

.method public a(Landroid/media/MediaPlayer$OnErrorListener;)V
    .locals 0

    iput-object p1, p0, Lcom/jirbo/adcolony/e;->A:Landroid/media/MediaPlayer$OnErrorListener;

    return-void
.end method

.method public a(Landroid/media/MediaPlayer$OnPreparedListener;)V
    .locals 0

    iput-object p1, p0, Lcom/jirbo/adcolony/e;->y:Landroid/media/MediaPlayer$OnPreparedListener;

    return-void
.end method

.method public a(Landroid/net/Uri;)V
    .locals 0

    iput-object p1, p0, Lcom/jirbo/adcolony/e;->b:Landroid/net/Uri;

    const/4 p1, 0x0

    iput p1, p0, Lcom/jirbo/adcolony/e;->B:I

    invoke-direct {p0}, Lcom/jirbo/adcolony/e;->f()V

    invoke-virtual {p0}, Lcom/jirbo/adcolony/e;->requestLayout()V

    invoke-virtual {p0}, Lcom/jirbo/adcolony/e;->invalidate()V

    return-void
.end method

.method public a(Landroid/widget/MediaController;)V
    .locals 1

    iget-object v0, p0, Lcom/jirbo/adcolony/e;->w:Landroid/widget/MediaController;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/widget/MediaController;->hide()V

    :cond_0
    iput-object p1, p0, Lcom/jirbo/adcolony/e;->w:Landroid/widget/MediaController;

    invoke-direct {p0}, Lcom/jirbo/adcolony/e;->g()V

    return-void
.end method

.method public a(Ljava/io/FileDescriptor;)V
    .locals 0

    iput-object p1, p0, Lcom/jirbo/adcolony/e;->c:Ljava/io/FileDescriptor;

    const/4 p1, 0x0

    iput p1, p0, Lcom/jirbo/adcolony/e;->B:I

    invoke-direct {p0}, Lcom/jirbo/adcolony/e;->f()V

    invoke-virtual {p0}, Lcom/jirbo/adcolony/e;->requestLayout()V

    invoke-virtual {p0}, Lcom/jirbo/adcolony/e;->invalidate()V

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .locals 0

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/jirbo/adcolony/e;->a(Landroid/net/Uri;)V

    return-void
.end method

.method b()Landroid/app/Activity;
    .locals 1

    invoke-static {}, Lcom/jirbo/adcolony/AdColony;->activity()Landroid/app/Activity;

    move-result-object v0

    return-object v0
.end method

.method public c()V
    .locals 1

    invoke-direct {p0}, Lcom/jirbo/adcolony/e;->i()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/jirbo/adcolony/e;->r:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->stop()V

    iget v0, p0, Lcom/jirbo/adcolony/e;->o:I

    iput v0, p0, Lcom/jirbo/adcolony/e;->G:I

    const/4 v0, 0x6

    iput v0, p0, Lcom/jirbo/adcolony/e;->o:I

    iput v0, p0, Lcom/jirbo/adcolony/e;->p:I

    :cond_0
    return-void
.end method

.method public canPause()Z
    .locals 1

    iget-boolean v0, p0, Lcom/jirbo/adcolony/e;->C:Z

    return v0
.end method

.method public canSeekBackward()Z
    .locals 1

    iget-boolean v0, p0, Lcom/jirbo/adcolony/e;->D:Z

    return v0
.end method

.method public canSeekForward()Z
    .locals 1

    iget-boolean v0, p0, Lcom/jirbo/adcolony/e;->E:Z

    return v0
.end method

.method public d()V
    .locals 3

    iget-object v0, p0, Lcom/jirbo/adcolony/e;->q:Landroid/view/SurfaceHolder;

    const/4 v1, 0x6

    if-nez v0, :cond_0

    iget v0, p0, Lcom/jirbo/adcolony/e;->o:I

    if-ne v0, v1, :cond_0

    const/4 v0, 0x7

    :goto_0
    iput v0, p0, Lcom/jirbo/adcolony/e;->p:I

    return-void

    :cond_0
    iget-object v0, p0, Lcom/jirbo/adcolony/e;->r:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_1

    iget v2, p0, Lcom/jirbo/adcolony/e;->o:I

    if-ne v2, v1, :cond_1

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V

    iget v0, p0, Lcom/jirbo/adcolony/e;->G:I

    iput v0, p0, Lcom/jirbo/adcolony/e;->o:I

    goto :goto_0

    :cond_1
    iget v0, p0, Lcom/jirbo/adcolony/e;->o:I

    const/16 v1, 0x8

    if-ne v0, v1, :cond_2

    invoke-direct {p0}, Lcom/jirbo/adcolony/e;->f()V

    :cond_2
    return-void
.end method

.method public getAudioSessionId()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getBufferPercentage()I
    .locals 1

    iget-object v0, p0, Lcom/jirbo/adcolony/e;->r:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/jirbo/adcolony/e;->z:I

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public getCurrentPosition()I
    .locals 1

    invoke-direct {p0}, Lcom/jirbo/adcolony/e;->i()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/jirbo/adcolony/e;->r:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public getDuration()I
    .locals 1

    invoke-direct {p0}, Lcom/jirbo/adcolony/e;->i()Z

    move-result v0

    if-eqz v0, :cond_1

    iget v0, p0, Lcom/jirbo/adcolony/e;->d:I

    if-lez v0, :cond_0

    return v0

    :cond_0
    iget-object v0, p0, Lcom/jirbo/adcolony/e;->r:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getDuration()I

    move-result v0

    :goto_0
    iput v0, p0, Lcom/jirbo/adcolony/e;->d:I

    return v0

    :cond_1
    const/4 v0, -0x1

    goto :goto_0
.end method

.method public isPlaying()Z
    .locals 1

    invoke-direct {p0}, Lcom/jirbo/adcolony/e;->i()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/jirbo/adcolony/e;->r:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 3

    const/4 v0, 0x4

    const/4 v1, 0x1

    if-eq p1, v0, :cond_0

    const/16 v0, 0x18

    if-eq p1, v0, :cond_0

    const/16 v0, 0x19

    if-eq p1, v0, :cond_0

    const/16 v0, 0x52

    if-eq p1, v0, :cond_0

    const/4 v0, 0x5

    if-eq p1, v0, :cond_0

    const/4 v0, 0x6

    if-eq p1, v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-direct {p0}, Lcom/jirbo/adcolony/e;->i()Z

    move-result v2

    if-eqz v2, :cond_5

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/jirbo/adcolony/e;->w:Landroid/widget/MediaController;

    if-eqz v0, :cond_5

    const/16 v0, 0x4f

    if-eq p1, v0, :cond_3

    const/16 v0, 0x55

    if-ne p1, v0, :cond_1

    goto :goto_1

    :cond_1
    const/16 v0, 0x56

    if-ne p1, v0, :cond_2

    iget-object v0, p0, Lcom/jirbo/adcolony/e;->r:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lcom/jirbo/adcolony/e;->pause()V

    iget-object v0, p0, Lcom/jirbo/adcolony/e;->w:Landroid/widget/MediaController;

    invoke-virtual {v0}, Landroid/widget/MediaController;->show()V

    goto :goto_3

    :cond_2
    invoke-direct {p0}, Lcom/jirbo/adcolony/e;->h()V

    goto :goto_3

    :cond_3
    :goto_1
    iget-object p1, p0, Lcom/jirbo/adcolony/e;->r:Landroid/media/MediaPlayer;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result p1

    if-eqz p1, :cond_4

    invoke-virtual {p0}, Lcom/jirbo/adcolony/e;->pause()V

    iget-object p1, p0, Lcom/jirbo/adcolony/e;->w:Landroid/widget/MediaController;

    invoke-virtual {p1}, Landroid/widget/MediaController;->show()V

    goto :goto_2

    :cond_4
    invoke-virtual {p0}, Lcom/jirbo/adcolony/e;->start()V

    iget-object p1, p0, Lcom/jirbo/adcolony/e;->w:Landroid/widget/MediaController;

    invoke-virtual {p1}, Landroid/widget/MediaController;->hide()V

    :goto_2
    return v1

    :cond_5
    :goto_3
    invoke-super {p0, p1, p2}, Landroid/view/SurfaceView;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method protected onMeasure(II)V
    .locals 4

    iget v0, p0, Lcom/jirbo/adcolony/e;->s:I

    invoke-static {v0, p1}, Lcom/jirbo/adcolony/e;->getDefaultSize(II)I

    move-result p1

    iget v0, p0, Lcom/jirbo/adcolony/e;->t:I

    invoke-static {v0, p2}, Lcom/jirbo/adcolony/e;->getDefaultSize(II)I

    move-result p2

    iget v0, p0, Lcom/jirbo/adcolony/e;->s:I

    if-lez v0, :cond_1

    iget v1, p0, Lcom/jirbo/adcolony/e;->t:I

    if-lez v1, :cond_1

    mul-int v2, v0, p2

    mul-int v3, v1, p1

    if-le v2, v3, :cond_0

    mul-int v1, v1, p1

    div-int p2, v1, v0

    goto :goto_0

    :cond_0
    mul-int v2, v0, p2

    mul-int v3, v1, p1

    if-ge v2, v3, :cond_1

    mul-int v0, v0, p2

    div-int p1, v0, v1

    :cond_1
    :goto_0
    invoke-virtual {p0, p1, p2}, Lcom/jirbo/adcolony/e;->setMeasuredDimension(II)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 0

    invoke-direct {p0}, Lcom/jirbo/adcolony/e;->i()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/jirbo/adcolony/e;->w:Landroid/widget/MediaController;

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/jirbo/adcolony/e;->h()V

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public onTrackballEvent(Landroid/view/MotionEvent;)Z
    .locals 0

    invoke-direct {p0}, Lcom/jirbo/adcolony/e;->i()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/jirbo/adcolony/e;->w:Landroid/widget/MediaController;

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/jirbo/adcolony/e;->h()V

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public pause()V
    .locals 2

    invoke-direct {p0}, Lcom/jirbo/adcolony/e;->i()Z

    move-result v0

    const/4 v1, 0x4

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/jirbo/adcolony/e;->r:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/jirbo/adcolony/e;->r:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->pause()V

    iput v1, p0, Lcom/jirbo/adcolony/e;->o:I

    :cond_0
    iput v1, p0, Lcom/jirbo/adcolony/e;->p:I

    return-void
.end method

.method public seekTo(I)V
    .locals 1

    invoke-direct {p0}, Lcom/jirbo/adcolony/e;->i()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/jirbo/adcolony/e;->r:Landroid/media/MediaPlayer;

    invoke-virtual {v0, p1}, Landroid/media/MediaPlayer;->seekTo(I)V

    const/4 p1, 0x0

    iput p1, p0, Lcom/jirbo/adcolony/e;->B:I

    return-void

    :cond_0
    iput p1, p0, Lcom/jirbo/adcolony/e;->B:I

    return-void
.end method

.method public start()V
    .locals 2

    invoke-direct {p0}, Lcom/jirbo/adcolony/e;->i()Z

    move-result v0

    const/4 v1, 0x3

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/jirbo/adcolony/e;->r:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V

    iput v1, p0, Lcom/jirbo/adcolony/e;->o:I

    :cond_0
    iput v1, p0, Lcom/jirbo/adcolony/e;->p:I

    return-void
.end method
