.class public Lcom/chartboost/sdk/impl/bf;
.super Landroid/view/TextureView;

# interfaces
.implements Landroid/view/TextureView$SurfaceTextureListener;
.implements Lcom/chartboost/sdk/impl/bg$a;


# instance fields
.field a:Landroid/media/MediaPlayer$OnVideoSizeChangedListener;

.field b:Landroid/media/MediaPlayer$OnPreparedListener;

.field private c:Ljava/lang/String;

.field private d:Landroid/net/Uri;

.field private e:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private f:I

.field private g:I

.field private h:I

.field private i:Landroid/view/Surface;

.field private j:Landroid/media/MediaPlayer;

.field private k:I

.field private l:I

.field private m:Landroid/media/MediaPlayer$OnCompletionListener;

.field private n:Landroid/media/MediaPlayer$OnPreparedListener;

.field private o:I

.field private p:Landroid/media/MediaPlayer$OnErrorListener;

.field private q:I

.field private r:Landroid/media/MediaPlayer$OnCompletionListener;

.field private s:Landroid/media/MediaPlayer$OnErrorListener;

.field private t:Landroid/media/MediaPlayer$OnBufferingUpdateListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0, p1}, Landroid/view/TextureView;-><init>(Landroid/content/Context;)V

    const-string p1, "VideoTextureView"

    iput-object p1, p0, Lcom/chartboost/sdk/impl/bf;->c:Ljava/lang/String;

    const/4 p1, 0x0

    iput p1, p0, Lcom/chartboost/sdk/impl/bf;->g:I

    iput p1, p0, Lcom/chartboost/sdk/impl/bf;->h:I

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/chartboost/sdk/impl/bf;->i:Landroid/view/Surface;

    iput-object p1, p0, Lcom/chartboost/sdk/impl/bf;->j:Landroid/media/MediaPlayer;

    new-instance p1, Lcom/chartboost/sdk/impl/bf$1;

    invoke-direct {p1, p0}, Lcom/chartboost/sdk/impl/bf$1;-><init>(Lcom/chartboost/sdk/impl/bf;)V

    iput-object p1, p0, Lcom/chartboost/sdk/impl/bf;->a:Landroid/media/MediaPlayer$OnVideoSizeChangedListener;

    new-instance p1, Lcom/chartboost/sdk/impl/bf$2;

    invoke-direct {p1, p0}, Lcom/chartboost/sdk/impl/bf$2;-><init>(Lcom/chartboost/sdk/impl/bf;)V

    iput-object p1, p0, Lcom/chartboost/sdk/impl/bf;->b:Landroid/media/MediaPlayer$OnPreparedListener;

    new-instance p1, Lcom/chartboost/sdk/impl/bf$3;

    invoke-direct {p1, p0}, Lcom/chartboost/sdk/impl/bf$3;-><init>(Lcom/chartboost/sdk/impl/bf;)V

    iput-object p1, p0, Lcom/chartboost/sdk/impl/bf;->r:Landroid/media/MediaPlayer$OnCompletionListener;

    new-instance p1, Lcom/chartboost/sdk/impl/bf$4;

    invoke-direct {p1, p0}, Lcom/chartboost/sdk/impl/bf$4;-><init>(Lcom/chartboost/sdk/impl/bf;)V

    iput-object p1, p0, Lcom/chartboost/sdk/impl/bf;->s:Landroid/media/MediaPlayer$OnErrorListener;

    new-instance p1, Lcom/chartboost/sdk/impl/bf$5;

    invoke-direct {p1, p0}, Lcom/chartboost/sdk/impl/bf$5;-><init>(Lcom/chartboost/sdk/impl/bf;)V

    iput-object p1, p0, Lcom/chartboost/sdk/impl/bf;->t:Landroid/media/MediaPlayer$OnBufferingUpdateListener;

    invoke-direct {p0}, Lcom/chartboost/sdk/impl/bf;->f()V

    return-void
.end method

.method static synthetic a(Lcom/chartboost/sdk/impl/bf;)I
    .locals 0

    iget p0, p0, Lcom/chartboost/sdk/impl/bf;->k:I

    return p0
.end method

.method static synthetic a(Lcom/chartboost/sdk/impl/bf;I)I
    .locals 0

    iput p1, p0, Lcom/chartboost/sdk/impl/bf;->k:I

    return p1
.end method

.method private a(Z)V
    .locals 1

    iget-object v0, p0, Lcom/chartboost/sdk/impl/bf;->j:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->reset()V

    iget-object v0, p0, Lcom/chartboost/sdk/impl/bf;->j:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chartboost/sdk/impl/bf;->j:Landroid/media/MediaPlayer;

    const/4 v0, 0x0

    iput v0, p0, Lcom/chartboost/sdk/impl/bf;->g:I

    if-eqz p1, :cond_0

    iput v0, p0, Lcom/chartboost/sdk/impl/bf;->h:I

    :cond_0
    return-void
.end method

.method static synthetic b(Lcom/chartboost/sdk/impl/bf;)I
    .locals 0

    iget p0, p0, Lcom/chartboost/sdk/impl/bf;->l:I

    return p0
.end method

.method static synthetic b(Lcom/chartboost/sdk/impl/bf;I)I
    .locals 0

    iput p1, p0, Lcom/chartboost/sdk/impl/bf;->l:I

    return p1
.end method

.method static synthetic c(Lcom/chartboost/sdk/impl/bf;I)I
    .locals 0

    iput p1, p0, Lcom/chartboost/sdk/impl/bf;->g:I

    return p1
.end method

.method static synthetic c(Lcom/chartboost/sdk/impl/bf;)Landroid/media/MediaPlayer$OnPreparedListener;
    .locals 0

    iget-object p0, p0, Lcom/chartboost/sdk/impl/bf;->n:Landroid/media/MediaPlayer$OnPreparedListener;

    return-object p0
.end method

.method static synthetic d(Lcom/chartboost/sdk/impl/bf;I)I
    .locals 0

    iput p1, p0, Lcom/chartboost/sdk/impl/bf;->h:I

    return p1
.end method

.method static synthetic d(Lcom/chartboost/sdk/impl/bf;)Landroid/media/MediaPlayer;
    .locals 0

    iget-object p0, p0, Lcom/chartboost/sdk/impl/bf;->j:Landroid/media/MediaPlayer;

    return-object p0
.end method

.method static synthetic e(Lcom/chartboost/sdk/impl/bf;)I
    .locals 0

    iget p0, p0, Lcom/chartboost/sdk/impl/bf;->q:I

    return p0
.end method

.method static synthetic e(Lcom/chartboost/sdk/impl/bf;I)I
    .locals 0

    iput p1, p0, Lcom/chartboost/sdk/impl/bf;->o:I

    return p1
.end method

.method static synthetic f(Lcom/chartboost/sdk/impl/bf;)I
    .locals 0

    iget p0, p0, Lcom/chartboost/sdk/impl/bf;->h:I

    return p0
.end method

.method private f()V
    .locals 2

    const/4 v0, 0x0

    iput v0, p0, Lcom/chartboost/sdk/impl/bf;->k:I

    iput v0, p0, Lcom/chartboost/sdk/impl/bf;->l:I

    invoke-virtual {p0, p0}, Lcom/chartboost/sdk/impl/bf;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lcom/chartboost/sdk/impl/bf;->setFocusable(Z)V

    invoke-virtual {p0, v1}, Lcom/chartboost/sdk/impl/bf;->setFocusableInTouchMode(Z)V

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/bf;->requestFocus()Z

    iput v0, p0, Lcom/chartboost/sdk/impl/bf;->g:I

    iput v0, p0, Lcom/chartboost/sdk/impl/bf;->h:I

    return-void
.end method

.method static synthetic g(Lcom/chartboost/sdk/impl/bf;)I
    .locals 0

    iget p0, p0, Lcom/chartboost/sdk/impl/bf;->g:I

    return p0
.end method

.method private g()V
    .locals 7

    const-string v0, "Unable to open content: "

    iget-object v1, p0, Lcom/chartboost/sdk/impl/bf;->d:Landroid/net/Uri;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/chartboost/sdk/impl/bf;->i:Landroid/view/Surface;

    if-nez v1, :cond_0

    goto/16 :goto_2

    :cond_0
    new-instance v1, Landroid/content/Intent;

    const-string v2, "com.android.music.musicservicecommand"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v2, "command"

    const-string v3, "pause"

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/bf;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    const/4 v1, 0x0

    invoke-direct {p0, v1}, Lcom/chartboost/sdk/impl/bf;->a(Z)V

    :try_start_0
    new-instance v2, Landroid/media/MediaMetadataRetriever;

    invoke-direct {v2}, Landroid/media/MediaMetadataRetriever;-><init>()V

    iget-object v3, p0, Lcom/chartboost/sdk/impl/bf;->d:Landroid/net/Uri;

    invoke-virtual {v3}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/media/MediaMetadataRetriever;->setDataSource(Ljava/lang/String;)V

    const/16 v3, 0x13

    invoke-virtual {v2, v3}, Landroid/media/MediaMetadataRetriever;->extractMetadata(I)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x12

    invoke-virtual {v2, v4}, Landroid/media/MediaMetadataRetriever;->extractMetadata(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v3}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v3

    float-to-int v3, v3

    iput v3, p0, Lcom/chartboost/sdk/impl/bf;->l:I

    invoke-static {v2}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v2

    float-to-int v2, v2

    iput v2, p0, Lcom/chartboost/sdk/impl/bf;->k:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v2

    const-string v3, "play video"

    const-string v4, "read size error"

    invoke-static {v3, v4, v2}, Lcom/chartboost/sdk/Libraries/CBLogging;->d(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_0
    const/4 v2, 0x1

    const/4 v3, -0x1

    :try_start_1
    new-instance v4, Landroid/media/MediaPlayer;

    invoke-direct {v4}, Landroid/media/MediaPlayer;-><init>()V

    iput-object v4, p0, Lcom/chartboost/sdk/impl/bf;->j:Landroid/media/MediaPlayer;

    iget-object v5, p0, Lcom/chartboost/sdk/impl/bf;->b:Landroid/media/MediaPlayer$OnPreparedListener;

    invoke-virtual {v4, v5}, Landroid/media/MediaPlayer;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    iget-object v4, p0, Lcom/chartboost/sdk/impl/bf;->j:Landroid/media/MediaPlayer;

    iget-object v5, p0, Lcom/chartboost/sdk/impl/bf;->a:Landroid/media/MediaPlayer$OnVideoSizeChangedListener;

    invoke-virtual {v4, v5}, Landroid/media/MediaPlayer;->setOnVideoSizeChangedListener(Landroid/media/MediaPlayer$OnVideoSizeChangedListener;)V

    iput v3, p0, Lcom/chartboost/sdk/impl/bf;->f:I

    iget-object v4, p0, Lcom/chartboost/sdk/impl/bf;->j:Landroid/media/MediaPlayer;

    iget-object v5, p0, Lcom/chartboost/sdk/impl/bf;->r:Landroid/media/MediaPlayer$OnCompletionListener;

    invoke-virtual {v4, v5}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    iget-object v4, p0, Lcom/chartboost/sdk/impl/bf;->j:Landroid/media/MediaPlayer;

    iget-object v5, p0, Lcom/chartboost/sdk/impl/bf;->s:Landroid/media/MediaPlayer$OnErrorListener;

    invoke-virtual {v4, v5}, Landroid/media/MediaPlayer;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V

    iget-object v4, p0, Lcom/chartboost/sdk/impl/bf;->j:Landroid/media/MediaPlayer;

    iget-object v5, p0, Lcom/chartboost/sdk/impl/bf;->t:Landroid/media/MediaPlayer$OnBufferingUpdateListener;

    invoke-virtual {v4, v5}, Landroid/media/MediaPlayer;->setOnBufferingUpdateListener(Landroid/media/MediaPlayer$OnBufferingUpdateListener;)V

    iput v1, p0, Lcom/chartboost/sdk/impl/bf;->o:I

    new-instance v4, Ljava/io/File;

    iget-object v5, p0, Lcom/chartboost/sdk/impl/bf;->d:Landroid/net/Uri;

    invoke-virtual {v5}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v5, Ljava/io/FileInputStream;

    invoke-direct {v5, v4}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    iget-object v4, p0, Lcom/chartboost/sdk/impl/bf;->j:Landroid/media/MediaPlayer;

    invoke-virtual {v5}, Ljava/io/FileInputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/media/MediaPlayer;->setDataSource(Ljava/io/FileDescriptor;)V

    invoke-virtual {v5}, Ljava/io/FileInputStream;->close()V

    iget-object v4, p0, Lcom/chartboost/sdk/impl/bf;->j:Landroid/media/MediaPlayer;

    iget-object v5, p0, Lcom/chartboost/sdk/impl/bf;->i:Landroid/view/Surface;

    invoke-virtual {v4, v5}, Landroid/media/MediaPlayer;->setSurface(Landroid/view/Surface;)V

    iget-object v4, p0, Lcom/chartboost/sdk/impl/bf;->j:Landroid/media/MediaPlayer;

    const/4 v5, 0x3

    invoke-virtual {v4, v5}, Landroid/media/MediaPlayer;->setAudioStreamType(I)V

    iget-object v4, p0, Lcom/chartboost/sdk/impl/bf;->j:Landroid/media/MediaPlayer;

    invoke-virtual {v4, v2}, Landroid/media/MediaPlayer;->setScreenOnWhilePlaying(Z)V

    iget-object v4, p0, Lcom/chartboost/sdk/impl/bf;->j:Landroid/media/MediaPlayer;

    invoke-virtual {v4}, Landroid/media/MediaPlayer;->prepareAsync()V

    iput v2, p0, Lcom/chartboost/sdk/impl/bf;->g:I
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_2

    :catch_1
    move-exception v4

    iget-object v5, p0, Lcom/chartboost/sdk/impl/bf;->c:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    goto :goto_1

    :catch_2
    move-exception v4

    iget-object v5, p0, Lcom/chartboost/sdk/impl/bf;->c:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    :goto_1
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bf;->d:Landroid/net/Uri;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0, v4}, Lcom/chartboost/sdk/Libraries/CBLogging;->d(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Throwable;)V

    iput v3, p0, Lcom/chartboost/sdk/impl/bf;->g:I

    iput v3, p0, Lcom/chartboost/sdk/impl/bf;->h:I

    iget-object v0, p0, Lcom/chartboost/sdk/impl/bf;->s:Landroid/media/MediaPlayer$OnErrorListener;

    iget-object v3, p0, Lcom/chartboost/sdk/impl/bf;->j:Landroid/media/MediaPlayer;

    invoke-interface {v0, v3, v2, v1}, Landroid/media/MediaPlayer$OnErrorListener;->onError(Landroid/media/MediaPlayer;II)Z

    :cond_1
    :goto_2
    return-void
.end method

.method static synthetic h(Lcom/chartboost/sdk/impl/bf;)Landroid/media/MediaPlayer$OnCompletionListener;
    .locals 0

    iget-object p0, p0, Lcom/chartboost/sdk/impl/bf;->m:Landroid/media/MediaPlayer$OnCompletionListener;

    return-object p0
.end method

.method private h()Z
    .locals 2

    iget-object v0, p0, Lcom/chartboost/sdk/impl/bf;->j:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/chartboost/sdk/impl/bf;->g:I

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

.method static synthetic i(Lcom/chartboost/sdk/impl/bf;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/chartboost/sdk/impl/bf;->c:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic j(Lcom/chartboost/sdk/impl/bf;)V
    .locals 0

    invoke-direct {p0}, Lcom/chartboost/sdk/impl/bf;->g()V

    return-void
.end method

.method static synthetic k(Lcom/chartboost/sdk/impl/bf;)Landroid/media/MediaPlayer$OnErrorListener;
    .locals 0

    iget-object p0, p0, Lcom/chartboost/sdk/impl/bf;->p:Landroid/media/MediaPlayer$OnErrorListener;

    return-object p0
.end method


# virtual methods
.method public a()V
    .locals 2

    invoke-direct {p0}, Lcom/chartboost/sdk/impl/bf;->h()Z

    move-result v0

    const/4 v1, 0x3

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chartboost/sdk/impl/bf;->j:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V

    iput v1, p0, Lcom/chartboost/sdk/impl/bf;->g:I

    :cond_0
    iput v1, p0, Lcom/chartboost/sdk/impl/bf;->h:I

    return-void
.end method

.method public a(I)V
    .locals 1

    invoke-direct {p0}, Lcom/chartboost/sdk/impl/bf;->h()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chartboost/sdk/impl/bf;->j:Landroid/media/MediaPlayer;

    invoke-virtual {v0, p1}, Landroid/media/MediaPlayer;->seekTo(I)V

    const/4 p1, 0x0

    iput p1, p0, Lcom/chartboost/sdk/impl/bf;->q:I

    return-void

    :cond_0
    iput p1, p0, Lcom/chartboost/sdk/impl/bf;->q:I

    return-void
.end method

.method public a(II)V
    .locals 4

    iget v0, p0, Lcom/chartboost/sdk/impl/bf;->k:I

    if-eqz v0, :cond_1

    iget v1, p0, Lcom/chartboost/sdk/impl/bf;->l:I

    if-eqz v1, :cond_1

    if-eqz p1, :cond_1

    if-nez p2, :cond_0

    goto :goto_0

    :cond_0
    int-to-float p1, p1

    int-to-float v0, v0

    div-float v0, p1, v0

    int-to-float p2, p2

    int-to-float v1, v1

    div-float v1, p2, v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    iget v1, p0, Lcom/chartboost/sdk/impl/bf;->k:I

    int-to-float v1, v1

    iget v2, p0, Lcom/chartboost/sdk/impl/bf;->l:I

    int-to-float v2, v2

    new-instance v3, Landroid/graphics/Matrix;

    invoke-direct {v3}, Landroid/graphics/Matrix;-><init>()V

    mul-float v1, v1, v0

    div-float/2addr v1, p1

    mul-float v0, v0, v2

    div-float/2addr v0, p2

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr p1, v2

    div-float/2addr p2, v2

    invoke-virtual {v3, v1, v0, p1, p2}, Landroid/graphics/Matrix;->setScale(FFFF)V

    invoke-virtual {p0, v3}, Lcom/chartboost/sdk/impl/bf;->setTransform(Landroid/graphics/Matrix;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public a(Landroid/media/MediaPlayer$OnCompletionListener;)V
    .locals 0

    iput-object p1, p0, Lcom/chartboost/sdk/impl/bf;->m:Landroid/media/MediaPlayer$OnCompletionListener;

    return-void
.end method

.method public a(Landroid/media/MediaPlayer$OnErrorListener;)V
    .locals 0

    iput-object p1, p0, Lcom/chartboost/sdk/impl/bf;->p:Landroid/media/MediaPlayer$OnErrorListener;

    return-void
.end method

.method public a(Landroid/media/MediaPlayer$OnPreparedListener;)V
    .locals 0

    iput-object p1, p0, Lcom/chartboost/sdk/impl/bf;->n:Landroid/media/MediaPlayer$OnPreparedListener;

    return-void
.end method

.method public a(Landroid/net/Uri;)V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/chartboost/sdk/impl/bf;->a(Landroid/net/Uri;Ljava/util/Map;)V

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

    iput-object p1, p0, Lcom/chartboost/sdk/impl/bf;->d:Landroid/net/Uri;

    iput-object p2, p0, Lcom/chartboost/sdk/impl/bf;->e:Ljava/util/Map;

    const/4 p1, 0x0

    iput p1, p0, Lcom/chartboost/sdk/impl/bf;->q:I

    invoke-direct {p0}, Lcom/chartboost/sdk/impl/bf;->g()V

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/bf;->requestLayout()V

    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/bf;->invalidate()V

    return-void
.end method

.method public b()V
    .locals 2

    invoke-direct {p0}, Lcom/chartboost/sdk/impl/bf;->h()Z

    move-result v0

    const/4 v1, 0x4

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chartboost/sdk/impl/bf;->j:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chartboost/sdk/impl/bf;->j:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->pause()V

    iput v1, p0, Lcom/chartboost/sdk/impl/bf;->g:I

    :cond_0
    iput v1, p0, Lcom/chartboost/sdk/impl/bf;->h:I

    return-void
.end method

.method public c()I
    .locals 1

    invoke-direct {p0}, Lcom/chartboost/sdk/impl/bf;->h()Z

    move-result v0

    if-eqz v0, :cond_1

    iget v0, p0, Lcom/chartboost/sdk/impl/bf;->f:I

    if-lez v0, :cond_0

    return v0

    :cond_0
    iget-object v0, p0, Lcom/chartboost/sdk/impl/bf;->j:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getDuration()I

    move-result v0

    :goto_0
    iput v0, p0, Lcom/chartboost/sdk/impl/bf;->f:I

    return v0

    :cond_1
    const/4 v0, -0x1

    goto :goto_0
.end method

.method public d()I
    .locals 1

    invoke-direct {p0}, Lcom/chartboost/sdk/impl/bf;->h()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chartboost/sdk/impl/bf;->j:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public e()Z
    .locals 1

    invoke-direct {p0}, Lcom/chartboost/sdk/impl/bf;->h()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chartboost/sdk/impl/bf;->j:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public onSurfaceTextureAvailable(Landroid/graphics/SurfaceTexture;II)V
    .locals 0

    new-instance p2, Landroid/view/Surface;

    invoke-direct {p2, p1}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    iput-object p2, p0, Lcom/chartboost/sdk/impl/bf;->i:Landroid/view/Surface;

    invoke-direct {p0}, Lcom/chartboost/sdk/impl/bf;->g()V

    return-void
.end method

.method public onSurfaceTextureDestroyed(Landroid/graphics/SurfaceTexture;)Z
    .locals 0

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/chartboost/sdk/impl/bf;->i:Landroid/view/Surface;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lcom/chartboost/sdk/impl/bf;->a(Z)V

    return p1
.end method

.method public onSurfaceTextureSizeChanged(Landroid/graphics/SurfaceTexture;II)V
    .locals 0

    iget p1, p0, Lcom/chartboost/sdk/impl/bf;->h:I

    const/4 p2, 0x3

    if-ne p1, p2, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iget-object p2, p0, Lcom/chartboost/sdk/impl/bf;->j:Landroid/media/MediaPlayer;

    if-eqz p2, :cond_2

    if-eqz p1, :cond_2

    iget p1, p0, Lcom/chartboost/sdk/impl/bf;->q:I

    if-eqz p1, :cond_1

    invoke-virtual {p0, p1}, Lcom/chartboost/sdk/impl/bf;->a(I)V

    :cond_1
    invoke-virtual {p0}, Lcom/chartboost/sdk/impl/bf;->a()V

    :cond_2
    return-void
.end method

.method public onSurfaceTextureUpdated(Landroid/graphics/SurfaceTexture;)V
    .locals 0

    return-void
.end method
