.class public Lcom/chartboost/sdk/impl/be;
.super Landroid/view/SurfaceView;

# interfaces
.implements Lcom/chartboost/sdk/impl/bg$a;


# instance fields
.field a:Landroid/media/MediaPlayer$OnVideoSizeChangedListener;

.field b:Landroid/media/MediaPlayer$OnPreparedListener;

.field c:Landroid/view/SurfaceHolder$Callback;

.field private d:Ljava/lang/String;

.field private e:Landroid/net/Uri;

.field private f:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private g:I

.field private h:I

.field private i:I

.field private j:Landroid/view/SurfaceHolder;

.field private k:Landroid/media/MediaPlayer;

.field private l:I

.field private m:I

.field private n:I

.field private o:I

.field private p:Landroid/media/MediaPlayer$OnCompletionListener;

.field private q:Landroid/media/MediaPlayer$OnPreparedListener;

.field private r:I

.field private s:Landroid/media/MediaPlayer$OnErrorListener;

.field private t:I

.field private u:Landroid/media/MediaPlayer$OnCompletionListener;

.field private v:Landroid/media/MediaPlayer$OnErrorListener;

.field private w:Landroid/media/MediaPlayer$OnBufferingUpdateListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0, p1}, Landroid/view/SurfaceView;-><init>(Landroid/content/Context;)V

    const-string p1, "VideoSurfaceView"

    iput-object p1, p0, Lcom/chartboost/sdk/impl/be;->d:Ljava/lang/String;

    const/4 p1, 0x0

    iput p1, p0, Lcom/chartboost/sdk/impl/be;->h:I

    iput p1, p0, Lcom/chartboost/sdk/impl/be;->i:I

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/chartboost/sdk/impl/be;->j:Landroid/view/SurfaceHolder;

    iput-object p1, p0, Lcom/chartboost/sdk/impl/be;->k:Landroid/media/MediaPlayer;

    new-instance p1, Lcom/chartboost/sdk/impl/be$1;

    invoke-direct {p1, p0}, Lcom/chartboost/sdk/impl/be$1;-><init>(Lcom/chartboost/sdk/impl/be;)V

    iput-object p1, p0, Lcom/chartboost/sdk/impl/be;->a:Landroid/media/MediaPlayer$OnVideoSizeChangedListener;

    new-instance p1, Lcom/chartboost/sdk/impl/be$2;

    invoke-direct {p1, p0}, Lcom/chartboost/sdk/impl/be$2;-><init>(Lcom/chartboost/sdk/impl/be;)V

    iput-object p1, p0, Lcom/chartboost/sdk/impl/be;->b:Landroid/media/MediaPlayer$OnPreparedListener;

    new-instance p1, Lcom/chartboost/sdk/impl/be$3;

    invoke-direct {p1, p0}, Lcom/chartboost/sdk/impl/be$3;-><init>(Lcom/chartboost/sdk/impl/be;)V

    iput-object p1, p0, Lcom/chartboost/sdk/impl/be;->u:Landroid/media/MediaPlayer$OnCompletionListener;

    new-instance p1, Lcom/chartboost/sdk/impl/be$4;

    invoke-direct {p1, p0}, Lcom/chartboost/sdk/impl/be$4;-><init>(Lcom/chartboost/sdk/impl/be;)V

    iput-object p1, p0, Lcom/chartboost/sdk/impl/be;->v:Landroid/media/MediaPlayer$OnErrorListener;

    new-instance p1, Lcom/chartboost/sdk/impl/be$5;

    invoke-direct {p1, p0}, Lcom/chartboost/sdk/impl/be$5;-><init>(Lcom/chartboost/sdk/impl/be;)V

    iput-object p1, p0, Lcom/chartboost/sdk/impl/be;->w:Landroid/media/MediaPlayer$OnBufferingUpdateListener;

    new-instance p1, Lcom/chartboost/sdk/impl/be$6;

    invoke-direct {p1, p0}, Lcom/chartboost/sdk/impl/be$6;-><init>(Lcom/chartboost/sdk/impl/be;)V

    iput-object p1, p0, Lcom/chartboost/sdk/impl/be;->c:Landroid/view/SurfaceHolder$Callback;

    invoke-direct {p0}, Lcom/chartboost/sdk/impl/be;->f()V

    return-void
.end method

.method static synthetic a(Lcom/chartboost/sdk/impl/be;)I
    .locals 0

    iget p0, p0, Lcom/chartboost/sdk/impl/be;->l:I

    return p0
.end method

.method static synthetic a(Lcom/chartboost/sdk/impl/be;I)I
    .locals 0

    iput p1, p0, Lcom/chartboost/sdk/impl/be;->l:I

    return p1
.end method

.method static synthetic a(Lcom/chartboost/sdk/impl/be;Landroid/view/SurfaceHolder;)Landroid/view/SurfaceHolder;
    .locals 0

    iput-object p1, p0, Lcom/chartboost/sdk/impl/be;->j:Landroid/view/SurfaceHolder;

    return-object p1
.end method

.method static synthetic a(Lcom/chartboost/sdk/impl/be;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/chartboost/sdk/impl/be;->a(Z)V

    return-void
.end method

.method private a(Z)V
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/be;->k:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->reset()V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/be;->k:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/be;->k:Landroid/media/MediaPlayer;

    const/4 v0, 0x0

    iput v0, p0, Lcom/chartboost/sdk/impl/be;->h:I

    if-eqz p1, :cond_0

    iput v0, p0, Lcom/chartboost/sdk/impl/be;->i:I

    :cond_0
    return-void
.end method

.method static synthetic b(Lcom/chartboost/sdk/impl/be;)I
    .locals 0

    iget p0, p0, Lcom/chartboost/sdk/impl/be;->m:I

    return p0
.end method

.method static synthetic b(Lcom/chartboost/sdk/impl/be;I)I
    .locals 0

    iput p1, p0, Lcom/chartboost/sdk/impl/be;->m:I

    return p1
.end method

.method static synthetic c(Lcom/chartboost/sdk/impl/be;I)I
    .locals 0

    iput p1, p0, Lcom/chartboost/sdk/impl/be;->h:I

    return p1
.end method

.method static synthetic c(Lcom/chartboost/sdk/impl/be;)Landroid/media/MediaPlayer$OnPreparedListener;
    .locals 0

    iget-object p0, p0, Lcom/chartboost/sdk/impl/be;->q:Landroid/media/MediaPlayer$OnPreparedListener;

    return-object p0
.end method

.method static synthetic d(Lcom/chartboost/sdk/impl/be;I)I
    .locals 0

    iput p1, p0, Lcom/chartboost/sdk/impl/be;->i:I

    return p1
.end method

.method static synthetic d(Lcom/chartboost/sdk/impl/be;)Landroid/media/MediaPlayer;
    .locals 0

    iget-object p0, p0, Lcom/chartboost/sdk/impl/be;->k:Landroid/media/MediaPlayer;

    return-object p0
.end method

.method static synthetic e(Lcom/chartboost/sdk/impl/be;)I
    .locals 0

    iget p0, p0, Lcom/chartboost/sdk/impl/be;->t:I

    return p0
.end method

.method static synthetic e(Lcom/chartboost/sdk/impl/be;I)I
    .locals 0

    iput p1, p0, Lcom/chartboost/sdk/impl/be;->r:I

    return p1
.end method

.method static synthetic f(Lcom/chartboost/sdk/impl/be;)I
    .locals 0

    iget p0, p0, Lcom/chartboost/sdk/impl/be;->n:I

    return p0
.end method

.method static synthetic f(Lcom/chartboost/sdk/impl/be;I)I
    .locals 0

    iput p1, p0, Lcom/chartboost/sdk/impl/be;->n:I

    return p1
.end method

.method private f()V
    .locals 3

    const/4 v0, 0x0

    iput v0, p0, Lcom/chartboost/sdk/impl/be;->l:I

    iput v0, p0, Lcom/chartboost/sdk/impl/be;->m:I

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/be;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v1

    iget-object v2, p0, Lcom/chartboost/sdk/impl/be;->c:Landroid/view/SurfaceHolder$Callback;

    invoke-interface {v1, v2}, Landroid/view/SurfaceHolder;->addCallback(Landroid/view/SurfaceHolder$Callback;)V

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/be;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v1

    const/4 v2, 0x3

    invoke-interface {v1, v2}, Landroid/view/SurfaceHolder;->setType(I)V

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lcom/chartboost/sdk/impl/be;->setFocusable(Z)V

    invoke-virtual {p0, v1}, Lcom/chartboost/sdk/impl/be;->setFocusableInTouchMode(Z)V

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/be;->requestFocus()Z

    iput v0, p0, Lcom/chartboost/sdk/impl/be;->h:I

    iput v0, p0, Lcom/chartboost/sdk/impl/be;->i:I

    return-void
.end method

.method static synthetic g(Lcom/chartboost/sdk/impl/be;)I
    .locals 0

    iget p0, p0, Lcom/chartboost/sdk/impl/be;->o:I

    return p0
.end method

.method static synthetic g(Lcom/chartboost/sdk/impl/be;I)I
    .locals 0

    iput p1, p0, Lcom/chartboost/sdk/impl/be;->o:I

    return p1
.end method

.method private g()V
    .locals 7

    const-string v0, "Unable to open content: "

    iget-object v1, p0, Lcom/chartboost/sdk/impl/be;->e:Landroid/net/Uri;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/chartboost/sdk/impl/be;->j:Landroid/view/SurfaceHolder;

    if-nez v1, :cond_0

    goto/16 :goto_1

    :cond_0
    new-instance v1, Landroid/content/Intent;

    const-string v2, "com.android.music.musicservicecommand"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v2, "command"

    const-string v3, "pause"

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/be;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    const/4 v1, 0x0

    invoke-direct {p0, v1}, Lcom/chartboost/sdk/impl/be;->a(Z)V

    const/4 v2, 0x1

    const/4 v3, -0x1

    :try_start_0
    new-instance v4, Landroid/media/MediaPlayer;

    invoke-direct {v4}, Landroid/media/MediaPlayer;-><init>()V

    iput-object v4, p0, Lcom/chartboost/sdk/impl/be;->k:Landroid/media/MediaPlayer;

    iget-object v5, p0, Lcom/chartboost/sdk/impl/be;->b:Landroid/media/MediaPlayer$OnPreparedListener;

    invoke-virtual {v4, v5}, Landroid/media/MediaPlayer;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    iget-object v4, p0, Lcom/chartboost/sdk/impl/be;->k:Landroid/media/MediaPlayer;

    iget-object v5, p0, Lcom/chartboost/sdk/impl/be;->a:Landroid/media/MediaPlayer$OnVideoSizeChangedListener;

    invoke-virtual {v4, v5}, Landroid/media/MediaPlayer;->setOnVideoSizeChangedListener(Landroid/media/MediaPlayer$OnVideoSizeChangedListener;)V

    iput v3, p0, Lcom/chartboost/sdk/impl/be;->g:I

    iget-object v4, p0, Lcom/chartboost/sdk/impl/be;->k:Landroid/media/MediaPlayer;

    iget-object v5, p0, Lcom/chartboost/sdk/impl/be;->u:Landroid/media/MediaPlayer$OnCompletionListener;

    invoke-virtual {v4, v5}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    iget-object v4, p0, Lcom/chartboost/sdk/impl/be;->k:Landroid/media/MediaPlayer;

    iget-object v5, p0, Lcom/chartboost/sdk/impl/be;->v:Landroid/media/MediaPlayer$OnErrorListener;

    invoke-virtual {v4, v5}, Landroid/media/MediaPlayer;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V

    iget-object v4, p0, Lcom/chartboost/sdk/impl/be;->k:Landroid/media/MediaPlayer;

    iget-object v5, p0, Lcom/chartboost/sdk/impl/be;->w:Landroid/media/MediaPlayer$OnBufferingUpdateListener;

    invoke-virtual {v4, v5}, Landroid/media/MediaPlayer;->setOnBufferingUpdateListener(Landroid/media/MediaPlayer$OnBufferingUpdateListener;)V

    iput v1, p0, Lcom/chartboost/sdk/impl/be;->r:I

    iget-object v4, p0, Lcom/chartboost/sdk/impl/be;->k:Landroid/media/MediaPlayer;

    iget-object v5, p0, Lcom/chartboost/sdk/impl/be;->j:Landroid/view/SurfaceHolder;

    invoke-virtual {v4, v5}, Landroid/media/MediaPlayer;->setDisplay(Landroid/view/SurfaceHolder;)V

    iget-object v4, p0, Lcom/chartboost/sdk/impl/be;->k:Landroid/media/MediaPlayer;

    const/4 v5, 0x3

    invoke-virtual {v4, v5}, Landroid/media/MediaPlayer;->setAudioStreamType(I)V

    iget-object v4, p0, Lcom/chartboost/sdk/impl/be;->k:Landroid/media/MediaPlayer;

    invoke-virtual {v4, v2}, Landroid/media/MediaPlayer;->setScreenOnWhilePlaying(Z)V

    new-instance v4, Ljava/io/File;

    iget-object v5, p0, Lcom/chartboost/sdk/impl/be;->e:Landroid/net/Uri;

    invoke-virtual {v5}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v5, Ljava/io/FileInputStream;

    invoke-direct {v5, v4}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    iget-object v4, p0, Lcom/chartboost/sdk/impl/be;->k:Landroid/media/MediaPlayer;

    invoke-virtual {v5}, Ljava/io/FileInputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/media/MediaPlayer;->setDataSource(Ljava/io/FileDescriptor;)V

    invoke-virtual {v5}, Ljava/io/FileInputStream;->close()V

    iget-object v4, p0, Lcom/chartboost/sdk/impl/be;->k:Landroid/media/MediaPlayer;

    invoke-virtual {v4}, Landroid/media/MediaPlayer;->prepareAsync()V

    iput v2, p0, Lcom/chartboost/sdk/impl/be;->h:I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v4

    iget-object v5, p0, Lcom/chartboost/sdk/impl/be;->d:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    goto :goto_0

    :catch_1
    move-exception v4

    iget-object v5, p0, Lcom/chartboost/sdk/impl/be;->d:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    :goto_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/be;->e:Landroid/net/Uri;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0, v4}, Lcom/chartboost/sdk/Libraries/CBLogging;->d(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Throwable;)V

    iput v3, p0, Lcom/chartboost/sdk/impl/be;->h:I

    iput v3, p0, Lcom/chartboost/sdk/impl/be;->i:I

    iget-object v0, p0, Lcom/chartboost/sdk/impl/be;->v:Landroid/media/MediaPlayer$OnErrorListener;

    iget-object v3, p0, Lcom/chartboost/sdk/impl/be;->k:Landroid/media/MediaPlayer;

    invoke-interface {v0, v3, v2, v1}, Landroid/media/MediaPlayer$OnErrorListener;->onError(Landroid/media/MediaPlayer;II)Z

    :cond_1
    :goto_1
    return-void
.end method

.method static synthetic h(Lcom/chartboost/sdk/impl/be;)I
    .locals 0

    iget p0, p0, Lcom/chartboost/sdk/impl/be;->i:I

    return p0
.end method

.method private h()Z
    .locals 2

    iget-object v0, p0, Lcom/chartboost/sdk/impl/be;->k:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/chartboost/sdk/impl/be;->h:I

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

.method static synthetic i(Lcom/chartboost/sdk/impl/be;)I
    .locals 0

    iget p0, p0, Lcom/chartboost/sdk/impl/be;->h:I

    return p0
.end method

.method static synthetic j(Lcom/chartboost/sdk/impl/be;)Landroid/media/MediaPlayer$OnCompletionListener;
    .locals 0

    iget-object p0, p0, Lcom/chartboost/sdk/impl/be;->p:Landroid/media/MediaPlayer$OnCompletionListener;

    return-object p0
.end method

.method static synthetic k(Lcom/chartboost/sdk/impl/be;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/chartboost/sdk/impl/be;->d:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic l(Lcom/chartboost/sdk/impl/be;)Landroid/media/MediaPlayer$OnErrorListener;
    .locals 0

    iget-object p0, p0, Lcom/chartboost/sdk/impl/be;->s:Landroid/media/MediaPlayer$OnErrorListener;

    return-object p0
.end method

.method static synthetic m(Lcom/chartboost/sdk/impl/be;)V
    .locals 0

    invoke-direct {p0}, Lcom/chartboost/sdk/impl/be;->g()V

    return-void
.end method


# virtual methods
.method public a()V
    .locals 2

    invoke-direct {p0}, Lcom/chartboost/sdk/impl/be;->h()Z

    move-result v0

    const/4 v1, 0x3

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chartboost/sdk/impl/be;->k:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V

    iput v1, p0, Lcom/chartboost/sdk/impl/be;->h:I

    :cond_0
    iput v1, p0, Lcom/chartboost/sdk/impl/be;->i:I

    return-void
.end method

.method public a(I)V
    .locals 1

    invoke-direct {p0}, Lcom/chartboost/sdk/impl/be;->h()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chartboost/sdk/impl/be;->k:Landroid/media/MediaPlayer;

    invoke-virtual {v0, p1}, Landroid/media/MediaPlayer;->seekTo(I)V

    const/4 p1, 0x0

    iput p1, p0, Lcom/chartboost/sdk/impl/be;->t:I

    return-void

    :cond_0
    iput p1, p0, Lcom/chartboost/sdk/impl/be;->t:I

    return-void
.end method

.method public a(II)V
    .locals 0

    return-void
.end method

.method public a(Landroid/media/MediaPlayer$OnCompletionListener;)V
    .locals 0

    iput-object p1, p0, Lcom/chartboost/sdk/impl/be;->p:Landroid/media/MediaPlayer$OnCompletionListener;

    return-void
.end method

.method public a(Landroid/media/MediaPlayer$OnErrorListener;)V
    .locals 0

    iput-object p1, p0, Lcom/chartboost/sdk/impl/be;->s:Landroid/media/MediaPlayer$OnErrorListener;

    return-void
.end method

.method public a(Landroid/media/MediaPlayer$OnPreparedListener;)V
    .locals 0

    iput-object p1, p0, Lcom/chartboost/sdk/impl/be;->q:Landroid/media/MediaPlayer$OnPreparedListener;

    return-void
.end method

.method public a(Landroid/net/Uri;)V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/chartboost/sdk/impl/be;->a(Landroid/net/Uri;Ljava/util/Map;)V

    return-void
.end method

.method public a(Landroid/net/Uri;Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/Uri;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/chartboost/sdk/impl/be;->e:Landroid/net/Uri;

    iput-object p2, p0, Lcom/chartboost/sdk/impl/be;->f:Ljava/util/Map;

    const/4 p1, 0x0

    iput p1, p0, Lcom/chartboost/sdk/impl/be;->t:I

    invoke-direct {p0}, Lcom/chartboost/sdk/impl/be;->g()V

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/be;->requestLayout()V

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/be;->invalidate()V

    return-void
.end method

.method public b()V
    .locals 2

    invoke-direct {p0}, Lcom/chartboost/sdk/impl/be;->h()Z

    move-result v0

    const/4 v1, 0x4

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chartboost/sdk/impl/be;->k:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chartboost/sdk/impl/be;->k:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->pause()V

    iput v1, p0, Lcom/chartboost/sdk/impl/be;->h:I

    :cond_0
    iput v1, p0, Lcom/chartboost/sdk/impl/be;->i:I

    return-void
.end method

.method public c()I
    .locals 1

    invoke-direct {p0}, Lcom/chartboost/sdk/impl/be;->h()Z

    move-result v0

    if-eqz v0, :cond_1

    iget v0, p0, Lcom/chartboost/sdk/impl/be;->g:I

    if-lez v0, :cond_0

    return v0

    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/be;->k:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getDuration()I

    move-result v0

    :goto_0
    iput v0, p0, Lcom/chartboost/sdk/impl/be;->g:I

    return v0

    :cond_1
    const/4 v0, -0x1

    goto :goto_0
.end method

.method public d()I
    .locals 1

    invoke-direct {p0}, Lcom/chartboost/sdk/impl/be;->h()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chartboost/sdk/impl/be;->k:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public e()Z
    .locals 1

    invoke-direct {p0}, Lcom/chartboost/sdk/impl/be;->h()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chartboost/sdk/impl/be;->k:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method protected onMeasure(II)V
    .locals 3

    const/4 v0, 0x0

    invoke-static {v0, p1}, Lcom/chartboost/sdk/impl/be;->getDefaultSize(II)I

    move-result p1

    invoke-static {v0, p2}, Lcom/chartboost/sdk/impl/be;->getDefaultSize(II)I

    move-result p2

    iget v0, p0, Lcom/chartboost/sdk/impl/be;->l:I

    if-lez v0, :cond_0

    iget v1, p0, Lcom/chartboost/sdk/impl/be;->m:I

    if-lez v1, :cond_0

    int-to-float v1, v1

    int-to-float v0, v0

    div-float/2addr v1, v0

    int-to-float v0, p1

    mul-float v1, v1, v0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {p2, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    iget v1, p0, Lcom/chartboost/sdk/impl/be;->l:I

    int-to-float v1, v1

    iget v2, p0, Lcom/chartboost/sdk/impl/be;->m:I

    int-to-float v2, v2

    div-float/2addr v1, v2

    int-to-float p2, p2

    mul-float p2, p2, v1

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    move p2, v0

    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/chartboost/sdk/impl/be;->setMeasuredDimension(II)V

    return-void
.end method
