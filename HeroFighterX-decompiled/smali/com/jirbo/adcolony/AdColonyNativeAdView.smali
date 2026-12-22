.class public Lcom/jirbo/adcolony/AdColonyNativeAdView;
.super Landroid/widget/FrameLayout;

# interfaces
.implements Landroid/media/MediaPlayer$OnCompletionListener;
.implements Landroid/media/MediaPlayer$OnErrorListener;
.implements Landroid/media/MediaPlayer$OnPreparedListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jirbo/adcolony/AdColonyNativeAdView$a;,
        Lcom/jirbo/adcolony/AdColonyNativeAdView$b;
    }
.end annotation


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

.field K:Lcom/jirbo/adcolony/AdColonyInterstitialAd;

.field L:Lcom/jirbo/adcolony/AdColonyNativeAdListener;

.field M:Lcom/jirbo/adcolony/AdColonyNativeAdMutedListener;

.field N:Lcom/jirbo/adcolony/ADCImage;

.field O:Lcom/jirbo/adcolony/ADCImage;

.field P:Lcom/jirbo/adcolony/ADCImage;

.field Q:Landroid/widget/ImageView;

.field R:Lcom/jirbo/adcolony/AdColonyNativeAdView$b;

.field S:Landroid/view/View;

.field T:Landroid/graphics/Bitmap;

.field U:Lcom/jirbo/adcolony/ADCImage;

.field V:Landroid/widget/ImageView;

.field W:Z

.field Z:Landroid/widget/Button;

.field a:Landroid/widget/TextView;

.field aA:F

.field aB:Ljava/io/FileInputStream;

.field aa:Ljava/lang/String;

.field ab:Ljava/lang/String;

.field ac:Ljava/lang/String;

.field ad:Landroid/media/MediaPlayer;

.field ae:Landroid/view/Surface;

.field af:Ljava/lang/String;

.field ag:Ljava/lang/String;

.field ah:Ljava/lang/String;

.field ai:Ljava/lang/String;

.field aj:Ljava/lang/String;

.field ak:Ljava/lang/String;

.field al:Ljava/lang/String;

.field am:Ljava/lang/String;

.field an:Lcom/jirbo/adcolony/AdColonyIAPEngagement;

.field ao:I

.field ap:I

.field aq:I

.field ar:I

.field as:I

.field at:I

.field au:I

.field av:I

.field aw:Lcom/jirbo/adcolony/n$ab;

.field ax:Lcom/jirbo/adcolony/n$a;

.field ay:F

.field az:F

.field b:Landroid/widget/TextView;

.field c:Landroid/widget/TextView;

.field d:Landroid/app/Activity;

.field e:Ljava/lang/String;

.field f:Ljava/lang/String;

.field g:Landroid/view/ViewGroup;

.field h:Landroid/graphics/SurfaceTexture;

.field i:I

.field j:I

.field k:I

.field l:I

.field m:Z

.field n:Z

.field o:Z

.field p:Z

.field q:Z

.field r:Z

.field s:Z

.field t:Z

.field u:Z

.field v:Z

.field w:Z

.field x:Z

.field y:Z

.field z:Z


# direct methods
.method public constructor <init>(Landroid/app/Activity;Ljava/lang/String;I)V
    .locals 1

    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->B:Z

    iput-boolean v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->D:Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->W:Z

    const-string v0, ""

    iput-object v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->aa:Ljava/lang/String;

    iput-object v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->ab:Ljava/lang/String;

    iput-object v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->ac:Ljava/lang/String;

    iput-object v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->am:Ljava/lang/String;

    sget-object v0, Lcom/jirbo/adcolony/AdColonyIAPEngagement;->NONE:Lcom/jirbo/adcolony/AdColonyIAPEngagement;

    iput-object v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->an:Lcom/jirbo/adcolony/AdColonyIAPEngagement;

    const/4 v0, -0x1

    iput v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->ar:I

    const v0, -0x333334

    iput v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->at:I

    const/high16 v0, -0x1000000

    iput v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->au:I

    const/high16 v0, 0x3e800000    # 0.25f

    iput v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->ay:F

    iput v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->az:F

    invoke-virtual {p0, p1, p2, p3}, Lcom/jirbo/adcolony/AdColonyNativeAdView;->a(Landroid/app/Activity;Ljava/lang/String;I)V

    invoke-virtual {p0}, Lcom/jirbo/adcolony/AdColonyNativeAdView;->a()V

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;Ljava/lang/String;II)V
    .locals 2

    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->B:Z

    iput-boolean v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->D:Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->W:Z

    const-string v1, ""

    iput-object v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->aa:Ljava/lang/String;

    iput-object v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->ab:Ljava/lang/String;

    iput-object v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->ac:Ljava/lang/String;

    iput-object v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->am:Ljava/lang/String;

    sget-object v1, Lcom/jirbo/adcolony/AdColonyIAPEngagement;->NONE:Lcom/jirbo/adcolony/AdColonyIAPEngagement;

    iput-object v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->an:Lcom/jirbo/adcolony/AdColonyIAPEngagement;

    const/4 v1, -0x1

    iput v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->ar:I

    const v1, -0x333334

    iput v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->at:I

    const/high16 v1, -0x1000000

    iput v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->au:I

    const/high16 v1, 0x3e800000    # 0.25f

    iput v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->ay:F

    iput v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->az:F

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/jirbo/adcolony/AdColonyNativeAdView;->a(Landroid/app/Activity;Ljava/lang/String;II)V

    invoke-virtual {p0, v0}, Lcom/jirbo/adcolony/AdColonyNativeAdView;->a(Z)V

    return-void
.end method

.method constructor <init>(Landroid/app/Activity;Ljava/lang/String;IZ)V
    .locals 1

    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->B:Z

    iput-boolean v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->D:Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->W:Z

    const-string v0, ""

    iput-object v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->aa:Ljava/lang/String;

    iput-object v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->ab:Ljava/lang/String;

    iput-object v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->ac:Ljava/lang/String;

    iput-object v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->am:Ljava/lang/String;

    sget-object v0, Lcom/jirbo/adcolony/AdColonyIAPEngagement;->NONE:Lcom/jirbo/adcolony/AdColonyIAPEngagement;

    iput-object v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->an:Lcom/jirbo/adcolony/AdColonyIAPEngagement;

    const/4 v0, -0x1

    iput v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->ar:I

    const v0, -0x333334

    iput v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->at:I

    const/high16 v0, -0x1000000

    iput v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->au:I

    const/high16 v0, 0x3e800000    # 0.25f

    iput v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->ay:F

    iput v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->az:F

    iput-boolean p4, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->G:Z

    invoke-virtual {p0, p1, p2, p3}, Lcom/jirbo/adcolony/AdColonyNativeAdView;->a(Landroid/app/Activity;Ljava/lang/String;I)V

    invoke-virtual {p0}, Lcom/jirbo/adcolony/AdColonyNativeAdView;->a()V

    return-void
.end method


# virtual methods
.method a()V
    .locals 1

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/jirbo/adcolony/AdColonyNativeAdView;->a(Z)V

    return-void
.end method

.method a(FZ)V
    .locals 9

    iput p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->az:F

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->ad:Landroid/media/MediaPlayer;

    const-wide/high16 v1, 0x3ff0000000000000L    # 1.0

    const-wide/16 v3, 0x0

    if-eqz v0, :cond_2

    float-to-double v5, p1

    cmpl-double v7, v5, v3

    if-ltz v7, :cond_2

    cmpg-double v8, v5, v1

    if-gtz v8, :cond_2

    iget-boolean v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->x:Z

    if-nez v1, :cond_0

    invoke-virtual {v0, p1, p1}, Landroid/media/MediaPlayer;->setVolume(FF)V

    :cond_0
    iget-boolean p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->z:Z

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->T:Landroid/graphics/Bitmap;

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->P:Lcom/jirbo/adcolony/ADCImage;

    iget-object v0, v0, Lcom/jirbo/adcolony/ADCImage;->a:Landroid/graphics/Bitmap;

    const-string v1, "user_action"

    if-ne p1, v0, :cond_1

    if-lez v7, :cond_1

    iget-boolean p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->x:Z

    if-nez p1, :cond_1

    new-instance p1, Lcom/jirbo/adcolony/ADCData$g;

    invoke-direct {p1}, Lcom/jirbo/adcolony/ADCData$g;-><init>()V

    invoke-virtual {p1, v1, p2}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Z)V

    iget-object p2, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->Q:Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->O:Lcom/jirbo/adcolony/ADCImage;

    iget-object v0, v0, Lcom/jirbo/adcolony/ADCImage;->a:Landroid/graphics/Bitmap;

    invoke-virtual {p2, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    iget-object p2, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->O:Lcom/jirbo/adcolony/ADCImage;

    iget-object p2, p2, Lcom/jirbo/adcolony/ADCImage;->a:Landroid/graphics/Bitmap;

    iput-object p2, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->T:Landroid/graphics/Bitmap;

    sget-object p2, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    iget-object p2, p2, Lcom/jirbo/adcolony/d;->d:Lcom/jirbo/adcolony/u;

    const-string v0, "sound_unmute"

    iget-object v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->K:Lcom/jirbo/adcolony/AdColonyInterstitialAd;

    invoke-virtual {p2, v0, p1, v1}, Lcom/jirbo/adcolony/u;->a(Ljava/lang/String;Lcom/jirbo/adcolony/ADCData$g;Lcom/jirbo/adcolony/AdColonyAd;)V

    const/4 p1, 0x1

    :goto_0
    iput-boolean p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->r:Z

    return-void

    :cond_1
    iget-object p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->T:Landroid/graphics/Bitmap;

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->O:Lcom/jirbo/adcolony/ADCImage;

    iget-object v0, v0, Lcom/jirbo/adcolony/ADCImage;->a:Landroid/graphics/Bitmap;

    if-ne p1, v0, :cond_3

    if-nez v7, :cond_3

    new-instance p1, Lcom/jirbo/adcolony/ADCData$g;

    invoke-direct {p1}, Lcom/jirbo/adcolony/ADCData$g;-><init>()V

    invoke-virtual {p1, v1, p2}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Z)V

    iget-object p2, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->Q:Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->P:Lcom/jirbo/adcolony/ADCImage;

    iget-object v0, v0, Lcom/jirbo/adcolony/ADCImage;->a:Landroid/graphics/Bitmap;

    invoke-virtual {p2, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    iget-object p2, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->P:Lcom/jirbo/adcolony/ADCImage;

    iget-object p2, p2, Lcom/jirbo/adcolony/ADCImage;->a:Landroid/graphics/Bitmap;

    iput-object p2, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->T:Landroid/graphics/Bitmap;

    sget-object p2, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    iget-object p2, p2, Lcom/jirbo/adcolony/d;->d:Lcom/jirbo/adcolony/u;

    const-string v0, "sound_mute"

    iget-object v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->K:Lcom/jirbo/adcolony/AdColonyInterstitialAd;

    invoke-virtual {p2, v0, p1, v1}, Lcom/jirbo/adcolony/u;->a(Ljava/lang/String;Lcom/jirbo/adcolony/ADCData$g;Lcom/jirbo/adcolony/AdColonyAd;)V

    const/4 p1, 0x0

    goto :goto_0

    :cond_2
    float-to-double v5, p1

    cmpl-double p2, v5, v3

    if-ltz p2, :cond_3

    cmpg-double p2, v5, v1

    if-gtz p2, :cond_3

    iput p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->ay:F

    :cond_3
    return-void
.end method

.method a(Landroid/app/Activity;Ljava/lang/String;I)V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/jirbo/adcolony/AdColonyNativeAdView;->a(Landroid/app/Activity;Ljava/lang/String;II)V

    return-void
.end method

.method a(Landroid/app/Activity;Ljava/lang/String;II)V
    .locals 1

    invoke-static {}, Lcom/jirbo/adcolony/a;->e()V

    iget-boolean v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->G:Z

    if-nez v0, :cond_0

    sget-object v0, Lcom/jirbo/adcolony/a;->ag:Ljava/util/ArrayList;

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    const/4 v0, 0x0

    sput v0, Lcom/jirbo/adcolony/a;->ac:I

    iput-object p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->d:Landroid/app/Activity;

    iput-object p2, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->e:Ljava/lang/String;

    iput p3, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->aq:I

    iput p3, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->k:I

    const/4 p1, 0x1

    if-eqz p4, :cond_1

    iput p4, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->l:I

    iput p4, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->ar:I

    iput-boolean p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->o:Z

    :cond_1
    iput-boolean p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->r:Z

    invoke-static {}, Lcom/jirbo/adcolony/a;->b()Landroid/app/Activity;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    iput p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->aA:F

    invoke-static {}, Lcom/jirbo/adcolony/a;->b()Landroid/app/Activity;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object p1

    invoke-interface {p1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p1

    new-instance p3, Landroid/graphics/Point;

    invoke-direct {p3}, Landroid/graphics/Point;-><init>()V

    invoke-virtual {p1, p3}, Landroid/view/Display;->getSize(Landroid/graphics/Point;)V

    iget p1, p3, Landroid/graphics/Point;->x:I

    iget p3, p3, Landroid/graphics/Point;->y:I

    if-ge p1, p3, :cond_2

    goto :goto_0

    :cond_2
    move p1, p3

    :goto_0
    iput p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->av:I

    new-instance p1, Lcom/jirbo/adcolony/AdColonyInterstitialAd;

    invoke-direct {p1, p2}, Lcom/jirbo/adcolony/AdColonyInterstitialAd;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->K:Lcom/jirbo/adcolony/AdColonyInterstitialAd;

    const-string p3, "native"

    iput-object p3, p1, Lcom/jirbo/adcolony/AdColonyInterstitialAd;->j:Ljava/lang/String;

    iget-object p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->K:Lcom/jirbo/adcolony/AdColonyInterstitialAd;

    iput-object p3, p1, Lcom/jirbo/adcolony/AdColonyInterstitialAd;->k:Ljava/lang/String;

    sget-object p1, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    iget-object p1, p1, Lcom/jirbo/adcolony/d;->d:Lcom/jirbo/adcolony/u;

    iget-object p3, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->K:Lcom/jirbo/adcolony/AdColonyInterstitialAd;

    invoke-virtual {p1, p2, p3}, Lcom/jirbo/adcolony/u;->a(Ljava/lang/String;Lcom/jirbo/adcolony/AdColonyAd;)V

    const/high16 p1, -0x1000000

    invoke-virtual {p0, p1}, Lcom/jirbo/adcolony/AdColonyNativeAdView;->setBackgroundColor(I)V

    return-void
.end method

.method a(Z)V
    .locals 13

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->z:Z

    iput-boolean v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->q:Z

    invoke-virtual {p0, v0}, Lcom/jirbo/adcolony/AdColonyNativeAdView;->setWillNotDraw(Z)V

    iget-object v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->K:Lcom/jirbo/adcolony/AdColonyInterstitialAd;

    iput-object p0, v1, Lcom/jirbo/adcolony/AdColonyInterstitialAd;->x:Lcom/jirbo/adcolony/AdColonyNativeAdView;

    iget-boolean v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->B:Z

    const/4 v2, 0x1

    if-eqz v1, :cond_6

    sget-object v1, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    if-eqz v1, :cond_0

    sget-object v1, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    iget-object v1, v1, Lcom/jirbo/adcolony/d;->a:Lcom/jirbo/adcolony/c;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->K:Lcom/jirbo/adcolony/AdColonyInterstitialAd;

    if-eqz v1, :cond_0

    iget-object v1, v1, Lcom/jirbo/adcolony/AdColonyInterstitialAd;->g:Ljava/lang/String;

    if-eqz v1, :cond_0

    sget-object v1, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    iget-object v3, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->K:Lcom/jirbo/adcolony/AdColonyInterstitialAd;

    iget-object v3, v3, Lcom/jirbo/adcolony/AdColonyInterstitialAd;->g:Ljava/lang/String;

    invoke-virtual {v1, v3, v2, v0}, Lcom/jirbo/adcolony/d;->a(Ljava/lang/String;ZZ)Z

    move-result v1

    if-eqz v1, :cond_0

    sget-object v1, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    iget-object v1, v1, Lcom/jirbo/adcolony/d;->a:Lcom/jirbo/adcolony/c;

    iget-object v3, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->e:Ljava/lang/String;

    invoke-virtual {v1, v3}, Lcom/jirbo/adcolony/c;->b(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    iput-boolean v2, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->u:Z

    :goto_0
    iget-object v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->K:Lcom/jirbo/adcolony/AdColonyInterstitialAd;

    invoke-virtual {v1, v2}, Lcom/jirbo/adcolony/AdColonyInterstitialAd;->b(Z)Z

    iget-object v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->K:Lcom/jirbo/adcolony/AdColonyInterstitialAd;

    iget-object v1, v1, Lcom/jirbo/adcolony/AdColonyInterstitialAd;->h:Lcom/jirbo/adcolony/n$ab;

    iput-object v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->aw:Lcom/jirbo/adcolony/n$ab;

    const-string v1, "video_filepath"

    invoke-static {v1}, Lcom/jirbo/adcolony/a;->j(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->f:Ljava/lang/String;

    const-string v1, "advertiser_name"

    invoke-static {v1}, Lcom/jirbo/adcolony/a;->j(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->af:Ljava/lang/String;

    const-string v1, "description"

    invoke-static {v1}, Lcom/jirbo/adcolony/a;->j(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->ag:Ljava/lang/String;

    const-string v1, "title"

    invoke-static {v1}, Lcom/jirbo/adcolony/a;->j(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->ah:Ljava/lang/String;

    const-string v1, "poster_image"

    invoke-static {v1}, Lcom/jirbo/adcolony/a;->j(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->ai:Ljava/lang/String;

    const-string v1, "unmute"

    invoke-static {v1}, Lcom/jirbo/adcolony/a;->j(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->aj:Ljava/lang/String;

    const-string v1, "mute"

    invoke-static {v1}, Lcom/jirbo/adcolony/a;->j(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->ak:Ljava/lang/String;

    const-string v1, "thumb_image"

    invoke-static {v1}, Lcom/jirbo/adcolony/a;->j(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->al:Ljava/lang/String;

    const-string v1, "native_engagement_enabled"

    invoke-static {v1}, Lcom/jirbo/adcolony/a;->i(Ljava/lang/String;)Z

    move-result v1

    iput-boolean v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->W:Z

    const-string v1, "native_engagement_label"

    invoke-static {v1}, Lcom/jirbo/adcolony/a;->j(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->aa:Ljava/lang/String;

    const-string v1, "native_engagement_command"

    invoke-static {v1}, Lcom/jirbo/adcolony/a;->j(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->ab:Ljava/lang/String;

    const-string v1, "native_engagement_type"

    invoke-static {v1}, Lcom/jirbo/adcolony/a;->j(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->ac:Ljava/lang/String;

    const-string v1, "v4iap_enabled"

    invoke-static {v1}, Lcom/jirbo/adcolony/a;->i(Ljava/lang/String;)Z

    move-result v1

    iput-boolean v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->J:Z

    if-eqz v1, :cond_1

    sget-object v1, Lcom/jirbo/adcolony/AdColonyIAPEngagement;->AUTOMATIC:Lcom/jirbo/adcolony/AdColonyIAPEngagement;

    iput-object v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->an:Lcom/jirbo/adcolony/AdColonyIAPEngagement;

    :cond_1
    const-string v1, "product_id"

    invoke-static {v1}, Lcom/jirbo/adcolony/a;->j(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->am:Ljava/lang/String;

    iget-object v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->K:Lcom/jirbo/adcolony/AdColonyInterstitialAd;

    iget-object v1, v1, Lcom/jirbo/adcolony/AdColonyInterstitialAd;->i:Lcom/jirbo/adcolony/n$a;

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->K:Lcom/jirbo/adcolony/AdColonyInterstitialAd;

    iget-object v1, v1, Lcom/jirbo/adcolony/AdColonyInterstitialAd;->i:Lcom/jirbo/adcolony/n$a;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$a;->w:Lcom/jirbo/adcolony/n$p;

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->K:Lcom/jirbo/adcolony/AdColonyInterstitialAd;

    iget-object v1, v1, Lcom/jirbo/adcolony/AdColonyInterstitialAd;->i:Lcom/jirbo/adcolony/n$a;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$a;->w:Lcom/jirbo/adcolony/n$p;

    iget-boolean v1, v1, Lcom/jirbo/adcolony/n$p;->b:Z

    iput-boolean v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->y:Z

    goto :goto_1

    :cond_2
    iput-boolean v2, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->y:Z

    :goto_1
    iget-object v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->aw:Lcom/jirbo/adcolony/n$ab;

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Lcom/jirbo/adcolony/n$ab;->k()V

    :cond_3
    iget-object v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->K:Lcom/jirbo/adcolony/AdColonyInterstitialAd;

    iget-object v1, v1, Lcom/jirbo/adcolony/AdColonyInterstitialAd;->i:Lcom/jirbo/adcolony/n$a;

    if-eqz v1, :cond_5

    iget-object v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->K:Lcom/jirbo/adcolony/AdColonyInterstitialAd;

    iget-object v1, v1, Lcom/jirbo/adcolony/AdColonyInterstitialAd;->i:Lcom/jirbo/adcolony/n$a;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$a;->w:Lcom/jirbo/adcolony/n$p;

    if-eqz v1, :cond_5

    iget-object v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->K:Lcom/jirbo/adcolony/AdColonyInterstitialAd;

    iget-object v1, v1, Lcom/jirbo/adcolony/AdColonyInterstitialAd;->i:Lcom/jirbo/adcolony/n$a;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$a;->w:Lcom/jirbo/adcolony/n$p;

    iget-boolean v1, v1, Lcom/jirbo/adcolony/n$p;->a:Z

    if-eqz v1, :cond_5

    iget-object v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->K:Lcom/jirbo/adcolony/AdColonyInterstitialAd;

    iget-object v1, v1, Lcom/jirbo/adcolony/AdColonyInterstitialAd;->h:Lcom/jirbo/adcolony/n$ab;

    if-nez v1, :cond_4

    goto :goto_2

    :cond_4
    iput-boolean v2, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->s:Z

    iget-boolean v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->G:Z

    if-nez v1, :cond_12

    iput-boolean v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->B:Z

    goto :goto_3

    :cond_5
    :goto_2
    const/16 p1, 0xd

    sput p1, Lcom/jirbo/adcolony/a;->ac:I

    return-void

    :cond_6
    :goto_3
    iget-object v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->K:Lcom/jirbo/adcolony/AdColonyInterstitialAd;

    iget-object v1, v1, Lcom/jirbo/adcolony/AdColonyInterstitialAd;->i:Lcom/jirbo/adcolony/n$a;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$a;->v:Lcom/jirbo/adcolony/n$aa;

    iget v1, v1, Lcom/jirbo/adcolony/n$aa;->b:I

    iput v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->ao:I

    iget-object v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->K:Lcom/jirbo/adcolony/AdColonyInterstitialAd;

    iget-object v1, v1, Lcom/jirbo/adcolony/AdColonyInterstitialAd;->i:Lcom/jirbo/adcolony/n$a;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$a;->v:Lcom/jirbo/adcolony/n$aa;

    iget v1, v1, Lcom/jirbo/adcolony/n$aa;->c:I

    iput v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->ap:I

    iget v3, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->ar:I

    const/4 v4, -0x1

    if-ne v3, v4, :cond_7

    int-to-double v3, v1

    iget v5, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->aq:I

    int-to-double v5, v5

    iget v7, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->ao:I

    int-to-double v7, v7

    div-double/2addr v5, v7

    mul-double v3, v3, v5

    double-to-int v3, v3

    iput v3, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->ar:I

    iput v3, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->l:I

    :cond_7
    iget v3, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->aq:I

    int-to-float v4, v3

    iget v5, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->ao:I

    int-to-float v6, v5

    div-float/2addr v4, v6

    iget v6, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->ar:I

    int-to-float v7, v6

    int-to-float v8, v1

    div-float/2addr v7, v8

    int-to-float v5, v5

    int-to-float v1, v1

    div-float/2addr v5, v1

    cmpl-float v1, v4, v7

    if-lez v1, :cond_8

    int-to-float v1, v6

    mul-float v1, v1, v5

    float-to-int v1, v1

    iput v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->aq:I

    goto :goto_4

    :cond_8
    int-to-float v1, v3

    div-float/2addr v1, v5

    float-to-int v1, v1

    iput v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->ar:I

    :goto_4
    iget-boolean v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->W:Z

    const/16 v3, 0x11

    if-eqz v1, :cond_9

    new-instance v1, Landroid/widget/Button;

    invoke-static {}, Lcom/jirbo/adcolony/a;->b()Landroid/app/Activity;

    move-result-object v4

    invoke-direct {v1, v4}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->Z:Landroid/widget/Button;

    iget-object v4, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->aa:Ljava/lang/String;

    invoke-virtual {v1, v4}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->Z:Landroid/widget/Button;

    invoke-virtual {v1, v3}, Landroid/widget/Button;->setGravity(I)V

    iget-object v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->Z:Landroid/widget/Button;

    iget v4, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->aq:I

    int-to-double v4, v4

    iget v6, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->av:I

    int-to-double v6, v6

    div-double/2addr v4, v6

    const-wide/high16 v6, 0x4032000000000000L    # 18.0

    mul-double v4, v4, v6

    double-to-int v4, v4

    int-to-float v4, v4

    invoke-virtual {v1, v4}, Landroid/widget/Button;->setTextSize(F)V

    iget-object v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->Z:Landroid/widget/Button;

    invoke-virtual {v1, v0, v0, v0, v0}, Landroid/widget/Button;->setPadding(IIII)V

    iget-object v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->Z:Landroid/widget/Button;

    iget v4, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->at:I

    invoke-virtual {v1, v4}, Landroid/widget/Button;->setBackgroundColor(I)V

    iget-object v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->Z:Landroid/widget/Button;

    iget v4, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->au:I

    invoke-virtual {v1, v4}, Landroid/widget/Button;->setTextColor(I)V

    iget-object v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->Z:Landroid/widget/Button;

    new-instance v4, Lcom/jirbo/adcolony/AdColonyNativeAdView$1;

    invoke-direct {v4, p0}, Lcom/jirbo/adcolony/AdColonyNativeAdView$1;-><init>(Lcom/jirbo/adcolony/AdColonyNativeAdView;)V

    invoke-virtual {v1, v4}, Landroid/widget/Button;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    :cond_9
    new-instance v1, Lcom/jirbo/adcolony/ADCImage;

    iget-object v4, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->ai:Ljava/lang/String;

    invoke-direct {v1, v4, v2, v0}, Lcom/jirbo/adcolony/ADCImage;-><init>(Ljava/lang/String;ZZ)V

    iput-object v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->N:Lcom/jirbo/adcolony/ADCImage;

    iget v1, v1, Lcom/jirbo/adcolony/ADCImage;->f:I

    int-to-float v1, v1

    iget v4, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->k:I

    int-to-float v4, v4

    div-float/2addr v1, v4

    const/high16 v4, 0x3f800000    # 1.0f

    div-float v1, v4, v1

    iget-object v5, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->N:Lcom/jirbo/adcolony/ADCImage;

    iget v5, v5, Lcom/jirbo/adcolony/ADCImage;->g:I

    int-to-float v5, v5

    iget v6, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->l:I

    int-to-float v6, v6

    div-float/2addr v5, v6

    div-float v5, v4, v5

    cmpl-float v1, v1, v5

    if-lez v1, :cond_a

    iget-object v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->N:Lcom/jirbo/adcolony/ADCImage;

    iget v1, v1, Lcom/jirbo/adcolony/ADCImage;->g:I

    int-to-float v1, v1

    iget v5, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->l:I

    goto :goto_5

    :cond_a
    iget-object v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->N:Lcom/jirbo/adcolony/ADCImage;

    iget v1, v1, Lcom/jirbo/adcolony/ADCImage;->f:I

    int-to-float v1, v1

    iget v5, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->k:I

    :goto_5
    int-to-float v5, v5

    div-float/2addr v1, v5

    div-float v1, v4, v1

    iget-object v5, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->N:Lcom/jirbo/adcolony/ADCImage;

    float-to-double v6, v1

    invoke-virtual {v5, v6, v7, v2}, Lcom/jirbo/adcolony/ADCImage;->a(DZ)V

    new-instance v1, Lcom/jirbo/adcolony/ADCImage;

    iget-object v5, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->aj:Ljava/lang/String;

    invoke-direct {v1, v5, v2, v0}, Lcom/jirbo/adcolony/ADCImage;-><init>(Ljava/lang/String;ZZ)V

    iput-object v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->P:Lcom/jirbo/adcolony/ADCImage;

    new-instance v1, Lcom/jirbo/adcolony/ADCImage;

    iget-object v5, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->ak:Ljava/lang/String;

    invoke-direct {v1, v5, v2, v0}, Lcom/jirbo/adcolony/ADCImage;-><init>(Ljava/lang/String;ZZ)V

    iput-object v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->O:Lcom/jirbo/adcolony/ADCImage;

    new-instance v1, Lcom/jirbo/adcolony/ADCImage;

    iget-object v5, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->al:Ljava/lang/String;

    invoke-direct {v1, v5, v2, v0}, Lcom/jirbo/adcolony/ADCImage;-><init>(Ljava/lang/String;ZZ)V

    iput-object v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->U:Lcom/jirbo/adcolony/ADCImage;

    iget v5, v1, Lcom/jirbo/adcolony/ADCImage;->f:I

    int-to-float v5, v5

    iget v6, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->aq:I

    int-to-float v7, v6

    div-float/2addr v5, v7

    float-to-double v7, v5

    int-to-double v9, v6

    const-wide/high16 v11, 0x4016000000000000L    # 5.5

    div-double/2addr v9, v11

    int-to-float v5, v6

    float-to-double v5, v5

    div-double/2addr v9, v5

    div-double/2addr v7, v9

    double-to-float v5, v7

    div-float/2addr v4, v5

    float-to-double v4, v4

    invoke-virtual {v1, v4, v5, v2}, Lcom/jirbo/adcolony/ADCImage;->a(DZ)V

    iget-object v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->O:Lcom/jirbo/adcolony/ADCImage;

    iget v4, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->aA:F

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v4, v5

    float-to-double v6, v4

    invoke-virtual {v1, v6, v7, v2}, Lcom/jirbo/adcolony/ADCImage;->a(DZ)V

    iget-object v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->P:Lcom/jirbo/adcolony/ADCImage;

    iget v4, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->aA:F

    div-float/2addr v4, v5

    float-to-double v4, v4

    invoke-virtual {v1, v4, v5, v2}, Lcom/jirbo/adcolony/ADCImage;->a(DZ)V

    new-instance v1, Lcom/jirbo/adcolony/AdColonyNativeAdView$b;

    invoke-static {}, Lcom/jirbo/adcolony/a;->b()Landroid/app/Activity;

    move-result-object v2

    invoke-direct {v1, p0, v2}, Lcom/jirbo/adcolony/AdColonyNativeAdView$b;-><init>(Lcom/jirbo/adcolony/AdColonyNativeAdView;Landroid/content/Context;)V

    iput-object v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->R:Lcom/jirbo/adcolony/AdColonyNativeAdView$b;

    new-instance v1, Landroid/widget/ImageView;

    invoke-static {}, Lcom/jirbo/adcolony/a;->b()Landroid/app/Activity;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->V:Landroid/widget/ImageView;

    new-instance v1, Landroid/widget/ImageView;

    invoke-static {}, Lcom/jirbo/adcolony/a;->b()Landroid/app/Activity;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->Q:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->V:Landroid/widget/ImageView;

    iget-object v2, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->U:Lcom/jirbo/adcolony/ADCImage;

    iget-object v2, v2, Lcom/jirbo/adcolony/ADCImage;->a:Landroid/graphics/Bitmap;

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    iget-boolean v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->r:Z

    if-eqz v1, :cond_b

    iget-object v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->Q:Landroid/widget/ImageView;

    iget-object v2, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->O:Lcom/jirbo/adcolony/ADCImage;

    goto :goto_6

    :cond_b
    iget-object v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->Q:Landroid/widget/ImageView;

    iget-object v2, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->P:Lcom/jirbo/adcolony/ADCImage;

    :goto_6
    iget-object v2, v2, Lcom/jirbo/adcolony/ADCImage;->a:Landroid/graphics/Bitmap;

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    iget-object v2, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->O:Lcom/jirbo/adcolony/ADCImage;

    iget v2, v2, Lcom/jirbo/adcolony/ADCImage;->f:I

    iget-object v4, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->O:Lcom/jirbo/adcolony/ADCImage;

    iget v4, v4, Lcom/jirbo/adcolony/ADCImage;->g:I

    const/16 v5, 0x30

    invoke-direct {v1, v2, v4, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    iget v2, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->k:I

    iget-object v4, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->O:Lcom/jirbo/adcolony/ADCImage;

    iget v4, v4, Lcom/jirbo/adcolony/ADCImage;->f:I

    sub-int/2addr v2, v4

    invoke-virtual {v1, v2, v0, v0, v0}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    iget-object v2, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->Q:Landroid/widget/ImageView;

    new-instance v4, Lcom/jirbo/adcolony/AdColonyNativeAdView$2;

    invoke-direct {v4, p0}, Lcom/jirbo/adcolony/AdColonyNativeAdView$2;-><init>(Lcom/jirbo/adcolony/AdColonyNativeAdView;)V

    invoke-virtual {v2, v4}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v2, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->O:Lcom/jirbo/adcolony/ADCImage;

    iget-object v2, v2, Lcom/jirbo/adcolony/ADCImage;->a:Landroid/graphics/Bitmap;

    iput-object v2, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->T:Landroid/graphics/Bitmap;

    iget-boolean v2, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->u:Z

    if-eqz v2, :cond_c

    iget-object v2, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->Q:Landroid/widget/ImageView;

    const/16 v4, 0x8

    invoke-virtual {v2, v4}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_c
    iget-boolean v2, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->v:Z

    if-eqz v2, :cond_d

    iget-object v2, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->Q:Landroid/widget/ImageView;

    const/4 v4, 0x4

    invoke-virtual {v2, v4}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_d
    new-instance v2, Lcom/jirbo/adcolony/AdColonyNativeAdView$a;

    invoke-static {}, Lcom/jirbo/adcolony/a;->b()Landroid/app/Activity;

    move-result-object v4

    iget-boolean v6, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->u:Z

    invoke-direct {v2, p0, v4, v6}, Lcom/jirbo/adcolony/AdColonyNativeAdView$a;-><init>(Lcom/jirbo/adcolony/AdColonyNativeAdView;Landroid/content/Context;Z)V

    iput-object v2, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->S:Landroid/view/View;

    iget-boolean v2, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->W:Z

    if-eqz v2, :cond_e

    const/16 v3, 0x30

    :cond_e
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    iget v4, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->aq:I

    iget v6, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->ar:I

    invoke-direct {v2, v4, v6, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    if-ne v3, v5, :cond_f

    iget v4, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->k:I

    iget v5, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->aq:I

    sub-int/2addr v4, v5

    div-int/lit8 v4, v4, 0x2

    iget v5, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->l:I

    iget v6, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->ar:I

    sub-int/2addr v5, v6

    div-int/lit8 v5, v5, 0x2

    invoke-virtual {v2, v4, v5, v0, v0}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    :cond_f
    iget-object v4, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->S:Landroid/view/View;

    invoke-virtual {p0, v4, v2}, Lcom/jirbo/adcolony/AdColonyNativeAdView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    iget v4, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->k:I

    iget v5, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->l:I

    invoke-direct {v2, v4, v5, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    iget v3, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->k:I

    iget v4, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->aq:I

    sub-int/2addr v3, v4

    div-int/lit8 v3, v3, 0x2

    iget v4, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->l:I

    iget v5, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->ar:I

    sub-int/2addr v4, v5

    div-int/lit8 v4, v4, 0x2

    invoke-virtual {v2, v3, v4, v0, v0}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->R:Lcom/jirbo/adcolony/AdColonyNativeAdView$b;

    invoke-virtual {p0, v0, v2}, Lcom/jirbo/adcolony/AdColonyNativeAdView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-boolean v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->y:Z

    if-eqz v0, :cond_10

    iget-boolean v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->D:Z

    if-eqz v0, :cond_10

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->Q:Landroid/widget/ImageView;

    invoke-virtual {p0, v0, v1}, Lcom/jirbo/adcolony/AdColonyNativeAdView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_10
    iget-boolean v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->W:Z

    if-eqz v0, :cond_12

    const/16 v0, 0x50

    if-eqz p1, :cond_11

    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    iget v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->k:I

    iget v2, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->l:I

    div-int/lit8 v2, v2, 0x5

    invoke-direct {p1, v1, v2, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    goto :goto_7

    :cond_11
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    iget v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->k:I

    iget v2, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->ar:I

    div-int/lit8 v2, v2, 0x5

    invoke-direct {p1, v1, v2, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    :goto_7
    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->Z:Landroid/widget/Button;

    invoke-virtual {p0, v0, p1}, Lcom/jirbo/adcolony/AdColonyNativeAdView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_12
    return-void
.end method

.method a(ZZ)V
    .locals 5

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->Q:Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->P:Lcom/jirbo/adcolony/ADCImage;

    iget-object v0, v0, Lcom/jirbo/adcolony/ADCImage;->a:Landroid/graphics/Bitmap;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->r:Z

    const/4 p1, 0x0

    invoke-virtual {p0, p1, p2}, Lcom/jirbo/adcolony/AdColonyNativeAdView;->a(FZ)V

    iget-object p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->P:Lcom/jirbo/adcolony/ADCImage;

    :goto_0
    iget-object p1, p1, Lcom/jirbo/adcolony/ADCImage;->a:Landroid/graphics/Bitmap;

    iput-object p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->T:Landroid/graphics/Bitmap;

    return-void

    :cond_0
    iget-boolean p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->x:Z

    if-nez p1, :cond_3

    iget-object p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->T:Landroid/graphics/Bitmap;

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->P:Lcom/jirbo/adcolony/ADCImage;

    iget-object v0, v0, Lcom/jirbo/adcolony/ADCImage;->a:Landroid/graphics/Bitmap;

    if-ne p1, v0, :cond_3

    iget-object p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->Q:Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->O:Lcom/jirbo/adcolony/ADCImage;

    iget-object v0, v0, Lcom/jirbo/adcolony/ADCImage;->a:Landroid/graphics/Bitmap;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->r:Z

    iget-object p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->ad:Landroid/media/MediaPlayer;

    if-eqz p1, :cond_2

    iget p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->az:F

    float-to-double v0, p1

    const-wide/16 v2, 0x0

    cmpl-double v4, v0, v2

    if-eqz v4, :cond_1

    goto :goto_1

    :cond_1
    const/high16 p1, 0x3e800000    # 0.25f

    :goto_1
    invoke-virtual {p0, p1, p2}, Lcom/jirbo/adcolony/AdColonyNativeAdView;->a(FZ)V

    :cond_2
    iget-object p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->O:Lcom/jirbo/adcolony/ADCImage;

    goto :goto_0

    :cond_3
    return-void
.end method

.method b()V
    .locals 2

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->u:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->ad:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-nez v0, :cond_2

    :cond_0
    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->ad:Landroid/media/MediaPlayer;

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    iget v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->az:F

    invoke-virtual {p0, v0}, Lcom/jirbo/adcolony/AdColonyNativeAdView;->setVolume(F)V

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->ad:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V

    sget-object v0, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    iget-object v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->K:Lcom/jirbo/adcolony/AdColonyInterstitialAd;

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/d;->a(Lcom/jirbo/adcolony/AdColonyAd;)V

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->K:Lcom/jirbo/adcolony/AdColonyInterstitialAd;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/jirbo/adcolony/AdColonyInterstitialAd;->q:Z

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->L:Lcom/jirbo/adcolony/AdColonyNativeAdListener;

    if-eqz v0, :cond_2

    const/4 v1, 0x0

    invoke-interface {v0, v1, p0}, Lcom/jirbo/adcolony/AdColonyNativeAdListener;->onAdColonyNativeAdStarted(ZLcom/jirbo/adcolony/AdColonyNativeAdView;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_2
    :goto_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method b(Z)Z
    .locals 1

    iget-object p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->K:Lcom/jirbo/adcolony/AdColonyInterstitialAd;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/jirbo/adcolony/AdColonyInterstitialAd;->a(Z)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->e:Ljava/lang/String;

    invoke-static {p1}, Lcom/jirbo/adcolony/AdColony;->isZoneNative(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    return v0

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method c()V
    .locals 3

    iget-boolean v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->u:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->ad:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->v:Z

    if-nez v0, :cond_0

    sget-object v0, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    iget-object v0, v0, Lcom/jirbo/adcolony/d;->d:Lcom/jirbo/adcolony/u;

    const-string v1, "video_paused"

    iget-object v2, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->K:Lcom/jirbo/adcolony/AdColonyInterstitialAd;

    invoke-virtual {v0, v1, v2}, Lcom/jirbo/adcolony/u;->b(Ljava/lang/String;Lcom/jirbo/adcolony/AdColonyAd;)V

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->ad:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->pause()V

    :cond_0
    return-void
.end method

.method c(Z)V
    .locals 2

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->ad:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_1

    iget-object v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->Q:Landroid/widget/ImageView;

    if-eqz v1, :cond_1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    invoke-virtual {v0, p1, p1}, Landroid/media/MediaPlayer;->setVolume(FF)V

    iget-object p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->Q:Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->P:Lcom/jirbo/adcolony/ADCImage;

    iget-object v0, v0, Lcom/jirbo/adcolony/ADCImage;->a:Landroid/graphics/Bitmap;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    iget-object p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->P:Lcom/jirbo/adcolony/ADCImage;

    :goto_0
    iget-object p1, p1, Lcom/jirbo/adcolony/ADCImage;->a:Landroid/graphics/Bitmap;

    iput-object p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->T:Landroid/graphics/Bitmap;

    return-void

    :cond_0
    iget p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->az:F

    invoke-virtual {v0, p1, p1}, Landroid/media/MediaPlayer;->setVolume(FF)V

    iget-object p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->Q:Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->O:Lcom/jirbo/adcolony/ADCImage;

    iget-object v0, v0, Lcom/jirbo/adcolony/ADCImage;->a:Landroid/graphics/Bitmap;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    iget-object p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->O:Lcom/jirbo/adcolony/ADCImage;

    goto :goto_0

    :cond_1
    return-void
.end method

.method public canceled()Z
    .locals 1

    iget-boolean v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->I:Z

    return v0
.end method

.method public destroy()V
    .locals 2

    sget-object v0, Lcom/jirbo/adcolony/l;->c:Lcom/jirbo/adcolony/l;

    const-string v1, "[ADC] Native Ad Destroy called."

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->ae:Landroid/view/Surface;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/Surface;->release()V

    :cond_0
    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->ad:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V

    :cond_1
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->ad:Landroid/media/MediaPlayer;

    sget-object v0, Lcom/jirbo/adcolony/a;->ag:Ljava/util/ArrayList;

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public getAdvertiserImage()Landroid/widget/ImageView;
    .locals 4

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->U:Lcom/jirbo/adcolony/ADCImage;

    if-nez v0, :cond_0

    new-instance v0, Lcom/jirbo/adcolony/ADCImage;

    iget-object v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->al:Ljava/lang/String;

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3, v2}, Lcom/jirbo/adcolony/ADCImage;-><init>(Ljava/lang/String;ZZ)V

    iput-object v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->U:Lcom/jirbo/adcolony/ADCImage;

    iget v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->aA:F

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    float-to-double v1, v1

    invoke-virtual {v0, v1, v2, v3}, Lcom/jirbo/adcolony/ADCImage;->a(DZ)V

    :cond_0
    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->V:Landroid/widget/ImageView;

    if-nez v0, :cond_1

    new-instance v0, Landroid/widget/ImageView;

    invoke-static {}, Lcom/jirbo/adcolony/a;->b()Landroid/app/Activity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->V:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->U:Lcom/jirbo/adcolony/ADCImage;

    iget-object v1, v1, Lcom/jirbo/adcolony/ADCImage;->a:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    :cond_1
    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->V:Landroid/widget/ImageView;

    return-object v0
.end method

.method public getAdvertiserName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->af:Ljava/lang/String;

    return-object v0
.end method

.method public getDescription()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->ag:Ljava/lang/String;

    return-object v0
.end method

.method public getNativeAdHeight()I
    .locals 2

    iget-boolean v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->W:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->l:I

    div-int/lit8 v1, v0, 0x5

    add-int/2addr v0, v1

    return v0

    :cond_0
    iget v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->l:I

    return v0
.end method

.method public getNativeAdWidth()I
    .locals 1

    iget v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->k:I

    return v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->ah:Ljava/lang/String;

    return-object v0
.end method

.method public iapEnabled()Z
    .locals 1

    iget-boolean v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->J:Z

    return v0
.end method

.method public iapEngagementType()Lcom/jirbo/adcolony/AdColonyIAPEngagement;
    .locals 2

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->K:Lcom/jirbo/adcolony/AdColonyInterstitialAd;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lcom/jirbo/adcolony/AdColonyInterstitialAd;->u:Lcom/jirbo/adcolony/AdColonyIAPEngagement;

    sget-object v1, Lcom/jirbo/adcolony/AdColonyIAPEngagement;->END_CARD:Lcom/jirbo/adcolony/AdColonyIAPEngagement;

    if-ne v0, v1, :cond_0

    sget-object v0, Lcom/jirbo/adcolony/AdColonyIAPEngagement;->END_CARD:Lcom/jirbo/adcolony/AdColonyIAPEngagement;

    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->an:Lcom/jirbo/adcolony/AdColonyIAPEngagement;

    return-object v0
.end method

.method public iapProductID()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->am:Ljava/lang/String;

    return-object v0
.end method

.method public isReady()Z
    .locals 2

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->K:Lcom/jirbo/adcolony/AdColonyInterstitialAd;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/AdColonyInterstitialAd;->a(Z)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->s:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->F:Z

    if-nez v0, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public notifyAddedToListView()V
    .locals 4

    iget-boolean v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->m:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->m:Z

    return-void

    :cond_0
    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->S:Landroid/view/View;

    check-cast v0, Lcom/jirbo/adcolony/AdColonyNativeAdView$a;

    iget-object v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->h:Landroid/graphics/SurfaceTexture;

    iget v2, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->i:I

    iget v3, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->j:I

    invoke-virtual {v0, v1, v2, v3}, Lcom/jirbo/adcolony/AdColonyNativeAdView$a;->onSurfaceTextureAvailable(Landroid/graphics/SurfaceTexture;II)V

    return-void
.end method

.method public onCompletion(Landroid/media/MediaPlayer;)V
    .locals 5

    :try_start_0
    iget-object p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->aB:Ljava/io/FileInputStream;

    invoke-virtual {p1}, Ljava/io/FileInputStream;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    nop

    :goto_0
    iget-object p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->R:Lcom/jirbo/adcolony/AdColonyNativeAdView$b;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/jirbo/adcolony/AdColonyNativeAdView$b;->setVisibility(I)V

    iget-object p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->Q:Landroid/widget/ImageView;

    const/16 v1, 0x8

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->K:Lcom/jirbo/adcolony/AdColonyInterstitialAd;

    const-string v1, "native"

    iput-object v1, p1, Lcom/jirbo/adcolony/AdColonyInterstitialAd;->j:Ljava/lang/String;

    iget-object p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->K:Lcom/jirbo/adcolony/AdColonyInterstitialAd;

    iput-object v1, p1, Lcom/jirbo/adcolony/AdColonyInterstitialAd;->k:Ljava/lang/String;

    iget-object p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->K:Lcom/jirbo/adcolony/AdColonyInterstitialAd;

    const/4 v1, 0x1

    iput-boolean v1, p1, Lcom/jirbo/adcolony/AdColonyInterstitialAd;->q:Z

    iput-boolean v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->u:Z

    iget-object p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->ad:Landroid/media/MediaPlayer;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->release()V

    :cond_0
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->ad:Landroid/media/MediaPlayer;

    iget-object p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->K:Lcom/jirbo/adcolony/AdColonyInterstitialAd;

    iput v0, p1, Lcom/jirbo/adcolony/AdColonyInterstitialAd;->p:I

    new-instance p1, Lcom/jirbo/adcolony/ADCData$g;

    invoke-direct {p1}, Lcom/jirbo/adcolony/ADCData$g;-><init>()V

    iget-object v2, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->K:Lcom/jirbo/adcolony/AdColonyInterstitialAd;

    iget-object v2, v2, Lcom/jirbo/adcolony/AdColonyInterstitialAd;->h:Lcom/jirbo/adcolony/n$ab;

    iget-object v2, v2, Lcom/jirbo/adcolony/n$ab;->k:Lcom/jirbo/adcolony/ag;

    iget v2, v2, Lcom/jirbo/adcolony/ag;->d:I

    const-string v3, "ad_slot"

    invoke-virtual {p1, v3, v2}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;I)V

    const-string v2, "replay"

    invoke-virtual {p1, v2, v0}, Lcom/jirbo/adcolony/ADCData$g;->b(Ljava/lang/String;Z)V

    sget-object v2, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    iget-object v2, v2, Lcom/jirbo/adcolony/d;->d:Lcom/jirbo/adcolony/u;

    const-string v3, "native_complete"

    iget-object v4, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->K:Lcom/jirbo/adcolony/AdColonyInterstitialAd;

    invoke-virtual {v2, v3, p1, v4}, Lcom/jirbo/adcolony/u;->a(Ljava/lang/String;Lcom/jirbo/adcolony/ADCData$g;Lcom/jirbo/adcolony/AdColonyAd;)V

    iget-object p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->L:Lcom/jirbo/adcolony/AdColonyNativeAdListener;

    if-eqz p1, :cond_1

    invoke-interface {p1, v0, p0}, Lcom/jirbo/adcolony/AdColonyNativeAdListener;->onAdColonyNativeAdFinished(ZLcom/jirbo/adcolony/AdColonyNativeAdView;)V

    :cond_1
    iput-boolean v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->C:Z

    return-void
.end method

.method public onDraw(Landroid/graphics/Canvas;)V
    .locals 6

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->g:Landroid/view/ViewGroup;

    if-nez v0, :cond_0

    goto/16 :goto_3

    :cond_0
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iget-object v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->g:Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->hasFocus()Z

    move-result v1

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->g:Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->requestFocus()Z

    :cond_1
    iget-boolean v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->u:Z

    if-nez v1, :cond_2

    iget-object v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->ad:Landroid/media/MediaPlayer;

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v1

    iput v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->as:I

    :cond_2
    iget v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->as:I

    if-eqz v1, :cond_3

    iget-object v2, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->K:Lcom/jirbo/adcolony/AdColonyInterstitialAd;

    iput v1, v2, Lcom/jirbo/adcolony/AdColonyInterstitialAd;->p:I

    :cond_3
    invoke-virtual {p0, v0}, Lcom/jirbo/adcolony/AdColonyNativeAdView;->getLocalVisibleRect(Landroid/graphics/Rect;)Z

    iget v1, v0, Landroid/graphics/Rect;->bottom:I

    iget v2, v0, Landroid/graphics/Rect;->top:I

    sub-int/2addr v1, v2

    invoke-virtual {p0}, Lcom/jirbo/adcolony/AdColonyNativeAdView;->getNativeAdHeight()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-le v1, v2, :cond_4

    const/4 v1, 0x1

    goto :goto_0

    :cond_4
    const/4 v1, 0x0

    :goto_0
    if-nez v1, :cond_5

    iget-boolean v2, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->n:Z

    if-eqz v2, :cond_6

    :cond_5
    iget-boolean v2, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->n:Z

    if-eqz v2, :cond_7

    if-eqz v1, :cond_6

    iget v1, v0, Landroid/graphics/Rect;->bottom:I

    iget v2, v0, Landroid/graphics/Rect;->top:I

    sub-int/2addr v1, v2

    invoke-virtual {p0}, Lcom/jirbo/adcolony/AdColonyNativeAdView;->getNativeAdHeight()I

    move-result v2

    if-ge v1, v2, :cond_7

    iget v0, v0, Landroid/graphics/Rect;->top:I

    if-eqz v0, :cond_7

    :cond_6
    iget-boolean p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->u:Z

    if-nez p1, :cond_a

    iget-object p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->ad:Landroid/media/MediaPlayer;

    if-eqz p1, :cond_a

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result p1

    if-eqz p1, :cond_a

    iget-boolean p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->v:Z

    if-nez p1, :cond_a

    sget-object p1, Lcom/jirbo/adcolony/l;->c:Lcom/jirbo/adcolony/l;

    const-string v0, "[ADC] Scroll Pause"

    invoke-virtual {p1, v0}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    sget-object p1, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    iget-object p1, p1, Lcom/jirbo/adcolony/d;->d:Lcom/jirbo/adcolony/u;

    const-string v0, "video_paused"

    iget-object v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->K:Lcom/jirbo/adcolony/AdColonyInterstitialAd;

    invoke-virtual {p1, v0, v1}, Lcom/jirbo/adcolony/u;->b(Ljava/lang/String;Lcom/jirbo/adcolony/AdColonyAd;)V

    iget-object p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->ad:Landroid/media/MediaPlayer;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->pause()V

    iget-object p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->R:Lcom/jirbo/adcolony/AdColonyNativeAdView$b;

    invoke-virtual {p1, v4}, Lcom/jirbo/adcolony/AdColonyNativeAdView$b;->setVisibility(I)V

    goto/16 :goto_2

    :cond_7
    iget-boolean v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->u:Z

    const/16 v1, 0xff

    if-nez v0, :cond_9

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->ad:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_9

    iget-boolean v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->z:Z

    if-nez v0, :cond_8

    goto :goto_1

    :cond_8
    iget-object p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->K:Lcom/jirbo/adcolony/AdColonyInterstitialAd;

    const-string v0, "native"

    iput-object v0, p1, Lcom/jirbo/adcolony/AdColonyInterstitialAd;->j:Ljava/lang/String;

    iget-object p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->K:Lcom/jirbo/adcolony/AdColonyInterstitialAd;

    iput-object v0, p1, Lcom/jirbo/adcolony/AdColonyInterstitialAd;->k:Ljava/lang/String;

    sget-object p1, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->ad:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v0

    int-to-double v0, v0

    iget-object v2, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->ad:Landroid/media/MediaPlayer;

    invoke-virtual {v2}, Landroid/media/MediaPlayer;->getDuration()I

    move-result v2

    int-to-double v4, v2

    div-double/2addr v0, v4

    iget-object v2, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->K:Lcom/jirbo/adcolony/AdColonyInterstitialAd;

    invoke-virtual {p1, v0, v1, v2}, Lcom/jirbo/adcolony/d;->a(DLcom/jirbo/adcolony/AdColonyAd;)V

    iget-boolean p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->H:Z

    if-nez p1, :cond_a

    iget-object p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->ad:Landroid/media/MediaPlayer;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result p1

    const/16 v0, 0x7d0

    if-le p1, v0, :cond_a

    iput-boolean v3, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->H:Z

    sget-object p1, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{\"ad_slot\":"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->K:Lcom/jirbo/adcolony/AdColonyInterstitialAd;

    iget-object v1, v1, Lcom/jirbo/adcolony/AdColonyInterstitialAd;->h:Lcom/jirbo/adcolony/n$ab;

    iget-object v1, v1, Lcom/jirbo/adcolony/n$ab;->k:Lcom/jirbo/adcolony/ag;

    iget v1, v1, Lcom/jirbo/adcolony/ag;->d:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", \"replay\":false}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->K:Lcom/jirbo/adcolony/AdColonyInterstitialAd;

    const-string v2, "native_start"

    invoke-virtual {p1, v2, v0, v1}, Lcom/jirbo/adcolony/d;->a(Ljava/lang/String;Ljava/lang/String;Lcom/jirbo/adcolony/AdColonyAd;)V

    goto :goto_2

    :cond_9
    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->R:Lcom/jirbo/adcolony/AdColonyNativeAdView$b;

    iget-boolean v0, v0, Lcom/jirbo/adcolony/AdColonyNativeAdView$b;->a:Z

    if-nez v0, :cond_a

    :goto_1
    invoke-virtual {p1, v1, v4, v4, v4}, Landroid/graphics/Canvas;->drawARGB(IIII)V

    :cond_a
    :goto_2
    iget-boolean p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->A:Z

    if-nez p1, :cond_b

    iget-boolean p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->u:Z

    if-nez p1, :cond_b

    invoke-virtual {p0}, Lcom/jirbo/adcolony/AdColonyNativeAdView;->invalidate()V

    :cond_b
    :goto_3
    return-void
.end method

.method public onError(Landroid/media/MediaPlayer;II)Z
    .locals 0

    iget-object p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->R:Lcom/jirbo/adcolony/AdColonyNativeAdView$b;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lcom/jirbo/adcolony/AdColonyNativeAdView$b;->setVisibility(I)V

    iget-object p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->Q:Landroid/widget/ImageView;

    const/16 p3, 0x8

    invoke-virtual {p1, p3}, Landroid/widget/ImageView;->setVisibility(I)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->u:Z

    iput-boolean p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->z:Z

    const/4 p3, 0x0

    iput-object p3, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->ad:Landroid/media/MediaPlayer;

    iget-object p3, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->K:Lcom/jirbo/adcolony/AdColonyInterstitialAd;

    iput p2, p3, Lcom/jirbo/adcolony/AdColonyInterstitialAd;->p:I

    return p1
.end method

.method public onPrepared(Landroid/media/MediaPlayer;)V
    .locals 3

    sget-object p1, Lcom/jirbo/adcolony/l;->c:Lcom/jirbo/adcolony/l;

    const-string v0, "[ADC] Native Ad onPrepared called."

    invoke-virtual {p1, v0}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->z:Z

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->T:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->O:Lcom/jirbo/adcolony/ADCImage;

    iget-object v0, v0, Lcom/jirbo/adcolony/ADCImage;->a:Landroid/graphics/Bitmap;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-boolean v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->r:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->T:Landroid/graphics/Bitmap;

    iget-object v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->O:Lcom/jirbo/adcolony/ADCImage;

    iget-object v1, v1, Lcom/jirbo/adcolony/ADCImage;->a:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0, p1}, Lcom/jirbo/adcolony/AdColonyNativeAdView;->c(Z)V

    return-void

    :cond_1
    iget p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->az:F

    invoke-virtual {p0, p1}, Lcom/jirbo/adcolony/AdColonyNativeAdView;->setVolume(F)V

    return-void

    :cond_2
    :goto_0
    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->R:Lcom/jirbo/adcolony/AdColonyNativeAdView$b;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/AdColonyNativeAdView$b;->setVisibility(I)V

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->Q:Landroid/widget/ImageView;

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    iput-boolean p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->u:Z

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->ad:Landroid/media/MediaPlayer;

    iget-object p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->K:Lcom/jirbo/adcolony/AdColonyInterstitialAd;

    iput v1, p1, Lcom/jirbo/adcolony/AdColonyInterstitialAd;->p:I

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public pause()V
    .locals 3

    sget-object v0, Lcom/jirbo/adcolony/l;->c:Lcom/jirbo/adcolony/l;

    const-string v1, "[ADC] Native Ad Pause called."

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->ad:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    iget-boolean v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->u:Z

    if-nez v1, :cond_0

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    iget-object v0, v0, Lcom/jirbo/adcolony/d;->d:Lcom/jirbo/adcolony/u;

    const-string v1, "video_paused"

    iget-object v2, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->K:Lcom/jirbo/adcolony/AdColonyInterstitialAd;

    invoke-virtual {v0, v1, v2}, Lcom/jirbo/adcolony/u;->b(Ljava/lang/String;Lcom/jirbo/adcolony/AdColonyAd;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->v:Z

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->ad:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->pause()V

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->R:Lcom/jirbo/adcolony/AdColonyNativeAdView$b;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/AdColonyNativeAdView$b;->setVisibility(I)V

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->Q:Landroid/widget/ImageView;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method public prepareForListView()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->n:Z

    return-void
.end method

.method public resume()V
    .locals 3

    sget-object v0, Lcom/jirbo/adcolony/l;->c:Lcom/jirbo/adcolony/l;

    const-string v1, "[ADC] Native Ad Resume called."

    invoke-virtual {v0, v1}, Lcom/jirbo/adcolony/l;->b(Ljava/lang/Object;)Lcom/jirbo/adcolony/l;

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->ad:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->v:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->u:Z

    if-nez v0, :cond_0

    sget-object v0, Lcom/jirbo/adcolony/a;->l:Lcom/jirbo/adcolony/d;

    iget-object v0, v0, Lcom/jirbo/adcolony/d;->d:Lcom/jirbo/adcolony/u;

    const-string v1, "video_resumed"

    iget-object v2, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->K:Lcom/jirbo/adcolony/AdColonyInterstitialAd;

    invoke-virtual {v0, v1, v2}, Lcom/jirbo/adcolony/u;->b(Ljava/lang/String;Lcom/jirbo/adcolony/AdColonyAd;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->v:Z

    iget-object v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->ad:Landroid/media/MediaPlayer;

    iget-object v2, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->K:Lcom/jirbo/adcolony/AdColonyInterstitialAd;

    iget v2, v2, Lcom/jirbo/adcolony/AdColonyInterstitialAd;->p:I

    invoke-virtual {v1, v2}, Landroid/media/MediaPlayer;->seekTo(I)V

    iget-object v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->ad:Landroid/media/MediaPlayer;

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->start()V

    iget-object v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->R:Lcom/jirbo/adcolony/AdColonyNativeAdView$b;

    const/4 v2, 0x4

    invoke-virtual {v1, v2}, Lcom/jirbo/adcolony/AdColonyNativeAdView$b;->setVisibility(I)V

    iget-object v1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->Q:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method public setMuted(Z)V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/jirbo/adcolony/AdColonyNativeAdView;->a(ZZ)V

    return-void
.end method

.method public setOverlayButtonColor(I)V
    .locals 1

    iget-boolean v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->W:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->Z:Landroid/widget/Button;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setBackgroundColor(I)V

    :cond_0
    iput p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->at:I

    return-void
.end method

.method public setOverlayButtonTextColor(I)V
    .locals 1

    iget-boolean v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->W:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->Z:Landroid/widget/Button;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setTextColor(I)V

    :cond_0
    iput p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->au:I

    return-void
.end method

.method public setOverlayButtonTypeface(Landroid/graphics/Typeface;I)V
    .locals 1

    iget-boolean v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->W:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->Z:Landroid/widget/Button;

    invoke-virtual {v0, p1, p2}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;I)V

    :cond_0
    return-void
.end method

.method public setVolume(F)V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/jirbo/adcolony/AdColonyNativeAdView;->a(FZ)V

    return-void
.end method

.method public withListener(Lcom/jirbo/adcolony/AdColonyNativeAdListener;)Lcom/jirbo/adcolony/AdColonyNativeAdView;
    .locals 1

    iput-object p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->L:Lcom/jirbo/adcolony/AdColonyNativeAdListener;

    iget-object v0, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->K:Lcom/jirbo/adcolony/AdColonyInterstitialAd;

    iput-object p1, v0, Lcom/jirbo/adcolony/AdColonyInterstitialAd;->w:Lcom/jirbo/adcolony/AdColonyNativeAdListener;

    return-object p0
.end method

.method public withMutedListener(Lcom/jirbo/adcolony/AdColonyNativeAdMutedListener;)Lcom/jirbo/adcolony/AdColonyNativeAdView;
    .locals 0

    iput-object p1, p0, Lcom/jirbo/adcolony/AdColonyNativeAdView;->M:Lcom/jirbo/adcolony/AdColonyNativeAdMutedListener;

    return-object p0
.end method
