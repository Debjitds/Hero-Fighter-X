.class Lcom/jirbo/adcolony/ae;
.super Landroid/view/View;

# interfaces
.implements Landroid/media/MediaPlayer$OnCompletionListener;
.implements Landroid/media/MediaPlayer$OnErrorListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jirbo/adcolony/ae$a;,
        Lcom/jirbo/adcolony/ae$b;
    }
.end annotation


# static fields
.field static ay:[F


# instance fields
.field A:Z

.field B:Z

.field C:Z

.field D:Z

.field E:Z

.field F:Z

.field G:Z

.field H:Z

.field I:Z

.field J:Z

.field K:Z

.field L:Z

.field M:Z

.field N:Z

.field O:Z

.field P:Z

.field Q:Z

.field R:Z

.field S:Z

.field T:Z

.field U:Z

.field V:Landroid/graphics/Canvas;

.field W:Ljava/lang/String;

.field Z:Ljava/lang/String;

.field a:Landroid/webkit/WebView;

.field aA:F

.field aB:F

.field aC:F

.field aD:F

.field aE:F

.field aF:F

.field aG:Landroid/graphics/Paint;

.field aH:Landroid/graphics/RectF;

.field aI:Lcom/jirbo/adcolony/ae$b;

.field aJ:Landroid/os/Handler;

.field aa:Ljava/lang/String;

.field ab:Ljava/lang/String;

.field ac:Ljava/lang/String;

.field ad:Lcom/jirbo/adcolony/ab$b;

.field ae:Landroid/graphics/Paint;

.field af:Landroid/graphics/Paint;

.field ag:Landroid/graphics/Paint;

.field ah:Landroid/graphics/Paint;

.field ai:Landroid/graphics/Rect;

.field aj:Lcom/jirbo/adcolony/ADCImage;

.field ak:Lcom/jirbo/adcolony/ADCImage;

.field al:Lcom/jirbo/adcolony/ADCImage;

.field am:Lcom/jirbo/adcolony/ADCImage;

.field an:Lcom/jirbo/adcolony/ADCImage;

.field ao:Lcom/jirbo/adcolony/ADCImage;

.field ap:Lcom/jirbo/adcolony/ADCImage;

.field aq:Lcom/jirbo/adcolony/ADCImage;

.field ar:Lcom/jirbo/adcolony/ADCImage;

.field as:Lcom/jirbo/adcolony/ADCImage;

.field at:Lcom/jirbo/adcolony/ADCImage;

.field au:[Lcom/jirbo/adcolony/ADCImage;

.field av:[Lcom/jirbo/adcolony/ADCImage;

.field aw:Lcom/jirbo/adcolony/m;

.field ax:[Ljava/lang/String;

.field az:F

.field b:Landroid/webkit/WebView;

.field c:Landroid/view/View;

.field d:Lcom/jirbo/adcolony/ADCVideo;

.field e:D

.field f:D

.field g:I

.field h:I

.field i:I

.field j:I

.field k:I

.field l:I

.field m:I

.field n:I

.field o:I

.field p:I

.field q:I

.field r:I

.field s:I

.field t:I

.field u:I

.field v:J

.field w:J

.field x:F

.field y:Z

.field z:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x50

    new-array v0, v0, [F

    sput-object v0, Lcom/jirbo/adcolony/ae;->ay:[F

    return-void
.end method

.method constructor <init>(Lcom/jirbo/adcolony/ADCVideo;)V
    .locals 11

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    iput-wide v0, p0, Lcom/jirbo/adcolony/ae;->e:D

    iput-wide v0, p0, Lcom/jirbo/adcolony/ae;->f:D

    const/16 v2, 0x63

    iput v2, p0, Lcom/jirbo/adcolony/ae;->g:I

    const/4 v2, 0x0

    iput v2, p0, Lcom/jirbo/adcolony/ae;->h:I

    const/4 v3, 0x1

    iput-boolean v3, p0, Lcom/jirbo/adcolony/ae;->y:Z

    iput-boolean v3, p0, Lcom/jirbo/adcolony/ae;->z:Z

    iput-boolean v3, p0, Lcom/jirbo/adcolony/ae;->A:Z

    iput-boolean v3, p0, Lcom/jirbo/adcolony/ae;->B:Z

    iput-boolean v3, p0, Lcom/jirbo/adcolony/ae;->C:Z

    iput-boolean v3, p0, Lcom/jirbo/adcolony/ae;->D:Z

    sget-object v4, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    iget-object v4, v4, Lcom/jirbo/adcolony/d;->a:Lcom/jirbo/adcolony/c;

    iget-object v4, v4, Lcom/jirbo/adcolony/c;->b:Ljava/lang/String;

    iput-object v4, p0, Lcom/jirbo/adcolony/ae;->W:Ljava/lang/String;

    new-instance v4, Landroid/graphics/Paint;

    invoke-direct {v4}, Landroid/graphics/Paint;-><init>()V

    iput-object v4, p0, Lcom/jirbo/adcolony/ae;->ae:Landroid/graphics/Paint;

    new-instance v4, Landroid/graphics/Paint;

    invoke-direct {v4, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v4, p0, Lcom/jirbo/adcolony/ae;->af:Landroid/graphics/Paint;

    new-instance v4, Landroid/graphics/Paint;

    invoke-direct {v4, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v4, p0, Lcom/jirbo/adcolony/ae;->ag:Landroid/graphics/Paint;

    new-instance v4, Landroid/graphics/Paint;

    invoke-direct {v4, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v4, p0, Lcom/jirbo/adcolony/ae;->ah:Landroid/graphics/Paint;

    new-instance v4, Landroid/graphics/Rect;

    invoke-direct {v4}, Landroid/graphics/Rect;-><init>()V

    iput-object v4, p0, Lcom/jirbo/adcolony/ae;->ai:Landroid/graphics/Rect;

    const/4 v4, 0x4

    new-array v5, v4, [Lcom/jirbo/adcolony/ADCImage;

    iput-object v5, p0, Lcom/jirbo/adcolony/ae;->au:[Lcom/jirbo/adcolony/ADCImage;

    new-array v5, v4, [Lcom/jirbo/adcolony/ADCImage;

    iput-object v5, p0, Lcom/jirbo/adcolony/ae;->av:[Lcom/jirbo/adcolony/ADCImage;

    new-array v4, v4, [Ljava/lang/String;

    iput-object v4, p0, Lcom/jirbo/adcolony/ae;->ax:[Ljava/lang/String;

    new-instance v4, Landroid/graphics/Paint;

    invoke-direct {v4, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v4, p0, Lcom/jirbo/adcolony/ae;->aG:Landroid/graphics/Paint;

    new-instance v4, Landroid/graphics/RectF;

    invoke-direct {v4}, Landroid/graphics/RectF;-><init>()V

    iput-object v4, p0, Lcom/jirbo/adcolony/ae;->aH:Landroid/graphics/RectF;

    new-instance v4, Lcom/jirbo/adcolony/ae$b;

    invoke-direct {v4, p0}, Lcom/jirbo/adcolony/ae$b;-><init>(Lcom/jirbo/adcolony/ae;)V

    iput-object v4, p0, Lcom/jirbo/adcolony/ae;->aI:Lcom/jirbo/adcolony/ae$b;

    new-instance v4, Lcom/jirbo/adcolony/ae$2;

    invoke-direct {v4, p0}, Lcom/jirbo/adcolony/ae$2;-><init>(Lcom/jirbo/adcolony/ae;)V

    iput-object v4, p0, Lcom/jirbo/adcolony/ae;->aJ:Landroid/os/Handler;

    iput-object p1, p0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    sget-object v4, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    iget-object v4, v4, Lcom/jirbo/adcolony/d;->a:Lcom/jirbo/adcolony/c;

    iget-boolean v4, v4, Lcom/jirbo/adcolony/c;->s:Z

    iput-boolean v4, p0, Lcom/jirbo/adcolony/ae;->M:Z

    sget-object v4, Lcom/jirbo/adcolony/a;->J:Lcom/jirbo/adcolony/AdColonyAd;

    if-eqz v4, :cond_0

    iget-boolean v4, p0, Lcom/jirbo/adcolony/ae;->M:Z

    sget-object v5, Lcom/jirbo/adcolony/a;->J:Lcom/jirbo/adcolony/AdColonyAd;

    iget-object v5, v5, Lcom/jirbo/adcolony/AdColonyAd;->i:Lcom/jirbo/adcolony/n$a;

    iget-object v5, v5, Lcom/jirbo/adcolony/n$a;->v:Lcom/jirbo/adcolony/n$aa;

    iget-object v5, v5, Lcom/jirbo/adcolony/n$aa;->l:Lcom/jirbo/adcolony/n$g;

    iget-boolean v5, v5, Lcom/jirbo/adcolony/n$g;->a:Z

    or-int/2addr v4, v5

    iput-boolean v4, p0, Lcom/jirbo/adcolony/ae;->M:Z

    sget-object v4, Lcom/jirbo/adcolony/a;->J:Lcom/jirbo/adcolony/AdColonyAd;

    sget-object v5, Lcom/jirbo/adcolony/a;->J:Lcom/jirbo/adcolony/AdColonyAd;

    iget-wide v5, v5, Lcom/jirbo/adcolony/AdColonyAd;->o:D

    iput-wide v5, v4, Lcom/jirbo/adcolony/AdColonyAd;->n:D

    :cond_0
    invoke-virtual {p1}, Lcom/jirbo/adcolony/ADCVideo;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v4, v4, Landroid/util/DisplayMetrics;->density:F

    iput v4, p0, Lcom/jirbo/adcolony/ae;->x:F

    sget-boolean v4, Lcom/jirbo/adcolony/a;->O:Z

    iput-boolean v4, p0, Lcom/jirbo/adcolony/ae;->Q:Z

    sget-object v4, Lcom/jirbo/adcolony/a;->e:Ljava/lang/String;

    if-eqz v4, :cond_1

    sget-object v4, Lcom/jirbo/adcolony/a;->e:Ljava/lang/String;

    sput-object v4, Lcom/jirbo/adcolony/a;->T:Ljava/lang/String;

    :cond_1
    sget-object v4, Lcom/jirbo/adcolony/a;->J:Lcom/jirbo/adcolony/AdColonyAd;

    if-eqz v4, :cond_2

    sget-object v4, Lcom/jirbo/adcolony/a;->J:Lcom/jirbo/adcolony/AdColonyAd;

    iget-object v4, v4, Lcom/jirbo/adcolony/AdColonyAd;->i:Lcom/jirbo/adcolony/n$a;

    iget-object v4, v4, Lcom/jirbo/adcolony/n$a;->u:Lcom/jirbo/adcolony/n$h;

    iget-boolean v4, v4, Lcom/jirbo/adcolony/n$h;->d:Z

    if-eqz v4, :cond_2

    iget-boolean v4, p0, Lcom/jirbo/adcolony/ae;->Q:Z

    xor-int/2addr v4, v3

    iput-boolean v4, p0, Lcom/jirbo/adcolony/ae;->N:Z

    :cond_2
    iget-boolean v4, p0, Lcom/jirbo/adcolony/ae;->N:Z

    const/4 v5, 0x2

    if-eqz v4, :cond_5

    new-instance v4, Lcom/jirbo/adcolony/ADCImage;

    const-string v6, "end_card_filepath"

    invoke-static {v6}, Lcom/jirbo/adcolony/a;->j(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v4, v6}, Lcom/jirbo/adcolony/ADCImage;-><init>(Ljava/lang/String;)V

    iput-object v4, p0, Lcom/jirbo/adcolony/ae;->aj:Lcom/jirbo/adcolony/ADCImage;

    iget v4, v4, Lcom/jirbo/adcolony/ADCImage;->f:I

    iput v4, p0, Lcom/jirbo/adcolony/ae;->n:I

    iget-object v4, p0, Lcom/jirbo/adcolony/ae;->aj:Lcom/jirbo/adcolony/ADCImage;

    iget v4, v4, Lcom/jirbo/adcolony/ADCImage;->g:I

    iput v4, p0, Lcom/jirbo/adcolony/ae;->o:I

    iget v6, p0, Lcom/jirbo/adcolony/ae;->n:I

    if-nez v6, :cond_3

    const/16 v6, 0x1e0

    iput v6, p0, Lcom/jirbo/adcolony/ae;->n:I

    :cond_3
    if-nez v4, :cond_4

    const/16 v4, 0x140

    iput v4, p0, Lcom/jirbo/adcolony/ae;->o:I

    :cond_4
    iget-object v4, p0, Lcom/jirbo/adcolony/ae;->au:[Lcom/jirbo/adcolony/ADCImage;

    new-instance v6, Lcom/jirbo/adcolony/ADCImage;

    const-string v7, "info_image_normal"

    invoke-static {v7}, Lcom/jirbo/adcolony/a;->j(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Lcom/jirbo/adcolony/ADCImage;-><init>(Ljava/lang/String;)V

    aput-object v6, v4, v2

    iget-object v4, p0, Lcom/jirbo/adcolony/ae;->au:[Lcom/jirbo/adcolony/ADCImage;

    new-instance v6, Lcom/jirbo/adcolony/ADCImage;

    const-string v7, "download_image_normal"

    invoke-static {v7}, Lcom/jirbo/adcolony/a;->j(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Lcom/jirbo/adcolony/ADCImage;-><init>(Ljava/lang/String;)V

    aput-object v6, v4, v3

    iget-object v4, p0, Lcom/jirbo/adcolony/ae;->au:[Lcom/jirbo/adcolony/ADCImage;

    new-instance v6, Lcom/jirbo/adcolony/ADCImage;

    const-string v7, "replay_image_normal"

    invoke-static {v7}, Lcom/jirbo/adcolony/a;->j(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Lcom/jirbo/adcolony/ADCImage;-><init>(Ljava/lang/String;)V

    aput-object v6, v4, v5

    iget-object v4, p0, Lcom/jirbo/adcolony/ae;->au:[Lcom/jirbo/adcolony/ADCImage;

    new-instance v6, Lcom/jirbo/adcolony/ADCImage;

    const-string v7, "continue_image_normal"

    invoke-static {v7}, Lcom/jirbo/adcolony/a;->j(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Lcom/jirbo/adcolony/ADCImage;-><init>(Ljava/lang/String;)V

    const/4 v7, 0x3

    aput-object v6, v4, v7

    iget-object v4, p0, Lcom/jirbo/adcolony/ae;->av:[Lcom/jirbo/adcolony/ADCImage;

    new-instance v6, Lcom/jirbo/adcolony/ADCImage;

    const-string v8, "info_image_down"

    invoke-static {v8}, Lcom/jirbo/adcolony/a;->j(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v6, v8, v3}, Lcom/jirbo/adcolony/ADCImage;-><init>(Ljava/lang/String;Z)V

    aput-object v6, v4, v2

    iget-object v4, p0, Lcom/jirbo/adcolony/ae;->av:[Lcom/jirbo/adcolony/ADCImage;

    new-instance v6, Lcom/jirbo/adcolony/ADCImage;

    const-string v8, "download_image_down"

    invoke-static {v8}, Lcom/jirbo/adcolony/a;->j(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v6, v8, v3}, Lcom/jirbo/adcolony/ADCImage;-><init>(Ljava/lang/String;Z)V

    aput-object v6, v4, v3

    iget-object v4, p0, Lcom/jirbo/adcolony/ae;->av:[Lcom/jirbo/adcolony/ADCImage;

    new-instance v6, Lcom/jirbo/adcolony/ADCImage;

    const-string v8, "replay_image_down"

    invoke-static {v8}, Lcom/jirbo/adcolony/a;->j(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v6, v8, v3}, Lcom/jirbo/adcolony/ADCImage;-><init>(Ljava/lang/String;Z)V

    aput-object v6, v4, v5

    iget-object v4, p0, Lcom/jirbo/adcolony/ae;->av:[Lcom/jirbo/adcolony/ADCImage;

    new-instance v6, Lcom/jirbo/adcolony/ADCImage;

    const-string v8, "continue_image_down"

    invoke-static {v8}, Lcom/jirbo/adcolony/a;->j(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v6, v8, v3}, Lcom/jirbo/adcolony/ADCImage;-><init>(Ljava/lang/String;Z)V

    aput-object v6, v4, v7

    iget-object v4, p0, Lcom/jirbo/adcolony/ae;->ax:[Ljava/lang/String;

    const-string v6, "Info"

    aput-object v6, v4, v2

    const-string v6, "Download"

    aput-object v6, v4, v3

    const-string v6, "Replay"

    aput-object v6, v4, v5

    const-string v6, "Continue"

    aput-object v6, v4, v7

    goto :goto_0

    :cond_5
    iget-boolean v4, p0, Lcom/jirbo/adcolony/ae;->Q:Z

    if-eqz v4, :cond_6

    new-instance v4, Lcom/jirbo/adcolony/ADCImage;

    const-string v6, "reload_image_normal"

    invoke-static {v6}, Lcom/jirbo/adcolony/a;->j(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v4, v6}, Lcom/jirbo/adcolony/ADCImage;-><init>(Ljava/lang/String;)V

    iput-object v4, p0, Lcom/jirbo/adcolony/ae;->ao:Lcom/jirbo/adcolony/ADCImage;

    new-instance v4, Lcom/jirbo/adcolony/ADCImage;

    const-string v6, "close_image_normal"

    invoke-static {v6}, Lcom/jirbo/adcolony/a;->j(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v4, v6}, Lcom/jirbo/adcolony/ADCImage;-><init>(Ljava/lang/String;)V

    iput-object v4, p0, Lcom/jirbo/adcolony/ae;->am:Lcom/jirbo/adcolony/ADCImage;

    new-instance v4, Lcom/jirbo/adcolony/ADCImage;

    const-string v6, "close_image_down"

    invoke-static {v6}, Lcom/jirbo/adcolony/a;->j(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v4, v6}, Lcom/jirbo/adcolony/ADCImage;-><init>(Ljava/lang/String;)V

    iput-object v4, p0, Lcom/jirbo/adcolony/ae;->an:Lcom/jirbo/adcolony/ADCImage;

    new-instance v4, Lcom/jirbo/adcolony/ADCImage;

    const-string v6, "reload_image_down"

    invoke-static {v6}, Lcom/jirbo/adcolony/a;->j(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v4, v6}, Lcom/jirbo/adcolony/ADCImage;-><init>(Ljava/lang/String;)V

    iput-object v4, p0, Lcom/jirbo/adcolony/ae;->ap:Lcom/jirbo/adcolony/ADCImage;

    new-instance v4, Lcom/jirbo/adcolony/ADCImage;

    const-string v6, "browser_icon"

    invoke-static {v6}, Lcom/jirbo/adcolony/a;->j(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v4, v6}, Lcom/jirbo/adcolony/ADCImage;-><init>(Ljava/lang/String;)V

    iput-object v4, p0, Lcom/jirbo/adcolony/ae;->as:Lcom/jirbo/adcolony/ADCImage;

    new-instance v4, Lcom/jirbo/adcolony/ae$a;

    invoke-direct {v4, p0, p1}, Lcom/jirbo/adcolony/ae$a;-><init>(Lcom/jirbo/adcolony/ae;Landroid/app/Activity;)V

    iput-object v4, p0, Lcom/jirbo/adcolony/ae;->c:Landroid/view/View;

    invoke-virtual {p0}, Lcom/jirbo/adcolony/ae;->b()V

    :cond_6
    :goto_0
    iget-boolean v4, p0, Lcom/jirbo/adcolony/ae;->M:Z

    if-eqz v4, :cond_7

    new-instance v4, Lcom/jirbo/adcolony/ADCImage;

    const-string v6, "skip_video_image_normal"

    invoke-static {v6}, Lcom/jirbo/adcolony/a;->j(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v4, v6}, Lcom/jirbo/adcolony/ADCImage;-><init>(Ljava/lang/String;)V

    iput-object v4, p0, Lcom/jirbo/adcolony/ae;->ak:Lcom/jirbo/adcolony/ADCImage;

    new-instance v4, Lcom/jirbo/adcolony/ADCImage;

    const-string v6, "skip_video_image_down"

    invoke-static {v6}, Lcom/jirbo/adcolony/a;->j(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v4, v6}, Lcom/jirbo/adcolony/ADCImage;-><init>(Ljava/lang/String;)V

    iput-object v4, p0, Lcom/jirbo/adcolony/ae;->al:Lcom/jirbo/adcolony/ADCImage;

    const-string v4, "skip_delay"

    invoke-static {v4}, Lcom/jirbo/adcolony/a;->h(Ljava/lang/String;)I

    move-result v4

    mul-int/lit16 v4, v4, 0x3e8

    iput v4, p0, Lcom/jirbo/adcolony/ae;->p:I

    :cond_7
    iget-object v4, p0, Lcom/jirbo/adcolony/ae;->aG:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    invoke-virtual {p1}, Lcom/jirbo/adcolony/ADCVideo;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v4, v4, Landroid/util/DisplayMetrics;->density:F

    iget-object v4, p0, Lcom/jirbo/adcolony/ae;->aG:Landroid/graphics/Paint;

    invoke-virtual {p1}, Lcom/jirbo/adcolony/ADCVideo;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v6

    iget v6, v6, Landroid/util/DisplayMetrics;->density:F

    const/high16 v7, 0x40000000    # 2.0f

    mul-float v6, v6, v7

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v4, p0, Lcom/jirbo/adcolony/ae;->aG:Landroid/graphics/Paint;

    const v6, -0x333334

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setColor(I)V

    iput-boolean v2, p0, Lcom/jirbo/adcolony/ae;->S:Z

    iput-boolean v2, p0, Lcom/jirbo/adcolony/ae;->L:Z

    iput-boolean v2, p0, Lcom/jirbo/adcolony/ae;->T:Z

    sget-object v4, Lcom/jirbo/adcolony/a;->J:Lcom/jirbo/adcolony/AdColonyAd;

    if-eqz v4, :cond_8

    sget-object v4, Lcom/jirbo/adcolony/a;->J:Lcom/jirbo/adcolony/AdColonyAd;

    iget-object v4, v4, Lcom/jirbo/adcolony/AdColonyAd;->i:Lcom/jirbo/adcolony/n$a;

    iget-object v4, v4, Lcom/jirbo/adcolony/n$a;->v:Lcom/jirbo/adcolony/n$aa;

    iget-object v4, v4, Lcom/jirbo/adcolony/n$aa;->m:Lcom/jirbo/adcolony/n$g;

    iget-boolean v4, v4, Lcom/jirbo/adcolony/n$g;->a:Z

    iput-boolean v4, p0, Lcom/jirbo/adcolony/ae;->L:Z

    const-string v4, "image_overlay_enabled"

    invoke-static {v4}, Lcom/jirbo/adcolony/a;->i(Ljava/lang/String;)Z

    move-result v4

    iput-boolean v4, p0, Lcom/jirbo/adcolony/ae;->T:Z

    :cond_8
    iget-boolean v4, p0, Lcom/jirbo/adcolony/ae;->L:Z

    if-eqz v4, :cond_d

    new-instance v4, Lcom/jirbo/adcolony/ADCImage;

    const-string v7, "engagement_image_normal"

    invoke-static {v7}, Lcom/jirbo/adcolony/a;->j(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v4, v7}, Lcom/jirbo/adcolony/ADCImage;-><init>(Ljava/lang/String;)V

    iput-object v4, p0, Lcom/jirbo/adcolony/ae;->aq:Lcom/jirbo/adcolony/ADCImage;

    new-instance v4, Lcom/jirbo/adcolony/ADCImage;

    const-string v7, "engagement_image_down"

    invoke-static {v7}, Lcom/jirbo/adcolony/a;->j(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v4, v7}, Lcom/jirbo/adcolony/ADCImage;-><init>(Ljava/lang/String;)V

    iput-object v4, p0, Lcom/jirbo/adcolony/ae;->ar:Lcom/jirbo/adcolony/ADCImage;

    sget-object v4, Lcom/jirbo/adcolony/a;->J:Lcom/jirbo/adcolony/AdColonyAd;

    iget-object v4, v4, Lcom/jirbo/adcolony/AdColonyAd;->i:Lcom/jirbo/adcolony/n$a;

    iget-object v4, v4, Lcom/jirbo/adcolony/n$a;->v:Lcom/jirbo/adcolony/n$aa;

    iget-object v4, v4, Lcom/jirbo/adcolony/n$aa;->m:Lcom/jirbo/adcolony/n$g;

    iget-object v4, v4, Lcom/jirbo/adcolony/n$g;->j:Ljava/lang/String;

    iput-object v4, p0, Lcom/jirbo/adcolony/ae;->ab:Ljava/lang/String;

    sget-object v4, Lcom/jirbo/adcolony/a;->J:Lcom/jirbo/adcolony/AdColonyAd;

    iget-object v4, v4, Lcom/jirbo/adcolony/AdColonyAd;->i:Lcom/jirbo/adcolony/n$a;

    iget-object v4, v4, Lcom/jirbo/adcolony/n$a;->v:Lcom/jirbo/adcolony/n$aa;

    iget-object v4, v4, Lcom/jirbo/adcolony/n$aa;->m:Lcom/jirbo/adcolony/n$g;

    iget-object v4, v4, Lcom/jirbo/adcolony/n$g;->l:Ljava/lang/String;

    iput-object v4, p0, Lcom/jirbo/adcolony/ae;->Z:Ljava/lang/String;

    sget-object v4, Lcom/jirbo/adcolony/a;->J:Lcom/jirbo/adcolony/AdColonyAd;

    iget-object v4, v4, Lcom/jirbo/adcolony/AdColonyAd;->i:Lcom/jirbo/adcolony/n$a;

    iget-object v4, v4, Lcom/jirbo/adcolony/n$a;->v:Lcom/jirbo/adcolony/n$aa;

    iget-object v4, v4, Lcom/jirbo/adcolony/n$aa;->m:Lcom/jirbo/adcolony/n$g;

    iget-object v4, v4, Lcom/jirbo/adcolony/n$g;->o:Ljava/lang/String;

    iput-object v4, p0, Lcom/jirbo/adcolony/ae;->aa:Ljava/lang/String;

    sget-object v4, Lcom/jirbo/adcolony/a;->J:Lcom/jirbo/adcolony/AdColonyAd;

    iget-object v4, v4, Lcom/jirbo/adcolony/AdColonyAd;->i:Lcom/jirbo/adcolony/n$a;

    iget-object v4, v4, Lcom/jirbo/adcolony/n$a;->v:Lcom/jirbo/adcolony/n$aa;

    iget-object v4, v4, Lcom/jirbo/adcolony/n$aa;->m:Lcom/jirbo/adcolony/n$g;

    iget v4, v4, Lcom/jirbo/adcolony/n$g;->c:I

    iput v4, p0, Lcom/jirbo/adcolony/ae;->r:I

    const-string v4, "engagement_delay"

    invoke-static {v4}, Lcom/jirbo/adcolony/a;->h(Ljava/lang/String;)I

    move-result v4

    mul-int/lit16 v4, v4, 0x3e8

    iput v4, p0, Lcom/jirbo/adcolony/ae;->q:I

    iget-object v4, p0, Lcom/jirbo/adcolony/ae;->Z:Ljava/lang/String;

    const-string v7, ""

    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_9

    const-string v4, "Learn More"

    iput-object v4, p0, Lcom/jirbo/adcolony/ae;->Z:Ljava/lang/String;

    :cond_9
    iget-object v4, p0, Lcom/jirbo/adcolony/ae;->aa:Ljava/lang/String;

    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_a

    iput-boolean v3, p0, Lcom/jirbo/adcolony/ae;->G:Z

    :cond_a
    iget-boolean v4, p0, Lcom/jirbo/adcolony/ae;->G:Z

    if-eqz v4, :cond_b

    new-instance v4, Landroid/webkit/WebView;

    invoke-direct {v4, p1}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    iput-object v4, p0, Lcom/jirbo/adcolony/ae;->b:Landroid/webkit/WebView;

    invoke-virtual {v4, v2}, Landroid/webkit/WebView;->setBackgroundColor(I)V

    :cond_b
    iget-object p1, p0, Lcom/jirbo/adcolony/ae;->aq:Lcom/jirbo/adcolony/ADCImage;

    if-eqz p1, :cond_c

    iget-object p1, p0, Lcom/jirbo/adcolony/ae;->ar:Lcom/jirbo/adcolony/ADCImage;

    if-nez p1, :cond_d

    :cond_c
    iput-boolean v2, p0, Lcom/jirbo/adcolony/ae;->L:Z

    :cond_d
    iget-boolean p1, p0, Lcom/jirbo/adcolony/ae;->T:Z

    if-eqz p1, :cond_f

    new-instance p1, Lcom/jirbo/adcolony/ADCImage;

    const-string v4, "image_overlay_filepath"

    invoke-static {v4}, Lcom/jirbo/adcolony/a;->j(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {p1, v4}, Lcom/jirbo/adcolony/ADCImage;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lcom/jirbo/adcolony/ae;->at:Lcom/jirbo/adcolony/ADCImage;

    invoke-static {}, Lcom/jirbo/adcolony/AdColony;->isTablet()Z

    move-result p1

    if-eqz p1, :cond_e

    iget p1, p0, Lcom/jirbo/adcolony/ae;->r:I

    int-to-double v7, p1

    iget p1, p0, Lcom/jirbo/adcolony/ae;->x:F

    float-to-double v9, p1

    div-double/2addr v9, v0

    mul-double v7, v7, v9

    iget-object p1, p0, Lcom/jirbo/adcolony/ae;->at:Lcom/jirbo/adcolony/ADCImage;

    iget p1, p1, Lcom/jirbo/adcolony/ADCImage;->g:I

    int-to-double v0, p1

    div-double/2addr v7, v0

    goto :goto_1

    :cond_e
    iget p1, p0, Lcom/jirbo/adcolony/ae;->r:I

    int-to-double v0, p1

    iget p1, p0, Lcom/jirbo/adcolony/ae;->x:F

    float-to-double v7, p1

    const-wide/high16 v9, 0x3fe8000000000000L    # 0.75

    div-double/2addr v7, v9

    mul-double v0, v0, v7

    iget-object p1, p0, Lcom/jirbo/adcolony/ae;->at:Lcom/jirbo/adcolony/ADCImage;

    iget p1, p1, Lcom/jirbo/adcolony/ADCImage;->g:I

    int-to-double v7, p1

    div-double v7, v0, v7

    :goto_1
    iget-object p1, p0, Lcom/jirbo/adcolony/ae;->at:Lcom/jirbo/adcolony/ADCImage;

    invoke-virtual {p1, v7, v8}, Lcom/jirbo/adcolony/ADCImage;->a(D)V

    :cond_f
    sget-boolean p1, Lcom/jirbo/adcolony/ADCVideo;->d:Z

    if-eqz p1, :cond_10

    invoke-virtual {p0}, Lcom/jirbo/adcolony/ae;->e()V

    :cond_10
    iget-object p1, p0, Lcom/jirbo/adcolony/ae;->ae:Landroid/graphics/Paint;

    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p1, p0, Lcom/jirbo/adcolony/ae;->ag:Landroid/graphics/Paint;

    const/high16 v1, 0x41c00000    # 24.0f

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object p1, p0, Lcom/jirbo/adcolony/ae;->ag:Landroid/graphics/Paint;

    const/high16 v1, -0x1000000

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p1, p0, Lcom/jirbo/adcolony/ae;->af:Landroid/graphics/Paint;

    invoke-virtual {p1, v6}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p1, p0, Lcom/jirbo/adcolony/ae;->af:Landroid/graphics/Paint;

    const/high16 v1, 0x41a00000    # 20.0f

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object p1, p0, Lcom/jirbo/adcolony/ae;->af:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {p1, v4}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    iget-object p1, p0, Lcom/jirbo/adcolony/ae;->ah:Landroid/graphics/Paint;

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object p1, p0, Lcom/jirbo/adcolony/ae;->ah:Landroid/graphics/Paint;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-string v0, "setLayerType"

    new-array v1, v5, [Ljava/lang/Class;

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v4, v1, v2

    const-class v4, Landroid/graphics/Paint;

    aput-object v4, v1, v3

    invoke-virtual {p1, v0, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-array v1, v5, [Ljava/lang/Object;

    aput-object v0, v1, v2

    const/4 v0, 0x0

    aput-object v0, v1, v3

    invoke-virtual {p1, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method


# virtual methods
.method a(II)I
    .locals 2

    iget v0, p0, Lcom/jirbo/adcolony/ae;->g:I

    if-lt p1, v0, :cond_0

    add-int/lit8 v1, v0, 0x3e

    if-ge p1, v1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    add-int/lit8 v1, v0, 0x4e

    if-lt p1, v1, :cond_1

    add-int/lit16 v1, v0, 0x8c

    if-ge p1, v1, :cond_1

    const/4 p1, 0x2

    return p1

    :cond_1
    add-int/lit16 v1, v0, 0x9c

    if-lt p1, v1, :cond_2

    add-int/lit16 v1, v0, 0xda

    if-ge p1, v1, :cond_2

    const/4 p1, 0x3

    return p1

    :cond_2
    add-int/lit16 v1, v0, 0xea

    if-lt p1, v1, :cond_3

    add-int/lit16 v0, v0, 0x128

    if-ge p1, v0, :cond_3

    const/4 p1, 0x4

    return p1

    :cond_3
    iget-object v0, p0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget-object v0, v0, Lcom/jirbo/adcolony/ADCVideo;->E:Lcom/jirbo/adcolony/e;

    if-eqz v0, :cond_4

    iget-boolean v0, p0, Lcom/jirbo/adcolony/ae;->M:Z

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget-object v0, v0, Lcom/jirbo/adcolony/ADCVideo;->E:Lcom/jirbo/adcolony/e;

    invoke-virtual {v0}, Lcom/jirbo/adcolony/e;->getWidth()I

    move-result v0

    iget-object v1, p0, Lcom/jirbo/adcolony/ae;->ak:Lcom/jirbo/adcolony/ADCImage;

    iget v1, v1, Lcom/jirbo/adcolony/ADCImage;->f:I

    sub-int/2addr v0, v1

    if-lt p1, v0, :cond_4

    iget-object p1, p0, Lcom/jirbo/adcolony/ae;->ak:Lcom/jirbo/adcolony/ADCImage;

    iget p1, p1, Lcom/jirbo/adcolony/ADCImage;->g:I

    if-gt p2, p1, :cond_4

    const/16 p1, 0xa

    return p1

    :cond_4
    const/4 p1, 0x0

    return p1
.end method

.method public a()V
    .locals 17

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    invoke-virtual {v1}, Lcom/jirbo/adcolony/ADCVideo;->b()Z

    move-result v1

    iget-boolean v2, v0, Lcom/jirbo/adcolony/ae;->y:Z

    or-int/2addr v2, v1

    iput-boolean v2, v0, Lcom/jirbo/adcolony/ae;->y:Z

    iget-object v2, v0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget-object v2, v2, Lcom/jirbo/adcolony/ADCVideo;->E:Lcom/jirbo/adcolony/e;

    const/16 v3, 0x11

    if-eqz v2, :cond_1

    iget v2, v0, Lcom/jirbo/adcolony/ae;->s:I

    if-gtz v2, :cond_0

    iget-object v2, v0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget-object v2, v2, Lcom/jirbo/adcolony/ADCVideo;->E:Lcom/jirbo/adcolony/e;

    invoke-virtual {v2}, Lcom/jirbo/adcolony/e;->getDuration()I

    move-result v2

    iput v2, v0, Lcom/jirbo/adcolony/ae;->s:I

    :cond_0
    if-eqz v1, :cond_1

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    iget-object v4, v0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget v4, v4, Lcom/jirbo/adcolony/ADCVideo;->t:I

    iget-object v5, v0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget v5, v5, Lcom/jirbo/adcolony/ADCVideo;->u:I

    invoke-direct {v2, v4, v5, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v2}, Lcom/jirbo/adcolony/ae;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v2, v0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget-object v2, v2, Lcom/jirbo/adcolony/ADCVideo;->E:Lcom/jirbo/adcolony/e;

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    iget-object v5, v0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget v5, v5, Lcom/jirbo/adcolony/ADCVideo;->x:I

    iget-object v6, v0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget v6, v6, Lcom/jirbo/adcolony/ADCVideo;->y:I

    invoke-direct {v4, v5, v6, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v2, v4}, Lcom/jirbo/adcolony/e;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v2, 0x1

    iput-boolean v2, v0, Lcom/jirbo/adcolony/ae;->y:Z

    :cond_1
    iget-boolean v2, v0, Lcom/jirbo/adcolony/ae;->y:Z

    if-eqz v2, :cond_12

    const/4 v2, 0x0

    iput-boolean v2, v0, Lcom/jirbo/adcolony/ae;->y:Z

    iget-boolean v4, v0, Lcom/jirbo/adcolony/ae;->z:Z

    const-wide/high16 v5, 0x3ff0000000000000L    # 1.0

    if-eqz v4, :cond_8

    invoke-static {}, Lcom/jirbo/adcolony/AdColony;->activity()Landroid/app/Activity;

    move-result-object v4

    invoke-virtual {v4}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v7, v4, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v7, v7

    iget v8, v4, Landroid/util/DisplayMetrics;->xdpi:F

    div-float/2addr v7, v8

    iget v8, v4, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float v8, v8

    iget v9, v4, Landroid/util/DisplayMetrics;->ydpi:F

    div-float/2addr v8, v9

    mul-float v7, v7, v7

    mul-float v8, v8, v8

    add-float/2addr v7, v8

    float-to-double v7, v7

    invoke-static {v7, v8}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v7

    iget v9, v4, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v10, v4, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v11, v4, Landroid/util/DisplayMetrics;->heightPixels:I

    iget v4, v4, Landroid/util/DisplayMetrics;->heightPixels:I

    mul-int v4, v4, v11

    mul-int v9, v9, v10

    add-int/2addr v4, v9

    int-to-double v9, v4

    invoke-static {v9, v10}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v9

    div-double/2addr v9, v7

    const-wide v7, 0x4071800000000000L    # 280.0

    div-double/2addr v9, v7

    const-wide v7, 0x3fe6666666666666L    # 0.7

    cmpg-double v4, v9, v7

    if-gez v4, :cond_2

    move-wide v9, v7

    :cond_2
    iput-wide v9, v0, Lcom/jirbo/adcolony/ae;->f:D

    invoke-static {}, Lcom/jirbo/adcolony/AdColony;->isTablet()Z

    move-result v4

    if-nez v4, :cond_3

    iget-wide v9, v0, Lcom/jirbo/adcolony/ae;->f:D

    cmpl-double v4, v9, v7

    if-nez v4, :cond_3

    iput-wide v5, v0, Lcom/jirbo/adcolony/ae;->f:D

    :cond_3
    iget-wide v7, v0, Lcom/jirbo/adcolony/ae;->f:D

    const-wide/high16 v9, 0x4034000000000000L    # 20.0

    mul-double v11, v7, v9

    const/high16 v4, 0x41900000    # 18.0f

    const-wide/high16 v13, 0x4032000000000000L    # 18.0

    cmpg-double v15, v11, v13

    if-gez v15, :cond_4

    const/high16 v11, 0x41900000    # 18.0f

    goto :goto_0

    :cond_4
    mul-double v11, v7, v9

    double-to-float v11, v11

    :goto_0
    mul-double v15, v7, v9

    cmpg-double v12, v15, v13

    if-gez v12, :cond_5

    goto :goto_1

    :cond_5
    mul-double v7, v7, v9

    double-to-float v4, v7

    :goto_1
    iget-object v7, v0, Lcom/jirbo/adcolony/ae;->af:Landroid/graphics/Paint;

    invoke-virtual {v7, v11}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v7, v0, Lcom/jirbo/adcolony/ae;->ah:Landroid/graphics/Paint;

    invoke-virtual {v7, v11}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v7, v0, Lcom/jirbo/adcolony/ae;->ag:Landroid/graphics/Paint;

    invoke-virtual {v7, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-boolean v4, v0, Lcom/jirbo/adcolony/ae;->L:Z

    if-eqz v4, :cond_6

    iget-object v4, v0, Lcom/jirbo/adcolony/ae;->aq:Lcom/jirbo/adcolony/ADCImage;

    if-eqz v4, :cond_6

    iget-object v7, v0, Lcom/jirbo/adcolony/ae;->ar:Lcom/jirbo/adcolony/ADCImage;

    if-eqz v7, :cond_6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v8, v0, Lcom/jirbo/adcolony/ae;->Z:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v0, Lcom/jirbo/adcolony/ae;->aq:Lcom/jirbo/adcolony/ADCImage;

    iget v8, v8, Lcom/jirbo/adcolony/ADCImage;->f:I

    mul-int/lit8 v8, v8, 0x2

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Lcom/jirbo/adcolony/ae;->b(Ljava/lang/String;)I

    move-result v7

    iget-object v8, v0, Lcom/jirbo/adcolony/ae;->aq:Lcom/jirbo/adcolony/ADCImage;

    iget v8, v8, Lcom/jirbo/adcolony/ADCImage;->g:I

    invoke-virtual {v4, v7, v8}, Lcom/jirbo/adcolony/ADCImage;->a(II)V

    iget-object v4, v0, Lcom/jirbo/adcolony/ae;->ar:Lcom/jirbo/adcolony/ADCImage;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v8, v0, Lcom/jirbo/adcolony/ae;->Z:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v0, Lcom/jirbo/adcolony/ae;->ar:Lcom/jirbo/adcolony/ADCImage;

    iget v8, v8, Lcom/jirbo/adcolony/ADCImage;->f:I

    mul-int/lit8 v8, v8, 0x2

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Lcom/jirbo/adcolony/ae;->b(Ljava/lang/String;)I

    move-result v7

    iget-object v8, v0, Lcom/jirbo/adcolony/ae;->ar:Lcom/jirbo/adcolony/ADCImage;

    iget v8, v8, Lcom/jirbo/adcolony/ADCImage;->g:I

    invoke-virtual {v4, v7, v8}, Lcom/jirbo/adcolony/ADCImage;->a(II)V

    :cond_6
    iget-object v4, v0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget v4, v4, Lcom/jirbo/adcolony/ADCVideo;->t:I

    iget-object v7, v0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget v7, v7, Lcom/jirbo/adcolony/ADCVideo;->u:I

    if-le v4, v7, :cond_7

    iget-object v4, v0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget v4, v4, Lcom/jirbo/adcolony/ADCVideo;->u:I

    goto :goto_2

    :cond_7
    iget-object v4, v0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget v4, v4, Lcom/jirbo/adcolony/ADCVideo;->t:I

    :goto_2
    iput-boolean v2, v0, Lcom/jirbo/adcolony/ae;->z:Z

    :cond_8
    iget-boolean v4, v0, Lcom/jirbo/adcolony/ae;->Q:Z

    const-wide/high16 v7, 0x4084000000000000L    # 640.0

    if-eqz v4, :cond_b

    if-eqz v1, :cond_9

    iget-object v1, v0, Lcom/jirbo/adcolony/ae;->a:Landroid/webkit/WebView;

    if-eqz v1, :cond_9

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    iget-object v9, v0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget v9, v9, Lcom/jirbo/adcolony/ADCVideo;->t:I

    iget-object v10, v0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget v10, v10, Lcom/jirbo/adcolony/ADCVideo;->u:I

    iget v11, v0, Lcom/jirbo/adcolony/ae;->m:I

    sub-int/2addr v10, v11

    invoke-direct {v4, v9, v10, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v1, v4}, Landroid/webkit/WebView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_9
    iget-object v1, v0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget v1, v1, Lcom/jirbo/adcolony/ADCVideo;->y:I

    int-to-double v3, v1

    div-double/2addr v3, v7

    const-wide v9, 0x3feccccccccccccdL    # 0.9

    cmpg-double v1, v3, v9

    if-gez v1, :cond_a

    move-wide v3, v9

    goto :goto_3

    :cond_a
    iget-object v1, v0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget v1, v1, Lcom/jirbo/adcolony/ADCVideo;->y:I

    int-to-double v3, v1

    div-double/2addr v3, v7

    :goto_3
    iput-wide v3, v0, Lcom/jirbo/adcolony/ae;->e:D

    invoke-static {}, Lcom/jirbo/adcolony/AdColony;->isTablet()Z

    move-result v1

    if-nez v1, :cond_b

    iget-wide v3, v0, Lcom/jirbo/adcolony/ae;->e:D

    cmpl-double v1, v3, v9

    if-nez v1, :cond_b

    const-wide v3, 0x3ff3333333333333L    # 1.2

    iput-wide v3, v0, Lcom/jirbo/adcolony/ae;->e:D

    :cond_b
    iget-boolean v1, v0, Lcom/jirbo/adcolony/ae;->N:Z

    if-eqz v1, :cond_f

    iget v1, v0, Lcom/jirbo/adcolony/ae;->n:I

    iget v3, v0, Lcom/jirbo/adcolony/ae;->o:I

    div-int/2addr v1, v3

    int-to-double v3, v1

    iget-object v1, v0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget v1, v1, Lcom/jirbo/adcolony/ADCVideo;->t:I

    int-to-double v9, v1

    div-double/2addr v9, v3

    iget-object v1, v0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget v1, v1, Lcom/jirbo/adcolony/ADCVideo;->u:I

    int-to-double v11, v1

    div-double/2addr v11, v5

    cmpl-double v1, v9, v11

    if-lez v1, :cond_c

    iget-object v1, v0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget v1, v1, Lcom/jirbo/adcolony/ADCVideo;->u:I

    int-to-double v9, v1

    div-double/2addr v9, v5

    goto :goto_4

    :cond_c
    iget-object v1, v0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget v1, v1, Lcom/jirbo/adcolony/ADCVideo;->t:I

    int-to-double v9, v1

    div-double/2addr v9, v3

    :goto_4
    iget-object v1, v0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    mul-double v3, v3, v9

    double-to-int v3, v3

    iput v3, v1, Lcom/jirbo/adcolony/ADCVideo;->x:I

    iget-object v1, v0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    mul-double v9, v9, v5

    double-to-int v3, v9

    iput v3, v1, Lcom/jirbo/adcolony/ADCVideo;->y:I

    iget-object v1, v0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget v1, v1, Lcom/jirbo/adcolony/ADCVideo;->t:I

    iget-object v3, v0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget v3, v3, Lcom/jirbo/adcolony/ADCVideo;->u:I

    if-le v1, v3, :cond_d

    iget-object v1, v0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget v1, v1, Lcom/jirbo/adcolony/ADCVideo;->y:I

    int-to-double v3, v1

    div-double/2addr v3, v7

    goto :goto_5

    :cond_d
    iget-object v1, v0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget v1, v1, Lcom/jirbo/adcolony/ADCVideo;->y:I

    int-to-double v3, v1

    const-wide/high16 v5, 0x408e000000000000L    # 960.0

    div-double/2addr v3, v5

    :goto_5
    iput-wide v3, v0, Lcom/jirbo/adcolony/ae;->e:D

    iget-object v1, v0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget v1, v1, Lcom/jirbo/adcolony/ADCVideo;->t:I

    int-to-double v3, v1

    iget v1, v0, Lcom/jirbo/adcolony/ae;->n:I

    int-to-double v5, v1

    div-double/2addr v3, v5

    iget-object v1, v0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget v1, v1, Lcom/jirbo/adcolony/ADCVideo;->u:I

    int-to-double v5, v1

    iget v1, v0, Lcom/jirbo/adcolony/ae;->o:I

    int-to-double v7, v1

    div-double/2addr v5, v7

    cmpl-double v1, v3, v5

    if-lez v1, :cond_e

    iget-object v1, v0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget v1, v1, Lcom/jirbo/adcolony/ADCVideo;->u:I

    int-to-double v3, v1

    iget v1, v0, Lcom/jirbo/adcolony/ae;->o:I

    goto :goto_6

    :cond_e
    iget-object v1, v0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget v1, v1, Lcom/jirbo/adcolony/ADCVideo;->t:I

    int-to-double v3, v1

    iget v1, v0, Lcom/jirbo/adcolony/ae;->n:I

    :goto_6
    int-to-double v5, v1

    div-double/2addr v3, v5

    iget-object v1, v0, Lcom/jirbo/adcolony/ae;->aj:Lcom/jirbo/adcolony/ADCImage;

    invoke-virtual {v1, v3, v4}, Lcom/jirbo/adcolony/ADCImage;->a(D)V

    iget-object v1, v0, Lcom/jirbo/adcolony/ae;->aj:Lcom/jirbo/adcolony/ADCImage;

    iget-object v3, v0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget v3, v3, Lcom/jirbo/adcolony/ADCVideo;->t:I

    iget-object v4, v0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget v4, v4, Lcom/jirbo/adcolony/ADCVideo;->u:I

    invoke-virtual {v1, v3, v4}, Lcom/jirbo/adcolony/ADCImage;->d(II)V

    :cond_f
    iget-boolean v1, v0, Lcom/jirbo/adcolony/ae;->L:Z

    if-eqz v1, :cond_11

    iget-object v1, v0, Lcom/jirbo/adcolony/ae;->aq:Lcom/jirbo/adcolony/ADCImage;

    if-eqz v1, :cond_11

    iget-object v3, v0, Lcom/jirbo/adcolony/ae;->ar:Lcom/jirbo/adcolony/ADCImage;

    if-eqz v3, :cond_11

    if-eqz v1, :cond_10

    if-eqz v3, :cond_10

    iget-object v1, v1, Lcom/jirbo/adcolony/ADCImage;->b:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_10

    iget-object v1, v0, Lcom/jirbo/adcolony/ae;->ar:Lcom/jirbo/adcolony/ADCImage;

    iget-object v1, v1, Lcom/jirbo/adcolony/ADCImage;->b:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_10

    iget-object v1, v0, Lcom/jirbo/adcolony/ae;->aq:Lcom/jirbo/adcolony/ADCImage;

    iget-object v1, v1, Lcom/jirbo/adcolony/ADCImage;->b:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    int-to-double v1, v1

    iget-wide v3, v0, Lcom/jirbo/adcolony/ae;->f:D

    mul-double v1, v1, v3

    double-to-int v1, v1

    iget-object v2, v0, Lcom/jirbo/adcolony/ae;->ar:Lcom/jirbo/adcolony/ADCImage;

    iget-object v2, v2, Lcom/jirbo/adcolony/ADCImage;->b:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-double v2, v2

    iget-wide v4, v0, Lcom/jirbo/adcolony/ae;->f:D

    mul-double v2, v2, v4

    double-to-int v2, v2

    iget-object v3, v0, Lcom/jirbo/adcolony/ae;->aq:Lcom/jirbo/adcolony/ADCImage;

    iget v4, v3, Lcom/jirbo/adcolony/ADCImage;->f:I

    invoke-virtual {v3, v4, v1}, Lcom/jirbo/adcolony/ADCImage;->b(II)V

    iget-object v1, v0, Lcom/jirbo/adcolony/ae;->ar:Lcom/jirbo/adcolony/ADCImage;

    iget v3, v1, Lcom/jirbo/adcolony/ADCImage;->f:I

    invoke-virtual {v1, v3, v2}, Lcom/jirbo/adcolony/ADCImage;->b(II)V

    goto :goto_7

    :cond_10
    iput-boolean v2, v0, Lcom/jirbo/adcolony/ae;->L:Z

    :cond_11
    :goto_7
    iget-boolean v1, v0, Lcom/jirbo/adcolony/ae;->M:Z

    if-eqz v1, :cond_12

    iget-object v1, v0, Lcom/jirbo/adcolony/ae;->ak:Lcom/jirbo/adcolony/ADCImage;

    iget-wide v2, v0, Lcom/jirbo/adcolony/ae;->f:D

    invoke-virtual {v1, v2, v3}, Lcom/jirbo/adcolony/ADCImage;->a(D)V

    iget-object v1, v0, Lcom/jirbo/adcolony/ae;->al:Lcom/jirbo/adcolony/ADCImage;

    iget-wide v2, v0, Lcom/jirbo/adcolony/ae;->f:D

    invoke-virtual {v1, v2, v3}, Lcom/jirbo/adcolony/ADCImage;->a(D)V

    :cond_12
    return-void
.end method

.method a(I)V
    .locals 9

    const/4 v0, 0x1

    :try_start_0
    iget-boolean v1, p0, Lcom/jirbo/adcolony/ae;->C:Z

    const/16 v2, 0xa

    if-nez v1, :cond_0

    if-ne p1, v2, :cond_a

    :cond_0
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/jirbo/adcolony/ae;->C:Z
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v3, "android.intent.action.VIEW"

    const-string v4, "amzn:"

    const-string v5, "market:"

    const-string v6, "}"

    const-string v7, "{\"ad_slot\":"

    if-eq p1, v0, :cond_7

    const/4 v8, 0x2

    if-eq p1, v8, :cond_4

    const/4 v3, 0x3

    if-eq p1, v3, :cond_3

    const/4 v3, 0x4

    if-eq p1, v3, :cond_2

    if-eq p1, v2, :cond_1

    :try_start_1
    iput v1, p0, Lcom/jirbo/adcolony/ae;->t:I

    goto/16 :goto_4

    :cond_1
    iput v1, p0, Lcom/jirbo/adcolony/ae;->t:I

    invoke-virtual {p0}, Lcom/jirbo/adcolony/ae;->g()V

    goto/16 :goto_4

    :cond_2
    iput v1, p0, Lcom/jirbo/adcolony/ae;->t:I

    iget-object p1, p0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget-object p1, p1, Lcom/jirbo/adcolony/ADCVideo;->E:Lcom/jirbo/adcolony/e;

    invoke-virtual {p1}, Lcom/jirbo/adcolony/e;->a()V

    invoke-virtual {p0}, Lcom/jirbo/adcolony/ae;->f()V

    goto/16 :goto_4

    :cond_3
    iput v1, p0, Lcom/jirbo/adcolony/ae;->t:I

    invoke-virtual {p0}, Lcom/jirbo/adcolony/ae;->h()V

    invoke-virtual {p0}, Lcom/jirbo/adcolony/ae;->invalidate()V

    goto/16 :goto_4

    :cond_4
    iput v1, p0, Lcom/jirbo/adcolony/ae;->t:I

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "download"

    sget-object v2, Lcom/jirbo/adcolony/a;->J:Lcom/jirbo/adcolony/AdColonyAd;

    iget-object v2, v2, Lcom/jirbo/adcolony/AdColonyAd;->h:Lcom/jirbo/adcolony/n$ab;

    iget-object v2, v2, Lcom/jirbo/adcolony/n$ab;->k:Lcom/jirbo/adcolony/ag;

    iget v2, v2, Lcom/jirbo/adcolony/ag;->c:I

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object v2, p0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget-object v2, v2, Lcom/jirbo/adcolony/ADCVideo;->G:Lcom/jirbo/adcolony/AdColonyAd;

    invoke-static {v1, p1, v2}, Lcom/jirbo/adcolony/a;->a(Ljava/lang/String;Ljava/lang/String;Lcom/jirbo/adcolony/AdColonyAd;)V

    const-string p1, "download_url"

    invoke-static {p1}, Lcom/jirbo/adcolony/a;->j(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    sget-object v1, Lcom/jirbo/adcolony/l;->b:Lcom/jirbo/adcolony/l;

    const-string v2, "DOWNLOAD "

    invoke-virtual {v1, v2}, Lcom/jirbo/adcolony/l;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/l;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    invoke-virtual {p1, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_6

    invoke-virtual {p1, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5

    goto :goto_1

    :cond_5
    sput-object p1, Lcom/jirbo/adcolony/AdColonyBrowser;->url:Ljava/lang/String;

    iget-object p1, p0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    new-instance v1, Landroid/content/Intent;

    iget-object v2, p0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    const-class v3, Lcom/jirbo/adcolony/AdColonyBrowser;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    :goto_0
    invoke-virtual {p1, v1}, Lcom/jirbo/adcolony/ADCVideo;->startActivity(Landroid/content/Intent;)V

    goto :goto_4

    :cond_6
    :goto_1
    iget-object v1, p0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    new-instance v2, Landroid/content/Intent;

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-direct {v2, v3, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    :goto_2
    invoke-virtual {v1, v2}, Lcom/jirbo/adcolony/ADCVideo;->startActivity(Landroid/content/Intent;)V

    goto :goto_4

    :cond_7
    iput v1, p0, Lcom/jirbo/adcolony/ae;->t:I

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "info"

    sget-object v2, Lcom/jirbo/adcolony/a;->J:Lcom/jirbo/adcolony/AdColonyAd;

    iget-object v2, v2, Lcom/jirbo/adcolony/AdColonyAd;->h:Lcom/jirbo/adcolony/n$ab;

    iget-object v2, v2, Lcom/jirbo/adcolony/n$ab;->k:Lcom/jirbo/adcolony/ag;

    iget v2, v2, Lcom/jirbo/adcolony/ag;->c:I

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object v2, p0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget-object v2, v2, Lcom/jirbo/adcolony/ADCVideo;->G:Lcom/jirbo/adcolony/AdColonyAd;

    invoke-static {v1, p1, v2}, Lcom/jirbo/adcolony/a;->a(Ljava/lang/String;Ljava/lang/String;Lcom/jirbo/adcolony/AdColonyAd;)V

    const-string p1, "info_url"

    invoke-static {p1}, Lcom/jirbo/adcolony/a;->j(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    sget-object v1, Lcom/jirbo/adcolony/l;->b:Lcom/jirbo/adcolony/l;

    const-string v2, "INFO "

    invoke-virtual {v1, v2}, Lcom/jirbo/adcolony/l;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/l;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    invoke-virtual {p1, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_9

    invoke-virtual {p1, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_8

    goto :goto_3

    :cond_8
    sput-object p1, Lcom/jirbo/adcolony/AdColonyBrowser;->url:Ljava/lang/String;

    iget-object p1, p0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    new-instance v1, Landroid/content/Intent;

    iget-object v2, p0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    const-class v3, Lcom/jirbo/adcolony/AdColonyBrowser;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    goto :goto_0

    :cond_9
    :goto_3
    iget-object v1, p0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    new-instance v2, Landroid/content/Intent;

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-direct {v2, v3, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    goto :goto_2

    :goto_4
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    new-instance v1, Lcom/jirbo/adcolony/ae$1;

    invoke-direct {v1, p0}, Lcom/jirbo/adcolony/ae$1;-><init>(Lcom/jirbo/adcolony/ae;)V

    const-wide/16 v2, 0x5dc

    invoke-virtual {p1, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0

    return-void

    :catch_0
    iput-boolean v0, p0, Lcom/jirbo/adcolony/ae;->C:Z

    :cond_a
    return-void
.end method

.method a(Ljava/lang/String;)V
    .locals 2

    iget-boolean v0, p0, Lcom/jirbo/adcolony/ae;->N:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/jirbo/adcolony/ae;->a:Landroid/webkit/WebView;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/jirbo/adcolony/ae;->a:Landroid/webkit/WebView;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    :cond_1
    :goto_0
    return-void
.end method

.method a(Z)V
    .locals 1

    iget-boolean v0, p0, Lcom/jirbo/adcolony/ae;->N:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    if-eqz p1, :cond_1

    const-string p1, "adc_bridge.fireChangeEvent({viewable:true});"

    :goto_0
    invoke-virtual {p0, p1}, Lcom/jirbo/adcolony/ae;->a(Ljava/lang/String;)V

    return-void

    :cond_1
    const-string p1, "adc_bridge.fireChangeEvent({viewable:false});"

    goto :goto_0
.end method

.method public a(Lcom/jirbo/adcolony/ADCImage;II)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    invoke-virtual {p1}, Lcom/jirbo/adcolony/ADCImage;->c()I

    move-result v1

    iget v2, p1, Lcom/jirbo/adcolony/ADCImage;->f:I

    add-int/2addr v1, v2

    add-int/lit8 v1, v1, 0x8

    if-ge p2, v1, :cond_1

    invoke-virtual {p1}, Lcom/jirbo/adcolony/ADCImage;->c()I

    move-result v1

    add-int/lit8 v1, v1, -0x8

    if-le p2, v1, :cond_1

    invoke-virtual {p1}, Lcom/jirbo/adcolony/ADCImage;->d()I

    move-result p2

    iget v1, p1, Lcom/jirbo/adcolony/ADCImage;->g:I

    add-int/2addr p2, v1

    add-int/lit8 p2, p2, 0x8

    if-ge p3, p2, :cond_1

    invoke-virtual {p1}, Lcom/jirbo/adcolony/ADCImage;->d()I

    move-result p1

    add-int/lit8 p1, p1, -0x8

    if-le p3, p1, :cond_1

    const/4 p1, 0x1

    return p1

    :cond_1
    return v0
.end method

.method b(Ljava/lang/String;)I
    .locals 3

    iget-object v0, p0, Lcom/jirbo/adcolony/ae;->ag:Landroid/graphics/Paint;

    sget-object v1, Lcom/jirbo/adcolony/ae;->ay:[F

    invoke-virtual {v0, p1, v1}, Landroid/graphics/Paint;->getTextWidths(Ljava/lang/String;[F)I

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p1, :cond_0

    sget-object v2, Lcom/jirbo/adcolony/ae;->ay:[F

    aget v2, v2, v1

    add-float/2addr v0, v2

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    float-to-int p1, v0

    return p1
.end method

.method b()V
    .locals 8

    new-instance v0, Landroid/webkit/WebView;

    iget-object v1, p0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    invoke-direct {v0, v1}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/jirbo/adcolony/ae;->a:Landroid/webkit/WebView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setFocusable(Z)V

    iget-object v0, p0, Lcom/jirbo/adcolony/ae;->a:Landroid/webkit/WebView;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/webkit/WebView;->setHorizontalScrollBarEnabled(Z)V

    iget-object v0, p0, Lcom/jirbo/adcolony/ae;->a:Landroid/webkit/WebView;

    invoke-virtual {v0, v2}, Landroid/webkit/WebView;->setVerticalScrollBarEnabled(Z)V

    iget-object v0, p0, Lcom/jirbo/adcolony/ae;->a:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    sget-object v3, Landroid/webkit/WebSettings$PluginState;->ON_DEMAND:Landroid/webkit/WebSettings$PluginState;

    invoke-virtual {v0, v3}, Landroid/webkit/WebSettings;->setPluginState(Landroid/webkit/WebSettings$PluginState;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setBuiltInZoomControls(Z)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setGeolocationEnabled(Z)V

    iget-object v0, p0, Lcom/jirbo/adcolony/ae;->a:Landroid/webkit/WebView;

    new-instance v3, Lcom/jirbo/adcolony/ae$3;

    invoke-direct {v3, p0}, Lcom/jirbo/adcolony/ae$3;-><init>(Lcom/jirbo/adcolony/ae;)V

    invoke-virtual {v0, v3}, Landroid/webkit/WebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    iget-object v0, p0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    new-instance v3, Landroid/widget/FrameLayout;

    iget-object v4, p0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    invoke-direct {v3, v4}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v3, v0, Lcom/jirbo/adcolony/ADCVideo;->O:Landroid/widget/FrameLayout;

    const-string v0, "hardware_acceleration_disabled"

    invoke-static {v0}, Lcom/jirbo/adcolony/a;->i(Ljava/lang/String;)Z

    move-result v0

    const/4 v3, 0x0

    if-eqz v0, :cond_0

    :try_start_0
    iget-object v0, p0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget-object v0, v0, Lcom/jirbo/adcolony/ADCVideo;->O:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v4, "setLayerType"

    const/4 v5, 0x2

    new-array v6, v5, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v7, v6, v2

    const-class v7, Landroid/graphics/Paint;

    aput-object v7, v6, v1

    invoke-virtual {v0, v4, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iget-object v4, p0, Lcom/jirbo/adcolony/ae;->a:Landroid/webkit/WebView;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    new-array v5, v5, [Ljava/lang/Object;

    aput-object v6, v5, v2

    aput-object v3, v5, v1

    invoke-virtual {v0, v4, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    new-instance v0, Lcom/jirbo/adcolony/m;

    iget-object v1, p0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget-object v2, p0, Lcom/jirbo/adcolony/ae;->a:Landroid/webkit/WebView;

    invoke-direct {v0, v1, v2, v1}, Lcom/jirbo/adcolony/m;-><init>(Lcom/jirbo/adcolony/ADCVideo;Landroid/webkit/WebView;Landroid/app/Activity;)V

    iput-object v0, p0, Lcom/jirbo/adcolony/ae;->aw:Lcom/jirbo/adcolony/m;

    new-instance v0, Lcom/jirbo/adcolony/ae$4;

    invoke-direct {v0, p0}, Lcom/jirbo/adcolony/ae$4;-><init>(Lcom/jirbo/adcolony/ae;)V

    iget-object v1, p0, Lcom/jirbo/adcolony/ae;->a:Landroid/webkit/WebView;

    invoke-virtual {v1, v0}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    sget-object v0, Lcom/jirbo/adcolony/a;->T:Ljava/lang/String;

    const-string v1, "<"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/jirbo/adcolony/ae;->a:Landroid/webkit/WebView;

    sget-object v1, Lcom/jirbo/adcolony/a;->T:Ljava/lang/String;

    const-string v2, "text/html; charset=UTF-8"

    invoke-virtual {v0, v1, v2, v3}, Landroid/webkit/WebView;->loadData(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/jirbo/adcolony/ae;->a:Landroid/webkit/WebView;

    sget-object v1, Lcom/jirbo/adcolony/a;->T:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    :goto_0
    sget-object v0, Lcom/jirbo/adcolony/a;->U:Ljava/lang/String;

    const-string v1, ""

    invoke-static {v0, v1}, Lcom/jirbo/adcolony/ab;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/jirbo/adcolony/l;->a:Lcom/jirbo/adcolony/l;

    const-string v2, "Injecting mraid"

    invoke-virtual {v1, v2}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    invoke-virtual {p0, v0}, Lcom/jirbo/adcolony/ae;->a(Ljava/lang/String;)V

    sget-boolean v0, Lcom/jirbo/adcolony/a;->m:Z

    if-eqz v0, :cond_2

    const-string v0, "true"

    goto :goto_1

    :cond_2
    const-string v0, "false"

    :goto_1
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "var is_tablet="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ";"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/jirbo/adcolony/ae;->a(Ljava/lang/String;)V

    sget-boolean v0, Lcom/jirbo/adcolony/a;->m:Z

    if-eqz v0, :cond_3

    const-string v0, "tablet"

    goto :goto_2

    :cond_3
    const-string v0, "phone"

    :goto_2
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "adc_bridge.adc_version=\'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Lcom/jirbo/adcolony/a;->W:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/jirbo/adcolony/ae;->a(Ljava/lang/String;)V

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "adc_bridge.os_version=\'"

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Lcom/jirbo/adcolony/a;->V:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/jirbo/adcolony/ae;->a(Ljava/lang/String;)V

    const-string v1, "adc_bridge.os_name=\'android\'"

    invoke-virtual {p0, v1}, Lcom/jirbo/adcolony/ae;->a(Ljava/lang/String;)V

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "adc_bridge.device_type=\'"

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/jirbo/adcolony/ae;->a(Ljava/lang/String;)V

    const-string v0, "adc_bridge.fireChangeEvent({state:\'default\'});"

    invoke-virtual {p0, v0}, Lcom/jirbo/adcolony/ae;->a(Ljava/lang/String;)V

    const-string v0, "adc_bridge.fireReadyEvent()"

    invoke-virtual {p0, v0}, Lcom/jirbo/adcolony/ae;->a(Ljava/lang/String;)V

    return-void
.end method

.method b(I)V
    .locals 0

    iput p1, p0, Lcom/jirbo/adcolony/ae;->h:I

    if-gez p1, :cond_0

    const/4 p1, 0x0

    iput p1, p0, Lcom/jirbo/adcolony/ae;->h:I

    :cond_0
    return-void
.end method

.method b(Z)V
    .locals 0

    return-void
.end method

.method public c()V
    .locals 5

    sget-object v0, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    sget-boolean v1, Lcom/jirbo/adcolony/ADCVideo;->e:Z

    iget-object v2, p0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget-object v2, v2, Lcom/jirbo/adcolony/ADCVideo;->G:Lcom/jirbo/adcolony/AdColonyAd;

    invoke-virtual {v0, v1, v2}, Lcom/jirbo/adcolony/d;->a(ZLcom/jirbo/adcolony/AdColonyAd;)V

    iget-boolean v0, p0, Lcom/jirbo/adcolony/ae;->Q:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/jirbo/adcolony/ae;->D:Z

    if-eqz v0, :cond_0

    sget-boolean v0, Lcom/jirbo/adcolony/a;->R:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget-object v0, v0, Lcom/jirbo/adcolony/ADCVideo;->N:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/jirbo/adcolony/ae;->c:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    new-instance v1, Lcom/jirbo/adcolony/ae$5;

    invoke-direct {v1, p0}, Lcom/jirbo/adcolony/ae$5;-><init>(Lcom/jirbo/adcolony/ae;)V

    sget v2, Lcom/jirbo/adcolony/a;->S:I

    mul-int/lit16 v2, v2, 0x3e8

    int-to-long v2, v2

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    sget-boolean v0, Lcom/jirbo/adcolony/a;->P:Z

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/jirbo/adcolony/ae;->f()V

    :cond_1
    const-string v0, "card_shown"

    iget-object v1, p0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget-object v1, v1, Lcom/jirbo/adcolony/ADCVideo;->G:Lcom/jirbo/adcolony/AdColonyAd;

    invoke-static {v0, v1}, Lcom/jirbo/adcolony/a;->a(Ljava/lang/String;Lcom/jirbo/adcolony/AdColonyAd;)V

    iget-object v0, p0, Lcom/jirbo/adcolony/ae;->aI:Lcom/jirbo/adcolony/ae$b;

    monitor-enter v0

    const/4 v1, 0x0

    :try_start_0
    iput-object v1, p0, Lcom/jirbo/adcolony/ae;->ad:Lcom/jirbo/adcolony/ab$b;

    sget-object v1, Lcom/jirbo/adcolony/a;->J:Lcom/jirbo/adcolony/AdColonyAd;

    iget-object v1, v1, Lcom/jirbo/adcolony/AdColonyAd;->i:Lcom/jirbo/adcolony/n$a;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$a;->u:Lcom/jirbo/adcolony/n$h;

    iget-boolean v1, v1, Lcom/jirbo/adcolony/n$h;->e:Z

    if-eqz v1, :cond_2

    new-instance v1, Lcom/jirbo/adcolony/ab$b;

    sget-object v2, Lcom/jirbo/adcolony/a;->J:Lcom/jirbo/adcolony/AdColonyAd;

    iget-object v2, v2, Lcom/jirbo/adcolony/AdColonyAd;->i:Lcom/jirbo/adcolony/n$a;

    iget-object v2, v2, Lcom/jirbo/adcolony/n$a;->u:Lcom/jirbo/adcolony/n$h;

    iget-wide v2, v2, Lcom/jirbo/adcolony/n$h;->g:D

    invoke-direct {v1, v2, v3}, Lcom/jirbo/adcolony/ab$b;-><init>(D)V

    iput-object v1, p0, Lcom/jirbo/adcolony/ae;->ad:Lcom/jirbo/adcolony/ab$b;

    :cond_2
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-boolean v0, p0, Lcom/jirbo/adcolony/ae;->Q:Z

    if-eqz v0, :cond_3

    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    new-instance v1, Landroid/view/View;

    iget-object v2, p0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    invoke-direct {v1, v2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v2, Lcom/jirbo/adcolony/ae$6;

    invoke-direct {v2, p0, v1}, Lcom/jirbo/adcolony/ae$6;-><init>(Lcom/jirbo/adcolony/ae;Landroid/view/View;)V

    const/high16 v3, -0x1000000

    invoke-virtual {v1, v3}, Landroid/view/View;->setBackgroundColor(I)V

    iget-object v3, p0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget-object v3, v3, Lcom/jirbo/adcolony/ADCVideo;->N:Landroid/widget/FrameLayout;

    invoke-virtual {v3, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    const-wide/16 v3, 0x1f4

    invoke-virtual {v0, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    iget-object v0, p0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget-object v0, v0, Lcom/jirbo/adcolony/ADCVideo;->O:Landroid/widget/FrameLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    :cond_3
    iget-object v0, p0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iput-wide v1, v0, Lcom/jirbo/adcolony/ADCVideo;->r:J

    invoke-virtual {p0}, Lcom/jirbo/adcolony/ae;->e()V

    return-void

    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method c(Z)V
    .locals 2

    const/4 v0, 0x1

    sput-boolean v0, Lcom/jirbo/adcolony/a;->D:Z

    sget-object v1, Lcom/jirbo/adcolony/a;->J:Lcom/jirbo/adcolony/AdColonyAd;

    invoke-virtual {v1}, Lcom/jirbo/adcolony/AdColonyAd;->b()Z

    move-result v1

    if-eqz v1, :cond_0

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget-object p1, p1, Lcom/jirbo/adcolony/ADCVideo;->E:Lcom/jirbo/adcolony/e;

    invoke-virtual {p1}, Lcom/jirbo/adcolony/e;->getCurrentPosition()I

    move-result p1

    sput p1, Lcom/jirbo/adcolony/ADCVideo;->a:I

    new-instance p1, Lcom/jirbo/adcolony/w;

    iget-object v0, p0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    sget-object v1, Lcom/jirbo/adcolony/a;->J:Lcom/jirbo/adcolony/AdColonyAd;

    check-cast v1, Lcom/jirbo/adcolony/AdColonyV4VCAd;

    invoke-direct {p1, v0, v1}, Lcom/jirbo/adcolony/w;-><init>(Lcom/jirbo/adcolony/ADCVideo;Lcom/jirbo/adcolony/AdColonyV4VCAd;)V

    sput-object p1, Lcom/jirbo/adcolony/w;->I:Lcom/jirbo/adcolony/w;

    return-void

    :cond_0
    const/4 p1, 0x0

    :goto_0
    sget-object v1, Lcom/jirbo/adcolony/a;->ag:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge p1, v1, :cond_2

    sget-object v1, Lcom/jirbo/adcolony/a;->ag:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_1

    sget-object v1, Lcom/jirbo/adcolony/a;->ag:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/jirbo/adcolony/AdColonyNativeAdView;

    invoke-virtual {v1}, Lcom/jirbo/adcolony/AdColonyNativeAdView;->a()V

    :cond_1
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_2
    iget-object p1, p0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    invoke-virtual {p1}, Lcom/jirbo/adcolony/ADCVideo;->finish()V

    sget-object p1, Lcom/jirbo/adcolony/a;->M:Lcom/jirbo/adcolony/a$a;

    iget-object v1, p0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget-object v1, v1, Lcom/jirbo/adcolony/ADCVideo;->G:Lcom/jirbo/adcolony/AdColonyAd;

    invoke-virtual {p1, v1}, Lcom/jirbo/adcolony/a$a;->b(Lcom/jirbo/adcolony/AdColonyAd;)V

    sput-boolean v0, Lcom/jirbo/adcolony/a;->aa:Z

    sput-boolean v0, Lcom/jirbo/adcolony/AdColonyBrowser;->A:Z

    return-void
.end method

.method d()V
    .locals 2

    iget-object v0, p0, Lcom/jirbo/adcolony/ae;->a:Landroid/webkit/WebView;

    sget-object v1, Lcom/jirbo/adcolony/a;->T:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    sget-object v0, Lcom/jirbo/adcolony/l;->a:Lcom/jirbo/adcolony/l;

    const-string v1, "Loading - end card url = "

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->a(Ljava/lang/String;)Lcom/jirbo/adcolony/l;

    move-result-object v0

    sget-object v1, Lcom/jirbo/adcolony/a;->T:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    return-void
.end method

.method e()V
    .locals 4

    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    new-instance v1, Lcom/jirbo/adcolony/ae$7;

    invoke-direct {v1, p0}, Lcom/jirbo/adcolony/ae$7;-><init>(Lcom/jirbo/adcolony/ae;)V

    const-wide/16 v2, 0x12c

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    iget-object v0, p0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget-boolean v0, v0, Lcom/jirbo/adcolony/ADCVideo;->J:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget-object v0, v0, Lcom/jirbo/adcolony/ADCVideo;->H:Lcom/immersion/hapticmediasdk/HapticContentSDK;

    invoke-virtual {v0}, Lcom/immersion/hapticmediasdk/HapticContentSDK;->stop()I

    :cond_0
    const/4 v0, 0x1

    sput-boolean v0, Lcom/jirbo/adcolony/ADCVideo;->d:Z

    iget-object v0, p0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget-object v0, v0, Lcom/jirbo/adcolony/ADCVideo;->E:Lcom/jirbo/adcolony/e;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget-object v0, v0, Lcom/jirbo/adcolony/ADCVideo;->E:Lcom/jirbo/adcolony/e;

    invoke-virtual {v0}, Lcom/jirbo/adcolony/e;->a()V

    :cond_1
    const/4 v0, 0x0

    sput-object v0, Lcom/jirbo/adcolony/w;->I:Lcom/jirbo/adcolony/w;

    invoke-virtual {p0}, Lcom/jirbo/adcolony/ae;->invalidate()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/jirbo/adcolony/ae;->I:Z

    invoke-virtual {p0}, Lcom/jirbo/adcolony/ae;->invalidate()V

    return-void
.end method

.method f()V
    .locals 8

    iget-object v0, p0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    if-eqz v0, :cond_4

    iget-boolean v1, p0, Lcom/jirbo/adcolony/ae;->Q:Z

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/jirbo/adcolony/ae;->a:Landroid/webkit/WebView;

    if-eqz v1, :cond_4

    iget-object v0, v0, Lcom/jirbo/adcolony/ADCVideo;->O:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget-object v0, v0, Lcom/jirbo/adcolony/ADCVideo;->N:Landroid/widget/FrameLayout;

    if-nez v0, :cond_0

    goto :goto_2

    :cond_0
    const/4 v0, 0x1

    sput-boolean v0, Lcom/jirbo/adcolony/a;->D:Z

    iget-object v1, p0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, v1, Lcom/jirbo/adcolony/ADCVideo;->s:J

    iget-object v1, p0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget-wide v2, v1, Lcom/jirbo/adcolony/ADCVideo;->q:D

    iget-object v4, p0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget-wide v4, v4, Lcom/jirbo/adcolony/ADCVideo;->s:J

    iget-object v6, p0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget-wide v6, v6, Lcom/jirbo/adcolony/ADCVideo;->r:J

    sub-long/2addr v4, v6

    long-to-double v4, v4

    const-wide v6, 0x408f400000000000L    # 1000.0

    div-double/2addr v4, v6

    add-double/2addr v2, v4

    iput-wide v2, v1, Lcom/jirbo/adcolony/ADCVideo;->q:D

    sput-boolean v0, Lcom/jirbo/adcolony/a;->aa:Z

    const/4 v1, 0x0

    :goto_0
    sget-object v2, Lcom/jirbo/adcolony/a;->ag:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_2

    sget-object v2, Lcom/jirbo/adcolony/a;->ag:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_1

    sget-object v2, Lcom/jirbo/adcolony/a;->ag:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/jirbo/adcolony/AdColonyNativeAdView;

    invoke-virtual {v2}, Lcom/jirbo/adcolony/AdColonyNativeAdView;->a()V

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    :try_start_0
    iget-object v1, p0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget-object v1, v1, Lcom/jirbo/adcolony/ADCVideo;->T:Ljava/io/FileInputStream;

    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    nop

    :goto_1
    iget-object v1, p0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    invoke-virtual {v1}, Lcom/jirbo/adcolony/ADCVideo;->finish()V

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/jirbo/adcolony/ae;->ad:Lcom/jirbo/adcolony/ab$b;

    iget-boolean v2, p0, Lcom/jirbo/adcolony/ae;->Q:Z

    if-eqz v2, :cond_3

    iget-object v2, p0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget-object v2, v2, Lcom/jirbo/adcolony/ADCVideo;->N:Landroid/widget/FrameLayout;

    iget-object v3, p0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget-object v3, v3, Lcom/jirbo/adcolony/ADCVideo;->O:Landroid/widget/FrameLayout;

    invoke-virtual {v2, v3}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    iget-object v2, p0, Lcom/jirbo/adcolony/ae;->a:Landroid/webkit/WebView;

    invoke-virtual {v2}, Landroid/webkit/WebView;->destroy()V

    iput-object v1, p0, Lcom/jirbo/adcolony/ae;->a:Landroid/webkit/WebView;

    :cond_3
    sget-object v1, Lcom/jirbo/adcolony/a;->M:Lcom/jirbo/adcolony/a$a;

    iget-object v2, p0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget-object v2, v2, Lcom/jirbo/adcolony/ADCVideo;->G:Lcom/jirbo/adcolony/AdColonyAd;

    invoke-virtual {v1, v2}, Lcom/jirbo/adcolony/a$a;->a(Lcom/jirbo/adcolony/AdColonyAd;)V

    sput-boolean v0, Lcom/jirbo/adcolony/AdColonyBrowser;->A:Z

    :cond_4
    :goto_2
    return-void
.end method

.method g()V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/jirbo/adcolony/ae;->c(Z)V

    return-void
.end method

.method h()V
    .locals 7

    iget-object v0, p0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget-object v0, v0, Lcom/jirbo/adcolony/ADCVideo;->G:Lcom/jirbo/adcolony/AdColonyAd;

    const-string v1, "replay"

    invoke-static {v1, v0}, Lcom/jirbo/adcolony/a;->a(Ljava/lang/String;Lcom/jirbo/adcolony/AdColonyAd;)V

    const/4 v0, 0x1

    sput-boolean v0, Lcom/jirbo/adcolony/ADCVideo;->e:Z

    const/4 v0, 0x0

    sput-boolean v0, Lcom/jirbo/adcolony/ADCVideo;->d:Z

    sput v0, Lcom/jirbo/adcolony/ADCVideo;->a:I

    iput-boolean v0, p0, Lcom/jirbo/adcolony/ae;->S:Z

    new-instance v1, Landroid/view/View;

    iget-object v2, p0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    invoke-direct {v1, v2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/high16 v2, -0x1000000

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackgroundColor(I)V

    iget-object v2, p0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget-object v2, v2, Lcom/jirbo/adcolony/ADCVideo;->N:Landroid/widget/FrameLayout;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    iget-object v4, p0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget v4, v4, Lcom/jirbo/adcolony/ADCVideo;->t:I

    iget-object v5, p0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget v5, v5, Lcom/jirbo/adcolony/ADCVideo;->u:I

    const/16 v6, 0x11

    invoke-direct {v3, v4, v5, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v2, v1, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/os/Handler;

    invoke-direct {v2}, Landroid/os/Handler;-><init>()V

    new-instance v3, Lcom/jirbo/adcolony/ae$8;

    invoke-direct {v3, p0, v1}, Lcom/jirbo/adcolony/ae$8;-><init>(Lcom/jirbo/adcolony/ae;Landroid/view/View;)V

    const-wide/16 v4, 0x384

    invoke-virtual {v2, v3, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    iget-object v1, p0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget-object v1, v1, Lcom/jirbo/adcolony/ADCVideo;->E:Lcom/jirbo/adcolony/e;

    invoke-virtual {v1}, Lcom/jirbo/adcolony/e;->start()V

    iget-object v1, p0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget-boolean v1, v1, Lcom/jirbo/adcolony/ADCVideo;->J:Z

    if-eqz v1, :cond_1

    :try_start_0
    iget-object v1, p0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    invoke-static {v0, v1}, Lcom/immersion/hapticmediasdk/HapticContentSDKFactory;->GetNewSDKInstance(ILandroid/content/Context;)Lcom/immersion/hapticmediasdk/HapticContentSDK;

    move-result-object v2

    iput-object v2, v1, Lcom/jirbo/adcolony/ADCVideo;->H:Lcom/immersion/hapticmediasdk/HapticContentSDK;

    iget-object v1, p0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget-object v1, v1, Lcom/jirbo/adcolony/ADCVideo;->H:Lcom/immersion/hapticmediasdk/HapticContentSDK;

    iget-object v2, p0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget-object v2, v2, Lcom/jirbo/adcolony/ADCVideo;->I:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/immersion/hapticmediasdk/HapticContentSDK;->openHaptics(Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    iget-object v1, p0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iput-boolean v0, v1, Lcom/jirbo/adcolony/ADCVideo;->J:Z

    :goto_0
    iget-object v1, p0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget-object v1, v1, Lcom/jirbo/adcolony/ADCVideo;->H:Lcom/immersion/hapticmediasdk/HapticContentSDK;

    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iput-boolean v0, v1, Lcom/jirbo/adcolony/ADCVideo;->J:Z

    :cond_0
    iget-object v1, p0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget-boolean v1, v1, Lcom/jirbo/adcolony/ADCVideo;->J:Z

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget-object v1, v1, Lcom/jirbo/adcolony/ADCVideo;->H:Lcom/immersion/hapticmediasdk/HapticContentSDK;

    invoke-virtual {v1}, Lcom/immersion/hapticmediasdk/HapticContentSDK;->play()I

    :cond_1
    sget-object v1, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    iget-object v2, p0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget-object v2, v2, Lcom/jirbo/adcolony/ADCVideo;->G:Lcom/jirbo/adcolony/AdColonyAd;

    invoke-virtual {v1, v2}, Lcom/jirbo/adcolony/d;->a(Lcom/jirbo/adcolony/AdColonyAd;)V

    iget-object v1, p0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget-object v1, v1, Lcom/jirbo/adcolony/ADCVideo;->E:Lcom/jirbo/adcolony/e;

    invoke-virtual {v1}, Lcom/jirbo/adcolony/e;->requestFocus()Z

    iget-object v1, p0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget-object v1, v1, Lcom/jirbo/adcolony/ADCVideo;->E:Lcom/jirbo/adcolony/e;

    invoke-virtual {v1, v0}, Lcom/jirbo/adcolony/e;->setBackgroundColor(I)V

    iget-object v1, p0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget-object v1, v1, Lcom/jirbo/adcolony/ADCVideo;->E:Lcom/jirbo/adcolony/e;

    invoke-virtual {v1, v0}, Lcom/jirbo/adcolony/e;->setVisibility(I)V

    invoke-virtual {p0, v0}, Lcom/jirbo/adcolony/ae;->a(Z)V

    return-void
.end method

.method i()V
    .locals 2

    invoke-virtual {p0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    new-instance v1, Lcom/jirbo/adcolony/ae$9;

    invoke-direct {v1, p0, p0}, Lcom/jirbo/adcolony/ae$9;-><init>(Lcom/jirbo/adcolony/ae;Landroid/view/View;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    return-void
.end method

.method j()V
    .locals 2

    iget v0, p0, Lcom/jirbo/adcolony/ae;->h:I

    const/16 v1, 0x46

    if-lt v0, v1, :cond_0

    iget-boolean v1, p0, Lcom/jirbo/adcolony/ae;->E:Z

    if-nez v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    iput-boolean v0, p0, Lcom/jirbo/adcolony/ae;->E:Z

    invoke-virtual {p0, v0}, Lcom/jirbo/adcolony/ae;->b(Z)V

    return-void

    :cond_0
    iget-boolean v1, p0, Lcom/jirbo/adcolony/ae;->E:Z

    if-eqz v1, :cond_1

    if-nez v0, :cond_1

    const/4 v0, 0x0

    goto :goto_0

    :cond_1
    return-void
.end method

.method public onCompletion(Landroid/media/MediaPlayer;)V
    .locals 0

    invoke-virtual {p0}, Lcom/jirbo/adcolony/ae;->c()V

    return-void
.end method

.method public onDraw(Landroid/graphics/Canvas;)V
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-boolean v2, v0, Lcom/jirbo/adcolony/ae;->F:Z

    if-eqz v2, :cond_0

    goto/16 :goto_c

    :cond_0
    invoke-virtual {v0}, Lcom/jirbo/adcolony/ae;->a()V

    iput-object v1, v0, Lcom/jirbo/adcolony/ae;->V:Landroid/graphics/Canvas;

    iget-boolean v2, v0, Lcom/jirbo/adcolony/ae;->O:Z

    const/4 v7, 0x1

    const/4 v3, 0x0

    if-nez v2, :cond_2

    iget-boolean v2, v0, Lcom/jirbo/adcolony/ae;->M:Z

    if-eqz v2, :cond_2

    iget-object v2, v0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget-object v2, v2, Lcom/jirbo/adcolony/ADCVideo;->E:Lcom/jirbo/adcolony/e;

    invoke-virtual {v2}, Lcom/jirbo/adcolony/e;->getCurrentPosition()I

    move-result v2

    iget v4, v0, Lcom/jirbo/adcolony/ae;->p:I

    if-le v2, v4, :cond_1

    const/4 v2, 0x1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :goto_0
    iput-boolean v2, v0, Lcom/jirbo/adcolony/ae;->O:Z

    :cond_2
    iget-boolean v2, v0, Lcom/jirbo/adcolony/ae;->P:Z

    if-nez v2, :cond_4

    iget-boolean v2, v0, Lcom/jirbo/adcolony/ae;->L:Z

    if-eqz v2, :cond_4

    iget-object v2, v0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget-object v2, v2, Lcom/jirbo/adcolony/ADCVideo;->E:Lcom/jirbo/adcolony/e;

    invoke-virtual {v2}, Lcom/jirbo/adcolony/e;->getCurrentPosition()I

    move-result v2

    iget v4, v0, Lcom/jirbo/adcolony/ae;->q:I

    if-le v2, v4, :cond_3

    const/4 v2, 0x1

    goto :goto_1

    :cond_3
    const/4 v2, 0x0

    :goto_1
    iput-boolean v2, v0, Lcom/jirbo/adcolony/ae;->P:Z

    :cond_4
    sget-boolean v2, Lcom/jirbo/adcolony/ADCVideo;->d:Z

    if-eqz v2, :cond_9

    iget-boolean v2, v0, Lcom/jirbo/adcolony/ae;->N:Z

    if-eqz v2, :cond_9

    iget-object v2, v0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget v2, v2, Lcom/jirbo/adcolony/ADCVideo;->z:I

    shr-int/lit8 v2, v2, 0x18

    and-int/lit16 v2, v2, 0xff

    invoke-virtual {v1, v2, v3, v3, v3}, Landroid/graphics/Canvas;->drawARGB(IIII)V

    iget-object v2, v0, Lcom/jirbo/adcolony/ae;->aj:Lcom/jirbo/adcolony/ADCImage;

    iget-object v4, v0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget v4, v4, Lcom/jirbo/adcolony/ADCVideo;->t:I

    iget-object v5, v0, Lcom/jirbo/adcolony/ae;->aj:Lcom/jirbo/adcolony/ADCImage;

    iget v5, v5, Lcom/jirbo/adcolony/ADCImage;->f:I

    sub-int/2addr v4, v5

    div-int/lit8 v4, v4, 0x2

    iget-object v5, v0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget v5, v5, Lcom/jirbo/adcolony/ADCVideo;->u:I

    iget-object v6, v0, Lcom/jirbo/adcolony/ae;->aj:Lcom/jirbo/adcolony/ADCImage;

    iget v6, v6, Lcom/jirbo/adcolony/ADCImage;->g:I

    sub-int/2addr v5, v6

    div-int/lit8 v5, v5, 0x2

    invoke-virtual {v2, v1, v4, v5}, Lcom/jirbo/adcolony/ADCImage;->a(Landroid/graphics/Canvas;II)V

    const-wide v4, 0x4067400000000000L    # 186.0

    iget-wide v6, v0, Lcom/jirbo/adcolony/ae;->e:D

    mul-double v6, v6, v4

    double-to-int v2, v6

    iget-object v4, v0, Lcom/jirbo/adcolony/ae;->aj:Lcom/jirbo/adcolony/ADCImage;

    invoke-virtual {v4}, Lcom/jirbo/adcolony/ADCImage;->c()I

    move-result v4

    const-wide v5, 0x407d600000000000L    # 470.0

    iget-wide v7, v0, Lcom/jirbo/adcolony/ae;->e:D

    mul-double v7, v7, v5

    double-to-int v5, v7

    iget-object v6, v0, Lcom/jirbo/adcolony/ae;->aj:Lcom/jirbo/adcolony/ADCImage;

    invoke-virtual {v6}, Lcom/jirbo/adcolony/ADCImage;->d()I

    move-result v6

    add-int/2addr v5, v6

    add-int/2addr v2, v4

    :goto_2
    iget-object v4, v0, Lcom/jirbo/adcolony/ae;->au:[Lcom/jirbo/adcolony/ADCImage;

    array-length v6, v4

    if-ge v3, v6, :cond_19

    iget v6, v0, Lcom/jirbo/adcolony/ae;->t:I

    add-int/lit8 v7, v3, 0x1

    const/high16 v8, 0x431d0000    # 157.0f

    if-eq v6, v7, :cond_7

    iget v6, v0, Lcom/jirbo/adcolony/ae;->u:I

    if-ne v6, v7, :cond_5

    iget-boolean v9, v0, Lcom/jirbo/adcolony/ae;->A:Z

    if-nez v9, :cond_5

    if-eqz v6, :cond_5

    goto :goto_3

    :cond_5
    iget-boolean v9, v0, Lcom/jirbo/adcolony/ae;->A:Z

    if-nez v9, :cond_6

    if-eq v7, v6, :cond_8

    :cond_6
    aget-object v4, v4, v3

    iget-wide v9, v0, Lcom/jirbo/adcolony/ae;->e:D

    invoke-virtual {v4, v9, v10}, Lcom/jirbo/adcolony/ADCImage;->a(D)V

    iget-object v4, v0, Lcom/jirbo/adcolony/ae;->au:[Lcom/jirbo/adcolony/ADCImage;

    aget-object v4, v4, v3

    goto :goto_4

    :cond_7
    :goto_3
    iget-object v4, v0, Lcom/jirbo/adcolony/ae;->av:[Lcom/jirbo/adcolony/ADCImage;

    aget-object v4, v4, v3

    iget-wide v9, v0, Lcom/jirbo/adcolony/ae;->e:D

    invoke-virtual {v4, v9, v10}, Lcom/jirbo/adcolony/ADCImage;->a(D)V

    iget-object v4, v0, Lcom/jirbo/adcolony/ae;->av:[Lcom/jirbo/adcolony/ADCImage;

    aget-object v4, v4, v3

    :goto_4
    invoke-virtual {v4, v1, v2, v5}, Lcom/jirbo/adcolony/ADCImage;->a(Landroid/graphics/Canvas;II)V

    int-to-double v9, v2

    float-to-double v11, v8

    iget-wide v13, v0, Lcom/jirbo/adcolony/ae;->e:D

    mul-double v11, v11, v13

    add-double/2addr v9, v11

    double-to-int v2, v9

    :cond_8
    iget-object v4, v0, Lcom/jirbo/adcolony/ae;->af:Landroid/graphics/Paint;

    const/4 v6, -0x1

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v4, v0, Lcom/jirbo/adcolony/ae;->af:Landroid/graphics/Paint;

    invoke-virtual {v4}, Landroid/graphics/Paint;->clearShadowLayer()V

    iget-object v4, v0, Lcom/jirbo/adcolony/ae;->ax:[Ljava/lang/String;

    aget-object v4, v4, v3

    iget-object v6, v0, Lcom/jirbo/adcolony/ae;->au:[Lcom/jirbo/adcolony/ADCImage;

    aget-object v6, v6, v3

    invoke-virtual {v6}, Lcom/jirbo/adcolony/ADCImage;->c()I

    move-result v6

    int-to-float v6, v6

    iget-object v8, v0, Lcom/jirbo/adcolony/ae;->au:[Lcom/jirbo/adcolony/ADCImage;

    aget-object v8, v8, v3

    iget v8, v8, Lcom/jirbo/adcolony/ADCImage;->f:I

    div-int/lit8 v8, v8, 0x2

    int-to-float v8, v8

    add-float/2addr v6, v8

    iget-object v8, v0, Lcom/jirbo/adcolony/ae;->au:[Lcom/jirbo/adcolony/ADCImage;

    aget-object v8, v8, v3

    invoke-virtual {v8}, Lcom/jirbo/adcolony/ADCImage;->d()I

    move-result v8

    iget-object v9, v0, Lcom/jirbo/adcolony/ae;->au:[Lcom/jirbo/adcolony/ADCImage;

    aget-object v3, v9, v3

    iget v3, v3, Lcom/jirbo/adcolony/ADCImage;->g:I

    add-int/2addr v8, v3

    int-to-float v3, v8

    iget-object v8, v0, Lcom/jirbo/adcolony/ae;->af:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v6, v3, v8}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    move v3, v7

    goto :goto_2

    :cond_9
    sget-boolean v2, Lcom/jirbo/adcolony/ADCVideo;->d:Z

    if-eqz v2, :cond_d

    iget-boolean v2, v0, Lcom/jirbo/adcolony/ae;->Q:Z

    if-eqz v2, :cond_d

    iget-object v2, v0, Lcom/jirbo/adcolony/ae;->am:Lcom/jirbo/adcolony/ADCImage;

    iget-wide v4, v0, Lcom/jirbo/adcolony/ae;->f:D

    invoke-virtual {v2, v4, v5}, Lcom/jirbo/adcolony/ADCImage;->a(D)V

    iget-object v2, v0, Lcom/jirbo/adcolony/ae;->an:Lcom/jirbo/adcolony/ADCImage;

    iget-wide v4, v0, Lcom/jirbo/adcolony/ae;->f:D

    invoke-virtual {v2, v4, v5}, Lcom/jirbo/adcolony/ADCImage;->a(D)V

    iget-object v2, v0, Lcom/jirbo/adcolony/ae;->ao:Lcom/jirbo/adcolony/ADCImage;

    iget-wide v4, v0, Lcom/jirbo/adcolony/ae;->f:D

    invoke-virtual {v2, v4, v5}, Lcom/jirbo/adcolony/ADCImage;->a(D)V

    iget-object v2, v0, Lcom/jirbo/adcolony/ae;->ap:Lcom/jirbo/adcolony/ADCImage;

    iget-wide v4, v0, Lcom/jirbo/adcolony/ae;->f:D

    invoke-virtual {v2, v4, v5}, Lcom/jirbo/adcolony/ADCImage;->a(D)V

    sget-boolean v2, Lcom/jirbo/adcolony/a;->m:Z

    if-nez v2, :cond_a

    iget v2, v0, Lcom/jirbo/adcolony/ae;->i:I

    if-eqz v2, :cond_a

    goto :goto_5

    :cond_a
    iget-object v2, v0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget v2, v2, Lcom/jirbo/adcolony/ADCVideo;->t:I

    iget-object v4, v0, Lcom/jirbo/adcolony/ae;->am:Lcom/jirbo/adcolony/ADCImage;

    iget v4, v4, Lcom/jirbo/adcolony/ADCImage;->f:I

    sub-int/2addr v2, v4

    :goto_5
    iput v2, v0, Lcom/jirbo/adcolony/ae;->i:I

    iput v3, v0, Lcom/jirbo/adcolony/ae;->j:I

    iput v3, v0, Lcom/jirbo/adcolony/ae;->k:I

    iput v3, v0, Lcom/jirbo/adcolony/ae;->l:I

    iget-boolean v4, v0, Lcom/jirbo/adcolony/ae;->H:Z

    if-nez v4, :cond_b

    iget-object v4, v0, Lcom/jirbo/adcolony/ae;->am:Lcom/jirbo/adcolony/ADCImage;

    goto :goto_6

    :cond_b
    iget-object v4, v0, Lcom/jirbo/adcolony/ae;->an:Lcom/jirbo/adcolony/ADCImage;

    :goto_6
    invoke-virtual {v4, v1, v2, v3}, Lcom/jirbo/adcolony/ADCImage;->a(Landroid/graphics/Canvas;II)V

    iget-boolean v2, v0, Lcom/jirbo/adcolony/ae;->I:Z

    if-nez v2, :cond_c

    iget-object v2, v0, Lcom/jirbo/adcolony/ae;->ao:Lcom/jirbo/adcolony/ADCImage;

    goto :goto_7

    :cond_c
    iget-object v2, v0, Lcom/jirbo/adcolony/ae;->ap:Lcom/jirbo/adcolony/ADCImage;

    :goto_7
    iget v3, v0, Lcom/jirbo/adcolony/ae;->k:I

    iget v4, v0, Lcom/jirbo/adcolony/ae;->l:I

    invoke-virtual {v2, v1, v3, v4}, Lcom/jirbo/adcolony/ADCImage;->a(Landroid/graphics/Canvas;II)V

    invoke-virtual {v0}, Lcom/jirbo/adcolony/ae;->i()V

    return-void

    :cond_d
    iget-object v2, v0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget-object v2, v2, Lcom/jirbo/adcolony/ADCVideo;->E:Lcom/jirbo/adcolony/e;

    if-eqz v2, :cond_18

    sget-object v2, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    iget-object v4, v0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget-object v4, v4, Lcom/jirbo/adcolony/ADCVideo;->E:Lcom/jirbo/adcolony/e;

    invoke-virtual {v4}, Lcom/jirbo/adcolony/e;->getCurrentPosition()I

    move-result v4

    int-to-double v4, v4

    iget-object v6, v0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget-object v6, v6, Lcom/jirbo/adcolony/ADCVideo;->E:Lcom/jirbo/adcolony/e;

    invoke-virtual {v6}, Lcom/jirbo/adcolony/e;->getDuration()I

    move-result v6

    int-to-double v8, v6

    div-double/2addr v4, v8

    iget-object v6, v0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget-object v6, v6, Lcom/jirbo/adcolony/ADCVideo;->G:Lcom/jirbo/adcolony/AdColonyAd;

    invoke-virtual {v2, v4, v5, v6}, Lcom/jirbo/adcolony/d;->a(DLcom/jirbo/adcolony/AdColonyAd;)V

    iget-object v2, v0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget-boolean v2, v2, Lcom/jirbo/adcolony/ADCVideo;->J:Z

    if-eqz v2, :cond_e

    iget-object v2, v0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget-object v2, v2, Lcom/jirbo/adcolony/ADCVideo;->H:Lcom/immersion/hapticmediasdk/HapticContentSDK;

    iget-object v4, v0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget-object v4, v4, Lcom/jirbo/adcolony/ADCVideo;->E:Lcom/jirbo/adcolony/e;

    invoke-virtual {v4}, Lcom/jirbo/adcolony/e;->getCurrentPosition()I

    move-result v4

    int-to-long v4, v4

    invoke-virtual {v2, v4, v5}, Lcom/immersion/hapticmediasdk/HapticContentSDK;->update(J)I

    :cond_e
    iget-object v2, v0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget-object v2, v2, Lcom/jirbo/adcolony/ADCVideo;->E:Lcom/jirbo/adcolony/e;

    invoke-virtual {v2}, Lcom/jirbo/adcolony/e;->getCurrentPosition()I

    move-result v2

    iget v4, v0, Lcom/jirbo/adcolony/ae;->s:I

    sub-int v5, v4, v2

    add-int/lit16 v5, v5, 0x3e7

    div-int/lit16 v5, v5, 0x3e8

    iget-boolean v6, v0, Lcom/jirbo/adcolony/ae;->S:Z

    if-eqz v6, :cond_f

    if-ne v5, v7, :cond_f

    const/4 v8, 0x0

    goto :goto_8

    :cond_f
    move v8, v5

    :goto_8
    if-nez v8, :cond_10

    iput-boolean v7, v0, Lcom/jirbo/adcolony/ae;->S:Z

    :cond_10
    const/16 v5, 0x1f4

    if-lt v2, v5, :cond_17

    iget-boolean v5, v0, Lcom/jirbo/adcolony/ae;->B:Z

    const-wide v9, 0x408f400000000000L    # 1000.0

    if-eqz v5, :cond_11

    int-to-double v4, v4

    div-double/2addr v4, v9

    const-wide v11, 0x4076800000000000L    # 360.0

    div-double/2addr v11, v4

    double-to-float v4, v11

    iput v4, v0, Lcom/jirbo/adcolony/ae;->aA:F

    iput-boolean v3, v0, Lcom/jirbo/adcolony/ae;->B:Z

    new-instance v4, Landroid/graphics/Rect;

    invoke-direct {v4}, Landroid/graphics/Rect;-><init>()V

    iget-object v5, v0, Lcom/jirbo/adcolony/ae;->af:Landroid/graphics/Paint;

    const-string v6, "0123456789"

    const/16 v11, 0x9

    invoke-virtual {v5, v6, v3, v11, v4}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    invoke-virtual {v4}, Landroid/graphics/Rect;->height()I

    move-result v3

    int-to-float v3, v3

    iput v3, v0, Lcom/jirbo/adcolony/ae;->aD:F

    :cond_11
    invoke-virtual {v0}, Lcom/jirbo/adcolony/ae;->getWidth()I

    move-result v3

    int-to-float v3, v3

    iput v3, v0, Lcom/jirbo/adcolony/ae;->aB:F

    invoke-virtual {v0}, Lcom/jirbo/adcolony/ae;->getHeight()I

    move-result v3

    int-to-float v3, v3

    iput v3, v0, Lcom/jirbo/adcolony/ae;->aC:F

    iget v3, v0, Lcom/jirbo/adcolony/ae;->aD:F

    iput v3, v0, Lcom/jirbo/adcolony/ae;->aE:F

    iget-object v3, v0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget v3, v3, Lcom/jirbo/adcolony/ADCVideo;->u:I

    int-to-float v3, v3

    iget v4, v0, Lcom/jirbo/adcolony/ae;->aD:F

    sub-float/2addr v3, v4

    iget v5, v0, Lcom/jirbo/adcolony/ae;->m:I

    int-to-float v5, v5

    sub-float/2addr v3, v5

    iput v3, v0, Lcom/jirbo/adcolony/ae;->aF:F

    iget-object v5, v0, Lcom/jirbo/adcolony/ae;->aH:Landroid/graphics/RectF;

    iget v6, v0, Lcom/jirbo/adcolony/ae;->aE:F

    const/high16 v11, 0x40000000    # 2.0f

    div-float v12, v4, v11

    sub-float v12, v6, v12

    mul-float v13, v4, v11

    sub-float v13, v3, v13

    mul-float v14, v4, v11

    add-float/2addr v6, v14

    div-float/2addr v4, v11

    add-float/2addr v3, v4

    invoke-virtual {v5, v12, v13, v6, v3}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object v3, v0, Lcom/jirbo/adcolony/ae;->aG:Landroid/graphics/Paint;

    iget-wide v4, v0, Lcom/jirbo/adcolony/ae;->e:D

    const-wide/high16 v12, 0x4010000000000000L    # 4.0

    mul-double v4, v4, v12

    double-to-int v4, v4

    int-to-float v4, v4

    const/4 v14, 0x0

    const/high16 v15, -0x1000000

    invoke-virtual {v3, v4, v14, v14, v15}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    iget v3, v0, Lcom/jirbo/adcolony/ae;->aA:F

    float-to-double v3, v3

    iget v5, v0, Lcom/jirbo/adcolony/ae;->s:I

    int-to-double v5, v5

    div-double/2addr v5, v9

    move-wide/from16 v16, v9

    int-to-double v9, v2

    div-double v9, v9, v16

    sub-double/2addr v5, v9

    mul-double v3, v3, v5

    double-to-float v4, v3

    iput v4, v0, Lcom/jirbo/adcolony/ae;->az:F

    iget-object v2, v0, Lcom/jirbo/adcolony/ae;->aH:Landroid/graphics/RectF;

    const/4 v5, 0x0

    iget-object v6, v0, Lcom/jirbo/adcolony/ae;->aG:Landroid/graphics/Paint;

    const/high16 v3, 0x43870000    # 270.0f

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    sget-boolean v2, Lcom/jirbo/adcolony/ADCVideo;->d:Z

    const-wide v3, 0x3ff599999999999aL    # 1.35

    if-nez v2, :cond_12

    iget-object v2, v0, Lcom/jirbo/adcolony/ae;->af:Landroid/graphics/Paint;

    const v5, -0x333334

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v2, v0, Lcom/jirbo/adcolony/ae;->af:Landroid/graphics/Paint;

    const-wide/high16 v5, 0x4000000000000000L    # 2.0

    iget-wide v9, v0, Lcom/jirbo/adcolony/ae;->e:D

    mul-double v9, v9, v5

    double-to-int v5, v9

    int-to-float v5, v5

    invoke-virtual {v2, v5, v14, v14, v15}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    iget-object v2, v0, Lcom/jirbo/adcolony/ae;->af:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    iget-object v2, v0, Lcom/jirbo/adcolony/ae;->af:Landroid/graphics/Paint;

    invoke-virtual {v2, v7}, Landroid/graphics/Paint;->setLinearText(Z)V

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v5, ""

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v5, v0, Lcom/jirbo/adcolony/ae;->aH:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->centerX()F

    move-result v5

    iget-object v6, v0, Lcom/jirbo/adcolony/ae;->aH:Landroid/graphics/RectF;

    invoke-virtual {v6}, Landroid/graphics/RectF;->centerY()F

    move-result v6

    float-to-double v6, v6

    iget-object v8, v0, Lcom/jirbo/adcolony/ae;->af:Landroid/graphics/Paint;

    invoke-virtual {v8}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v8

    iget v8, v8, Landroid/graphics/Paint$FontMetrics;->bottom:F

    float-to-double v8, v8

    mul-double v8, v8, v3

    add-double/2addr v6, v8

    double-to-float v6, v6

    iget-object v7, v0, Lcom/jirbo/adcolony/ae;->af:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v5, v6, v7}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :cond_12
    iget-boolean v2, v0, Lcom/jirbo/adcolony/ae;->M:Z

    if-eqz v2, :cond_14

    sget-boolean v2, Lcom/jirbo/adcolony/ADCVideo;->d:Z

    if-nez v2, :cond_14

    iget-boolean v2, v0, Lcom/jirbo/adcolony/ae;->O:Z

    if-eqz v2, :cond_14

    iget v2, v0, Lcom/jirbo/adcolony/ae;->t:I

    const/16 v5, 0xa

    if-ne v2, v5, :cond_13

    iget-object v2, v0, Lcom/jirbo/adcolony/ae;->al:Lcom/jirbo/adcolony/ADCImage;

    iget-object v5, v0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget v5, v5, Lcom/jirbo/adcolony/ADCVideo;->t:I

    iget-object v6, v0, Lcom/jirbo/adcolony/ae;->al:Lcom/jirbo/adcolony/ADCImage;

    goto :goto_9

    :cond_13
    iget-object v2, v0, Lcom/jirbo/adcolony/ae;->ak:Lcom/jirbo/adcolony/ADCImage;

    iget-object v5, v0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget v5, v5, Lcom/jirbo/adcolony/ADCVideo;->t:I

    iget-object v6, v0, Lcom/jirbo/adcolony/ae;->ak:Lcom/jirbo/adcolony/ADCImage;

    :goto_9
    iget v6, v6, Lcom/jirbo/adcolony/ADCImage;->f:I

    sub-int/2addr v5, v6

    iget-wide v6, v0, Lcom/jirbo/adcolony/ae;->e:D

    mul-double v6, v6, v12

    double-to-int v6, v6

    invoke-virtual {v2, v1, v5, v6}, Lcom/jirbo/adcolony/ADCImage;->a(Landroid/graphics/Canvas;II)V

    :cond_14
    iget-boolean v2, v0, Lcom/jirbo/adcolony/ae;->L:Z

    if-eqz v2, :cond_17

    iget-boolean v2, v0, Lcom/jirbo/adcolony/ae;->P:Z

    if-eqz v2, :cond_17

    iget-boolean v2, v0, Lcom/jirbo/adcolony/ae;->G:Z

    if-nez v2, :cond_16

    iget-boolean v5, v0, Lcom/jirbo/adcolony/ae;->T:Z

    if-nez v5, :cond_16

    iget-boolean v2, v0, Lcom/jirbo/adcolony/ae;->J:Z

    if-eqz v2, :cond_15

    iget-object v2, v0, Lcom/jirbo/adcolony/ae;->ar:Lcom/jirbo/adcolony/ADCImage;

    iget-object v5, v0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget v5, v5, Lcom/jirbo/adcolony/ADCVideo;->t:I

    iget-object v6, v0, Lcom/jirbo/adcolony/ae;->ar:Lcom/jirbo/adcolony/ADCImage;

    iget v6, v6, Lcom/jirbo/adcolony/ADCImage;->f:I

    sub-int/2addr v5, v6

    int-to-float v5, v5

    iget v6, v0, Lcom/jirbo/adcolony/ae;->aD:F

    div-float/2addr v6, v11

    sub-float/2addr v5, v6

    float-to-int v5, v5

    iget-object v6, v0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget v6, v6, Lcom/jirbo/adcolony/ADCVideo;->u:I

    iget-object v7, v0, Lcom/jirbo/adcolony/ae;->ar:Lcom/jirbo/adcolony/ADCImage;

    iget v7, v7, Lcom/jirbo/adcolony/ADCImage;->g:I

    sub-int/2addr v6, v7

    iget v7, v0, Lcom/jirbo/adcolony/ae;->m:I

    sub-int/2addr v6, v7

    iget v7, v0, Lcom/jirbo/adcolony/ae;->aD:F

    div-float/2addr v7, v11

    float-to-int v7, v7

    sub-int/2addr v6, v7

    invoke-virtual {v2, v5, v6}, Lcom/jirbo/adcolony/ADCImage;->c(II)V

    iget-object v2, v0, Lcom/jirbo/adcolony/ae;->ar:Lcom/jirbo/adcolony/ADCImage;

    goto :goto_a

    :cond_15
    iget-object v2, v0, Lcom/jirbo/adcolony/ae;->aq:Lcom/jirbo/adcolony/ADCImage;

    iget-object v5, v0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget v5, v5, Lcom/jirbo/adcolony/ADCVideo;->t:I

    iget-object v6, v0, Lcom/jirbo/adcolony/ae;->aq:Lcom/jirbo/adcolony/ADCImage;

    iget v6, v6, Lcom/jirbo/adcolony/ADCImage;->f:I

    sub-int/2addr v5, v6

    int-to-float v5, v5

    iget v6, v0, Lcom/jirbo/adcolony/ae;->aD:F

    div-float/2addr v6, v11

    sub-float/2addr v5, v6

    float-to-int v5, v5

    iget-object v6, v0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget v6, v6, Lcom/jirbo/adcolony/ADCVideo;->u:I

    iget-object v7, v0, Lcom/jirbo/adcolony/ae;->aq:Lcom/jirbo/adcolony/ADCImage;

    iget v7, v7, Lcom/jirbo/adcolony/ADCImage;->g:I

    sub-int/2addr v6, v7

    iget v7, v0, Lcom/jirbo/adcolony/ae;->m:I

    sub-int/2addr v6, v7

    iget v7, v0, Lcom/jirbo/adcolony/ae;->aD:F

    div-float/2addr v7, v11

    float-to-int v7, v7

    sub-int/2addr v6, v7

    invoke-virtual {v2, v5, v6}, Lcom/jirbo/adcolony/ADCImage;->c(II)V

    iget-object v2, v0, Lcom/jirbo/adcolony/ae;->aq:Lcom/jirbo/adcolony/ADCImage;

    :goto_a
    invoke-virtual {v2, v1}, Lcom/jirbo/adcolony/ADCImage;->a(Landroid/graphics/Canvas;)V

    iget-object v2, v0, Lcom/jirbo/adcolony/ae;->ag:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    iget-object v2, v0, Lcom/jirbo/adcolony/ae;->Z:Ljava/lang/String;

    iget-object v5, v0, Lcom/jirbo/adcolony/ae;->aq:Lcom/jirbo/adcolony/ADCImage;

    iget-object v5, v5, Lcom/jirbo/adcolony/ADCImage;->e:Landroid/graphics/Rect;

    invoke-virtual {v5}, Landroid/graphics/Rect;->centerX()I

    move-result v5

    int-to-float v5, v5

    iget-object v6, v0, Lcom/jirbo/adcolony/ae;->aq:Lcom/jirbo/adcolony/ADCImage;

    iget-object v6, v6, Lcom/jirbo/adcolony/ADCImage;->e:Landroid/graphics/Rect;

    invoke-virtual {v6}, Landroid/graphics/Rect;->centerY()I

    move-result v6

    int-to-double v6, v6

    iget-object v8, v0, Lcom/jirbo/adcolony/ae;->ag:Landroid/graphics/Paint;

    invoke-virtual {v8}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v8

    iget v8, v8, Landroid/graphics/Paint$FontMetrics;->bottom:F

    float-to-double v8, v8

    mul-double v8, v8, v3

    add-double/2addr v6, v8

    double-to-float v3, v6

    iget-object v4, v0, Lcom/jirbo/adcolony/ae;->ag:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v5, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto :goto_b

    :cond_16
    if-nez v2, :cond_17

    iget-boolean v2, v0, Lcom/jirbo/adcolony/ae;->T:Z

    if-eqz v2, :cond_17

    iget-object v2, v0, Lcom/jirbo/adcolony/ae;->at:Lcom/jirbo/adcolony/ADCImage;

    iget-object v3, v0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget v3, v3, Lcom/jirbo/adcolony/ADCVideo;->t:I

    iget-object v4, v0, Lcom/jirbo/adcolony/ae;->at:Lcom/jirbo/adcolony/ADCImage;

    iget v4, v4, Lcom/jirbo/adcolony/ADCImage;->f:I

    sub-int/2addr v3, v4

    int-to-float v3, v3

    iget v4, v0, Lcom/jirbo/adcolony/ae;->aD:F

    div-float/2addr v4, v11

    sub-float/2addr v3, v4

    float-to-int v3, v3

    iget-object v4, v0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget v4, v4, Lcom/jirbo/adcolony/ADCVideo;->u:I

    iget-object v5, v0, Lcom/jirbo/adcolony/ae;->at:Lcom/jirbo/adcolony/ADCImage;

    iget v5, v5, Lcom/jirbo/adcolony/ADCImage;->g:I

    sub-int/2addr v4, v5

    iget v5, v0, Lcom/jirbo/adcolony/ae;->m:I

    sub-int/2addr v4, v5

    iget v5, v0, Lcom/jirbo/adcolony/ae;->aD:F

    div-float/2addr v5, v11

    float-to-int v5, v5

    sub-int/2addr v4, v5

    invoke-virtual {v2, v3, v4}, Lcom/jirbo/adcolony/ADCImage;->c(II)V

    iget-object v2, v0, Lcom/jirbo/adcolony/ae;->at:Lcom/jirbo/adcolony/ADCImage;

    invoke-virtual {v2, v1}, Lcom/jirbo/adcolony/ADCImage;->a(Landroid/graphics/Canvas;)V

    :cond_17
    :goto_b
    sget-object v2, Lcom/jirbo/adcolony/w;->I:Lcom/jirbo/adcolony/w;

    if-eqz v2, :cond_18

    sget-object v2, Lcom/jirbo/adcolony/w;->I:Lcom/jirbo/adcolony/w;

    invoke-virtual {v2, v1}, Lcom/jirbo/adcolony/w;->onDraw(Landroid/graphics/Canvas;)V

    :cond_18
    sget-boolean v1, Lcom/jirbo/adcolony/ADCVideo;->i:Z

    if-eqz v1, :cond_19

    invoke-virtual {v0}, Lcom/jirbo/adcolony/ae;->invalidate()V

    :cond_19
    :goto_c
    return-void
.end method

.method public onError(Landroid/media/MediaPlayer;II)Z
    .locals 0

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/jirbo/adcolony/ae;->c(Z)V

    return p1
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    iget-object p1, p0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget p1, p1, Lcom/jirbo/adcolony/ADCVideo;->u:I

    sub-int/2addr p1, p2

    iput p1, p0, Lcom/jirbo/adcolony/ae;->m:I

    sget-object p1, Landroid/os/Build;->MODEL:Ljava/lang/String;

    const-string p2, "Kindle Fire"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/16 p1, 0x14

    iput p1, p0, Lcom/jirbo/adcolony/ae;->m:I

    :cond_0
    sget-object p1, Landroid/os/Build;->MODEL:Ljava/lang/String;

    const-string p2, "SCH-I800"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/16 p1, 0x19

    iput p1, p0, Lcom/jirbo/adcolony/ae;->m:I

    :cond_1
    sget-object p1, Landroid/os/Build;->MODEL:Ljava/lang/String;

    const-string p2, "SHW-M380K"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    sget-object p1, Landroid/os/Build;->MODEL:Ljava/lang/String;

    const-string p2, "SHW-M380S"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    sget-object p1, Landroid/os/Build;->MODEL:Ljava/lang/String;

    const-string p2, "SHW-M380W"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_0

    :cond_2
    return-void

    :cond_3
    :goto_0
    const/16 p1, 0x28

    iput p1, p0, Lcom/jirbo/adcolony/ae;->m:I

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 17

    move-object/from16 v0, p0

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    sget-object v2, Lcom/jirbo/adcolony/w;->I:Lcom/jirbo/adcolony/w;

    const/4 v3, 0x1

    if-eqz v2, :cond_0

    sget-object v1, Lcom/jirbo/adcolony/w;->I:Lcom/jirbo/adcolony/w;

    move-object/from16 v2, p1

    invoke-virtual {v1, v2}, Lcom/jirbo/adcolony/w;->onTouchEvent(Landroid/view/MotionEvent;)Z

    return v3

    :cond_0
    move-object/from16 v2, p1

    invoke-virtual {v2}, Landroid/view/MotionEvent;->getX()F

    move-result v4

    float-to-int v4, v4

    invoke-virtual {v2}, Landroid/view/MotionEvent;->getY()F

    move-result v5

    float-to-int v5, v5

    const/16 v6, 0xa

    const/16 v7, 0x131

    const/16 v8, 0xeb

    const-wide/high16 v9, 0x4000000000000000L    # 2.0

    const/4 v11, 0x0

    if-nez v1, :cond_7

    sget-boolean v1, Lcom/jirbo/adcolony/ADCVideo;->d:Z

    if-eqz v1, :cond_3

    iget-boolean v1, v0, Lcom/jirbo/adcolony/ae;->Q:Z

    if-eqz v1, :cond_3

    iget-object v1, v0, Lcom/jirbo/adcolony/ae;->am:Lcom/jirbo/adcolony/ADCImage;

    invoke-virtual {v0, v1, v4, v5}, Lcom/jirbo/adcolony/ae;->a(Lcom/jirbo/adcolony/ADCImage;II)Z

    move-result v1

    if-eqz v1, :cond_1

    iput-boolean v3, v0, Lcom/jirbo/adcolony/ae;->H:Z

    invoke-virtual {v0}, Lcom/jirbo/adcolony/ae;->invalidate()V

    return v3

    :cond_1
    iget-object v1, v0, Lcom/jirbo/adcolony/ae;->ao:Lcom/jirbo/adcolony/ADCImage;

    invoke-virtual {v0, v1, v4, v5}, Lcom/jirbo/adcolony/ae;->a(Lcom/jirbo/adcolony/ADCImage;II)Z

    move-result v1

    if-eqz v1, :cond_2

    iput-boolean v3, v0, Lcom/jirbo/adcolony/ae;->I:Z

    invoke-virtual {v0}, Lcom/jirbo/adcolony/ae;->invalidate()V

    return v3

    :cond_2
    return v11

    :cond_3
    sget-boolean v1, Lcom/jirbo/adcolony/ADCVideo;->d:Z

    if-eqz v1, :cond_4

    iget-boolean v1, v0, Lcom/jirbo/adcolony/ae;->N:Z

    if-eqz v1, :cond_4

    invoke-virtual {v2}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    iget-object v4, v0, Lcom/jirbo/adcolony/ae;->aj:Lcom/jirbo/adcolony/ADCImage;

    invoke-virtual {v4}, Lcom/jirbo/adcolony/ADCImage;->c()I

    move-result v4

    int-to-float v4, v4

    sub-float/2addr v1, v4

    float-to-double v4, v1

    iget-wide v12, v0, Lcom/jirbo/adcolony/ae;->e:D

    mul-double v12, v12, v9

    div-double/2addr v4, v12

    double-to-int v4, v4

    invoke-virtual {v2}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    iget-object v2, v0, Lcom/jirbo/adcolony/ae;->aj:Lcom/jirbo/adcolony/ADCImage;

    invoke-virtual {v2}, Lcom/jirbo/adcolony/ADCImage;->d()I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr v1, v2

    float-to-double v1, v1

    iget-wide v12, v0, Lcom/jirbo/adcolony/ae;->e:D

    mul-double v12, v12, v9

    div-double/2addr v1, v12

    double-to-int v5, v1

    iget v1, v0, Lcom/jirbo/adcolony/ae;->t:I

    if-nez v1, :cond_4

    if-lt v5, v8, :cond_4

    if-ge v5, v7, :cond_4

    invoke-virtual {v0, v4, v5}, Lcom/jirbo/adcolony/ae;->a(II)I

    move-result v1

    iput v1, v0, Lcom/jirbo/adcolony/ae;->t:I

    iput v1, v0, Lcom/jirbo/adcolony/ae;->u:I

    iput-boolean v11, v0, Lcom/jirbo/adcolony/ae;->A:Z

    invoke-virtual {v0}, Lcom/jirbo/adcolony/ae;->invalidate()V

    :cond_4
    iget-boolean v1, v0, Lcom/jirbo/adcolony/ae;->M:Z

    if-eqz v1, :cond_5

    iget-boolean v1, v0, Lcom/jirbo/adcolony/ae;->O:Z

    if-eqz v1, :cond_5

    iget-object v1, v0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget-object v1, v1, Lcom/jirbo/adcolony/ADCVideo;->E:Lcom/jirbo/adcolony/e;

    if-eqz v1, :cond_5

    iget-object v1, v0, Lcom/jirbo/adcolony/ae;->ak:Lcom/jirbo/adcolony/ADCImage;

    invoke-virtual {v0, v1, v4, v5}, Lcom/jirbo/adcolony/ae;->a(Lcom/jirbo/adcolony/ADCImage;II)Z

    move-result v1

    if-eqz v1, :cond_5

    iput v6, v0, Lcom/jirbo/adcolony/ae;->t:I

    iput v6, v0, Lcom/jirbo/adcolony/ae;->u:I

    iput-boolean v11, v0, Lcom/jirbo/adcolony/ae;->A:Z

    invoke-virtual {v0}, Lcom/jirbo/adcolony/ae;->invalidate()V

    return v3

    :cond_5
    iget-boolean v1, v0, Lcom/jirbo/adcolony/ae;->L:Z

    if-eqz v1, :cond_14

    iget-boolean v1, v0, Lcom/jirbo/adcolony/ae;->P:Z

    if-eqz v1, :cond_14

    iget-object v1, v0, Lcom/jirbo/adcolony/ae;->aq:Lcom/jirbo/adcolony/ADCImage;

    invoke-virtual {v0, v1, v4, v5}, Lcom/jirbo/adcolony/ae;->a(Lcom/jirbo/adcolony/ADCImage;II)Z

    move-result v1

    if-nez v1, :cond_6

    iget-object v1, v0, Lcom/jirbo/adcolony/ae;->at:Lcom/jirbo/adcolony/ADCImage;

    invoke-virtual {v0, v1, v4, v5}, Lcom/jirbo/adcolony/ae;->a(Lcom/jirbo/adcolony/ADCImage;II)Z

    move-result v1

    if-eqz v1, :cond_14

    :cond_6
    iput-boolean v3, v0, Lcom/jirbo/adcolony/ae;->J:Z

    invoke-virtual {v0}, Lcom/jirbo/adcolony/ae;->invalidate()V

    return v3

    :cond_7
    const/4 v12, 0x3

    if-ne v1, v3, :cond_13

    sget-boolean v1, Lcom/jirbo/adcolony/ADCVideo;->d:Z

    const-wide/16 v13, 0xfa

    if-eqz v1, :cond_b

    iget-boolean v1, v0, Lcom/jirbo/adcolony/ae;->Q:Z

    if-eqz v1, :cond_b

    iget-object v1, v0, Lcom/jirbo/adcolony/ae;->am:Lcom/jirbo/adcolony/ADCImage;

    invoke-virtual {v0, v1, v4, v5}, Lcom/jirbo/adcolony/ae;->a(Lcom/jirbo/adcolony/ADCImage;II)Z

    move-result v1

    if-eqz v1, :cond_9

    iget-boolean v1, v0, Lcom/jirbo/adcolony/ae;->H:Z

    if-eqz v1, :cond_9

    const/4 v1, 0x4

    iput v1, v0, Lcom/jirbo/adcolony/ae;->t:I

    iget-object v1, v0, Lcom/jirbo/adcolony/ae;->a:Landroid/webkit/WebView;

    if-eqz v1, :cond_8

    invoke-virtual {v1, v3}, Landroid/webkit/WebView;->clearCache(Z)V

    :cond_8
    iget-object v1, v0, Lcom/jirbo/adcolony/ae;->aJ:Landroid/os/Handler;

    iget v2, v0, Lcom/jirbo/adcolony/ae;->t:I

    invoke-virtual {v1, v2}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v2

    invoke-virtual {v1, v2, v13, v14}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    return v3

    :cond_9
    iget-object v1, v0, Lcom/jirbo/adcolony/ae;->ao:Lcom/jirbo/adcolony/ADCImage;

    invoke-virtual {v0, v1, v4, v5}, Lcom/jirbo/adcolony/ae;->a(Lcom/jirbo/adcolony/ADCImage;II)Z

    move-result v1

    if-eqz v1, :cond_b

    iget-boolean v1, v0, Lcom/jirbo/adcolony/ae;->I:Z

    if-eqz v1, :cond_b

    iput v12, v0, Lcom/jirbo/adcolony/ae;->t:I

    iget-object v1, v0, Lcom/jirbo/adcolony/ae;->a:Landroid/webkit/WebView;

    if-eqz v1, :cond_a

    invoke-virtual {v1, v3}, Landroid/webkit/WebView;->clearCache(Z)V

    :cond_a
    iget-object v1, v0, Lcom/jirbo/adcolony/ae;->aJ:Landroid/os/Handler;

    iget v2, v0, Lcom/jirbo/adcolony/ae;->t:I

    invoke-virtual {v1, v2}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v2

    invoke-virtual {v1, v2, v13, v14}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    return v3

    :cond_b
    sget-boolean v1, Lcom/jirbo/adcolony/ADCVideo;->d:Z

    if-eqz v1, :cond_c

    iget-boolean v1, v0, Lcom/jirbo/adcolony/ae;->N:Z

    if-eqz v1, :cond_c

    invoke-virtual {v2}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    iget-object v4, v0, Lcom/jirbo/adcolony/ae;->aj:Lcom/jirbo/adcolony/ADCImage;

    invoke-virtual {v4}, Lcom/jirbo/adcolony/ADCImage;->c()I

    move-result v4

    int-to-float v4, v4

    sub-float/2addr v1, v4

    float-to-double v4, v1

    move-wide v15, v9

    iget-wide v9, v0, Lcom/jirbo/adcolony/ae;->e:D

    mul-double v9, v9, v15

    div-double/2addr v4, v9

    double-to-int v4, v4

    invoke-virtual {v2}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    iget-object v2, v0, Lcom/jirbo/adcolony/ae;->aj:Lcom/jirbo/adcolony/ADCImage;

    invoke-virtual {v2}, Lcom/jirbo/adcolony/ADCImage;->d()I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr v1, v2

    float-to-double v1, v1

    iget-wide v9, v0, Lcom/jirbo/adcolony/ae;->e:D

    mul-double v9, v9, v15

    div-double/2addr v1, v9

    double-to-int v5, v1

    iget-boolean v1, v0, Lcom/jirbo/adcolony/ae;->A:Z

    if-nez v1, :cond_c

    if-lt v5, v8, :cond_c

    if-ge v5, v7, :cond_c

    invoke-virtual {v0, v4, v5}, Lcom/jirbo/adcolony/ae;->a(II)I

    move-result v1

    if-lez v1, :cond_c

    iget v2, v0, Lcom/jirbo/adcolony/ae;->u:I

    if-ne v1, v2, :cond_c

    iget-object v2, v0, Lcom/jirbo/adcolony/ae;->aJ:Landroid/os/Handler;

    invoke-virtual {v2, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v2, v1, v13, v14}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    :cond_c
    iget-boolean v1, v0, Lcom/jirbo/adcolony/ae;->M:Z

    if-eqz v1, :cond_d

    iget-boolean v1, v0, Lcom/jirbo/adcolony/ae;->O:Z

    if-eqz v1, :cond_d

    iget-object v1, v0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget-object v1, v1, Lcom/jirbo/adcolony/ADCVideo;->E:Lcom/jirbo/adcolony/e;

    if-eqz v1, :cond_d

    iget-object v1, v0, Lcom/jirbo/adcolony/ae;->ak:Lcom/jirbo/adcolony/ADCImage;

    invoke-virtual {v0, v1, v4, v5}, Lcom/jirbo/adcolony/ae;->a(Lcom/jirbo/adcolony/ADCImage;II)Z

    move-result v1

    if-eqz v1, :cond_d

    iput v6, v0, Lcom/jirbo/adcolony/ae;->t:I

    iput-boolean v3, v0, Lcom/jirbo/adcolony/ae;->A:Z

    iput v6, v0, Lcom/jirbo/adcolony/ae;->u:I

    iget-object v1, v0, Lcom/jirbo/adcolony/ae;->aJ:Landroid/os/Handler;

    invoke-virtual {v1, v6}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v2

    invoke-virtual {v1, v2, v13, v14}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    return v3

    :cond_d
    iget-boolean v1, v0, Lcom/jirbo/adcolony/ae;->L:Z

    if-eqz v1, :cond_12

    iget-boolean v1, v0, Lcom/jirbo/adcolony/ae;->P:Z

    if-eqz v1, :cond_12

    iget-object v1, v0, Lcom/jirbo/adcolony/ae;->aq:Lcom/jirbo/adcolony/ADCImage;

    invoke-virtual {v0, v1, v4, v5}, Lcom/jirbo/adcolony/ae;->a(Lcom/jirbo/adcolony/ADCImage;II)Z

    move-result v1

    if-nez v1, :cond_e

    iget-object v1, v0, Lcom/jirbo/adcolony/ae;->at:Lcom/jirbo/adcolony/ADCImage;

    invoke-virtual {v0, v1, v4, v5}, Lcom/jirbo/adcolony/ae;->a(Lcom/jirbo/adcolony/ADCImage;II)Z

    move-result v1

    if-eqz v1, :cond_12

    :cond_e
    iput-boolean v11, v0, Lcom/jirbo/adcolony/ae;->J:Z

    iget-object v1, v0, Lcom/jirbo/adcolony/ae;->ab:Ljava/lang/String;

    const-string v2, "market:"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_11

    iget-object v1, v0, Lcom/jirbo/adcolony/ae;->ab:Ljava/lang/String;

    const-string v2, "amzn:"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_f

    goto :goto_0

    :cond_f
    iget-object v1, v0, Lcom/jirbo/adcolony/ae;->ab:Ljava/lang/String;

    const-string v2, "v4iap:"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_10

    iget-object v1, v0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget-object v1, v1, Lcom/jirbo/adcolony/ADCVideo;->G:Lcom/jirbo/adcolony/AdColonyAd;

    iget-object v1, v1, Lcom/jirbo/adcolony/AdColonyAd;->m:Ljava/lang/String;

    iput-object v1, v0, Lcom/jirbo/adcolony/ae;->ac:Ljava/lang/String;

    iget-object v1, v0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget-object v1, v1, Lcom/jirbo/adcolony/ADCVideo;->G:Lcom/jirbo/adcolony/AdColonyAd;

    sget-object v2, Lcom/jirbo/adcolony/AdColonyIAPEngagement;->OVERLAY:Lcom/jirbo/adcolony/AdColonyIAPEngagement;

    iput-object v2, v1, Lcom/jirbo/adcolony/AdColonyAd;->u:Lcom/jirbo/adcolony/AdColonyIAPEngagement;

    iput-boolean v11, v0, Lcom/jirbo/adcolony/ae;->L:Z

    iput-boolean v3, v0, Lcom/jirbo/adcolony/ae;->U:Z

    iput-boolean v11, v0, Lcom/jirbo/adcolony/ae;->T:Z

    invoke-virtual {v0}, Lcom/jirbo/adcolony/ae;->g()V

    goto :goto_2

    :cond_10
    iget-object v1, v0, Lcom/jirbo/adcolony/ae;->ab:Ljava/lang/String;

    sput-object v1, Lcom/jirbo/adcolony/AdColonyBrowser;->url:Ljava/lang/String;

    iget-object v1, v0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    new-instance v2, Landroid/content/Intent;

    iget-object v4, v0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    const-class v5, Lcom/jirbo/adcolony/AdColonyBrowser;

    invoke-direct {v2, v4, v5}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    goto :goto_1

    :cond_11
    :goto_0
    iget-object v1, v0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    new-instance v2, Landroid/content/Intent;

    iget-object v4, v0, Lcom/jirbo/adcolony/ae;->ab:Ljava/lang/String;

    invoke-static {v4}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    const-string v5, "android.intent.action.VIEW"

    invoke-direct {v2, v5, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    :goto_1
    invoke-virtual {v1, v2}, Lcom/jirbo/adcolony/ADCVideo;->startActivity(Landroid/content/Intent;)V

    :goto_2
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "{\"ad_slot\":"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Lcom/jirbo/adcolony/a;->J:Lcom/jirbo/adcolony/AdColonyAd;

    iget-object v2, v2, Lcom/jirbo/adcolony/AdColonyAd;->h:Lcom/jirbo/adcolony/n$ab;

    iget-object v2, v2, Lcom/jirbo/adcolony/n$ab;->k:Lcom/jirbo/adcolony/ag;

    iget v2, v2, Lcom/jirbo/adcolony/ag;->c:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "}"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, v0, Lcom/jirbo/adcolony/ae;->d:Lcom/jirbo/adcolony/ADCVideo;

    iget-object v2, v2, Lcom/jirbo/adcolony/ADCVideo;->G:Lcom/jirbo/adcolony/AdColonyAd;

    const-string v4, "in_video_engagement"

    invoke-static {v4, v1, v2}, Lcom/jirbo/adcolony/a;->a(Ljava/lang/String;Ljava/lang/String;Lcom/jirbo/adcolony/AdColonyAd;)V

    return v3

    :cond_12
    iput-boolean v11, v0, Lcom/jirbo/adcolony/ae;->H:Z

    iput-boolean v11, v0, Lcom/jirbo/adcolony/ae;->I:Z

    iput-boolean v11, v0, Lcom/jirbo/adcolony/ae;->J:Z

    iput-boolean v3, v0, Lcom/jirbo/adcolony/ae;->A:Z

    iput v11, v0, Lcom/jirbo/adcolony/ae;->t:I

    invoke-virtual {v0}, Lcom/jirbo/adcolony/ae;->invalidate()V

    return v3

    :cond_13
    if-ne v1, v12, :cond_14

    iput-boolean v11, v0, Lcom/jirbo/adcolony/ae;->H:Z

    iput-boolean v11, v0, Lcom/jirbo/adcolony/ae;->I:Z

    iput-boolean v11, v0, Lcom/jirbo/adcolony/ae;->J:Z

    iput-boolean v3, v0, Lcom/jirbo/adcolony/ae;->A:Z

    iput v11, v0, Lcom/jirbo/adcolony/ae;->t:I

    invoke-virtual {v0}, Lcom/jirbo/adcolony/ae;->invalidate()V

    :cond_14
    return v3
.end method
